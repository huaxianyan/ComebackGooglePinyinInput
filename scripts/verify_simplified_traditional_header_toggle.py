#!/usr/bin/env python3
"""Verify the Chinese Header pinned-entry contract."""

from __future__ import annotations

import argparse
import re
from pathlib import Path
from xml.etree import ElementTree

ROOT = Path(__file__).resolve().parents[1]
PREF_KEY = "show_simplified_traditional_header_toggle"
CHINESE_KEYBOARDS = (
    "keyboard_zh_cn_pinyin_qwerty.xml",
    "keyboard_zh_cn_pinyin_9key.xml",
    "keyboard_zh_cn_pinyin_tplus.xml",
    "keyboard_zh_cn_stroke.xml",
)
PIN_STRINGS = (
    "modern_settings_quick_bar_simplified_traditional",
    "modern_settings_quick_bar_pin",
    "modern_settings_quick_bar_unpin",
    "modern_settings_quick_bar_pin_dialog_title",
    "modern_settings_quick_bar_pin_dialog_message",
    "modern_settings_quick_bar_pin_confirm",
    "modern_settings_quick_bar_pin_cancel",
)


def require_all(text: str, values: tuple[str, ...], label: str) -> None:
    missing = [value for value in values if value not in text]
    if missing:
        raise RuntimeError(f"{label} is incomplete: {missing}")


def require_none(text: str, values: tuple[str, ...], label: str) -> None:
    present = [value for value in values if value in text]
    if present:
        raise RuntimeError(f"{label} still contains removed items: {present}")


def verify_sources() -> None:
    view = (ROOT / (
        "patches/java/com/google/android/inputmethod/pinyin/"
        "SimplifiedTraditionalToggleKeyView.java"
    )).read_text(encoding="utf-8")
    require_all(view, (
        "isUserLocked(getContext())",
        'PREFERENCES = "floating_keyboard_preferences"',
        'SHORTCUTS_KEY = "shortcuts"',
        'PINNED_KEY = "pinned"',
        'LEGACY_PINNED_ID = "access_point_simplified_traditional"',
        'ICON_TAG = ".icon"',
        'EDIT_ENTRY_TAG = "floating_edit_entry"',
        "bindNativeHeaderLabel(label, iconAlpha)",
        "private void applyNativeHeaderLabelState(boolean pinned)",
        "applyNativeHeaderLabelState(isLegacyEntryPinned())",
        "applyNativeHeaderLabelState(available.contains(LEGACY_PINNED_ID))",
        "isLegacyEntryPinned()",
        "nativeHeaderLabel.setAlpha(pinned ? nativeHeaderLabelAlpha / 255.0f : 1.0f)",
        "syncPinnedHeaderStyles(slots)",
        'ICON_TAG.equals(view.getTag())',
        '"key_pos_header_access_points_menu"',
        '"key_pos_header_lang_1"',
        '"key_pos_header_lang_2"',
        'ACCESS_POINTS_OVERLAY_ID = "access_points_overlay_view"',
        'VOICE_SLOT_ID = "key_pos_header_voice"',
        "AccessPointsOrder.currentPinnedIds()",
        "AccessPointsOrder.currentEntry(id)",
        "AccessPointsOrder.refreshHeaderPins(getContext())",
        "bar.compatCreatePinnedView(slots, entry)",
        "bar.compatBindPinnedView(view)",
        "geometryHidden.add(lowestVisiblePin)",
        "geometryHiddenEdit = true",
        "visiblePins >= 2",
        "isOverlayVisible(slots)",
        "root.offsetDescendantRectToMyCoords(descendant, rect)",
        "registerOnSharedPreferenceChangeListener(this)",
        "unregisterOnSharedPreferenceChangeListener(this)",
        "implements SharedPreferences.OnSharedPreferenceChangeListener,",
        "ViewTreeObserver.OnPreDrawListener",
        "refreshAllPins()",
        "hasActiveHeader()",
        "toggleFromAccessPoint()",
        "for (int i = copy.size() - 1; i >= 0; i--)",
        "view.performClick()",
        "bindAccessPointEntry(View root, String entryId)",
        "removeToolbarLabel(host, labelId)",
        "syncToolbarLabels()",
        "scheduleRefresh()",
        "private boolean attaching;",
        "private boolean extrasBound;",
        "ensureHeaderIds()",
        "legacyToggleSlotId",
        "ownsLegacyToggleSlot()",
        "if (ownsLegacyToggleSlot()) available.add(id);",
        "&& ownsLegacyToggleSlot()",
        "key_pos_header_sc_tc_toggle",
        "bar.compatHasSoftKeyViewListener()",
        "if (!isAttachedToWindow()) return;",
    ), "pinned Header View")
    for forbidden in (
        "commitText(", "enable_sc_tc_conversion", ".edit()", "EXTRA_TAG_PREFIX",
        "getLocationOnScreen", "getGlobalVisibleRect", "getRootView()",
        "PreferenceManager.getDefaultSharedPreferences",
    ):
        if forbidden in view:
            raise RuntimeError(f"pinned Header View bypasses checked state rules: {forbidden}")

    order = (ROOT / (
        "patches/java/com/google/android/inputmethod/pinyin/AccessPointsOrder.java"
    )).read_text(encoding="utf-8")
    require_all(order, (
        'PREFERENCES = "floating_keyboard_preferences"',
        'SHORTCUTS_KEY = "shortcuts"',
        'PINNED_KEY = "pinned"',
        f'LEGACY_TOGGLE_KEY = "{PREF_KEY}"',
        'LEGACY_PINNED_ID = "access_point_simplified_traditional"',
        "MAX_PINNED = 2",
        "currentPinnedIds()",
        "currentEntry(String id)",
        "refreshHeaderPins(Context context)",
        "readLegacyToggle",
        "getBoolean(LEGACY_TOGGLE_KEY, true)",
        "if (!SimplifiedTraditionalToggleKeyView.hasActiveHeader())",
        "SimplifiedTraditionalToggleKeyView.refreshAllPins()",
        "encodePinned(entries)",
        "registerEntry(Object item)",
        "availablePublished",
        "registeredEntries",
        "pinnedIds == null",
    ), "native pinned preference ordering")

    handler = (ROOT / (
        "patches/java/com/google/android/inputmethod/pinyin/"
        "SimplifiedTraditionalAccessPointHandler.java"
    )).read_text(encoding="utf-8")
    require_all(handler, (
        'STRING_ID = "id_access_point_simplified_traditional"',
        "manager.a(instance)",
        "if (!SimplifiedTraditionalToggleKeyView.toggleFromAccessPoint()) return false;",
        "manager.collapseAccessPoints()",
        "launchFeature",
        "closeFeature",
    ), "simplified/traditional access point handler")
    access_patches = (ROOT / "scripts/access_point_patches.py").read_text(encoding="utf-8")
    require_all(access_patches, (
        "SimplifiedTraditionalAccessPoint",
        "id_access_point_simplified_traditional",
        "ic_access_point_simplified_traditional",
        "apply_simplified_traditional_access_point",
    ), "simplified/traditional access point resources")
    access_points = (ROOT / "scripts/access_point_patches.py").read_text(encoding="utf-8")
    require_all(access_points, (
        "_bind_simplified_traditional_toolbar_label(decoded)",
        "SimplifiedTraditionalToggleKeyView;->bindAccessPointEntry(",
        "Landroid/view/View;Ljava/lang/String;)V",
    ), "simplified/traditional toolbar label hook")
    apply_patches = (ROOT / "scripts/apply_patches.py").read_text(encoding="utf-8")
    require_all(apply_patches, (
        "SimplifiedTraditionalAccessPointHandler;->register",
        "apply_simplified_traditional_access_point(decoded)",
        '"keyboard_prime_header_inner.xml"',
    ), "simplified/traditional access point wiring")
    order_source = (ROOT / (
        "patches/java/com/google/android/inputmethod/pinyin/AccessPointsOrder.java"
    )).read_text(encoding="utf-8")
    require_all(order_source, (
        "SimplifiedTraditionalToggleKeyView.hasActiveHeader()",
        "ids.remove(i)",
        'LEGACY_PINNED_ID = "access_point_simplified_traditional"',
    ), "simplified/traditional toolbar availability")

    smali = (ROOT / "patches/smali/SimplifiedTraditionalToggleKeyView.smali").read_text(
        encoding="utf-8"
    )
    require_all(smali, (
        "UserManager;->isUserUnlocked()Z",
        "SharedPreferences;->registerOnSharedPreferenceChangeListener",
        "SharedPreferences;->unregisterOnSharedPreferenceChangeListener",
        "ViewTreeObserver;->addOnPreDrawListener",
        "ViewTreeObserver;->removeOnPreDrawListener",
        "ViewGroup;->offsetDescendantRectToMyCoords",
        "AccessPointsOrder;->currentPinnedIds",
        "AccessPointsOrder;->currentEntry",
        "AccessPointsOrder;->refreshHeaderPins",
        "AccessPointsBar;->compatCreatePinnedView",
        "AccessPointsBar;->compatBindPinnedView",
        "AccessPointsBar;->compatHasSoftKeyViewListener",
        "ownsLegacyToggleSlot",
    ), "generated pinned Header View Smali")
    order_smali = (ROOT / "patches/smali/AccessPointsOrder.smali").read_text(encoding="utf-8")
    require_all(order_smali, (
        "SimplifiedTraditionalToggleKeyView;->refreshAllPins()V",
        ".method public static currentPinnedIds()Ljava/util/List;",
        ".method public static currentEntry(Ljava/lang/String;)Ljava/lang/Object;",
        ".method public static refreshHeaderPins(Landroid/content/Context;)V",
    ), "generated AccessPointsOrder Smali")

    softkeys = (ROOT / (
        "patches/res/xml/softkeys_header_simplified_traditional_toggle.xml"
    )).read_text(encoding="utf-8")
    require_all(softkeys, (
        'id="@id/softkey_header_simplified_mode"',
        'keycode="KEYBOARD_STATE_ON" data="ENABLE_SC_TC_CONVERSION"',
        'value="@string/label_simplified_chinese_mode"',
        'id="@id/softkey_header_traditional_mode"',
        'keycode="KEYBOARD_STATE_OFF" data="ENABLE_SC_TC_CONVERSION"',
        'value="@string/label_traditional_chinese_mode"',
    ), "native Simplified/Traditional soft keys")
    for key in ElementTree.fromstring(softkeys).iter("softkey"):
        if key.get("alpha") != "@attr/IconAlpha":
            raise RuntimeError("Header shortcut must use native icon opacity")

    mapping = (ROOT / (
        "patches/res/xml/keymapping_header_simplified_traditional_toggle.xml"
    )).read_text(encoding="utf-8")
    require_all(mapping, (
        'view_id="@id/key_pos_header_sc_tc_toggle" '
        'key_id="@id/softkey_header_simplified_mode"',
        '<key_mapping state="ENABLE_SC_TC_CONVERSION">',
        'view_id="@id/key_pos_header_sc_tc_toggle" '
        'key_id="@id/softkey_header_traditional_mode"',
    ), "native keyboard-state mapping")

    layout = (ROOT / (
        "patches/res/layout/keyboard_prime_header_inner_chinese.xml"
    )).read_text(encoding="utf-8")
    toggle = layout.index("SimplifiedTraditionalToggleKeyView")
    voice = layout.index('android:id="@id/key_pos_header_voice"')
    if toggle >= voice:
        raise RuntimeError("Simplified/Traditional key is not left of voice/hide-keyboard")
    require_all(layout, (
        'android:id="@id/key_pos_header_access_points_menu"',
        'android:id="@id/key_pos_header_lang_1"',
        'android:id="@id/key_pos_header_lang_2"',
        'android:id="@id/key_pos_header_sc_tc_toggle"',
        'android:id="@id/key_pos_header_voice"',
    ), "Chinese idle Header layout")

    shared_layout = (ROOT / (
        "patches/res/layout/keyboard_prime_header_inner.xml"
    )).read_text(encoding="utf-8")
    host = shared_layout.index('android:id="@id/key_pos_header_pinned_host"')
    shared_voice = shared_layout.index('android:id="@id/key_pos_header_voice"')
    if host >= shared_voice:
        raise RuntimeError("Pinned host is not left of voice/hide-keyboard")
    require_all(shared_layout, (
        'com.google.android.inputmethod.pinyin.SimplifiedTraditionalToggleKeyView',
        'android:id="@id/key_pos_header_pinned_host"',
        'android:visibility="gone"',
        'android:id="@id/key_pos_header_voice"',
    ), "shared idle Header layout")
    require_none(shared_layout, ("key_pos_header_sc_tc_toggle",), "shared idle Header layout")

    for resource in (ROOT / "patches/res").glob(
        "values*/simplified_traditional_header_toggle.xml"
    ):
        text = resource.read_text(encoding="utf-8")
        require_none(text, (
            "pref_key_show_simplified_traditional_header_toggle",
            "pref_def_value_show_simplified_traditional_header_toggle",
            "setting_show_simplified_traditional_header_toggle_title",
            "setting_show_simplified_traditional_header_toggle_summary",
        ), str(resource.relative_to(ROOT)))

    patches = (ROOT / "scripts/access_point_patches.py").read_text(encoding="utf-8")
    require_all(patches, (
        "def apply_pinned_access_points",
        "compatCreatePinnedView",
        "compatBindPinnedView",
        "compatHasSoftKeyViewListener",
        "list binding anchor appears",
    ), "AccessPointsBar bridge patch")


def verify_compose() -> None:
    root = ROOT / "modern-settings/compose-runtime/src/main"
    kotlin = root / "kotlin/com/google/android/inputmethod/pinyin/modernsettings/compose"
    setting = (kotlin / "QuickBarSetting.kt").read_text(encoding="utf-8")
    require_all(setting, (
        'PINNED_KEY = "pinned"',
        f'LEGACY_TOGGLE_KEY = "{PREF_KEY}"',
        "MAX_PINNED = 2",
        'LEGACY_PINNED_ID = "access_point_simplified_traditional"',
        "fun setPinned(",
        "fun canPin(",
        "clampPinned(",
        "getBoolean(LEGACY_TOGGLE_KEY, true)",
    ), "Compose pinned preference model")

    screen = (kotlin / "QuickBarSettingsScreen.kt").read_text(encoding="utf-8")
    require_all(screen, (
        "R.drawable.ic_quick_bar_pin",
        "AlertDialog(",
        "modern_settings_quick_bar_pin_dialog_title",
        "modern_settings_quick_bar_pin_dialog_message",
        "modern_settings_quick_bar_pin_confirm",
        "modern_settings_quick_bar_pin_cancel",
        "QuickBarSetting.canPin(entries, entry.id)",
        "QuickBarSetting.setPinned(context, entry.id, true)",
        "QuickBarSetting.setPinned(context, entry.id, false)",
    ), "Compose QuickBar pin controls")
    if not (root / "res/drawable/ic_quick_bar_pin.xml").is_file():
        raise RuntimeError("Compose pin drawable is missing")

    removed = (
        "showSimplifiedTraditionalHeaderToggle",
        "modern_settings_show_simplified_traditional_header_toggle_title",
        "modern_settings_show_simplified_traditional_header_toggle_summary",
    )
    for name in (
        "KeyboardSettingsScreens.kt",
        "BooleanSettingContracts.kt",
        "LegacySettingsRepository.kt",
    ):
        require_none((kotlin / name).read_text(encoding="utf-8"), removed, name)

    default_strings = ElementTree.parse(root / "res/values/strings.xml").getroot()
    default_placeholders = {
        node.get("name"): sorted(set(re.findall(r"%(?:\d+\$)?[a-zA-Z]", node.text or "")))
        for node in default_strings.findall("string")
    }
    quick_bar_hant_keys = (
        "modern_settings_quick_bar_theme",
        "modern_settings_quick_bar_one_handed",
        "modern_settings_quick_bar_one_handed_hint",
        "modern_settings_quick_bar_settings",
        "modern_settings_quick_bar_text_editing",
        "modern_settings_quick_bar_floating",
        "modern_settings_quick_bar_clipboard",
        "modern_settings_quick_bar_limit",
        "modern_settings_quick_bar_move_up",
        "modern_settings_quick_bar_move_down",
    )
    archive = (kotlin / "SettingsTransferArchive.kt").read_text(encoding="utf-8")
    require_all(archive, (
        "private val retiredBooleans = setOf(QuickBarSetting.LEGACY_TOGGLE_KEY)",
        "val exportKeys: Set<String> = activeKeys",
        "val keys: Set<String> = activeKeys + retiredBooleans",
    ), "SettingsTransfer legacy key acceptance")
    transfer = (kotlin / "SettingsTransferViewModel.kt").read_text(encoding="utf-8")
    require_all(transfer, (
        "preferences.all.filterKeys { it in SettingsTransferSchema.exportKeys }",
    ), "SettingsTransfer export key filtering")

    for qualifier in ("values", "values-zh", "values-zh-rHK", "values-zh-rTW"):
        strings = (root / "res" / qualifier / "strings.xml").read_text(encoding="utf-8")
        for key in PIN_STRINGS:
            if f'name="{key}"' not in strings:
                raise RuntimeError(f"missing {key} in {qualifier}/strings.xml")
        if qualifier in ("values-zh-rHK", "values-zh-rTW"):
            for key in quick_bar_hant_keys:
                if f'name="{key}"' not in strings:
                    raise RuntimeError(f"missing {key} in {qualifier}/strings.xml")
        parsed = ElementTree.fromstring(strings)
        for node in parsed.findall("string"):
            key = node.get("name")
            if key not in default_placeholders:
                continue
            actual = sorted(set(re.findall(r"%(?:\d+\$)?[a-zA-Z]", node.text or "")))
            if actual != default_placeholders[key]:
                raise RuntimeError(
                    f"{qualifier}/strings.xml {key} placeholders {actual} != {default_placeholders[key]}"
                )
        require_none(
            strings,
            (
                "modern_settings_show_simplified_traditional_header_toggle_title",
                "modern_settings_show_simplified_traditional_header_toggle_summary",
            ),
            f"{qualifier}/strings.xml",
        )


def verify_decoded(decoded: Path) -> None:
    resources = decoded / "res"
    shared_layout = (resources / "layout/keyboard_prime_header_inner.xml").read_text(
        encoding="utf-8"
    )
    require_all(shared_layout, (
        'SimplifiedTraditionalToggleKeyView',
        'key_pos_header_pinned_host',
        'android:visibility="gone"',
        'key_pos_header_voice',
    ), "packaged shared Header layout")
    require_none(
        shared_layout,
        ("key_pos_header_sc_tc_toggle",),
        "packaged shared Header layout",
    )
    chinese_layout = (resources / "layout/keyboard_prime_header_inner_chinese.xml").read_text(
        encoding="utf-8"
    )
    require_all(chinese_layout, (
        'key_pos_header_access_points_menu',
        'key_pos_header_lang_1',
        'key_pos_header_lang_2',
        'key_pos_header_sc_tc_toggle',
        'key_pos_header_voice',
    ), "packaged Chinese Header layout")
    require_none(
        chinese_layout,
        ("key_pos_header_pinned_host",),
        "packaged Chinese Header layout",
    )
    chinese_layout_users = []
    for keyboard in (resources / "xml").glob("keyboard*.xml"):
        if 'layout="@layout/keyboard_prime_header_chinese"' in keyboard.read_text(encoding="utf-8"):
            chinese_layout_users.append(keyboard.name)
    if tuple(sorted(chinese_layout_users)) != tuple(sorted(CHINESE_KEYBOARDS)):
        raise RuntimeError(f"unexpected Chinese Header layout scope: {chinese_layout_users}")
    setting = (resources / "xml/setting_keyboard.xml").read_text(encoding="utf-8")
    require_all(setting, (
        'android:key="@string/pref_key_enable_voice_input"',
        'android:key="@string/pref_key_show_english_keyboard"',
    ), "legacy keyboard setting")
    require_none(setting, ("pref_key_show_simplified_traditional_header_toggle",),
                 "legacy keyboard setting")

    values = "\n".join(
        path.read_text(encoding="utf-8")
        for path in (resources / "values").glob("*.xml")
    )
    require_none(values, (
        "pref_key_show_simplified_traditional_header_toggle",
        "pref_def_value_show_simplified_traditional_header_toggle",
        "setting_show_simplified_traditional_header_toggle_title",
        "setting_show_simplified_traditional_header_toggle_summary",
    ), "legacy shortcut preference resources")

    references: list[str] = []
    for keyboard in (resources / "xml").glob("keyboard*.xml"):
        text = keyboard.read_text(encoding="utf-8")
        if "keymapping_header_simplified_traditional_toggle" in text:
            references.append(keyboard.name)
    if tuple(sorted(references)) != tuple(sorted(CHINESE_KEYBOARDS)):
        raise RuntimeError(f"unexpected shortcut keyboard scope: {references}")
    for name in CHINESE_KEYBOARDS:
        text = (resources / "xml" / name).read_text(encoding="utf-8")
        require_all(text, (
            'layout="@layout/keyboard_prime_header_chinese"',
            '<softkeys href="@xml/softkeys_header_simplified_traditional_toggle" />',
            '<include href="@xml/keymapping_header_simplified_traditional_toggle" />',
            '<softkeys href="@xml/softkeys_function_zh" />',
        ), f"Chinese keyboard {name}")

    original_voice_mapping = (resources / "xml/keymapping_header_zh_cn_prime.xml").read_text(
        encoding="utf-8"
    )
    require_all(original_voice_mapping, (
        'key_id="@id/softkey_voice"',
        'view_id="@id/key_pos_header_voice"',
        '<key_mapping state="NO_MICROPHONE">',
        'key_id="@id/softkey_hide_keyboard"',
    ), "original voice/hide-keyboard mapping")

    native_key = (decoded / (
        "smali/com/google/android/apps/inputmethod/libs/framework/keyboard/SoftKeyView.smali"
    )).read_text(encoding="utf-8")
    require_all(native_key, (
        "instance-of v6, p0, Lcom/google/android/inputmethod/pinyin/SimplifiedTraditionalToggleKeyView;",
        "SoftKeyDef;->f:I",
        "SimplifiedTraditionalToggleKeyView;->applyNativeHeaderLabel(Landroid/widget/TextView;I)V",
    ), "Header-only native label binding")

    bar = (decoded / (
        "smali/com/google/android/apps/inputmethod/libs/framework/keyboard/widget/"
        "AccessPointsBar.smali"
    )).read_text(encoding="utf-8")
    require_all(bar, (
        ".method public compatCreatePinnedView(Landroid/view/ViewGroup;Ljava/lang/Object;)"
        "Landroid/view/View;",
        ".method public compatBindPinnedView(Landroid/view/View;)V",
        ".method public compatHasSoftKeyViewListener()Z",
    ), "patched AccessPointsBar bridge")
    manager = (decoded / (
        "smali/com/google/android/apps/inputmethod/libs/framework/core/"
        "AccessPointsManager.smali"
    )).read_text(encoding="utf-8")
    require_all(manager, (
        "AccessPointsOrder;->normalizeNow(Landroid/content/Context;)V",
        "AccessPointsOrder;->registerEntry(Ljava/lang/Object;)V",
        "AccessPointsOrder;->apply(Landroid/content/Context;Ljava/util/List;)V",
    ), "patched AccessPointsManager registry hook")
    for companion in (
        "smali/com/google/android/inputmethod/pinyin/AccessPointsOrder.smali",
        "smali/com/google/android/inputmethod/pinyin/AccessPointsOrder$Entry.smali",
        "smali/com/google/android/inputmethod/pinyin/HeaderMenuBackgroundView.smali",
    ):
        if not (decoded / companion).is_file():
            raise FileNotFoundError(decoded / companion)
    bar = (decoded / (
        "smali/com/google/android/apps/inputmethod/libs/framework/keyboard/widget/"
        "AccessPointsBar.smali"
    )).read_text(encoding="utf-8")
    require_all(bar, (
        "SimplifiedTraditionalToggleKeyView;->bindAccessPointEntry(Landroid/view/View;Ljava/lang/String;)V",
    ), "patched AccessPointsBar toolbar label hook")

    styles = (resources / "values/styles.xml").read_text(encoding="utf-8")
    require_all(styles, (
        '<style name="SimplifiedTraditionalAccessPoint">',
        '<item name="apStringId">@string/id_access_point_simplified_traditional</item>',
        '<item name="apIcon">@drawable/ic_access_point_simplified_traditional</item>',
        '<item name="apLabel">@string/label_access_point_simplified_traditional</item>',
        '<item name="apContentDescription">'
        '@string/access_point_simplified_traditional_content_desc</item>',
    ), "simplified/traditional access point style")
    arrays = (resources / "values/arrays.xml").read_text(encoding="utf-8")
    require_all(arrays, (
        "<item>@style/SimplifiedTraditionalAccessPoint</item>",
    ), "simplified/traditional access point init array")
    strings = (resources / "values/strings.xml").read_text(encoding="utf-8")
    require_all(strings, (
        '<string name="id_access_point_simplified_traditional">access_point_simplified_traditional</string>',
        '<string name="label_access_point_simplified_traditional">',
        '<string name="access_point_simplified_traditional_content_desc">',
    ), "simplified/traditional access point resources")
    if not (resources / "drawable/ic_access_point_simplified_traditional.xml").is_file():
        raise FileNotFoundError(
            resources / "drawable/ic_access_point_simplified_traditional.xml"
        )
    for qualifier in ("values-zh", "values-zh-rCN", "values-zh-rTW", "values-zh-rHK"):
        localized = resources / qualifier / "strings.xml"
        if localized.is_file():
            require_all(localized.read_text(encoding="utf-8"), (
                'name="label_access_point_simplified_traditional"',
                'name="access_point_simplified_traditional_content_desc"',
            ), f"{qualifier} access point strings")
    handler_smali = decoded / (
        "smali/com/google/android/inputmethod/pinyin/"
        "SimplifiedTraditionalAccessPointHandler.smali"
    )
    if not handler_smali.is_file():
        raise FileNotFoundError(handler_smali)
    require_all(handler_smali.read_text(encoding="utf-8"), (
        "launchFeature",
        "toggleFromAccessPoint",
        "collapseAccessPoints",
    ), "packaged simplified/traditional access point handler")
    service = (decoded / (
        "smali/com/google/android/apps/inputmethod/libs/framework/core/"
        "GoogleInputMethodService.smali"
    )).read_text(encoding="utf-8")
    require_all(service, (
        "SimplifiedTraditionalAccessPointHandler;->register",
    ), "patched GoogleInputMethodService handler registration")

    packaged_smali = decoded / (
        "smali/com/google/android/inputmethod/pinyin/"
        "SimplifiedTraditionalToggleKeyView.smali"
    )
    if not packaged_smali.is_file():
        raise FileNotFoundError(packaged_smali)
    view_smali = packaged_smali.read_text(encoding="utf-8")
    require_all(view_smali, (
        "AccessPointsBar;->compatCreatePinnedView",
        "AccessPointsOrder;->currentPinnedIds",
        "AccessPointsOrder;->readLegacyToggle",
        "Landroid/widget/ImageView;->setImageAlpha(I)V",
        "Landroid/widget/ImageView;->getImageAlpha()I",
        "stripAccessPointBackground",
        "hasActiveHeader",
        "toggleFromAccessPoint",
        "syncToolbarLabels",
        "removeToolbarLabel",
        "applyHeaderBackground",
    ), "packaged pinned Header View Smali")
    for inner in sorted(set(re.findall(
        r"Lcom/google/android/inputmethod/pinyin/(SimplifiedTraditionalToggleKeyView\$[A-Za-z0-9_]+);",
        view_smali,
    ))):
        packaged_inner = decoded / (
            f"smali/com/google/android/inputmethod/pinyin/{inner}.smali"
        )
        source_inner = ROOT / f"patches/smali/{inner}.smali"
        if not packaged_inner.is_file():
            raise FileNotFoundError(packaged_inner)
        if not source_inner.is_file():
            raise FileNotFoundError(source_inner)


def main() -> int:
    parser = argparse.ArgumentParser()
    parser.add_argument("decoded", type=Path, nargs="?")
    args = parser.parse_args()
    verify_sources()
    verify_compose()
    if args.decoded is not None:
        verify_decoded(args.decoded.resolve())
    print("Pinned Header entry contracts verified")
    return 0


if __name__ == "__main__":
    raise SystemExit(main())
