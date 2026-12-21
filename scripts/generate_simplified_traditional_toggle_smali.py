#!/usr/bin/env python3
"""Reproducibly compile the preference-aware native Simplified/Traditional key View."""

from __future__ import annotations

import argparse
import os
import subprocess
import tempfile
import zipfile
from pathlib import Path

ROOT = Path(__file__).resolve().parents[1]
SOURCE = ROOT / (
    "patches/java/com/google/android/inputmethod/pinyin/"
    "SimplifiedTraditionalToggleKeyView.java"
)
OUTPUT = ROOT / "patches/smali/SimplifiedTraditionalToggleKeyView.smali"
STUB = """package com.google.android.apps.inputmethod.libs.framework.keyboard;
import android.content.Context;
import android.util.AttributeSet;
import android.widget.FrameLayout;
public class SoftKeyView extends FrameLayout {
    public SoftKeyView(Context context) { super(context); }
    public SoftKeyView(Context context, AttributeSet attrs) { super(context, attrs); }
    public SoftKeyView(Context context, AttributeSet attrs, int style) {
        super(context, attrs, style);
    }
}
"""

PINNED_ACCESS_POINTS_STUB = """package com.google.android.apps.inputmethod.libs.framework.keyboard.widget;
import android.view.View;
import android.view.ViewGroup;
public class AccessPointsBar extends android.widget.LinearLayout {
    public AccessPointsBar(android.content.Context context, android.util.AttributeSet attrs) {
        super(context, attrs);
    }
    public View compatCreatePinnedView(ViewGroup parent, Object entry) { return null; }
    public void compatBindPinnedView(View view) {}
    public boolean compatHasSoftKeyViewListener() { return false; }
}
"""

ACCESS_POINTS_ORDER_STUB = """package com.google.android.inputmethod.pinyin;
import android.content.Context;
import java.util.List;
public final class AccessPointsOrder {
    public static List<String> currentPinnedIds() { return null; }
    public static Object currentEntry(String id) { return null; }
    public static void refreshHeaderPins(Context context) {}
    static boolean readLegacyToggle(Context context) { return true; }
}
"""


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
    with tempfile.TemporaryDirectory(prefix="sc-tc-toggle-smali-") as temporary:
        root = Path(temporary)
        stubs = []
        for relative, text in (
            ("com/google/android/apps/inputmethod/libs/framework/keyboard/SoftKeyView.java", STUB),
            ("com/google/android/apps/inputmethod/libs/framework/keyboard/widget/AccessPointsBar.java", PINNED_ACCESS_POINTS_STUB),
            ("com/google/android/inputmethod/pinyin/AccessPointsOrder.java", ACCESS_POINTS_ORDER_STUB),
        ):
            stub = root / "src" / relative
            stub.parent.mkdir(parents=True, exist_ok=True)
            stub.write_text(text, encoding="utf-8")
            stubs.append(str(stub))
        classes = root / "classes"
        dex = root / "dex"
        decoded = root / "decoded"
        classes.mkdir()
        dex.mkdir()
        subprocess.run(
            [str(javac), "-source", "7", "-target", "7", "-encoding", "UTF-8",
             "-bootclasspath", str(android_jar), "-d", str(classes), *stubs,
             str(SOURCE), str(SOURCE.with_name("HeaderMenuBackgroundView.java"))],
            check=True, env=env,
        )
        compiled = root / "toggle.jar"
        subprocess.run(
            [str(jar), "cf", str(compiled), "-C", str(classes), "."],
            check=True, env=env,
        )
        subprocess.run(
            [str(d8), "--min-api", "17", "--lib", str(android_jar),
             "--output", str(dex), str(compiled)],
            check=True, env=env,
        )
        tiny_apk = root / "toggle.apk"
        with zipfile.ZipFile(tiny_apk, "w", zipfile.ZIP_STORED) as archive:
            archive.write(dex / "classes.dex", "classes.dex")
        subprocess.run(
            [str(jdk / "bin/java.exe"), "-jar", str(apktool), "d", "-f",
             str(tiny_apk), "-o", str(decoded)],
            check=True, env=env,
        )
        package_dir = decoded / "smali/com/google/android/inputmethod/pinyin"
        generated = []
        for prefix in ("SimplifiedTraditionalToggleKeyView", "HeaderMenuBackgroundView"):
            generated.extend(sorted(package_dir.glob(f"{prefix}*.smali")))
        if not generated:
            raise FileNotFoundError(package_dir)
        output_names = {path.name for path in generated}
        for prefix in ("SimplifiedTraditionalToggleKeyView", "HeaderMenuBackgroundView"):
            for stale in OUTPUT.parent.glob(f"{prefix}*.smali"):
                if stale.name not in output_names:
                    stale.unlink()
        for source in generated:
            target = OUTPUT.parent / source.name
            target.write_bytes(source.read_bytes())
            print(f"Generated {target}")

    return 0
    return 0


if __name__ == "__main__":
    raise SystemExit(main())
