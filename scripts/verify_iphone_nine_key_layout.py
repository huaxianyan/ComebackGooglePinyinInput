#!/usr/bin/env python3
"""Verify the five-row iPhone-style Chinese 9-key layout and key actions."""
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
    "@id/iphone_9key_globe": (3, 1),
    "@id/key_pos_space": (3, 2),
}


def require(condition: bool, message: str) -> None:
    if not condition:
        raise RuntimeError(message)


def xml(path: Path) -> ET.Element:
    return ET.parse(path).getroot()


def require_float(node: ET.Element, name: str, expected: float, message: str) -> None:
    raw = node.get(ANDROID + name)
    try:
        actual = float(raw.removesuffix("dip").removesuffix("dp"))
    except (AttributeError, ValueError):
        raise RuntimeError(f"{message}: {raw!r}") from None
    require(math.isclose(actual, expected, rel_tol=0.0, abs_tol=1e-6), message)


def verify(decoded: Path) -> None:
    layout = xml(decoded / "res/layout/keyboard_9key_input_area.xml")
    require(layout.tag == "GridLayout", "Keyboard body must use an aligned grid")
    require(layout.get(ANDROID + "columnCount") == "5", "Keyboard must have five aligned columns")
    require(layout.get(ANDROID + "rowCount") == "4", "Keyboard must have four rows below the candidate area")
    require_float(layout, "layout_weight", 1000.0, "Grid must fill the available keyboard body")
    require_float(layout, "layout_height", 0.0, "Grid must share its parent's weighted height")

    views = {node.get(ANDROID + "id"): node for node in layout if node.get(ANDROID + "id")}
    require(set(views) == set(EXPECTED_POSITIONS), "Grid must contain all 18 intended key cells exactly once")
    for view_id, (row, column) in EXPECTED_POSITIONS.items():
        node = views[view_id]
        require(node.get(ANDROID + "layout_row") == str(row), f"Wrong row: {view_id}")
        require(node.get(ANDROID + "layout_column") == str(column), f"Wrong column: {view_id}")
        require(node.get(ANDROID + "layout_gravity") in ("fill", "0x00000077", "119"), f"Key does not fill its cell: {view_id}")
        if column == 0:
            require_float(node, "layout_rowWeight", 1.0, f"Row weight missing: {view_id}")
        else:
            require(ANDROID + "layout_rowWeight" not in node.attrib, f"Row weight is duplicated: {view_id}")
        if row == 0:
            require_float(node, "layout_columnWeight", 1.0, f"Column weight missing: {view_id}")
        else:
            require(ANDROID + "layout_columnWeight" not in node.attrib, f"Column weight is duplicated: {view_id}")
    require(views["@id/key_pos_shift"].get(ANDROID + "layout_rowSpan") == "2", "One enter key must span the last two rows")
    require(views["@id/key_pos_space"].get(ANDROID + "layout_columnSpan") == "2", "Space key must span the two center bottom cells")
    require("@id/key_pos_ime_action" not in views, "A duplicate enter key remains")
    require("@id/key_pos_digit_0" not in views, "Zero must remain a long-press on the pinyin space key")
    require("@id/key_pos_9key_1" not in views, "The custom 1-mark key must not be duplicated")

    body = xml(decoded / "res/layout/keyboard_9key_body_inner.xml")
    require(
        [item.get("layout") for item in body.findall("include")] == ["@layout/keyboard_9key_input_area"],
        "Grid must fill the body without a second bottom row",
    )

    left = xml(decoded / "res/xml/keymapping_body_zh_cn_pinyin_9key_left_panel.xml")
    left_map = {item.get("view_id"): item.get("key_id") for item in left.findall(".//mapping")}
    expected_left = {
        "@id/iphone_9key_left_123": "@id/softkey_iphone_9key_left_number",
        "@id/iphone_9key_punctuation": "@id/softkey_iphone_9key_punctuation",
        "@id/iphone_9key_left_symbol": "@id/softkey_iphone_9key_left_symbols",
        "@id/iphone_9key_left_english": "@id/softkey_iphone_9key_left_english",
        "@id/iphone_9key_globe": "@id/softkey_switch_to_next_language",
    }
    for view_id, key_id in expected_left.items():
        require(left_map.get(view_id) == key_id, f"Wrong action mapping: {view_id}")

    functions = xml(decoded / "res/xml/softkeys_function.xml")
    definitions = {item.get("id"): item for item in functions.findall(".//softkey")}
    expected_keys = (
        ("@id/softkey_iphone_9key_left_number", "123", "SWITCH_KEYBOARD", "digit"),
        ("@id/softkey_iphone_9key_left_symbols", "#@" + chr(0xffe5), "SWITCH_TO_NON_PRIME_KEYBOARD", "symbol"),
        ("@id/softkey_iphone_9key_left_english", "ABC", "SWITCH_TO_NEXT_LANGUAGE", None),
    )
    for key_id, label, keycode, data in expected_keys:
        node = definitions.get(key_id)
        require(node is not None, f"Missing key definition: {key_id}")
        label_node = node.find("label")
        action_node = node.find("action")
        require(label_node is not None and label_node.get("value") == label, f"Wrong key label: {key_id}")
        require(action_node is not None and action_node.get("keycode") == keycode, f"Wrong key action: {key_id}")
        require(action_node.get("data") == data, f"Wrong key target: {key_id}")

    punctuation = definitions.get("@id/softkey_iphone_9key_punctuation")
    require(punctuation is not None, "Missing punctuation/1 key definition")
    punctuation_labels = {node.get("location"): node.get("value") for node in punctuation.findall("label")}
    require(punctuation_labels.get("@id/label") == ",.?!", "The 1 key must show the common punctuation mark")
    require(punctuation_labels.get("@id/label_sup") == "1", "The punctuation key must retain its 1 marker")
    punctuation_actions = {node.get("type"): node for node in punctuation.findall("action")}
    press = punctuation_actions.get("PRESS")
    long_press = punctuation_actions.get("LONG_PRESS")
    require(press is not None and press.get("keycode") == "SHOW_PUNCTUATION_CANDIDATES", "Tapping the 1 key must open punctuation candidates")
    require(press.get("intention") == "DECODE", "Punctuation candidates must use the decoder")
    require(long_press is not None and long_press.get("keycode") == "KEYCODE_1" and long_press.get("data") == "1", "Long-pressing the 1 key must insert 1")

    globe = definitions.get("@id/softkey_switch_to_next_language")
    require(globe is not None, "Missing bottom-row globe key")
    globe_action = globe.find("action")
    globe_icon = globe.find("icon")
    require(globe_action is not None and globe_action.get("keycode") == "SWITCH_TO_NEXT_LANGUAGE", "Globe key must switch input languages")
    require(globe_icon is not None and globe_icon.get("value") == "@attr/IconGlobeEnabled", "Bottom-row language key must show the globe icon")
    for key_id, expected_action in (
        ("@id/softkey_switch_to_emoji", "@string/action_key_popup_emoji_data"),
        ("@id/softkey_switch_to_emoticon", "@string/action_key_popup_emoticon_data"),
    ):
        node = definitions.get(key_id)
        require(node is not None, f"Missing emoji/emoticon key definition: {key_id}")
        action = node.find("action")
        require(action is not None and action.get("data") == expected_action, f"Wrong emoji/emoticon action: {key_id}")

    right = xml(decoded / "res/xml/keymapping_body_zh_cn_pinyin_9key_right_panel.xml")
    default = right.find("./key_mapping")
    require(default is not None, "Missing default right-side mappings")
    right_map = {item.get("view_id"): item.get("key_id") for item in default.findall("mapping")}
    require(right_map.get("@id/key_pos_del") == "@id/softkey_del", "Backspace key changed")
    require(right_map.get("@id/key_pos_move_cursor") == "@id/softkey_switch_to_emoticon", "Right-side middle key must open emoticons")
    require(right_map.get("@id/key_pos_shift") == "@id/softkey_enter", "Right-side key must confirm input")
    for state in right.findall("./key_mapping"):
        for view_id in ("@id/key_pos_move_cursor", "@id/key_pos_shift"):
            mapped = next((item for item in state.findall("mapping") if item.get("view_id") == view_id), None)
            if mapped is not None:
                expected = "@id/softkey_switch_to_emoticon" if view_id == "@id/key_pos_move_cursor" else "@id/softkey_enter"
                require(mapped.get("key_id") == expected, f"Right-side key changed in {state.get('state', 'default')} state")
    emoticon_states = {
        state.get("state", "default")
        for state in right.findall("./key_mapping")
        if any(item.get("view_id") == "@id/key_pos_move_cursor" for item in state.findall("mapping"))
    }
    require(emoticon_states == {"default", "SHIFT", "COMPOSING"}, "Emoticon key must work in all typing states")

    digits = xml(decoded / "res/xml/keymapping_9key.xml")
    mapping = digits.find("./key_mapping")
    require(mapping is not None, "Missing native T9 digit mappings")
    digit_keys = {item.get("view_id"): item.get("key_id") for item in mapping.findall("mapping")}
    for digit, letters in zip(("2", "3", "4", "5", "6", "7", "8", "9"), ("abc", "def", "ghi", "jkl", "mno", "pqrs", "tuv", "wxyz")):
        row = "0" if digit in ("2", "3") else "1" if digit in ("4", "5", "6") else "2"
        column = str(int(digit) if row == "0" else int(digit) - 3 if row == "1" else int(digit) - 6)
        view_id = f"@id/key_pos_9key_{digit}"
        require(digit_keys.get(view_id) == f"@id/softkey_9key_{letters}", f"Native letter mapping changed for {digit}")
        require(views[view_id].get(ANDROID + "layout_row") == row and views[view_id].get(ANDROID + "layout_column") == column, f"Digit {digit} is out of position")

    expected_space_maps = (
        (None, "@id/softkey_9key_space_pinyin_zh"),
        ("SHIFT_LOCK", "@id/softkey_9key_space_zh_shifted"),
        ("CANDIDATE_HIGHLIGHTED+SHIFT_LOCK", "@id/softkey_9key_space_zh_shifted"),
    )
    space_file = xml(decoded / "res/xml/keymapping_zh_cn_pinyin_9key_space.xml")
    actual_space_maps = []
    for state in space_file.findall("./key_mapping"):
        item = next((child for child in state.findall("mapping") if child.get("view_id") == "@id/key_pos_space"), None)
        if item is not None:
            actual_space_maps.append((state.get("state"), item.get("key_id")))
    require(tuple(actual_space_maps) == expected_space_maps, "Pinyin space key mappings must retain all native states")
    space_definition = xml(decoded / "res/xml/softkeys_function_space_zh.xml").find(".//softkey[@id='@id/softkey_9key_space_pinyin_zh']")
    require(space_definition is not None, "Missing native pinyin space key")
    space_actions = {item.get("type"): item for item in space_definition.findall("action")}
    require(space_actions.get("PRESS") is not None and space_actions["PRESS"].get("keycode") == "SPACE", "Pinyin space must retain its native press behavior")
    require(space_actions.get("LONG_PRESS") is not None and space_actions["LONG_PRESS"].get("keycode") == "KEYCODE_0", "Pinyin space long-press must insert 0")
    space_labels = {item.get("location"): item.get("value") for item in space_definition.findall("label")}
    require(space_labels.get("@id/label") == "@string/label_space_pinyin" and space_labels.get("@id/label_sup") == "0", "Space key must retain its pinyin label and 0 hint")

    bottom = xml(decoded / "res/xml/keymapping_bottom_zh_cn_9key_symbol.xml")
    emoji_states = 0
    for state in bottom.findall("./key_mapping"):
        entries = {item.get("view_id"): item.get("key_id") for item in state.findall("mapping")}
        if "@id/key_pos_bottom_symbol_1" in entries:
            emoji_states += 1
            require(entries["@id/key_pos_bottom_symbol_1"] == "@id/softkey_switch_to_emoji", "Bottom-left key must open emoji")
        require("@id/key_pos_bottom_symbol_2" not in entries, "The unused punctuation key must not duplicate the 1-key behavior")
    require(emoji_states == 2, "Emoji key must work in both symbol states")

    ids = xml(decoded / "res/values/ids.xml")
    defined_ids = {item.get("name") for item in ids.findall("item")}
    public = xml(decoded / "res/values/public.xml")
    stable = {item.get("name"): item.get("id") for item in public.findall("public")}
    expected_ids = (
        ("iphone_9key_left_123", "0x7f0f06eb"),
        ("iphone_9key_left_symbol", "0x7f0f06ec"),
        ("iphone_9key_left_english", "0x7f0f06ed"),
        ("iphone_9key_punctuation", "0x7f0f06ee"),
        ("softkey_iphone_9key_left_number", "0x7f0f06ef"),
        ("softkey_iphone_9key_left_symbols", "0x7f0f06f0"),
        ("softkey_iphone_9key_left_english", "0x7f0f06f1"),
        ("softkey_iphone_9key_punctuation", "0x7f0f06f4"),
        ("iphone_9key_globe", "0x7f0f06f5"),
    )
    for name, value in expected_ids:
        require(name in defined_ids, f"Missing resource ID: {name}")
        require(stable.get(name) == value, f"Wrong stable resource ID: {name}")


def main() -> int:
    parser = argparse.ArgumentParser()
    parser.add_argument("decoded", type=Path)
    args = parser.parse_args()
    verify(args.decoded)
    print("iPhone nine-key positions and actions verified")
    return 0


if __name__ == "__main__":
    raise SystemExit(main())
