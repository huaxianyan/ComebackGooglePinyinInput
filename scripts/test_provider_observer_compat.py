#!/usr/bin/env python3
"""Host regression test for the optional-provider observer guard."""

from __future__ import annotations

import os
from pathlib import Path
import shutil
import subprocess
import sys

ROOT = Path(__file__).resolve().parents[1]
HELPER = ROOT / "patches/java/com/google/android/inputmethod/pinyin/ProviderObserverCompat.java"
TEST_SOURCE = ROOT / "scripts/testapps/observer/ProviderObserverCompatHostTest.java"
OUT = ROOT / "work/provider-observer-test/classes"
STUBS = ROOT / "work/provider-observer-test/stubs"
STUB_SOURCES = {
    "android/content/ContentResolver.java": '''package android.content;
import android.database.ContentObserver;
import android.net.Uri;
public class ContentResolver {
    public static RuntimeException registerFailure;
    public static RuntimeException unregisterFailure;
    public static boolean lastNotifyForDescendants;
    public static int registerCalls;
    public void registerContentObserver(
            Uri uri, boolean notifyForDescendants, ContentObserver observer) {
        registerCalls++;
        lastNotifyForDescendants = notifyForDescendants;
        if (registerFailure != null) throw registerFailure;
    }
    public void unregisterContentObserver(ContentObserver observer) {
        if (unregisterFailure != null) throw unregisterFailure;
    }
}
''',
    "android/database/ContentObserver.java": '''package android.database;
public class ContentObserver {
}
''',
    "android/net/Uri.java": '''package android.net;
public class Uri {
}
''',
}


def jdk_tool(name: str) -> Path:
    home = os.environ.get("JAVA_HOME")
    candidates = [Path(home) / "bin" / name] if home else []
    candidates += [
        Path("C:/Users/7inaBranford/scoop/apps/temurin17-jdk/current/bin") / name,
        Path("C:/Users/7inaBranford/scoop/apps/openjdk17/current/bin") / name,
    ]
    for candidate in candidates:
        if candidate.with_suffix(".exe").exists():
            return candidate.with_suffix(".exe")
        if candidate.exists():
            return candidate
    raise SystemExit("javac not found; set JAVA_HOME to a JDK 17")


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
         "com.google.android.inputmethod.pinyin.ProviderObserverCompatHostTest"],
        cwd=ROOT,
    )
    return result.returncode


if __name__ == "__main__":
    raise SystemExit(main())
