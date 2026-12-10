#!/usr/bin/env python3
"""Guard the five-row, aligned iPhone-style Chinese 9-key keyboard."""

from __future__ import annotations

import argparse
import math
from pathlib import Path
import xml.etree.ElementTree as ET


ANDROID = "{http://schemas.android.com/apk/res/android}"
EXPECTED_POSITIONS = {
    "@id/iphone_9key_left_123": (0, 0),
    "@id/iphone_9key_punctuation": (0, 1),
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
    "@id/iphone_9key_select_pinyin": (3, 1),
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


def read_xml(path: Path) -> ET.Element:
    return ET.parse(path).getroot()


def verify(decoded: Path) -> None:
    layout = read_xml(decoded / "res/layout/keyboard_9key_input_area.xml")
    require(layout.tag == "GridLayout", "Chinese 9-key must use the aligned grid")
    require(layout.get(ANDROID + "columnCount") == "5", "The five columns must align across all rows")
    require(layout.get(ANDROID + "rowCount") == "4", "The body must provide four rows below the header")
    require_float(layout, "layout_weight", 1000.0, "The grid must fill the keyboard body")
    require_float(layout, "layout_height", 0.0, "The grid must share its parent's weighted height")

    views = {
        node.get(ANDROID + "id"): node
        for node in layout
        if node.get(ANDROID + "id")
    }
    require(set(views) == set(EXPECTED_POSITIONS), "The grid must contain each of the 18 intended keys once")
    for view_id, (row, column) in EXPECTED_POSITIONS.items():
        node = views[view_id]
        require(node.get(ANDROID + "layout_row") == str(row), f"Wrong row for {view_id}")
        require(node.get(ANDROID + "layout_column") == str(column), f"Wrong column for {view_id}")
        require(node.get(ANDROID + "layout_gravity") in ("fill", "0x00000077", "119"),
                f"Key must fill its aligned cell: {view_id}")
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
    require(enter.get(ANDROID + "layout_rowSpan") == "2", "There must be one enter key spanning the last two rows")
    space = views["@id/key_pos_space"]
    require(space.get(ANDROID + "layout_columnSpan") == "2", "The space key must span the last two center columns")
    require("@id/key_pos_ime_action" not in views, "A duplicate enter key remains")
    require("@id/key_pos_9key_1" not in views, "The punctuation key must occupy the first center slot")
    require("@id/key_pos_digit_0" not in views, "Zero must share the wide space key's long press")

    body_inner = read_xml(decoded / "res/layout/keyboard_9key_body_inner.xml")
    included_layouts = [node.get("layout") for node in body_inner.findall("include")]
    require(included_layouts == ["@layout/keyboard_9key_input_area"],
            "The full-height grid must be the only 9-key body include")

    left = read_xml(decoded / "res/xml/keymapping_body_zh_cn_pinyin_9key_left_panel.xml")
    left_map = {node.get("view_id"): node.get("key_id") for node in left.findall(".//mapping")}
    expected_left_map = {
        "@id/iphone_9key_left_123": "@id/softkey_iphone_9key_left_number",
        "@id/iphone_9key_punctuation": "@id/softkey_iphone_9key_punctuation",
        "@id/iphone_9key_left_symbol": "@id/softkey_iphone_9key_left_symbols",
        "@id/iphone_9key_left_english": "@id/softkey_iphone_9key_left_english",
        "@id/iphone_9key_select_pinyin": "@id/softkey_iphone_9key_select_pinyin",
    }
    for view_id, key_id in expected_left_map.items():
        require(left_map.get(view_id) == key_id, f"Wrong iPhone control mapping for {view_id}")

    function_keys = read_xml(decoded / "res/xml/softkeys_function.xml")
    key_definitions = {node.get("id"): node for node in function_keys.findall(".//softkey")}
    expected_keys = (
        ("@id/softkey_iphone_9key_left_number", "123", "SWITCH_KEYBOARD", "digit"),
        ("@id/softkey_iphone_9key_left_symbols", "#@¥", "SWITCH_TO_NON_PRIME_KEYBOARD", "symbol"),
        ("@id/softkey_iphone_9key_left_english", "ABC", "SWITCH_TO_NEXT_LANGUAGE", None),
        ("@id/softkey_iphone_9key_select_pinyin", "选拼音", "SWITCH_KEYBOARD", "prime"),
    )
    for key_id, label, action, data in expected_keys:
        definition = key_definitions.get(key_id)
        require(definition is not None, f"Missing iPhone softkey: {key_id}")
        label_node = definition.find("label")
        action_node = definition.find("action")
        require(label_node is not None and label_node.get("value") in (label, "\\" + label),
                f"Wrong visible label for {key_id}")
        require(action_node is not None and action_node.get("keycode") == action,
                f"Wrong action for {key_id}")
        require(action_node.get("data") == data, f"Wrong action target for {key_id}")

    punctuation = key_definitions.get("@id/softkey_iphone_9key_punctuation")
    require(punctuation is not None, "Missing top-row punctuation key")
    require(punctuation.find("./label").get("value") == ",.?!",
            "The top-row punctuation key must show common punctuation")
    punctuation_actions = {
        node.get("type"): node for node in punctuation.findall("action")
    }
    require(punctuation_actions["PRESS"].get("keycode") == "SHOW_PUNCTUATION_CANDIDATES",
            "Tapping the punctuation key must show punctuation candidates")
    require(punctuation_actions["LONG_PRESS"].get("keycode") == "KEYCODE_1"
            and punctuation_actions["LONG_PRESS"].get("data") == "1",
            "Long-pressing the punctuation key must still enter 1")
    custom_key_ids = {key_id for key_id, _, _, _ in expected_keys}
    custom_key_ids.add("@id/softkey_iphone_9key_punctuation")
    require(all("?123" not in " ".join(
        label.get("value", "") for label in key_definitions[key_id].findall("label")
    ) for key_id in custom_key_ids), "A visible iPhone key still has the duplicate ?123 label")

    right = read_xml(decoded / "res/xml/keymapping_body_zh_cn_pinyin_9key_right_panel.xml")
    default_right = right.find("./key_mapping")
    require(default_right is not None, "Missing default right-rail mappings")
    right_map = {node.get("view_id"): node.get("key_id") for node in default_right.findall("mapping")}
    require(right_map.get("@id/key_pos_del") == "@id/softkey_del", "Backspace mapping changed")
    require(right_map.get("@id/key_pos_move_cursor") == "@id/softkey_switch_to_emoticon",
            "The row-two right key must open the emoticon page")
    require(right_map.get("@id/key_pos_shift") == "@id/softkey_enter", "Enter mapping changed")
    mapped_move_cursor_states = set()
    for mapping in right.findall("./key_mapping"):
        move_cursor = next((node for node in mapping.findall("mapping")
                            if node.get("view_id") == "@id/key_pos_move_cursor"), None)
        if move_cursor is not None:
            require(move_cursor.get("key_id") == "@id/softkey_switch_to_emoticon",
                    "The emoticon key changed in one keyboard state")
            mapped_move_cursor_states.add(mapping.get("state", "default"))
    require(mapped_move_cursor_states == {"default", "SHIFT", "COMPOSING"},
            "The right-side emoticon key must remain available in all input states")
    for mapping in right.findall("./key_mapping"):
        enter_mapping = next((node for node in mapping.findall("mapping")
                              if node.get("view_id") == "@id/key_pos_shift"), None)
        if enter_mapping is not None:
            require(enter_mapping.get("key_id") == "@id/softkey_enter",
                    "The single right-side enter key must work in each state")

    base_9key = read_xml(decoded / "res/xml/keymapping_9key.xml")
    base_map = base_9key.find("./key_mapping")
    require(base_map is not None, "Missing standard 9-key digit mappings")
    base_keys = {node.get("view_id"): node.get("key_id") for node in base_map.findall("mapping")}
    for digit, key_id in zip(("2", "3", "4", "5", "6", "7", "8", "9"),
                             ("abc", "def", "ghi", "jkl", "mno", "pqrs", "tuv", "wxyz")):
        row = "0" if digit in ("2", "3") else "1" if digit in ("4", "5", "6") else "2"
        column = str(int(digit) if row == "0" else int(digit) - 3 if row == "1" else int(digit) - 6)
        view_id = f"@id/key_pos_9key_{digit}"
        require(base_keys.get(view_id) == f"@id/softkey_9key_{key_id}",
                f"The center key for digit {digit} must retain its original letter mapping")
        require(views[view_id].get(ANDROID + "layout_row") == row
                and views[view_id].get(ANDROID + "layout_column") == column,
                f"The center key for digit {digit} is out of position")

    pinyin_space = read_xml(decoded / "res/xml/keymapping_zh_cn_pinyin_9key_space.xml")
    space_mapping = pinyin_space.find('./key_mapping/mapping[@view_id="@id/key_pos_space"]')
    require(space_mapping is not None and space_mapping.get("key_id") == "@id/softkey_9key_space_pinyin_zh",
            "The wide bottom key must retain the native pinyin space and zero long-press")

    bottom = read_xml(decoded / "res/xml/keymapping_bottom_zh_cn_9key_symbol.xml")
    emoji_mapping_count = 0
    for key_mapping in bottom.findall("./key_mapping"):
        emoji = next((node for node in key_mapping.findall("mapping")
                      if node.get("view_id") == "@id/key_pos_bottom_symbol_1"), None)
        if emoji is not None:
            emoji_mapping_count += 1
            require(emoji.get("key_id") == "@id/softkey_switch_to_emoji",
                    "The bottom-left key must open emoji in every mapped state")
    require(emoji_mapping_count == 2, "The bottom-left emoji key must work in default and shifted states")


def main() -> int:
    parser = argparse.ArgumentParser()
    parser.add_argument("decoded", type=Path)
    args = parser.parse_args()
    verify(args.decoded)
    print("five-row iPhone 9-key positions, labels and actions verified")
    return 0


if __name__ == "__main__":
    raise SystemExit(main())
