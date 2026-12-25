#!/usr/bin/env python3
"""Reproducibly compile the T+ dual-letter key mapping helper."""

from __future__ import annotations

import argparse
import os
import subprocess
import tempfile
import zipfile
from pathlib import Path

ROOT = Path(__file__).resolve().parents[1]
SOURCE = ROOT / (
    "patches/java/com/google/android/inputmethod/pinyin/TPlusKeyMapping.java"
)
OUTPUT = ROOT / "patches/smali/TPlusKeyMapping.smali"
SMALI_ENTRY = "smali/com/google/android/inputmethod/pinyin/TPlusKeyMapping.smali"

STUBS = {
    "com/google/android/apps/inputmethod/libs/framework/core/KeyData.java": """
package com.google.android.apps.inputmethod.libs.framework.core;

public final class KeyData {
}
""",
    "com/google/android/apps/inputmethod/libs/hmm/T9KeyMapping.java": """
package com.google.android.apps.inputmethod.libs.hmm;

import com.google.android.apps.inputmethod.libs.framework.core.KeyData;

public final class T9KeyMapping {
    public static final KeyData[][] KEY_DATA_2_9 = null;
    public static final KeyData[][] KEY_DATA_2_9_UPPER_CASE = null;
}
""",
}


def main() -> int:
    parser = argparse.ArgumentParser()
    parser.add_argument("--android-jar", type=Path, required=True)
    parser.add_argument("--jdk", type=Path, required=True)
    parser.add_argument("--build-tools", type=Path, required=True)
    parser.add_argument("--apktool", type=Path, required=True)
    args = parser.parse_args()

    android_jar = args.android_jar.resolve()
    jdk = args.jdk.resolve()
    javac = jdk / "bin/javac.exe"
    jar = jdk / "bin/jar.exe"
    d8 = args.build_tools.resolve() / "d8.bat"
    apktool = args.apktool.resolve()
    for path in (SOURCE, android_jar, javac, jar, d8, apktool):
        if not path.exists():
            raise FileNotFoundError(path)

    env = os.environ.copy()
    env["JAVA_HOME"] = str(jdk)
    env["PATH"] = str(jdk / "bin") + os.pathsep + env.get("PATH", "")
    with tempfile.TemporaryDirectory(prefix="tplus-mapping-smali-") as temporary:
        root = Path(temporary)
        stub_sources_dir = root / "stub-sources"
        stub_classes = root / "stub-classes"
        classes = root / "classes"
        dex = root / "dex"
        decoded = root / "decoded"
        for directory in (stub_sources_dir, stub_classes, classes, dex):
            directory.mkdir()
        stub_paths = []
        for relative, content in STUBS.items():
            path = stub_sources_dir / relative
            path.parent.mkdir(parents=True, exist_ok=True)
            path.write_text(content.strip() + "\n", encoding="utf-8")
            stub_paths.append(path)
        subprocess.run(
            [str(javac), "-encoding", "UTF-8", "-source", "8", "-target", "8",
             "-bootclasspath", str(android_jar), "-d", str(stub_classes),
             *[str(path) for path in stub_paths]],
            check=True,
            env=env,
        )
        stub_jar = root / "tplus-stubs.jar"
        subprocess.run(
            [str(jar), "cf", str(stub_jar), "-C", str(stub_classes), "."],
            check=True,
            env=env,
        )
        subprocess.run(
            [str(javac), "-encoding", "UTF-8", "-source", "8", "-target", "8",
             "-bootclasspath", str(android_jar), "-classpath", str(stub_jar),
             "-d", str(classes), str(SOURCE)],
            check=True,
            env=env,
        )
        compiled = root / "tplus-mapping.jar"
        subprocess.run(
            [str(jar), "cf", str(compiled), "-C", str(classes),
             "com/google/android/inputmethod/pinyin"],
            check=True,
            env=env,
        )
        subprocess.run(
            [str(d8), "--min-api", "17", "--lib", str(android_jar),
             "--output", str(dex), str(compiled)],
            check=True,
            env=env,
        )
        tiny_apk = root / "tplus-mapping.apk"
        with zipfile.ZipFile(tiny_apk, "w", zipfile.ZIP_STORED) as archive:
            archive.write(dex / "classes.dex", "classes.dex")
        subprocess.run(
            [str(jdk / "bin/java.exe"), "-jar", str(apktool), "d", "-f",
             str(tiny_apk), "-o", str(decoded)],
            check=True,
            env=env,
        )
        generated = decoded / SMALI_ENTRY
        if not generated.is_file():
            raise FileNotFoundError(generated)
        OUTPUT.write_bytes(generated.read_bytes())

    print(f"Generated {OUTPUT}")
    return 0


if __name__ == "__main__":
    raise SystemExit(main())
