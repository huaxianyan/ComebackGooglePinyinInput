#!/usr/bin/env python3
"""Verify the Double Pinyin layout and its bindings."""

from __future__ import annotations

import argparse
from pathlib import Path
from xml.etree import ElementTree as ET

PAIRS = (
    ("qw", "QW"),
    ("er", "ER"),
    ("ty", "TY"),
    ("ui", "UI"),
    ("op", "OP"),
    ("as", "AS"),
    ("df", "DF"),
    ("gh", "GH"),
    ("jk", "JK"),
    ("zx", "ZX"),
    ("cv", "CV"),
    ("bn", "BN"),
)
SINGLES = (("l", "L", "L"), ("m", "M", "M"))
PAIR_ALTERNATES = {
    "qw": "1", "er": "2", "ty": "3", "ui": "4", "op": "5",
    "as": "6", "df": "7", "gh": "8", "jk": "9",
    "zx": "@", "cv": "！", "bn": "？",
}
SINGLE_LAYOUTS = {"l": "@layout/softkey_9key", "m": "@layout/softkey_9key_tplus_m"}
SINGLE_SLIDE_RIGHTS = {"l": None, "m": ("'", "APOSTROPHE", "DECODE")}
PAIR_SUFFIXES = [pair[0] for pair in PAIRS]
SINGLE_SUFFIXES = [single[0] for single in SINGLES]
ALL_SUFFIXES = PAIR_SUFFIXES + SINGLE_SUFFIXES
TEMPLATE_PAIR = "softkey_template_tplus_pair"
TEMPLATE_UPPER = "softkey_template_tplus_pair_upper"
SEMICOLON = "softkey_tplus_semicolon_in_shuangpin_darkkey"


def require(condition: bool, message: str) -> None:
    if not condition:
        raise RuntimeError(message)


def require_all(text: str, values: tuple[str, ...], label: str) -> None:
    missing = [value for value in values if value not in text]
    if missing:
        raise RuntimeError(f"{label} is incomplete: {missing}")


def require_equal(actual: object, expected: object, label: str) -> None:
    if actual != expected:
        raise RuntimeError(f"{label}: expected {expected!r}, got {actual!r}")


ANDROID_NS = "{http://schemas.android.com/apk/res/android}"


def local(tag: str) -> str:
    return tag.rsplit("}", 1)[-1]


def android_attr(element: ET.Element, name: str) -> str | None:
    return element.get(ANDROID_NS + name)


def children(element: ET.Element, tag: str) -> list[ET.Element]:
    return [child for child in element if local(child.tag) == tag]


def first(element: ET.Element, tag: str, path: Path) -> ET.Element:
    found = children(element, tag)
    require(len(found) == 1, f"{path}: expected one {tag}, found {len(found)}")
    return found[0]


def parse(path: Path) -> ET.Element:
    require(path.is_file(), f"Missing resource: {path}")
    return ET.parse(path).getroot()


def id_name(value: str, label: str) -> str:
    require(value.startswith("@id/"), f"{label}: expected @id reference, got {value!r}")
    return value[4:]


def check_pair_softkeys(
    softkeys: ET.Element,
    list_id: str,
    template_id: str,
    upper: bool,
    path: Path,
) -> None:
    lists = [
        element for element in children(softkeys, "softkey_list")
        if element.get("template_id") == f"@id/{template_id}"
    ]
    require(len(lists) == 1, f"{path}: expected one list for {template_id}")
    entries = children(lists[0], "softkey")
    require(len(entries) == len(PAIRS), f"{path}: wrong pair count in {list_id}")
    by_id = {entry.get("id"): entry for entry in entries}
    for lower_pair, upper_pair in PAIRS:
        suffix = lower_pair
        expected_id = f"softkey_tplus_up_{suffix}" if upper else f"softkey_tplus_{suffix}"
        entry = by_id.get(f"@id/{expected_id}")
        require(entry is not None, f"{path}: missing {expected_id}")
        pair = upper_pair if upper else lower_pair
        first_char = pair[0]
        second_char = pair[1]
        text = f"{first_char.upper()} {second_char.upper()}"
        require_equal(entry.get("press_data"), pair, f"{path}: {expected_id} press")
        require_equal(entry.get("left_data"), first_char, f"{path}: {expected_id} left")
        require_equal(entry.get("right_data"), second_char, f"{path}: {expected_id} right")
        require_equal(entry.get("keycode_press"), first_char.upper(),
                      f"{path}: {expected_id} press keycode")
        require_equal(entry.get("keycode_left"), first_char.upper(),
                      f"{path}: {expected_id} left keycode")
        require_equal(entry.get("keycode_right"), second_char.upper(),
                      f"{path}: {expected_id} right keycode")
        alternate = PAIR_ALTERNATES[lower_pair]
        require_equal(entry.get("key_text"), text, f"{path}: {expected_id} text")
        alternate_value = (entry.get("alternate_data") or "").replace("\\@", "@")
        require_equal(alternate_value, alternate,
                      f"{path}: {expected_id} alternate")
        long_press_value = (entry.get("long_press_data") or "").replace("\\@", "@")
        require_equal(
            long_press_value,
            f"{alternate} {lower_pair[0]} {lower_pair[1]} {lower_pair[0].upper()} {lower_pair[1].upper()}",
            f"{path}: {expected_id} long press data",
        )


def check_single_softkey(
    by_id: dict[str, ET.Element],
    softkey_id: str,
    press_data: str,
    keycode: str,
    long_press: str,
    label: str,
    secondary: str,
    slide_right: tuple[str, str, str] | None,
    layout: str,
    upper: bool,
    path: Path,
) -> None:
    entry = by_id.get(f"@id/{softkey_id}")
    require(entry is not None, f"{path}: missing {softkey_id}")
    require_equal(entry.get("layout"), layout, f"{path}: {softkey_id} layout")
    require_equal(entry.get("content_description"), label,
                  f"{path}: {softkey_id} content description")
    actions = children(entry, "action")
    press = [action for action in actions if action.get("type") == "PRESS"]
    slide_up = [action for action in actions if action.get("type") == "SLIDE_UP"]
    long = [action for action in actions if action.get("type") == "LONG_PRESS"]
    right = [action for action in actions if action.get("type") == "SLIDE_RIGHT"]
    expected_actions = 4 if slide_right is not None else 3
    require(len(press) == 1 and len(slide_up) == 1 and len(long) == 1
            and len(right) == (1 if slide_right is not None else 0)
            and len(actions) == expected_actions,
            f"{path}: {softkey_id} action shape")
    require_equal(press[0].get("data"), press_data, f"{path}: {softkey_id} press data")
    require_equal(press[0].get("keycode"), keycode, f"{path}: {softkey_id} press keycode")
    require_equal(press[0].get("intention"), "DECODE", f"{path}: {softkey_id} press intention")
    require_equal(slide_up[0].get("data"), secondary, f"{path}: {softkey_id} slide up data")
    require_equal(slide_up[0].get("keycode"), "PLAIN_TEXT",
                  f"{path}: {softkey_id} slide up keycode")
    require_equal(slide_up[0].get("intention"), "COMMIT",
                  f"{path}: {softkey_id} slide up intention")
    require_equal(slide_up[0].get("popup_label"), secondary,
                  f"{path}: {softkey_id} slide up popup label")
    if slide_right is not None:
        right_data, right_keycode, right_intention = slide_right
        require_equal(right[0].get("data"), right_data, f"{path}: {softkey_id} slide right data")
        require_equal(right[0].get("keycode"), right_keycode,
                      f"{path}: {softkey_id} slide right keycode")
        require_equal(right[0].get("intention"), right_intention,
                      f"{path}: {softkey_id} slide right intention")
        require_equal(right[0].get("popup_label"), right_data,
                      f"{path}: {softkey_id} slide right popup label")
    require_equal(long[0].get("data"), long_press, f"{path}: {softkey_id} long press")
    require_equal(long[0].get("keycode"), "PLAIN_TEXT", f"{path}: {softkey_id} long press keycode")
    require_equal(long[0].get("intention"), "COMMIT", f"{path}: {softkey_id} long press intention")
    require_equal(long[0].get("popup_label"), long_press,
                  f"{path}: {softkey_id} long press popup label")
    require_equal(long[0].get("popup_layout"), "@attr/PopupBubbleRectangularLayout",
                  f"{path}: {softkey_id} long press popup layout")
    labels = {label.attrib.get("location"): label.attrib.get("value") for label in children(entry, "label")}
    require_equal(labels.get("@id/label"), label, f"{path}: {softkey_id} label")
    require_equal(labels.get("@id/label_sup"), secondary, f"{path}: {softkey_id} secondary label")
    if upper:
        require(press_data.isupper(), f"{path}: {softkey_id} upper data expected")


def main() -> int:
    parser = argparse.ArgumentParser()
    parser.add_argument("decoded", type=Path)
    parser.add_argument("--require-public", action="store_true",
                        help="require T+ resources to be present in public.xml")
    args = parser.parse_args()
    decoded = args.decoded.resolve()
    resources = decoded / "res"

    framework_path = resources / "xml/framework_chinese_soft.xml"
    framework_text = framework_path.read_text(encoding="utf-8")
    require_all(framework_text, (
        "<include href=\"@xml/ime_zh_cn_pinyin_qwerty\" />",
        "<include href=\"@xml/ime_zh_cn_pinyin_9key\" />",
        "<include href=\"@xml/ime_zh_cn_pinyin_tplus\" />",
        "<include href=\"@xml/ime_zh_cn_stroke\" />",
        "<include href=\"@xml/ime_zh_cn_handwriting\" />",
    ), "framework_chinese_soft.xml")
    require_equal(framework_text.count("@xml/ime_zh_cn_pinyin_tplus"), 1,
                  "framework_chinese_soft.xml T+ include count")

    ime_path = resources / "xml/ime_zh_cn_pinyin_tplus.xml"
    ime_root = parse(ime_path)
    ime = first(ime_root, "ime", ime_path)
    require_equal(ime.get("string_id"), "zh_cn_pinyin_tplus", "T+ ime string_id")
    require_equal(ime.get("class"),
                  "com.google.android.apps.inputmethod.libs.chinese.ime.AsyncChineseProcessorBasedIme",
                  "T+ ime class")
    require_equal(ime.get("language"), "zh-CN", "T+ ime language")
    require_equal(ime.get("inline_composing"), "false", "T+ ime inline_composing")
    require_equal(ime.get("label"), "@string/pinyin_tplus_ime_label", "T+ ime label")
    require_equal(ime.get("announce_auto_selected_candidate"), "true",
                  "T+ ime announce_auto_selected_candidate")
    group = first(ime, "keyboard_group", ime_path)
    primes = [k for k in children(group, "keyboard") if k.get("type") == "prime"]
    require(len(primes) == 1 and primes[0].get("def") == "@xml/keyboard_zh_cn_pinyin_tplus",
            "T+ ime prime keyboard")
    include = first(ime, "include", ime_path)
    require_equal(include.get("href"), "@xml/processors_zh_cn_pinyin_tplus", "T+ processor include")

    processors_path = resources / "xml/processors_zh_cn_pinyin_tplus.xml"
    processors_root = parse(processors_path)
    processors = children(first(processors_root, "processors", processors_path), "processor")
    processor_classes = {item.get("id"): item.get("class") for item in processors}
    require_equal(
        processor_classes.get("@id/ime_decode_processor"),
        "com.google.android.inputmethod.pinyin.TPlusDecodeProcessor",
        "T+ decode processor class",
    )
    require_equal(
        processor_classes.get("@id/ime_paired_punctuation_processor"),
        "com.google.android.inputmethod.pinyin.pairauto.PairedPunctuationProcessor",
        "T+ paired punctuation processor",
    )
    require_equal(
        processor_classes.get("@id/ime_double_space_processor"),
        "com.google.android.apps.inputmethod.libs.chinese.ime.hmm.ChineseDoubleSpaceProcessor",
        "T+ double-space processor",
    )
    require_equal(
        processor_classes.get("@id/ime_auto_space_processor"),
        "com.google.android.apps.inputmethod.libs.chinese.ime.hmm.ChineseAutoSpaceProcessor",
        "T+ auto-space processor",
    )
    require_equal(
        processor_classes.get("@id/ime_scrub_move_processor"),
        "com.google.android.apps.inputmethod.libs.framework.ime.ScrubMoveProcessor",
        "T+ scrub processor",
    )
    require_equal(
        processor_classes.get("@id/ime_output_processor"),
        "com.google.android.apps.inputmethod.libs.framework.ime.OutputProcessor",
        "T+ output processor",
    )

    keyboard_path = resources / "xml/keyboard_zh_cn_pinyin_tplus.xml"
    keyboard_root = parse(keyboard_path)
    keyboard = first(keyboard_root, "keyboard", keyboard_path)
    require_equal(keyboard.get("id"), "@id/keyboard_zh_cn_pinyin_tplus", "T+ keyboard id")
    require_equal(keyboard.get("class"), ".libs.framework.keyboard.PrimeKeyboard", "T+ keyboard class")
    require_equal(keyboard.get("popup"), "@attr/PopupBubbleUnderlineOnDecodeLayout",
                  "T+ keyboard popup")
    require_equal(keyboard.get("session_states"), "SHIFT_LOCK+SHUANGPIN_MS_ZIGUANG",
                  "T+ keyboard session states")
    views = children(keyboard, "view")
    require(len(views) == 2, "T+ keyboard header/body view count")
    header, body = views
    require_equal(header.get("type"), "header", "T+ header type")
    require_equal(header.get("layout"), "@layout/keyboard_prime_header_chinese",
                  "T+ header layout")
    require_equal(header.get("scalable"), "false", "T+ header scalable")
    header_softkeys = [item.get("href") for item in children(header, "softkeys")]
    require_all(" ".join(header_softkeys), (
        "@xml/softkeys_header_prime",
        "@xml/softkeys_header_simplified_traditional_toggle",
        "@xml/softkeys_header_candidates",
    ), "T+ header softkeys")
    header_includes = [item.get("href") for item in children(header, "include")]
    require_all(" ".join(header_includes), (
        "@xml/keymapping_header_candidates",
        "@xml/keymapping_header_zh_cn_pinyin_qwerty",
        "@xml/keymapping_header_simplified_traditional_toggle",
    ), "T+ header includes")
    require_equal(body.get("type"), "body", "T+ body type")
    require_equal(body.get("layout"), "@layout/keyboard_tplus_chinese_body", "T+ body layout")
    handler_classes = [item.get("class") for item in children(body, "motion_event_handler")]
    require_equal(handler_classes, [
        ".libs.framework.keyboard.handler.BasicMotionEventHandler",
        "com.google.android.apps.inputmethod.pinyin.keyboard.PinyinGestureHandler",
        "com.google.android.apps.inputmethod.pinyin.keyboard.PinyinKeyboardLayoutHandler",
        "com.google.android.apps.inputmethod.libs.framework.keyboard.handler.ScrubMoveMotionEventHandler",
    ], "T+ body motion handlers")
    require("StrokeFilter" not in keyboard_path.read_text(encoding="utf-8"),
            "T+ keyboard must not include stroke filtering")
    body_softkeys = [item.get("href") for item in children(body, "softkeys")]
    require_all(" ".join(body_softkeys), (
        "@xml/softkeys_input_zh_cn_pinyin_tplus",
        "@xml/softkeys_function",
        "@xml/softkeys_function_zh",
        "@xml/softkeys_punctuation_bottom",
        "@xml/softkeys_punctuation_bottom_zh",
        "@xml/softkeys_punctuation_zh_left_panel",
        "@xml/softkeys_body_candidates",
    ), "T+ body softkeys")
    body_includes = [item.get("href") for item in children(body, "include")]
    require_all(" ".join(body_includes), (
        "@xml/keymapping_body_zh_cn_pinyin_tplus",
        "@xml/keymapping_bottom_zh_cn_pinyin_qwerty",
        "@xml/keymapping_body_zh_cn_candidates_with_reading_text_candidates",
    ), "T+ body includes")

    def string_value(directory: str, name: str) -> str:
        matches = []
        for filename in ("strings.xml", "tplus.xml"):
            path = resources / directory / filename
            if not path.is_file():
                continue
            for node in parse(path).findall("string"):
                if node.get("name") == name:
                    matches.append(node.text or "")
        require(len(matches) == 1,
                f"{directory}/{name}: expected one string value, found {len(matches)}")
        return matches[0]

    mode_labels = {
        "values": {
            "pinyin_9key_ime_label": "Pinyin 9-key (grid)",
            "pinyin_tplus_ime_label": "Pinyin 14-key",
            "pinyin_qwerty_ime_label": "Pinyin 26-key (full keyboard)",
        },
        "values-zh": {
            "pinyin_9key_ime_label": "9 键（九宫格）",
            "pinyin_tplus_ime_label": "14 键",
            "pinyin_qwerty_ime_label": "26 键（全键盘）",
        },
        "values-zh-rTW": {
            "pinyin_9key_ime_label": "9 鍵（九宮格）",
            "pinyin_tplus_ime_label": "14 鍵",
            "pinyin_qwerty_ime_label": "26 鍵（全鍵盤）",
        },
        "values-zh-rHK": {
            "pinyin_9key_ime_label": "9 鍵（九宮格）",
            "pinyin_tplus_ime_label": "14 鍵",
            "pinyin_qwerty_ime_label": "26 鍵（全鍵盤）",
        },
    }
    for directory, expected_labels in mode_labels.items():
        for name, expected in expected_labels.items():
            require_equal(string_value(directory, name), expected, f"{directory}/{name}")

    expected_ids = ["keyboard_zh_cn_pinyin_tplus", TEMPLATE_PAIR, TEMPLATE_UPPER]
    expected_ids += [f"key_pos_tplus_{suffix}" for suffix in ALL_SUFFIXES]
    expected_ids += [f"softkey_tplus_{suffix}" for suffix in ALL_SUFFIXES]
    expected_ids += [f"softkey_tplus_up_{suffix}" for suffix in ALL_SUFFIXES]
    expected_ids.append(SEMICOLON)
    declared_ids = set()
    for filename in ("tplus.xml", "ids.xml"):
        path = resources / "values" / filename
        if not path.is_file():
            continue
        for item in parse(path).iter():
            if local(item.tag) == "item" and item.get("type") == "id":
                declared_ids.add(item.get("name"))
    expected_id_set = set(expected_ids)
    tplus_ids = sorted(
        name for name in declared_ids
        if name in expected_id_set
        or name.startswith(("key_pos_tplus_", "softkey_tplus_",
                            "softkey_template_tplus_", "keyboard_zh_cn_pinyin_tplus"))
    )
    require_equal(tplus_ids, sorted(expected_ids), "T+ id declarations")

    public_path = resources / "values/public.xml"
    public_entries = set()
    if public_path.is_file():
        public_entries = {
            (node.get("type"), node.get("name"))
            for node in parse(public_path).findall("public")
        }
    if args.require_public:
        require(public_path.is_file(), f"Missing public.xml: {public_path}")
        require(("id", "key_pos_tplus_qw") in public_entries,
                "T+ resources are absent from public.xml")
    if public_path.is_file() and ("id", "key_pos_tplus_qw") in public_entries:
        expected_public = {("id", name) for name in expected_ids}
        expected_public.add(("string", "pinyin_tplus_ime_label"))
        expected_public.update(("layout", name) for name in (
            "keyboard_tplus_body_inner",
            "keyboard_tplus_chinese_body",
            "keyboard_tplus_input_area",
            "softkey_9key_tplus_m",
        ))
        expected_public.update(("xml", name) for name in (
            "ime_zh_cn_pinyin_tplus",
            "keyboard_zh_cn_pinyin_tplus",
            "keymapping_body_zh_cn_pinyin_tplus",
            "processors_zh_cn_pinyin_tplus",
            "softkeys_input_zh_cn_pinyin_tplus",
        ))
        missing_public = sorted(expected_public - public_entries)
        require(not missing_public,
                f"final public.xml lacks T+ resources: {missing_public}")

    strings_root = parse(resources / "values/strings.xml")
    strings = {
        node.get("name"): node.text or ""
        for node in strings_root.findall("string")
    }
    require_equal(strings.get("pref_key_pinyin_scheme"), "pinyin_scheme",
                  "pinyin scheme preference key")
    require_equal(strings.get("pref_def_value_pinyin_scheme"), "quanpin",
                  "pinyin scheme default")
    scheme_names = [
        "quanpin", "shuangpin_ms", "shuangpin_ziguang", "shuangpin_jiajia",
        "shuangpin_abc", "shuangpin_ziranma", "shuangpin_flypy",
    ]
    arrays_root = parse(resources / "values/arrays.xml")

    def array_items(name: str) -> list[str]:
        matches = [
            element for element in arrays_root
            if local(element.tag) in ("array", "string-array")
            and element.get("name") == name
        ]
        require(len(matches) == 1, f"arrays.xml: expected one {name}")
        return [item.text or "" for item in matches[0] if local(item.tag) == "item"]

    expected_scheme_refs = [f"@string/pref_entry_{name}_scheme" for name in scheme_names]
    require_equal(array_items("entryvalues_pinyin_scheme"), expected_scheme_refs,
                  "pinyin scheme entry values")
    resolved_schemes = [
        strings.get(ref.removeprefix("@string/")) for ref in expected_scheme_refs
    ]
    require_equal(resolved_schemes, scheme_names, "pinyin scheme values")
    require_equal(len(array_items("entries_pinyin_scheme")), len(scheme_names),
                  "pinyin scheme entry labels")
    setting_input = (resources / "xml/setting_input.xml").read_text(encoding="utf-8")
    require("@string/pref_key_pinyin_scheme" in setting_input
            and "@array/entryvalues_pinyin_scheme" in setting_input
            and "@string/pref_def_value_pinyin_scheme" in setting_input,
            "setting_input.xml must expose all Pinyin schemes")

    layout_dir = resources / "layout"
    body_layout_path = layout_dir / "keyboard_tplus_chinese_body.xml"
    body_layout = parse(body_layout_path)
    require_equal(body_layout.tag, "com.google.android.apps.inputmethod.libs.framework.keyboard.SoftKeyboardView",
                  "T+ body root")
    body_layout_includes = [item.get("layout") for item in children(body_layout, "include")]
    require_equal(body_layout_includes, [
        "@layout/keyboard_incognito_overlay_body",
        "@layout/keyboard_tplus_body_inner",
        "@layout/keyboard_candidates_body_chinese_qwerty_inner",
    ], "T+ body layout includes")
    inner_path = layout_dir / "keyboard_tplus_body_inner.xml"
    inner = parse(inner_path)
    require_equal(android_attr(inner, "id"), "@id/input_area", "T+ body inner id")
    require_equal([item.get("layout") for item in children(inner, "include")],
                  ["@layout/keyboard_tplus_input_area", "@layout/keyboard_prime_bottom"],
                  "T+ body inner includes")
    input_path = layout_dir / "keyboard_tplus_input_area.xml"
    input_root = parse(input_path)
    rows = children(input_root, "LinearLayout")
    require(len(rows) == 3, "T+ input area row count")
    row_ids = []
    for row in rows:
        require(row.get("style") == "@style/KeyboardRow", "T+ input row style")
        keys = children(row, "com.google.android.apps.inputmethod.libs.framework.keyboard.SoftKeyView")
        row_ids.append([id_name(android_attr(key, "id"), "T+ key") for key in keys])
        weights = sum(float(android_attr(key, "layout_weight")) for key in keys)
        require_equal(weights, 1000.0, "T+ input row weight sum")
        require(all(float(android_attr(key, "layout_weight")) >= 150.0 for key in keys),
                "T+ input key weight must keep a 48dp target on 320dp widths")
    expected_rows = [
        [f"key_pos_tplus_{pair[0]}" for pair in PAIRS[:5]],
        [f"key_pos_tplus_{pair[0]}" for pair in PAIRS[5:9]] + ["key_pos_tplus_l"],
        ["key_pos_shift"] + [f"key_pos_tplus_{pair[0]}" for pair in PAIRS[9:12]]
        + ["key_pos_tplus_m", "key_pos_del"],
    ]
    require_equal(row_ids, expected_rows, "T+ input row keys")
    require_equal(
        [float(android_attr(key, "layout_weight"))
         for key in children(rows[2],
                             "com.google.android.apps.inputmethod.libs.framework.keyboard.SoftKeyView")],
        [150.0, 175.0, 175.0, 175.0, 175.0, 150.0],
        "T+ input row weights",
    )

    body_mapping_path = resources / "xml/keymapping_body_zh_cn_pinyin_tplus.xml"
    mapping_root = parse(body_mapping_path)
    mapping_includes = [item.get("href") for item in children(mapping_root, "include")]
    require_equal(mapping_includes, ["@xml/keymapping_function_shift"], "T+ body mapping includes")
    mappings: dict[str | None, dict[str, str]] = {}
    for element in children(mapping_root, "key_mapping"):
        state = element.get("state")
        require(state not in mappings, f"T+ body mapping duplicate state: {state}")
        mappings[state] = {
            id_name(item.get("view_id"), "mapping view"): id_name(item.get("key_id"), "mapping key")
            for item in children(element, "mapping")
        }
    expected_base = {f"key_pos_tplus_{suffix}": f"softkey_tplus_{suffix}" for suffix in ALL_SUFFIXES}
    expected_base["key_pos_del"] = "softkey_del"
    require_equal(mappings.get(None), expected_base, "T+ base mapping")
    require_equal(set(mappings), {
        None,
        "SHIFT",
        "SHIFT_LOCK",
        "COMPOSING",
        "COMPOSING+SHIFT_LOCK",
        "COMPOSING+SHUANGPIN_MS_ZIGUANG",
        "COMPOSING+SHUANGPIN_MS_ZIGUANG+SHIFT_LOCK",
    }, "T+ body mapping states")
    expected_shift = {f"key_pos_tplus_{suffix}": f"softkey_tplus_up_{suffix}" for suffix in ALL_SUFFIXES}
    require_equal(mappings.get("SHIFT"), expected_shift, "T+ SHIFT mapping")
    require_equal(mappings.get("SHIFT_LOCK"), expected_shift, "T+ SHIFT_LOCK mapping")
    require_equal(mappings.get("COMPOSING"), {
        "key_pos_del": "softkey_del_composing",
        "key_pos_shift": "softkey_ci",
    }, "T+ COMPOSING mapping")
    require_equal(mappings.get("COMPOSING+SHIFT_LOCK"), {
        "key_pos_shift": "softkey_shift_locked",
    }, "T+ COMPOSING+SHIFT_LOCK mapping")
    require_equal(mappings.get("COMPOSING+SHUANGPIN_MS_ZIGUANG"), {
        "key_pos_shift": "softkey_tplus_semicolon_in_shuangpin_darkkey",
    }, "T+ COMPOSING+SHUANGPIN_MS_ZIGUANG mapping")
    require_equal(mappings.get("COMPOSING+SHUANGPIN_MS_ZIGUANG+SHIFT_LOCK"), {
        "key_pos_shift": "softkey_shift_locked",
    }, "T+ COMPOSING+SHUANGPIN_MS_ZIGUANG+SHIFT_LOCK mapping")

    softkeys_path = resources / "xml/softkeys_input_zh_cn_pinyin_tplus.xml"
    softkeys_root = parse(softkeys_path)
    softkeys = first(softkeys_root, "softkeys", softkeys_path)
    templates = {
        element.get("id"): element for element in softkeys.iter()
        if local(element.tag) == "softkey_template"
    }
    require_equal(set(templates), {f"@id/{TEMPLATE_PAIR}", f"@id/{TEMPLATE_UPPER}"},
                  "T+ softkey templates")
    for template_id in (TEMPLATE_PAIR, TEMPLATE_UPPER):
        template = templates[f"@id/{template_id}"]
        require_equal(template.get("layout"), "@layout/softkey_9key", f"{template_id} layout")
        require_equal(template.get("content_description"), "$key_text$",
                      f"{template_id} content description")
        template_actions = children(template, "action")
        action_shapes = [action.get("type") for action in template_actions]
        require_equal(action_shapes, ["PRESS", "LONG_PRESS", "SLIDE_UP", "SLIDE_LEFT", "SLIDE_RIGHT"],
                      f"{template_id} actions")
        press_action, long_action, slide_up_action, left_action, right_action = template_actions
        require_equal((press_action.get("data"), press_action.get("keycode"),
                       press_action.get("intention")),
                      ("$press_data$", "$keycode_press$", "DECODE"),
                      f"{template_id} press action")
        require_equal((long_action.get("data"), long_action.get("keycode"),
                       long_action.get("intention"), long_action.get("popup_label"),
                       long_action.get("popup_layout")),
                      ("$long_press_data$", "PLAIN_TEXT", "COMMIT", "$long_press_data$",
                       "@attr/PopupBubbleRectangularLayout"),
                      f"{template_id} long press action")
        require_equal((slide_up_action.get("data"), slide_up_action.get("keycode"),
                       slide_up_action.get("intention"), slide_up_action.get("popup_label")),
                      ("$alternate_data$", "PLAIN_TEXT", "COMMIT", "$alternate_data$"),
                      f"{template_id} slide up action")
        require_equal((left_action.get("data"), left_action.get("keycode"),
                       left_action.get("intention"), left_action.get("popup_label")),
                      ("$left_data$", "$keycode_left$", "DECODE", "$left_data$"),
                      f"{template_id} slide left action")
        require_equal((right_action.get("data"), right_action.get("keycode"),
                       right_action.get("intention"), right_action.get("popup_label")),
                      ("$right_data$", "$keycode_right$", "DECODE", "$right_data$"),
                      f"{template_id} slide right action")
        require_equal([(label.get("location"), label.get("value"))
                       for label in children(template, "label")],
                      [("@id/label", "$key_text$"), ("@id/label_sup", "$alternate_data$")],
                      f"{template_id} labels")
    check_pair_softkeys(softkeys, "lower", TEMPLATE_PAIR, False, softkeys_path)
    check_pair_softkeys(softkeys, "upper", TEMPLATE_UPPER, True, softkeys_path)
    m_layout_path = layout_dir / "softkey_9key_tplus_m.xml"
    require(m_layout_path.is_file(), f"Missing M label layout: {m_layout_path}")
    shared_layout_text = (layout_dir / "softkey_9key.xml").read_text(encoding="utf-8")
    require("translationY" not in shared_layout_text and "translationX" not in shared_layout_text,
            "shared 9-key layout must not shift secondary labels")
    m_layout = parse(m_layout_path)
    require_equal(m_layout.tag, "merge", "M label layout root")
    m_labels = {android_attr(child, "id"): child for child in list(m_layout)}
    require_equal(set(m_labels), {"@id/label", "@id/label_sup"}, "M label layout ids")
    require_equal(m_labels["@id/label"].tag,
                  "com.google.android.apps.inputmethod.libs.framework.keyboard.widget.AutoCenteredLabelView",
                  "M main label view")
    require_equal(m_labels["@id/label"].get("style"), "@style/Label.9Key",
                  "M main label style")
    require_equal(m_labels["@id/label_sup"].tag, "TextView", "M secondary label view")
    require_equal(m_labels["@id/label_sup"].get("style"),
                  "@style/LabelSecondary.9Key", "M secondary label style")
    require(android_attr(m_labels["@id/label_sup"], "textSize") is None,
            "M secondary label must keep the shared 9-key text size")
    require(android_attr(m_labels["@id/label_sup"], "translationX") is None,
            "M secondary label must keep the shared horizontal position")
    m_label_shift = android_attr(m_labels["@id/label_sup"], "translationY") or ""
    m_label_unit = "dip" if m_label_shift.endswith("dip") else "dp" if m_label_shift.endswith("dp") else ""
    require(m_label_shift.startswith("-") and bool(m_label_unit),
            f"M secondary label must shift upward: {m_label_shift!r}")
    try:
        m_label_offset = float(m_label_shift[:-len(m_label_unit)])
    except ValueError as exc:
        raise RuntimeError(f"Invalid M secondary label shift: {m_label_shift!r}") from exc
    require(-2.5 <= m_label_offset <= -1.5,
            f"M secondary label shift out of range: {m_label_shift!r}")
    standalone = {
        element.get("id"): element for element in softkeys.iter()
        if local(element.tag) == "softkey"
    }
    for suffix, upper_char, key_text in SINGLES:
        lower_char = suffix
        lower_id = f"softkey_tplus_{suffix}"
        upper_id = f"softkey_tplus_up_{suffix}"
        long_press = "0 l L" if suffix == "l" else "， m M"
        secondary = "0" if suffix == "l" else "，"
        check_single_softkey(standalone, lower_id, lower_char, upper_char, long_press,
                             key_text, secondary, SINGLE_SLIDE_RIGHTS[suffix],
                             SINGLE_LAYOUTS[suffix], False, softkeys_path)
        check_single_softkey(standalone, upper_id, upper_char, upper_char, long_press,
                             key_text, secondary, SINGLE_SLIDE_RIGHTS[suffix],
                             SINGLE_LAYOUTS[suffix], True, softkeys_path)
    semicolon = standalone.get(f"@id/{SEMICOLON}")
    require(semicolon is not None, f"{softkeys_path}: missing semicolon key")
    require_equal(semicolon.get("layout"), "@layout/softkey_label_medium",
                  "T+ semicolon layout")
    semicolon_actions = [(action.get("type"), action.get("keycode"), action.get("data"),
                          action.get("intention"))
                         for action in children(semicolon, "action")]
    require(("PRESS", "SEMICOLON", ";", "DECODE") in semicolon_actions,
            "T+ semicolon DECODE action")
    require(("DOWN", "SHIFT_DOWN", None, None) in semicolon_actions,
            "T+ semicolon DOWN action")
    require(("UP", "SHIFT_UP", None, None) in semicolon_actions,
            "T+ semicolon UP action")
    require_equal([label.get("value") for label in children(semicolon, "label")], [";"],
                  "T+ semicolon label")

    resource_texts = [
        ime_path.read_text(encoding="utf-8"),
        processors_path.read_text(encoding="utf-8"),
        keyboard_path.read_text(encoding="utf-8"),
        body_mapping_path.read_text(encoding="utf-8"),
        softkeys_path.read_text(encoding="utf-8"),
        body_layout_path.read_text(encoding="utf-8"),
        inner_path.read_text(encoding="utf-8"),
        input_path.read_text(encoding="utf-8"),
        m_layout_path.read_text(encoding="utf-8"),
    ]
    combined = "\n".join(resource_texts)
    require("StrokeFilter" not in combined, "T+ resources must not include stroke filtering")
    referenced = set()
    for text in resource_texts:
        position = 0
        while True:
            start = text.find("@id/", position)
            if start < 0:
                break
            end = start + 4
            while end < len(text) and (text[end].isalnum() or text[end] == "_"):
                end += 1
            referenced.add(text[start + 4:end])
            position = end
    referenced_tplus = {
        name for name in referenced
        if name.startswith("key_pos_tplus_")
        or name.startswith("softkey_tplus_")
        or name.startswith("softkey_template_tplus_")
        or name == "keyboard_zh_cn_pinyin_tplus"
    }
    require_equal(sorted(referenced_tplus), sorted(set(expected_ids)),
                  "T+ resource id references")
    require_equal(set(expected_ids), referenced_tplus, "T+ unused id declarations")

    helper_path = decoded / "smali/com/google/android/inputmethod/pinyin/TPlusKeyMapping.smali"
    helper = helper_path.read_text(encoding="utf-8")
    require_all(helper, (
        ".class public final Lcom/google/android/inputmethod/pinyin/TPlusKeyMapping;",
        ".method public static containsKey(Ljava/lang/Object;)Z",
        ".method public static mapKeyData(Ljava/lang/Object;)[Lcom/google/android/apps/inputmethod/libs/framework/core/KeyData;",
        ".method public static mapScores(Ljava/lang/Object;)[F",
        "Lcom/google/android/apps/inputmethod/libs/hmm/T9KeyMapping;->KEY_DATA_2_9:",
        "Lcom/google/android/apps/inputmethod/libs/hmm/T9KeyMapping;->KEY_DATA_2_9_UPPER_CASE:",
    ), "T+ key mapping helper")
    require("reflect" not in helper.lower(), "T+ key mapping must not use reflection")

    processor_path = decoded / "smali/com/google/android/inputmethod/pinyin/TPlusDecodeProcessor.smali"
    processor = processor_path.read_text(encoding="utf-8")
    require_all(processor, (
        ".class public Lcom/google/android/inputmethod/pinyin/TPlusDecodeProcessor;",
        ".super Lcom/google/android/apps/inputmethod/pinyin/ime/hmm/HmmPinyinT9DecodeProcessor;",
        ".method protected onHandleEvent(Lcom/google/android/apps/inputmethod/libs/framework/core/Event;)Z",
        "Lcom/google/android/inputmethod/pinyin/TPlusKeyMapping;->containsKey(Ljava/lang/Object;)Z",
        "Lcom/google/android/inputmethod/pinyin/TPlusKeyMapping;->mapKeyData(Ljava/lang/Object;)[Lcom/google/android/apps/inputmethod/libs/framework/core/KeyData;",
        "Lcom/google/android/inputmethod/pinyin/TPlusKeyMapping;->mapScores(Ljava/lang/Object;)[F",
        "Lcom/google/android/apps/inputmethod/libs/framework/core/KeyData;->a:I",
        "Lace;->b(Lcom/google/android/apps/inputmethod/libs/framework/core/KeyData;)Z",
        "Event;->b()Lcom/google/android/apps/inputmethod/libs/framework/core/Event;",
        "Event;->recycle()V",
        "HmmPinyinT9DecodeProcessor;->onHandleEvent(Lcom/google/android/apps/inputmethod/libs/framework/core/Event;)Z",
    ), "T+ decode processor")
    require(processor.count("HmmPinyinT9DecodeProcessor;->onHandleEvent(") >= 2,
            "T+ decode processor must delegate both handled and fallback events")
    require(processor.index("Lace;->b(Lcom/google/android/apps/inputmethod/libs/framework/core/KeyData;)Z")
            < processor.index("TPlusKeyMapping;->containsKey"),
            "T+ decode processor must filter DECODE events before T+ mapping")
    require("StrokeFilter" not in processor, "T+ decode processor must not include stroke filtering")

    print("9/14/26-key mode labels and both-Pinyin bindings verified")
    return 0


if __name__ == "__main__":
    raise SystemExit(main())
