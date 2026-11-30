"""Gate: floating-card and one-handed exclusion, plus the card's scale and edit-mode exits.

The exclusion used to live only in the settings screen's callback, so the toolbar entry bypassed
it and both modes could be on at once. Two write paths exist and neither goes through the other:

  settings screen -> Kotlin FloatingKeyboardSetting.setEnabled
  toolbar entry   -> Java FloatingKeyboardCompat.setEnabled

So both must clear one_handed_mode, and this script asserts each of them does. A later reader who
finds only the Java half must not delete the Kotlin half.

Source only, no decoded tree needed.
"""

from __future__ import annotations

import re
import sys
from pathlib import Path

ROOT = Path(__file__).resolve().parent.parent
PKG = ROOT / "patches/java/com/google/android/inputmethod/pinyin"
COMPAT = PKG / "FloatingKeyboardCompat.java"
HANDLER = PKG / "FloatingAccessPointHandler.java"
COMPOSE = (
    ROOT
    / "modern-settings/compose-runtime/src/main/kotlin/com/google/android/inputmethod/pinyin"
    / "modernsettings/compose"
)
SETTINGS = COMPOSE / "ModernSettingsActivity.kt"
KOTLIN_SETTING = COMPOSE / "FloatingKeyboardSetting.kt"

ONE_HANDED_KEY = "one_handed_mode"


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
    set_enabled = body_of(compat, "public static void setEnabled(Context context, boolean enabled)")
    if set_enabled is None:
        problems.append(f"{COMPAT.name}: 找不到 setEnabled(Context, boolean)")
    else:
        # The key also appears when reading. Assert the write that turns it off.
        writes = re.search(
            r'putString\(\s*"' + ONE_HANDED_KEY + r'"\s*,\s*"0"\s*\)', set_enabled
        ) or re.search(
            rf'putString\(\s*{ONE_HANDED_KEY}\s*,\s*"{ONE_HANDED_KEY}"\s*\)', set_enabled
        )
        if not writes:
            problems.append(
                "FloatingKeyboardCompat.setEnabled 没有把 one_handed_mode 写成关闭；"
                "互斥失效，两种模式可以同时开着"
            )

    handler = HANDLER.read_text(encoding="utf-8")
    launch = body_of(handler, "public boolean launchFeature(String feature, Map<String, Object> args)")
    if launch is None:
        problems.append(f"{HANDLER.name}: 找不到 launchFeature")
    else:
        if "FloatingKeyboardCompat.setEnabled" not in launch:
            problems.append(
                "FloatingAccessPointHandler.launchFeature 没有走 setEnabled；"
                "工具栏入口会绕过互斥"
            )
        # Writing prefs here would skip the cleanup inside setEnabled.
        if re.search(r"\.edit\(\)", launch):
            problems.append(
                "FloatingAccessPointHandler.launchFeature 自己写偏好；"
                "应该在 setEnabled 里统一处理"
            )

    # The settings screen goes through Kotlin, not the Java compat, so it needs its own
    # exclusion.
    settings = SETTINGS.read_text(encoding="utf-8")
    if "setOneHandedModeIndex(0)" not in settings:
        problems.append(
            "ModernSettingsActivity 开悬浮时没有清单手；设置页走 Kotlin 的 "
            "FloatingKeyboardSetting.setEnabled，不经过 Java 侧的互斥"
        )

    kotlin_setting = KOTLIN_SETTING.read_text(encoding="utf-8")
    kotlin_enabled = body_of(kotlin_setting, "fun setEnabled(context: Context, enabled: Boolean)")
    if kotlin_enabled is not None and ONE_HANDED_KEY in kotlin_enabled:
        problems.append(
            "FloatingKeyboardSetting.setEnabled 也清起了单手；两条路径各写一份会让"
            "互斥规则分散，应只在 UI 回调或 Java 侧其中一处"
        )

    problems.extend(check_scale_constants())
    problems.extend(check_edit_mode_exits(compat))

    if problems:
        print("Floating keyboard contract is broken:")
        for item in problems:
            print(f"- {item}")
        return 1
    print("OK: both entries exclude one-handed, scale constants match, edit mode exits are wired")
    return 0


def java_float(text: str, name: str) -> float | None:
    match = re.search(rf"{name}\s*=\s*([0-9.]+)f", text)
    return float(match.group(1)) if match else None


def kotlin_float(text: str, name: str) -> float | None:
    match = re.search(rf"{name}\s*=\s*([0-9.]+)f", text)
    return float(match.group(1)) if match else None


def check_scale_constants() -> list[str]:
    """缩放范围在 Java 和 Kotlin 各一份，漂移会让设置页滑块拖到键盘不支持的值。"""
    problems = []
    java = COMPAT.read_text(encoding="utf-8")
    kotlin = KOTLIN_SETTING.read_text(encoding="utf-8")
    for name in ("MIN_SCALE", "MAX_SCALE", "DEFAULT_SCALE"):
        left = java_float(java, name)
        right = kotlin_float(kotlin, name)
        if left is None or right is None:
            problems.append(f"{name} 在 Java 或 Kotlin 侧缺失")
        elif abs(left - right) > 1e-6:
            problems.append(f"{name} 两侧不一致：Java={left}，Kotlin={right}")
    return problems


def check_edit_mode_exits(compat: str) -> list[str]:
    """编辑模式是悬浮专属状态，卡片重建或键盘收起后必须退出，否则叠层留在旧几何上。"""
    problems = []
    for signature, why in (
        ("public static void onKeyboardHidden()", "键盘收起"),
        ("public static void onCardRebuilt(InputMethodService service)", "输入视图重建"),
    ):
        body = body_of(compat, signature)
        if body is None:
            problems.append(f"找不到 {signature.split('(')[0].split()[-1]}，{why}时不会退出编辑态")
        elif "leaveEditMode" not in body:
            problems.append(f"{signature.split('(')[0].split()[-1]} 没有调用 leaveEditMode，{why}后叠层会留在旧几何上")
    return problems


if __name__ == "__main__":
    sys.exit(main())
