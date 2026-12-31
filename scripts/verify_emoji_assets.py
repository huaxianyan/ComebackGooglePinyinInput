#!/usr/bin/env python3
"""Verify generated Emoji 18.0 assets and the final APK resource contract."""

from __future__ import annotations

import argparse
import hashlib
import json
import re
import subprocess
import sys
import tempfile
import xml.etree.ElementTree as ET
from pathlib import Path

ROOT = Path(__file__).resolve().parents[1]
GENERATOR = ROOT / "emoji" / "generate_emoji_assets.py"
METADATA = ROOT / "emoji" / "emoji_18_0_ordering.json"
SUPPLEMENT = ROOT / "emoji" / "legacy_emoji_supplement.json"
PATCHES = ROOT / "patches" / "emoji" / "res"
MANIFEST = ROOT / "emoji" / "generated_manifest.json"
REFERENCE_RE = re.compile(r"@(xml|id|string|drawable|attr|layout|integer|color|style|array|bool|dimen|plurals)/([A-Za-z0-9_.]+)")

EXPECTED_SUPPLEMENT: tuple[tuple[int, ...], ...] = (
    (0x1F46A,),
    (0x1F468, 0x200D, 0x1F469, 0x200D, 0x1F467),
    (0x1F468, 0x200D, 0x1F469, 0x200D, 0x1F467, 0x200D, 0x1F466),
    (0x1F468, 0x200D, 0x1F469, 0x200D, 0x1F466, 0x200D, 0x1F466),
    (0x1F468, 0x200D, 0x1F469, 0x200D, 0x1F467, 0x200D, 0x1F467),
    (0x1F468, 0x200D, 0x1F468, 0x200D, 0x1F466),
    (0x1F468, 0x200D, 0x1F468, 0x200D, 0x1F467),
    (0x1F468, 0x200D, 0x1F468, 0x200D, 0x1F467, 0x200D, 0x1F466),
    (0x1F468, 0x200D, 0x1F468, 0x200D, 0x1F466, 0x200D, 0x1F466),
    (0x1F468, 0x200D, 0x1F468, 0x200D, 0x1F467, 0x200D, 0x1F467),
    (0x1F469, 0x200D, 0x1F469, 0x200D, 0x1F466),
    (0x1F469, 0x200D, 0x1F469, 0x200D, 0x1F467),
    (0x1F469, 0x200D, 0x1F469, 0x200D, 0x1F467, 0x200D, 0x1F466),
    (0x1F469, 0x200D, 0x1F469, 0x200D, 0x1F466, 0x200D, 0x1F466),
    (0x1F469, 0x200D, 0x1F469, 0x200D, 0x1F467, 0x200D, 0x1F467),
)

EXPECTED_OVERRIDE_PUBLIC = {
    ("drawable", "ic_key_sub_category_smiley_people_dark_theme"),
    ("xml", "softkeys_input_emoji_category_people"),
    ("xml", "softkeys_input_emoji_sub_category_10"),
    ("id", "key_pos_non_prime_sub_category_10"),
    ("id", "softkeys_input_emoji_sub_category_10"),
    ("id", "softkey_non_prime_smiley_sub_category_10_active"),
    ("id", "softkey_non_prime_smiley_sub_category_10_deactive"),
    ("string", "smiley_category_people_content_desc"),
    ("string", "smiley_category_smiley_emotions_content_desc"),
}


def normalized_text(path: Path) -> str:
    return path.read_text(encoding="utf-8").replace("\r\n", "\n")


def sha256_file(path: Path) -> str:
    normalized = path.read_text(encoding="utf-8").replace("\r\n", "\n")
    return hashlib.sha256(normalized.encode("utf-8")).hexdigest()


def codepoint_string(codepoints: tuple[int, ...]) -> str:
    return "".join(f"U+{cp:04X}" for cp in codepoints)


def verify_generated_sources() -> list[str]:
    errors: list[str] = []
    work_root = ROOT / "work"
    work_root.mkdir(exist_ok=True)
    with tempfile.TemporaryDirectory(prefix="verify-emoji-", dir=work_root) as temp:
        temp_dir = Path(temp)
        command = [
            sys.executable,
            str(GENERATOR),
            "--metadata", str(METADATA),
            "--supplement", str(SUPPLEMENT),
            "--out-dir", str(temp_dir / "res"),
            "--manifest", str(temp_dir / "generated_manifest.json"),
            "--no-sync-patches",
        ]
        result = subprocess.run(
            command, cwd=ROOT, capture_output=True, text=True,
            encoding="utf-8", errors="replace")
        if result.returncode != 0:
            raise RuntimeError(
                "Emoji asset generation failed:\n" + result.stdout + result.stderr)
        generated_res = temp_dir / "res"
        generated_files = {
            path.relative_to(generated_res).as_posix()
            for path in generated_res.rglob("*") if path.is_file()
        }
        committed_files = {
            path.relative_to(PATCHES).as_posix()
            for path in PATCHES.rglob("*") if path.is_file()
        }
        missing = sorted(generated_files - committed_files)
        extra = sorted(committed_files - generated_files)
        if missing:
            errors.append(f"patches/emoji/res is missing generated files: {missing}")
        if extra:
            errors.append(f"patches/emoji/res has unexpected files: {extra}")
        for rel_path in sorted(generated_files & committed_files):
            if normalized_text(generated_res / rel_path) != normalized_text(PATCHES / rel_path):
                errors.append(f"generated Emoji resource differs from source: {rel_path}")

        generated_manifest = json.loads(
            (temp_dir / "generated_manifest.json").read_text(encoding="utf-8"))
        committed_manifest = json.loads(MANIFEST.read_text(encoding="utf-8"))
        if generated_manifest != committed_manifest:
            errors.append("emoji/generated_manifest.json does not match regenerated output")
        if generated_manifest.get("metadata_source") != "emoji/emoji_18_0_ordering.json":
            errors.append("metadata_source must be a repository-relative POSIX path")
        if generated_manifest.get("supplement_source") != "emoji/legacy_emoji_supplement.json":
            errors.append("supplement_source must be a repository-relative POSIX path")
        if generated_manifest.get("metadata_sha256") != sha256_file(METADATA):
            errors.append("metadata_sha256 does not match emoji/emoji_18_0_ordering.json")
        if generated_manifest.get("supplement_sha256") != sha256_file(SUPPLEMENT):
            errors.append("supplement_sha256 does not match emoji/legacy_emoji_supplement.json")
        if generated_manifest.get("tab_count") != 10 or generated_manifest.get("total_xml_files") != len(generated_files):
            errors.append("manifest tab_count or total_xml_files is inconsistent")
        if sorted(generated_manifest.get("generated_files", [])) != sorted(generated_files):
            errors.append("manifest generated_files does not list the generated resource set")

    supplement_groups = json.loads(SUPPLEMENT.read_text(encoding="utf-8"))
    supplement_bases = {
        tuple(entry["base"])
        for group in supplement_groups for entry in group["emoji"]
    }
    if supplement_bases != set(EXPECTED_SUPPLEMENT):
        errors.append("legacy_emoji_supplement.json must contain exactly the 15 standard family sequences")
    people_xml = (PATCHES / "xml" / "softkeys_input_emoji_category_people.xml").read_text(encoding="utf-8")
    for sequence in EXPECTED_SUPPLEMENT:
        if f'param_data="{codepoint_string(sequence)}"' not in people_xml:
            errors.append(f"People category is missing family sequence {codepoint_string(sequence)}")
    for removed in ((0x1F93B,), (0x1F946,)):
        if f'param_data="{codepoint_string(removed)}"' in people_xml:
            errors.append(f"People category still contains nonstandard legacy sequence {codepoint_string(removed)}")

    popup_layout = PATCHES / "layout" / "popup_bubble_rectangular_label_small_material_keep_order.xml"
    popup_text = normalized_text(popup_layout)
    if 'max_item_per_row="6"' not in popup_text:
        errors.append("Emoji popup layout must set max_item_per_row=6")
    if "popup_bubble_rectangular_label_small_max_item_per_row" in popup_text:
        errors.append("Emoji popup layout must not use the shared popup integer")
    wrapper = (PATCHES / "xml" / "softkeys_input_emoji_sub_category_2.xml").read_text(encoding="utf-8")
    if "@string/smiley_category_smiley_emotions_content_desc" not in wrapper:
        errors.append("Smileys and emotions wrapper must use its own content description")

    apply_text = (ROOT / "scripts" / "apply_patches.py").read_text(encoding="utf-8")
    if "override_emoji: bool = True" not in apply_text:
        errors.append("apply_patches.py must default override_emoji to True")
    if re.search(r'"--override-emoji",\s*action=argparse\.BooleanOptionalAction,\s*default=True', apply_text) is None:
        errors.append("apply_patches.py --override-emoji must default to True")
    if "popup_bubble_rectangular_label_small_max_item_per_row" in apply_text:
        errors.append("apply_patches.py must not modify the shared popup integer")
    if '"popup_bubble_rectangular_label_small_material_keep_order.xml"' not in apply_text:
        errors.append("apply_patches.py must allow the Emoji popup layout override")
    if "[bool]$OverrideEmoji = $true" not in normalized_text(ROOT / "scripts" / "build.ps1"):
        errors.append("build.ps1 must default OverrideEmoji to True")
    for script_name in ("build_modern_settings_host.py", "build_no_apktool_chain.py"):
        script_text = normalized_text(ROOT / "scripts" / script_name)
        if re.search(r'"--override-emoji",\s*action=argparse\.BooleanOptionalAction,\s*default=True', script_text) is None:
            errors.append(f"{script_name} must default --override-emoji to True")
    workflow_text = normalized_text(ROOT / ".github" / "workflows" / "build-release.yml")
    if re.search(r'override_emoji:\s*\n(?:\s+.*\n)*?\s+default: true', workflow_text) is None:
        errors.append("build-release.yml override_emoji input must default to true")
    if "OVERRIDE_EMOJI: ${{ inputs.override_emoji || (github.event_name != 'workflow_dispatch' && 'true') || 'false' }}" not in workflow_text:
        errors.append("build-release.yml must default OVERRIDE_EMOJI to true on tags and keep workflow_dispatch false override")
    if 'if ($env:OVERRIDE_EMOJI -eq "true") { $arguments += "--override-emoji" }' not in workflow_text:
        errors.append("build-release.yml must enable emoji only when OVERRIDE_EMOJI is true")
    return errors


def public_resources(decoded: Path) -> set[tuple[str, str]]:
    public_xml = decoded / "res" / "values" / "public.xml"
    root = ET.parse(public_xml).getroot()
    return {
        (node.attrib["type"], node.attrib["name"])
        for node in root.findall("public")
    }


def header_tab_ids(decoded: Path) -> list[list[int]]:
    results = []
    for path in sorted((decoded / "res").glob("layout*/keyboard_non_prime_header_sub_category.xml")):
        ids = [int(value) for value in re.findall(r"@id/key_pos_non_prime_sub_category_(\d+)", path.read_text(encoding="utf-8"))]
        results.append(ids)
    return results


def integer_value(decoded: Path, name: str) -> str | None:
    for path in sorted((decoded / "res").glob("values*/integers.xml")):
        root = ET.parse(path).getroot()
        for node in root.findall("integer"):
            if node.attrib.get("name") == name:
                return (node.text or "").strip()
    return None


def verify_decoded(decoded: Path, override_emoji: bool) -> list[str]:
    errors: list[str] = []
    res = decoded / "res"
    if not res.is_dir():
        return [f"decoded res directory not found: {res}"]
    public = public_resources(decoded)
    tabs = header_tab_ids(decoded)
    if not tabs:
        errors.append("keyboard_non_prime_header_sub_category.xml layout variants not found")
    for ids in tabs:
        expected = list(range(1, 11 if override_emoji else 10))
        if ids != expected:
            errors.append(f"header layout tab ids {ids!r} != expected {expected!r}")

    popup_paths = sorted(res.glob("layout*/popup_bubble_rectangular_label_small_material_keep_order.xml"))
    popup_text = "\n".join(normalized_text(path) for path in popup_paths)
    if not popup_paths:
        errors.append("popup_bubble_rectangular_label_small_material_keep_order.xml not found in decoded tree")
    if integer_value(decoded, "popup_bubble_rectangular_label_small_max_item_per_row") != "5":
        errors.append("shared popup integer must remain 5")
    punctuation_popups = sorted(res.glob("layout*/popup_bubble_rectangular_label_small_material.xml"))
    if not punctuation_popups:
        errors.append("punctuation popup layout not found in decoded tree")
    for punctuation_popup in punctuation_popups:
        if "popup_bubble_rectangular_label_small_max_item_per_row" not in normalized_text(punctuation_popup):
            errors.append("punctuation popup layout must keep using the shared popup integer")

    if override_emoji:
        missing_public = sorted(EXPECTED_OVERRIDE_PUBLIC - public)
        if missing_public:
            errors.append(f"decoded public resources missing Emoji overrides: {missing_public}")
        if 'max_item_per_row="6"' not in popup_text:
            errors.append("decoded Emoji popup layout lost max_item_per_row=6")
        if "popup_bubble_rectangular_label_small_max_item_per_row" in popup_text:
            errors.append("decoded Emoji popup layout must not reference the shared popup integer")
        generated_files = {
            path.relative_to(PATCHES).as_posix()
            for path in PATCHES.rglob("*") if path.is_file()
        }
        for rel_path in sorted(generated_files):
            relative = Path(rel_path)
            if relative.parts[0].startswith("values"):
                continue
            target = res / relative
            if relative.parts[0] == "layout-sw600dp-v13" and not target.exists():
                target = res / "layout-sw600dp" / Path(*relative.parts[1:])
            if not target.exists():
                errors.append(f"decoded tree is missing Emoji override: {rel_path}")
        for path in sorted(PATCHES.rglob("*.xml")):
            for match in REFERENCE_RE.finditer(normalized_text(path)):
                key = (match.group(1), match.group(2))
                if key not in public:
                    errors.append(
                        f"generated resource {path.relative_to(PATCHES).as_posix()} references missing @{key[0]}/{key[1]}")
        for locale in ("values", "values-zh", "values-zh-rTW", "values-zh-rHK"):
            strings_path = res / locale / "strings.xml"
            if not strings_path.is_file():
                errors.append(f"decoded Emoji strings missing locale file: {locale}")
                continue
            root = ET.parse(strings_path).getroot()
            names = {node.attrib.get("name"): (node.text or "").strip() for node in root.findall("string")}
            for string_name in ("smiley_category_smiley_emotions_content_desc", "smiley_category_people_content_desc"):
                if not names.get(string_name):
                    errors.append(f"decoded {locale} strings missing {string_name}")
    else:
        unexpected = sorted(EXPECTED_OVERRIDE_PUBLIC & public)
        if unexpected:
            errors.append(f"stock build unexpectedly contains Emoji overrides: {unexpected}")
        if 'max_item_per_row="6"' in popup_text:
            errors.append("stock build must keep the original popup layout")
        if "popup_bubble_rectangular_label_small_max_item_per_row" not in popup_text:
            errors.append("stock popup layout must keep the shared popup integer reference")
        if (res / "values" / "emoji_category_split.xml").exists():
            errors.append("stock build unexpectedly contains emoji_category_split.xml")
    return errors


def main() -> int:
    parser = argparse.ArgumentParser(description=__doc__)
    parser.add_argument("decoded", type=Path, help="decoded final APK directory")
    parser.add_argument(
        "--override-emoji",
        action=argparse.BooleanOptionalAction,
        default=None,
        help="expected build mode; inferred from public.xml when omitted",
    )
    args = parser.parse_args()

    errors = verify_generated_sources()
    decoded = args.decoded.resolve()
    override_emoji = args.override_emoji
    if override_emoji is None:
        override_emoji = ("string", "smiley_category_people_content_desc") in public_resources(decoded)
    errors.extend(verify_decoded(decoded, override_emoji))

    if errors:
        print("Emoji asset verification failed:", file=sys.stderr)
        for error in errors:
            print(f"- {error}", file=sys.stderr)
        return 1
    mode = "override" if override_emoji else "stock"
    print(f"Emoji assets verified: 40 generated XMLs, {mode} build contract, 15 legacy family sequences")
    return 0


if __name__ == "__main__":
    raise SystemExit(main())
