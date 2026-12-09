#!/usr/bin/env python3
"""Guard the five-column iPhone-style Chinese 9-key view and action mapping."""

from __future__ import annotations

import argparse
from pathlib import Path
import xml.etree.ElementTree as ET


ANDROID = "{http://schemas.android.com/apk/res/android}"


def require(condition: bool, message: str) -> None:
    if not condition:
        raise RuntimeError(message)


def verify(decoded: Path) -> None:
    layout = ET.parse(decoded / "res/layout/keyboard_9key_input_area.xml").getroot()
    require(layout.tag == "GridLayout", "Chinese 9-key must use the five-column grid")
    require(layout.get(ANDROID + "columnCount") == "5", "Chinese 9-key must have five columns")
    require(layout.get(ANDROID + "rowCount") == "4", "Chinese 9-key must have four aligned rows")

    views = {
        node.get(ANDROID + "id"): node
        for node in layout
        if node.get(ANDROID + "id")
    }
    expected_positions = {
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
    for view_id, (row, column) in expected_positions.items():
        node = views.get(view_id)
        require(node is not None, f"Missing 9-key view: {view_id}")
        require(node.get(ANDROID + "layout_row") == str(row), f"Wrong row for {view_id}")
        require(node.get(ANDROID + "layout_column") == str(column), f"Wrong column for {view_id}")
        require((ANDROID + "layout_rowWeight" in node.attrib) == (column == 0),
                f"Row sizing must be declared once for {view_id}")
        require((ANDROID + "layout_columnWeight" in node.attrib) == (row == 0),
                f"Column sizing must be declared once for {view_id}")

    enter = views["@id/key_pos_shift"]
    require(enter.get(ANDROID + "layout_rowSpan") == "2", "Enter must span the last two rows")
    require(ANDROID + "layout_rowWeight" not in enter.attrib,
            "Spanning enter key must not distort the row heights")
    space = views["@id/key_pos_space"]
    require(space.get(ANDROID + "layout_columnSpan") == "2", "Space must span the two center columns")
    require(ANDROID + "layout_columnWeight" not in space.attrib,
            "Spanning space key must not distort the column widths")
    require("@id/key_pos_ime_action" not in views, "Duplicate bottom-row enter view remains")

    left = ET.parse(decoded / "res/xml/keymapping_body_zh_cn_pinyin_9key_left_panel.xml").getroot()
    left_map = {node.get("view_id"): node.get("key_id") for node in left.findall(".//mapping")}
    expected_left = {
        "@id/iphone_9key_left_123": "@id/softkey_switch_to_non_prime_keyboard",
        "@id/iphone_9key_left_symbol": "@id/softkey_bottom_comma_zh_popup_settings",
        "@id/iphone_9key_left_english": "@id/softkey_switch_to_en",
    }
    for view_id, key_id in expected_left.items():
        require(left_map.get(view_id) == key_id, f"Unexpected left key mapping: {view_id}")

    right = ET.parse(decoded / "res/xml/keymapping_body_zh_cn_pinyin_9key_right_panel.xml").getroot()
    default_right = right.find("./key_mapping")
    require(default_right is not None, "Missing default right-rail mappings")
    right_map = {node.get("view_id"): node.get("key_id") for node in default_right.findall("mapping")}
    require(right_map.get("@id/key_pos_del") == "@id/softkey_del", "Backspace mapping changed")
    require(right_map.get("@id/key_pos_move_cursor") == "@id/softkey_ci", "Separator mapping changed")
    require(right_map.get("@id/key_pos_shift") == "@id/softkey_enter", "Enter mapping changed")

    body_inner = ET.parse(decoded / "res/layout/keyboard_9key_body_inner.xml").getroot()
    included_layouts = [node.get("layout") for node in body_inner.findall("include")]
    require(included_layouts == ["@layout/keyboard_9key_input_area"],
            "The separate bottom row must be removed from the 9-key body")

    zh_map = ET.parse(decoded / "res/xml/keymapping_9key_zh.xml").getroot()
    comma = zh_map.find('./key_mapping/mapping[@view_id="@id/key_pos_9key_1"]')
    require(comma is not None and comma.get("key_id") == "@id/softkey_bottom_comma_zh",
            "The first center key must be the comma key")


def main() -> int:
    parser = argparse.ArgumentParser()
    parser.add_argument("decoded", type=Path)
    args = parser.parse_args()
    verify(args.decoded)
    print("five-column iPhone-style Chinese 9-key layout verified")
    return 0


if __name__ == "__main__":
    raise SystemExit(main())
