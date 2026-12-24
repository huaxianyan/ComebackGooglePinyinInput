#!/usr/bin/env python3
"""Host test for the private dictionary safety net's pure logic.

Covers the health policy and the snapshot text form only: no Android types, no engine.
Build and device behaviour are verified separately.
"""

from __future__ import annotations

import os
from pathlib import Path
import shutil
import subprocess
import sys

ROOT = Path(__file__).resolve().parents[1]
SOURCES = [
    ROOT / "patches/java/com/google/android/inputmethod/pinyin/dictsafety/DictionaryBackupText.java",
    ROOT / "patches/java/com/google/android/inputmethod/pinyin/dictsafety/DictionarySafetyKind.java",
    ROOT / "patches/java/com/google/android/inputmethod/pinyin/dictsafety/DictionarySafetyPolicy.java",
    ROOT / "patches/java/com/google/android/inputmethod/pinyin/dictsafety/DictionarySafetySnapshot.java",
]
# Tracked test app. work/ is gitignored, so a clean clone would fail this test.
TEST_SOURCE = ROOT / "scripts/testapps/dictsafety/SafetyHostTest.java"
GUARD_SOURCE = ROOT / "patches/java/com/google/android/inputmethod/pinyin/dictsafety/DictionaryCompactionGuard.java"
GUARD_TEST_SOURCE = ROOT / "scripts/testapps/dictsafety/CompactionGuardHostTest.java"
OUT = ROOT / "work/safety-host-test/classes"
GUARD_OUT = ROOT / "work/safety-host-test/guard-classes"
GUARD_STUBS = ROOT / "work/safety-host-test/stubs"
STUB_SOURCES = {
    "android/content/Context.java": '''package android.content;
public class Context {
    public static final int MODE_PRIVATE = 0;
    public static boolean failCommit;
    private final SharedPreferences preferences = new MemoryPreferences();
    public Context createDeviceProtectedStorageContext() { return this; }
    public Context getApplicationContext() { return this; }
    public SharedPreferences getSharedPreferences(String name, int mode) { return preferences; }
}
''',
    "android/content/SharedPreferences.java": '''package android.content;
public interface SharedPreferences {
    String getString(String key, String defaultValue);
    Editor edit();
    interface Editor {
        Editor putString(String key, String value);
        Editor remove(String key);
        boolean commit();
        void apply();
    }
}
''',
    "android/content/MemoryPreferences.java": '''package android.content;
import java.util.HashSet;
import java.util.LinkedHashMap;
import java.util.Map;
import java.util.Set;
final class MemoryPreferences implements SharedPreferences {
    private final Map<String, String> values = new LinkedHashMap<>();
    public String getString(String key, String defaultValue) {
        return values.containsKey(key) ? values.get(key) : defaultValue;
    }
    public Editor edit() { return new MemoryEditor(values); }
    private static final class MemoryEditor implements Editor {
        private final Map<String, String> values;
        private final Map<String, String> pending = new LinkedHashMap<>();
        private final Set<String> removed = new HashSet<>();
        MemoryEditor(Map<String, String> values) { this.values = values; }
        public Editor putString(String key, String value) {
            removed.remove(key);
            pending.put(key, value);
            return this;
        }
        public Editor remove(String key) {
            pending.remove(key);
            removed.add(key);
            return this;
        }
        private void applyChanges() {
            for (String key : removed) values.remove(key);
            for (Map.Entry<String, String> entry : pending.entrySet()) {
                values.put(entry.getKey(), entry.getValue());
            }
        }
        public boolean commit() {
            applyChanges();
            return !Context.failCommit;
        }
        public void apply() { applyChanges(); }
    }
}
''',
    "android/os/Build.java": '''package android.os;
public final class Build {
    public static final class VERSION { public static final int SDK_INT = 34; }
}
''',
    "android/util/Log.java": '''package android.util;
public final class Log {
    public static int e(String tag, String message) { return 0; }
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


def compile_java(javac: Path, output: Path, sources: list[Path]) -> None:
    if output.exists():
        shutil.rmtree(output)
    output.mkdir(parents=True)
    subprocess.run(
        [str(javac), "-encoding", "UTF-8", "-d", str(output)]
        + [str(source) for source in sources],
        cwd=ROOT,
        check=True,
    )


def main() -> int:
    javac = jdk_tool("javac")
    java = jdk_tool("java")
    compile_java(javac, OUT, [*SOURCES, TEST_SOURCE])
    stub_paths = []
    for relative, content in STUB_SOURCES.items():
        path = GUARD_STUBS / relative
        path.parent.mkdir(parents=True, exist_ok=True)
        path.write_text(content, encoding="utf-8")
        stub_paths.append(path)
    compile_java(javac, GUARD_OUT, [GUARD_SOURCE, *stub_paths, GUARD_TEST_SOURCE])
    for output, main_class in ((OUT, "SafetyHostTest"), (GUARD_OUT, "CompactionGuardHostTest")):
        result = subprocess.run(
            [str(java), "-Dfile.encoding=UTF-8", "-cp", str(output), main_class],
            cwd=ROOT,
        )
        if result.returncode != 0:
            return result.returncode
    return 0


if __name__ == "__main__":
    sys.exit(main())
