"""Gate: sources and their generated Smali must not drift apart.

The build copies `patches/smali` as-is and never runs `generate_*_smali.py` itself. Forget to
regenerate, or let javac fail quietly, and the build still succeeds while packaging the previous
run's code. That shows up as "my change did nothing", which is slow to diagnose.

mtime only catches the common case. It cannot prove content equality: copying, restoring an
archive or touching a file all change it.
"""

from __future__ import annotations

import sys
from pathlib import Path

ROOT = Path(__file__).resolve().parent.parent
PKG = ROOT / "patches/java/com/google/android/inputmethod/pinyin"
OUT = ROOT / "patches/smali"

# Per generator: its inputs, its output directory, and the classes it must produce.
JOBS = [
    {
        "name": "floating-keyboard",
        "generator": "generate_floating_keyboard_smali.py",
        "sources": [
            PKG / "FloatingKeyboardCompat.java",
            PKG / "FloatingKeyboardHandle.java",
            PKG / "FloatingKeyboardEditView.java",
            PKG / "FloatingCardShadow.java",
            PKG / "ClipboardDismissAlign.java",
            PKG / "AccessPointsOrder.java",
            PKG / "FloatingAccessPointHandler.java",
            PKG / "ClipboardHistoryCompat.java",
            PKG / "ClipboardPanelCompat.java",
            PKG / "ClipboardAccessPointHandler.java",
            PKG / "SimplifiedTraditionalAccessPointHandler.java",
            PKG / "SensitiveClipboardCompat.java",
        ],
        "output_dir": OUT,
        "classes": [
            "FloatingKeyboardCompat",
            "FloatingKeyboardHandle",
            "FloatingKeyboardEditView",
            "FloatingCardShadow",
            "ClipboardDismissAlign",
            "AccessPointsOrder",
            "FloatingAccessPointHandler",
            "ClipboardHistoryCompat",
            "ClipboardPanelCompat",
            "ClipboardAccessPointHandler",
            "SimplifiedTraditionalAccessPointHandler",
            "SensitiveClipboardCompat",
        ],
    },
    {
        "name": "dictsafety",
        "generator": "generate_dictsafety_smali.py",
        "sources_dir": PKG / "dictsafety",
        "shared_sources_dir": PKG / "rimesync",
        "output_dir": OUT / "dictsafety",
    },
    {
        "name": "headerplatform",
        "generator": "generate_header_platform_smali.py",
        "sources_dir": PKG / "headerplatform",
        "output_dir": OUT / "headerplatform",
    },
    {
        "name": "rimesync",
        "generator": "generate_rime_sync_smali.py",
        "sources_dir": PKG / "rimesync",
        "output_dir": OUT / "rimesync",
    },
    {
        "name": "system-auto-theme",
        "generator": "generate_system_auto_theme_smali.py",
        "sources": [PKG / "SystemAutoThemeCompat.java"],
        "output_dir": OUT,
        "classes": ["SystemAutoThemeCompat"],
    },
    {
        "name": "simplified-traditional-toggle",
        "generator": "generate_simplified_traditional_toggle_smali.py",
        "sources": [
            PKG / "SimplifiedTraditionalToggleKeyView.java",
            PKG / "HeaderMenuBackgroundView.java",
        ],
        "output_dir": OUT,
        "classes": ["SimplifiedTraditionalToggleKeyView", "HeaderMenuBackgroundView"],
    },
    {
        "name": "inline-autofill",
        "generator": "generate_inline_autofill_smali.py",
        # headerplatform is a compile-time dependency, not an input: its own generator owns those
        # classes. Listing it here would mark this job stale every time headerplatform changes.
        # The gap: if a headerplatform signature changes, this class is not regenerated for it.
        "sources": [PKG / "InlineAutofillCompat.java"],
        "output_dir": OUT,
        "classes": ["InlineAutofillCompat"],
    },
    {
        "name": "tplus-mapping",
        "generator": "generate_tplus_mapping_smali.py",
        "sources": [PKG / "TPlusKeyMapping.java"],
        "output_dir": OUT,
        "classes": ["TPlusKeyMapping"],
    },
    {
        "name": "dictionary-patch",
        "generator": "generate_dictionary_patch_smali.py",
        "sources": [
            PKG / "DictionaryAutoBackupCompat.java",
            PKG / "DictionaryAutoBackupSettingsCompat.java",
            PKG / "LocalBackupImportActivity.java",
            PKG / "DictionaryOperationsCompat.java",
            PKG / "ProviderObserverCompat.java",
        ],
        "output_dir": OUT,
        "classes": [
            "DictionaryAutoBackupCompat",
            "DictionaryAutoBackupSettingsCompat",
            "LocalBackupImportActivity",
            "DictionaryOperationsCompat",
            "ProviderObserverCompat",
        ],
    },
]


def _java_files(job: dict) -> list[Path]:
    files = list(job.get("sources", []))
    for key in ("sources_dir", "shared_sources_dir"):
        directory = job.get(key)
        if directory:
            files.extend(sorted(directory.rglob("*.java")))
    return files


def main() -> int:
    problems = []
    for job in JOBS:
        name = job["name"]
        sources = _java_files(job)
        if not sources:
            problems.append(f"{name}: 源码清单为空，门禁配置有误")
            continue
        missing = [s for s in sources if not s.is_file()]
        if missing:
            problems.append(
                f"{name}: 源码不存在：{', '.join(str(s.relative_to(ROOT)) for s in missing)}"
            )
            continue
        newest_source = max(s.stat().st_mtime for s in sources)

        output_dir: Path = job["output_dir"]
        if not output_dir.is_dir():
            problems.append(f"{name}: 生成物目录 {output_dir.relative_to(ROOT)} 不存在")
            continue

        # Compare per class. One class being regenerated says nothing about its siblings.
        if "classes" in job:
            for cls in job["classes"]:
                target = output_dir / f"{cls}.smali"
                if not target.is_file():
                    problems.append(f"{name}: 缺少生成物 {target.relative_to(ROOT)}")
                    continue
                # Only this class's own source: a later edit to a sibling is not relevant.
                own = [s for s in sources if s.stem == cls]
                if not own:
                    continue
                own_mtime = own[0].stat().st_mtime
                if target.stat().st_mtime < own_mtime - 1:
                    problems.append(
                        f"{name}: {target.relative_to(ROOT)} 比自己的源码旧，"
                        f"重新生成：python scripts/{job['generator']}"
                    )
        else:
            # Directory mode: every Smali here must be at least as new as the newest source.
            outputs = sorted(output_dir.rglob("*.smali"))
            if not outputs:
                problems.append(f"{name}: {output_dir.relative_to(ROOT)} 里没有 .smali")
                continue
            for out in outputs:
                if out.stat().st_mtime < newest_source - 1:
                    problems.append(
                        f"{name}: {out.relative_to(ROOT)} 比源码旧，"
                        f"重新生成：python scripts/{job['generator']}"
                    )

    if problems:
        print("Sources and generated Smali disagree; the build would package stale code:")
        for p in problems:
            print(f"- {p}")
        return 1
    print(f"OK: {len(JOBS)} generators are in sync with their sources")
    return 0


if __name__ == "__main__":
    sys.exit(main())
