#!/usr/bin/env python3
"""Compile the API 30 Inline bridge against platform contracts and refresh its patch Smali."""

from __future__ import annotations

import argparse
import os
import shutil
import subprocess
import tempfile
import zipfile
from pathlib import Path

ROOT = Path(__file__).resolve().parents[1]
INLINE_SOURCE = ROOT / "patches/java/com/google/android/inputmethod/pinyin/InlineAutofillCompat.java"
PLATFORM_SOURCES = ROOT / "patches/java/com/google/android/inputmethod/pinyin/headerplatform"
OUTPUT_DIR = ROOT / "patches/smali"
# The androidx autofill-inline types are vendored as Smali under patches/smali/androidx-inline,
# so the APK never needs a jar at runtime. Compiling this class does need their declarations,
# though. The generator used to expect a jar built by a helper module under work/, which nothing
# in the build ever produced -- so the generator could not run at all on a clean checkout.
# Declaring the used surface here, like the legacy stubs below, keeps it self-contained.
ANDROIDX_STUBS = {
    # Signatures copied from the vendored Smali, not invented: a wrong return type or parameter
    # makes javac emit a call to a descriptor that does not exist at runtime (NoSuchMethodError).
    # ViewStyle.Builder inherits the setters from BaseBuilder, which is why the real bytecode needs
    # a check-cast after each one.
    "androidx/autofill/inline/common/BundledStyle.java": r"""
package androidx.autofill.inline.common;
public class BundledStyle {
}
""",
    "androidx/autofill/inline/common/ViewStyle.java": r"""
package androidx.autofill.inline.common;
public class ViewStyle extends BundledStyle {
    // Generic on purpose. The setters return T so the chain stays on Builder in Java, while the
    // erased descriptor returns BaseBuilder and the compiler inserts a check-cast -- which is
    // exactly what the vendored Smali calls.
    public static class BaseBuilder<T extends BaseBuilder<T>> {
        public T setBackgroundColor(int color) { return null; }
        public T setPadding(int left, int top, int right, int bottom) { return null; }
        public T setLayoutMargin(int start, int top, int end, int bottom) { return null; }
    }
    public static final class Builder extends BaseBuilder<Builder> {
        public ViewStyle build() { return null; }
    }
}
""",
    "androidx/autofill/inline/common/TextViewStyle.java": r"""
package androidx.autofill.inline.common;
public class TextViewStyle extends BundledStyle {
    public static class Builder {
        public Builder setTextColor(int color) { return this; }
        public Builder setTextSize(float size) { return this; }
        public TextViewStyle build() { return null; }
    }
}
""",
    "androidx/autofill/inline/UiVersions.java": r"""
package androidx.autofill.inline;
import android.os.Bundle;
public final class UiVersions {
    public interface Style {
    }
    public static StylesBuilder newStylesBuilder() { return null; }
    public static class StylesBuilder {
        public StylesBuilder addStyle(Style style) { return this; }
        public Bundle build() { return null; }
    }
}
""",
    "androidx/autofill/inline/v1/InlineSuggestionUi.java": r"""
package androidx.autofill.inline.v1;
import androidx.autofill.inline.UiVersions;
import androidx.autofill.inline.common.BundledStyle;
import androidx.autofill.inline.common.TextViewStyle;
import androidx.autofill.inline.common.ViewStyle;
public final class InlineSuggestionUi {
    public static Style.Builder newStyleBuilder() { return null; }
    public static final class Style extends BundledStyle implements UiVersions.Style {
        public static class Builder {
            public Builder setChipStyle(ViewStyle style) { return this; }
            public Builder setSingleIconChipStyle(ViewStyle style) { return this; }
            public Builder setTitleStyle(TextViewStyle style) { return this; }
            public Builder setSubtitleStyle(TextViewStyle style) { return this; }
            public Style build() { return null; }
        }
    }
}
""",
}

LEGACY_THEME_STUBS = {
    # Compile-only: the real class ships from patches/java, and only InlineAutofillCompat*
    # is copied out of the generated Smali, so this declaration never reaches the APK.
    "com/google/android/inputmethod/pinyin/FloatingKeyboardCompat.java": r"""
package com.google.android.inputmethod.pinyin;
public final class FloatingKeyboardCompat {
    public interface EditModeListener { void onEditModeChanged(boolean editing); }
    public static void setEditModeListener(EditModeListener listener) { }
    public static float currentCardScale(android.content.Context context) { return 1f; }
    public static boolean isEditing() { return false; }
    public static float minCardScale() { return 0.5f; }
    public static float maxCardScale() { return 0.92f; }
}
""",
    "com/google/android/apps/inputmethod/libs/framework/keyboard/IKeyboardTheme.java": r"""
package com.google.android.apps.inputmethod.libs.framework.keyboard;
public interface IKeyboardTheme {
    void applyToContext(android.content.Context context);
    String getResourceCacheKey();
    String getViewStyleCacheKey();
}
""",
    "com/google/android/inputmethod/pinyin/PinyinIME.java": r"""
package com.google.android.inputmethod.pinyin;
public class PinyinIME extends android.inputmethodservice.InputMethodService {
    protected final com.google.android.apps.inputmethod.libs.framework.keyboard.IKeyboardTheme
            a() { return null; }
}
""",
    # Both ship as Smali only, no Java source, so declare them here for compilation.
    "com/google/android/inputmethod/pinyin/InlineAutofillFeedbackCompat.java": r"""
package com.google.android.inputmethod.pinyin;
import android.view.View;
public final class InlineAutofillFeedbackCompat {
    public static void perform(View view) {
    }
}
""",
    "com/google/android/inputmethod/pinyin/ViewFrameRateCompat.java": r"""
package com.google.android.inputmethod.pinyin;
import android.view.View;
public final class ViewFrameRateCompat {
    public static void requestHigh(View view, boolean high) {
    }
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
    platform_sources = sorted(
        path for path in PLATFORM_SOURCES.glob("*.java")
        if path.name != "ClipboardHeaderModule.java"
    )
    for path in [INLINE_SOURCE, android_jar, javac, jar, d8, apktool,
                 *platform_sources]:
        if not path.exists(): raise FileNotFoundError(path)
    environment = os.environ.copy()
    environment["JAVA_HOME"] = str(jdk)
    environment["PATH"] = str(jdk / "bin") + os.pathsep + environment.get("PATH", "")

    with tempfile.TemporaryDirectory(prefix="inline-autofill-smali-") as temporary:
        root = Path(temporary)
        classes = root / "classes"
        dex = root / "dex"
        decoded = root / "decoded"
        classes.mkdir(); dex.mkdir()
        stub_sources = []
        for relative, source in LEGACY_THEME_STUBS.items():
            stub = root / "stubs" / relative
            stub.parent.mkdir(parents=True, exist_ok=True)
            stub.write_text(source, encoding="utf-8")
            stub_sources.append(stub)

        # Androidx stubs go to their own directory. They are compile-time declarations only: the
        # runtime classes already ship as Smali under patches/smali/androidx-inline, so letting
        # them into the main jar would put a second copy in the APK.
        stub_classes = root / "stub-classes"
        stub_classes.mkdir()
        androidx_sources = []
        for relative, source in ANDROIDX_STUBS.items():
            stub = root / "androidx-stubs" / relative
            stub.parent.mkdir(parents=True, exist_ok=True)
            stub.write_text(source, encoding="utf-8")
            androidx_sources.append(stub)
        subprocess.run(
            [str(javac), "-source", "8", "-target", "8", "-bootclasspath",
             str(android_jar), "-d", str(stub_classes),
             *[str(path) for path in androidx_sources]],
            check=True, env=environment,
        )

        subprocess.run(
            [str(javac), "-source", "8", "-target", "8", "-bootclasspath",
             str(android_jar), "-classpath", str(stub_classes),
             "-d", str(classes), str(INLINE_SOURCE),
             *[str(path) for path in platform_sources],
             *[str(path) for path in stub_sources]],
            check=True, env=environment,
        )
        compiled = root / "inline.jar"
        subprocess.run([str(jar), "cf", str(compiled), "-C", str(classes), "."],
                       check=True, env=environment)
        subprocess.run(
            [str(d8), "--min-api", "30", "--lib", str(android_jar),
             "--classpath", str(stub_classes), "--output", str(dex), str(compiled)],
            check=True, env=environment,
        )
        apk = root / "inline.apk"
        with zipfile.ZipFile(apk, "w", zipfile.ZIP_STORED) as archive:
            archive.write(dex / "classes.dex", "classes.dex")
        subprocess.run(
            [str(jdk / "bin/java.exe"), "-jar", str(apktool), "d", "-f",
             str(apk), "-o", str(decoded)], check=True, env=environment,
        )
        generated = decoded / "smali/com/google/android/inputmethod/pinyin"
        files = sorted(generated.glob("InlineAutofillCompat*.smali"))
        if not files: raise RuntimeError("InlineAutofillCompat Smali was not generated")
        for old in OUTPUT_DIR.glob("InlineAutofillCompat*.smali"):
            old.unlink()
        for source in files:
            shutil.copyfile(source, OUTPUT_DIR / source.name)
    print(f"Generated {len(files)} Inline Autofill bridge Smali files")
    return 0


if __name__ == "__main__":
    raise SystemExit(main())
