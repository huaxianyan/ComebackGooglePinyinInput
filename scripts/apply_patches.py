#!/usr/bin/env python3
"""Apply Android 16/17 compatibility patches to Google Pinyin 4.5.2.

This script intentionally targets the unmodified Google Pinyin Input
4.5.2.193126728 arm64-v8a APK. It aborts instead of guessing when an expected
source fragment is missing or appears more than once.
"""

from __future__ import annotations

import argparse
import shutil
from pathlib import Path

from access_point_patches import apply_floating_access_point
from theme_header_styles import patch_header_styles
from rewrite_elf_16kb import rewrite_native_libraries


ROOT = Path(__file__).resolve().parents[1]


def patch_iphone_nine_key_layout(decoded: Path) -> None:
    """Build the aligned iPhone-style 9-key layout and its dedicated controls."""
    layout = decoded / "res/layout/keyboard_9key_input_area.xml"
    grid = '''<?xml version="1.0" encoding="utf-8"?>
<GridLayout xmlns:android="http://schemas.android.com/apk/res/android"
    android:id="@id/t9_input_area"
    android:layout_width="match_parent"
    android:layout_height="0dp"
    android:layout_weight="1000.0"
    android:alignmentMode="alignBounds"
    android:columnCount="5"
    android:rowCount="4"
    android:useDefaultMargins="false"
    style="@style/InputArea.9Key">
    <com.google.android.apps.inputmethod.libs.framework.keyboard.SoftKeyView android:id="@id/iphone_9key_left_123" android:layout_width="0dp" android:layout_height="0dp" android:layout_row="0" android:layout_column="0" android:layout_rowWeight="1.0" android:layout_columnWeight="1.0" android:layout_gravity="fill" style="@style/SoftKey.SmallInset.Dark.InColumn" />
    <com.google.android.apps.inputmethod.libs.framework.keyboard.SoftKeyView android:id="@id/iphone_9key_punctuation" android:layout_width="0dp" android:layout_height="0dp" android:layout_row="0" android:layout_column="1" android:layout_rowWeight="1.0" android:layout_columnWeight="1.0" android:layout_gravity="fill" style="@style/SoftKey.SmallInset" />
    <com.google.android.apps.inputmethod.libs.framework.keyboard.SoftKeyView android:id="@id/key_pos_9key_2" android:layout_width="0dp" android:layout_height="0dp" android:layout_row="0" android:layout_column="2" android:layout_rowWeight="1.0" android:layout_columnWeight="1.0" android:layout_gravity="fill" style="@style/SoftKey.SmallInset" />
    <com.google.android.apps.inputmethod.libs.framework.keyboard.SoftKeyView android:id="@id/key_pos_9key_3" android:layout_width="0dp" android:layout_height="0dp" android:layout_row="0" android:layout_column="3" android:layout_rowWeight="1.0" android:layout_columnWeight="1.0" android:layout_gravity="fill" style="@style/SoftKey.SmallInset" />
    <com.google.android.apps.inputmethod.libs.framework.keyboard.SoftKeyView android:id="@id/key_pos_del" android:layout_width="0dp" android:layout_height="0dp" android:layout_row="0" android:layout_column="4" android:layout_rowWeight="1.0" android:layout_columnWeight="1.0" android:layout_gravity="fill" style="@style/SoftKey.SmallInset.Dark.InColumn" />

    <com.google.android.apps.inputmethod.libs.framework.keyboard.SoftKeyView android:id="@id/iphone_9key_left_symbol" android:layout_width="0dp" android:layout_height="0dp" android:layout_row="1" android:layout_column="0" android:layout_rowWeight="1.0" android:layout_columnWeight="1.0" android:layout_gravity="fill" style="@style/SoftKey.SmallInset.Dark.InColumn" />
    <com.google.android.apps.inputmethod.libs.framework.keyboard.SoftKeyView android:id="@id/key_pos_9key_4" android:layout_width="0dp" android:layout_height="0dp" android:layout_row="1" android:layout_column="1" android:layout_rowWeight="1.0" android:layout_columnWeight="1.0" android:layout_gravity="fill" style="@style/SoftKey.SmallInset" />
    <com.google.android.apps.inputmethod.libs.framework.keyboard.SoftKeyView android:id="@id/key_pos_9key_5" android:layout_width="0dp" android:layout_height="0dp" android:layout_row="1" android:layout_column="2" android:layout_rowWeight="1.0" android:layout_columnWeight="1.0" android:layout_gravity="fill" style="@style/SoftKey.SmallInset" />
    <com.google.android.apps.inputmethod.libs.framework.keyboard.SoftKeyView android:id="@id/key_pos_9key_6" android:layout_width="0dp" android:layout_height="0dp" android:layout_row="1" android:layout_column="3" android:layout_rowWeight="1.0" android:layout_columnWeight="1.0" android:layout_gravity="fill" style="@style/SoftKey.SmallInset" />
    <com.google.android.apps.inputmethod.libs.framework.keyboard.SoftKeyView android:id="@id/key_pos_move_cursor" android:layout_width="0dp" android:layout_height="0dp" android:layout_row="1" android:layout_column="4" android:layout_rowWeight="1.0" android:layout_columnWeight="1.0" android:layout_gravity="fill" style="@style/SoftKey.SmallInset.Dark.InColumn" />

    <com.google.android.apps.inputmethod.libs.framework.keyboard.SoftKeyView android:id="@id/iphone_9key_left_english" android:layout_width="0dp" android:layout_height="0dp" android:layout_row="2" android:layout_column="0" android:layout_rowWeight="1.0" android:layout_columnWeight="1.0" android:layout_gravity="fill" style="@style/SoftKey.SmallInset.Dark.InColumn" />
    <com.google.android.apps.inputmethod.libs.framework.keyboard.SoftKeyView android:id="@id/key_pos_9key_7" android:layout_width="0dp" android:layout_height="0dp" android:layout_row="2" android:layout_column="1" android:layout_rowWeight="1.0" android:layout_columnWeight="1.0" android:layout_gravity="fill" style="@style/SoftKey.SmallInset" />
    <com.google.android.apps.inputmethod.libs.framework.keyboard.SoftKeyView android:id="@id/key_pos_9key_8" android:layout_width="0dp" android:layout_height="0dp" android:layout_row="2" android:layout_column="2" android:layout_rowWeight="1.0" android:layout_columnWeight="1.0" android:layout_gravity="fill" style="@style/SoftKey.SmallInset" />
    <com.google.android.apps.inputmethod.libs.framework.keyboard.SoftKeyView android:id="@id/key_pos_9key_9" android:layout_width="0dp" android:layout_height="0dp" android:layout_row="2" android:layout_column="3" android:layout_rowWeight="1.0" android:layout_columnWeight="1.0" android:layout_gravity="fill" style="@style/SoftKey.SmallInset" />
    <com.google.android.apps.inputmethod.libs.framework.keyboard.SoftKeyView android:id="@id/key_pos_shift" android:layout_width="0dp" android:layout_height="0dp" android:layout_row="2" android:layout_column="4" android:layout_rowSpan="2" android:layout_rowWeight="2.0" android:layout_columnWeight="1.0" android:layout_gravity="fill" style="@style/SoftKey.Bottom.ImeAction.InColumn" />

    <com.google.android.apps.inputmethod.libs.framework.keyboard.SoftKeyView android:id="@id/key_pos_bottom_symbol_1" android:layout_width="0dp" android:layout_height="0dp" android:layout_row="3" android:layout_column="0" android:layout_rowWeight="1.0" android:layout_columnWeight="1.0" android:layout_gravity="fill" style="@style/SoftKey.Bottom.Dark" />
    <com.google.android.apps.inputmethod.libs.framework.keyboard.SoftKeyView android:id="@id/iphone_9key_select_pinyin" android:layout_width="0dp" android:layout_height="0dp" android:layout_row="3" android:layout_column="1" android:layout_rowWeight="1.0" android:layout_columnWeight="1.0" android:layout_gravity="fill" style="@style/SoftKey.Bottom" />
    <com.google.android.apps.inputmethod.libs.framework.keyboard.SoftKeyView android:id="@id/key_pos_space" android:layout_width="0dp" android:layout_height="0dp" android:layout_row="3" android:layout_column="2" android:layout_columnSpan="2" android:layout_rowWeight="1.0" android:layout_columnWeight="1.0" android:layout_gravity="fill" style="@style/SoftKey.Bottom.Space" />
</GridLayout>
'''
    weighted_grid_rows = []
    for line in grid.splitlines():
        if "<com.google.android.apps.inputmethod.libs.framework.keyboard.SoftKeyView" in line:
            row = int(line.split('android:layout_row="', 1)[1].split('"', 1)[0])
            column = int(line.split('android:layout_column="', 1)[1].split('"', 1)[0])
            for attribute, should_keep in (
                ("rowWeight", column == 0),
                ("columnWeight", row == 0),
            ):
                marker = f' android:layout_{attribute}="'
                if not should_keep and marker in line:
                    start = line.index(marker)
                    end = line.index('"', start + len(marker)) + 1
                    line = line[:start] + line[end:]
        weighted_grid_rows.append(line)
    grid = "\n".join(weighted_grid_rows) + "\n"
    layout.write_text(grid, encoding="utf-8", newline="\n")

    body_inner = decoded / "res/layout/keyboard_9key_body_inner.xml"
    replace_once(
        body_inner,
        '  <include layout="@layout/keyboard_prime_bottom" />\n',
        "",
    )

    # Custom view and softkey IDs stay after the original public ID range.
    ids = decoded / "res/values/ids.xml"
    replace_once(ids, '</resources>', '''    <item type="id" name="iphone_9key_left_123" />
    <item type="id" name="iphone_9key_left_symbol" />
    <item type="id" name="iphone_9key_left_english" />
    <item type="id" name="iphone_9key_punctuation" />
    <item type="id" name="iphone_9key_select_pinyin" />
    <item type="id" name="softkey_iphone_9key_left_number" />
    <item type="id" name="softkey_iphone_9key_left_symbols" />
    <item type="id" name="softkey_iphone_9key_left_english" />
    <item type="id" name="softkey_iphone_9key_zero" />
    <item type="id" name="softkey_iphone_9key_select_pinyin" />
    <item type="id" name="softkey_iphone_9key_punctuation" />
</resources>''')
    public = decoded / "res/values/public.xml"
    replace_once(public, '</resources>', '''    <public type="id" name="iphone_9key_left_123" id="0x7f0f06eb" />
    <public type="id" name="iphone_9key_left_symbol" id="0x7f0f06ec" />
    <public type="id" name="iphone_9key_left_english" id="0x7f0f06ed" />
    <public type="id" name="iphone_9key_punctuation" id="0x7f0f06ee" />
    <public type="id" name="iphone_9key_select_pinyin" id="0x7f0f06f5" />
    <public type="id" name="softkey_iphone_9key_left_number" id="0x7f0f06ef" />
    <public type="id" name="softkey_iphone_9key_left_symbols" id="0x7f0f06f0" />
    <public type="id" name="softkey_iphone_9key_left_english" id="0x7f0f06f1" />
    <public type="id" name="softkey_iphone_9key_zero" id="0x7f0f06f2" />
    <public type="id" name="softkey_iphone_9key_select_pinyin" id="0x7f0f06f3" />
    <public type="id" name="softkey_iphone_9key_punctuation" id="0x7f0f06f4" />
</resources>''')

    # Keep these labels local to the iPhone layout so other keyboards are unchanged.
    function_keys = decoded / "res/xml/softkeys_function.xml"
    replace_once(function_keys, "</softkeys>", '''    <softkey id="@id/softkey_iphone_9key_left_number" layout="@layout/softkey_function_key_label" multi_touch="true" content_description="@string/digit_keyboard_key_content_desc">
      <action type="PRESS" keycode="SWITCH_KEYBOARD" data="digit" />
      <label location="@id/label" value="123" />
    </softkey>
    <softkey id="@id/softkey_iphone_9key_left_symbols" layout="@layout/softkey_function_key_label" multi_touch="true" content_description="@string/symbol_keyboard_key_content_desc">
      <action type="PRESS" keycode="SWITCH_TO_NON_PRIME_KEYBOARD" data="symbol" />
      <label location="@id/label" value="#@¥" />
    </softkey>
    <softkey id="@id/softkey_iphone_9key_left_english" layout="@layout/softkey_function_key_label" multi_touch="true" content_description="@string/english_keyboard_key_content_desc">
      <action type="PRESS" keycode="SWITCH_TO_NEXT_LANGUAGE" />
      <label location="@id/label" value="ABC" />
    </softkey>
    <softkey id="@id/softkey_iphone_9key_select_pinyin" layout="@layout/softkey_function_key_label" multi_touch="true" content_description="选择拼音">
      <action type="PRESS" keycode="SWITCH_KEYBOARD" data="prime" />
      <label location="@id/label" value="选拼音" />
    </softkey>
    <softkey id="@id/softkey_iphone_9key_punctuation" layout="@layout/softkey_label_9key_1" popup_timing="ON_GESTURE" content_description="@string/ninekey_1_key_content_desc">
      <action type="PRESS" keycode="SHOW_PUNCTUATION_CANDIDATES" intention="DECODE" />
      <action type="LONG_PRESS" data="1" keycode="KEYCODE_1" intention="COMMIT" popup_label="1" popup_layout="@layout/popup_square_bubble" />
      <label location="@id/label" value=",.?!" />
      <label location="@id/label_sup" value="1" />
    </softkey>
</softkeys>''')
    keymap = decoded / "res/xml/keymapping_body_zh_cn_pinyin_9key_left_panel.xml"
    text = keymap.read_text(encoding="utf-8")
    text = text.replace('</framework>', '''    <key_mapping>
        <mapping view_id="@id/iphone_9key_left_123" key_id="@id/softkey_iphone_9key_left_number" />
        <mapping view_id="@id/iphone_9key_punctuation" key_id="@id/softkey_iphone_9key_punctuation" />
        <mapping view_id="@id/iphone_9key_left_symbol" key_id="@id/softkey_iphone_9key_left_symbols" />
        <mapping view_id="@id/iphone_9key_left_english" key_id="@id/softkey_iphone_9key_left_english" />
        <mapping view_id="@id/iphone_9key_select_pinyin" key_id="@id/softkey_iphone_9key_select_pinyin" />
    </key_mapping>
</framework>''')
    keymap.write_text(text, encoding="utf-8", newline="\n")

    keymap = decoded / "res/xml/keymapping_body_zh_cn_pinyin_9key_right_panel.xml"
    text = keymap.read_text(encoding="utf-8")
    del_mapping = '<mapping view_id="@id/key_pos_del" key_id="@id/softkey_del"'
    if text.count(del_mapping) != 1:
        raise RuntimeError(f"Expected exactly one default delete mapping in {keymap}")
    text = text.replace('view_id="@id/key_pos_move_cursor" key_id="@id/softkey_move_cursor"',
                        'view_id="@id/key_pos_move_cursor" key_id="@id/softkey_switch_to_emoticon"')
    text = text.replace('view_id="@id/key_pos_move_cursor" key_id="@id/softkey_space_key"',
                        'view_id="@id/key_pos_move_cursor" key_id="@id/softkey_switch_to_emoticon"')
    text = text.replace('view_id="@id/key_pos_move_cursor" key_id="@id/softkey_clear_all"',
                        'view_id="@id/key_pos_move_cursor" key_id="@id/softkey_switch_to_emoticon"')
    text = text.replace('view_id="@id/key_pos_shift" key_id="@id/softkey_9key_zh_shift"',
                        'view_id="@id/key_pos_shift" key_id="@id/softkey_enter"')
    text = text.replace('view_id="@id/key_pos_shift" key_id="@id/softkey_9key_zh_shift_locked"',
                        'view_id="@id/key_pos_shift" key_id="@id/softkey_enter"')
    keymap.write_text(text, encoding="utf-8", newline="\n")

    # Give emoji its own key; punctuation and space keys occupy their own cells.
    keymap = decoded / "res/xml/keymapping_bottom_zh_cn_9key_symbol.xml"
    replace_once(
        keymap,
        'view_id="@id/key_pos_bottom_symbol_1" key_id="@id/softkey_bottom_comma_zh_popup_settings"',
        'view_id="@id/key_pos_bottom_symbol_1" key_id="@id/softkey_switch_to_emoji"',
    )
    replace_once(
        keymap,
        'view_id="@id/key_pos_bottom_symbol_1" key_id="@id/softkey_bottom_comma_popup_settings"',
        'view_id="@id/key_pos_bottom_symbol_1" key_id="@id/softkey_switch_to_emoji"',
    )

# Classes produced by generate_floating_keyboard_smali.py; anonymous ones get their own file.
COMPAT_CLASS_PREFIXES = (
    "FloatingKeyboardCompat",
    "FloatingKeyboardHandle",
    "AccessPointsOrder",
    "FloatingAccessPointHandler",
)
FORMAL_APPLICATION_ID = "com.fxxkmkd.comebackgooglepinyininput"


_RECYCLE = """    invoke-virtual {v1}, Landroid/content/res/TypedArray;->recycle()V

"""
_L255 = """    .line 255
"""
_L258 = """    .line 258
    :cond_2
"""


# A public way to collapse the bar. The stock collapse is package private, so a handler outside
# that package cannot reach it without reflection.
_METHOD_AP_STATIC = """.method static a(Landroid/content/Context;)Z
"""

_COLLAPSE_BRIDGE = """.method public collapseAccessPoints()V
    .locals 1

    const/4 v0, 0x1

    invoke-virtual {p0, v0}, Lcom/google/android/apps/inputmethod/libs/framework/core/AccessPointsManager;->b(Z)V

    return-void
.end method

"""
# Registered where the stock service finishes building its access point manager.
_REGISTER = """    iget-object v7, p0, Lcom/google/android/apps/inputmethod/libs/framework/core/GoogleInputMethodService;->a:Lcom/google/android/apps/inputmethod/libs/framework/core/AccessPointsManager;

    invoke-static {p0, v7}, Lcom/google/android/inputmethod/pinyin/FloatingAccessPointHandler;->register(Landroid/content/Context;Lcom/google/android/apps/inputmethod/libs/framework/core/AccessPointsManager;)V

"""

def replace_once(path: Path, old: str, new: str) -> None:
    text = path.read_text(encoding="utf-8")
    count = text.count(old)
    if count != 1:
        raise RuntimeError(f"Expected exactly one match in {path}, found {count}")
    path.write_text(text.replace(old, new), encoding="utf-8", newline="\n")


def replace_exactly(path: Path, old: str, new: str, expected: int) -> None:
    text = path.read_text(encoding="utf-8")
    count = text.count(old)
    if count != expected:
        raise RuntimeError(f"Expected {expected} matches in {path}, found {count}")
    path.write_text(text.replace(old, new), encoding="utf-8", newline="\n")


def patch_dynamic_key_binding(decoded: Path) -> None:
    """Adapt generated-theme rendering at native icon and label binding boundaries."""
    path = decoded / "smali/com/google/android/apps/inputmethod/libs/framework/keyboard/SoftKeyView.smali"
    anchor = "    invoke-virtual {v0, v1}, Landroid/widget/ImageView;->setAlpha(I)V\n"
    replace_once(
        path,
        anchor,
        anchor
        + "\n    invoke-virtual {p0}, Lcom/google/android/apps/inputmethod/libs/framework/keyboard/SoftKeyView;->getContext()Landroid/content/Context;\n"
        + "    move-result-object v1\n"
        + "    iget-object v2, p0, Lcom/google/android/apps/inputmethod/libs/framework/keyboard/SoftKeyView;->a:Lcom/google/android/apps/inputmethod/libs/framework/core/metadata/SoftKeyDef;\n"
        + "    iget v2, v2, Lcom/google/android/apps/inputmethod/libs/framework/core/metadata/SoftKeyDef;->a:I\n"
        + "    invoke-static {v1, v2, v0}, Lcom/google/android/inputmethod/pinyin/SystemAutoThemeCompat;->applyDynamicFunctionIcon(Landroid/content/Context;ILandroid/widget/ImageView;)V\n",
    )
    anchor = "    invoke-static {v0, v6}, Lmh;->a(Landroid/view/View;I)V\n"
    replace_once(
        path,
        anchor,
        anchor
        + "\n    instance-of v6, p0, Lcom/google/android/inputmethod/pinyin/SimplifiedTraditionalToggleKeyView;\n"
        + "    if-eqz v6, :compat_header_label_bound\n"
        + "    iget-object v6, p0, Lcom/google/android/apps/inputmethod/libs/framework/keyboard/SoftKeyView;->a:Lcom/google/android/apps/inputmethod/libs/framework/core/metadata/SoftKeyDef;\n"
        + "    iget v7, v6, Lcom/google/android/apps/inputmethod/libs/framework/core/metadata/SoftKeyDef;->f:I\n"
        + "    invoke-static {v0, v7}, Lcom/google/android/inputmethod/pinyin/SimplifiedTraditionalToggleKeyView;->applyNativeHeaderLabel(Landroid/widget/TextView;I)V\n"
        + "    :compat_header_label_bound\n",
    )


def apply(
    decoded: Path,
    application_id: str,
    debuggable: bool = False,
    version_name: str = "2.0.0",
    version_code: int = 4520385,
    research: bool = False,
) -> None:
    if not (decoded / "apktool.yml").is_file():
        raise RuntimeError(f"Not an apktool output directory: {decoded}")
    if debuggable and application_id == FORMAL_APPLICATION_ID:
        raise RuntimeError("Refusing to make the formal application ID debuggable")
    if research and application_id == FORMAL_APPLICATION_ID:
        raise RuntimeError("Refusing to put research probes in the formal application ID")

    # Preserve RELRO while re-layouting the exact legacy native payload for 16 KiB.
    rewrite_native_libraries(decoded / "lib/arm64-v8a")
    patch_iphone_nine_key_layout(decoded)
    patch_dynamic_key_binding(decoded)
    patch_header_styles(decoded)
    replace_once(
        decoded / "AndroidManifest.xml",
        "</application>",
        '<service android:name="com.google.android.inputmethod.pinyin.rimesync.RimeAutoSyncJobService" '
        'android:permission="android.permission.BIND_JOB_SERVICE" android:exported="true" '
        'android:enabled="@bool/rime_auto_sync_supported" />\n'
        '<receiver android:name="com.google.android.inputmethod.pinyin.rimesync.RimeAutoSyncReceiver" '
        'android:exported="false" android:enabled="@bool/rime_auto_sync_supported">'
        '<intent-filter><action android:name="android.intent.action.BOOT_COMPLETED" />'
        '<action android:name="android.intent.action.MY_PACKAGE_REPLACED" /></intent-filter>'
        '</receiver>\n    </application>',
    )

    # Target SDK modernization is deliberately staged one API level at a time.
    # API 35 has passed its isolated audit; this branch isolates Android 16 /
    # API 36 while retaining all previously accepted compatibility fixes.
    # V1 deliberately accepts enforced edge-to-edge without an opt-out or
    # speculative inset/measurement compensation so visual changes remain
    # attributable and can be fixed only where device evidence requires it.
    replace_once(
        decoded / "apktool.yml",
        "sdkInfo:\n  minSdkVersion: 17\n  targetSdkVersion: 26",
        "sdkInfo:\n  minSdkVersion: 23\n  targetSdkVersion: 37",
    )
    if version_code <= 0:
        raise ValueError("versionCode must be positive")
    if not version_name.strip():
        raise ValueError("versionName must not be empty")
    replace_once(
        decoded / "apktool.yml",
        "versionInfo:\n  versionCode: 4520313\n  versionName: 4.5.2.193126728-arm64-v8a",
        f"versionInfo:\n  versionCode: {version_code}\n"
        f"  versionName: {version_name}",
    )

    # Keep the formal product name unchanged. Isolated audit packages use a
    # conspicuous label so they can be distinguished in Launcher, Android's
    # app list, and the input-method picker without changing keyboard UI.
    if application_id != FORMAL_APPLICATION_ID:
        replace_once(
            decoded / "res/values/strings.xml",
            '<string name="ime_name_ref">@string/ime_name</string>',
            '<string name="ime_name_ref">Google 拼音输入法（测试版）</string>',
        )

    # Keep the composing popup stable when a Latin pinyin run becomes mixed
    # Chinese and Latin text under modern target-SDK font measurement.
    replace_once(
        decoded / "res/layout/composing_text.xml",
        '<TextView android:id="@id/composing_text" style="@style/ComposingText"\n'
        '  xmlns:android="http://schemas.android.com/apk/res/android" />',
        '<TextView android:id="@id/composing_text" '
        'android:fallbackLineSpacing="false" style="@style/ComposingText"\n'
        '  xmlns:android="http://schemas.android.com/apk/res/android" />',
    )

    # A newly added keyboard body can still be unmeasured when the legacy
    # Dashboard switch animation runs. Complete the switch without animation
    # instead of passing the zero-sized view to another animator in the chain.
    replace_once(
        decoded / "smali/aso.smali",
        "    .line 64\n"
        "    :cond_1\n"
        "    invoke-virtual {p1}, Landroid/view/View;->getScaleX()F",
        "    .line 64\n"
        "    :cond_1\n"
        "    invoke-virtual {p1}, Landroid/view/View;->getWidth()I\n\n"
        "    move-result v0\n\n"
        "    if-gtz v0, :check_height\n\n"
        "    :unmeasured\n"
        "    if-eqz p4, :unmeasured_done\n\n"
        "    invoke-interface/range {p4 .. p4}, Ljava/lang/Runnable;->run()V\n\n"
        "    :unmeasured_done\n"
        "    const/4 v0, 0x1\n\n"
        "    goto/16 :goto_0\n\n"
        "    :check_height\n"
        "    invoke-virtual {p1}, Landroid/view/View;->getHeight()I\n\n"
        "    move-result v0\n\n"
        "    if-lez v0, :unmeasured\n\n"
        "    invoke-virtual {p1}, Landroid/view/View;->getScaleX()F",
    )

    # Android 12 requires every PendingIntent to declare mutability. None of
    # these seven legacy tokens is modified by its recipient (no RemoteInput,
    # bubbles, fill-in data, or location callback), so preserve the existing
    # CANCEL_CURRENT/UPDATE_CURRENT behavior and add FLAG_IMMUTABLE narrowly.
    pending_intent_flags = (
        (
            "smali/agf.smali",
            "    const/high16 v1, 0x10000000\n\n"
            "    invoke-static {p0, v0, p1, v1}, Landroid/app/PendingIntent;->getService",
            "    const/high16 v1, 0x14000000\n\n"
            "    invoke-static {p0, v0, p1, v1}, Landroid/app/PendingIntent;->getService",
        ),
        (
            "smali/bfn.smali",
            "    const/high16 v1, 0x10000000\n\n"
            "    invoke-static {p1, p3, v0, v1}, Landroid/app/PendingIntent;->getActivity",
            "    const/high16 v1, 0x14000000\n\n"
            "    invoke-static {p1, p3, v0, v1}, Landroid/app/PendingIntent;->getActivity",
        ),
        (
            "smali/bnr.smali",
            "    const/high16 v6, 0x8000000\n\n"
            "    invoke-static {v4, v0, v2, v6}, Landroid/app/PendingIntent;->getActivity",
            "    const/high16 v6, 0xc000000\n\n"
            "    invoke-static {v4, v0, v2, v6}, Landroid/app/PendingIntent;->getActivity",
        ),
        (
            "smali/bmm.smali",
            "    const/high16 v3, 0x8000000\n\n"
            "    invoke-static {v0, v1, v2, v3}, Landroid/app/PendingIntent;->getActivity",
            "    const/high16 v3, 0xc000000\n\n"
            "    invoke-static {v0, v1, v2, v3}, Landroid/app/PendingIntent;->getActivity",
        ),
        (
            "smali/cbs.smali",
            "    const/4 v3, 0x0\n\n"
            "    invoke-static {v1, v2, v0, v3}, Landroid/app/PendingIntent;->getBroadcast",
            "    const/high16 v3, 0x4000000\n\n"
            "    invoke-static {v1, v2, v0, v3}, Landroid/app/PendingIntent;->getBroadcast",
        ),
        (
            "smali/com/google/firebase/iid/FirebaseInstanceIdService.smali",
            "    const/high16 v6, 0x10000000\n\n"
            "    invoke-static {p0, v4, v5, v6}, Landroid/app/PendingIntent;->getBroadcast",
            "    const/high16 v6, 0x14000000\n\n"
            "    invoke-static {p0, v4, v5, v6}, Landroid/app/PendingIntent;->getBroadcast",
        ),
        (
            "smali/com/google/android/apps/inputmethod/pinyin/firstrun/"
            "PinyinFirstRunActivity.smali",
            "    const/high16 v2, 0x8000000\n\n"
            "    invoke-static {p0, v0, v1, v2}, Landroid/app/PendingIntent;->getActivity",
            "    const/high16 v2, 0xc000000\n\n"
            "    invoke-static {p0, v0, v1, v2}, Landroid/app/PendingIntent;->getActivity",
        ),
    )
    for relative, old, new in pending_intent_flags:
        replace_once(decoded / relative, old, new)

    # Android 14 requires an explicit exported/not-exported flag when a
    # target-34 app dynamically registers for a non-system broadcast. This
    # GServices cache invalidation action is sent by another Google package,
    # so preserve the legacy cross-package behavior with RECEIVER_EXPORTED.
    # Keep the two-argument overload below API 33 so minSdk 23 remains valid.
    replace_once(
        decoded / "smali/btp.smali",
        "    invoke-virtual {v1, v0, v4}, Landroid/content/Context;->registerReceiver("
        "Landroid/content/BroadcastReceiver;Landroid/content/IntentFilter;)"
        "Landroid/content/Intent;\n\n"
        "    goto :goto_0",
        "    sget v5, Landroid/os/Build$VERSION;->SDK_INT:I\n\n"
        "    const/16 v6, 0x21\n\n"
        "    if-lt v5, v6, :register_gservices_legacy\n\n"
        "    const/4 v5, 0x2\n\n"
        "    invoke-virtual {v1, v0, v4, v5}, Landroid/content/Context;->registerReceiver("
        "Landroid/content/BroadcastReceiver;Landroid/content/IntentFilter;I)"
        "Landroid/content/Intent;\n\n"
        "    goto :gservices_receiver_registered\n\n"
        "    :register_gservices_legacy\n"
        "    invoke-virtual {v1, v0, v4}, Landroid/content/Context;->registerReceiver("
        "Landroid/content/BroadcastReceiver;Landroid/content/IntentFilter;)"
        "Landroid/content/Intent;\n\n"
        "    :gservices_receiver_registered\n"
        "    goto :goto_0",
    )

    # Android 15 disables the legacy bottom offset for edge-to-edge windows.
    # Activities keep their narrow bottom-inset handling. For the IME, follow
    # Gboard's covering IME model: the Window continues through the navigation
    # region so apps receive the complete IME inset, while a dedicated themed
    # bottom frame reserves navigationBars space below the native keyboard body.
    first_run_activity = decoded / "smali/apy.smali"
    replace_once(
        first_run_activity,
        "    const v0, 0x7f040034\n\n"
        "    invoke-virtual {p0, v0}, Lapy;->setContentView(I)V\n\n"
        "    .line 28",
        "    const v0, 0x7f040034\n\n"
        "    invoke-virtual {p0, v0}, Lapy;->setContentView(I)V\n\n"
        "    invoke-static {p0}, Lcom/google/android/inputmethod/pinyin/"
        "EdgeToEdgeCompat;->attachFirstRun(Landroid/app/Activity;)V\n\n"
        "    .line 28",
    )

    input_view = decoded / (
        "smali/com/google/android/apps/inputmethod/libs/framework/core/InputView.smali"
    )
    google_ime = decoded / (
        "smali/com/google/android/apps/inputmethod/libs/framework/core/"
        "GoogleInputMethodService.smali"
    )
    replace_once(
        google_ime,
        "    .line 489\n    iget-object v0, p0, Lcom/google/android/apps/inputmethod/"
        "libs/framework/core/GoogleInputMethodService;->a:Lcom/google/android/apps/"
        "inputmethod/libs/framework/core/InputView;\n\n    goto/16 :goto_0",
        "    .line 489\n    iget-object v0, p0, Lcom/google/android/apps/inputmethod/"
        "libs/framework/core/GoogleInputMethodService;->a:Lcom/google/android/apps/"
        "inputmethod/libs/framework/core/InputView;\n\n"
        "    invoke-static {v0}, Lcom/google/android/inputmethod/pinyin/"
        "EdgeToEdgeCompat;->attachInputView(Landroid/view/View;)V\n\n"
        "    goto/16 :goto_0",
    )

    arrays = decoded / "res/values/arrays.xml"
    replace_once(
        arrays,
        "        <item>@layout/first_run_page_permission</item>\n"
        "        <item>@layout/first_run_page_setup_user_metrics</item>\n"
        "        <item>@layout/first_run_page_done</item>",
        "        <item>@layout/first_run_page_done</item>",
    )
    replace_once(
        arrays,
        "        <item>@layout/first_run_page_select_input_method</item>\n"
        "        <item>@layout/first_run_page_setup_user_metrics</item>\n"
        "        <item>@layout/first_run_page_done</item>",
        "        <item>@layout/first_run_page_select_input_method</item>\n"
        "        <item>@layout/first_run_page_done</item>",
    )
    # The setup now has one stateful page with both system actions. Keep every
    # first-run array consistent so activation-page intents cannot resurrect a
    # legacy pager path.
    replace_once(
        arrays,
        "        <item>@layout/first_run_page_enable</item>\n"
        "        <item>@layout/first_run_page_select_input_method</item>\n"
        "    </array>\n"
        "    <string-array name=\"builtin_theme_package_name_to_theme_name_map\">",
        "        <item>@layout/first_run_single_page</item>\n"
        "    </array>\n"
        "    <string-array name=\"builtin_theme_package_name_to_theme_name_map\">",
    )
    replace_exactly(
        arrays,
        "        <item>@layout/first_run_page_enable</item>\n"
        "        <item>@layout/first_run_page_select_input_method</item>\n"
        "        <item>@layout/first_run_page_done</item>",
        "        <item>@layout/first_run_single_page</item>",
        2,
    )

    # The single-page guide also renders inside the IME service (the dashboard
    # fallback when the guide activity cannot complete). Its base class casts
    # the inflate context to the guide activity to format a "Step N" title, and
    # a service context breaks that cast. The layout already carries its own
    # title, so keep the activity behavior unchanged and let the service path
    # fall back to it.
    replace_once(
        decoded / "smali/apr.smali",
        "    .line 13\n"
        "    invoke-virtual {p0}, Lapr;->getContext()Landroid/content/Context;\n\n"
        "    move-result-object v1\n\n"
        "    check-cast v1, Lapy;\n\n",
        "    .line 13\n"
        "    invoke-virtual {p0}, Lapr;->getContext()Landroid/content/Context;\n\n"
        "    move-result-object v1\n\n"
        "    instance-of v1, v1, Lapy;\n\n"
        "    if-eqz v1, :cond_first_run_step_title_default\n\n"
        "    invoke-virtual {p0}, Lapr;->getContext()Landroid/content/Context;\n\n"
        "    move-result-object v1\n\n"
        "    check-cast v1, Lapy;\n\n",
    )
    replace_once(
        decoded / "smali/apr.smali",
        "    invoke-virtual {v0, v1}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V\n\n"
        "    .line 15",
        "    invoke-virtual {v0, v1}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V\n\n"
        "    :cond_first_run_step_title_default\n\n"
        "    .line 15",
    )

    # The legacy guide's MD3-inspired surface (day/night colors, rounded filled
    # buttons, current typography, finish-only final action) is retained rather
    # than reachable: the redirect hands the guide to the Compose host first.
    resource_patches = ROOT / "patches/res"
    for source in resource_patches.rglob("*"):
        if not source.is_file():
            continue
        destination = decoded / "res" / source.relative_to(resource_patches)
        destination.parent.mkdir(parents=True, exist_ok=True)
        overwritten_layouts = {
            "access_points_menu_background.xml",
            "first_run.xml",
            "first_run_page_done.xml",
            "first_run_page_footer.xml",
            "keyboard_candidates_header_inner.xml",
            "keyboard_candidates_header_inner_no_deletable_label.xml",
            "keyboard_hard_header.xml",
            "keyboard_hard_header_no_deletable_label.xml",
            "keyboard_handwriting_header.xml",
            "keyboard_prime_header.xml",
            "keyboard_prime_header_no_deletable_label.xml",
            "keyboard_password_body.xml",
            "method.xml",
            "softkey_candidate.xml",
        }
        if destination.exists() and source.name not in overwritten_layouts:
            raise RuntimeError(f"Refusing to overwrite resource: {destination}")
        shutil.copyfile(source, destination)

    # Add the opt-out for the Simplified/Traditional Chinese Header shortcut
    # directly below the existing voice-input preference. It controls only the
    # shortcut slot and never changes the conversion mode itself.
    setting_keyboard = decoded / "res/xml/setting_keyboard.xml"
    replace_once(
        setting_keyboard,
        '    <CheckBoxPreference android:persistent="true" android:title="@string/setting_voice_input_title" android:key="@string/pref_key_enable_voice_input" />\n'
        '    <CheckBoxPreference android:persistent="true" android:title="@string/setting_show_english_keyboard_title"',
        '    <CheckBoxPreference android:persistent="true" android:title="@string/setting_voice_input_title" android:key="@string/pref_key_enable_voice_input" />\n'
        '    <CheckBoxPreference android:persistent="true" android:title="@string/setting_show_simplified_traditional_header_toggle_title" android:key="@string/pref_key_show_simplified_traditional_header_toggle" android:summary="@string/setting_show_simplified_traditional_header_toggle_summary" android:defaultValue="@bool/pref_def_value_show_simplified_traditional_header_toggle" />\n'
        '    <CheckBoxPreference android:persistent="true" android:title="@string/setting_show_english_keyboard_title"',
    )
    replace_once(
        arrays,
        '        <item>@string/pref_key_enable_voice_input</item>\n'
        '        <item>@bool/pref_def_value_enable_voice_input</item>\n'
        '        <item>@string/pref_key_keyboard_slide_sensitivity_ratio</item>',
        '        <item>@string/pref_key_enable_voice_input</item>\n'
        '        <item>@bool/pref_def_value_enable_voice_input</item>\n'
        '        <item>@string/pref_key_show_simplified_traditional_header_toggle</item>\n'
        '        <item>@bool/pref_def_value_show_simplified_traditional_header_toggle</item>\n'
        '        <item>@string/pref_key_enable_paired_punctuation</item>\n'
        '        <item>@bool/pref_def_value_enable_paired_punctuation</item>\n'
        '        <item>@string/pref_key_keyboard_slide_sensitivity_ratio</item>',
    )

    # Paired-symbol completion is a general input-behaviour switch, so it lives
    # on the input-settings screen directly below "double-space period", the
    # first entry of the general-input section. Everything that only affects one
    # language sits inside its own category; this switch drives both the Chinese
    # processor and the English IME hook at once, so it stays outside them.
    # Turning it off makes both hooks a no-op and leaves the symbol keys
    # untouched.
    replace_once(
        decoded / "res/xml/setting_input.xml",
        '    <CheckBoxPreference android:persistent="true" android:title="@string/setting_double_space_period_title" android:key="@string/pref_key_enable_double_space_period" android:summary="@string/setting_double_space_period_summary_cn" />\n',
        '    <CheckBoxPreference android:persistent="true" android:title="@string/setting_double_space_period_title" android:key="@string/pref_key_enable_double_space_period" android:summary="@string/setting_double_space_period_summary_cn" />\n'
        '    <CheckBoxPreference android:persistent="true" android:title="@string/setting_paired_punctuation_title" android:key="@string/pref_key_enable_paired_punctuation" android:summary="@string/setting_paired_punctuation_summary" android:defaultValue="@bool/pref_def_value_enable_paired_punctuation" />\n',
    )

    # Multi-tap letter selection is an option of the single English 9-key
    # keyboard, not a separate layout. The 9-key IME definition keeps its
    # string id, keyboard group and label, and only its IME class is redirected
    # to the compat subclass. With the option off that subclass delegates every
    # call to the original English9KeyIme, so the stock behaviour, the keyboard
    # definition and the soft keys stay unchanged, and the native
    # keyboard-layout dashboard keeps listing the same two English entries.
    ime_en_9key = decoded / "res/xml/ime_en_9key.xml"
    replace_once(
        ime_en_9key,
        'class="com.google.android.apps.inputmethod.libs.english.ime.English9KeyIme"',
        'class="com.google.android.inputmethod.pinyin.EnglishT9MultiTapIme"',
    )

    # Paired-symbol completion for English cannot ride on the processor chain:
    # EnglishIme extends LatinIme, and only ProcessorBasedIme reads the
    # "<processors>" element, so the completion step runs inside the IME itself.
    # The QWERTY definition only swaps its class name; its string id, keyboard
    # group and label stay untouched. The 9-key definition keeps its multi-tap
    # subclass, which calls the same shared helper.
    ime_en_qwerty = decoded / "res/xml/ime_en_qwerty.xml"
    replace_once(
        ime_en_qwerty,
        'class="com.google.android.apps.inputmethod.libs.english.ime.EnglishIme"',
        'class="com.google.android.inputmethod.pinyin.PairedPunctuationEnglishIme"',
    )

    # Multi-tap letter selection and its window are ordinary preferences in the
    # original English input category. The switch is the master opt-in, so the
    # window list hangs off it through the platform dependency contract:
    # disabled while the switch is off, and the previously chosen value is kept.
    # Keys, types and defaults are shared with the Compose settings page
    # through the same preference names.
    setting_input = decoded / "res/xml/setting_input.xml"
    replace_once(
        setting_input,
        '<PreferenceCategory android:title="@string/setting_english_input" '
        'android:key="@string/setting_english_input_key">',
        '<PreferenceCategory android:title="@string/setting_english_input" '
        'android:key="@string/setting_english_input_key">\n'
        '        <CheckBoxPreference android:persistent="true" '
        'android:title="@string/setting_en_t9_multitap_enabled_title" '
        'android:key="@string/pref_key_en_t9_multitap_enabled" '
        'android:summary="@string/setting_en_t9_multitap_enabled_summary" '
        'android:defaultValue="@bool/pref_def_value_en_t9_multitap_enabled" />\n'
        '        <ListPreference android:persistent="true" '
        'android:title="@string/setting_en_t9_multitap_interval_title" '
        'android:key="@string/pref_key_en_t9_multitap_interval_ms" '
        'android:dependency="@string/pref_key_en_t9_multitap_enabled" '
        'android:summary="@string/setting_en_t9_multitap_interval_summary" '
        'android:entries="@array/entries_en_t9_multitap_interval_ms" '
        'android:entryValues="@array/values_en_t9_multitap_interval_ms" '
        'android:defaultValue="@string/pref_def_value_en_t9_multitap_interval_ms" />',
    )

    # Only the three original Chinese soft-key layouts that already expose the
    # ENABLE_SC_TC_CONVERSION action receive the new Header slot. English,
    # handwriting, password, numeric, PIN, phone and date/time layouts retain
    # their existing Header resources byte-for-byte.
    for name in (
        "keyboard_zh_cn_pinyin_qwerty.xml",
        "keyboard_zh_cn_pinyin_9key.xml",
        "keyboard_zh_cn_stroke.xml",
    ):
        keyboard_xml = decoded / "res/xml" / name
        replace_once(
            keyboard_xml,
            '        <view layout="@layout/keyboard_prime_header" scalable="false" type="header">\n'
            '            <softkeys href="@xml/softkeys_header_prime" />',
            '        <view layout="@layout/keyboard_prime_header_chinese" scalable="false" type="header">\n'
            '            <softkeys href="@xml/softkeys_header_prime" />\n'
            '            <softkeys href="@xml/softkeys_header_simplified_traditional_toggle" />',
        )
        marker = (
            '            <include href="@xml/keymapping_header_zh_cn_pinyin_9key" />'
            if name == "keyboard_zh_cn_pinyin_9key.xml" else
            '            <include href="@xml/keymapping_header_zh_cn_stroke" />'
            if name == "keyboard_zh_cn_stroke.xml" else
            '            <include href="@xml/keymapping_header_zh_cn_pinyin_qwerty" />'
        )
        replace_once(
            keyboard_xml,
            marker,
            marker + '\n            <include href="@xml/keymapping_header_simplified_traditional_toggle" />',
        )

    # Complete the keyboard framework's header topology before adding features
    # such as clipboard and Inline Autofill. Every keyboard <view> must inflate
    # to SoftKeyboardView; registering an arbitrary container as type=header
    # crashes GoogleInputMethodService.loadSoftKeyboardView().
    universal_header = (
        '        <view layout="@layout/keyboard_universal_header" scalable="false" type="header">\n'
        '            <softkeys href="@xml/softkeys_header_candidates" />\n'
        '            <include href="@xml/keymapping_header_candidates" />\n'
        '        </view>\n'
    )
    candidate_body_include = (
        '    <include layout="@layout/'
        'keyboard_candidates_body_inner_no_deletable_label" />\n'
    )
    for body_name in ("keyboard_number_body.xml", "keyboard_number_password_body.xml"):
        body_layout = decoded / "res/layout" / body_name
        closing_tag = (
            "</com.google.android.apps.inputmethod.libs.framework.keyboard."
            "SoftKeyboardView>"
        )
        replace_once(
            body_layout,
            closing_tag,
            candidate_body_include + closing_tag,
        )

    headerless_keyboards = {
        "res/xml/keyboard_number.xml": ("@layout/keyboard_number_body", True),
        "res/xml/keyboard_number_password.xml": (
            "@layout/keyboard_number_password_body", True
        ),
        "res/xml/keyboard_phone_number.xml": ("@layout/keyboard_number_body", False),
        "res/xml/keyboard_date_time.xml": ("@layout/keyboard_number_body", True),
        "res/xml-sw600dp-v13/keyboard_number.xml": (
            "@layout/keyboard_number_body", True
        ),
        "res/xml-sw600dp-v13/keyboard_phone_number.xml": (
            "@layout/keyboard_number_body", False
        ),
        "res/xml-sw600dp-v13/keyboard_date_time.xml": (
            "@layout/keyboard_number_body", True
        ),
    }
    for relative, (body_layout, promote_to_prime) in headerless_keyboards.items():
        keyboard_xml = decoded / relative
        if promote_to_prime:
            replace_once(
                keyboard_xml,
                'class=".keyboard.Keyboard"',
                'class=".keyboard.PrimeKeyboard"',
            )
        body_view = f'        <view layout="{body_layout}" type="body">\n'
        replace_once(keyboard_xml, body_view, universal_header + body_view)

    password_keyboard_variants = [
        decoded / "res/xml/keyboard_password.xml",
        decoded / "res/xml-sw600dp-v13/keyboard_password.xml",
    ]
    for keyboard_xml in password_keyboard_variants:
        replace_once(
            keyboard_xml,
            'class=".keyboard.Keyboard"',
            'class=".keyboard.PrimeKeyboard"',
        )
        original_header = (
            '        <view layout="@layout/keyboard_password_header" scalable="false" '
            'type="header">\n'
            '            <softkeys href="@xml/softkeys_header_password" />\n'
            '            <include href="@xml/keymapping_header_password" />\n'
            '        </view>\n'
        )
        replace_once(keyboard_xml, original_header, universal_header)
        original_body = '        <view layout="@layout/keyboard_password_body" type="body">\n'
        password_body = (
            original_body
            + '            <softkeys href="@xml/softkeys_header_password" />\n'
            + '            <include href="@xml/keymapping_header_password" />\n'
        )
        replace_once(keyboard_xml, original_body, password_body)

    # DialKeyboard is re-parented to PrimeKeyboard below and already overrides
    # this state callback, so the inherited method must not remain final.
    prime_keyboard = decoded / (
        "smali/com/google/android/apps/inputmethod/libs/framework/keyboard/"
        "PrimeKeyboard.smali"
    )
    replace_once(
        prime_keyboard,
        ".method protected final a(JJ)V",
        ".method protected a(JJ)V",
    )

    # DialKeyboard owns phone-specific accessibility announcements. Preserve
    # those overrides while inheriting the same candidate controller used by
    # PrimeKeyboard, instead of replacing the XML class with a generic type.
    dial_keyboard = decoded / (
        "smali/com/google/android/apps/inputmethod/libs/framework/keyboard/"
        "DialKeyboard.smali"
    )
    replace_once(
        dial_keyboard,
        ".super Lcom/google/android/apps/inputmethod/libs/framework/keyboard/Keyboard;",
        ".super Lcom/google/android/apps/inputmethod/libs/framework/keyboard/PrimeKeyboard;",
    )
    replace_once(
        dial_keyboard,
        "invoke-direct {p0}, Lcom/google/android/apps/inputmethod/libs/framework/"
        "keyboard/Keyboard;-><init>()V",
        "invoke-direct {p0}, Lcom/google/android/apps/inputmethod/libs/framework/"
        "keyboard/PrimeKeyboard;-><init>()V",
    )

    # Preserve the framework Preference persistence/callback graph while
    # applying the API 35+ MD3 presentation layer to every generated fragment
    # and to the PreferenceActivity header list. This mirrors Gboard's
    # separation between Preference state and custom row presentation without
    # importing AndroidX or replacing legacy preference subclasses.
    common_preference_fragment = decoded / (
        "smali/com/google/android/apps/inputmethod/libs/framework/preference/"
        "CommonPreferenceFragment.smali"
    )
    replace_once(
        common_preference_fragment,
        "    invoke-static {v0}, Lgc;->a(Landroid/preference/PreferenceGroup;)V\n\n"
        "    .line 40\n"
        "    :cond_0\n"
        "    return-void",
        "    invoke-static {v0}, Lgc;->a(Landroid/preference/PreferenceGroup;)V\n\n"
        "    .line 40\n"
        "    :cond_0\n"
        "    invoke-static {p0}, Lcom/google/android/inputmethod/pinyin/"
        "Md3SettingsCompat;->apply(Landroid/preference/PreferenceFragment;)V\n\n"
        "    return-void",
    )
    replace_once(
        common_preference_fragment,
        ".method public onCreateOptionsMenu(Landroid/view/Menu;Landroid/view/MenuInflater;)V",
        ".method public onViewCreated(Landroid/view/View;Landroid/os/Bundle;)V\n"
        "    .locals 0\n\n"
        "    invoke-super {p0, p1, p2}, Landroid/preference/PreferenceFragment;"
        "->onViewCreated(Landroid/view/View;Landroid/os/Bundle;)V\n\n"
        "    invoke-static {p0}, Lcom/google/android/inputmethod/pinyin/"
        "Md3SettingsCompat;->apply(Landroid/preference/PreferenceFragment;)V\n\n"
        "    return-void\n"
        ".end method\n\n"
        ".method public onCreateOptionsMenu(Landroid/view/Menu;Landroid/view/MenuInflater;)V",
    )
    abstract_settings = decoded / (
        "smali/com/google/android/apps/inputmethod/libs/framework/preference/"
        "AbstractSettingsActivity.smali"
    )
    replace_once(
        abstract_settings,
        "    invoke-super {p0, p1}, Landroid/preference/PreferenceActivity;->onCreate("
        "Landroid/os/Bundle;)V\n\n"
        "    .line 7",
        "    invoke-super {p0, p1}, Landroid/preference/PreferenceActivity;->onCreate("
        "Landroid/os/Bundle;)V\n\n"
        "    invoke-static {p0}, Lcom/google/android/inputmethod/pinyin/"
        "Md3SettingsCompat;->apply(Landroid/app/Activity;)V\n\n"
        "    .line 7",
    )

    # The source-built Compose host serves every normal settings entry. The
    # legacy Activity survives as a thin redirect (the block below) and as a
    # narrowly gated same-package host for operations whose permission,
    # confirmation, and destructive task lifecycles have not been migrated.
    # The modern class is referenced only by name so primary DEX verification
    # and pre-Compose startup never resolve an AndroidX/Compose type.
    #
    # The threshold below equals the APK's minSdkVersion, so no supported
    # release reaches the legacy Preference UI: it is retained, not reachable.
    # Raising one without the other is what would silently hand a version range
    # back to the old page, so verify_modern_settings_runtime.py reads both out
    # of the built artifacts and requires them to be equal.
    settings_activity = decoded / (
        "smali/com/google/android/apps/inputmethod/pinyin/preference/"
        "SettingsActivity.smali"
    )
    replace_once(
        settings_activity,
        "    invoke-direct {p0}, Labu;-><init>()V\n\n"
        "    return-void\n"
        ".end method\n\n\n"
        "# virtual methods",
        "    invoke-direct {p0}, Labu;-><init>()V\n\n"
        "    return-void\n"
        ".end method\n\n"
        ".method public onCreate(Landroid/os/Bundle;)V\n"
        "    .locals 4\n\n"
        "    invoke-super {p0, p1}, Labu;->onCreate(Landroid/os/Bundle;)V\n\n"
        "    # The legacy first-run gate normally runs from the superclass'\n"
        "    # onResume(). The Compose redirect happens in onCreate(), so\n"
        "    # preserve that gate explicitly for launcher-icon entry before the\n"
        "    # redirect can finish this intermediary Activity.\n"
        "    invoke-virtual {p0}, Lcom/google/android/apps/inputmethod/pinyin/"
        "preference/SettingsActivity;->getIntent()Landroid/content/Intent;\n\n"
        "    move-result-object v0\n\n"
        "    const-string v1, \"entry\"\n\n"
        "    invoke-virtual {v0, v1}, Landroid/content/Intent;->getStringExtra("
        "Ljava/lang/String;)Ljava/lang/String;\n\n"
        "    move-result-object v0\n\n"
        "    const-string v1, \"app_icon\"\n\n"
        "    invoke-virtual {v1, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z\n\n"
        "    move-result v0\n\n"
        "    if-eqz v0, :modern_route\n\n"
        "    invoke-static {p0}, Lcom/google/android/apps/inputmethod/pinyin/firstrun/"
        "PinyinFirstRunActivity;->b(Landroid/content/Context;)Z\n\n"
        "    move-result v0\n\n"
        "    if-eqz v0, :modern_route\n\n"
        "    invoke-virtual {p0}, Lcom/google/android/apps/inputmethod/pinyin/"
        "preference/SettingsActivity;->finish()V\n\n"
        "    return-void\n\n"
        "    :modern_route\n"
        "    sget v0, Landroid/os/Build$VERSION;->SDK_INT:I\n\n"
        "    const/16 v1, 0x17\n\n"
        "    if-lt v0, v1, :legacy_settings\n\n"
        "    invoke-virtual {p0}, Lcom/google/android/apps/inputmethod/pinyin/"
        "preference/SettingsActivity;->getIntent()Landroid/content/Intent;\n\n"
        "    move-result-object v0\n\n"
        "    const-string v1, \"modern_settings_use_legacy\"\n\n"
        "    const/4 v2, 0x0\n\n"
        "    invoke-virtual {v0, v1, v2}, Landroid/content/Intent;->getBooleanExtra("
        "Ljava/lang/String;Z)Z\n\n"
        "    move-result v0\n\n"
        "    if-nez v0, :legacy_settings\n\n"
        "    new-instance v0, Landroid/content/Intent;\n\n"
        "    invoke-direct {v0}, Landroid/content/Intent;-><init>()V\n\n"
        "    invoke-virtual {p0}, Lcom/google/android/apps/inputmethod/pinyin/"
        "preference/SettingsActivity;->getPackageName()Ljava/lang/String;\n\n"
        "    move-result-object v1\n\n"
        "    const-string v2, \"com.google.android.inputmethod.pinyin."
        "modernsettings.compose.ModernSettingsActivity\"\n\n"
        "    invoke-virtual {v0, v1, v2}, Landroid/content/Intent;->setClassName("
        "Ljava/lang/String;Ljava/lang/String;)Landroid/content/Intent;\n\n"
        "    # Apktool-only isolated audit builds intentionally omit the Compose\n"
        "    # runtime. Route only when the merged package declares the Activity;\n"
        "    # formal builds resolve it and preserve modern settings.\n"
        "    invoke-virtual {p0}, Lcom/google/android/apps/inputmethod/pinyin/"
        "preference/SettingsActivity;->getPackageManager()"
        "Landroid/content/pm/PackageManager;\n\n"
        "    move-result-object v3\n\n"
        "    const/4 v2, 0x0\n\n"
        "    invoke-virtual {v3, v0, v2}, Landroid/content/pm/PackageManager;"
        "->queryIntentActivities(Landroid/content/Intent;I)Ljava/util/List;\n\n"
        "    move-result-object v3\n\n"
        "    invoke-interface {v3}, Ljava/util/List;->isEmpty()Z\n\n"
        "    move-result v3\n\n"
        "    if-nez v3, :legacy_settings\n\n"
        "    invoke-virtual {p0, v0}, Lcom/google/android/apps/inputmethod/pinyin/"
        "preference/SettingsActivity;->startActivity(Landroid/content/Intent;)V\n\n"
        "    invoke-virtual {p0}, Lcom/google/android/apps/inputmethod/pinyin/"
        "preference/SettingsActivity;->finish()V\n\n"
        "    :legacy_settings\n"
        "    return-void\n"
        ".end method\n\n\n"
        "# virtual methods",
    )

    # Do not launch a transparent permission Activity from the IME service.
    # Runtime permission requests made from a real settings Activity continue
    # through FeaturePermissionsManager's direct Activity.requestPermissions
    # path, while optional background features remain disabled until granted.
    permissions_activity = decoded / (
        "smali/com/google/android/apps/inputmethod/libs/framework/core/"
        "PermissionsActivity.smali"
    )
    replace_once(
        permissions_activity,
        ".method public static varargs a(Landroid/content/Context;I[Ljava/lang/String;)V\n"
        "    .locals 3\n\n"
        "    .prologue\n"
        "    .line 3\n"
        "    new-instance v0, Landroid/content/Intent;\n\n"
        "    invoke-virtual {p0}, Landroid/content/Context;->getApplicationContext()"
        "Landroid/content/Context;\n\n"
        "    move-result-object v1\n\n"
        "    const-class v2, Lcom/google/android/apps/inputmethod/libs/framework/core/"
        "PermissionsActivity;\n\n"
        "    invoke-direct {v0, v1, v2}, Landroid/content/Intent;-><init>(Landroid/"
        "content/Context;Ljava/lang/Class;)V\n\n"
        "    .line 4\n"
        "    const-string v1, \"requested_permissions\"\n\n"
        "    invoke-virtual {v0, v1, p2}, Landroid/content/Intent;->putExtra(Ljava/"
        "lang/String;[Ljava/lang/String;)Landroid/content/Intent;\n\n"
        "    .line 5\n"
        "    const-string v1, \"request_code\"\n\n"
        "    invoke-virtual {v0, v1, p1}, Landroid/content/Intent;->putExtra(Ljava/"
        "lang/String;I)Landroid/content/Intent;\n\n"
        "    .line 6\n"
        "    const/high16 v1, 0x10800000\n\n"
        "    invoke-virtual {v0, v1}, Landroid/content/Intent;->addFlags(I)Landroid/"
        "content/Intent;\n\n"
        "    .line 7\n"
        "    invoke-virtual {p0, v0}, Landroid/content/Context;->startActivity(Landroid/"
        "content/Intent;)V\n\n"
        "    .line 8\n"
        "    return-void\n"
        ".end method",
        ".method public static varargs a(Landroid/content/Context;I[Ljava/lang/String;)V\n"
        "    .locals 0\n\n"
        "    return-void\n"
        ".end method",
    )

    # Android rejects the legacy Region.Op.REPLACE clip used by the old
    # handwriting renderer. Match current Gboard: isolate every dirty-rect draw
    # with save/restore and use the default INTERSECT clipRect overload, without
    # depending on the deprecated Region.Op API.
    stroke_renderer = decoded / "smali/ayc.smali"
    for rect_register, op_register in (("v1", "v2"), ("v0", "v1"), ("v6", "v1")):
        replace_once(
            stroke_renderer,
            f"    sget-object {op_register}, Landroid/graphics/Region$Op;->REPLACE:"
            "Landroid/graphics/Region$Op;\n\n"
            f"    invoke-virtual {{p2, {rect_register}, {op_register}}}, "
            "Landroid/graphics/Canvas;->clipRect(Landroid/graphics/RectF;"
            "Landroid/graphics/Region$Op;)Z",
            "    invoke-virtual {p2}, Landroid/graphics/Canvas;->save()I\n\n"
            f"    invoke-virtual {{p2, {rect_register}}}, Landroid/graphics/Canvas;"
            "->clipRect(Landroid/graphics/RectF;)Z",
        )
    for draw_call in (
        "    invoke-virtual {p2, v2, v3, v0, v4}, Landroid/graphics/Canvas;"
        "->drawCircle(FFFLandroid/graphics/Paint;)V",
        "    invoke-virtual {p2, v1, v2}, Landroid/graphics/Canvas;->drawPath("
        "Landroid/graphics/Path;Landroid/graphics/Paint;)V",
        "    invoke-virtual {p2, v1, v2, v0, v3}, Landroid/graphics/Canvas;"
        "->drawCircle(FFFLandroid/graphics/Paint;)V",
    ):
        replace_once(
            stroke_renderer,
            draw_call,
            draw_call + "\n\n    invoke-virtual {p2}, Landroid/graphics/Canvas;->restore()V",
        )

    # Keep full-canvas handwriting clears state-neutral as well. Restore before
    # replaying retained strokes so every renderer call starts from a clean clip.
    for relative in (
        "smali/aye.smali",
        "smali/com/google/android/apps/inputmethod/libs/handwriting/keyboard/"
        "HandwritingOverlayView.smali",
    ):
        clear_path = decoded / relative
        replace_once(
            clear_path,
            "    iget-object v0, v6, Lcom/google/android/apps/inputmethod/libs/"
            "handwriting/keyboard/HandwritingOverlayView;->a:Landroid/graphics/Canvas;\n\n"
            "    sget-object v1, Landroid/graphics/PorterDuff$Mode;->CLEAR:"
            "Landroid/graphics/PorterDuff$Mode;\n\n"
            "    invoke-virtual {v0, v7, v1}, Landroid/graphics/Canvas;->drawColor("
            "ILandroid/graphics/PorterDuff$Mode;)V"
            if relative == "smali/aye.smali"
            else
            "    iget-object v0, p0, Lcom/google/android/apps/inputmethod/libs/"
            "handwriting/keyboard/HandwritingOverlayView;->a:Landroid/graphics/Canvas;\n\n"
            "    sget-object v1, Landroid/graphics/PorterDuff$Mode;->CLEAR:"
            "Landroid/graphics/PorterDuff$Mode;\n\n"
            "    invoke-virtual {v0, v6, v1}, Landroid/graphics/Canvas;->drawColor("
            "ILandroid/graphics/PorterDuff$Mode;)V",
            (
                "    iget-object v0, v6, Lcom/google/android/apps/inputmethod/libs/"
                "handwriting/keyboard/HandwritingOverlayView;->a:Landroid/graphics/Canvas;\n\n"
                "    sget-object v1, Landroid/graphics/PorterDuff$Mode;->CLEAR:"
                "Landroid/graphics/PorterDuff$Mode;\n\n"
                "    invoke-virtual {v0, v7, v1}, Landroid/graphics/Canvas;->drawColor("
                "ILandroid/graphics/PorterDuff$Mode;)V\n\n"
                "    invoke-virtual {v0}, Landroid/graphics/Canvas;->restore()V"
                if relative == "smali/aye.smali"
                else
                "    iget-object v0, p0, Lcom/google/android/apps/inputmethod/libs/"
                "handwriting/keyboard/HandwritingOverlayView;->a:Landroid/graphics/Canvas;\n\n"
                "    sget-object v1, Landroid/graphics/PorterDuff$Mode;->CLEAR:"
                "Landroid/graphics/PorterDuff$Mode;\n\n"
                "    invoke-virtual {v0, v6, v1}, Landroid/graphics/Canvas;->drawColor("
                "ILandroid/graphics/PorterDuff$Mode;)V\n\n"
                "    invoke-virtual {v0}, Landroid/graphics/Canvas;->restore()V"
            ),
        )
        replace_once(
            clear_path,
            "    sget-object v5, Landroid/graphics/Region$Op;->REPLACE:"
            "Landroid/graphics/Region$Op;\n\n"
            "    move v2, v1\n\n"
            "    invoke-virtual/range {v0 .. v5}, Landroid/graphics/Canvas;->clipRect("
            "FFFFLandroid/graphics/Region$Op;)Z",
            "    invoke-virtual {v0}, Landroid/graphics/Canvas;->save()I\n\n"
            "    move v2, v1\n\n"
            "    invoke-virtual/range {v0 .. v4}, Landroid/graphics/Canvas;->clipRect(FFFF)Z",
        )

    # Gesture trails already bracket their local clear with save/restore; only
    # replace the prohibited operation there.
    replace_exactly(
        decoded / (
            "smali/com/google/android/apps/inputmethod/libs/gestureui/"
            "GestureOverlayView$a.smali"
        ),
        "Landroid/graphics/Region$Op;->REPLACE:Landroid/graphics/Region$Op;",
        "Landroid/graphics/Region$Op;->INTERSECT:Landroid/graphics/Region$Op;",
        1,
    )

    # Keep a stable three-step flow: enable, select, done. Current Gboard no
    # longer includes its legacy permission or user-metrics pages in the normal
    # first-run array; capabilities request permission only when actually used.
    first_run_activity = decoded / (
        "smali/com/google/android/apps/inputmethod/pinyin/firstrun/"
        "PinyinFirstRunActivity.smali"
    )
    old_page_selector = """.method protected final a()I
    .locals 4

    .prologue
    const/4 v1, 0x0

    .line 9
    .line 10
    iget-object v0, p0, Lapy;->a:[Ljava/lang/String;

    .line 11
    array-length v0, v0

    if-lez v0, :cond_0

    const/4 v0, 0x1

    .line 12
    :goto_0
    invoke-virtual {p0}, Lcom/google/android/apps/inputmethod/pinyin/firstrun/PinyinFirstRunActivity;->getIntent()Landroid/content/Intent;

    move-result-object v2

    const-string v3, "activation_page"

    invoke-virtual {v2, v3, v1}, Landroid/content/Intent;->getBooleanExtra(Ljava/lang/String;Z)Z

    move-result v1

    if-eqz v1, :cond_1

    const v0, 0x7f0a0001

    .line 15
    :goto_1
    return v0

    :cond_0
    move v0, v1

    .line 11
    goto :goto_0

    .line 13
    :cond_1
    if-eqz v0, :cond_2

    const v0, 0x7f0a0018

    goto :goto_1

    .line 14
    :cond_2
    const v0, 0x7f0a0019

    .line 15
    goto :goto_1
.end method"""
    new_page_selector = """.method protected final a()I
    .locals 1

    .prologue
    const v0, 0x7f0a0019

    return v0
.end method"""
    replace_once(first_run_activity, old_page_selector, new_page_selector)

    # Lapy.a() starts an Activity, not just a predicate. Claim BEFORE calling
    # it: the previous post-launch check let IME startup reopen a visible guide.
    original_gate = """.method public static b(Landroid/content/Context;)Z
    .locals 1

    .prologue
    .line 2
    sget-boolean v0, Laik;->h:Z

    if-nez v0, :cond_0

    const-class v0, Lcom/google/android/apps/inputmethod/pinyin/firstrun/PinyinFirstRunActivity;

    .line 3
    invoke-static {p0, v0}, Lapy;->a(Landroid/content/Context;Ljava/lang/Class;)Z

    move-result v0

    if-eqz v0, :cond_0

    const/4 v0, 0x1

    .line 4
    :goto_0
    return v0

    .line 3
    :cond_0
    const/4 v0, 0x0

    .line 4
    goto :goto_0
.end method"""
    guarded_gate = """.method public static b(Landroid/content/Context;)Z
    .locals 1

    sget-boolean v0, Laik;->h:Z
    if-nez v0, :blocked

    invoke-static {p0}, Lcom/google/android/inputmethod/pinyin/firstrun/FirstRunStateCompat;->claimGuideLaunch(Landroid/content/Context;)Z
    move-result v0
    if-eqz v0, :blocked

    invoke-static {p0}, Lcom/google/android/inputmethod/pinyin/firstrun/FirstRunStateCompat;->prepareIncompleteGuideLaunch(Landroid/content/Context;)V
    const-class v0, Lcom/google/android/apps/inputmethod/pinyin/firstrun/PinyinFirstRunActivity;
    invoke-static {p0, v0}, Lapy;->a(Landroid/content/Context;Ljava/lang/Class;)Z
    move-result v0
    if-nez v0, :launched

    invoke-static {p0}, Lcom/google/android/inputmethod/pinyin/firstrun/FirstRunStateCompat;->releaseGuideLaunch(Landroid/content/Context;)V
    :blocked
    const/4 v0, 0x0
    :launched
    return v0
.end method"""
    replace_once(first_run_activity, original_gate, guarded_gate)
    replace_once(
        first_run_activity,
        "\n\n# virtual methods\n.method protected final a()I",
        "\n\n# virtual methods\n.method public onCreate(Landroid/os/Bundle;)V\n"
        "    .locals 1\n\n"
        "    invoke-static {}, Lcom/google/android/inputmethod/pinyin/firstrun/"
        "FirstRunStateCompat;->activityCreated()V\n\n"
        "    invoke-super {p0, p1}, Lapy;->onCreate(Landroid/os/Bundle;)V\n\n"
        "    # The Compose host takes the page on every supported version. The\n"
        "    # launch gate above still decides whether a guide is due at all, and\n"
        "    # the redirect keeps the claim, so the two hosts cannot both show one.\n"
        "    # This runs after super: the redirect starts another activity and\n"
        "    # finishes this one, and an early return here would leave super.onCreate\n"
        "    # uncalled.\n"
        "    invoke-static {p0}, Lcom/google/android/inputmethod/pinyin/firstrun/"
        "FirstRunRoutingCompat;->redirectToModernGuide(Landroid/app/Activity;)Z\n\n"
        "    move-result v0\n\n"
        "    if-eqz v0, :compat_legacy_guide\n\n"
        "    return-void\n\n"
        "    :compat_legacy_guide\n"
        "    invoke-static {p0}, Lcom/google/android/inputmethod/pinyin/firstrun/"
        "FirstRunStateCompat;->isComplete(Landroid/content/Context;)Z\n\n"
        "    move-result v0\n\n"
        "    if-eqz v0, :created\n\n"
        "    # A late singleTask intent must be discarded silently. Sending the\n"
        "    # normal HOME intent here behaves like a second Home press and can\n"
        "    # open a third-party launcher's app drawer.\n"
        "    invoke-virtual {p0}, Lcom/google/android/apps/inputmethod/pinyin/firstrun/"
        "PinyinFirstRunActivity;->finishAndRemoveTask()V\n\n"
        "    :created\n"
        "    return-void\n"
        ".end method\n\n"
        ".method protected onDestroy()V\n"
        "    .locals 1\n\n"
        "    # A redirect finishes this activity while the Compose host has already\n"
        "    # taken the launch claim. Releasing it here would open a window in\n"
        "    # which IME startup could enqueue a second guide.\n"
        "    invoke-static {}, Lcom/google/android/inputmethod/pinyin/firstrun/"
        "FirstRunRoutingCompat;->consumeRedirect()Z\n\n"
        "    move-result v0\n\n"
        "    if-eqz v0, :compat_release_claim\n\n"
        "    invoke-super {p0}, Lapy;->onDestroy()V\n\n"
        "    return-void\n\n"
        "    :compat_release_claim\n"
        "    invoke-static {p0}, Lcom/google/android/inputmethod/pinyin/firstrun/"
        "FirstRunStateCompat;->releaseGuideLaunch(Landroid/content/Context;)V\n\n"
        "    invoke-super {p0}, Lapy;->onDestroy()V\n\n"
        "    return-void\n"
        ".end method\n\n"
        ".method public final completeGuide()V\n"
        "    .locals 2\n\n"
        "    invoke-static {p0}, Lcom/google/android/inputmethod/pinyin/firstrun/"
        "FirstRunStateCompat;->complete(Landroid/content/Context;)V\n\n"
        "    new-instance v0, Landroid/content/Intent;\n\n"
        "    const-class v1, Lcom/google/android/apps/inputmethod/pinyin/preference/"
        "SettingsActivity;\n\n"
        "    invoke-direct {v0, p0, v1}, Landroid/content/Intent;-><init>(Landroid/"
        "content/Context;Ljava/lang/Class;)V\n\n"
        "    invoke-virtual {p0, v0}, Lcom/google/android/apps/inputmethod/pinyin/"
        "firstrun/PinyinFirstRunActivity;->startActivity(Landroid/content/Intent;)V\n\n"
        "    invoke-virtual {p0}, Lcom/google/android/apps/inputmethod/pinyin/firstrun/"
        "PinyinFirstRunActivity;->finish()V\n\n"
        "    return-void\n"
        ".end method\n\n"
        ".method public final exitGuide()V\n"
        "    .locals 2\n\n"
        "    new-instance v0, Landroid/content/Intent;\n\n"
        "    const-string v1, \"android.intent.action.MAIN\"\n\n"
        "    invoke-direct {v0, v1}, Landroid/content/Intent;-><init>(Ljava/lang/String;)V\n\n"
        "    const-string v1, \"android.intent.category.HOME\"\n\n"
        "    invoke-virtual {v0, v1}, Landroid/content/Intent;->addCategory("
        "Ljava/lang/String;)Landroid/content/Intent;\n\n"
        "    const/high16 v1, 0x14000000\n\n"
        "    invoke-virtual {v0, v1}, Landroid/content/Intent;->addFlags(I)"
        "Landroid/content/Intent;\n\n"
        "    invoke-virtual {p0, v0}, Lcom/google/android/apps/inputmethod/pinyin/"
        "firstrun/PinyinFirstRunActivity;->startActivity(Landroid/content/Intent;)V\n\n"
        "    invoke-virtual {p0}, Lcom/google/android/apps/inputmethod/pinyin/firstrun/"
        "PinyinFirstRunActivity;->finishAndRemoveTask()V\n\n"
        "    return-void\n"
        ".end method\n\n"
        ".method public onBackPressed()V\n"
        "    .locals 2\n\n"
        "    iget-object v0, p0, Lapy;->a:Lcom/google/android/apps/inputmethod/libs/"
        "framework/keyboard/widget/BidiViewPager;\n\n"
        "    invoke-virtual {v0}, Lcom/google/android/apps/inputmethod/libs/framework/"
        "keyboard/widget/BidiViewPager;->a()I\n\n"
        "    move-result v1\n\n"
        "    if-lez v1, :exit_guide\n\n"
        "    add-int/lit8 v1, v1, -0x1\n\n"
        "    invoke-virtual {v0, v1}, Lcom/google/android/apps/inputmethod/libs/framework/"
        "keyboard/widget/BidiViewPager;->b(I)V\n\n"
        "    return-void\n\n"
        "    :exit_guide\n"
        "    invoke-virtual {p0}, Lcom/google/android/apps/inputmethod/pinyin/firstrun/"
        "PinyinFirstRunActivity;->exitGuide()V\n\n"
        "    return-void\n"
        ".end method\n\n"
        ".method protected final a()I",
    )

    # The first-run footer uses the framework's existing navi_skip slot as a
    # Previous button. Keep the same listener's original Finish behavior for
    # feature-tour activities, but move one page back in Pinyin first-run.
    previous_listener = decoded / "smali/apz.smali"
    replace_once(
        previous_listener,
        ".method public final onClick(Landroid/view/View;)V\n"
        "    .locals 1\n\n"
        "    .prologue\n"
        "    .line 2\n"
        "    iget-object v0, p0, Lapz;->a:Lapy;\n\n"
        "    invoke-virtual {v0}, Lapy;->finish()V\n\n"
        "    .line 3\n"
        "    return-void\n"
        ".end method",
        ".method public final onClick(Landroid/view/View;)V\n"
        "    .locals 2\n\n"
        "    iget-object v0, p0, Lapz;->a:Lapy;\n\n"
        "    instance-of v1, v0, Lcom/google/android/apps/inputmethod/pinyin/"
        "firstrun/PinyinFirstRunActivity;\n\n"
        "    if-eqz v1, :finish_feature_activity\n\n"
        "    iget-object v0, v0, Lapy;->a:Lcom/google/android/apps/inputmethod/libs/"
        "framework/keyboard/widget/BidiViewPager;\n\n"
        "    invoke-virtual {v0}, Lcom/google/android/apps/inputmethod/libs/framework/"
        "keyboard/widget/BidiViewPager;->a()I\n\n"
        "    move-result v1\n\n"
        "    if-lez v1, :done\n\n"
        "    add-int/lit8 v1, v1, -0x1\n\n"
        "    invoke-virtual {v0, v1}, Lcom/google/android/apps/inputmethod/libs/framework/"
        "keyboard/widget/BidiViewPager;->b(I)V\n\n"
        "    goto :done\n\n"
        "    :finish_feature_activity\n"
        "    invoke-virtual {v0}, Lapy;->finish()V\n\n"
        "    :done\n"
        "    return-void\n"
        ".end method",
    )

    # On the last first-run page the right-side Next slot becomes Finish,
    # records setup atomically, opens Google Pinyin settings, and finishes the
    # guide without issuing a HOME action.
    next_listener = decoded / "smali/aqa.smali"
    replace_once(
        next_listener,
        "    invoke-virtual {v0}, Lcom/google/android/apps/inputmethod/libs/framework/"
        "keyboard/widget/BidiViewPager;->a()I\n\n"
        "    move-result v1\n\n"
        "    .line 5\n"
        "    iget-object v0, p0, Laqa;->a:Lapy;",
        "    invoke-virtual {v0}, Lcom/google/android/apps/inputmethod/libs/framework/"
        "keyboard/widget/BidiViewPager;->a()I\n\n"
        "    move-result v1\n\n"
        "    iget-object v0, p0, Laqa;->a:Lapy;\n\n"
        "    instance-of v2, v0, Lcom/google/android/apps/inputmethod/pinyin/firstrun/"
        "PinyinFirstRunActivity;\n\n"
        "    if-eqz v2, :continue_next\n\n"
        "    iget-object v2, v0, Lapy;->a:[I\n\n"
        "    array-length v2, v2\n\n"
        "    add-int/lit8 v2, v2, -0x1\n\n"
        "    if-ne v1, v2, :continue_next\n\n"
        "    check-cast v0, Lcom/google/android/apps/inputmethod/pinyin/firstrun/"
        "PinyinFirstRunActivity;\n\n"
        "    invoke-virtual {v0}, Lcom/google/android/apps/inputmethod/pinyin/firstrun/"
        "PinyinFirstRunActivity;->completeGuide()V\n\n"
        "    return-void\n\n"
        "    :continue_next\n"
        "    .line 5\n"
        "    iget-object v0, p0, Laqa;->a:Lapy;",
    )

    # Page selection owns footer visibility, Next/Finish text and initial enabled
    # state. Run this after old generic footer logic so first/last rules win.
    page_adapter = decoded / "smali/aqc.smali"
    replace_once(
        page_adapter,
        "    :cond_3\n"
        "    return-void\n\n"
        "    :cond_4",
        "    :cond_3\n"
        "    invoke-virtual {p0, p1}, Laqc;->a(I)I\n\n"
        "    move-result v4\n\n"
        "    iget-object v2, p0, Laqc;->a:Lapy;\n\n"
        "    invoke-static {v2, v4, p2}, Lcom/google/android/apps/inputmethod/pinyin/"
        "firstrun/FirstRunNavigationCompat;->update(Lapy;ILjava/lang/Object;)V\n\n"
        "    return-void\n\n"
        "    :cond_4",
    )

    # Completing Enable/Select used to auto-advance through Lapt. Keep the page
    # in place and only unlock Next, so navigation is explicit and predictable.
    completion_runnable = decoded / "smali/apt.smali"
    replace_once(
        completion_runnable,
        "    check-cast v0, Lapy;\n\n"
        "    iget-object v1, p0, Lapt;->a:Lapr;",
        "    check-cast v0, Lapy;\n\n"
        "    instance-of v1, v0, Lcom/google/android/apps/inputmethod/pinyin/firstrun/"
        "PinyinFirstRunActivity;\n\n"
        "    if-eqz v1, :original_completion\n\n"
        "    invoke-static {v0}, Lcom/google/android/apps/inputmethod/pinyin/firstrun/"
        "FirstRunNavigationCompat;->markCurrentComplete(Lapy;)V\n\n"
        "    return-void\n\n"
        "    :original_completion\n"
        "    iget-object v1, p0, Lapt;->a:Lapr;",
    )

    # Keep the original welcome/close control as a plain finish. The actual
    # Setup Done action records completion and opens Google Pinyin settings,
    # matching the original post-setup destination without sending HOME.
    setup_done_listener = decoded / "smali/aqe.smali"
    replace_once(
        setup_done_listener,
        "    invoke-virtual {v0}, Lapy;->finish()V",
        "    check-cast v0, Lcom/google/android/apps/inputmethod/pinyin/firstrun/"
        "PinyinFirstRunActivity;\n\n"
        "    invoke-virtual {v0}, Lcom/google/android/apps/inputmethod/pinyin/"
        "firstrun/PinyinFirstRunActivity;->completeGuide()V",
    )

    # The left list scrolls correctly, but its original starting SoftKey is
    # selected on release. Detect actual pointer displacement directly in the
    # list (without GestureDetector heuristics) and replace UP with CANCEL.
    scroll_holder = decoded / "smali/awo.smali"
    replace_once(
        scroll_holder,
        ".field private d:I\n",
        ".field private d:I\n\n"
        ".field private compatDownScrollY:I\n\n"
        ".field private compatMoved:Z\n",
    )
    old_touch = """.method public onTouchEvent(Landroid/view/MotionEvent;)Z
    .locals 3

    .prologue
    .line 14
    invoke-super {p0, p1}, Landroid/widget/ScrollView;->onTouchEvent(Landroid/view/MotionEvent;)Z

    move-result v0

    .line 15
    iget-object v1, p0, Lawo;->a:Landroid/view/GestureDetector;

    invoke-virtual {v1, p1}, Landroid/view/GestureDetector;->onTouchEvent(Landroid/view/MotionEvent;)Z

    .line 16
    invoke-virtual {p1}, Landroid/view/MotionEvent;->getActionMasked()I

    move-result v1

    const/4 v2, 0x1

    if-ne v1, v2, :cond_0

    iget-object v1, p0, Lawo;->a:Lawp;

    iget-boolean v1, v1, Lawp;->a:Z

    if-eqz v1, :cond_0

    .line 17
    const/4 v1, 0x3

    invoke-virtual {p1, v1}, Landroid/view/MotionEvent;->setAction(I)V

    .line 18
    :cond_0
    return v0
.end method"""
    new_touch = """.method public dispatchTouchEvent(Landroid/view/MotionEvent;)Z
    .locals 4

    invoke-virtual {p1}, Landroid/view/MotionEvent;->getActionMasked()I

    move-result v1

    if-nez v1, :dispatch

    invoke-virtual {p0}, Lawo;->getScrollY()I

    move-result v2

    iput v2, p0, Lawo;->compatDownScrollY:I

    const/4 v2, 0x0

    iput-boolean v2, p0, Lawo;->compatMoved:Z

    invoke-static {}, Lcom/google/android/inputmethod/pinyin/ScrollTouchCompat;->reset()V

    :dispatch
    invoke-super {p0, p1}, Landroid/widget/ScrollView;->dispatchTouchEvent(Landroid/view/MotionEvent;)Z

    move-result v0

    const/4 v2, 0x2

    if-ne v1, v2, :done

    iget-boolean v2, p0, Lawo;->compatMoved:Z

    if-nez v2, :done

    invoke-virtual {p0}, Lawo;->getScrollY()I

    move-result v2

    iget v3, p0, Lawo;->compatDownScrollY:I

    if-ne v2, v3, :mark_moved

    goto :done

    :mark_moved
    const/4 v2, 0x1

    iput-boolean v2, p0, Lawo;->compatMoved:Z

    invoke-static {}, Lcom/google/android/inputmethod/pinyin/ScrollTouchCompat;->markScrolling()V

    :done
    return v0
.end method

.method public onTouchEvent(Landroid/view/MotionEvent;)Z
    .locals 1

    invoke-super {p0, p1}, Landroid/widget/ScrollView;->onTouchEvent(Landroid/view/MotionEvent;)Z

    move-result v0

    return v0
.end method"""
    replace_once(scroll_holder, old_touch, new_touch)

    # Keep pageable holders' original order: the pager must see ACTION_UP before
    # the click-cancellation helper mutates it. v5 reversed this order and made
    # every genuine page swipe look like ACTION_CANCEL, forcing users to drag
    # beyond half a page before the page could change.
    #
    # Android now gives the pageable holder a transformed MotionEvent copy.
    # Mutating that copy to CANCEL breaks the pager's own touch stream when the
    # pointer leaves its bounds. Keep the event intact and explicitly bridge the
    # confirmed paging state to SoftKeyboardView instead.
    pageable_touch = decoded / "smali/aws.smali"
    replace_once(
        pageable_touch,
        "    .line 13\n"
        "    invoke-virtual {p1, v2}, Landroid/view/MotionEvent;->setAction(I)V\n\n"
        "    goto :goto_0\n\n"
        "    .line 14\n",
        "    .line 13\n"
        "    invoke-static {}, Lcom/google/android/inputmethod/pinyin/"
        "ScrollTouchCompat;->markScrolling()V\n\n"
        "    goto :goto_0\n\n"
        "    .line 14\n",
    )
    replace_once(
        pageable_touch,
        "    .line 17\n"
        "    invoke-virtual {p1, v2}, Landroid/view/MotionEvent;->setAction(I)V\n\n"
        "    goto :goto_0\n\n"
        "    .line 5\n",
        "    .line 17\n"
        "    invoke-static {}, Lcom/google/android/inputmethod/pinyin/"
        "ScrollTouchCompat;->markScrolling()V\n\n"
        "    goto :goto_0\n\n"
        "    .line 5\n",
    )

    # V34: lk's legacy 25dp check compares UP against a final internal pointer
    # baseline and is always zero on current Android, making its fling branch
    # unreachable despite high VelocityTracker values. Only for the full
    # symbol/emoji subclass, rely on the existing dragging gate plus the system
    # minimum fling velocity, as RecyclerView/ViewPager2 does. Every other lk
    # user retains the original distance + velocity double gate.
    four_directional_pager = decoded / "smali/lk.smali"
    replace_once(
        four_directional_pager,
        "    iget v6, p0, Llk;->n:I\n\n"
        "    if-le v0, v6, :cond_f\n\n"
        "    invoke-static {v2}, Ljava/lang/Math;->abs(I)I",
        "    iget v6, p0, Llk;->n:I\n\n"
        "    instance-of v7, p0, Lcom/google/android/apps/inputmethod/libs/framework/"
        "keyboard/widget/PageableRecentSubCategorySoftKeyListHolderView;\n\n"
        "    if-nez v7, :compat_check_fling_velocity\n\n"
        "    if-le v0, v6, :cond_f\n\n"
        "    :compat_check_fling_velocity\n"
        "    invoke-static {v2}, Ljava/lang/Math;->abs(I)I",
    )

    # The legacy non-fling settle rule requires half-page displacement. Runtime
    # evidence separates accidental sub-12.5% motion from intentional short
    # swipes at 12.5%-25%. Use a symmetric 12.5% target threshold only for the
    # full symbol/emoji subclass; every other lk user retains native rounding.
    replace_once(
        four_directional_pager,
        "    .line 934\n"
        "    :cond_f\n"
        "    int-to-float v0, v1",
        "    .line 934\n"
        "    :cond_f\n"
        "    if-eqz v7, :compat_original_settle\n\n"
        "    invoke-static {p0, v1, v3}, Lcom/google/android/inputmethod/pinyin/"
        "PagerSettleTargetCompat;->choose(Landroid/view/View;IF)I\n\n"
        "    move-result v3\n\n"
        "    goto :goto_8\n\n"
        "    :compat_original_settle\n"
        "    int-to-float v0, v1",
    )

    # The same symbol/emoji/emoticon pager is still classified at 60 Hz on
    # Android 16. Reuse its native dragging and Scroller lifecycle rather than
    # a timer or a Window-wide vote: acquire when dragging is confirmed or a
    # settle starts, and release when the Scroller finishes or motion is
    # aborted. PagerFrameRateCompat gates every call to the exact subclass.
    replace_once(
        four_directional_pager,
        "    iput-boolean v0, p0, Llk;->d:Z\n\n"
        "    .line 850\n",
        "    iput-boolean v0, p0, Llk;->d:Z\n\n"
        "    invoke-static {p0, v0}, Lcom/google/android/inputmethod/pinyin/"
        "PagerFrameRateCompat;->requestForMotion(Landroid/view/View;Z)V\n\n"
        "    .line 850\n",
    )
    replace_once(
        four_directional_pager,
        "    invoke-virtual/range {v0 .. v5}, Landroid/widget/Scroller;->startScroll(IIIII)V\n\n"
        "    .line 213\n",
        "    invoke-virtual/range {v0 .. v5}, Landroid/widget/Scroller;->startScroll(IIIII)V\n\n"
        "    const/4 v0, 0x1\n\n"
        "    invoke-static {p0, v0}, Lcom/google/android/inputmethod/pinyin/"
        "PagerFrameRateCompat;->requestForMotion(Landroid/view/View;Z)V\n\n"
        "    .line 213\n",
    )
    replace_once(
        four_directional_pager,
        "    .line 748\n"
        "    :cond_6\n"
        "    return-void\n"
        ".end method\n\n"
        ".method private final d(I)V",
        "    .line 748\n"
        "    :cond_6\n"
        "    const/4 v0, 0x0\n\n"
        "    invoke-static {p0, v0}, Lcom/google/android/inputmethod/pinyin/"
        "PagerFrameRateCompat;->requestForMotion(Landroid/view/View;Z)V\n\n"
        "    return-void\n"
        ".end method\n\n"
        ".method private final d(I)V",
    )
    replace_once(
        four_directional_pager,
        "    invoke-virtual {v0}, Landroid/widget/Scroller;->abortAnimation()V\n\n"
        "    .line 865\n"
        "    iput-boolean v4, p0, Llk;->c:Z",
        "    invoke-virtual {v0}, Landroid/widget/Scroller;->abortAnimation()V\n\n"
        "    invoke-static {p0, v4}, Lcom/google/android/inputmethod/pinyin/"
        "PagerFrameRateCompat;->requestForMotion(Landroid/view/View;Z)V\n\n"
        "    .line 865\n"
        "    iput-boolean v4, p0, Llk;->c:Z",
    )

    pageable_soft_keys = decoded / (
        "smali/com/google/android/apps/inputmethod/libs/framework/keyboard/widget/"
        "PageableSoftKeyListHolderView.smali"
    )
    replace_once(
        pageable_soft_keys,
        "    .line 104\n"
        "    iget-boolean v0, p0, Lcom/google/android/apps/inputmethod/libs/framework/"
        "keyboard/widget/PageableSoftKeyListHolderView;->a:Z",
        "    .line 104\n"
        "    const/4 v0, 0x0\n\n"
        "    invoke-static {p0, v0}, Lcom/google/android/inputmethod/pinyin/"
        "PagerFrameRateCompat;->requestForMotion(Landroid/view/View;Z)V\n\n"
        "    iget-boolean v0, p0, Lcom/google/android/apps/inputmethod/libs/framework/"
        "keyboard/widget/PageableSoftKeyListHolderView;->a:Z",
    )
    replace_once(
        pageable_soft_keys,
        ".method protected onVisibilityChanged(Landroid/view/View;I)V\n"
        "    .locals 0",
        ".method protected onVisibilityChanged(Landroid/view/View;I)V\n"
        "    .locals 1",
    )
    replace_once(
        pageable_soft_keys,
        "    .line 108\n"
        "    if-nez p2, :cond_0",
        "    .line 108\n"
        "    if-eqz p2, :compat_visible\n\n"
        "    const/4 v0, 0x0\n\n"
        "    invoke-static {p0, v0}, Lcom/google/android/inputmethod/pinyin/"
        "PagerFrameRateCompat;->requestForMotion(Landroid/view/View;Z)V\n\n"
        "    :compat_visible\n"
        "    if-nez p2, :cond_0",
    )

    # Let the scrolling child receive each original event first. Once it has
    # crossed touch slop, cancel only the outer custom key pipeline so it does
    # not synthesize a new DOWN and break the child's touch target.
    soft_keyboard = decoded / (
        "smali/com/google/android/apps/inputmethod/libs/framework/keyboard/"
        "SoftKeyboardView.smali"
    )
    replace_once(
        soft_keyboard,
        "    .line 99\n"
        "    :cond_4\n"
        "    invoke-super {p0, p1}, Landroid/widget/FrameLayout;->dispatchTouchEvent("
        "Landroid/view/MotionEvent;)Z\n\n"
        "    .line 100",
        "    .line 99\n"
        "    :cond_4\n"
        "    invoke-super {p0, p1}, Landroid/widget/FrameLayout;->dispatchTouchEvent("
        "Landroid/view/MotionEvent;)Z\n\n"
        "    # Preserve child scrolling, then cancel only the outer key event.\n"
        "    invoke-static {p1}, Lcom/google/android/inputmethod/pinyin/"
        "ScrollTouchCompat;->cancelOuterKeyEvent(Landroid/view/MotionEvent;)V\n\n"
        "    .line 100",
    )

    # The original account-backed dictionary sync is discontinued. Never
    # construct its Google AuthHandler, even if a restored preference still
    # says that synchronization was enabled.
    account_auth_factory = decoded / "smali/aco.smali"
    replace_once(
        account_auth_factory,
        ".method public static a(Landroid/content/Context;)Lcom/google/android/apps/inputmethod/libs/dataservice/auth/AuthHandler;\n"
        "    .locals 1\n\n"
        "    .prologue\n"
        "    .line 39\n"
        "    invoke-static {p0}, Laco;->a(Landroid/content/Context;)Z\n\n"
        "    move-result v0\n\n"
        "    if-eqz v0, :cond_0\n\n"
        "    new-instance v0, Lacp;\n\n"
        "    invoke-direct {v0, p0}, Lacp;-><init>(Landroid/content/Context;)V\n\n"
        "    :goto_0\n"
        "    return-object v0\n\n"
        "    :cond_0\n"
        "    const/4 v0, 0x0\n\n"
        "    goto :goto_0\n"
        ".end method",
        ".method public static a(Landroid/content/Context;)Lcom/google/android/apps/inputmethod/libs/dataservice/auth/AuthHandler;\n"
        "    .locals 1\n\n"
        "    const/4 v0, 0x0\n\n"
        "    return-object v0\n"
        ".end method",
    )

    # AbstractDictionarySettings persists the legacy toggle. Force its resume
    # path through the disabled branch before the now-removed Preference could
    # be dereferenced, and let the native preference wrapper persist false.
    dictionary_settings_fragment = decoded / "smali/ado.smali"
    replace_once(
        dictionary_settings_fragment,
        "    invoke-virtual {v0, v5, v1}, Lamx;->a(IZ)Z\n\n"
        "    move-result v0\n\n"
        "    .line 62\n"
        "    if-eqz v0, :cond_2",
        "    invoke-virtual {v0, v5, v1}, Lamx;->a(IZ)Z\n\n"
        "    move-result v0\n\n"
        "    const/4 v0, 0x0\n\n"
        "    .line 62\n"
        "    if-eqz v0, :cond_2",
    )

    # Remove obsolete network-facing features and their settings entry points.
    replace_once(
        decoded / "res/xml/setting_other.xml",
        '    <com.google.android.apps.inputmethod.libs.framework.preference.widget.'
        'CheckBoxPreferenceWithConfirmDialog android:persistent="true" '
        'android:title="@string/setting_user_metrics_title" '
        'android:key="@string/pref_key_enable_user_metrics" '
        'android:dialogTitle="@string/setting_user_metrics_feedback_title" '
        'android:dialogMessage="@string/setting_user_metrics_feedback_message" />\n',
        "",
    )
    replace_once(
        decoded / "res/menu/menu_settings.xml",
        '    <item android:id="@id/action_send_feedback" android:orderInCategory="2" '
        'android:title="@string/setting_send_feedback_title" '
        'android:showAsAction="never" />\n',
        "",
    )
    dictionary_settings_xml = decoded / "res/xml/setting_dictionary.xml"

    # The original Google-account dictionary sync service is no longer usable
    # with this independently signed package. Leaving its controls visible can
    # re-enable the platform SyncAdapter and repeatedly request account access.
    for obsolete_sync_preference in (
        '        <com.google.android.apps.inputmethod.libs.framework.preference.widget.'
        'AutoSyncedCheckBoxPreference android:persistent="true" '
        'android:title="@string/setting_sync_enabled_title" '
        'android:key="@string/pref_key_enable_sync_user_dictionary" />\n',
        '        <Preference android:persistent="false" '
        'android:title="@string/setting_sync_now_title" '
        'android:key="@string/setting_sync_now_key" '
        'android:dependency="@string/pref_key_enable_sync_user_dictionary" />\n',
    ):
        replace_once(dictionary_settings_xml, obsolete_sync_preference, "")

    replace_once(
        dictionary_settings_xml,
        '    <PreferenceCategory android:title="@string/setting_update_category_title">\n'
        '        <com.google.android.apps.inputmethod.libs.framework.preference.widget.'
        'AutoSyncedCheckBoxPreference android:persistent="true" '
        'android:title="@string/setting_update_enabled_title" '
        'android:key="@string/pref_key_enable_dictionary_update" />\n'
        '        <CheckBoxPreference android:persistent="true" '
        'android:title="@string/setting_update_notify_enabled_title" '
        'android:key="@string/pref_key_enable_notify_dictionary_update" '
        'android:dependency="@string/pref_key_enable_dictionary_update" />\n'
        '    </PreferenceCategory>\n',
        "",
    )

    # User-selected local SAF exports survive clear-data/uninstall. Backup and
    # the integrated import list share one persisted tree URI; configuration
    # remains outside the preferences registered with BackupAgent.
    # The Rime synchronization group sits on the same page. That page is no
    # longer routed to, but it is kept intact, so its status entry still has to
    # stay visible before the synchronization directory is configured.
    replace_once(
        dictionary_settings_xml,
        '        <Preference android:persistent="false" '
        'android:title="@string/setting_import_user_dictionary_title" '
        'android:key="@string/setting_import_user_dictionary_key" />\n'
        '        <Preference android:persistent="false" '
        'android:title="@string/setting_export_user_dictionary_title" '
        'android:key="@string/setting_export_user_dictionary_key" />',
        '        <Preference android:persistent="false" '
        'android:title="@string/dictionary_current_status_title" '
        'android:key="dictionary_current_status" '
        'android:summary="@string/dictionary_current_status_summary" />\n'
        '        <CheckBoxPreference android:persistent="false" '
        'android:title="@string/dictionary_auto_backup_title" '
        'android:key="dictionary_auto_backup_enabled" '
        'android:summary="@string/dictionary_auto_backup_privacy_summary" />\n'
        '        <Preference android:persistent="false" '
        'android:title="@string/dictionary_auto_backup_location_title" '
        'android:key="dictionary_auto_backup_location" />\n'
        '        <ListPreference android:persistent="false" '
        'android:title="@string/dictionary_auto_backup_interval_title" '
        'android:key="dictionary_auto_backup_interval_days" '
        'android:entries="@array/dictionary_auto_backup_interval_entries" '
        'android:entryValues="@array/dictionary_auto_backup_interval_values" />\n'
        '        <ListPreference android:persistent="false" '
        'android:title="@string/dictionary_auto_backup_retention_title" '
        'android:key="dictionary_auto_backup_retention_count" '
        'android:entries="@array/dictionary_auto_backup_retention_entries" '
        'android:entryValues="@array/dictionary_auto_backup_retention_values" />\n'
        '        <Preference android:persistent="false" '
        'android:title="@string/dictionary_auto_backup_now_title" '
        'android:key="dictionary_auto_backup_now" />\n'
        '        <Preference android:persistent="false" '
        'android:title="@string/dictionary_auto_backup_import_title" '
        'android:key="dictionary_auto_backup_import" />\n'
        '        <Preference android:persistent="false" '
        'android:title="@string/rime_sync_status_title" '
        'android:key="rime_sync_current_status" '
        'android:summary="@string/rime_sync_status_unconfigured" />\n'
        '        <CheckBoxPreference android:persistent="false" '
        'android:title="@string/rime_sync_auto_title" '
        'android:key="rime_sync_auto_enabled" '
        'android:summary="@string/rime_sync_auto_prerequisite" />\n'
        '        <ListPreference android:persistent="false" '
        'android:title="@string/rime_sync_auto_interval_title" '
        'android:key="rime_sync_auto_interval_hours" '
        'android:entries="@array/rime_sync_auto_interval_entries" '
        'android:entryValues="@array/rime_sync_auto_interval_values" '
        'android:defaultValue="24" />\n'
        '        <Preference android:persistent="false" '
        'android:title="@string/rime_sync_root_title" '
        'android:key="rime_sync_root" />\n'
        '        <Preference android:persistent="false" '
        'android:title="@string/rime_sync_device_title" '
        'android:key="rime_sync_device" />\n'
        '        <Preference android:persistent="false" '
        'android:title="@string/rime_sync_snapshot_title" '
        'android:key="rime_sync_snapshot_file" />\n'
        '        <Preference android:persistent="false" '
        'android:title="@string/rime_sync_now_title" '
        'android:key="rime_sync_now" '
        'android:summary="@string/rime_sync_now_summary" />\n'
        '        <Preference android:persistent="false" '
        'android:title="@string/rime_sync_reset_title" '
        'android:key="rime_sync_reset" '
        'android:summary="@string/rime_sync_reset_summary" />',
    )

    # Restored setup flags are installation-local. Keeping HAD_FIRST_RUN or
    # USER_SELECTED_KEYBOARD from an uninstalled copy can skip or replay parts
    # of setup and bypass the original four-layout dashboard.
    backup_agent = decoded / (
        "smali/com/google/android/apps/inputmethod/libs/framework/core/BackupAgent.smali"
    )
    replace_once(
        backup_agent,
        "    invoke-super {p0, p1, p2, p3}, Landroid/app/backup/BackupAgentHelper;"
        "->onRestore(Landroid/app/backup/BackupDataInput;ILandroid/os/ParcelFileDescriptor;)V\n\n"
        "    .line 8",
        "    invoke-super {p0, p1, p2, p3}, Landroid/app/backup/BackupAgentHelper;"
        "->onRestore(Landroid/app/backup/BackupDataInput;ILandroid/os/ParcelFileDescriptor;)V\n\n"
        "    invoke-static {p0}, Lcom/google/android/inputmethod/pinyin/firstrun/"
        "FirstRunStateCompat;->clearRestoredSetupState(Landroid/content/Context;)V\n\n"
        "    .line 8",
    )

    # PinyinApp's Laym instance registers Clearcut/Primes processors, daily
    # pings and keyboard event collectors. Without it, IMetrics remains usable
    # internally but no upload processors are attached.
    replace_once(
        decoded / "smali/com/google/android/apps/inputmethod/pinyin/PinyinApp.smali",
        "    .line 16\n"
        "    :cond_1\n"
        "    iget-object v0, p0, Lcom/google/android/apps/inputmethod/pinyin/"
        "PinyinApp;->a:Laym;\n\n"
        "    if-nez v0, :cond_2\n\n"
        "    .line 17\n"
        "    new-instance v0, Laym;\n\n"
        "    invoke-direct {v0, p0}, Laym;-><init>(Landroid/app/Application;)V\n\n"
        "    iput-object v0, p0, Lcom/google/android/apps/inputmethod/pinyin/"
        "PinyinApp;->a:Laym;\n\n"
        "    .line 18\n"
        "    :cond_2",
        "    .line 16\n"
        "    :cond_1\n"
        "    # Compatibility build: Clearcut/Primes collection is disabled.\n"
        "    .line 18\n"
        "    :cond_2",
    )

    # Remove the dead Chinese system-dictionary updater and the remaining daily
    # analytics task registration. Keep the unrelated local English model task.
    pinyin_ime = decoded / "smali/com/google/android/inputmethod/pinyin/PinyinIME.smali"
    replace_once(
        pinyin_ime,
        ".class public Lcom/google/android/inputmethod/pinyin/PinyinIME;\n"
        ".super Labp;\n"
        ".source \"PG\"",
        ".class public Lcom/google/android/inputmethod/pinyin/PinyinIME;\n"
        ".super Labp;\n"
        ".source \"PG\"\n\n"
        "# interfaces\n"
        ".implements Lcom/google/android/inputmethod/pinyin/headerplatform/"
        "HeaderPlatformOwner;",
    )
    replace_once(
        pinyin_ime,
        ".field public a:Ljava/lang/Runnable;",
        ".field public a:Ljava/lang/Runnable;\n\n"
        ".field private headerPlatformController:Lcom/google/android/inputmethod/pinyin/"
        "headerplatform/HeaderPlatformController;",
    )
    replace_once(
        pinyin_ime,
        ".method public onDestroy()V",
        ".method public getHeaderPlatformController()Lcom/google/android/inputmethod/"
        "pinyin/headerplatform/HeaderPlatformController;\n"
        "    .locals 2\n\n"
        "    iget-object v0, p0, Lcom/google/android/inputmethod/pinyin/PinyinIME;"
        "->headerPlatformController:Lcom/google/android/inputmethod/pinyin/"
        "headerplatform/HeaderPlatformController;\n\n"
        "    if-nez v0, :header_platform_ready\n\n"
        "    new-instance v0, Lcom/google/android/inputmethod/pinyin/headerplatform/"
        "HeaderPlatformController;\n\n"
        "    invoke-direct {v0}, Lcom/google/android/inputmethod/pinyin/headerplatform/"
        "HeaderPlatformController;-><init>()V\n\n"
        "    new-instance v1, Lcom/google/android/inputmethod/pinyin/headerplatform/"
        "InlineAutofillHeaderModule;\n\n"
        "    invoke-direct {v1}, Lcom/google/android/inputmethod/pinyin/headerplatform/"
        "InlineAutofillHeaderModule;-><init>()V\n\n"
        "    invoke-virtual {v0, v1}, Lcom/google/android/inputmethod/pinyin/"
        "headerplatform/HeaderPlatformController;->register("
        "Lcom/google/android/inputmethod/pinyin/headerplatform/HeaderModule;)V\n\n"
        "    new-instance v1, Lcom/google/android/inputmethod/pinyin/headerplatform/"
        "ClipboardHeaderModule;\n\n"
        "    invoke-direct {v1}, Lcom/google/android/inputmethod/pinyin/headerplatform/"
        "ClipboardHeaderModule;-><init>()V\n\n"
        "    invoke-virtual {v0, v1}, Lcom/google/android/inputmethod/pinyin/"
        "headerplatform/HeaderPlatformController;->register("
        "Lcom/google/android/inputmethod/pinyin/headerplatform/HeaderModule;)V\n\n"
        "    invoke-virtual {v0}, Lcom/google/android/inputmethod/pinyin/headerplatform/"
        "HeaderPlatformController;->initialize()V\n\n"
        "    iput-object v0, p0, Lcom/google/android/inputmethod/pinyin/PinyinIME;"
        "->headerPlatformController:Lcom/google/android/inputmethod/pinyin/"
        "headerplatform/HeaderPlatformController;\n\n"
        "    :header_platform_ready\n"
        "    return-object v0\n"
        ".end method\n\n"
        ".method public onDestroy()V",
    )
    replace_once(
        pinyin_ime,
        "    .line 5\n"
        "    invoke-static {p0}, Lamo;->a(Landroid/content/Context;)Lamo;\n\n"
        "    move-result-object v0\n\n"
        "    const-string v1, \"new_words_update\"\n\n"
        "    new-instance v2, Lcom/google/android/apps/inputmethod/libs/hmm/sync/"
        "NewWordsUpdateTaskFactory;\n\n"
        "    const-string v3, \"https://tools.google.com/service/update?as=pinyinsysdict\"\n\n"
        "    .line 6\n"
        "    invoke-static {p0}, Lbdt;->a(Landroid/content/Context;)Lbdt;\n\n"
        "    move-result-object v4\n\n"
        "    .line 7\n"
        "    invoke-virtual {p0}, Lcom/google/android/inputmethod/pinyin/PinyinIME;"
        "->getResources()Landroid/content/res/Resources;\n\n"
        "    move-result-object v5\n\n"
        "    const v6, 0x7f110252\n\n"
        "    invoke-virtual {v5, v6}, Landroid/content/res/Resources;"
        "->getString(I)Ljava/lang/String;\n\n"
        "    move-result-object v5\n\n"
        "    invoke-direct {v2, p0, v3, v4, v5}, Lcom/google/android/apps/inputmethod/"
        "libs/hmm/sync/NewWordsUpdateTaskFactory;-><init>(Landroid/content/Context;"
        "Ljava/lang/String;Lcom/google/android/apps/inputmethod/libs/hmm/"
        "AbstractHmmEngineFactory;Ljava/lang/String;)V\n\n"
        "    .line 8\n"
        "    invoke-virtual {v0, v1, v2}, Lamo;->a(Ljava/lang/String;"
        "Lcom/google/android/apps/inputmethod/libs/framework/core/"
        "PeriodicalTaskFactory;)V\n\n",
        "",
    )
    replace_once(
        pinyin_ime,
        "    .line 11\n"
        "    invoke-virtual {p0}, Landroid/content/Context;->getResources()"
        "Landroid/content/res/Resources;\n\n"
        "    move-result-object v0\n\n"
        "    const v1, 0x7f0b000b\n\n"
        "    invoke-virtual {v0, v1}, Landroid/content/res/Resources;->getBoolean(I)Z\n\n"
        "    move-result v0\n\n"
        "    if-eqz v0, :cond_0\n\n"
        "    .line 12\n"
        "    invoke-static {p0}, Lamo;->a(Landroid/content/Context;)Lamo;\n\n"
        "    move-result-object v0\n\n"
        "    const-string v1, \"daily_ping_task\"\n\n"
        "    new-instance v2, Lazm;\n\n"
        "    invoke-direct {v2}, Lazm;-><init>()V\n\n"
        "    invoke-virtual {v0, v1, v2}, Lamo;->a(Ljava/lang/String;"
        "Lcom/google/android/apps/inputmethod/libs/framework/core/"
        "PeriodicalTaskFactory;)V\n\n"
        "    .line 13\n"
        "    :cond_0",
        "    .line 13\n"
        "    :cond_0",
    )

    # Queue a due local export after Pinyin has submitted/completed both Chinese
    # and English save paths. The helper is a no-op unless explicitly enabled.
    replace_once(
        pinyin_ime,
        "    .line 22\n"
        "    invoke-static {p0}, Lagb;->a(Landroid/content/Context;)Lagb;\n\n"
        "    move-result-object v0\n\n"
        "    invoke-static {p0, v0}, Lcom/google/android/apps/inputmethod/libs/hmm/"
        "SaveDictionaryTask;->saveDictionaryNow(Landroid/content/Context;"
        "Lcom/google/android/apps/inputmethod/libs/hmm/AbstractHmmEngineFactory;)V\n\n"
        "    .line 23",
        "    .line 22\n"
        "    invoke-static {p0}, Lagb;->a(Landroid/content/Context;)Lagb;\n\n"
        "    move-result-object v0\n\n"
        "    invoke-static {p0, v0}, Lcom/google/android/apps/inputmethod/libs/hmm/"
        "SaveDictionaryTask;->saveDictionaryNow(Landroid/content/Context;"
        "Lcom/google/android/apps/inputmethod/libs/hmm/AbstractHmmEngineFactory;)V\n\n"
        "    const/4 v0, 0x0\n\n"
        "    invoke-static {p0, v0}, Lcom/google/android/inputmethod/pinyin/"
        "DictionaryAutoBackupCompat;->request(Landroid/content/Context;Z)V\n\n"
        "    invoke-static {p0}, Lcom/google/android/inputmethod/pinyin/dictsafety/"
        "DictionarySafetyGuard;->request(Landroid/content/Context;)V\n\n"
        "    .line 23",
    )
    # Android 11+ asks the IME for a bounded Inline Autofill presentation
    # contract. Keep API 30 types behind SDK guards so API 17-29 never load the
    # helper, and invalidate the protocol generation whenever an input view is
    # started, finished, or the service is destroyed.
    replace_once(
        pinyin_ime,
        ".method public onDestroy()V\n    .locals 0",
        ".method public onDestroy()V\n    .locals 2",
    )
    replace_once(
        pinyin_ime,
        "    .prologue\n"
        "    .line 14\n"
        "    invoke-direct {p0}, Lcom/google/android/inputmethod/pinyin/PinyinIME;->h()V",
        "    .prologue\n"
        "    iget-object v0, p0, Lcom/google/android/inputmethod/pinyin/PinyinIME;"
        "->headerPlatformController:Lcom/google/android/inputmethod/pinyin/"
        "headerplatform/HeaderPlatformController;\n\n"
        "    if-eqz v0, :header_platform_destroy_done\n\n"
        "    invoke-virtual {v0}, Lcom/google/android/inputmethod/pinyin/headerplatform/"
        "HeaderPlatformController;->destroy()V\n\n"
        "    :header_platform_destroy_done\n"
        "    sget v0, Landroid/os/Build$VERSION;->SDK_INT:I\n\n"
        "    const/16 v1, 0x1e\n\n"
        "    if-lt v0, v1, :inline_autofill_destroy_done\n\n"
        "    invoke-static {}, Lcom/google/android/inputmethod/pinyin/"
        "InlineAutofillCompat;->clear()V\n\n"
        "    :inline_autofill_destroy_done\n"
        "    .line 14\n"
        "    invoke-direct {p0}, Lcom/google/android/inputmethod/pinyin/PinyinIME;->h()V",
    )
    replace_once(
        pinyin_ime,
        "    invoke-virtual {v0, v5, v3, v3}, Lamx;->a(IIZ)V\n\n"
        "    goto :goto_0\n.end method\n",
        "    invoke-virtual {v0, v5, v3, v3}, Lamx;->a(IIZ)V\n\n"
        "    goto :goto_0\n.end method\n\n"
        ".method public onStartInput(Landroid/view/inputmethod/EditorInfo;Z)V\n"
        "    .locals 2\n\n"
        "    invoke-static {p1}, Lcom/google/android/inputmethod/pinyin/"
        "PasswordBodyView;->setEditorInfo(Landroid/view/inputmethod/EditorInfo;)V\n\n"
        "    invoke-super {p0, p1, p2}, Labp;->onStartInput("
        "Landroid/view/inputmethod/EditorInfo;Z)V\n\n"
        "    invoke-virtual {p0}, Lcom/google/android/inputmethod/pinyin/PinyinIME;"
        "->getHeaderPlatformController()Lcom/google/android/inputmethod/pinyin/"
        "headerplatform/HeaderPlatformController;\n\n"
        "    move-result-object v0\n\n"
        "    invoke-static {p1}, Lcom/google/android/inputmethod/pinyin/headerplatform/"
        "HeaderEditorContext;->from(Landroid/view/inputmethod/EditorInfo;)"
        "Lcom/google/android/inputmethod/pinyin/headerplatform/HeaderEditorContext;\n\n"
        "    move-result-object v1\n\n"
        "    invoke-virtual {v0, v1}, Lcom/google/android/inputmethod/pinyin/"
        "headerplatform/HeaderPlatformController;->startInput("
        "Lcom/google/android/inputmethod/pinyin/headerplatform/HeaderEditorContext;)J\n\n"
        "    sget v0, Landroid/os/Build$VERSION;->SDK_INT:I\n\n"
        "    const/16 v1, 0x1e\n\n"
        "    if-lt v0, v1, :inline_autofill_input_started\n\n"
        "    invoke-static {}, Lcom/google/android/inputmethod/pinyin/"
        "InlineAutofillCompat;->startInputSession()V\n\n"
        "    :inline_autofill_input_started\n"
        "    return-void\n"
        ".end method\n\n"
        ".method public onFinishInput()V\n"
        "    .locals 2\n\n"
        "    const/4 v0, 0x0\n\n"
        "    invoke-static {v0}, Lcom/google/android/inputmethod/pinyin/"
        "PasswordBodyView;->setEditorInfo(Landroid/view/inputmethod/EditorInfo;)V\n\n"
        "    sget v0, Landroid/os/Build$VERSION;->SDK_INT:I\n\n"
        "    const/16 v1, 0x1e\n\n"
        "    if-lt v0, v1, :inline_autofill_input_finished\n\n"
        "    invoke-static {}, Lcom/google/android/inputmethod/pinyin/"
        "InlineAutofillCompat;->clear()V\n\n"
        "    :inline_autofill_input_finished\n"
        "    iget-object v0, p0, Lcom/google/android/inputmethod/pinyin/PinyinIME;"
        "->headerPlatformController:Lcom/google/android/inputmethod/pinyin/"
        "headerplatform/HeaderPlatformController;\n\n"
        "    if-eqz v0, :header_platform_input_finished\n\n"
        "    invoke-virtual {v0}, Lcom/google/android/inputmethod/pinyin/headerplatform/"
        "HeaderPlatformController;->finishInput()V\n\n"
        "    :header_platform_input_finished\n"
        "    invoke-super {p0}, Labp;->onFinishInput()V\n\n"
        "    return-void\n"
        ".end method\n\n"
        ".method public onWindowHidden()V\n"
        "    .locals 0\n\n"
        "    # Hiding the IME window does not end the editor session. Preserve\n"
        "    # prepared Inline Surfaces; the Header host owns attach/detach cleanup.\n"
        "    invoke-super {p0}, Labp;->onWindowHidden()V\n\n"
        "    return-void\n"
        ".end method\n\n"
        ".method public onCreateInlineSuggestionsRequest(Landroid/os/Bundle;)"
        "Landroid/view/inputmethod/InlineSuggestionsRequest;\n"
        "    .locals 2\n\n"
        "    sget v0, Landroid/os/Build$VERSION;->SDK_INT:I\n\n"
        "    const/16 v1, 0x1e\n\n"
        "    if-ge v0, v1, :inline_autofill_request_supported\n\n"
        "    const/4 v0, 0x0\n\n"
        "    return-object v0\n\n"
        "    :inline_autofill_request_supported\n"
        "    invoke-static {p0, p1}, Lcom/google/android/inputmethod/pinyin/"
        "InlineAutofillCompat;->createRequest(Landroid/content/Context;Landroid/os/Bundle;)"
        "Landroid/view/inputmethod/InlineSuggestionsRequest;\n\n"
        "    move-result-object v0\n\n"
        "    return-object v0\n"
        ".end method\n\n"
        ".method public onInlineSuggestionsResponse("
        "Landroid/view/inputmethod/InlineSuggestionsResponse;)Z\n"
        "    .locals 2\n\n"
        "    sget v0, Landroid/os/Build$VERSION;->SDK_INT:I\n\n"
        "    const/16 v1, 0x1e\n\n"
        "    if-ge v0, v1, :inline_autofill_response_supported\n\n"
        "    const/4 v0, 0x0\n\n"
        "    return v0\n\n"
        "    :inline_autofill_response_supported\n"
        "    invoke-static {p0, p1}, Lcom/google/android/inputmethod/pinyin/"
        "InlineAutofillCompat;->handleResponse(Landroid/content/Context;"
        "Landroid/view/inputmethod/InlineSuggestionsResponse;)Z\n\n"
        "    move-result v0\n\n"
        "    return v0\n"
        ".end method\n",
    )

    replace_once(
        pinyin_ime,
        "    .line 32\n"
        "    invoke-static {p0}, Lagb;->a(Landroid/content/Context;)Lagb;\n\n"
        "    move-result-object v0\n\n"
        "    invoke-static {p0, v0}, Lcom/google/android/apps/inputmethod/libs/hmm/"
        "SaveDictionaryTask;->launchTaskIfNeeded(Landroid/content/Context;"
        "Lcom/google/android/apps/inputmethod/libs/hmm/AbstractHmmEngineFactory;)V\n\n"
        "    .line 33",
        "    .line 32\n"
        "    invoke-static {p0}, Lagb;->a(Landroid/content/Context;)Lagb;\n\n"
        "    move-result-object v0\n\n"
        "    invoke-static {p0, v0}, Lcom/google/android/apps/inputmethod/libs/hmm/"
        "SaveDictionaryTask;->launchTaskIfNeeded(Landroid/content/Context;"
        "Lcom/google/android/apps/inputmethod/libs/hmm/AbstractHmmEngineFactory;)V\n\n"
        "    const/4 v0, 0x0\n\n"
        "    invoke-static {p0, v0}, Lcom/google/android/inputmethod/pinyin/"
        "DictionaryAutoBackupCompat;->request(Landroid/content/Context;Z)V\n\n"
        "    invoke-static {p0}, Lcom/google/android/inputmethod/pinyin/dictsafety/"
        "DictionarySafetyGuard;->request(Landroid/content/Context;)V\n\n"
        "    .line 33",
    )

    # Remove the dictionary-update permission feature registration.
    replace_once(
        decoded / "smali/com/google/android/apps/inputmethod/pinyin/PinyinApp.smali",
        "    .line 8\n"
        "    const v1, 0x7f110252\n\n"
        "    const v2, 0x7f1103ad\n\n"
        "    new-array v3, v7, [Ljava/lang/String;\n\n"
        "    const-string v4, \"android.permission.INTERNET\"\n\n"
        "    aput-object v4, v3, v5\n\n"
        "    const-string v4, \"android.permission.ACCESS_NETWORK_STATE\"\n\n"
        "    aput-object v4, v3, v6\n\n"
        "    invoke-virtual {v0, v1, v2, v3}, Lcom/google/android/apps/inputmethod/"
        "libs/framework/core/FeaturePermissionsManager;->a(II[Ljava/lang/String;)V\n\n",
        "",
    )

    from native_dictionary_refresh import patch_native_dictionary_refresh
    patch_native_dictionary_refresh(decoded, replace_once)

    # Recover interrupted dictionary rotations before enrollment. If native
    # loading fails, retry once with the previous known-good rolling backup.
    engine_factory = decoded / (
        "smali/com/google/android/apps/inputmethod/libs/hmm/"
        "AbstractHmmEngineFactory.smali"
    )
    replace_once(
        engine_factory,
        ".method public final enrollMutableDictionary(Landroid/content/Context;"
        "Ljava/lang/String;II)V\n"
        "    .locals 10\n\n"
        "    .prologue\n"
        "    .line 289\n"
        "    invoke-virtual {p0}, Lcom/google/android/apps/inputmethod/libs/hmm/"
        "AbstractHmmEngineFactory;->getDataManager()Lcom/google/android/apps/"
        "inputmethod/libs/hmm/DataManager;",
        ".method public final enrollMutableDictionary(Landroid/content/Context;"
        "Ljava/lang/String;II)V\n"
        "    .locals 10\n\n"
        "    .prologue\n"
        "    invoke-static {p1, p2}, Lcom/google/android/inputmethod/pinyin/"
        "DictionaryRecoveryCompat;->prepareForLoad(Landroid/content/Context;"
        "Ljava/lang/String;)V\n\n"
        "    .line 289\n"
        "    invoke-virtual {p0}, Lcom/google/android/apps/inputmethod/libs/hmm/"
        "AbstractHmmEngineFactory;->getDataManager()Lcom/google/android/apps/"
        "inputmethod/libs/hmm/DataManager;",
    )
    replace_once(
        engine_factory,
        "    .line 299\n"
        "    :try_start_4\n"
        "    invoke-virtual {v7}, Ljava/io/FileInputStream;->close()V\n"
        "    :try_end_4\n"
        "    .catch Ljava/io/IOException; {:try_start_4 .. :try_end_4} :catch_0\n\n"
        "    .line 303\n"
        "    :cond_2",
        "    .line 299\n"
        "    :try_start_4\n"
        "    invoke-virtual {v7}, Ljava/io/FileInputStream;->close()V\n"
        "    :try_end_4\n"
        "    .catch Ljava/io/IOException; {:try_start_4 .. :try_end_4} :catch_0\n\n"
        "    invoke-static {p1, p2}, Lcom/google/android/inputmethod/pinyin/"
        "DictionaryRecoveryCompat;->recoverAfterLoadFailure(Landroid/content/"
        "Context;Ljava/lang/String;)Z\n\n"
        "    move-result v1\n\n"
        "    if-eqz v1, :cond_2\n\n"
        "    invoke-virtual {p0, p1, p2, p3, p4}, Lcom/google/android/apps/"
        "inputmethod/libs/hmm/AbstractHmmEngineFactory;->enrollMutableDictionary("
        "Landroid/content/Context;Ljava/lang/String;II)V\n\n"
        "    return-void\n\n"
        "    .line 303\n"
        "    :cond_2",
    )
    replace_once(
        engine_factory,
        "    :catch_0\n"
        "    move-exception v1\n\n"
        "    goto :goto_1\n"
        ".end method",
        "    :catch_0\n"
        "    move-exception v1\n\n"
        "    invoke-static {p1, p2}, Lcom/google/android/inputmethod/pinyin/"
        "DictionaryRecoveryCompat;->recoverAfterLoadFailure(Landroid/content/"
        "Context;Ljava/lang/String;)Z\n\n"
        "    move-result v1\n\n"
        "    if-eqz v1, :goto_1\n\n"
        "    invoke-virtual {p0, p1, p2, p3, p4}, Lcom/google/android/apps/"
        "inputmethod/libs/hmm/AbstractHmmEngineFactory;->enrollMutableDictionary("
        "Landroid/content/Context;Ljava/lang/String;II)V\n\n"
        "    return-void\n"
        ".end method",
    )

    # Keep one rolling backup after a successful atomic file rotation instead
    # of immediately deleting the only previous known-good dictionary.
    dictionary_accessor = decoded / (
        "smali/com/google/android/apps/inputmethod/libs/hmm/DictionaryAccessor.smali"
    )
    replace_once(
        dictionary_accessor,
        "    .line 102\n"
        "    :cond_8\n"
        "    :try_start_3\n"
        "    invoke-virtual {v4}, Ljava/io/File;->delete()Z\n\n"
        "    move-result v0\n\n"
        "    if-nez v0, :cond_9\n\n"
        "    .line 103\n"
        "    const-string v0, \"error deleting file: %s\"\n\n"
        "    const/4 v5, 0x1\n\n"
        "    new-array v5, v5, [Ljava/lang/Object;\n\n"
        "    const/4 v6, 0x0\n\n"
        "    invoke-virtual {v4}, Ljava/io/File;->getAbsolutePath()Ljava/lang/String;\n\n"
        "    move-result-object v7\n\n"
        "    aput-object v7, v5, v6\n\n"
        "    invoke-static {v0, v5}, Lalg;->b(Ljava/lang/String;[Ljava/lang/Object;)V\n"
        "    :try_end_3\n"
        "    .catchall {:try_start_3 .. :try_end_3} :catchall_0\n\n"
        "    .line 104\n"
        "    :cond_9",
        "    .line 102\n"
        "    :cond_8\n"
        "    :try_start_3\n"
        "    # Compatibility build: retain the previous known-good dictionary as _bak.\n"
        "    invoke-virtual {v4}, Ljava/io/File;->exists()Z\n\n"
        "    move-result v0\n"
        "    :try_end_3\n"
        "    .catchall {:try_start_3 .. :try_end_3} :catchall_0\n\n"
        "    .line 104\n"
        "    :cond_9",
    )

    # Serialize scheduled and lifecycle-forced saves so separate task instances
    # cannot rotate the same main/_bak/_tmp paths concurrently. Current Gboard
    # likewise uses one class-wide monitor around its save runnable.
    save_dictionary_task = decoded / (
        "smali/com/google/android/apps/inputmethod/libs/hmm/SaveDictionaryTask.smali"
    )
    replace_once(
        save_dictionary_task,
        ".field public static sRunningTasks:Ljava/util/Set;\n"
        "    .annotation system Ldalvik/annotation/Signature;\n"
        "        value = {\n"
        "            \"Ljava/util/Set\",\n"
        "            \"<\",\n"
        "            \"Lcom/google/android/apps/inputmethod/libs/hmm/AbstractHmmEngineFactory;\",\n"
        "            \">;\"\n"
        "        }\n"
        "    .end annotation\n"
        ".end field",
        ".field public static sRunningTasks:Ljava/util/Set;\n"
        "    .annotation system Ldalvik/annotation/Signature;\n"
        "        value = {\n"
        "            \"Ljava/util/Set\",\n"
        "            \"<\",\n"
        "            \"Lcom/google/android/apps/inputmethod/libs/hmm/AbstractHmmEngineFactory;\",\n"
        "            \">;\"\n"
        "        }\n"
        "    .end annotation\n"
        ".end field\n\n"
        ".field public static final sSaveLock:Ljava/lang/Object;",
    )
    replace_once(
        save_dictionary_task,
        "    sput-object v0, Lcom/google/android/apps/inputmethod/libs/hmm/SaveDictionaryTask;->sRunningTasks:Ljava/util/Set;\n\n"
        "    .line 49",
        "    sput-object v0, Lcom/google/android/apps/inputmethod/libs/hmm/SaveDictionaryTask;->sRunningTasks:Ljava/util/Set;\n\n"
        "    new-instance v0, Ljava/lang/Object;\n\n"
        "    invoke-direct {v0}, Ljava/lang/Object;-><init>()V\n\n"
        "    sput-object v0, Lcom/google/android/apps/inputmethod/libs/hmm/SaveDictionaryTask;->sSaveLock:Ljava/lang/Object;\n\n"
        "    .line 49",
    )
    replace_once(
        save_dictionary_task,
        ".method saveDictionaries()V\n"
        "    .locals 4\n\n"
        "    .prologue\n"
        "    .line 7",
        ".method saveDictionaries()V\n"
        "    .locals 5\n\n"
        "    .prologue\n"
        "    sget-object v4, Lcom/google/android/apps/inputmethod/libs/hmm/SaveDictionaryTask;->sSaveLock:Ljava/lang/Object;\n\n"
        "    monitor-enter v4\n\n"
        "    :try_start_save\n"
        "    .line 7",
    )
    replace_once(
        save_dictionary_task,
        "    invoke-virtual {v0, v1, v2, v3}, Lamx;->a(Ljava/lang/String;J)V\n\n"
        "    .line 14\n"
        "    return-void\n"
        ".end method",
        "    invoke-virtual {v0, v1, v2, v3}, Lamx;->a(Ljava/lang/String;J)V\n"
        "    :try_end_save\n"
        "    .catchall {:try_start_save .. :try_end_save} :catchall_save\n\n"
        "    monitor-exit v4\n\n"
        "    .line 14\n"
        "    return-void\n\n"
        "    :catchall_save\n"
        "    move-exception v0\n\n"
        "    monitor-exit v4\n\n"
        "    throw v0\n"
        ".end method",
    )

    # A lifecycle-forced save runs synchronously and can otherwise overlap a
    # background manual/automatic exporter. Keep native accessor enumeration
    # under the same process-wide lock as dictionary rotation.
    export_task = decoded / (
        "smali/com/google/android/apps/inputmethod/libs/hmm/userdictionary/"
        "UserDictExportTask.smali"
    )
    replace_once(
        export_task,
        ".method protected varargs doInBackground([Ljava/lang/Void;)Ljava/lang/Boolean;\n"
        "    .locals 2\n\n"
        "    .prologue\n"
        "    .line 7\n"
        "    invoke-direct {p0}, Lcom/google/android/apps/inputmethod/libs/hmm/"
        "userdictionary/UserDictExportTask;->openDictionaries()"
        "[Lcom/google/android/apps/inputmethod/libs/hmm/DictionaryAccessor;\n\n"
        "    move-result-object v0\n\n"
        "    .line 8\n"
        "    invoke-direct {p0, v0}, Lcom/google/android/apps/inputmethod/libs/hmm/"
        "userdictionary/UserDictExportTask;->exportUserDictionary("
        "[Lcom/google/android/apps/inputmethod/libs/hmm/DictionaryAccessor;)Z\n\n"
        "    move-result v1\n\n"
        "    .line 9\n"
        "    invoke-direct {p0, v0}, Lcom/google/android/apps/inputmethod/libs/hmm/"
        "userdictionary/UserDictExportTask;->closeDictionaries("
        "[Lcom/google/android/apps/inputmethod/libs/hmm/DictionaryAccessor;)V\n\n"
        "    .line 10\n"
        "    invoke-static {v1}, Ljava/lang/Boolean;->valueOf(Z)Ljava/lang/Boolean;\n\n"
        "    move-result-object v0\n\n"
        "    return-object v0\n"
        ".end method",
        ".method protected varargs doInBackground([Ljava/lang/Void;)Ljava/lang/Boolean;\n"
        "    .locals 4\n\n"
        "    .prologue\n"
        "    sget-object v2, Lcom/google/android/apps/inputmethod/libs/hmm/"
        "SaveDictionaryTask;->sSaveLock:Ljava/lang/Object;\n\n"
        "    monitor-enter v2\n\n"
        "    :try_start_export_lock\n"
        "    .line 7\n"
        "    invoke-direct {p0}, Lcom/google/android/apps/inputmethod/libs/hmm/"
        "userdictionary/UserDictExportTask;->openDictionaries()"
        "[Lcom/google/android/apps/inputmethod/libs/hmm/DictionaryAccessor;\n\n"
        "    move-result-object v0\n\n"
        "    .line 8\n"
        "    invoke-direct {p0, v0}, Lcom/google/android/apps/inputmethod/libs/hmm/"
        "userdictionary/UserDictExportTask;->exportUserDictionary("
        "[Lcom/google/android/apps/inputmethod/libs/hmm/DictionaryAccessor;)Z\n\n"
        "    move-result v1\n\n"
        "    .line 9\n"
        "    invoke-direct {p0, v0}, Lcom/google/android/apps/inputmethod/libs/hmm/"
        "userdictionary/UserDictExportTask;->closeDictionaries("
        "[Lcom/google/android/apps/inputmethod/libs/hmm/DictionaryAccessor;)V\n\n"
        "    .line 10\n"
        "    invoke-static {v1}, Ljava/lang/Boolean;->valueOf(Z)Ljava/lang/Boolean;\n\n"
        "    move-result-object v0\n"
        "    :try_end_export_lock\n"
        "    .catchall {:try_start_export_lock .. :try_end_export_lock} "
        ":catchall_export_lock\n\n"
        "    monitor-exit v2\n\n"
        "    return-object v0\n\n"
        "    :catchall_export_lock\n"
        "    move-exception v3\n\n"
        "    monitor-exit v2\n\n"
        "    throw v3\n"
        ".end method",
    )

    # Import duplicates and persists the same native dictionaries as Rime sync.
    # Hold the process-wide save lock for the complete import transaction so
    # neither side can publish a stale native copy over the other.
    import_task = decoded / (
        "smali/com/google/android/apps/inputmethod/libs/hmm/userdictionary/"
        "UserDictImportTask.smali"
    )
    replace_once(
        import_task,
        ".method protected varargs doInBackground([Ljava/lang/Void;)Ljava/lang/Boolean;\n"
        "    .locals 6\n\n"
        "    .prologue\n"
        "    .line 7",
        ".method protected varargs doInBackground([Ljava/lang/Void;)Ljava/lang/Boolean;\n"
        "    .locals 8\n\n"
        "    .prologue\n"
        "    sget-object v6, Lcom/google/android/apps/inputmethod/libs/hmm/"
        "SaveDictionaryTask;->sSaveLock:Ljava/lang/Object;\n\n"
        "    monitor-enter v6\n\n"
        "    :try_start_import_lock\n"
        "    .line 7",
    )
    replace_once(
        import_task,
        "    .line 12\n"
        "    :cond_0\n"
        "    invoke-static {v1}, Ljava/lang/Boolean;->valueOf(Z)Ljava/lang/Boolean;\n\n"
        "    move-result-object v0\n\n"
        "    return-object v0\n"
        ".end method",
        "    .line 12\n"
        "    :cond_0\n"
        "    invoke-static {v1}, Ljava/lang/Boolean;->valueOf(Z)Ljava/lang/Boolean;\n\n"
        "    move-result-object v0\n"
        "    :try_end_import_lock\n"
        "    .catchall {:try_start_import_lock .. :try_end_import_lock} "
        ":catchall_import_lock\n\n"
        "    monitor-exit v6\n\n"
        "    return-object v0\n\n"
        "    :catchall_import_lock\n"
        "    move-exception v7\n\n"
        "    monitor-exit v6\n\n"
        "    throw v7\n"
        ".end method",
    )

    # Keep the original confirmed "Clear user dictionary" flow, but run only
    # its native local task. The removed second task was an obsolete remote
    # Delight sync clear and would otherwise enter the deleted account path.
    local_dictionary_clear_controller = decoded / "smali/bdz.smali"
    replace_once(
        local_dictionary_clear_controller,
        "    .line 30\n"
        "    invoke-static {}, Laib;->a()Laib;\n\n"
        "    move-result-object v0\n\n"
        "    const-string v1, \"delight4_user_dict_clear\"\n\n"
        "    new-instance v2, Lafu;\n\n"
        "    iget-object v3, p0, Lbdz;->a:Landroid/content/Context;\n\n"
        "    iget-object v4, p0, Lbdz;->b:Lcom/google/android/apps/inputmethod/libs/framework/core/TaskListener;\n\n"
        "    const-string v5, \"android-pinyin-input\"\n\n"
        "    const/4 v6, 0x0\n\n"
        "    invoke-direct {v2, v3, v4, v5, v6}, Lafu;-><init>(Landroid/content/Context;Lcom/google/android/apps/inputmethod/libs/framework/core/TaskListener;Ljava/lang/String;B)V\n\n"
        "    invoke-virtual {v0, v1, v2, v8, v9}, Laib;->a(Ljava/lang/String;Lcom/google/android/apps/inputmethod/libs/framework/core/TaskFactory;J)V\n\n"
        "    .line 31",
        "    .line 31",
    )

    # Retained rolling backups must not resurrect data after an intentional
    # dictionary deletion. Purge sidecars only when main was deleted or is
    # already absent; preserve them if deletion itself failed.
    replace_once(
        engine_factory,
        "    invoke-virtual {v1}, Ljava/io/File;->delete()Z\n\n"
        "    move-result v1\n\n"
        "    .line 358\n"
        "    sget-boolean v2, Laik;->b:Z",
        "    move-object v3, v1\n\n"
        "    invoke-virtual {v3}, Ljava/io/File;->delete()Z\n\n"
        "    move-result v1\n\n"
        "    if-nez v1, :purge_deleted_dictionary_sidecars\n\n"
        "    invoke-virtual {v3}, Ljava/io/File;->exists()Z\n\n"
        "    move-result v2\n\n"
        "    if-nez v2, :skip_deleted_dictionary_sidecars\n\n"
        "    :purge_deleted_dictionary_sidecars\n"
        "    invoke-virtual {p0, v0}, Lcom/google/android/apps/inputmethod/libs/hmm/AbstractHmmEngineFactory;->getMutableDictionaryFileName(Lcom/google/android/apps/inputmethod/libs/hmm/AbstractHmmEngineFactory$MutableDictionaryType;)Ljava/lang/String;\n\n"
        "    move-result-object v2\n\n"
        "    invoke-static {p1, v2}, Lcom/google/android/inputmethod/pinyin/DictionaryRecoveryCompat;->purgeSidecars(Landroid/content/Context;Ljava/lang/String;)V\n\n"
        "    :skip_deleted_dictionary_sidecars\n"
        "    .line 358\n"
        "    sget-boolean v2, Laik;->b:Z",
    )

    # A user-requested clear is destructive: once the empty dictionary has
    # persisted successfully, remove the previous non-empty rolling copy and
    # any stale recovery artifacts.
    user_dict_clear_task = decoded / (
        "smali/com/google/android/apps/inputmethod/libs/hmm/sync/UserDictClearTask.smali"
    )
    replace_once(
        user_dict_clear_task,
        "    if-eqz v7, :cond_1\n\n"
        "    .line 28\n"
        "    sget-object v7, Lcom/google/android/apps/inputmethod/libs/hmm/AbstractHmmEngineFactory$MutableDictionaryType;->USER_DICTIONARY:Lcom/google/android/apps/inputmethod/libs/hmm/AbstractHmmEngineFactory$MutableDictionaryType;",
        "    if-eqz v7, :cond_1\n\n"
        "    iget-object v7, p0, Lcom/google/android/apps/inputmethod/libs/hmm/sync/UserDictClearTask;->mContext:Landroid/content/Context;\n\n"
        "    invoke-virtual {v4, v8}, Lcom/google/android/apps/inputmethod/libs/hmm/AbstractHmmEngineFactory;->getMutableDictionaryFileName(Lcom/google/android/apps/inputmethod/libs/hmm/AbstractHmmEngineFactory$MutableDictionaryType;)Ljava/lang/String;\n\n"
        "    move-result-object v9\n\n"
        "    invoke-static {v7, v9}, Lcom/google/android/inputmethod/pinyin/DictionaryRecoveryCompat;->purgeSidecars(Landroid/content/Context;Ljava/lang/String;)V\n\n"
        "    .line 28\n"
        "    sget-object v7, Lcom/google/android/apps/inputmethod/libs/hmm/AbstractHmmEngineFactory$MutableDictionaryType;->USER_DICTIONARY:Lcom/google/android/apps/inputmethod/libs/hmm/AbstractHmmEngineFactory$MutableDictionaryType;",
    )

    # Research probes drive the original pipeline and can damage the live dictionary, so they are
    # a build-time opt-in: without --research neither the classes nor the manifest entry exist.
    if research:
        research_smali = ROOT / "patches/research/smali/com/google/android/inputmethod/pinyin"
        probe_files = sorted(research_smali.glob("Native*.smali")) + sorted(
            research_smali.glob("Floating*.smali")
        )
        if not probe_files:
            raise RuntimeError(
                "Research Smali is missing; run generate_research_probe_smali.py first"
            )
        destination = decoded / "smali/com/google/android/inputmethod/pinyin"
        destination.mkdir(parents=True, exist_ok=True)
        for path in probe_files:
            shutil.copyfile(path, destination / path.name)

        # Floating keyboard probe: take over the insets after the original calculation so the
        # same build can be compared against an untouched one. Nothing here ships.
        replace_once(
            google_ime,
            "    .line 669\n"
            "    :cond_0\n"
            "    :goto_0\n"
            "    return-void\n",
            "    .line 669\n"
            "    :cond_0\n"
            "    :goto_0\n\n"
            "    invoke-static {p0, p1}, Lcom/google/android/inputmethod/pinyin/"
            "FloatingKeyboardProbe;->apply(Landroid/inputmethodservice/InputMethodService;"
            "Landroid/inputmethodservice/InputMethodService$Insets;)V\n\n"
            "    return-void\n",
        )
    else:
        # Floating keyboard: the switch inside the class decides whether anything changes, so the
        # class and its hook always ship. The research probe above replaces this hook instead.
        replace_once(
            google_ime,
            "    .line 669\n"
            "    :cond_0\n"
            "    :goto_0\n"
            "    return-void\n",
            "    .line 669\n"
            "    :cond_0\n"
            "    :goto_0\n\n"
            "    invoke-static {p0, p1}, Lcom/google/android/inputmethod/pinyin/"
            "FloatingKeyboardCompat;->applyInsets(Landroid/inputmethodservice/"
            "InputMethodService;Landroid/inputmethodservice/InputMethodService$Insets;)V\n\n"
            # A switch flipped while the keyboard is shown is only noticed here, in the middle\n"
            # of layout, so the rebuild has to leave this call first.\n"
            "    invoke-static {}, Lcom/google/android/inputmethod/pinyin/"
            "FloatingKeyboardCompat;->consumeInputViewRebuild()Z\n\n"
            "    move-result v7\n\n"
            "    if-eqz v7, :floating_rebuild_done\n\n"
            "    invoke-static {p0}, Lcom/google/android/inputmethod/pinyin/"
            "FloatingRebuild;->request(Lcom/google/android/apps/inputmethod/libs/framework/"
            "core/GoogleInputMethodService;)V\n\n"
            "    :floating_rebuild_done\n"
            "    return-void\n",
        )
    # Use a distinct application ID so the compatibility build can coexist
    # with the official Google-signed package for side-by-side comparison.
    manifest = decoded / "AndroidManifest.xml"
    replace_once(
        manifest,
        'package="com.google.android.inputmethod.pinyin"',
        f'package="{application_id}"',
    )
    if debuggable:
        # Debug mode is deliberately build-time-only and restricted to isolated
        # audit IDs. It enables run-as, JDWP, heapprofd/Perfetto and debugger
        # attachment without changing the release-like build by default.
        replace_once(
            manifest,
            "    <application android:backupAgent=",
            '    <application android:debuggable="true" '
            'android:enableOnBackInvokedCallback="false" android:backupAgent=',
        )
    else:
        replace_once(
            manifest,
            "    <application android:backupAgent=",
            '    <application android:enableOnBackInvokedCallback="false" '
            'android:backupAgent=',
        )
    replace_once(
        manifest,
        'android:authorities="com.google.android.inputmethod.pinyin.user_dictionary"',
        f'android:authorities="{application_id}.user_dictionary"',
    )
    replace_once(
        decoded / "res/values/strings.xml",
        '<string name="user_dictionary_authority">com.google.android.inputmethod.pinyin.user_dictionary</string>',
        f'<string name="user_dictionary_authority">{application_id}.user_dictionary</string>',
    )
    replace_once(
        decoded / "smali/ayn.smali",
        '    const-string v2, "com.google.android.inputmethod.pinyin"',
        f'    const-string v2, "{application_id}"',
    )

    # The discontinued Google-account dictionary sync cannot authenticate an
    # independently signed package. Android otherwise rediscovers its hidden
    # SyncAdapter at boot and repeatedly asks the user for Google-account
    # access. SAF backup providers (including Google Drive) use persisted URI
    # grants and do not depend on any of these account/sync permissions.
    for obsolete_account_permission in (
        "android.permission.USE_CREDENTIALS",
        "android.permission.GET_ACCOUNTS",
        "android.permission.MANAGE_ACCOUNTS",
        "android.permission.READ_SYNC_SETTINGS",
        "android.permission.WRITE_SYNC_SETTINGS",
    ):
        replace_once(
            manifest,
            f'    <uses-permission android:name="{obsolete_account_permission}"/>\n',
            "",
        )

    obsolete_sync_components = (
        '        <service android:exported="true" android:label="@string/ime_name_ref" '
        'android:name="com.google.android.apps.inputmethod.pinyin.preference.SyncService">\n'
        '            <intent-filter>\n'
        '                <action android:name="android.content.SyncAdapter"/>\n'
        '            </intent-filter>\n'
        '            <meta-data android:name="android.content.SyncAdapter" '
        'android:resource="@xml/sync_adapter"/>\n'
        '        </service>\n',
        '        <activity android:label="@string/android_account_title" '
        'android:name="com.google.android.apps.inputmethod.libs.dataservice.auth.AndroidAccountActivity" '
        'android:theme="@style/SettingsTheme"/>\n',
        f'        <provider android:authorities="{application_id}.user_dictionary" '
        'android:exported="false" '
        'android:name="com.google.android.apps.inputmethod.libs.dataservice.sync.StubProvider" '
        'android:syncable="true"/>\n',
    )
    for obsolete_sync_component in obsolete_sync_components:
        replace_once(manifest, obsolete_sync_component, "")

    for obsolete_component in (
        '        <activity android:exported="false" android:name="com.google.android.apps.inputmethod.pinyin.preference.PinyinUserFeedbackActivity"/>\n',
        '        <activity android:excludeFromRecents="true" android:name="com.google.userfeedback.android.api.UserFeedbackActivity" android:theme="@android:style/Theme.Dialog"/>\n',
        '        <activity android:excludeFromRecents="true" android:name="com.google.userfeedback.android.api.PreviewActivity" android:theme="@android:style/Theme.Dialog"/>\n',
        '        <activity android:excludeFromRecents="true" android:name="com.google.userfeedback.android.api.ShowTextActivity" android:theme="@android:style/Theme.Dialog"/>\n',
        '        <activity android:excludeFromRecents="true" android:name="com.google.userfeedback.android.api.ShowStringListActivity" android:theme="@android:style/Theme.Dialog"/>\n',
        '        <service android:name="com.google.userfeedback.android.api.SendUserFeedbackService"/>\n',
        '        <receiver android:exported="true" android:name="com.google.firebase.iid.FirebaseInstanceIdReceiver" android:permission="com.google.android.c2dm.permission.SEND">\n            <intent-filter>\n                <action android:name="com.google.android.c2dm.intent.RECEIVE"/>\n                <action android:name="com.google.android.c2dm.intent.REGISTRATION"/>\n            </intent-filter>\n        </receiver>\n',
        '        <receiver android:exported="false" android:name="com.google.firebase.iid.FirebaseInstanceIdInternalReceiver"/>\n',
        '        <service android:exported="true" android:name="com.google.firebase.iid.FirebaseInstanceIdService">\n            <intent-filter android:priority="-500">\n                <action android:name="com.google.firebase.INSTANCE_ID_EVENT"/>\n            </intent-filter>\n        </service>\n',
        '        <service android:exported="true" android:name="com.firebase.jobdispatcher.GooglePlayReceiver" android:permission="com.google.android.gms.permission.BIND_NETWORK_TASK_SERVICE">\n            <intent-filter>\n                <action android:name="com.google.android.gms.gcm.ACTION_TASK_READY"/>\n            </intent-filter>\n        </service>\n',
    ):
        replace_once(manifest, obsolete_component, "")

    replace_once(
        manifest,
        '<service android:directBootAware="true" android:label="@string/ime_name_ref" '
        'android:name="com.google.android.inputmethod.pinyin.PinyinIME" '
        'android:permission="android.permission.BIND_INPUT_METHOD">',
        '<service android:directBootAware="true" android:exported="true" '
        'android:label="@string/ime_name_ref" '
        'android:name="com.google.android.inputmethod.pinyin.PinyinIME" '
        'android:permission="android.permission.BIND_INPUT_METHOD">',
    )
    replace_once(
        manifest,
        '<activity android:enabled="@bool/show_launcher_icon" '
        'android:label="@string/ime_name_ref" '
        'android:name="com.google.android.apps.inputmethod.libs.framework.core.LauncherActivity" '
        'android:theme="@style/SettingsTheme.Transparent">',
        '<activity android:enabled="@bool/show_launcher_icon" android:exported="true" '
        'android:label="@string/ime_name_ref" '
        'android:name="com.google.android.apps.inputmethod.libs.framework.core.LauncherActivity" '
        'android:theme="@style/SettingsTheme.Transparent">',
    )
    replace_once(
        manifest,
        '    </application>\n</manifest>',
        '        <activity android:exported="true" '
        'android:label="@string/dictionary_auto_backup_import_title" '
        'android:name="com.google.android.inputmethod.pinyin.LocalBackupImportActivity" '
        'android:theme="@style/SettingsTheme">\n'
        '            <intent-filter>\n'
        '                <action android:name="android.intent.action.VIEW"/>\n'
        '                <category android:name="android.intent.category.DEFAULT"/>\n'
        '                <data android:mimeType="text/plain"/>\n'
        '            </intent-filter>\n'
        '            <intent-filter>\n'
        '                <action android:name="android.intent.action.SEND"/>\n'
        '                <category android:name="android.intent.category.DEFAULT"/>\n'
        '                <data android:mimeType="text/plain"/>\n'
        '            </intent-filter>\n'
        '        </activity>\n'
        '    </application>\n</manifest>',
    )

    if research:
        # The probe can damage the live dictionary, so it only exists in research builds.
        replace_once(
            manifest,
            '    </application>\n</manifest>',
            '        <activity android:exported="true" android:label="Research probe" '
            'android:name="com.google.android.inputmethod.pinyin.NativeProbeActivity">\n'
            '        </activity>\n'
            '    </application>\n</manifest>',
        )

    replace_once(
        manifest,
        '<receiver android:name="com.google.android.apps.inputmethod.libs.framework.core.'
        'LauncherIconVisibilityInitializer">',
        '<receiver android:exported="false" '
        'android:name="com.google.android.apps.inputmethod.libs.framework.core.'
        'LauncherIconVisibilityInitializer">',
    )

    replace_once(
        pinyin_ime,
        "    .line 75\n"
        "    invoke-super {p0, p1, p2}, Labp;->onStartInputView("
        "Landroid/view/inputmethod/EditorInfo;Z)V\n\n"
        "    .line 77",
        "    .line 75\n"
        "    invoke-super {p0, p1, p2}, Labp;->onStartInputView("
        "Landroid/view/inputmethod/EditorInfo;Z)V\n\n"
        "    # After setup, show the original four-layout dashboard at the first\n"
        "    # eligible text field even if the IME service initialized on step 2.\n"
        "    invoke-static {p0}, Lcom/google/android/inputmethod/pinyin/firstrun/"
        "FirstRunStateCompat;->shouldForceDashboard(Landroid/content/Context;)Z\n\n"
        "    move-result v0\n\n"
        "    if-eqz v0, :first_run_dashboard_done\n\n"
        "    iget-object v0, p0, Lcom/google/android/apps/inputmethod/libs/framework/core/"
        "GoogleInputMethodService;->a:Lcom/google/android/apps/inputmethod/libs/framework/core/"
        "InputBundleManager;\n\n"
        "    invoke-virtual {v0}, Lcom/google/android/apps/inputmethod/libs/framework/core/"
        "InputBundleManager;->a()I\n\n"
        "    move-result v1\n\n"
        "    invoke-virtual {p0, v1}, Lcom/google/android/inputmethod/pinyin/PinyinIME;"
        "->shouldSwitchToDashboard(I)Z\n\n"
        "    move-result v1\n\n"
        "    if-eqz v1, :first_run_dashboard_done\n\n"
        "    const-string v1, \"dashboard\"\n\n"
        "    invoke-virtual {v0, v1}, Lcom/google/android/apps/inputmethod/libs/framework/core/"
        "InputBundleManager;->b(Ljava/lang/String;)V\n\n"
        "    invoke-static {p0}, Lcom/google/android/inputmethod/pinyin/firstrun/"
        "FirstRunStateCompat;->markDashboardHandled(Landroid/content/Context;)V\n\n"
        "    :first_run_dashboard_done\n"
        "    # Android 15+: keep the non-floating IME content above system bars.\n"
        "    invoke-static {p0}, Lcom/google/android/inputmethod/pinyin/"
        "EdgeToEdgeCompat;->configureImeWindow(Landroid/inputmethodservice/"
        "InputMethodService;)V\n\n"
        "    # Android 16: match the navigation area to the keyboard theme.\n"
        "    invoke-static {p0}, Lcom/google/android/inputmethod/pinyin/NavigationBarCompat;"
        "->apply(Lcom/google/android/apps/inputmethod/libs/framework/core/"
        "GoogleInputMethodService;)V\n\n"
        "    # Present recent, non-sensitive clipboard text as a native candidate.\n"
        "    invoke-static {p0, p1}, Lcom/google/android/apps/inputmethod/libs/framework/"
        "core/ClipboardCandidateCompat;->start(Lcom/google/android/apps/inputmethod/libs/"
        "framework/core/GoogleInputMethodService;Landroid/view/inputmethod/EditorInfo;)V\n\n"
        "    .line 77",
    )

    framework = decoded / (
        "smali/com/google/android/apps/inputmethod/libs/framework/core/"
        "GoogleInputMethodService.smali"
    )
    # The keyboard layout and its dimensions are inflated from service resources, not from the
    # input view's context, so the view context alone left the header, the bottom row and the
    # shortcut column at landscape sizes. Handing portrait resources out of the service itself
    # makes both paths agree; the compat call returns the stock resources when the card is off.
    replace_once(
        framework,
        ".method public onCreateInputView()Landroid/view/View;",
        ".method public getResources()Landroid/content/res/Resources;\n"
        "    .locals 2\n"
        "\n"
        "    invoke-super {p0}, Landroid/inputmethodservice/InputMethodService;"
        "->getResources()Landroid/content/res/Resources;\n"
        "\n"
        "    move-result-object v0\n"
        "\n"
        "    invoke-static {p0, v0}, Lcom/google/android/inputmethod/pinyin/FloatingKeyboardCompat;"
        "->resourcesFor(Landroid/content/Context;Landroid/content/res/Resources;)"
        "Landroid/content/res/Resources;\n"
        "\n"
        "    move-result-object v0\n"
        "\n"
        "    return-object v0\n"
        ".end method\n"
        "\n"
        ".method public onCreateInputView()Landroid/view/View;",
    )
    # The floating card must look the same in both orientations. Landscape normally loads
    # values-land, whose dimensions, header weights and candidate strip all differ, so the card is
    # inflated with a portrait configuration while the card is on. A docked keyboard keeps the
    # stock context, so nothing changes when the card is off.
    replace_once(
        framework,
        "    const v0, 0x7f04004b\n"
        "\n"
        "    invoke-static {p0, v0, v7}, Landroid/view/View;->inflate(Landroid/content/Context;"
        "ILandroid/view/ViewGroup;)Landroid/view/View;\n"
        "\n"
        "    move-result-object v0",
        "    invoke-static {p0}, Lcom/google/android/inputmethod/pinyin/FloatingKeyboardCompat;"
        "->portraitInflateContext(Landroid/content/Context;)Landroid/content/Context;\n"
        "\n"
        "    move-result-object v4\n"
        "\n"
        "    const v0, 0x7f04004b\n"
        "\n"
        "    invoke-static {v4, v0, v7}, Landroid/view/View;->inflate(Landroid/content/Context;"
        "ILandroid/view/ViewGroup;)Landroid/view/View;\n"
        "\n"
        "    move-result-object v0",
    )
    replace_once(
        framework,
        "    .line 1783\n"
        "    invoke-virtual {v2, v1}, Landroid/view/Window;->setNavigationBarColor(I)V\n\n"
        "    goto/16 :goto_0",
        "    .line 1783\n"
        "    invoke-virtual {v2, v1}, Landroid/view/Window;->setNavigationBarColor(I)V\n\n"
        "    # Candidate/extension updates reset the old IME navigation bar.\n"
        "    invoke-static {p0}, Lcom/google/android/inputmethod/pinyin/NavigationBarCompat;"
        "->apply(Lcom/google/android/apps/inputmethod/libs/framework/core/"
        "GoogleInputMethodService;)V\n\n"
        "    goto/16 :goto_0",
    )

    # Stop observing the clipboard as soon as the input view is no longer active.
    replace_once(
        pinyin_ime,
        "    .line 96\n"
        "    invoke-super {p0, p1}, Labp;->onFinishInputView(Z)V\n\n"
        "    .line 98",
        "    .line 96\n"
        # A keyboard being put away cannot stay in edit mode: the card it was drawn for is about to
        # be rebuilt, and a theme change is reached through the theme picker with the keyboard
        # down. The window-visibility callback never reaches the overlay in this build.
        "    invoke-static {}, Lcom/google/android/inputmethod/pinyin/FloatingKeyboardCompat;"
        "->onKeyboardHidden()V\n\n"
        "    invoke-static {p0}, Lcom/google/android/apps/inputmethod/libs/framework/core/"
        "ClipboardCandidateCompat;->stop(Lcom/google/android/apps/inputmethod/libs/"
        "framework/core/GoogleInputMethodService;)V\n\n"
        "    invoke-super {p0, p1}, Labp;->onFinishInputView(Z)V\n\n"
        "    .line 98",
    )
    # Back leaves edit mode and keeps the keyboard up. The stock handler takes the whole window
    # down instead, which also ends edit mode but reads as the keyboard disappearing.
    replace_once(
        google_ime,
        ".method public onKeyDown(ILandroid/view/KeyEvent;)Z\n"
        "    .locals 5\n\n"
        "    .prologue\n",
        ".method public onKeyDown(ILandroid/view/KeyEvent;)Z\n"
        "    .locals 5\n\n"
        "    .prologue\n\n"
        "    invoke-static {p1}, Lcom/google/android/inputmethod/pinyin/"
        "FloatingKeyboardCompat;->onBackKey(I)Z\n\n"
        "    move-result v0\n\n"
        "    if-eqz v0, :cond_floating_back\n\n"
        "    const/4 v0, 0x1\n\n"
        "    return v0\n\n"
        "    :cond_floating_back\n",
    )

    # Rebuilding the input view is what a theme change does underneath. The card being edited is
    # replaced there, so edit mode ends rather than being carried onto a view that no longer exists.
    replace_once(
        google_ime,
        ".method public final c()V\n    .locals 3\n\n    .prologue\n",
        ".method public final c()V\n    .locals 3\n\n    .prologue\n\n"
        "    invoke-static {}, Lcom/google/android/inputmethod/pinyin/"
        "FloatingKeyboardCompat;->onCardRebuilt()V\n",
    )

    input_bundle = decoded / (
        "smali/com/google/android/apps/inputmethod/libs/framework/core/InputBundle.smali"
    )
    # Intercept both candidate-selection paths before a custom payload can
    # reach an HMM implementation that requires an Integer payload.
    replace_once(
        input_bundle,
        "    iget-object v0, v4, Lcom/google/android/apps/inputmethod/libs/framework/core/"
        "KeyData;->a:Ljava/lang/Object;\n\n"
        "    check-cast v0, Lcom/google/android/apps/inputmethod/libs/framework/core/"
        "Candidate;\n\n"
        "    .line 256",
        "    iget-object v0, v4, Lcom/google/android/apps/inputmethod/libs/framework/core/"
        "KeyData;->a:Ljava/lang/Object;\n\n"
        "    check-cast v0, Lcom/google/android/apps/inputmethod/libs/framework/core/"
        "Candidate;\n\n"
        "    invoke-static {p0, v0}, Lcom/google/android/apps/inputmethod/libs/framework/"
        "core/ClipboardCandidateCompat;->handleSelection(Lcom/google/android/apps/"
        "inputmethod/libs/framework/core/InputBundle;Lcom/google/android/apps/inputmethod/"
        "libs/framework/core/Candidate;)Z\n\n"
        "    move-result v1\n\n"
        "    if-eqz v1, :compat_not_clipboard_event\n\n"
        "    move v0, v2\n\n"
        "    goto/16 :goto_0\n\n"
        "    :compat_not_clipboard_event\n"
        "    .line 256",
    )
    # Inspect each candidate batch at the InputBundle boundary. Real Chinese,
    # English or handwriting candidates suppress the clipboard item for the
    # whole composition; an empty/idle cycle may restore it afterward.
    replace_once(
        input_bundle,
        "    .prologue\n"
        "    .line 549\n"
        "    iget v0, p0, Lcom/google/android/apps/inputmethod/libs/framework/core/"
        "InputBundle;->b:I",
        "    .prologue\n"
        "    invoke-static {p1}, Lcom/google/android/apps/inputmethod/libs/framework/core/"
        "ClipboardCandidateCompat;->decorateCandidates(Ljava/util/List;)Ljava/util/List;\n\n"
        "    move-result-object p1\n\n"
        "    .line 549\n"
        "    iget v0, p0, Lcom/google/android/apps/inputmethod/libs/framework/core/"
        "InputBundle;->b:I",
    )
    replace_once(
        input_bundle,
        "    .prologue\n"
        "    .line 545\n"
        "    const/4 v0, 0x0",
        "    .prologue\n"
        "    invoke-static {}, Lcom/google/android/apps/inputmethod/libs/framework/core/"
        "ClipboardCandidateCompat;->candidatesUpdated()V\n\n"
        "    .line 545\n"
        "    const/4 v0, 0x0",
    )
    fixed_candidates = decoded / (
        "smali/com/google/android/apps/inputmethod/libs/framework/keyboard/widget/"
        "FixedSizeCandidatesHolderView.smali"
    )
    replace_once(
        fixed_candidates,
        ".implements Lcom/google/android/apps/inputmethod/libs/framework/keyboard/widget/"
        "FixedSizeCandidatesHolder;\n\n\n# instance fields",
        ".implements Lcom/google/android/apps/inputmethod/libs/framework/keyboard/widget/"
        "FixedSizeCandidatesHolder;\n"
        ".implements Lcom/google/android/inputmethod/pinyin/headerplatform/"
        "HeaderChromeFactory;\n"
        ".implements Lcom/google/android/inputmethod/pinyin/headerplatform/"
        "HeaderNativeCandidateSource;\n\n\n# instance fields\n"
        ".field private headerPlatformCandidateListener:Lcom/google/android/inputmethod/"
        "pinyin/headerplatform/HeaderNativeCandidateStateListener;",
    )
    replace_once(
        fixed_candidates,
        ".method public appendCandidates(Ljava/util/List;)I",
        ".method private notifyHeaderPlatformCandidateState()V\n"
        "    .locals 2\n\n"
        "    iget-object v0, p0, Lcom/google/android/apps/inputmethod/libs/framework/"
        "keyboard/widget/FixedSizeCandidatesHolderView;"
        "->headerPlatformCandidateListener:Lcom/google/android/inputmethod/pinyin/"
        "headerplatform/HeaderNativeCandidateStateListener;\n\n"
        "    if-eqz v0, :header_platform_candidate_notified\n\n"
        "    iget v1, p0, Lcom/google/android/apps/inputmethod/libs/framework/keyboard/"
        "widget/FixedSizeCandidatesHolderView;->c:I\n\n"
        "    if-lez v1, :header_platform_no_candidates\n\n"
        "    const/4 v1, 0x1\n\n"
        "    goto :header_platform_candidate_state_ready\n\n"
        "    :header_platform_no_candidates\n"
        "    const/4 v1, 0x0\n\n"
        "    :header_platform_candidate_state_ready\n"
        "    invoke-static {}, Lcom/google/android/apps/inputmethod/libs/framework/core/"
        "ClipboardCandidateCompat;->isInjected()Z\n\n"
        "    move-result v2\n\n"
        "    invoke-interface {v0, v1, v2}, Lcom/google/android/inputmethod/pinyin/"
        "headerplatform/HeaderNativeCandidateStateListener;"
        "->onNativeCandidateStateChanged(ZZ)V\n\n"
        "    :header_platform_candidate_notified\n"
        "    return-void\n"
        ".end method\n\n"
        ".method public setHeaderNativeCandidateStateListener("
        "Lcom/google/android/inputmethod/pinyin/headerplatform/"
        "HeaderNativeCandidateStateListener;)V\n"
        "    .locals 0\n\n"
        "    iput-object p1, p0, Lcom/google/android/apps/inputmethod/libs/framework/"
        "keyboard/widget/FixedSizeCandidatesHolderView;"
        "->headerPlatformCandidateListener:Lcom/google/android/inputmethod/pinyin/"
        "headerplatform/HeaderNativeCandidateStateListener;\n\n"
        "    invoke-direct {p0}, Lcom/google/android/apps/inputmethod/libs/framework/"
        "keyboard/widget/FixedSizeCandidatesHolderView;"
        "->notifyHeaderPlatformCandidateState()V\n\n"
        "    return-void\n"
        ".end method\n\n"
        ".method public createCandidateChromeSlot()Lcom/google/android/inputmethod/"
        "pinyin/headerplatform/HeaderVisualSlot;\n"
        "    .locals 4\n\n"
        "    iget-object v2, p0, Lcom/google/android/apps/inputmethod/libs/framework/"
        "keyboard/widget/FixedSizeCandidatesHolderView;->a:Lavp;\n\n"
        "    invoke-virtual {v2}, Lavp;->a()Lcom/google/android/apps/inputmethod/libs/"
        "framework/keyboard/SoftKeyView;\n\n"
        "    move-result-object v0\n\n"
        "    iget-object v1, v2, Lavp;->a:Lcom/google/android/apps/inputmethod/libs/"
        "framework/core/metadata/SoftKeyDef$a;\n\n"
        "    invoke-virtual {v1}, Lcom/google/android/apps/inputmethod/libs/framework/"
        "core/metadata/SoftKeyDef$a;->a()Lcom/google/android/apps/inputmethod/libs/"
        "framework/core/metadata/SoftKeyDef$a;\n\n"
        "    move-result-object v1\n\n"
        "    iget-object v3, v2, Lavp;->a:Lavr;\n\n"
        "    iget v3, v3, Lavr;->c:I\n\n"
        "    iput v3, v1, Lcom/google/android/apps/inputmethod/libs/framework/core/"
        "metadata/SoftKeyDef$a;->b:I\n\n"
        "    iget-object v1, v2, Lavp;->a:Lcom/google/android/apps/inputmethod/libs/"
        "framework/core/metadata/SoftKeyDef$a;\n\n"
        "    invoke-virtual {v1}, Lcom/google/android/apps/inputmethod/libs/framework/"
        "core/metadata/SoftKeyDef$a;->a()Lcom/google/android/apps/inputmethod/libs/"
        "framework/core/metadata/SoftKeyDef;\n\n"
        "    move-result-object v1\n\n"
        "    invoke-virtual {v0, v1}, Lcom/google/android/apps/inputmethod/libs/framework/"
        "keyboard/SoftKeyView;->a(Lcom/google/android/apps/inputmethod/libs/framework/"
        "core/metadata/SoftKeyDef;)Z\n\n"
        "    const/4 v1, 0x0\n\n"
        "    invoke-virtual {v0, v1}, Lcom/google/android/apps/inputmethod/libs/framework/"
        "keyboard/SoftKeyView;->a(Lcom/google/android/apps/inputmethod/libs/framework/"
        "keyboard/SoftKeyViewListener;)V\n\n"
        "    invoke-virtual {v0, v1}, Lcom/google/android/apps/inputmethod/libs/framework/"
        "keyboard/SoftKeyView;->setFocusable(Z)V\n\n"
        "    invoke-virtual {v0, v1}, Lcom/google/android/apps/inputmethod/libs/framework/"
        "keyboard/SoftKeyView;->setFocusableInTouchMode(Z)V\n\n"
        "    invoke-virtual {v0, v1}, Lcom/google/android/apps/inputmethod/libs/framework/"
        "keyboard/SoftKeyView;->setClickable(Z)V\n\n"
        "    invoke-virtual {v0, v1}, Lcom/google/android/apps/inputmethod/libs/framework/"
        "keyboard/SoftKeyView;->setLongClickable(Z)V\n\n"
        "    new-instance v1, Lcom/google/android/inputmethod/pinyin/headerplatform/"
        "HeaderVisualSlot;\n\n"
        "    invoke-direct {v1, v0}, Lcom/google/android/inputmethod/pinyin/headerplatform/"
        "HeaderVisualSlot;-><init>(Landroid/view/View;)V\n\n"
        "    return-object v1\n"
        ".end method\n\n"
        ".method public captureNativeChrome()Lcom/google/android/inputmethod/pinyin/"
        "headerplatform/HeaderNativeChromeSnapshot;\n"
        "    .locals 1\n\n"
        "    invoke-static {p0}, Lcom/google/android/inputmethod/pinyin/headerplatform/"
        "HeaderActionSlot;->captureNativeChrome(Landroid/view/View;)"
        "Lcom/google/android/inputmethod/pinyin/headerplatform/HeaderNativeChromeSnapshot;\n\n"
        "    move-result-object v0\n\n"
        "    return-object v0\n"
        ".end method\n\n"
        ".method public createActionChromeSlot(Lcom/google/android/inputmethod/pinyin/"
        "headerplatform/HeaderActionKind;)Lcom/google/android/inputmethod/pinyin/"
        "headerplatform/HeaderActionSlot;\n"
        "    .locals 3\n\n"
        "    invoke-virtual {p0}, Lcom/google/android/apps/inputmethod/libs/framework/"
        "keyboard/widget/FixedSizeCandidatesHolderView;->createCandidateChromeSlot()"
        "Lcom/google/android/inputmethod/pinyin/headerplatform/HeaderVisualSlot;\n\n"
        "    move-result-object v0\n\n"
        "    invoke-virtual {p0}, Lcom/google/android/apps/inputmethod/libs/framework/"
        "keyboard/widget/FixedSizeCandidatesHolderView;->getContext()"
        "Landroid/content/Context;\n\n"
        "    move-result-object v1\n\n"
        "    invoke-virtual {p0}, Lcom/google/android/apps/inputmethod/libs/framework/"
        "keyboard/widget/FixedSizeCandidatesHolderView;->captureNativeChrome()"
        "Lcom/google/android/inputmethod/pinyin/headerplatform/HeaderNativeChromeSnapshot;\n\n"
        "    move-result-object p0\n\n"
        "    new-instance v2, Lcom/google/android/inputmethod/pinyin/headerplatform/"
        "HeaderActionSlot;\n\n"
        "    invoke-direct {v2, v1, v0, p1, p0}, Lcom/google/android/inputmethod/pinyin/"
        "headerplatform/HeaderActionSlot;-><init>(Landroid/content/Context;"
        "Lcom/google/android/inputmethod/pinyin/headerplatform/HeaderVisualSlot;"
        "Lcom/google/android/inputmethod/pinyin/headerplatform/HeaderActionKind;"
        "Lcom/google/android/inputmethod/pinyin/headerplatform/"
        "HeaderNativeChromeSnapshot;)V\n\n"
        "    return-object v2\n"
        ".end method\n\n"
        ".method public appendCandidates(Ljava/util/List;)I",
    )
    replace_once(
        fixed_candidates,
        ".method public appendCandidates(Ljava/util/List;)I\n    .locals 11",
        ".method public appendCandidates(Ljava/util/List;)I\n    .locals 12",
    )
    replace_once(
        fixed_candidates,
        "    .line 135\n"
        "    :cond_0\n"
        "    :goto_0\n"
        "    return v2",
        "    .line 135\n"
        "    :cond_0\n"
        "    :goto_0\n"
        "    invoke-direct {p0}, Lcom/google/android/apps/inputmethod/libs/framework/"
        "keyboard/widget/FixedSizeCandidatesHolderView;"
        "->notifyHeaderPlatformCandidateState()V\n\n"
        "    return v2",
    )
    replace_once(
        fixed_candidates,
        "    .line 35\n"
        "    iput-boolean v1, p0, Lcom/google/android/apps/inputmethod/libs/framework/"
        "keyboard/widget/FixedSizeCandidatesHolderView;->a:Z\n\n"
        "    .line 36\n"
        "    return-void",
        "    .line 35\n"
        "    iput-boolean v1, p0, Lcom/google/android/apps/inputmethod/libs/framework/"
        "keyboard/widget/FixedSizeCandidatesHolderView;->a:Z\n\n"
        "    invoke-direct {p0}, Lcom/google/android/apps/inputmethod/libs/framework/"
        "keyboard/widget/FixedSizeCandidatesHolderView;"
        "->notifyHeaderPlatformCandidateState()V\n\n"
        "    .line 36\n"
        "    return-void",
    )
    replace_once(
        fixed_candidates,
        "    iget-object v9, p0, Lcom/google/android/apps/inputmethod/libs/framework/"
        "keyboard/widget/FixedSizeCandidatesHolderView;->a:Lavp;\n\n"
        "    iget v10, p0, Lcom/google/android/apps/inputmethod/libs/framework/keyboard/"
        "widget/FixedSizeCandidatesHolderView;->c:I\n\n"
        "    .line 62",
        "    move-object v11, v5\n\n"
        "    iget-object v9, p0, Lcom/google/android/apps/inputmethod/libs/framework/"
        "keyboard/widget/FixedSizeCandidatesHolderView;->a:Lavp;\n\n"
        "    iget v10, p0, Lcom/google/android/apps/inputmethod/libs/framework/keyboard/"
        "widget/FixedSizeCandidatesHolderView;->c:I\n\n"
        "    .line 62",
    )
    replace_once(
        fixed_candidates,
        "    invoke-virtual {v4, v5, v2}, Lcom/google/android/apps/inputmethod/libs/"
        "framework/keyboard/SoftKeyView;->a(IZ)V\n\n"
        "    .line 70",
        "    invoke-virtual {v4, v5, v2}, Lcom/google/android/apps/inputmethod/libs/"
        "framework/keyboard/SoftKeyView;->a(IZ)V\n\n"
        "    invoke-static {v4, v11}, Lcom/google/android/apps/inputmethod/libs/framework/"
        "core/ClipboardCandidateCompat;->decorateView(Lcom/google/android/apps/inputmethod/"
        "libs/framework/keyboard/SoftKeyView;Lcom/google/android/apps/inputmethod/libs/"
        "framework/core/Candidate;)V\n\n"
        "    .line 70",
    )
    replace_once(
        fixed_candidates,
        "    .line 135\n"
        "    :cond_16\n"
        "    iget v0, p0, Lcom/google/android/apps/inputmethod/libs/framework/keyboard/"
        "widget/FixedSizeCandidatesHolderView;->c:I",
        "    .line 135\n"
        "    :cond_16\n"
        "    invoke-static {p0}, Lcom/google/android/apps/inputmethod/libs/framework/core/"
        "ClipboardCandidateCompat;->centerSingleClipboardCandidate(Lcom/google/android/"
        "apps/inputmethod/libs/framework/keyboard/widget/"
        "FixedSizeCandidatesHolderView;)V\n\n"
        "    iget v0, p0, Lcom/google/android/apps/inputmethod/libs/framework/keyboard/"
        "widget/FixedSizeCandidatesHolderView;->c:I",
    )
    replace_once(
        input_bundle,
        ".method public selectTextCandidate(Lcom/google/android/apps/inputmethod/libs/"
        "framework/core/Candidate;Z)V\n"
        "    .locals 4\n\n"
        "    .prologue\n"
        "    const/4 v3, 0x0\n\n"
        "    .line 502",
        ".method public selectTextCandidate(Lcom/google/android/apps/inputmethod/libs/"
        "framework/core/Candidate;Z)V\n"
        "    .locals 4\n\n"
        "    .prologue\n"
        "    const/4 v3, 0x0\n\n"
        "    invoke-static {p0, p1}, Lcom/google/android/apps/inputmethod/libs/framework/"
        "core/ClipboardCandidateCompat;->handleSelection(Lcom/google/android/apps/"
        "inputmethod/libs/framework/core/InputBundle;Lcom/google/android/apps/inputmethod/"
        "libs/framework/core/Candidate;)Z\n\n"
        "    move-result v0\n\n"
        "    if-nez v0, :cond_3\n\n"
        "    .line 502",
    )

    # Preserve an explicit automatic-theme mode, resolve it to the original
    # Material light/dark pair before theme construction, and update it before
    # the existing configuration-change teardown rebuilds the keyboard view.
    replace_once(
        framework,
        "    .line 76\n"
        "    invoke-super {p0}, Landroid/inputmethodservice/InputMethodService;->onCreate()V\n\n"
        "    .line 77",
        "    .line 76\n"
        "    invoke-super {p0}, Landroid/inputmethodservice/InputMethodService;->onCreate()V\n\n"
        "    invoke-static {p0}, Lcom/google/android/inputmethod/pinyin/"
        "SystemAutoThemeCompat;->applyOnCreate(Landroid/content/Context;)Z\n\n"
        "    invoke-static {p0}, Lcom/google/android/inputmethod/pinyin/dictsafety/"
        "DictionarySafetyGuard;->request(Landroid/content/Context;)V\n\n"
        "    .line 77",
    )
    replace_once(
        framework,
        ".method public onConfigurationChanged(Landroid/content/res/Configuration;)V\n"
        "    .locals 9",
        ".method public onConfigurationChanged(Landroid/content/res/Configuration;)V\n"
        "    .locals 10",
    )
    replace_once(
        framework,
        "    .line 341\n"
        "    :cond_0\n"
        "    new-array v0, v2, [Ljava/lang/Object;",
        "    .line 341\n"
        "    :cond_0\n"
        "    invoke-static {p0, p1}, Lcom/google/android/inputmethod/pinyin/"
        "SystemAutoThemeCompat;->applyIfEnabled(Landroid/content/Context;"
        "Landroid/content/res/Configuration;)Z\n\n"
        "    move-result v9\n\n"
        "    new-array v0, v2, [Ljava/lang/Object;",
    )
    # UI-mode changes enter the legacy broad configuration path, which tears
    # down InputView but does not itself call onCreateInputView(). Rebuild once
    # after the framework has accepted the new Configuration and only when the
    # automatic resolver changed the concrete theme pair.
    replace_once(
        framework,
        "    .line 362\n"
        "    invoke-super {p0, p1}, Landroid/inputmethodservice/InputMethodService;"
        "->onConfigurationChanged(Landroid/content/res/Configuration;)V\n\n"
        "    goto :goto_0",
        "    .line 362\n"
        "    invoke-super {p0, p1}, Landroid/inputmethodservice/InputMethodService;"
        "->onConfigurationChanged(Landroid/content/res/Configuration;)V\n\n"
        "    if-eqz v9, :system_auto_theme_minor_config_done\n\n"
        "    invoke-static {p0}, Lcom/google/android/inputmethod/pinyin/"
        "SystemAutoThemeCompat;->logInputViewRebuild(Landroid/content/Context;)V\n\n"
        "    invoke-virtual {p0}, Lcom/google/android/apps/inputmethod/libs/framework/"
        "core/GoogleInputMethodService;->c()V\n\n"
        "    :system_auto_theme_minor_config_done\n"
        "    goto :goto_0",
    )
    replace_once(
        framework,
        "    .line 373\n"
        "    :cond_9\n"
        "    :goto_5\n"
        "    invoke-super {p0, p1}, Landroid/inputmethodservice/InputMethodService;"
        "->onConfigurationChanged(Landroid/content/res/Configuration;)V\n\n"
        "    goto :goto_0",
        "    .line 373\n"
        "    :cond_9\n"
        "    :goto_5\n"
        "    invoke-super {p0, p1}, Landroid/inputmethodservice/InputMethodService;"
        "->onConfigurationChanged(Landroid/content/res/Configuration;)V\n\n"
        "    if-eqz v9, :system_auto_theme_config_done\n\n"
        "    invoke-static {p0}, Lcom/google/android/inputmethod/pinyin/"
        "SystemAutoThemeCompat;->logInputViewRebuild(Landroid/content/Context;)V\n\n"
        "    invoke-virtual {p0}, Lcom/google/android/apps/inputmethod/libs/framework/"
        "core/GoogleInputMethodService;->c()V\n\n"
        "    :system_auto_theme_config_done\n"
        "    goto :goto_0",
    )
    # A wallpaper change recolors the system palette without raising any
    # configuration change, so nothing in the framework would notice. The
    # keyboard-popup hook is the cheapest place to compare the palette. When the
    # palette is unchanged it writes nothing; when it was rebuilt the view on
    # screen still holds the old colors, so rebuild it the same way the
    # configuration exits do. One extra local is taken because every register
    # below v7 is still live at this point.
    replace_once(
        framework,
        ".method public onStartInputView(Landroid/view/inputmethod/EditorInfo;Z)V\n"
        "    .locals 7",
        ".method public onStartInputView(Landroid/view/inputmethod/EditorInfo;Z)V\n"
        "    .locals 8",
    )
    replace_once(
        framework,
        "    .line 541\n"
        "    invoke-super {p0, p1, p2}, Landroid/inputmethodservice/"
        "InputMethodService;->onStartInputView(Landroid/view/inputmethod/EditorInfo;Z)V\n\n"
        "    .line 542",
        "    .line 541\n"
        "    invoke-super {p0, p1, p2}, Landroid/inputmethodservice/"
        "InputMethodService;->onStartInputView(Landroid/view/inputmethod/EditorInfo;Z)V\n\n"
        "    invoke-static {p0}, Lcom/google/android/inputmethod/pinyin/"
        "SystemAutoThemeCompat;->applyOnKeyboardShown(Landroid/content/Context;)Z\n\n"
        "    move-result v7\n\n"
        "    if-eqz v7, :system_auto_theme_shown_done\n\n"
        "    invoke-static {p0}, Lcom/google/android/inputmethod/pinyin/"
        "SystemAutoThemeCompat;->logInputViewRebuild(Landroid/content/Context;)V\n\n"
        "    invoke-virtual {p0}, Lcom/google/android/apps/inputmethod/libs/framework/"
        "core/GoogleInputMethodService;->c()V\n\n"
        "    :system_auto_theme_shown_done\n"
        "    .line 542",
    )

    # The floating card changes which resources the input view is inflated with. A switch flipped
    # while the screen stays put only shows on the next start, so rebuild at the top of this
    # method: before the framework and the stock remainder of it run on top of the old view.
    replace_once(
        framework,
        ".method public onStartInputView(Landroid/view/inputmethod/EditorInfo;Z)V\n"
        "    .locals 8\n"
        "\n"
        "    .prologue\n"
        "    const/4 v6, 0x1\n"
        "\n"
        "    const/4 v2, 0x0\n"
        "\n"
        "    .line 536\n",
        ".method public onStartInputView(Landroid/view/inputmethod/EditorInfo;Z)V\n"
        "    .locals 8\n"
        "\n"
        "    .prologue\n"
        "\n"
        "    invoke-static {p0}, Lcom/google/android/inputmethod/pinyin/"
        "FloatingKeyboardCompat;->takeInputViewRebuild(Landroid/inputmethodservice/"
        "InputMethodService;)Z\n"
        "\n"
        "    move-result v7\n"
        "\n"
        "    if-eqz v7, :floating_rebuild_done\n"
        "\n"
        "    invoke-virtual {p0}, Lcom/google/android/apps/inputmethod/libs/framework/"
        "core/GoogleInputMethodService;->c()V\n"
        "\n"
        "    :floating_rebuild_done\n"
        "    const/4 v6, 0x1\n"
        "\n"
        "    const/4 v2, 0x0\n"
        "\n"
        "    .line 536\n",
    )

    theme_selector_activity = decoded / (
        "smali/com/google/android/apps/inputmethod/libs/theme/preference/"
        "ThemeSelectorActivity.smali"
    )
    # The keyboard's own theme shortcut, the first-run theme preview and the
    # legacy settings page all arrive here. On the API levels the Compose
    # settings page serves, hand them to it instead, opening on the theme page
    # so the shortcut still lands where the selector would have put it. The
    # route is a path because the Compose hierarchy is a stack: back walks up
    # through the pages that would normally have led there.
    #
    # Same shape as the settings-Activity redirect above, including the
    # queryIntentActivities gate: apktool-only isolated audit builds omit the
    # Compose runtime, and a redirect into an Activity the package does not
    # declare would leave the user with nothing at all.
    replace_once(
        theme_selector_activity,
        ".method public onCreate(Landroid/os/Bundle;)V\n"
        "    .locals 3\n\n"
        "    .prologue\n"
        "    .line 2\n"
        "    invoke-super {p0, p1}, Landroid/app/Activity;->onCreate("
        "Landroid/os/Bundle;)V\n\n"
        "    .line 3",
        ".method public onCreate(Landroid/os/Bundle;)V\n"
        "    .locals 4\n\n"
        "    .prologue\n"
        "    .line 2\n"
        "    invoke-super {p0, p1}, Landroid/app/Activity;->onCreate("
        "Landroid/os/Bundle;)V\n\n"
        "    sget v0, Landroid/os/Build$VERSION;->SDK_INT:I\n\n"
        "    const/16 v1, 0x17\n\n"
        "    if-lt v0, v1, :theme_selector_legacy\n\n"
        "    invoke-virtual {p0}, Lcom/google/android/apps/inputmethod/libs/theme/"
        "preference/ThemeSelectorActivity;->getIntent()Landroid/content/Intent;\n\n"
        "    move-result-object v0\n\n"
        "    const-string v1, \"modern_settings_use_legacy\"\n\n"
        "    const/4 v2, 0x0\n\n"
        "    invoke-virtual {v0, v1, v2}, Landroid/content/Intent;->getBooleanExtra("
        "Ljava/lang/String;Z)Z\n\n"
        "    move-result v0\n\n"
        "    if-nez v0, :theme_selector_legacy\n\n"
        "    new-instance v0, Landroid/content/Intent;\n\n"
        "    invoke-direct {v0}, Landroid/content/Intent;-><init>()V\n\n"
        "    invoke-virtual {p0}, Lcom/google/android/apps/inputmethod/libs/theme/"
        "preference/ThemeSelectorActivity;->getPackageName()Ljava/lang/String;\n\n"
        "    move-result-object v1\n\n"
        "    const-string v2, \"com.google.android.inputmethod.pinyin."
        "modernsettings.compose.ModernSettingsActivity\"\n\n"
        "    invoke-virtual {v0, v1, v2}, Landroid/content/Intent;->setClassName("
        "Ljava/lang/String;Ljava/lang/String;)Landroid/content/Intent;\n\n"
        "    const-string v1, \"modern_settings_route_path\"\n\n"
        "    const-string v2, \"ThemeCatalog\"\n\n"
        "    invoke-virtual {v0, v1, v2}, Landroid/content/Intent;->putExtra("
        "Ljava/lang/String;Ljava/lang/String;)Landroid/content/Intent;\n\n"
        "    invoke-virtual {p0}, Lcom/google/android/apps/inputmethod/libs/theme/"
        "preference/ThemeSelectorActivity;->getPackageManager()"
        "Landroid/content/pm/PackageManager;\n\n"
        "    move-result-object v3\n\n"
        "    const/4 v2, 0x0\n\n"
        "    invoke-virtual {v3, v0, v2}, Landroid/content/pm/PackageManager;"
        "->queryIntentActivities(Landroid/content/Intent;I)Ljava/util/List;\n\n"
        "    move-result-object v3\n\n"
        "    invoke-interface {v3}, Ljava/util/List;->isEmpty()Z\n\n"
        "    move-result v3\n\n"
        "    if-nez v3, :theme_selector_legacy\n\n"
        "    invoke-virtual {p0, v0}, Lcom/google/android/apps/inputmethod/libs/theme/"
        "preference/ThemeSelectorActivity;->startActivity(Landroid/content/Intent;)V\n\n"
        "    invoke-virtual {p0}, Lcom/google/android/apps/inputmethod/libs/theme/"
        "preference/ThemeSelectorActivity;->finish()V\n\n"
        "    return-void\n\n"
        "    :theme_selector_legacy\n\n"
        "    .line 3",
    )
    replace_once(
        theme_selector_activity,
        "    const v0, 0x7f0401cc\n\n"
        "    invoke-virtual {p0, v0}, Lcom/google/android/apps/inputmethod/libs/theme/"
        "preference/ThemeSelectorActivity;->setContentView(I)V\n\n"
        "    .line 4",
        "    const v0, 0x7f0401cc\n\n"
        "    invoke-virtual {p0, v0}, Lcom/google/android/apps/inputmethod/libs/theme/"
        "preference/ThemeSelectorActivity;->setContentView(I)V\n\n"
        "    invoke-static {p0}, Lcom/google/android/inputmethod/pinyin/"
        "ThemeSettingsInsetsCompat;->attachSelector(Landroid/app/Activity;)V\n\n"
        "    .line 4",
    )
    # A deliberate fixed/custom theme selection exits automatic mode. Merely
    # opening and cancelling the selector does not alter the mode.
    replace_once(
        theme_selector_activity,
        "    .prologue\n"
        "    .line 153\n"
        "    iget-object v0, p0, Lcom/google/android/apps/inputmethod/libs/theme/"
        "preference/ThemeSelectorActivity;->a:Lbdb;",
        "    .prologue\n"
        "    invoke-static {p0}, Lcom/google/android/inputmethod/pinyin/"
        "SystemAutoThemeCompat;->disable(Landroid/content/Context;)V\n\n"
        "    .line 153\n"
        "    iget-object v0, p0, Lcom/google/android/apps/inputmethod/libs/theme/"
        "preference/ThemeSelectorActivity;->a:Lbdb;",
    )
    replace_once(
        theme_selector_activity,
        "    .line 160\n"
        "    :cond_0\n"
        "    invoke-direct {p0, v0}, Lcom/google/android/apps/inputmethod/libs/theme/"
        "preference/ThemeSelectorActivity;->a(Lbaq;)V\n\n"
        "    .line 161\n"
        "    return-void",
        "    .line 160\n"
        "    :cond_0\n"
        "    invoke-direct {p0, v0}, Lcom/google/android/apps/inputmethod/libs/theme/"
        "preference/ThemeSelectorActivity;->a(Lbaq;)V\n\n"
        "    invoke-static {p0}, Lcom/google/android/inputmethod/pinyin/"
        "SystemAutoThemeCompat;->captureFixedTheme(Landroid/content/Context;)V\n\n"
        "    .line 161\n"
        "    return-void",
    )
    replace_once(
        theme_selector_activity,
        "    .line 202\n"
        "    invoke-static {p0}, Lamx;->a(Landroid/content/Context;)Lamx;",
        "    .line 202\n"
        "    invoke-static {p0}, Lcom/google/android/inputmethod/pinyin/"
        "SystemAutoThemeCompat;->disable(Landroid/content/Context;)V\n\n"
        "    invoke-static {p0}, Lamx;->a(Landroid/content/Context;)Lamx;",
    )
    # Custom-theme creation, edit and deletion stay in the original selector;
    # the slot transaction is captured only when the user navigates back.
    replace_once(
        theme_selector_activity,
        "    .line 246\n"
        "    invoke-direct {p0}, Lcom/google/android/apps/inputmethod/libs/theme/"
        "preference/ThemeSelectorActivity;->c()V\n\n"
        "    goto :goto_0",
        "    .line 246\n"
        "    invoke-direct {p0}, Lcom/google/android/apps/inputmethod/libs/theme/"
        "preference/ThemeSelectorActivity;->c()V\n\n"
        "    invoke-static {p0}, Lcom/google/android/inputmethod/pinyin/"
        "SystemAutoThemeCompat;->disable(Landroid/content/Context;)V\n\n"
        "    invoke-static {p0, p3}, Lcom/google/android/inputmethod/pinyin/"
        "SystemAutoThemeCompat;->reconcileCustomThemeEdit(Landroid/content/Context;"
        "Landroid/content/Intent;)V\n\n"
        "    invoke-static {p0}, Lcom/google/android/inputmethod/pinyin/"
        "SystemAutoThemeCompat;->captureFixedTheme(Landroid/content/Context;)V\n\n"
        "    goto :goto_0",
    )

    # Candidate expansion/collapse uses an 80 ms native translation animator.
    # API 36 can raise only that animation's View to the high frame-rate
    # category; both end and cancel flow through AnimatorListenerAdapter's
    # onAnimationEnd and release the request immediately.
    expand_listener = decoded / "smali/ass.smali"
    collapse_listener = decoded / "smali/ast.smali"
    replace_once(
        expand_listener,
        "    check-cast v0, Landroid/view/View;\n\n"
        "    .line 3\n"
        "    if-eqz v0, :cond_0",
        "    check-cast v0, Landroid/view/View;\n\n"
        "    const/4 v1, 0x1\n\n"
        "    invoke-static {v0, v1}, Lcom/google/android/inputmethod/pinyin/"
        "ViewFrameRateCompat;->requestHigh(Landroid/view/View;Z)V\n\n"
        "    .line 3\n"
        "    if-eqz v0, :cond_0",
    )
    replace_once(
        expand_listener,
        "    invoke-virtual {p1}, Landroid/animation/ObjectAnimator;->getTarget()"
        "Ljava/lang/Object;\n\n"
        "    .line 10",
        "    invoke-virtual {p1}, Landroid/animation/ObjectAnimator;->getTarget()"
        "Ljava/lang/Object;\n\n"
        "    move-result-object v0\n\n"
        "    check-cast v0, Landroid/view/View;\n\n"
        "    const/4 v1, 0x0\n\n"
        "    invoke-static {v0, v1}, Lcom/google/android/inputmethod/pinyin/"
        "ViewFrameRateCompat;->requestHigh(Landroid/view/View;Z)V\n\n"
        "    .line 10",
    )
    replace_once(
        collapse_listener,
        "    check-cast v0, Landroid/view/View;\n\n"
        "    .line 3\n"
        "    if-eqz v0, :cond_0",
        "    check-cast v0, Landroid/view/View;\n\n"
        "    const/4 v1, 0x1\n\n"
        "    invoke-static {v0, v1}, Lcom/google/android/inputmethod/pinyin/"
        "ViewFrameRateCompat;->requestHigh(Landroid/view/View;Z)V\n\n"
        "    const/4 v1, 0x0\n\n"
        "    .line 3\n"
        "    if-eqz v0, :cond_0",
    )
    replace_once(
        collapse_listener,
        "    check-cast v0, Landroid/view/View;\n\n"
        "    .line 13\n"
        "    if-eqz v0, :cond_0",
        "    check-cast v0, Landroid/view/View;\n\n"
        "    const/4 v1, 0x0\n\n"
        "    invoke-static {v0, v1}, Lcom/google/android/inputmethod/pinyin/"
        "ViewFrameRateCompat;->requestHigh(Landroid/view/View;Z)V\n\n"
        "    .line 13\n"
        "    if-eqz v0, :cond_0",
    )

    for helper_name in (
        "ViewFrameRateCompat.smali",
        "PagerFrameRateCompat.smali",
        "PagerSettleTargetCompat.smali",
        "InlineAutofillFeedbackCompat.smali",
        "NavigationBarCompat.smali",
        "ScrollTouchCompat.smali",
        "DictionaryRecoveryCompat.smali",
        "EdgeToEdgeCompat.smali",
        "EdgeToEdgeCompat$BottomInsetsListener.smali",
        "EdgeToEdgeCompat$ApplyInsetsRunnable.smali",
        "EdgeToEdgeCompat$InputViewAttachListener.smali",
        "EdgeToEdgeCompat$ImeInsetsListener.smali",
        "FloatingRebuild.smali",
        "FloatingRebuild$Rebuild.smali",
        "ImeNavigationColorCompat.smali",
        "ImeNavigationColorCompat$SyncRunnable.smali",
        "ImeSurfaceRendererCompat.smali",
        "ImeSurfaceRendererCompat$SyncRunnable.smali",
        "ImeSurfaceSliceDrawable.smali",
        "ThemeSettingsInsetsCompat.smali",
        "ThemeSettingsInsetsCompat$SystemBarsListener.smali",
        "SystemAutoThemeCompat.smali",
        "SensitiveClipboardCompat.smali",
        "SimplifiedTraditionalToggleKeyView.smali",
        "HeaderMenuBackgroundView.smali",
        "EnglishT9MultiTapIme.smali",
        "PairedPunctuationEnglishIme.smali",
        "FloatingKeyboardCompat.smali",
        "FloatingKeyboardHandle.smali",
        "FloatingKeyboardEditView.smali",
        "FloatingCardShadow.smali",
        "ClipboardDismissAlign.smali",
    ) + tuple(
        # Nested classes get their own files and their names depend on the Java sources, so they
        # are collected instead of listed: missing one is a ClassNotFoundException at runtime.
        path.name
        for path in sorted((ROOT / "patches/smali").glob("FloatingKeyboard*$*.smali"))
    ):
        helper_src = ROOT / "patches/smali" / helper_name
        helper_dst = decoded / "smali/com/google/android/inputmethod/pinyin" / helper_name
        if helper_dst.exists():
            raise RuntimeError(f"Refusing to overwrite existing helper: {helper_dst}")
        helper_dst.parent.mkdir(parents=True, exist_ok=True)
        shutil.copyfile(helper_src, helper_dst)

    ime_insets_listener = decoded / (
        "smali/com/google/android/inputmethod/pinyin/"
        "EdgeToEdgeCompat$ImeInsetsListener.smali"
    )

    # The user-image crop viewport must match the complete visual surface,
    # including the dynamically measured IME-owned navigation extension.
    crop_page = decoded / "smali/bcp.smali"
    replace_once(
        crop_page,
        "    invoke-static {v0, v4}, Lats;->b(Landroid/content/Context;"
        "[Lcom/google/android/apps/inputmethod/libs/framework/core/metadata/"
        "KeyboardViewDef$Type;)I\n\n"
        "    move-result v4\n\n"
        "    int-to-float v4, v4",
        "    invoke-static {v0, v4}, Lats;->b(Landroid/content/Context;"
        "[Lcom/google/android/apps/inputmethod/libs/framework/core/metadata/"
        "KeyboardViewDef$Type;)I\n\n"
        "    move-result v4\n\n"
        "    invoke-static {v1}, Lcom/google/android/inputmethod/pinyin/"
        "EdgeToEdgeCompat;->getNavigationBarBottomInset(Landroid/view/View;)I\n\n"
        "    move-result v5\n\n"
        "    invoke-static {v5}, Lcom/google/android/inputmethod/pinyin/"
        "EdgeToEdgeCompat;->stableNavigationHeightOr(I)I\n\n"
        "    move-result v5\n\n"
        "    add-int/2addr v4, v5\n\n"
        "    int-to-float v4, v4",
    )

    replace_once(
        ime_insets_listener,
        "    :done\n    invoke-static {}, Lcom/google/android/inputmethod/pinyin/"
        "EdgeToEdgeCompat;->refreshNavigationBarTheme()V\n\n"
        "    invoke-static {p1}, Lcom/google/android/inputmethod/pinyin/"
        "EdgeToEdgeCompat;->suppressNavigationBarContrast(Landroid/view/View;)V\n\n"
        "    return-object p2",
        "    :done\n    invoke-static {}, Lcom/google/android/inputmethod/pinyin/"
        "EdgeToEdgeCompat;->refreshNavigationBarTheme()V\n\n"
        "    invoke-static {p1}, Lcom/google/android/inputmethod/pinyin/"
        "EdgeToEdgeCompat;->suppressNavigationBarContrast(Landroid/view/View;)V\n\n"
        "    invoke-static {p1}, Lcom/google/android/inputmethod/pinyin/"
        "ImeNavigationColorCompat;->schedule(Landroid/view/View;)V\n\n"
        "    return-object p2",
    )

    auto_backup_helpers = sorted(
        list((ROOT / "patches/smali").glob("DictionaryAutoBackup*.smali"))
        + list((ROOT / "patches/smali").glob("DictionaryOperationsCompat*.smali"))
        + list((ROOT / "patches/smali").glob("DictionaryHealthStatusCompat*.smali"))
        + list((ROOT / "patches/smali").glob("LocalBackupImportActivity*.smali"))
    )
    if not auto_backup_helpers:
        raise RuntimeError("Missing generated dictionary auto-backup helpers")
    for helper_src in auto_backup_helpers:
        helper_dst = decoded / "smali/com/google/android/inputmethod/pinyin" / helper_src.name
        if helper_dst.exists():
            raise RuntimeError(f"Refusing to overwrite existing helper: {helper_dst}")
        shutil.copyfile(helper_src, helper_dst)

    rime_sync_src = ROOT / "patches/smali/rimesync"
    rime_sync_dst = decoded / "smali/com/google/android/inputmethod/pinyin/rimesync"
    if rime_sync_dst.exists():
        raise RuntimeError(f"Refusing to overwrite existing Rime synchronization: {rime_sync_dst}")
    if not rime_sync_src.is_dir():
        raise RuntimeError(f"Missing generated Rime synchronization Smali: {rime_sync_src}")
    shutil.copytree(rime_sync_src, rime_sync_dst)

    safety_src = ROOT / "patches/smali/dictsafety"
    safety_dst = decoded / "smali/com/google/android/inputmethod/pinyin/dictsafety"
    if safety_dst.exists():
        raise RuntimeError(f"Refusing to overwrite existing dictionary safety: {safety_dst}")
    if not safety_src.is_dir():
        raise RuntimeError(f"Missing generated dictionary safety Smali: {safety_src}")
    shutil.copytree(safety_src, safety_dst)

    paired_punctuation_src = ROOT / "patches/smali/pairauto"
    paired_punctuation_dst = decoded / (
        "smali/com/google/android/inputmethod/pinyin/pairauto"
    )
    if paired_punctuation_dst.exists():
        raise RuntimeError(
            f"Refusing to overwrite existing paired punctuation: {paired_punctuation_dst}"
        )
    if not paired_punctuation_src.is_dir():
        raise RuntimeError(f"Missing paired punctuation Smali: {paired_punctuation_src}")
    shutil.copytree(paired_punctuation_src, paired_punctuation_dst)

    # Register the paired-symbol processor ahead of every existing processor so it
    # sees the soft-key event before the decode and output processors. Without a
    # message_order table, the framework hands every message to all processors in
    # declaration order and stops at the first one that consumes it.
    paired_punctuation_processor = (
        '        <processor id="@id/ime_paired_punctuation_processor" '
        'class="com.google.android.inputmethod.pinyin.pairauto.PairedPunctuationProcessor" />\n'
    )
    for processor_name in (
        "processors_zh_cn_pinyin_qwerty.xml",
        "processors_zh_cn_pinyin_9key.xml",
        "processors_zh_cn_handwriting.xml",
        "processors_zh_cn_stroke.xml",
    ):
        processor_xml = decoded / "res/xml" / processor_name
        replace_once(
            processor_xml,
            '    <processors>\n',
            '    <processors>\n' + paired_punctuation_processor,
        )

    dictionary_fragment_src = ROOT / "patches/smali/DictionarySettingsFragment.smali"
    dictionary_fragment_dst = decoded / (
        "smali/com/google/android/apps/inputmethod/pinyin/preference/"
        "DictionarySettingsFragment.smali"
    )
    if not dictionary_fragment_dst.exists():
        raise RuntimeError(f"Missing dictionary settings fragment: {dictionary_fragment_dst}")
    shutil.copyfile(dictionary_fragment_src, dictionary_fragment_dst)

    first_run_helpers = (
        (
            "FirstRunNavigationCompat.smali",
            "smali/com/google/android/apps/inputmethod/pinyin/firstrun/"
            "FirstRunNavigationCompat.smali",
        ),
        (
            "FirstRunSinglePage.smali",
            "smali/com/google/android/apps/inputmethod/pinyin/firstrun/"
            "FirstRunSinglePage.smali",
        ),
        (
            "FirstRunInsetsListener.smali",
            "smali/com/google/android/inputmethod/pinyin/firstrun/"
            "FirstRunInsetsListener.smali",
        ),
        (
            "NonSwipeableFirstRunViewPager.smali",
            "smali/com/google/android/apps/inputmethod/libs/framework/firstrun/"
            "NonSwipeableFirstRunViewPager.smali",
        ),
        (
            "FirstRunStateCompat.smali",
            "smali/com/google/android/inputmethod/pinyin/firstrun/"
            "FirstRunStateCompat.smali",
        ),
        (
            "FirstRunRoutingCompat.smali",
            "smali/com/google/android/inputmethod/pinyin/firstrun/"
            "FirstRunRoutingCompat.smali",
        ),
        (
            "Md3SettingsCompat.smali",
            "smali/com/google/android/inputmethod/pinyin/Md3SettingsCompat.smali",
        ),
        (
            "PasswordBodyView.smali",
            "smali/com/google/android/inputmethod/pinyin/PasswordBodyView.smali",
        ),
        (
            "Md3SwitchView.smali",
            "smali/com/google/android/inputmethod/pinyin/Md3SwitchView.smali",
        ),
        (
            "Md3SwitchView$AnimatorUpdateListener.smali",
            "smali/com/google/android/inputmethod/pinyin/"
            "Md3SwitchView$AnimatorUpdateListener.smali",
        ),
    )
    for helper_name, relative_destination in first_run_helpers:
        helper_src = ROOT / "patches/smali" / helper_name
        helper_dst = decoded / relative_destination
        if helper_dst.exists():
            raise RuntimeError(f"Refusing to overwrite existing helper: {helper_dst}")
        helper_dst.parent.mkdir(parents=True, exist_ok=True)
        shutil.copyfile(helper_src, helper_dst)

    # Inline autofill ships as a class plus however many anonymous classes the compiler
    # happened to emit; listing them by hand silently drops new ones at runtime.
    autofill_sources = sorted((ROOT / "patches/smali").glob("InlineAutofillCompat*.smali"))
    if not autofill_sources:
        raise RuntimeError("Missing InlineAutofillCompat Smali")
    for helper_src in autofill_sources:
        helper_dst = decoded / (
            "smali/com/google/android/inputmethod/pinyin/" + helper_src.name
        )
        if helper_dst.exists():
            raise RuntimeError(f"Refusing to overwrite existing helper: {helper_dst}")
        helper_dst.parent.mkdir(parents=True, exist_ok=True)
        shutil.copyfile(helper_src, helper_dst)

    header_platform_src = ROOT / "patches/smali/headerplatform"
    header_platform_dst = decoded / (
        "smali/com/google/android/inputmethod/pinyin/headerplatform"
    )
    if header_platform_dst.exists():
        raise RuntimeError(
            f"Refusing to overwrite existing Header platform: {header_platform_dst}"
        )
    if not header_platform_src.is_dir():
        raise RuntimeError(f"Missing Header platform Smali: {header_platform_src}")
    shutil.copytree(header_platform_src, header_platform_dst)
    from header_motion_patches import apply_header_motion
    apply_header_motion(decoded)
    from handwriting_animation_patches import apply_handwriting_animation
    apply_handwriting_animation(decoded)
    from floating_toolbar_patches import apply_floating_toolbar
    apply_floating_toolbar(decoded)
    apply_floating_access_point(decoded)

    # The bar only renders the entry; a tap needs a handler to claim its id. Registered where the
    # stock service finishes building its access point manager, so the instance already exists.
    replace_once(
        decoded / (
            "smali/com/google/android/apps/inputmethod/libs/framework/core/"
            "GoogleInputMethodService.smali"
        ),
        _L255 + _RECYCLE + _L258,
        _L255 + _RECYCLE + _L258 + _REGISTER,
    )
    replace_once(
        decoded / (
            "smali/com/google/android/apps/inputmethod/libs/framework/core/"
            "AccessPointsManager.smali"
        ),
        _METHOD_AP_STATIC,
        _COLLAPSE_BRIDGE + _METHOD_AP_STATIC,
    )

    # Project-owned compat classes. Generated by generate_floating_keyboard_smali.py, so the
    # checked-in copies under patches/smali are the contract. Anonymous and nested classes each
    # compile to their own file, so everything at the top level is copied rather than a fixed list.
    compat_src = ROOT / "patches/smali"
    compat_dst = decoded / "smali/com/google/android/inputmethod/pinyin"
    compat_files = [
        source
        for source in sorted(compat_src.glob("*.smali"))
        if source.name.startswith(COMPAT_CLASS_PREFIXES)
    ]
    if not compat_files:
        raise RuntimeError(f"Missing compat Smali under: {compat_src}")
    for source in compat_files:
        shutil.copyfile(source, compat_dst / source.name)

    # API 30 bridge uses the official AndroidX Inline UI style Bundle protocol.
    # These classes are isolated from API 17–29 startup and are only resolved by
    # InlineAutofillCompat after the existing SDK gate.
    androidx_inline_src = ROOT / "patches/smali/androidx-inline/androidx"
    androidx_inline_dst = decoded / "smali/androidx"
    if androidx_inline_dst.exists():
        raise RuntimeError(f"Refusing to overwrite AndroidX Inline UI: {androidx_inline_dst}")
    if not androidx_inline_src.is_dir():
        raise RuntimeError(f"Missing AndroidX Inline UI Smali: {androidx_inline_src}")
    shutil.copytree(androidx_inline_src, androidx_inline_dst)

    candidate_src = ROOT / "patches/smali/ClipboardCandidateCompat.smali"
    candidate_dst = decoded / (
        "smali/com/google/android/apps/inputmethod/libs/framework/core/"
        "ClipboardCandidateCompat.smali"
    )
    if candidate_dst.exists():
        raise RuntimeError(f"Refusing to overwrite existing helper: {candidate_dst}")
    shutil.copyfile(candidate_src, candidate_dst)

    mode = "debuggable audit" if debuggable else "release-like"
    print(
        f"Applied Google Pinyin compatibility 4.5.2 to {decoded} "
        f"({application_id}, {mode})"
    )


def main() -> None:
    parser = argparse.ArgumentParser()
    parser.add_argument("decoded", type=Path, help="apktool decoded directory")
    parser.add_argument(
        "--application-id",
        default=FORMAL_APPLICATION_ID,
        help="application ID for coexistence builds",
    )
    parser.add_argument(
        "--debuggable",
        action="store_true",
        help="enable Android debugging for an isolated non-formal audit ID",
    )
    parser.add_argument(
        "--research",
        action="store_true",
        help="also deploy the research probes; never use this for a release",
    )
    parser.add_argument("--version-name", default="2.0.2")
    parser.add_argument("--version-code", type=int, default=4520387)
    args = parser.parse_args()
    apply(
        args.decoded.resolve(),
        args.application_id,
        args.debuggable,
        args.version_name,
        args.version_code,
        args.research,
    )


if __name__ == "__main__":
    main()
