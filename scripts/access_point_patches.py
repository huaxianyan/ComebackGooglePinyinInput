"""Adds the floating-keyboard entry to the shortcut list.

The stock `init_access_points` array gives every entry a style, and `GoogleInputMethodService`
builds and registers each one at startup. A style is six attributes, and the patch needs only
`apStringId`: the rest (registration, rendering, safe handling) already work for existing entries.

Vector icons are required. The runtime tints them, so every path must share one color value; a
single stray path shows up as a blank icon. Fixed-colour drawables do not tint, so a raster asset
would not follow the theme.
"""

from pathlib import Path

STRING_ID = "id_access_point_floating"
STRING_LABEL = "label_access_point_floating"
STRING_DESC = "access_point_floating_content_desc"
STYLE = "FloatingAccessPoint"
DRAWABLE = "ic_access_point_floating"

NL = chr(10)

VECTOR = """<?xml version="1.0" encoding="utf-8"?>
<vector xmlns:android="http://schemas.android.com/apk/res/android"
    android:width="24dp"
    android:height="24dp"
    android:viewportWidth="24"
    android:viewportHeight="24">
    <path
        android:fillColor="#FFFFFFFF"
        android:fillType="evenOdd"
        android:pathData="M5.55,5.02H18.45A2.2,2.2 0 0 1 20.65,7.22V12.28A2.2,2.2 0 0 1 18.45,14.48H5.55A2.2,2.2 0 0 1 3.35,12.28V7.22A2.2,2.2 0 0 1 5.55,5.02ZM6.1,6.88H8.1A0.3,0.3 0 0 1 8.4,7.17V9.17A0.3,0.3 0 0 1 8.1,9.47H6.1A0.3,0.3 0 0 1 5.8,9.17V7.17A0.3,0.3 0 0 1 6.1,6.88ZM11,6.88H13A0.3,0.3 0 0 1 13.3,7.17V9.17A0.3,0.3 0 0 1 13,9.47H11A0.3,0.3 0 0 1 10.7,9.17V7.17A0.3,0.3 0 0 1 11,6.88ZM15.9,6.88H17.9A0.3,0.3 0 0 1 18.2,7.17V9.17A0.3,0.3 0 0 1 17.9,9.47H15.9A0.3,0.3 0 0 1 15.6,9.17V7.17A0.3,0.3 0 0 1 15.9,6.88ZM6.1,10.72H17.9A0.3,0.3 0 0 1 18.2,11.03V12.32A0.3,0.3 0 0 1 17.9,12.62H6.1A0.3,0.3 0 0 1 5.8,12.32V11.03A0.3,0.3 0 0 1 6.1,10.72Z" />
    <path
        android:fillColor="#FFFFFFFF"
        android:pathData="M5,17.08H19A0.95,0.95 0 0 1 19.95,18.03V18.03A0.95,0.95 0 0 1 19,18.98H5A0.95,0.95 0 0 1 4.05,18.03V18.03A0.95,0.95 0 0 1 5,17.08Z" />
</vector>
"""


def apply_floating_access_point(decoded: Path) -> None:
    """Adds the floating-keyboard entry to the stock access point list."""
    values = decoded / "res/values"

    _add_strings(values / "strings.xml")
    _add_style(values / "styles.xml")
    _add_to_init_array(values / "arrays.xml")
    _add_drawable(decoded)


def _add_strings(path: Path) -> None:
    source = path.read_text(encoding="utf-8")
    anchor = '    <string name="id_access_point_one_handed">access_point_one_handed</string>' + NL
    if STRING_ID in source:
        return
    addition = (
        anchor
        + f'    <string name="{STRING_ID}">access_point_floating</string>' + NL
        + f'    <string name="{STRING_LABEL}">悬浮</string>' + NL
        + f'    <string name="{STRING_DESC}">悬浮键盘</string>' + NL
    )
    if anchor not in source:
        raise SystemExit("strings.xml: id_access_point_one_handed anchor missing")
    path.write_text(source.replace(anchor, addition, 1), encoding="utf-8")


def _add_style(path: Path) -> None:
    source = path.read_text(encoding="utf-8")
    if f'name="{STYLE}"' in source:
        return
    anchor = '    <style name="MoreAccessPoints">' + NL
    if anchor not in source:
        raise SystemExit("styles.xml: MoreAccessPoints anchor missing")
    style = (
        f'    <style name="{STYLE}">' + NL
        + f'        <item name="apStringId">@string/{STRING_ID}</item>' + NL
        + f'        <item name="apIcon">@drawable/{DRAWABLE}</item>' + NL
        + f'        <item name="apLabel">@string/{STRING_LABEL}</item>' + NL
        + f'        <item name="apContentDescription">@string/{STRING_DESC}</item>' + NL
        + "    </style>" + NL
        + anchor
    )
    path.write_text(source.replace(anchor, style, 1), encoding="utf-8")


def _add_to_init_array(path: Path) -> None:
    source = path.read_text(encoding="utf-8")
    if f"@style/{STYLE}" in source:
        return
    anchor = (
        "    <array name=\"init_access_points\">" + NL
        + "        <item>@style/MoreAccessPoints</item>" + NL
    )
    if anchor not in source:
        raise SystemExit("arrays.xml: init_access_points anchor missing")
    addition = anchor + f"        <item>@style/{STYLE}</item>" + NL
    path.write_text(source.replace(anchor, addition, 1), encoding="utf-8")


def _add_drawable(decoded: Path) -> None:
    target = decoded / "res/drawable" / f"{DRAWABLE}.xml"
    target.parent.mkdir(parents=True, exist_ok=True)
    target.write_text(VECTOR, encoding="utf-8")
