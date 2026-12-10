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
    "@id/iphone_9key_punctuation": (3, 1),
    "@id/key_pos_digit_0": (3, 2),
    "@id/key_pos_space": (3, 3),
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
    require(set(views) == set(EXPECTED_POSITIONS), "The grid must contain each of the 19 intended keys exactly once")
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
    require(ANDROID + "layout_columnSpan" not in views["@id/key_pos_space"].attrib,
            "The space bar must have its own aligned column beside zero")

    body_inner = ET.parse(decoded / "res/layout/keyboard_9key_body_inner.xml").getroot()
    included_layouts = [node.get("layout") for node in body_inner.findall("include")]
    require(included_layouts == ["@layout/keyboard_9key_input_area"],
            "The full-height grid must be the only 9-key body include")

    left = ET.parse(decoded / "res/xml/keymapping_body_zh_cn_pinyin_9key_left_panel.xml").getroot()
    left_map = {node.get("view_id"): node.get("key_id") for node in left.findall(".//mapping")}
    require(left_map.get("@id/iphone_9key_left_123") == "@id/softkey_iphone_9key_left_number",
            "The top-left 123 key must use its dedicated numeric label")
    require(left_map.get("@id/iphone_9key_left_symbol") == "@id/softkey_iphone_9key_left_symbols",
            "The symbol key must use its dedicated !@# label")
    require(left_map.get("@id/iphone_9key_left_english") == "@id/softkey_iphone_9key_left_english",
            "The English key must use its dedicated ABC label")

    function_keys = ET.parse(decoded / "res/xml/softkeys_function.xml").getroot()
    common_keys = ET.parse(decoded / "res/xml/softkeys_function_zh_common.xml").getroot()
    key_definitions = {
        node.get("id"): node
        for root in (function_keys, common_keys)
        for node in root.findall(".//softkey")
    }
    for key_id, label, action in (
        ("@id/softkey_iphone_9key_left_number", "123", "SWITCH_TO_NON_PRIME_KEYBOARD"),
        ("@id/softkey_iphone_9key_left_symbols", "!@#", "SWITCH_KEYBOARD"),
        ("@id/softkey_iphone_9key_left_english", "ABC", "SWITCH_TO_NEXT_LANGUAGE"),
        ("@id/softkey_iphone_9key_zero", "0", "KEYCODE_0"),
    ):
        definition = key_definitions.get(key_id)
        require(definition is not None, f"Missing softkey definition: {key_id}")
        label_node = definition.find("label")
        action_node = definition.find("action")
        require(label_node is not None and label_node.get("value") == label,
                f"Wrong visible label for {key_id}")
        require(action_node is not None and action_node.get("keycode") == action,
                f"Wrong action for {key_id}")

    public = ET.parse(decoded / "res/values/public.xml").getroot()
    public_ids = {node.get("name"): node.get("id") for node in public.findall("public")}
    require(public_ids.get("iphone_9key_punctuation") == "0x7f0f06ee",
            "The punctuation view must keep its assigned stable ID")
    require(public_ids.get("softkey_iphone_9key_zero") == "0x7f0f06f2",
            "The dedicated zero key must keep its assigned stable ID")

    right = ET.parse(decoded / "res/xml/keymapping_body_zh_cn_pinyin_9key_right_panel.xml").getroot()
    default_right = right.find("./key_mapping")
    require(default_right is not None, "Missing default right-rail mappings")
    right_map = {node.get("view_id"): node.get("key_id") for node in default_right.findall("mapping")}
    require(right_map.get("@id/key_pos_del") == "@id/softkey_del", "Backspace mapping changed")
    require(right_map.get("@id/key_pos_move_cursor") == "@id/softkey_switch_to_emoticon",
            "The rightmost key must open the symbol/emoticon page")
    require(right_map.get("@id/key_pos_shift") == "@id/softkey_enter", "Enter mapping changed")
    require(right_map.get("@id/key_pos_digit_0") == "@id/softkey_iphone_9key_zero",
            "The zero key must be separate from the space bar")
    require(right_map.get("@id/iphone_9key_punctuation") == "@id/softkey_bottom_sentence_zh_popup_punctuation",
            "The punctuation key must provide the common punctuation popup")
    mapped_move_cursor_states = set()
    for mapping in right.findall("./key_mapping"):
        move_cursor = next(
            (node for node in mapping.findall("mapping")
             if node.get("view_id") == "@id/key_pos_move_cursor"),
            None,
        )
        if move_cursor is not None:
            require(move_cursor.get("key_id") == "@id/softkey_switch_to_emoticon",
                    "The rightmost symbol/emoticon key changed in one keyboard state")
            mapped_move_cursor_states.add(mapping.get("state", "default"))
    require(mapped_move_cursor_states == {"default", "SHIFT", "COMPOSING"},
            "The rightmost symbol/emoticon key must remain available in all three input states")

    zh_map = ET.parse(decoded / "res/xml/keymapping_9key_zh.xml").getroot()
    comma = zh_map.find('./key_mapping/mapping[@view_id="@id/key_pos_9key_1"]')
    require(comma is None, "The number 1 key must not be replaced by punctuation")
    base_9key = ET.parse(decoded / "res/xml/keymapping_9key.xml").getroot()
    base_map = base_9key.find("./key_mapping")
    require(base_map is not None, "Missing standard 9-key digit mappings")
    base_keys = {node.get("view_id"): node.get("key_id") for node in base_map.findall("mapping")}
    require(base_keys.get("@id/key_pos_9key_1") == "@id/softkey_9key_1",
            "The first center key must remain the number 1 key")

    bottom = ET.parse(decoded / "res/xml/keymapping_bottom_zh_cn_9key_symbol.xml").getroot()
    emoji_mapping_count = 0
    for key_mapping in bottom.findall("./key_mapping"):
        emoji = next(
            (node for node in key_mapping.findall("mapping")
             if node.get("view_id") == "@id/key_pos_bottom_symbol_1"),
            None,
        )
        if emoji is not None:
            emoji_mapping_count += 1
            require(emoji.get("key_id") == "@id/softkey_switch_to_emoji",
                    "The bottom-left key must open emoji in every mapped state")
    require(emoji_mapping_count == 2,
            "The bottom-left emoji key must be mapped in default and shifted symbol states")


def main() -> int:
    parser = argparse.ArgumentParser()
    parser.add_argument("decoded", type=Path)
    args = parser.parse_args()
    verify(args.decoded)
    print("full-height five-band iPhone-style Chinese 9-key layout verified")
    return 0


if __name__ == "__main__":
    raise SystemExit(main())
