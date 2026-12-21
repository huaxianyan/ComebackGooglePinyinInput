#!/usr/bin/env python3
"""Reproducibly compile the floating keyboard bridge.

Most of the classes compiled here only touch framework types. The access point
handler also implements an interface from the application's own framework
package, so that one contract is stubbed for javac and never packaged. These
files are the source of truth for `patches/smali/*.smali`, which
`apply_patches.py` injects into the decoded application.
"""

from __future__ import annotations

import argparse
import os
import subprocess
import tempfile
import zipfile
from pathlib import Path

ROOT = Path(__file__).resolve().parents[1]
PACKAGE_DIR = "com/google/android/inputmethod/pinyin"
SOURCES = [
    ROOT / f"patches/java/{PACKAGE_DIR}/FloatingKeyboardCompat.java",
    ROOT / f"patches/java/{PACKAGE_DIR}/FloatingKeyboardHandle.java",
    ROOT / f"patches/java/{PACKAGE_DIR}/FloatingKeyboardEditView.java",
    ROOT / f"patches/java/{PACKAGE_DIR}/FloatingCardShadow.java",
    ROOT / f"patches/java/{PACKAGE_DIR}/ClipboardDismissAlign.java",
    ROOT / f"patches/java/{PACKAGE_DIR}/AccessPointsOrder.java",
    ROOT / f"patches/java/{PACKAGE_DIR}/FloatingAccessPointHandler.java",
    ROOT / f"patches/java/{PACKAGE_DIR}/ClipboardHistoryCompat.java",
    ROOT / f"patches/java/{PACKAGE_DIR}/SensitiveClipboardCompat.java",
    ROOT / f"patches/java/{PACKAGE_DIR}/ClipboardPanelCompat.java",
    ROOT / f"patches/java/{PACKAGE_DIR}/ClipboardAccessPointHandler.java",
    ROOT / f"patches/java/{PACKAGE_DIR}/SimplifiedTraditionalAccessPointHandler.java",
]
OUTPUT_DIR = ROOT / "patches/smali"
# Anonymous and nested classes compile to their own files; copying only the top level class leaves
# the app crashing with ClassNotFoundException at runtime.
SMALI_PREFIXES = [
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
]

# Only the contract the handler implements: enough for javac, never packaged.
ACCESS_POINTS_STUB = """
package com.google.android.apps.inputmethod.libs.framework.core;

import java.util.Map;

public class AccessPointsManager {
    public interface IAccessPointFeatureHandler {
        boolean closeFeature(String id);
        boolean launchFeature(String id, Map<String, Object> args);
    }

    public void a(IAccessPointFeatureHandler handler) {
    }

    public void collapseAccessPoints() {
    }
}
"""

GOOGLE_INPUT_METHOD_SERVICE_STUB = """
package com.google.android.apps.inputmethod.libs.framework.core;

public class GoogleInputMethodService extends android.inputmethodservice.InputMethodService {
    public final void c() {
    }
}
"""

FLOATING_REBUILD_STUB = """
package com.google.android.inputmethod.pinyin;

import com.google.android.apps.inputmethod.libs.framework.core.GoogleInputMethodService;

public class FloatingRebuild {
    public static void request(GoogleInputMethodService service) {
    }
}
"""

I_KEYBOARD_THEME_STUB = """
package com.google.android.apps.inputmethod.libs.framework.keyboard;

public interface IKeyboardTheme {
    void applyToContext(android.content.Context context);
    String getResourceCacheKey();
    String getViewStyleCacheKey();
}
"""

PINYIN_IME_STUB = """
package com.google.android.inputmethod.pinyin;

public class PinyinIME extends android.inputmethodservice.InputMethodService {
    protected final com.google.android.apps.inputmethod.libs.framework.keyboard.IKeyboardTheme
            a() { return null; }
}
"""

PINNED_HEADER_STUB = """package com.google.android.inputmethod.pinyin;
final class SimplifiedTraditionalToggleKeyView {
    static void refreshAllPins() {}
    static boolean hasActiveHeader() { return false; }
    static boolean toggleFromAccessPoint() { return false; }
}
"""

STUB_FILES = {
    "AccessPointsManager.java": ACCESS_POINTS_STUB,
    "GoogleInputMethodService.java": GOOGLE_INPUT_METHOD_SERVICE_STUB,
    "FloatingRebuild.java": FLOATING_REBUILD_STUB,
    "IKeyboardTheme.java": I_KEYBOARD_THEME_STUB,
    "PinyinIME.java": PINYIN_IME_STUB,
    "SimplifiedTraditionalToggleKeyView.java": PINNED_HEADER_STUB,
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
    for path in (*SOURCES, android_jar, javac, jar, d8, apktool):
        if not path.exists():
            raise FileNotFoundError(path)

    env = os.environ.copy()
    env["JAVA_HOME"] = str(jdk)
    env["PATH"] = str(jdk / "bin") + os.pathsep + env.get("PATH", "")
    with tempfile.TemporaryDirectory(prefix="system-auto-theme-smali-") as temporary:
        root = Path(temporary)
        classes = root / "classes"
        dex = root / "dex"
        decoded = root / "decoded"
        classes.mkdir()
        dex.mkdir()
        stub_classes = root / "stub-classes"
        stub_classes.mkdir()
        stub_dir = root / "stubs"
        stub_dir.mkdir(parents=True, exist_ok=True)
        stub_sources = []
        for name, text in STUB_FILES.items():
            target = stub_dir / name
            target.write_text(text.strip() + chr(10), encoding="utf-8")
            stub_sources.append(str(target))
        subprocess.run(
            [str(javac), "-encoding", "UTF-8", "-source", "7", "-target", "7",
             "-bootclasspath", str(android_jar), "-d", str(stub_classes), *stub_sources],
            check=True, env=env,
        )
        contract = root / "native-contracts.jar"
        subprocess.run(
            [str(jar), "cf", str(contract), "-C", str(stub_classes), "."],
            check=True, env=env,
        )
        subprocess.run(
            [str(javac), "-encoding", "UTF-8", "-source", "7", "-target", "7",
             "-bootclasspath", str(android_jar), "-classpath", str(contract),
             "-d", str(classes), *[str(source) for source in SOURCES]],
            check=True, env=env,
        )
        compiled = root / "system-auto-theme.jar"
        # Pack the whole output tree: jar on Windows rejects forward slashes in entry names.
        subprocess.run(
            [str(jar), "cf", str(compiled), "-C", str(classes), "."],
            check=True, env=env,
        )
        subprocess.run(
            [str(d8), "--min-api", "17", "--lib", str(android_jar),
             "--output", str(dex), str(compiled)],
            check=True, env=env,
        )
        tiny_apk = root / "system-auto-theme.apk"
        with zipfile.ZipFile(tiny_apk, "w", zipfile.ZIP_STORED) as archive:
            archive.write(dex / "classes.dex", "classes.dex")
        subprocess.run(
            [str(jdk / "bin/java.exe"), "-jar", str(apktool), "d", "-f",
             str(tiny_apk), "-o", str(decoded)],
            check=True, env=env,
        )
        generated_dir = decoded / "smali" / PACKAGE_DIR
        written = 0
        recognized = set()
        for generated in sorted(generated_dir.glob("*.smali")):
            if not any(
                generated.stem == prefix or generated.stem.startswith(prefix + "$")
                for prefix in SMALI_PREFIXES
            ):
                continue
            recognized.add(generated.name)
            (OUTPUT_DIR / generated.name).write_bytes(generated.read_bytes())
            print(f"Generated {OUTPUT_DIR / generated.name}")
            written += 1
        for stale in sorted(OUTPUT_DIR.glob("*.smali")):
            if not any(
                stale.stem == prefix or stale.stem.startswith(prefix + "$")
                for prefix in SMALI_PREFIXES
            ):
                continue
            if stale.name not in recognized:
                stale.unlink()
                print(f"Removed {stale}")
        if written == 0:
            raise FileNotFoundError(generated_dir)
    return 0


if __name__ == "__main__":
    raise SystemExit(main())
