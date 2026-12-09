#!/usr/bin/env python3
"""Guard the iPhone-style Chinese 9-key view and action mapping."""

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
    ids = [node.get(ANDROID + "id", "") for node in layout.iter()]
    required = (
        "@id/iphone_9key_left_123",
        "@id/iphone_9key_left_symbol",
        "@id/iphone_9key_left_english",
        "@id/key_pos_9key_1",
        "@id/key_pos_9key_9",
        "@id/key_pos_del",
        "@id/key_pos_move_cursor",
        "@id/key_pos_shift",
    )
    for view_id in required:
        require(view_id in ids, f"Missing 9-key view: {view_id}")
    left_rail, center, right_rail = list(layout)
    require(left_rail.get(ANDROID + "layout_weight") == "200.0", "Left rail width changed")
    require(center.get(ANDROID + "layout_weight") == "600.0", "Letter grid width changed")
    require(right_rail.get(ANDROID + "layout_weight") == "200.0", "Right rail width changed")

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

    zh_map = ET.parse(decoded / "res/xml/keymapping_9key_zh.xml").getroot()
    comma = zh_map.find('./key_mapping/mapping[@view_id="@id/key_pos_9key_1"]')
    require(comma is not None and comma.get("key_id") == "@id/softkey_bottom_comma_zh",
            "The first center key must be the comma key")


def main() -> int:
    parser = argparse.ArgumentParser()
    parser.add_argument("decoded", type=Path)
    args = parser.parse_args()
    verify(args.decoded)
    print("iPhone-style Chinese 9-key layout verified")
    return 0


if __name__ == "__main__":
    raise SystemExit(main())
