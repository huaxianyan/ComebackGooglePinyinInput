"""Gate: the landscape card's width comes from the portrait screen width, not a stored ratio.

The card used to persist `portrait_ratio`, measured from whatever layout was up in portrait, and
multiply the landscape height by it. A password field adds a number row, the measurement changed,
and every later landscape show came out with a different width. Two things keep that from coming
back:

  - nothing measures or persists a ratio any more;
  - the width is the screen's short side, which does not depend on the layout.

Source only, no decoded tree needed.
"""

from __future__ import annotations

import re
import sys
from pathlib import Path

ROOT = Path(__file__).resolve().parent.parent
PKG = ROOT / "patches/java/com/google/android/inputmethod/pinyin"
COMPAT = PKG / "FloatingKeyboardCompat.java"
COMPAT_SMALI = ROOT / "patches/smali/FloatingKeyboardCompat.smali"
COMPOSE = (
    ROOT
    / "modern-settings/compose-runtime/src/main/kotlin/com/google/android/inputmethod/pinyin"
    / "modernsettings/compose"
)
KOTLIN_SETTING = COMPOSE / "FloatingKeyboardSetting.kt"
STRINGS = ROOT / "modern-settings/compose-runtime/src/main/res/values/strings.xml"
STRINGS_ZH = ROOT / "modern-settings/compose-runtime/src/main/res/values-zh/strings.xml"

RATIO_KEY = "portrait_ratio"
FOLLOW_PORTRAIT_KEY = "follow_portrait_in_landscape"


def body_of(text: str, signature: str) -> str | None:
    """取出一个 Java 方法的函数体，按花括号配平。"""
    start = text.find(signature)
    if start < 0:
        return None
    brace = text.find("{", start)
    if brace < 0:
        return None
    depth = 0
    for index in range(brace, len(text)):
        if text[index] == "{":
            depth += 1
        elif text[index] == "}":
            depth -= 1
            if depth == 0:
                return text[brace:index + 1]
    return None


def main() -> int:
    problems = []

    compat = COMPAT.read_text(encoding="utf-8")
    smali = COMPAT_SMALI.read_text(encoding="utf-8", errors="replace")
    kotlin_setting = KOTLIN_SETTING.read_text(encoding="utf-8")

    for source, name in ((compat, COMPAT.name), (smali, COMPAT_SMALI.name),
                         (kotlin_setting, KOTLIN_SETTING.name)):
        if RATIO_KEY in source:
            problems.append(
                f"{name} 仍在用 {RATIO_KEY}；这个值测于当时的布局，横屏宽度会随输入过的字段变化"
            )

    aspect = body_of(compat, "private static void applyAspectWidth(View area, View decor)")
    if aspect is None:
        problems.append("找不到 applyAspectWidth，门禁无法判断横屏宽度来源")
    else:
        if "portraitWidth(area)" not in aspect:
            problems.append(
                "applyAspectWidth 没有取 portraitWidth；横屏宽度会回到「高度乘比例」的旧路径"
            )
        if re.search(r"getFloat\(|getInt\(", aspect):
            problems.append(
                "applyAspectWidth 自己读偏好里的比例；宽度会随写入时机变化"
            )

    portrait_width = body_of(compat, "private static int portraitWidth(View area)")
    if portrait_width is None:
        problems.append("找不到 portraitWidth")
    else:
        if not re.search(r"Math\.min\(\s*\w+\.widthPixels\s*,\s*\w+\.heightPixels\s*\)",
                         portrait_width):
            problems.append(
                "portraitWidth 没有取显示器的短边；换成分屏或其它形态后宽度会与竖屏对不上"
            )

    problems.extend(check_follow_portrait_key(compat, kotlin_setting))
    problems.extend(check_settings_copy())

    if problems:
        print("Floating card width contract is broken:")
        for item in problems:
            print(f"- {item}")
        return 1
    print("OK: width is the portrait screen width, no measured ratio, copy matches")
    return 0


def check_follow_portrait_key(compat: str, kotlin: str) -> list[str]:
    """开关的键名两侧各一份，漂移会让设置页开关写到一个没人读的地方。"""
    java = re.search(rf'KEY_FOLLOW_PORTRAIT\s*=\s*"([^"]+)"', compat)
    kotlin_match = re.search(rf'FOLLOW_PORTRAIT_KEY\s*=\s*"([^"]+)"', kotlin)
    if java is None or kotlin_match is None:
        return ["follow_portrait 键名在 Java 或 Kotlin 侧缺失"]
    if java.group(1) != kotlin_match.group(1):
        return [
            f"follow_portrait 键名不一致：Java={java.group(1)}，Kotlin={kotlin_match.group(1)}"
        ]
    if java.group(1) != FOLLOW_PORTRAIT_KEY:
        return [f"follow_portrait 键名已改为 {java.group(1)}，需要同步更新本门禁"]
    return []


def check_settings_copy() -> list[str]:
    """开关说明曾写着「需先在竖屏打开过一次」，现在不再需要这一步。"""
    problems = []
    for path, phrases in (
        (STRINGS, ("width-to-height ratio", "measured once")),
        (STRINGS_ZH, ("宽高比", "先在竖屏")),
    ):
        text = path.read_text(encoding="utf-8")
        summary = re.search(
            r'<string name="modern_settings_follows_portrait_summary">([^<]*)</string>', text
        )
        if summary is None:
            problems.append(f"{path.name}: 找不到 follows_portrait_summary")
            continue
        for phrase in phrases:
            if phrase in summary.group(1):
                problems.append(
                    f"{path.name}: 开关说明仍写着「{phrase}」；横屏不再测量比例，也不需要竖屏预热"
                )
    return problems


if __name__ == "__main__":
    sys.exit(main())
