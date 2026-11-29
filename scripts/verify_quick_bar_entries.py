"""门禁：快捷栏入口的两份清单必须一致。

入口 ids 在两侧各有一份手抄：Kotlin 的 `QuickBarSetting.catalog`（设置页显示什么）和
Java 的 `KNOWN_IDS`（原生侧认哪些、新 id 落在哪）。两份没有编译期关联，只有注释互相点名。

漂移的后果很实际：只在 Kotlin 加一个入口，Java 侧会把它当未知 id 原样透传，顺序落在队尾；
只在 Java 加，设置页根本看不到那个开关。两边都不报错，用户只会觉得「设置里没有这一项」。
"""

from __future__ import annotations

import re
import sys
from pathlib import Path

ROOT = Path(__file__).resolve().parent.parent
KOTLIN = (
    ROOT
    / "modern-settings/compose-runtime/src/main/kotlin/com/google/android/inputmethod/pinyin"
    / "modernsettings/compose/QuickBarSetting.kt"
)
JAVA = ROOT / "patches/java/com/google/android/inputmethod/pinyin/AccessPointsOrder.java"


def kotlin_catalog() -> list[tuple[str, bool]]:
    """[(id, enabled)]，按 catalog 里的出现顺序。"""
    text = KOTLIN.read_text(encoding="utf-8")
    start = text.index("val catalog: List<Entry> = listOf(")
    end = text.index("\n    )", start)
    body = text[start:end]

    entries = []
    # Entry("id", R.string.x, true) 或跨行的 Entry("id", R.string.x, true, R.string.y)
    for match in re.finditer(r'Entry\(\s*"([a-z_]+)"\s*,\s*R\.string\.[a-z_]+', body):
        # 找这个 Entry 调用里的布尔字面量（enabled 是第三个参数）
        tail = body[match.end():]
        enabled_match = re.search(r",\s*(true|false)", tail)
        enabled = enabled_match is not None and enabled_match.group(1) == "true"
        entries.append((match.group(1), enabled))
    return entries


def java_max_enabled() -> int | None:
    text = JAVA.read_text(encoding="utf-8")
    match = re.search(r"MAX_ENABLED\s*=\s*(\d+)", text)
    return int(match.group(1)) if match else None


def kotlin_max_enabled() -> int | None:
    text = KOTLIN.read_text(encoding="utf-8")
    match = re.search(r"MAX_ENABLED\s*=\s*(\d+)", text)
    return int(match.group(1)) if match else None


def java_array(name: str) -> list[str]:
    text = JAVA.read_text(encoding="utf-8")
    start = text.index(f"private static final String[] {name} = {{")
    end = text.index("};", start)
    return re.findall(r'"([a-z_]+)"', text[start:end])


def main() -> int:
    catalog = kotlin_catalog()
    known = java_array("KNOWN_IDS")
    defaults = java_array("DEFAULT_ENABLED")

    problems = []

    catalog_ids = [i for i, _ in catalog]
    if not catalog_ids:
        problems.append("Kotlin catalog 里没解析出任何入口，门禁配置有误")
    if not known:
        problems.append("Java KNOWN_IDS 没解析出任何入口，门禁配置有误")

    if catalog_ids and known and catalog_ids != known:
        problems.append(
            "两侧顺序或内容不一致：\n"
            f"    QuickBarSetting.catalog = {catalog_ids}\n"
            f"    AccessPointsOrder.KNOWN_IDS = {known}"
        )

    catalog_on = [i for i, on in catalog if on]
    if catalog_on and defaults and catalog_on != defaults:
        problems.append(
            "两侧默认开启项不一致：\n"
            f"    QuickBarSetting.catalog 里 true 的 = {catalog_on}\n"
            f"    AccessPointsOrder.DEFAULT_ENABLED = {defaults}"
        )

    # 上限两侧各一份常量，只比对默认数不够：把任意一侧改成 5 时这里仍会通过。
    java_max = java_max_enabled()
    kotlin_max = kotlin_max_enabled()
    if java_max is None or kotlin_max is None:
        problems.append("两侧至少有一处没有 MAX_ENABLED 常量")
    elif java_max != kotlin_max:
        problems.append(
            f"两侧上限不一致：Java MAX_ENABLED={java_max}，Kotlin MAX_ENABLED={kotlin_max}"
        )
    else:
        if len(defaults) > java_max:
            problems.append(f"默认开启 {len(defaults)} 项，超过上限 {java_max}")
        if len(catalog_ids) < java_max:
            problems.append(
                f"入口总数 {len(catalog_ids)} 少于上限 {java_max}，上限永远开不满"
            )

    if problems:
        print("快捷栏入口清单两侧不一致：")
        for p in problems:
            print(f"- {p}")
        return 1
    print(f"OK: {len(catalog_ids)} 个入口，两侧顺序与默认开启一致")
    return 0


if __name__ == "__main__":
    sys.exit(main())
