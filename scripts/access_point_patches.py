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
        android:strokeColor="#FFFFFFFF"
        android:strokeWidth="1.7"
        android:strokeLineCap="round"
        android:strokeLineJoin="round"
        android:pathData="M5.4,5.15H18.6Q20.8,5.15 20.8,7.35V12.75Q20.8,14.95 18.6,14.95H5.4Q3.2,14.95 3.2,12.75V7.35Q3.2,5.15 5.4,5.15Z" />
    <path
        android:strokeColor="#FFFFFFFF"
        android:strokeWidth="1.6"
        android:strokeLineCap="round"
        android:pathData="M5.8,8.05H5.8M8.3,8.05H8.3M10.8,8.05H10.8M13.3,8.05H13.3M15.8,8.05H15.8M18.2,8.05H18.2" />
    <path
        android:strokeColor="#FFFFFFFF"
        android:strokeWidth="1.7"
        android:strokeLineCap="round"
        android:pathData="M6.6,11.95H17.4" />
    <path
        android:strokeColor="#FFFFFFFF"
        android:strokeWidth="1.9"
        android:strokeLineCap="round"
        android:pathData="M5.95,18.75H18.05" />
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


CLIPBOARD_STRING_ID = "id_access_point_clipboard"
CLIPBOARD_STRING_LABEL = "label_access_point_clipboard"
CLIPBOARD_STRING_DESC = "access_point_clipboard_content_desc"
CLIPBOARD_STYLE = "ClipboardAccessPoint"
CLIPBOARD_DRAWABLE = "ic_access_point_clipboard"

CLIPBOARD_VECTOR = """<?xml version="1.0" encoding="utf-8"?>
<vector xmlns:android="http://schemas.android.com/apk/res/android"
    android:width="24dp"
    android:height="24dp"
    android:viewportWidth="24"
    android:viewportHeight="24">
    <path
        android:strokeColor="#FFFFFFFF"
        android:strokeWidth="1.7"
        android:strokeLineCap="round"
        android:strokeLineJoin="round"
        android:pathData="M9,4.2H15V6.6H9Z" />
    <path
        android:strokeColor="#FFFFFFFF"
        android:strokeWidth="1.7"
        android:strokeLineCap="round"
        android:strokeLineJoin="round"
        android:pathData="M15,5.2H17.2Q19.4,5.2 19.4,7.4V18.6Q19.4,20.8 17.2,20.8H6.8Q4.6,20.8 4.6,18.6V7.4Q4.6,5.2 6.8,5.2H9" />
    <path
        android:strokeColor="#FFFFFFFF"
        android:strokeWidth="1.6"
        android:strokeLineCap="round"
        android:pathData="M8.4,10.6H15.6M8.4,13.8H15.6M8.4,17H13.2" />
</vector>
"""


CLIPBOARD_PANEL_ICONS = {
    "ic_clipboard_panel_pin": (
        'M16,9V4h1c0.55,0 1,-0.45 1,-1s-0.45,-1 -1,-1H7c-0.55,0 -1,0.45 -1,1s0.45,1 1,1h1v5'
        'c0,1.66 -1.34,3 -3,3v2h5.97v7l1,1 1,-1v-7H19v-2c-1.66,0 -3,-1.34 -3,-3z'
    ),
    "ic_clipboard_panel_trash": (
        'M16,9v10H8V9h8m-1.5,-6h-5l-1,1H5v2h14V4h-3.5l-1,-1zM18,7H6v12c0,1.1 0.9,2 2,2h8'
        'c1.1,0 2,-0.9 2,-2V7z'
    ),
    "ic_clipboard_panel_close": (
        'M19,6.41L17.59,5 12,10.59 6.41,5 5,6.41 10.59,12 5,17.59 6.41,19 12,13.41 17.59,19 19,17.59 13.41,12z'
    ),
    "ic_clipboard_panel_back": (
        'M20,11H7.83l5.59,-5.59L12,4l-8,8 8,8 1.41,-1.41L7.83,13H20v-2z'
    ),
    "ic_clipboard_panel_check": (
        'M9,16.17L4.83,12l-1.42,1.41L9,19 21,7l-1.41,-1.41z'
    ),
    "ic_clipboard_panel_eye": (
        'M12,4.5C7,4.5 2.73,7.61 1,12c1.73,4.39 6,7.5 11,7.5s9.27,-3.11 11,-7.5'
        'c-1.73,-4.39 -6,-7.5 -11,-7.5zM12,17c-2.76,0 -5,-2.24 -5,-5s2.24,-5 5,-5 5,2.24 5,5'
        ' -2.24,5 -5,5zM12,9c-1.66,0 -3,1.34 -3,3s1.34,3 3,3 3,-1.34 3,-3 -1.34,-3 -3,-3z'
    ),
    "ic_clipboard_panel_eye_off": (
        'M12,7c2.76,0 5,2.24 5,5 0,0.65 -0.13,1.26 -0.36,1.83l2.92,2.92'
        'c1.51,-1.26 2.7,-2.89 3.43,-4.75 -1.73,-4.39 -6,-7.5 -11,-7.5'
        ' -1.4,0 -2.74,0.25 -3.98,0.7l2.16,2.16C10.74,7.13 11.35,7 12,7z'
        'M2,4.27l2.28,2.28 0.46,0.46C3.08,8.3 1.78,10.02 1,12'
        'c1.73,4.39 6,7.5 11,7.5 1.55,0 3.03,-0.3 4.38,-0.84l0.42,0.42L19.73,22 21,20.73'
        ' 3.27,3 2,4.27zM7.53,9.8l1.55,1.55c-0.05,0.21 -0.08,0.43 -0.08,0.65'
        ' 0,1.66 1.34,3 3,3 0.22,0 0.44,-0.03 0.65,-0.08l1.55,1.55'
        'c-0.67,0.33 -1.41,0.53 -2.2,0.53 -2.76,0 -5,-2.24 -5,-5 0,-0.79 0.2,-1.53 0.53,-2.2z'
    ),
}

CLIPBOARD_PANEL_ICON_VECTOR = """<?xml version="1.0" encoding="utf-8"?>
<vector xmlns:android="http://schemas.android.com/apk/res/android"
    android:width="24dp"
    android:height="24dp"
    android:viewportWidth="24"
    android:viewportHeight="24">
    <path
        android:fillColor="#FFFFFFFF"
        android:pathData="%s" />
</vector>
"""


def apply_clipboard_access_point(decoded: Path) -> None:
    """Adds the clipboard entry next to the floating-keyboard entry."""
    values = decoded / "res/values"

    _add_clipboard_strings(values / "strings.xml")
    _add_clipboard_localized_strings(decoded)
    _add_clipboard_style(values / "styles.xml")
    _add_clipboard_to_init_array(values / "arrays.xml")
    _add_clipboard_drawable(decoded)
    _add_clipboard_panel_icons(decoded)


def _add_clipboard_strings(path: Path) -> None:
    source = path.read_text(encoding="utf-8")
    if CLIPBOARD_STRING_ID in source:
        return
    anchor = f'    <string name="{STRING_DESC}">悬浮键盘</string>' + NL
    if anchor not in source:
        raise SystemExit("strings.xml: floating content desc anchor missing")
    addition = (
        anchor
        + f'    <string name="{CLIPBOARD_STRING_ID}">access_point_clipboard</string>' + NL
        + f'    <string name="{CLIPBOARD_STRING_LABEL}">Clipboard</string>' + NL
        + f'    <string name="{CLIPBOARD_STRING_DESC}">Clipboard</string>' + NL
    )
    path.write_text(source.replace(anchor, addition, 1), encoding="utf-8")


def _add_clipboard_localized_strings(decoded: Path) -> None:
    locales = (
        ("values-zh", "剪贴板", "剪贴板"),
        ("values-zh-rCN", "剪贴板", "剪贴板"),
        ("values-zh-rTW", "剪貼簿", "剪貼簿"),
        ("values-zh-rHK", "剪貼簿", "剪貼簿"),
    )
    for qualifier, label, description in locales:
        path = decoded / "res" / qualifier / "strings.xml"
        if not path.exists():
            continue
        source = path.read_text(encoding="utf-8")
        if f'name="{CLIPBOARD_STRING_LABEL}"' in source:
            continue
        addition = (
            f'    <string name="{CLIPBOARD_STRING_LABEL}">{label}</string>' + NL
            + f'    <string name="{CLIPBOARD_STRING_DESC}">{description}</string>' + NL
            + "</resources>"
        )
        path.write_text(source.replace("</resources>", addition, 1), encoding="utf-8")


def _add_clipboard_style(path: Path) -> None:
    source = path.read_text(encoding="utf-8")
    if f'name="{CLIPBOARD_STYLE}"' in source:
        return
    anchor = '    <style name="MoreAccessPoints">' + NL
    if anchor not in source:
        raise SystemExit("styles.xml: MoreAccessPoints anchor missing")
    style = (
        f'    <style name="{CLIPBOARD_STYLE}">' + NL
        + f'        <item name="apStringId">@string/{CLIPBOARD_STRING_ID}</item>' + NL
        + f'        <item name="apIcon">@drawable/{CLIPBOARD_DRAWABLE}</item>' + NL
        + f'        <item name="apLabel">@string/{CLIPBOARD_STRING_LABEL}</item>' + NL
        + f'        <item name="apContentDescription">@string/{CLIPBOARD_STRING_DESC}</item>' + NL
        + "    </style>" + NL
        + anchor
    )
    path.write_text(source.replace(anchor, style, 1), encoding="utf-8")


def _add_clipboard_to_init_array(path: Path) -> None:
    source = path.read_text(encoding="utf-8")
    if f"@style/{CLIPBOARD_STYLE}" in source:
        return
    anchor = f"        <item>@style/{STYLE}</item>" + NL
    if anchor not in source:
        raise SystemExit("arrays.xml: FloatingAccessPoint anchor missing")
    addition = anchor + f"        <item>@style/{CLIPBOARD_STYLE}</item>" + NL
    path.write_text(source.replace(anchor, addition, 1), encoding="utf-8")


def _add_clipboard_drawable(decoded: Path) -> None:
    target = decoded / "res/drawable" / f"{CLIPBOARD_DRAWABLE}.xml"
    target.parent.mkdir(parents=True, exist_ok=True)
    target.write_text(CLIPBOARD_VECTOR, encoding="utf-8")


def _add_clipboard_panel_icons(decoded: Path) -> None:
    folder = decoded / "res/drawable"
    folder.mkdir(parents=True, exist_ok=True)
    for name, path in CLIPBOARD_PANEL_ICONS.items():
        (folder / f"{name}.xml").write_text(CLIPBOARD_PANEL_ICON_VECTOR % path, encoding="utf-8")

SIMPLIFIED_TRADITIONAL_STRING_ID = "id_access_point_simplified_traditional"
SIMPLIFIED_TRADITIONAL_STRING_LABEL = "label_access_point_simplified_traditional"
SIMPLIFIED_TRADITIONAL_STRING_DESC = "access_point_simplified_traditional_content_desc"
SIMPLIFIED_TRADITIONAL_STYLE = "SimplifiedTraditionalAccessPoint"
SIMPLIFIED_TRADITIONAL_DRAWABLE = "ic_access_point_simplified_traditional"

SIMPLIFIED_TRADITIONAL_VECTOR = """<?xml version="1.0" encoding="utf-8"?>
<vector xmlns:android="http://schemas.android.com/apk/res/android"
    android:width="24dp"
    android:height="24dp"
    android:viewportWidth="24"
    android:viewportHeight="24">
    <path
        android:fillColor="#FFFFFFFF"
        android:pathData="M12.87,15.07l-2.54,-2.51l0.03,-0.03c1.74,-1.94 2.98,-4.17 3.71,-6.53H17V4h-7V2H8v2H1v1.99h11.17C11.5,7.92 10.44,9.75 9,11.35 8.07,10.32 7.3,9.19 6.69,8h-2c0.73,1.63 1.73,3.17 2.98,4.56l-5.09,5.02L4,19l5,-5 3.11,3.11 0.76,-2.04zM18.5,10h-2L12,22h2l1.12,-3h4.75L21,22h2l-4.5,-12zm-2.62,7l1.62,-4.33L19.12,17h-3.24z" />
</vector>
"""


def apply_simplified_traditional_access_point(decoded: Path) -> None:
    """Adds the unpinned simplified/traditional entry to the stock access point bar."""
    values = decoded / "res/values"
    _add_simplified_traditional_strings(values / "strings.xml")
    _add_simplified_traditional_localized_strings(decoded)
    _add_simplified_traditional_style(values / "styles.xml")
    _add_simplified_traditional_to_init_array(values / "arrays.xml")
    target = decoded / "res/drawable" / f"{SIMPLIFIED_TRADITIONAL_DRAWABLE}.xml"
    target.parent.mkdir(parents=True, exist_ok=True)
    target.write_text(SIMPLIFIED_TRADITIONAL_VECTOR, encoding="utf-8")
    _bind_simplified_traditional_toolbar_label(decoded)


def _bind_simplified_traditional_toolbar_label(decoded: Path) -> None:
    path = decoded / (
        "smali/com/google/android/apps/inputmethod/libs/framework/keyboard/widget/"
        "AccessPointsBar.smali"
    )
    source = path.read_text(encoding="utf-8")
    if "bindAccessPointEntry" in source:
        return
    anchor = (
        "    .line 101" + NL
        + "    invoke-virtual {v4, v7}, Lcom/google/android/apps/inputmethod/libs/framework/keyboard/SoftKeyView;->a("
        "Lcom/google/android/apps/inputmethod/libs/framework/core/metadata/SoftKeyDef;)Z" + NL
        + NL
        + "    .line 102" + NL
    )
    if source.count(anchor) != 1:
        raise SystemExit("AccessPointsBar.smali: toolbar label binding anchor missing")
    addition = (
        "    .line 101" + NL
        + "    invoke-virtual {v4, v7}, Lcom/google/android/apps/inputmethod/libs/framework/keyboard/SoftKeyView;->a("
        "Lcom/google/android/apps/inputmethod/libs/framework/core/metadata/SoftKeyDef;)Z" + NL
        + NL
        + "    iget-object v8, v0, Laon;->a:Ljava/lang/String;" + NL
        + NL
        + "    invoke-static {v4, v8}, Lcom/google/android/inputmethod/pinyin/"
        "SimplifiedTraditionalToggleKeyView;->bindAccessPointEntry("
        "Landroid/view/View;Ljava/lang/String;)V" + NL
        + NL
        + "    .line 102" + NL
    )
    path.write_text(source.replace(anchor, addition, 1), encoding="utf-8")


def _add_simplified_traditional_strings(path: Path) -> None:
    source = path.read_text(encoding="utf-8")
    if SIMPLIFIED_TRADITIONAL_STRING_ID in source:
        return
    anchor = f'    <string name="{CLIPBOARD_STRING_DESC}">Clipboard</string>' + NL
    if anchor not in source:
        raise SystemExit("strings.xml: clipboard content desc anchor missing")
    addition = (
        anchor
        + f'    <string name="{SIMPLIFIED_TRADITIONAL_STRING_ID}">access_point_simplified_traditional</string>' + NL
        + f'    <string name="{SIMPLIFIED_TRADITIONAL_STRING_LABEL}">Simplified/Traditional</string>' + NL
        + f'    <string name="{SIMPLIFIED_TRADITIONAL_STRING_DESC}">Simplified/Traditional</string>' + NL
    )
    path.write_text(source.replace(anchor, addition, 1), encoding="utf-8")


def _add_simplified_traditional_localized_strings(decoded: Path) -> None:
    locales = (
        ("values-zh", "简繁切换", "简繁切换"),
        ("values-zh-rCN", "简繁切换", "简繁切换"),
        ("values-zh-rTW", "簡繁切換", "簡繁切換"),
        ("values-zh-rHK", "簡繁切換", "簡繁切換"),
    )
    for qualifier, label, description in locales:
        path = decoded / "res" / qualifier / "strings.xml"
        if not path.exists():
            continue
        source = path.read_text(encoding="utf-8")
        if f'name="{SIMPLIFIED_TRADITIONAL_STRING_LABEL}"' in source:
            continue
        addition = (
            f'    <string name="{SIMPLIFIED_TRADITIONAL_STRING_LABEL}">{label}</string>' + NL
            + f'    <string name="{SIMPLIFIED_TRADITIONAL_STRING_DESC}">{description}</string>' + NL
            + "</resources>"
        )
        path.write_text(source.replace("</resources>", addition, 1), encoding="utf-8")


def _add_simplified_traditional_style(path: Path) -> None:
    source = path.read_text(encoding="utf-8")
    if f'name="{SIMPLIFIED_TRADITIONAL_STYLE}"' in source:
        return
    anchor = '    <style name="MoreAccessPoints">' + NL
    if anchor not in source:
        raise SystemExit("styles.xml: MoreAccessPoints anchor missing")
    style = (
        f'    <style name="{SIMPLIFIED_TRADITIONAL_STYLE}">' + NL
        + f'        <item name="apStringId">@string/{SIMPLIFIED_TRADITIONAL_STRING_ID}</item>' + NL
        + f'        <item name="apIcon">@drawable/{SIMPLIFIED_TRADITIONAL_DRAWABLE}</item>' + NL
        + f'        <item name="apLabel">@string/{SIMPLIFIED_TRADITIONAL_STRING_LABEL}</item>' + NL
        + f'        <item name="apContentDescription">@string/{SIMPLIFIED_TRADITIONAL_STRING_DESC}</item>' + NL
        + "    </style>" + NL
        + anchor
    )
    path.write_text(source.replace(anchor, style, 1), encoding="utf-8")


def _add_simplified_traditional_to_init_array(path: Path) -> None:
    source = path.read_text(encoding="utf-8")
    if f"@style/{SIMPLIFIED_TRADITIONAL_STYLE}" in source:
        return
    anchor = f"        <item>@style/{CLIPBOARD_STYLE}</item>" + NL
    if anchor not in source:
        raise SystemExit("arrays.xml: ClipboardAccessPoint anchor missing")
    addition = anchor + f"        <item>@style/{SIMPLIFIED_TRADITIONAL_STYLE}</item>" + NL
    path.write_text(source.replace(anchor, addition, 1), encoding="utf-8")


def apply_pinned_access_points(decoded: Path) -> None:
    """Exposes minimal bridges for reusable pinned-entry SoftKeyViews."""
    path = decoded / (
        "smali/com/google/android/apps/inputmethod/libs/framework/keyboard/widget/"
        "AccessPointsBar.smali"
    )
    source = path.read_text(encoding="utf-8")
    anchor = ".method public final a(Ljava/util/List;)I"
    count = source.count(anchor)
    if count != 1:
        raise SystemExit(f"AccessPointsBar.smali: list binding anchor appears {count} times")
    has_method = (
        ".method public compatHasSoftKeyViewListener()Z" + NL
        + "    .locals 1" + NL
        + "    iget-object v0, p0, Lcom/google/android/apps/inputmethod/libs/framework/keyboard/widget/AccessPointsBar;->a:Lcom/google/android/apps/inputmethod/libs/framework/keyboard/SoftKeyViewListener;" + NL
        + "    if-nez v0, :cond_0" + NL
        + "    const/4 v0, 0x0" + NL
        + "    goto :goto_0" + NL
        + "    :cond_0" + NL
        + "    const/4 v0, 0x1" + NL
        + "    :goto_0" + NL
        + "    return v0" + NL
        + ".end method" + NL + NL
    )
    if "compatCreatePinnedView" not in source:
        methods = (
            ".method public compatCreatePinnedView(Landroid/view/ViewGroup;Ljava/lang/Object;)"
            "Landroid/view/View;" + NL
            + "    .locals 4" + NL
            + "    iget-object v0, p0, Lcom/google/android/apps/inputmethod/libs/framework/keyboard/widget/AccessPointsBar;->a:Lavb;" + NL
            + "    invoke-virtual {v0, p1}, Lavb;->a(Landroid/view/ViewGroup;)"
            "Lcom/google/android/apps/inputmethod/libs/framework/keyboard/SoftKeyView;" + NL
            + "    move-result-object v1" + NL
            + "    move-object v2, p2" + NL
            + "    check-cast v2, Laon;" + NL
            + "    const/4 v3, 0x0" + NL
            + "    const/4 p2, 0x1" + NL
            + "    invoke-virtual {v0, v2, v3, p2}, Lavb;->a(Laon;ZZ)"
            "Lcom/google/android/apps/inputmethod/libs/framework/core/metadata/SoftKeyDef;" + NL
            + "    move-result-object v2" + NL
            + "    invoke-virtual {v1, v2}, Lcom/google/android/apps/inputmethod/libs/framework/keyboard/SoftKeyView;->a("
            "Lcom/google/android/apps/inputmethod/libs/framework/core/metadata/SoftKeyDef;)Z" + NL
            + "    move-result v2" + NL
            + "    invoke-virtual {p0, v1}, Lcom/google/android/apps/inputmethod/libs/framework/keyboard/widget/AccessPointsBar;->compatBindPinnedView(Landroid/view/View;)V" + NL
            + "    return-object v1" + NL
            + ".end method" + NL + NL
            + ".method public compatBindPinnedView(Landroid/view/View;)V" + NL
            + "    .locals 2" + NL
            + "    iget-object v0, p0, Lcom/google/android/apps/inputmethod/libs/framework/keyboard/widget/AccessPointsBar;->a:Lcom/google/android/apps/inputmethod/libs/framework/keyboard/SoftKeyViewListener;" + NL
            + "    if-nez v0, :cond_0" + NL
            + "    return-void" + NL
            + "    :cond_0" + NL
            + "    move-object v1, p1" + NL
            + "    check-cast v1, Lcom/google/android/apps/inputmethod/libs/framework/keyboard/SoftKeyView;" + NL
            + "    invoke-virtual {v1, v0}, Lcom/google/android/apps/inputmethod/libs/framework/keyboard/SoftKeyView;->a("
            "Lcom/google/android/apps/inputmethod/libs/framework/keyboard/SoftKeyViewListener;)V" + NL
            + "    return-void" + NL
            + ".end method" + NL + NL
                    )
        if "compatHasSoftKeyViewListener" not in source:
            methods += has_method
        path.write_text(source.replace(anchor, methods + anchor, 1), encoding="utf-8")
        return
    if "compatHasSoftKeyViewListener" not in source:
        path.write_text(source.replace(anchor, has_method + anchor, 1), encoding="utf-8")
