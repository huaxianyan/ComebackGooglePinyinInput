"""Gate: the shortcut entry lists must agree on both sides."""

from __future__ import annotations

import re
import sys
from pathlib import Path

ROOT = Path(__file__).resolve().parents[1]
KOTLIN = ROOT / (
    "modern-settings/compose-runtime/src/main/kotlin/com/google/android/inputmethod/"
    "pinyin/modernsettings/compose/QuickBarSetting.kt"
)
JAVA = ROOT / "patches/java/com/google/android/inputmethod/pinyin/AccessPointsOrder.java"


def java_array(source: str, name: str) -> list[str]:
    match = re.search(rf"private static final String\[\] {re.escape(name)} = \{{(.*?)\}};", source, re.S)
    if not match:
        raise AssertionError(f"Java source is missing {name}")
    constants = dict(re.findall(r'private static final String ([A-Z0-9_]+) = "([^"]+)";', source))
    values = []
    for literal, identifier in re.findall(r'"([^"]+)"|([A-Z][A-Z0-9_]*)', match.group(1)):
        values.append(literal or constants.get(identifier, identifier))
    return values


def java_int(source: str, name: str) -> int | None:
    match = re.search(rf"private static final int {re.escape(name)} = (\d+);", source)
    return int(match.group(1)) if match else None


def kotlin_const(source: str, name: str) -> str | None:
    match = re.search(rf'const val {re.escape(name)} = "([^"]+)"', source)
    return match.group(1) if match else None


def kotlin_int(source: str, name: str) -> int | None:
    match = re.search(rf"const val {re.escape(name)} = (\d+)", source)
    return int(match.group(1)) if match else None


def kotlin_catalog(source: str) -> list[tuple[str, bool, bool]]:
    constants = {}
    for name in ("LEGACY_PINNED_ID",):
        value = kotlin_const(source, name)
        if value:
            constants[name] = value
    start = source.index("val catalog: List<Entry> = listOf(")
    body = source[start:]
    end = body.index("\n    )\n")
    body = body[:end]
    pattern = re.compile(
        r'Entry\(\s*(?:"([^"]+)"|([A-Z_]+))\s*,\s*R\.string\.[a-z0-9_]+,\s*(true|false)'
        r'(?:\s*,\s*R\.string\.[a-z0-9_]+)?'
        r'(?:\s*,\s*pinned\s*=\s*(true|false))?\s*,?\s*\)',
        re.S,
    )
    entries = []
    for match in pattern.finditer(body):
        entry_id = match.group(1) or constants.get(match.group(2), "")
        if not entry_id:
            raise AssertionError(f"Unknown catalog id reference {match.group(2)}")
        entries.append((entry_id, match.group(3) == "true", match.group(4) == "true"))
    return entries


def main() -> int:
    kotlin = KOTLIN.read_text(encoding="utf-8")
    java = JAVA.read_text(encoding="utf-8")
    problems: list[str] = []

    catalog = kotlin_catalog(kotlin)
    catalog_ids = [entry[0] for entry in catalog]
    defaults = [entry[0] for entry in catalog if entry[1]]
    pinned_defaults = [entry[0] for entry in catalog if entry[2]]

    known = java_array(java, "KNOWN_IDS")
    java_defaults = java_array(java, "DEFAULT_ENABLED")
    java_pinned = java_array(java, "DEFAULT_PINNED")

    if catalog_ids != known:
        problems.append(
            "入口 id 顺序不一致：Kotlin=" + ", ".join(catalog_ids) + "；Java=" + ", ".join(known)
        )
    if defaults != java_defaults:
        problems.append(
            "默认开启项不一致：Kotlin=" + ", ".join(defaults) + "；Java=" + ", ".join(java_defaults)
        )
    if pinned_defaults != java_pinned:
        problems.append(
            "默认置顶项不一致：Kotlin="
            + ", ".join(pinned_defaults)
            + "；Java="
            + ", ".join(java_pinned)
        )

    kotlin_legacy = kotlin_const(kotlin, "LEGACY_PINNED_ID")
    java_legacy_match = re.search(r'LEGACY_PINNED_ID = "([^"]+)"', java)
    java_legacy = java_legacy_match.group(1) if java_legacy_match else None
    if kotlin_legacy is None or kotlin_legacy != java_legacy:
        problems.append(
            f"简繁置顶入口 id 不一致：Kotlin={kotlin_legacy}；Java={java_legacy}"
        )

    kotlin_max = kotlin_int(kotlin, "MAX_ENABLED")
    java_max = java_int(java, "MAX_ENABLED")
    if kotlin_max is None or java_max is None or kotlin_max != java_max:
        problems.append(
            f"快捷栏上限不一致：Kotlin MAX_ENABLED={kotlin_max}；Java MAX_ENABLED={java_max}"
        )
    else:
        if len(defaults) > java_max:
            problems.append(f"默认开启 {len(defaults)} 项，超过上限 {java_max}")
        if len(catalog_ids) < java_max:
            problems.append(f"入口总数 {len(catalog_ids)} 少于上限 {java_max}")

    kotlin_pin_max = kotlin_int(kotlin, "MAX_PINNED")
    java_pin_max = java_int(java, "MAX_PINNED")
    if kotlin_pin_max is None or java_pin_max is None or kotlin_pin_max != java_pin_max:
        problems.append(
            f"置顶上限不一致：Kotlin MAX_PINNED={kotlin_pin_max}；Java MAX_PINNED={java_pin_max}"
        )
    elif len(pinned_defaults) > java_pin_max:
        problems.append(f"默认置顶 {len(pinned_defaults)} 项，超过上限 {java_pin_max}")

    if problems:
        print("Shortcut entry lists disagree between the two sides:")
        for problem in problems:
            print(f"- {problem}")
        return 1
    print(f"OK: {len(catalog_ids)} entries, order, defaults and pinned contracts match on both sides")
    return 0


if __name__ == "__main__":
    sys.exit(main())
