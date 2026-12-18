#!/usr/bin/env python3
"""Verify Android 14 dynamic-receiver and dynamic-code audit invariants."""

from __future__ import annotations

import argparse
import re
from pathlib import Path

GSERVICES_ACTION = "com.google.gservices.intent.action.GSERVICES_CHANGED"
TWO_ARG_REGISTER = (
    "->registerReceiver(Landroid/content/BroadcastReceiver;"
    "Landroid/content/IntentFilter;)Landroid/content/Intent;"
)
FLAGS_REGISTER = (
    "->registerReceiver(Landroid/content/BroadcastReceiver;"
    "Landroid/content/IntentFilter;I)Landroid/content/Intent;"
)
CLIPBOARD_PANEL = "com/google/android/inputmethod/pinyin/ClipboardPanelCompat.smali"
CLIPBOARD_HISTORY = "com/google/android/inputmethod/pinyin/ClipboardHistoryCompat.smali"
EXPECTED_TWO_ARG_COUNTS = {
    "acz.smali": 2,  # ACTION_POWER_CONNECTED and sticky BATTERY_CHANGED
    "anw.smali": 1,  # USER_UNLOCKED
    "bfl.smali": 1,  # PACKAGE_ADDED
    "btp.smali": 1,  # pre-API-33 GServices compatibility path
    "bwk.smali": 1,  # SCREEN_ON/OFF
    "com/google/firebase/iid/FirebaseInstanceIdService.smali": 1,
    "com/google/android/apps/inputmethod/libs/framework/core/GoogleInputMethodService.smali": 2,
    "qn.smali": 1,  # locale/time system broadcasts
    CLIPBOARD_HISTORY: 1,  # USER_UNLOCKED fallback
}


def relative_smali(path: Path, smali: Path) -> str:
    return path.relative_to(smali).as_posix()


def main() -> None:
    parser = argparse.ArgumentParser()
    parser.add_argument("decoded", type=Path)
    args = parser.parse_args()
    decoded = args.decoded.resolve()
    smali = decoded / "smali"

    actual_two_arg: dict[str, int] = {}
    flags_sites: list[str] = []
    for path in smali.rglob("*.smali"):
        text = path.read_text(encoding="utf-8", errors="ignore")
        relative = relative_smali(path, smali)
        count = text.count(TWO_ARG_REGISTER)
        if count:
            actual_two_arg[relative] = count
        if FLAGS_REGISTER in text:
            flags_sites.extend([relative] * text.count(FLAGS_REGISTER))

    if actual_two_arg != EXPECTED_TWO_ARG_COUNTS:
        raise RuntimeError(
            "Unexpected two-argument dynamic receiver sites. "
            f"Expected {EXPECTED_TWO_ARG_COUNTS}, got {actual_two_arg}"
        )
    if sorted(flags_sites) != sorted(["btp.smali", CLIPBOARD_PANEL, CLIPBOARD_HISTORY]):
        raise RuntimeError(
            "Expected flagged dynamic receivers only in btp.smali, "
            f"ClipboardPanelCompat.smali and ClipboardHistoryCompat.smali; got {flags_sites}"
        )

    btp = (smali / "btp.smali").read_text(encoding="utf-8")
    required = (
        GSERVICES_ACTION,
        "Landroid/os/Build$VERSION;->SDK_INT:I",
        "const/16 v6, 0x21",
        "if-lt v5, v6,",  # API 17-32 takes the two-argument fallback
        "const/4 v5, 0x2",  # Context.RECEIVER_EXPORTED
        FLAGS_REGISTER,
    )
    missing = [fragment for fragment in required if fragment not in btp]
    if missing:
        raise RuntimeError(
            "GServices receiver compatibility patch is incomplete: "
            + ", ".join(missing)
        )

    panel = (smali / CLIPBOARD_PANEL).read_text(encoding="utf-8", errors="ignore")
    debug_method = re.search(
        r"\.method private static installDebugTrigger\(Landroid/content/Context;\)V"
        r"(.*?)\.end method",
        panel,
        re.S,
    )
    if debug_method is None:
        raise RuntimeError("Clipboard debug receiver installer method is missing")
    body = debug_method.group(1)
    if body.count(FLAGS_REGISTER) != 1 or TWO_ARG_REGISTER in body:
        raise RuntimeError(
            "Clipboard debug receiver must register exactly once with explicit export flags"
        )
    flag_gate = re.search(
        r"ApplicationInfo;->flags:I[\s\S]{0,200}?const/4 (v\d+), 0x2"
        r"[\s\S]{0,160}?and-int/2addr (v\d+), \1"
        r"[\s\S]{0,160}?if-nez \2, :\S+[\s\S]{0,200}?return-void",
        body,
    )
    if flag_gate is None:
        raise RuntimeError(
            "Clipboard debug receiver must be gated on ApplicationInfo.FLAG_DEBUGGABLE"
        )
    debug_action = body.find("DEBUG_CLIPBOARD")
    register_index = body.find(FLAGS_REGISTER)
    if not (flag_gate.end() <= debug_action < register_index):
        raise RuntimeError("Clipboard debug receiver action is not built after the debug gate")
    sdk_gate = re.search(
        r"Build\$VERSION;->SDK_INT:I[\s\S]{0,160}?const/16 (v\d+), 0x21"
        r"[\s\S]{0,160}?if-ge (v\d+), \1[\s\S]{0,160}?return-void",
        body[debug_action:register_index],
    )
    if sdk_gate is None:
        raise RuntimeError(
            "Clipboard debug receiver must return early below API 33 before registering"
        )
    args = re.findall(r"\{([^}]*)\}", body[max(0, register_index - 260):register_index])
    if not args:
        raise RuntimeError("Clipboard debug receiver registerReceiver arguments are missing")
    parts = [part.strip() for part in args[-1].split(",")]
    exported_registers = set(re.findall(r"const/4 (v\d+), 0x2", body[:register_index]))
    if len(parts) != 4 or parts[3] not in exported_registers:
        raise RuntimeError(
            "Clipboard debug receiver flags register is not a known 0x2 constant: "
            + ", ".join(parts)
        )

    history = (smali / CLIPBOARD_HISTORY).read_text(encoding="utf-8")
    history_gate = re.search(
        r"const/16 v\d+, 0x21[\s\S]{0,160}?if-lt [^\n]+?:(\S+)[\s\S]{0,360}?"
        r"const/4 v\d+, 0x4[\s\S]{0,180}?"
        r"->registerReceiver\(Landroid/content/BroadcastReceiver;"
        r"Landroid/content/IntentFilter;I\)Landroid/content/Intent;"
        r"[\s\S]{0,160}?:\1\s+invoke-virtual[^\n]*->registerReceiver\("
        r"Landroid/content/BroadcastReceiver;Landroid/content/IntentFilter;\)",
        history,
    )
    if history_gate is None or "android.intent.action.USER_UNLOCKED" not in history:
        raise RuntimeError(
            "Clipboard history unlock receiver must use NOT_EXPORTED on API 33+ "
            "with a guarded two-argument legacy fallback"
        )

    # The only raw DexFile.loadDex call is the bundled legacy multidex
    # installer. It is used only on pre-Lollipop devices, not the API 34 path.
    dynamic_loader_sites: list[str] = []
    dex_load_sites: list[str] = []
    for path in smali.rglob("*.smali"):
        text = path.read_text(encoding="utf-8", errors="ignore")
        relative = relative_smali(path, smali)
        if "Ldalvik/system/DexClassLoader;-><init>" in text:
            dynamic_loader_sites.append(relative)
        if "Ldalvik/system/DexFile;->loadDex" in text:
            dex_load_sites.extend([relative] * text.count("Ldalvik/system/DexFile;->loadDex"))
    if dynamic_loader_sites:
        raise RuntimeError(
            "Unexpected DexClassLoader construction: " + ", ".join(dynamic_loader_sites)
        )
    if dex_load_sites != ["boe.smali"]:
        raise RuntimeError(
            "Unexpected DexFile.loadDex sites; expected only legacy multidex boe.smali, "
            f"got {dex_load_sites}"
        )

    print(
        "Android 14 invariants verified: GServices receiver uses "
        "RECEIVER_EXPORTED on API 33+ with a legacy fallback; the debug-only "
        "clipboard receiver registers with RECEIVER_EXPORTED on API 33+; "
        "all other dynamic receivers are system-broadcast sites; no API-34 "
        "dynamic DexClassLoader path was introduced"
    )


if __name__ == "__main__":
    main()
