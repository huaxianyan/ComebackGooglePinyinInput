#!/usr/bin/env python3
"""Guard the full-height, aligned iPhone-style Chinese 9-key layout."""

from __future__ import annotations

import argparse
import math
from pathlib import Path
import xml.etree.ElementTree as ET


ANDROID = "{http://schemas.android.com/apk/res/android}"
EXPECTED_POSITIONS = {
    "@id/iphone_9key_left_123": (0, 0),
    "@id/key_pos_9key_1": (0, 1),
    "@id/key_pos_9key_2": (0, 2),
    "@id/key_pos_9key_3": (0, 3),
    "@id/key_pos_del": (0, 4),
    "@id/iphone_9key_left_symbol": (1, 0),
    "@id/key_pos_9key_4": (1, 1),
    "@id/key_pos_9key_5": (1, 2),
    "@id/key_pos_9key_6": (1, 3),
    "@id/key_pos_move_cursor": (1, 4),
    "@id/iphone_9key_left_english": (2, 0),
    "@id/key_pos_9key_7": (2, 1),
    "@id/key_pos_9key_8": (2, 2),
    "@id/key_pos_9key_9": (2, 3),
    "@id/key_pos_shift": (2, 4),
    "@id/key_pos_bottom_symbol_1": (3, 0),
    "@id/key_pos_switch_to_next_language": (3, 1),
    "@id/key_pos_space": (3, 2),
}


def require(condition: bool, message: str) -> None:
    if not condition:
        raise RuntimeError(message)


def require_float(node: ET.Element, name: str, expected: float, message: str) -> None:
    raw = node.get(ANDROID + name)
    try:
        actual = float(raw.removesuffix("dip").removesuffix("dp"))
    except (AttributeError, ValueError):
        raise RuntimeError(f"{message}: got {raw!r}") from None
    require(math.isclose(actual, expected, rel_tol=0.0, abs_tol=1e-6), message)


def verify(decoded: Path) -> None:
    layout = ET.parse(decoded / "res/layout/keyboard_9key_input_area.xml").getroot()
    require(layout.tag == "GridLayout", "Chinese 9-key must use the aligned grid")
    require(layout.get(ANDROID + "columnCount") == "5", "Chinese 9-key must have five columns")
    require(layout.get(ANDROID + "rowCount") == "4", "Chinese 9-key must have four key rows below the header")
    require_float(layout, "layout_weight", 1000.0,
                  "The grid must fill the keyboard body instead of leaving an empty bottom band")
    require_float(layout, "layout_height", 0.0, "Grid must share its parent's weighted height")

    views = {
        node.get(ANDROID + "id"): node
        for node in layout
        if node.get(ANDROID + "id")
    }
    require(set(views) == set(EXPECTED_POSITIONS), "The grid must contain each of the 18 intended keys exactly once")
    for view_id, (row, column) in EXPECTED_POSITIONS.items():
        node = views[view_id]
        require(node.get(ANDROID + "layout_row") == str(row), f"Wrong row for {view_id}")
        require(node.get(ANDROID + "layout_column") == str(column), f"Wrong column for {view_id}")
        gravity = node.get(ANDROID + "layout_gravity")
        require(gravity in ("fill", "0x00000077", "119"), f"Key must fill its aligned cell: {view_id}")
        if column == 0:
            require_float(node, "layout_rowWeight", 1.0, f"Each row needs one height weight: {view_id}")
        else:
            require(ANDROID + "layout_rowWeight" not in node.attrib,
                    f"Row weight must be declared once: {view_id}")
        if row == 0:
            require_float(node, "layout_columnWeight", 1.0, f"Each column needs one width weight: {view_id}")
        else:
            require(ANDROID + "layout_columnWeight" not in node.attrib,
                    f"Column weight must be declared once: {view_id}")
    enter = views["@id/key_pos_shift"]
    require(enter.get(ANDROID + "layout_rowSpan") == "2", "The single enter key must span the last two rows")
    require("@id/key_pos_ime_action" not in views, "A duplicate enter key remains")

    body_inner = ET.parse(decoded / "res/layout/keyboard_9key_body_inner.xml").getroot()
    included_layouts = [node.get("layout") for node in body_inner.findall("include")]
    require(included_layouts == ["@layout/keyboard_9key_input_area"],
            "The full-height grid must be the only 9-key body include")

    left = ET.parse(decoded / "res/xml/keymapping_body_zh_cn_pinyin_9key_left_panel.xml").getroot()
    left_map = {node.get("view_id"): node.get("key_id") for node in left.findall(".//mapping")}
    require(left_map.get("@id/iphone_9key_left_123") == "@id/softkey_switch_to_non_prime_keyboard",
            "The top-left 123 key mapping changed")
    require(left_map.get("@id/iphone_9key_left_symbol") == "@id/softkey_switch_to_symbols",
            "The symbol-mode key mapping changed")
    require(left_map.get("@id/iphone_9key_left_english") == "@id/softkey_switch_to_en",
            "The English-mode key mapping changed")

    right = ET.parse(decoded / "res/xml/keymapping_body_zh_cn_pinyin_9key_right_panel.xml").getroot()
    default_right = right.find("./key_mapping")
    require(default_right is not None, "Missing default right-rail mappings")
    right_map = {node.get("view_id"): node.get("key_id") for node in default_right.findall("mapping")}
    require(right_map.get("@id/key_pos_del") == "@id/softkey_del", "Backspace mapping changed")
    require(right_map.get("@id/key_pos_move_cursor") == "@id/softkey_ci", "Separator mapping changed")
    require(right_map.get("@id/key_pos_shift") == "@id/softkey_enter", "Enter mapping changed")

    zh_map = ET.parse(decoded / "res/xml/keymapping_9key_zh.xml").getroot()
    comma = zh_map.find('./key_mapping/mapping[@view_id="@id/key_pos_9key_1"]')
    require(comma is not None and comma.get("key_id") == "@id/softkey_bottom_comma_zh",
            "The first center key must be the comma key")


def main() -> int:
    parser = argparse.ArgumentParser()
    parser.add_argument("decoded", type=Path)
    args = parser.parse_args()
    verify(args.decoded)
    print("full-height five-band iPhone-style Chinese 9-key layout verified")
    return 0


if __name__ == "__main__":
    raise SystemExit(main())
