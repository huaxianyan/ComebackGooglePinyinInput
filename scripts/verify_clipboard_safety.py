"""Gate: clipboard history stays local, never logs payloads, and masks sensitive clips.

The clipboard panel is the one place in this project that keeps user input on disk on purpose.
That makes the safety boundary easy to break with a harmless-looking edit: a new log line with
the clip text, a sync helper someone adds later, or a mask rule that drifts from the researched
model. This gate pins the parts that must stay true.
"""

from __future__ import annotations

import re
import sys
from pathlib import Path

ROOT = Path(__file__).resolve().parent.parent
BASE = ROOT / "patches/java/com/google/android/inputmethod/pinyin"
HISTORY = BASE / "ClipboardHistoryCompat.java"
PANEL = BASE / "ClipboardPanelCompat.java"

FORBIDDEN_STORAGE = (
    "getExternalStorage", "Environment", "MediaStore", "FileOutputStream", "openFileOutput",
    "SQLiteDatabase", "ContentResolver.insert",
)
FORBIDDEN_NETWORK = (
    "HttpURLConnection", "OkHttp", "Socket", "Firebase", "Drive", "http://", "https://",
)


def read(path: Path) -> str:
    return path.read_text(encoding="utf-8")


def check_local_only(history: str, panel: str) -> list[str]:
    problems = []
    for name, text in (("ClipboardHistoryCompat", history), ("ClipboardPanelCompat", panel)):
        for token in FORBIDDEN_STORAGE:
            if token in text:
                problems.append(f"{name} reaches outside app-private storage: {token}")
        for token in FORBIDDEN_NETWORK:
            if token in text:
                problems.append(f"{name} contains network or cloud access: {token}")
    if "getSharedPreferences" not in history:
        problems.append("ClipboardHistoryCompat no longer persists through SharedPreferences")
    return problems


def check_logs_carry_no_payload(history: str, panel: str) -> list[str]:
    problems = []
    pattern = re.compile(r"Log\.[a-z]\([^;]*\);")
    for name, text in (("ClipboardHistoryCompat", history), ("ClipboardPanelCompat", panel)):
        for match in pattern.finditer(text):
            call = match.group(0)
            if re.search(r"value|entry\.text|payload|clipData", call) and "length" not in call:
                problems.append(f"{name} logs clip content: {call[:80]}")
    return problems


def check_sensitive_rules(history: str, panel: str) -> list[str]:
    problems = []
    if "capture skip sensitive" not in history:
        problems.append("ClipboardHistoryCompat no longer skips source-marked sensitive clips")
    if not re.search(r"if \(sensitive\)\s*\{\s*(//[^\n]*\n\s*)*[\s\S]{0,240}?return;", history):
        problems.append("source-marked sensitive clips are not rejected before capture")
    if "Math.min(text.length(), 32)" not in panel:
        problems.append("ClipboardPanelCompat mask is no longer bounded to 32 code units")
    if "\\u2022" not in panel:
        problems.append("ClipboardPanelCompat mask dropped the bullet character")
    if "masked || entry.sensitive" not in panel:
        problems.append("ClipboardPanelCompat no longer masks source-marked entries")
    if "commitText(entry.text" not in panel:
        problems.append("ClipboardPanelCompat no longer submits the original payload")
    if "粘贴敏感剪贴板内容" not in panel:
        problems.append("ClipboardPanelCompat lost the generic content description for masked cards")
    editor = re.search(r"isPasswordEditor\(EditorInfo info\)\s*\{(.*?)\n    \}", panel, re.S)
    if editor is None:
        problems.append("ClipboardPanelCompat isPasswordEditor is missing")
    elif "TYPE_TEXT_VARIATION_VISIBLE_PASSWORD" in editor.group(1):
        problems.append("visible password fields must not be force-masked")
    if "TYPE_TEXT_VARIATION_PASSWORD" not in panel or "TYPE_NUMBER_VARIATION_PASSWORD" not in panel:
        problems.append("ClipboardPanelCompat lost a password variation from the mask rule")
    return problems


def main() -> int:
    history = read(HISTORY)
    panel = read(PANEL)
    problems = []
    problems += check_local_only(history, panel)
    problems += check_logs_carry_no_payload(history, panel)
    problems += check_sensitive_rules(history, panel)
    if problems:
        for problem in problems:
            print(f"FAIL: {problem}")
        return 1
    print("OK: clipboard history is local-only, logs no payloads, and masks sensitive entries")
    return 0


if __name__ == "__main__":
    raise SystemExit(main())
