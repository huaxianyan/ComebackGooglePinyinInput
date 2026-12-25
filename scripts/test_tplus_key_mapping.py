#!/usr/bin/env python3
"""Host regression test for T+ dual-letter key mapping."""

from __future__ import annotations

import os
from pathlib import Path
import shutil
import subprocess

ROOT = Path(__file__).resolve().parents[1]
HELPER = ROOT / "patches/java/com/google/android/inputmethod/pinyin/TPlusKeyMapping.java"
TEST_SOURCE = ROOT / "scripts/testapps/tplus/TPlusKeyMappingHostTest.java"
OUT = ROOT / "work/tplus-mapping-test/classes"
STUBS = ROOT / "work/tplus-mapping-test/stubs"
STUB_SOURCES = {
    "com/google/android/apps/inputmethod/libs/framework/core/KeyData.java": '''package com.google.android.apps.inputmethod.libs.framework.core;
public final class KeyData {
    private final String marker;
    public KeyData(String marker) { this.marker = marker; }
    public String marker() { return marker; }
}
''',
    "com/google/android/apps/inputmethod/libs/hmm/T9KeyMapping.java": '''package com.google.android.apps.inputmethod.libs.hmm;
import com.google.android.apps.inputmethod.libs.framework.core.KeyData;
public final class T9KeyMapping {
    public static KeyData[][] KEY_DATA_2_9;
    public static KeyData[][] KEY_DATA_2_9_UPPER_CASE;
}
''',
}


def jdk_tool(name: str) -> Path:
    home = os.environ.get("JAVA_HOME")
    candidates = [Path(home) / "bin" / name] if home else []
    found = shutil.which(name)
    if found:
        candidates.append(Path(found))
    for candidate in candidates:
        if candidate.with_suffix(".exe").exists():
            return candidate.with_suffix(".exe")
        if candidate.exists():
            return candidate
    raise SystemExit(f"{name} not found; set JAVA_HOME to a JDK 17")


def main() -> int:
    javac = jdk_tool("javac")
    java = jdk_tool("java")
    if OUT.exists():
        shutil.rmtree(OUT)
    if STUBS.exists():
        shutil.rmtree(STUBS)
    OUT.mkdir(parents=True)
    stub_paths = []
    for relative, content in STUB_SOURCES.items():
        path = STUBS / relative
        path.parent.mkdir(parents=True, exist_ok=True)
        path.write_text(content, encoding="utf-8")
        stub_paths.append(path)
    subprocess.run(
        [str(javac), "-encoding", "UTF-8", "-d", str(OUT),
         str(HELPER), TEST_SOURCE, *stub_paths],
        cwd=ROOT,
        check=True,
    )
    result = subprocess.run(
        [str(java), "-Dfile.encoding=UTF-8", "-cp", str(OUT),
         "com.google.android.inputmethod.pinyin.TPlusKeyMappingHostTest"],
        cwd=ROOT,
    )
    return result.returncode


if __name__ == "__main__":
    raise SystemExit(main())
