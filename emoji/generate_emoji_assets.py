#!/usr/bin/env python3
"""Generate ComebackGooglePinyinInput emoji XML assets from Google's emoji-metadata ordering JSON.
emoji-metadata: https://github.com/googlefonts/emoji-metadata

Default output layout (under ComebackGooglePinyinInput/emoji/res):
- 10 emoji tabs (Recent + 9 split categories matching emoji_18_0_ordering.json)
- res/xml-v25/ and res/xml/ category softkey lists
- res/xml/ sub-category wrappers, body/header keymappings, and tab softkeys
- res/layout/ and res/layout-sw600dp-v13/ 10-slot sub-category header layouts
- res/layout/ Emoji-only 6-column long-press popup layout
- res/drawable/ 24dp Material vector icon for the split People tab
- res/values*/ new IDs and localized content descriptions (no duplicate resource overrides)
- a deterministic generated_manifest.json recording source hashes and output files

Emoticon XML assets are intentionally left untouched.
"""

from __future__ import annotations

import argparse
import hashlib
import json
import shutil
import sys
import xml.etree.ElementTree as ET
from dataclasses import dataclass
from pathlib import Path
from typing import Iterable


@dataclass(frozen=True)
class CategorySpec:
    metadata_group: str
    xml_basename: str
    desc_string: str
    icon_ref: str


SPLIT_CATEGORIES: tuple[CategorySpec, ...] = (
    CategorySpec(
        metadata_group="Smileys and emotions",
        xml_basename="softkeys_input_emoji_category_smiley_people",
        desc_string="@string/smiley_category_smiley_emotions_content_desc",
        icon_ref="@attr/IconSubCategorySmileySmileyPeople",
    ),
    CategorySpec(
        metadata_group="People",
        xml_basename="softkeys_input_emoji_category_people",
        desc_string="@string/smiley_category_people_content_desc",
        icon_ref="@drawable/ic_key_sub_category_smiley_people_dark_theme",
    ),
    CategorySpec(
        metadata_group="Animals and nature",
        xml_basename="softkeys_input_emoji_category_animals_nature",
        desc_string="@string/smiley_category_animals_nature_content_desc",
        icon_ref="@attr/IconSubCategorySmileyAnimalsNature",
    ),
    CategorySpec(
        metadata_group="Food and drink",
        xml_basename="softkeys_input_emoji_category_food_drink",
        desc_string="@string/smiley_category_food_drink_content_desc",
        icon_ref="@attr/IconSubCategorySmileyFoodDrink",
    ),
    CategorySpec(
        metadata_group="Travel and places",
        xml_basename="softkeys_input_emoji_category_travel_places",
        desc_string="@string/smiley_category_travel_places_content_desc",
        icon_ref="@attr/IconSubCategorySmileyTravelPlaces",
    ),
    CategorySpec(
        metadata_group="Activities and events",
        xml_basename="softkeys_input_emoji_category_activity",
        desc_string="@string/smiley_category_activity_content_desc",
        icon_ref="@attr/IconSubCategorySmileyActivity",
    ),
    CategorySpec(
        metadata_group="Objects",
        xml_basename="softkeys_input_emoji_category_objects",
        desc_string="@string/smiley_category_objects_content_desc",
        icon_ref="@attr/IconSubCategorySmileyObjects",
    ),
    CategorySpec(
        metadata_group="Symbols",
        xml_basename="softkeys_input_emoji_category_symbols",
        desc_string="@string/smiley_category_shapes_content_desc",
        icon_ref="@attr/IconSubCategorySmileyShapes",
    ),
    CategorySpec(
        metadata_group="Flags",
        xml_basename="softkeys_input_emoji_category_flags",
        desc_string="@string/smiley_category_flags_content_desc",
        icon_ref="@attr/IconSubCategorySmileyFlags",
    ),
)

MERGED_CATEGORIES: tuple[CategorySpec, ...] = tuple(
    spec for spec in SPLIT_CATEGORIES if spec.metadata_group != "People"
)

PEOPLE_ICON_VECTOR_XML = """<?xml version="1.0" encoding="utf-8"?>
<!-- Material person icon for the split People emoji tab (auto-tinted by .icon theme tag). -->
<vector xmlns:android="http://schemas.android.com/apk/res/android"
    android:width="24dp"
    android:height="24dp"
    android:viewportWidth="24"
    android:viewportHeight="24">
    <path
        android:fillColor="#FFFFFFFF"
        android:pathData="M12,12c2.21,0 4,-1.79 4,-4s-1.79,-4 -4,-4 -4,1.79 -4,4 1.79,4 4,4zM12,14c-2.67,0 -8,1.34 -8,4v2h16v-2c0,-2.66 -5.33,-4 -8,-4z" />
</vector>
"""

# Emoji long-press uses a separate 6-column layout so the shared popup integer
# stays at 5 for punctuation and bottom-line popups.
POPUP_KEEP_ORDER_LAYOUT_XML = """<?xml version="1.0" encoding="utf-8"?>
<com.google.android.apps.inputmethod.libs.framework.keyboard.widget.MaterialRectangularPopupView android:id="@id/popup_bubble" app:CoversSoftKey="?PopupBubbleRectangularCoversSoftKey" app:SoftKeyInsetBottom="@dimen/softkey_bg_inset_bottom" style="@style/MaterialPopupView"
  xmlns:android="http://schemas.android.com/apk/res/android" xmlns:app="http://schemas.android.com/apk/res-auto">
    <ImageView android:id="@id/popup_handle" style="@style/MaterialRectangularPopupHandle" />
    <com.google.android.apps.inputmethod.libs.framework.keyboard.widget.RectangularPopupView android:id="@id/popup_content" style="@style/MaterialRectangularPopupContent" balanced_placement="false" first_key_as_default="false" max_item_per_row="6" text_view="@layout/popup_small_label_view" />
</com.google.android.apps.inputmethod.libs.framework.keyboard.widget.MaterialRectangularPopupView>
"""

LOCALIZED_SPLIT_LABELS: dict[str, dict[str, str]] = {
    "values": {
        "smiley_category_smiley_emotions_content_desc": "Smileys and emotions",
        "smiley_category_people_content_desc": "People",
    },
    "values-zh": {
        "smiley_category_smiley_emotions_content_desc": "表情与情绪",
        "smiley_category_people_content_desc": "人物",
    },
    "values-zh-rTW": {
        "smiley_category_smiley_emotions_content_desc": "表情與情緒",
        "smiley_category_people_content_desc": "人物",
    },
    "values-zh-rHK": {
        "smiley_category_smiley_emotions_content_desc": "表情與情緒",
        "smiley_category_people_content_desc": "人物",
    },
}


def format_codepoints(codepoints: Iterable[int]) -> str:
    return "".join(f"U+{cp:04X}" for cp in codepoints)


def sha256_file(path: Path) -> str:
    digest = hashlib.sha256()
    with path.open("rb") as handle:
        for chunk in iter(lambda: handle.read(65536), b""):
            digest.update(chunk)
    return digest.hexdigest()


def repo_relative_source(path: Path, script_dir: Path) -> str:
    try:
        return path.resolve().relative_to(script_dir.parent.resolve()).as_posix()
    except ValueError:
        return path.name


def default_metadata_path(script_dir: Path) -> Path:
    candidates = [
        script_dir / "emoji_18_0_ordering.json",
    ]
    for candidate in candidates:
        if candidate.is_file():
            return candidate
    orderings = sorted(script_dir.glob("emoji_*_ordering.json"))
    if orderings:
        return orderings[-1]
    return candidates[0]


def write_text(path: Path, content: str) -> None:
    path.parent.mkdir(parents=True, exist_ok=True)
    path.write_text(content, encoding="utf-8", newline="\n")


def render_category_xml(
    entries: list[dict],
    max_alternates: int = 0,
    seen_bases: set[tuple[int, ...]] | None = None,
) -> tuple[str, int, int]:
    """Return (xml_text, primary_count, longpress_count)."""
    lines = [
        '<?xml version="1.0" encoding="utf-8"?>',
        "<framework>",
        '    <softkey_list rendering_filter="true" splitter=" " template_id="@id/softkey_template_light_emoji">',
    ]
    primary_count = 0
    longpress_count = 0

    for entry in entries:
        base = tuple(int(cp) for cp in entry["base"])
        if seen_bases is not None:
            if base in seen_bases:
                continue
            seen_bases.add(base)

        param_data = format_codepoints(base)
        alternates = [tuple(int(cp) for cp in alt) for alt in entry.get("alternates", [])]
        if max_alternates > 0 and len(alternates) > max_alternates:
            alternates = alternates[:max_alternates]

        primary_count += 1
        if alternates:
            lp_str = " ".join(format_codepoints(alt) for alt in alternates)
            longpress_count += len(alternates)
            lines.append(f'        <softkey param_data="{param_data}" param_longpress_data="{lp_str}" />')
        else:
            lines.append(f'        <softkey param_data="{param_data}" />')

    lines.append("    </softkey_list>")
    lines.append("</framework>")
    return "\n".join(lines) + "\n", primary_count, longpress_count


def render_sub_category_1_xml() -> str:
    return (
        '<?xml version="1.0" encoding="utf-8"?>\n'
        "<framework>\n"
        "    <softkeys>\n"
        '        <softkey content_description="@string/nonprime_recent_content_desc" id="@id/softkey_sub_category_separator_sticky">\n'
        '            <action data="SUB_CATEGORY_1" keycode="UNKNOWN" type="PRESS" />\n'
        "        </softkey>\n"
        "    </softkeys>\n"
        "</framework>\n"
    )


def render_sub_category_xml(sub_index: int, spec: CategorySpec) -> str:
    return (
        '<?xml version="1.0" encoding="utf-8"?>\n'
        "<framework>\n"
        '    <include href="@xml/softkeys_input_emoji_templates" />\n'
        "    <softkeys>\n"
        f'        <softkey content_description="{spec.desc_string}" id="@id/softkey_sub_category_separator">\n'
        f'            <action data="SUB_CATEGORY_{sub_index}" keycode="UNKNOWN" type="PRESS" />\n'
        "        </softkey>\n"
        f'        <include href="@xml/{spec.xml_basename}" />\n'
        "    </softkeys>\n"
        "</framework>\n"
    )


def render_softkeys_body_smiley_xml(tab_count: int) -> str:
    lines = ['<?xml version="1.0" encoding="utf-8"?>', "<framework>"]
    for i in range(1, tab_count + 1):
        lines.append(
            f'    <softkeys href="@xml/softkeys_input_emoji_sub_category_{i}" id="@id/softkeys_input_emoji_sub_category_{i}" />'
        )
    lines.append("</framework>")
    return "\n".join(lines) + "\n"


def render_keymapping_body_smiley_xml(tab_count: int) -> str:
    lines = [
        '<?xml version="1.0" encoding="utf-8"?>',
        "<framework>",
        '    <keygroup_mapping group_view_id="@id/pageable_view">',
    ]
    for i in range(1, tab_count + 1):
        lines.append(f'        <keys softkeys_id="@id/softkeys_input_emoji_sub_category_{i}" />')
    lines.extend([
        "    </keygroup_mapping>",
        "    <key_mapping>",
        '        <mapping key_id="@id/softkey_del" view_id="@id/key_pos_del" />',
        "    </key_mapping>",
        "</framework>",
    ])
    return "\n".join(lines) + "\n"


def render_keymapping_header_smiley_xml(tab_count: int) -> str:
    lines = [
        '<?xml version="1.0" encoding="utf-8"?>',
        "<framework>",
        "    <key_mapping>",
    ]
    for i in range(1, tab_count + 1):
        lines.append(
            f'        <mapping key_id="@id/softkey_non_prime_smiley_sub_category_{i}_deactive" view_id="@id/key_pos_non_prime_sub_category_{i}" />'
        )
    lines.append("    </key_mapping>")
    for i in range(1, tab_count + 1):
        lines.append(f'    <key_mapping state="SUB_CATEGORY_{i}">')
        lines.append(
            f'        <mapping key_id="@id/softkey_non_prime_smiley_sub_category_{i}_active" view_id="@id/key_pos_non_prime_sub_category_{i}" />'
        )
        lines.append("    </key_mapping>")
    lines.append("</framework>")
    return "\n".join(lines) + "\n"


def render_softkeys_non_prime_smiley_sub_category_xml(categories: tuple[CategorySpec, ...]) -> str:
    lines = [
        '<?xml version="1.0" encoding="utf-8"?>',
        "<framework>",
        '    <include href="@xml/softkeys_non_prime_sub_category_templates" />',
        "    <softkeys>",
        '        <softkey_list template_id="@id/softkey_template_sub_category_active">',
        '            <softkey desc="@string/nonprime_recent_content_desc" id="@id/softkey_non_prime_smiley_sub_category_1_active" param_icon="@attr/IconRecent" />',
    ]
    for idx, spec in enumerate(categories, start=2):
        lines.append(
            f'            <softkey desc="{spec.desc_string}" id="@id/softkey_non_prime_smiley_sub_category_{idx}_active" param_icon="{spec.icon_ref}" />'
        )
    lines.extend([
        "        </softkey_list>",
        '        <softkey_list template_id="@id/softkey_template_sub_category_deactive">',
        '            <softkey desc="@string/nonprime_recent_content_desc" id="@id/softkey_non_prime_smiley_sub_category_1_deactive" param_data="SUB_CATEGORY_1" param_icon="@attr/IconRecent" />',
    ])
    for idx, spec in enumerate(categories, start=2):
        lines.append(
            f'            <softkey desc="{spec.desc_string}" id="@id/softkey_non_prime_smiley_sub_category_{idx}_deactive" param_data="SUB_CATEGORY_{idx}" param_icon="{spec.icon_ref}" />'
        )
    lines.extend([
        "        </softkey_list>",
        "    </softkeys>",
        "</framework>",
    ])
    return "\n".join(lines) + "\n"


def render_header_layout_phone_xml(tab_count: int) -> str:
    lines = [
        '<?xml version="1.0" encoding="utf-8"?>',
        '<com.google.android.apps.inputmethod.libs.framework.keyboard.SoftKeyboardView style="@style/Header.NonPrime"',
        '  xmlns:android="http://schemas.android.com/apk/res/android">',
        '    <include layout="@layout/keyboard_incognito_overlay_header" />',
        '    <LinearLayout style="@style/HeaderInner.NonPrime">',
    ]
    for i in range(1, tab_count + 1):
        lines.append(
            f'        <com.google.android.apps.inputmethod.libs.framework.keyboard.SoftKeyView android:id="@id/key_pos_non_prime_sub_category_{i}" style="@style/HeaderTab.SubCategory" />'
        )
    lines.extend([
        "    </LinearLayout>",
        "</com.google.android.apps.inputmethod.libs.framework.keyboard.SoftKeyboardView>",
    ])
    return "\n".join(lines) + "\n"


def render_header_layout_tablet_xml(tab_count: int) -> str:
    lines = [
        '<?xml version="1.0" encoding="utf-8"?>',
        '<com.google.android.apps.inputmethod.libs.framework.keyboard.SoftKeyboardView style="@style/Header.NonPrime"',
        '  xmlns:android="http://schemas.android.com/apk/res/android">',
        '    <include layout="@layout/keyboard_incognito_overlay_header" />',
        '    <LinearLayout style="@style/HeaderInner.NonPrime.WeightSum">',
        '        <View android:layout_width="0.0dip" android:layout_height="fill_parent" android:layout_weight="100.0" />',
        '        <LinearLayout style="@style/SubCategoryHolder">',
    ]
    for i in range(1, tab_count + 1):
        lines.append(
            f'            <com.google.android.apps.inputmethod.libs.framework.keyboard.SoftKeyView android:id="@id/key_pos_non_prime_sub_category_{i}" style="@style/HeaderTab.SubCategory" />'
        )
    lines.extend([
        "        </LinearLayout>",
        '        <View android:layout_width="0.0dip" android:layout_height="fill_parent" android:layout_weight="100.0" />',
        "    </LinearLayout>",
        "</com.google.android.apps.inputmethod.libs.framework.keyboard.SoftKeyboardView>",
    ])
    return "\n".join(lines) + "\n"


def render_values_split_xml(locale_dir: str, labels: dict[str, str]) -> str:
    lines = ['<?xml version="1.0" encoding="utf-8"?>', "<resources>"]
    lines.append(
        '    <string name="smiley_category_smiley_emotions_content_desc">'
        + labels["smiley_category_smiley_emotions_content_desc"]
        + "</string>"
    )
    lines.append(
        '    <string name="smiley_category_people_content_desc">'
        + labels["smiley_category_people_content_desc"]
        + "</string>"
    )
    if locale_dir == "values":
        lines.append("")
        lines.append('    <item type="id" name="key_pos_non_prime_sub_category_10" />')
        lines.append('    <item type="id" name="softkeys_input_emoji_sub_category_10" />')
        lines.append('    <item type="id" name="softkey_non_prime_smiley_sub_category_10_active" />')
        lines.append('    <item type="id" name="softkey_non_prime_smiley_sub_category_10_deactive" />')
    lines.append("</resources>")
    return "\n".join(lines) + "\n"


def validate_xml_tree(out_res: Path) -> int:
    count = 0
    for xml_file in sorted(out_res.rglob("*.xml")):
        ET.parse(xml_file)
        count += 1
    return count


def apply_to_decoded_dir(out_res: Path, decoded_dir: Path) -> int:
    target_res = decoded_dir / "res"
    if not target_res.is_dir():
        raise FileNotFoundError(f"Decoded res/ directory not found: {target_res}")

    copied = 0
    for src in sorted(out_res.rglob("*")):
        if not src.is_file():
            continue
        rel = src.relative_to(out_res)
        # Match tablet qualifier of decoded tree (layout-sw600dp-v13 in original 4.5.2, layout-sw600dp in rebuilt APKs)
        if rel.parts[0] == "layout-sw600dp-v13" and not (target_res / "layout-sw600dp-v13").exists():
            if (target_res / "layout-sw600dp").exists():
                rel = Path("layout-sw600dp", *rel.parts[1:])
        dst = target_res / rel
        dst.parent.mkdir(parents=True, exist_ok=True)
        shutil.copy2(src, dst)
        copied += 1

    return copied


def sync_to_patches_res(out_res: Path, patches_res: Path, previous_files: list[str] | None = None) -> int:
    """Copy generated XML assets into ComebackGooglePinyinInput/patches/emoji/res/."""
    new_rel_paths: set[str] = set()
    copied = 0
    for src in sorted(out_res.rglob("*")):
        if not src.is_file():
            continue
        rel = src.relative_to(out_res)
        rel_str = str(rel).replace("\\", "/")
        new_rel_paths.add(rel_str)
        dst = patches_res / rel
        dst.parent.mkdir(parents=True, exist_ok=True)
        shutil.copy2(src, dst)
        copied += 1

    # Remove only files previously written by this generator that are no longer generated
    if previous_files:
        for old_rel in previous_files:
            if old_rel not in new_rel_paths:
                old_path = patches_res / Path(old_rel)
                if old_path.is_file():
                    old_path.unlink()

    return copied


def main() -> int:
    if hasattr(sys.stdout, "reconfigure"):
        sys.stdout.reconfigure(encoding="utf-8", errors="replace")

    script_dir = Path(__file__).resolve().parent
    parser = argparse.ArgumentParser(
        description="Generate ComebackGooglePinyinInput emoji XML assets from emoji-metadata ordering JSON."
    )
    parser.add_argument(
        "--metadata",
        type=Path,
        default=default_metadata_path(script_dir),
        help="Path to emoji_*_ordering.json (default: ./emoji_18_0_ordering.json)",
    )
    parser.add_argument(
        "--out-dir",
        type=Path,
        default=script_dir / "res",
        help="Output res/ directory (default: ComebackGooglePinyinInput/emoji/res)",
    )
    parser.add_argument(
        "--no-split-people",
        action="store_true",
        help="Keep Smileys and People merged in one tab (9 tabs total instead of 10)",
    )
    parser.add_argument(
        "--dedupe",
        action="store_true",
        help="Remove cross-listed duplicate base emojis across categories",
    )
    parser.add_argument(
        "--max-alternates",
        type=int,
        default=0,
        help="Optional cap on long-press alternates per emoji (0 = keep all)",
    )
    parser.add_argument(
        "--clean",
        action="store_true",
        default=True,
        help="Clean output res/ directory before generating (default: true)",
    )
    parser.add_argument(
        "--patches-res",
        type=Path,
        default=script_dir.parent / "patches" / "emoji" / "res",
        help="Target patches/emoji/res directory to sync generated assets into",
    )
    parser.add_argument(
        "--no-sync-patches",
        action="store_true",
        help="Only write to --out-dir without copying into patches/emoji/res",
    )
    parser.add_argument(
        "--apply-decoded",
        type=Path,
        default=None,
        help="Optionally copy generated assets into an apktool-decoded directory",
    )
    parser.add_argument(
        "--supplement",
        type=Path,
        default=script_dir / "legacy_emoji_supplement.json",
        help="Path to the legacy emoji supplement JSON merged into metadata groups",
    )
    parser.add_argument(
        "--manifest",
        type=Path,
        default=None,
        help="Path to write generated_manifest.json (default: emoji/generated_manifest.json)",
    )
    args = parser.parse_args()

    if not args.metadata.is_file():
        print(f"Error: metadata JSON not found: {args.metadata}", file=sys.stderr)
        return 1
    if not args.supplement.is_file():
        print(f"Error: supplement JSON not found: {args.supplement}", file=sys.stderr)
        return 1

    raw_groups = json.loads(args.metadata.read_text(encoding="utf-8"))
    by_group: dict[str, list[dict]] = {g["group"]: list(g["emoji"]) for g in raw_groups}
    supplement_groups = json.loads(args.supplement.read_text(encoding="utf-8"))
    for supplement_group in supplement_groups:
        by_group.setdefault(supplement_group["group"], []).extend(supplement_group["emoji"])

    split_people = not args.no_split_people
    categories = SPLIT_CATEGORIES if split_people else MERGED_CATEGORIES
    tab_count = len(categories) + 1  # Tab 1 is always Recent

    # Validate required groups exist in metadata JSON
    required_groups = {spec.metadata_group for spec in categories}
    if not split_people:
        required_groups.add("People")
    missing_groups = sorted(required_groups - set(by_group))
    if missing_groups:
        print(f"Error: metadata JSON missing expected groups: {missing_groups}", file=sys.stderr)
        return 1

    if args.clean and args.out_dir.exists():
        shutil.rmtree(args.out_dir)
    args.out_dir.mkdir(parents=True, exist_ok=True)

    seen_bases: set[tuple[int, ...]] | None = set() if args.dedupe else None
    category_stats: list[dict[str, object]] = []
    generated_files: list[str] = []

    # 1. Generate emoji category XMLs (both res/xml-v25/ and res/xml/ fallback)
    for idx, spec in enumerate(categories, start=2):
        entries = list(by_group[spec.metadata_group])
        if not split_people and spec.metadata_group == "Smileys and emotions":
            entries.extend(by_group["People"])

        xml_text, p_cnt, lp_cnt = render_category_xml(
            entries,
            max_alternates=args.max_alternates,
            seen_bases=seen_bases,
        )
        for qualifier in ("xml-v25", "xml"):
            out_path = args.out_dir / qualifier / f"{spec.xml_basename}.xml"
            write_text(out_path, xml_text)
            generated_files.append(str(out_path.relative_to(args.out_dir)).replace("\\", "/"))

        category_stats.append({
            "tab": idx,
            "state": f"SUB_CATEGORY_{idx}",
            "metadata_group": spec.metadata_group if split_people or spec.metadata_group != "Smileys and emotions" else "Smileys and emotions + People",
            "xml_file": f"{spec.xml_basename}.xml",
            "primary_keys": p_cnt,
            "longpress_variants": lp_cnt,
        })

    # Emoji-only popup layout is needed for the 6-column long-press grid.
    popup_layout_rel = "layout/popup_bubble_rectangular_label_small_material_keep_order.xml"
    write_text(args.out_dir / popup_layout_rel, POPUP_KEEP_ORDER_LAYOUT_XML)
    generated_files.append(popup_layout_rel)

    # 2. Generate split-tab wiring, layouts, icon, and new IDs/strings (only needed when splitting into 10 tabs)
    if split_people:
        # Sub-category wrappers 1..10
        sub1_path = args.out_dir / "xml" / "softkeys_input_emoji_sub_category_1.xml"
        write_text(sub1_path, render_sub_category_1_xml())
        generated_files.append(str(sub1_path.relative_to(args.out_dir)).replace("\\", "/"))

        for idx, spec in enumerate(categories, start=2):
            sub_path = args.out_dir / "xml" / f"softkeys_input_emoji_sub_category_{idx}.xml"
            write_text(sub_path, render_sub_category_xml(idx, spec))
            generated_files.append(str(sub_path.relative_to(args.out_dir)).replace("\\", "/"))

        # Body & header keymappings + sub-category tab softkeys
        wiring_files = {
            "xml/softkeys_body_smiley.xml": render_softkeys_body_smiley_xml(tab_count),
            "xml/keymapping_body_smiley.xml": render_keymapping_body_smiley_xml(tab_count),
            "xml/keymapping_header_smiley.xml": render_keymapping_header_smiley_xml(tab_count),
            "xml/softkeys_non_prime_smiley_sub_category.xml": render_softkeys_non_prime_smiley_sub_category_xml(categories),
            "layout/keyboard_non_prime_header_sub_category.xml": render_header_layout_phone_xml(tab_count),
            "layout-sw600dp-v13/keyboard_non_prime_header_sub_category.xml": render_header_layout_tablet_xml(tab_count),
            "drawable/ic_key_sub_category_smiley_people_dark_theme.xml": PEOPLE_ICON_VECTOR_XML,
        }
        for rel_str, content in wiring_files.items():
            out_path = args.out_dir / rel_str
            write_text(out_path, content)
            generated_files.append(rel_str)

        # New resource IDs & localized strings (separate file to avoid AAPT2 duplicate-resource errors)
        for locale_dir, labels in LOCALIZED_SPLIT_LABELS.items():
            rel_str = f"{locale_dir}/emoji_category_split.xml"
            out_path = args.out_dir / rel_str
            write_text(out_path, render_values_split_xml(locale_dir, labels))
            generated_files.append(rel_str)

    xml_count = validate_xml_tree(args.out_dir)

    manifest_path = args.manifest if args.manifest is not None else script_dir / "generated_manifest.json"
    previous_files: list[str] = []
    if manifest_path.is_file():
        try:
            previous_files = json.loads(manifest_path.read_text(encoding="utf-8")).get("generated_files", [])
        except (json.JSONDecodeError, OSError):
            previous_files = []

    manifest = {
        "metadata_source": repo_relative_source(args.metadata, script_dir),
        "metadata_sha256": sha256_file(args.metadata),
        "supplement_source": repo_relative_source(args.supplement, script_dir),
        "supplement_sha256": sha256_file(args.supplement),
        "split_people": split_people,
        "tab_count": tab_count,
        "dedupe": args.dedupe,
        "max_alternates": args.max_alternates,
        "total_xml_files": xml_count,
        "categories": category_stats,
        "generated_files": sorted(generated_files),
    }
    write_text(manifest_path, json.dumps(manifest, ensure_ascii=False, indent=2) + "\n")

    total_primary = sum(int(c["primary_keys"]) for c in category_stats)
    total_lp = sum(int(c["longpress_variants"]) for c in category_stats)
    print(f"Metadata source : {args.metadata.name}")
    print(f"Mode            : {'10 tabs (Recent + 9 split categories)' if split_people else '9 tabs (Recent + 8 merged categories)'}")
    print(f"Output dir      : {args.out_dir}")
    print(f"Generated XMLs  : {xml_count} (all validated)")
    print(f"Total entries   : {total_primary} primary keys, {total_lp} long-press variants")
    for c in category_stats:
        print(
            f"  Tab {c['tab']:2d} ({c['state']:15s}) {str(c['metadata_group']):24s} -> {c['xml_file']} "
            f"(primary={c['primary_keys']}, longpress={c['longpress_variants']})"
        )

    if not args.no_sync_patches:
        synced = sync_to_patches_res(args.out_dir, args.patches_res, previous_files=previous_files)
        print(f"Synced {synced} files into {args.patches_res}")

    if args.apply_decoded is not None:
        copied = apply_to_decoded_dir(args.out_dir, args.apply_decoded)
        print(f"Applied {copied} files into {args.apply_decoded}")

    return 0


if __name__ == "__main__":
    raise SystemExit(main())
