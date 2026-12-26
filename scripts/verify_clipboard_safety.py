"""Gate: clipboard history stays local, never logs payloads, and masks sensitive clips.

The clipboard panel is the one place in this project that keeps user input on disk on purpose.
That makes the safety boundary easy to break with a harmless-looking edit: a new log line with
the clip text, a sync helper someone adds later, or a mask rule that drifts from the researched
model. This gate pins the parts that must stay true.
"""

from __future__ import annotations

import re
import sys
from pathlib import Path

ROOT = Path(__file__).resolve().parent.parent
BASE = ROOT / "patches/java/com/google/android/inputmethod/pinyin"
HISTORY = BASE / "ClipboardHistoryCompat.java"
PANEL = BASE / "ClipboardPanelCompat.java"
ACCESS_POINT = BASE / "ClipboardAccessPointHandler.java"
SENSITIVE = BASE / "SensitiveClipboardCompat.java"
SETTINGS_SCREEN = (
    ROOT / "modern-settings/compose-runtime/src/main/kotlin/com/google/android/inputmethod/"
    "pinyin/modernsettings/compose/ClipboardSettingsScreen.kt"
)
INPUT_SETTINGS_SCREEN = (
    ROOT / "modern-settings/compose-runtime/src/main/kotlin/com/google/android/inputmethod/"
    "pinyin/modernsettings/compose/InputSettingsScreens.kt"
)
KEYBOARD_SETTINGS_SCREEN = (
    ROOT / "modern-settings/compose-runtime/src/main/kotlin/com/google/android/inputmethod/"
    "pinyin/modernsettings/compose/KeyboardSettingsScreens.kt"
)
ENHANCEMENT_SETTINGS_SCREEN = (
    ROOT / "modern-settings/compose-runtime/src/main/kotlin/com/google/android/inputmethod/"
    "pinyin/modernsettings/compose/EnhancementSettingsScreen.kt"
)
PRUNER = (
    ROOT / "modern-settings/compose-runtime/src/main/kotlin/com/google/android/inputmethod/"
    "pinyin/modernsettings/compose/ClipboardHistoryPruner.kt"
)
APPLY_PATCHES = ROOT / "scripts/apply_patches.py"

FORBIDDEN_STORAGE = (
    "getExternalStorage", "Environment", "MediaStore", "FileOutputStream", "openFileOutput",
    "SQLiteDatabase", "ContentResolver.insert", "getExternalFilesDir", "openOrCreateDatabase",
    "writeBytes", "java.io.File",
)
FORBIDDEN_NETWORK = (
    "HttpURLConnection", "OkHttp", "Socket", "Firebase", "Drive", "http://", "https://",
    "java.net", "URL(",
)


def read(path: Path) -> str:
    return path.read_text(encoding="utf-8")


def check_local_only(history: str, panel: str, others: dict[str, str]) -> list[str]:
    problems = []
    sources = {"ClipboardHistoryCompat": history, "ClipboardPanelCompat": panel, **others}
    for name, text in sources.items():
        for token in FORBIDDEN_STORAGE:
            if token in text:
                problems.append(f"{name} reaches outside app-private storage: {token}")
        for token in FORBIDDEN_NETWORK:
            if token in text:
                problems.append(f"{name} contains network or cloud access: {token}")
    if "getSharedPreferences" not in history:
        problems.append("ClipboardHistoryCompat no longer persists through SharedPreferences")
    return problems


def check_backup_exclusion(
    apply_patches: str, history: str, settings: str
) -> list[str]:
    problems = []
    java_prefs = re.search(r'PREFERENCES\s*=\s*"([^"]+)"', history)
    kotlin_prefs = re.search(r'CLIPBOARD_PREFERENCES\s*=\s*"([^"]+)"', settings)
    if not java_prefs or not kotlin_prefs or java_prefs.group(1) != kotlin_prefs.group(1):
        problems.append("clipboard preferences name differs between history and settings")
        return problems
    prefs_file = kotlin_prefs.group(1) + ".xml"
    for token in (
        "fullBackupContent",
        "dataExtractionRules",
        "clipboard_backup_rules.xml",
        "clipboard_data_extraction_rules.xml",
        prefs_file,
        "full-backup-content",
        "cloud-backup",
        "device-transfer",
        "sharedpref",
    ):
        if token not in apply_patches:
            problems.append(f"clipboard history is missing backup exclusion token: {token}")
    exclude = f'<exclude domain="sharedpref" path="{prefs_file}" />'
    if apply_patches.count(exclude) < 3:
        problems.append("clipboard preferences are not excluded from backup, cloud and transfer")
    return problems


def check_logs_carry_no_payload(sources: dict[str, str]) -> list[str]:
    problems = []
    pattern = re.compile(r"Log\.[a-z]\([^;]*\);")
    for name, text in sources.items():
        for match in pattern.finditer(text):
            call = match.group(0)
            # Only payload lengths are allowed; erase length expressions before scanning variables.
            stripped = re.sub(r"[A-Za-z_][\w.]*\.length\s*\(\)", "LEN", call)
            if re.search(
                r"\bvalue\b|\bentry\.text\b|\bpayload\b|\bclipData\b|getPrimaryClip|getText\s*\(",
                stripped,
            ):
                problems.append(f"{name} logs clip content: {call[:100]}")
    return problems


def check_sensitive_rules(
    history: str, panel: str, sensitive: str, settings: str
) -> list[str]:
    problems = []
    if "SensitiveClipboardCompat.isSourceSensitive(" not in history:
        problems.append(
            "ClipboardHistoryCompat must reuse SensitiveClipboardCompat.isSourceSensitive for API guards"
        )
    if "getExtras(" in history or "EXTRA_IS_SENSITIVE" in history:
        problems.append("ClipboardHistoryCompat reads ClipDescription extras without an API guard")
    if re.search(r"Log\.\w+\([^;]*\.length\(", history):
        problems.append("ClipboardHistoryCompat logs clipboard length")
    if not re.search(r"if \(sensitive\)\s*\{\s*(//[^\n]*\n\s*)*[\s\S]{0,240}?return;", history):
        problems.append("source-marked sensitive clips are not rejected before capture")
    if "if (!enabled" not in history:
        problems.append("ClipboardHistoryCompat capture is not gated by the history switch")
    if "addPrimaryClipChangedListener" not in history or "removePrimaryClipChangedListener" not in history:
        problems.append("ClipboardHistoryCompat must add and remove the clipboard listener")
    if 'ENABLED_KEY = "enabled"' not in settings or "putBoolean(ENABLED_KEY" not in settings:
        problems.append("ClipboardSettingsScreen lost the clipboard history switch")
    if "KEY_CAPACITY" not in history or "entries.size() > capacity" not in history:
        problems.append("ClipboardHistoryCompat no longer enforces the configured history limit")
    if "!entries.get(index).pinned" not in history:
        problems.append("ClipboardHistoryCompat capacity eviction must skip pinned entries")
    if "KEY_RETENTION" not in history or "prune(System.currentTimeMillis());" not in history:
        problems.append("ClipboardHistoryCompat must prune when retention changes")
    if (
        'CAPACITY_KEY = "capacity"' not in settings
        or "putInt(CAPACITY_KEY" not in settings
        or settings.count("EnumeratedListSetting(") < 2
        or "modern_settings_clipboard_retention_title" not in settings
        or "modern_settings_clipboard_capacity_title" not in settings
    ):
        problems.append("ClipboardSettingsScreen lost the history limit options")
    if "pruneClipboardEntries(" not in settings or "trimStoredHistory(" not in settings:
        problems.append("ClipboardSettingsScreen must trim stored history without the IME listener")
    if "AlertDialog" not in settings or "clipboard_clear_confirm_action" not in settings:
        problems.append("ClipboardSettingsScreen clear action lost its confirmation")

    if "SensitiveClipboardCompat.isPasswordEditor(" not in panel:
        problems.append("ClipboardPanelCompat must reuse SensitiveClipboardCompat.isPasswordEditor")
    if "SensitiveClipboardCompat.mask(" not in panel:
        problems.append("ClipboardPanelCompat must reuse SensitiveClipboardCompat.mask")
    if "masked || entry.sensitive" not in panel:
        problems.append("ClipboardPanelCompat no longer masks source-marked entries")
    if not re.search(
        r"SensitiveClipboardCompat\.mask\(entry\.text\)\s*:\s*entry\.text", panel
    ):
        problems.append("ClipboardPanelCompat no longer masks hidden entries at render time")
    if "hideText && !isRevealed" not in panel:
        problems.append("ClipboardPanelCompat revealed entries no longer follow the hide rule")
    if "commitText(entry.text" not in panel:
        problems.append("ClipboardPanelCompat no longer submits the original payload")
    for fragment in (
        "enable_sound_on_keypress",
        "enable_vibrate_on_keypress",
        '"sound_volume"',
        '"vibration_duration"',
        "AudioManager.FX_KEY_CLICK",
        "vibrator.vibrate((long) duration)",
        "setSoundEffectsEnabled(false)",
        "setHapticFeedbackEnabled(false)",
    ):
        if fragment not in panel:
            problems.append(f"ClipboardPanelCompat lost native key feedback contract: {fragment}")
    if panel.count("bindClick(") < 12 or "new FeedbackClickListener(" not in panel:
        problems.append("ClipboardPanelCompat clickables must use the feedback listener wrapper")
    if ".setOnClickListener(new View.OnClickListener" in panel:
        problems.append("ClipboardPanelCompat has a click listener outside the feedback wrapper")
    if ".setOnLongClickListener(new View.OnLongClickListener" in panel:
        problems.append("ClipboardPanelCompat has a long-click listener outside the feedback wrapper")
    for fragment in (
        "trashParams.gravity = Gravity.END | Gravity.CENTER_VERTICAL",
        "trashParams.rightMargin = dp(context, 6 + HEADER_TRAILING_SPACING_DP)",
        "closeParams.gravity = Gravity.END | Gravity.CENTER_VERTICAL",
        "closeParams.rightMargin = dp(context, 6)",
        "if (ClipboardHistoryCompat.snapshot().isEmpty()) return;",
        '"key_pos_header_voice", "softkey_hide_keyboard", "key_pos_del", "key_pos_move_cursor"',
        '"keyboard_header_height", "dimen"',
        "bar.getViewTreeObserver().addOnPreDrawListener(new ViewTreeObserver.OnPreDrawListener()",
    ):
        if fragment not in panel:
            problems.append(f"ClipboardPanelCompat header layout or empty trash guard regressed: {fragment}")
    if "bar.post(new Runnable()" in panel:
        problems.append("ClipboardPanelCompat defers header alignment past the first draw")
    if (
        panel.count('keyFeedbackButton(context, "ic_clipboard_panel_trash"') != 1
        or panel.count('keyFeedbackButton(context, "ic_clipboard_panel_close"') != 1
    ):
        problems.append("ClipboardPanelCompat header buttons lost full-bounds key feedback")
    for fragment in (
        "private static ImageButton keyFeedbackButton(Context context, String name, int tint)",
        "StateListDrawable feedback = new StateListDrawable()",
        "new int[]{android.R.attr.state_pressed}",
        "new ColorDrawable(withAlpha(textColor(context), 0.10f))",
        "new ColorDrawable(0x00000000)",
    ):
        if fragment not in panel:
            problems.append(f"ClipboardPanelCompat key feedback regressed: {fragment}")
    if "android.R.attr.selectableItemBackgroundBorderless" not in panel:
        problems.append("ClipboardPanelCompat lost borderless feedback for non-header controls")
    if "clipboard_panel_sensitive_content_desc" not in panel:
        problems.append("ClipboardPanelCompat lost the generic content description for masked cards")
    if re.search(r"[\u4e00-\u9fff]", panel):
        problems.append("ClipboardPanelCompat hardcodes Chinese copy instead of resources")
    panel_keys = (
        "clipboard_panel_title",
        "clipboard_panel_selected_count",
        "clipboard_panel_clear_all",
        "clipboard_panel_done",
        "clipboard_panel_clear_confirm_title",
        "clipboard_panel_clear_confirm_message",
        "clipboard_panel_cancel",
        "clipboard_panel_clear",
        "clipboard_panel_section_pinned",
        "clipboard_panel_section_recent",
        "clipboard_panel_sensitive_content_desc",
        "clipboard_panel_hide_revealed",
        "clipboard_panel_show_revealed",
        "clipboard_panel_empty_hint",
    )
    resource_root = ROOT / "patches/res"
    for locale in ("values", "values-zh", "values-zh-rTW", "values-zh-rHK"):
        path = resource_root / locale / "clipboard_panel.xml"
        if not path.is_file():
            problems.append(f"ClipboardPanel resources missing: {locale}")
            continue
        text = read(path)
        for key in panel_keys:
            if f'name="{key}"' not in text:
                problems.append(f"ClipboardPanel resources missing {key} in {locale}")
        if locale == "values" and re.search(r"[\u4e00-\u9fff]", text):
            problems.append("default ClipboardPanel resources must be English")
    if "WeakReference<InputMethodService>" not in panel:
        problems.append("ClipboardPanelCompat must not keep a static strong service reference")
    if "private static InputMethodService service;" in panel:
        problems.append("ClipboardPanelCompat still holds a static strong service field")
    if "getApplicationLocales()" not in panel or "createConfigurationContext(config)" not in panel:
        problems.append("ClipboardPanelCompat does not apply the app language override")
    java_text = re.search(r"MAX_TEXT_LENGTH\s*=\s*(\d+)", history)
    java_total = re.search(r"MAX_TOTAL_TEXT_LENGTH\s*=\s*(\d+)", history)
    if not java_text or not java_total:
        problems.append("ClipboardHistoryCompat lost its text-length or total-length cap")
    else:
        pruner = read(PRUNER)
        kotlin_text = re.search(r"MAX_CLIPBOARD_TEXT_LENGTH\s*=\s*(\d+)", pruner)
        kotlin_total = re.search(r"MAX_CLIPBOARD_TOTAL_TEXT_LENGTH\s*=\s*(\d+)", pruner)
        if not kotlin_text or kotlin_text.group(1) != java_text.group(1):
            problems.append("clipboard text length cap drifts between Java and Kotlin")
        if not kotlin_total or kotlin_total.group(1) != java_total.group(1):
            problems.append("clipboard total text cap drifts between Java and Kotlin")
    if "normalizeClipboardRetention(" not in pruner or "normalizeRetention(" not in history:
        problems.append("clipboard retention values are not normalized in both layers")
    for fragment in ("UserManager", "isUserUnlocked()", "ACTION_USER_UNLOCKED"):
        if fragment not in history:
            problems.append(f"clipboard history lacks Direct Boot guard: {fragment}")
    floating = read(BASE / "FloatingKeyboardCompat.java")
    for fragment in ("isUserLocked(", "isUserUnlocked()", "LOCKED_PREFERENCES"):
        if fragment not in floating:
            problems.append(f"floating keyboard lacks Direct Boot preferences fallback: {fragment}")
    theme = read(BASE / "SystemAutoThemeCompat.java")
    for fragment in ("isUserLocked(", "isUserUnlocked()"):
        if fragment not in theme:
            problems.append(f"system auto theme lacks Direct Boot guard: {fragment}")
    if "LOCKED_PREFERENCES" in theme:
        problems.append("system auto theme keeps anonymous fallback classes that the Smali generator does not package")
    guard = read(BASE / "dictsafety/DictionarySafetyGuard.java")
    if "isUserUnlocked()" not in guard:
        problems.append("dictionary safety request lacks Direct Boot guard")
    first_run = read(ROOT / "patches/smali/FirstRunStateCompat.smali")
    for fragment in ("isUserLocked", "isUserUnlocked"):
        if fragment not in first_run:
            problems.append(f"first run state lacks Direct Boot guard: {fragment}")
    for fragment in (
        "if-eqz p0, :unlocked",
        "if-eqz v0, :unlocked",
        "if-lt v0, v1, :unlocked",
        ":unlocked\n    const/4 v0, 0x0",
        ":locked\n    const/4 v0, 0x1",
    ):
        if fragment not in first_run:
            problems.append(f"first run isUserLocked branch is unsafe: missing {fragment}")
    for bad in ("if-nez p0, :unlocked", "if-nez v0, :unlocked"):
        if bad in first_run:
            problems.append(f"first run isUserLocked branch is inverted: {bad}")
    for extra in (
        BASE / "SimplifiedTraditionalToggleKeyView.java",
        BASE / "HeaderMenuBackgroundView.java",
        BASE / "DictionaryAutoBackupCompat.java",
    ):
        text = read(extra)
        for fragment in ("isUserLocked(", "isUserUnlocked()"):
            if fragment not in text:
                problems.append(f"{extra.name} lacks Direct Boot guard: {fragment}")
    for view_name in ("SimplifiedTraditionalToggleKeyView.java", "HeaderMenuBackgroundView.java"):
        if "ensurePreferencesBound" not in read(BASE / view_name):
            problems.append(f"{view_name} lacks post-unlock preference rebinding")
    if "syncPreference" not in read(ROOT / "patches/smali/pairauto/PairedPunctuationProcessor.smali"):
        problems.append("paired punctuation processor lacks post-unlock preference reload")
    if "isUserUnlocked()" not in read(BASE / "InlineAutofillCompat.java"):
        problems.append("inline autofill lacks Direct Boot guard")
    for extra in (
        ROOT / "patches/smali/pairauto/PairedPunctuationProcessor.smali",
        ROOT / "patches/smali/pairauto/PairedPunctuationHook.smali",
        ROOT / "patches/smali/EnglishT9MultiTapIme.smali",
    ):
        text = read(extra)
        required = (
            ("isUserLocked", "isUserUnlocked()")
            if extra.name == "PairedPunctuationHook.smali"
            else ("isUserLocked",)
        )
        for fragment in required:
            if fragment not in text:
                problems.append(f"{extra.name} lacks Direct Boot guard: {fragment}")

    if not re.search(r"MAX_MASK_CODE_UNITS\s*=\s*32", sensitive):
        problems.append("SensitiveClipboardCompat mask is no longer bounded to 32 code units")
    if "\\u2022" not in sensitive:
        problems.append("SensitiveClipboardCompat mask dropped the bullet character")
    if not re.search(r"variation\s*==\s*0x80\s*\|\|\s*variation\s*==\s*0xe0", sensitive):
        problems.append("SensitiveClipboardCompat lost a text password variation (0x80/0xe0)")
    if "variation == 0x10" not in sensitive:
        problems.append("SensitiveClipboardCompat lost the number password variation (0x10)")
    if re.search(r"variation\s*==\s*0x90", sensitive):
        problems.append("visible password fields must not be force-masked")
    if "isPasswordInputType" not in sensitive:
        problems.append("SensitiveClipboardCompat lost its input-type helper")
    return problems


def main() -> int:
    history = read(HISTORY)
    panel = read(PANEL)
    access_point = read(ACCESS_POINT)
    sensitive = read(SENSITIVE)
    settings = read(SETTINGS_SCREEN)
    input_settings = read(INPUT_SETTINGS_SCREEN)
    keyboard_settings = read(KEYBOARD_SETTINGS_SCREEN)
    enhancement_settings = read(ENHANCEMENT_SETTINGS_SCREEN)
    apply_patches = read(APPLY_PATCHES)
    problems = []
    if "SettingsRoute.Clipboard" in input_settings:
        problems.append("Clipboard settings must live under enhancements, not input settings")
    if "SettingsRoute.Clipboard" not in enhancement_settings:
        problems.append("Clipboard settings must be reachable from the enhancements page")
    if "SettingsRoute.Clipboard" in keyboard_settings:
        problems.append("Clipboard settings must not live under appearance and layout")
    if "QuickBarSettingsLinkRow(" not in settings:
        problems.append("Clipboard settings must link directly to quick toolbar settings")
    problems += check_local_only(
        history,
        panel,
        {
            "ClipboardAccessPointHandler": access_point,
            "SensitiveClipboardCompat": sensitive,
            "ClipboardSettingsScreen": settings,
        },
    )
    problems += check_backup_exclusion(apply_patches, history, settings)
    problems += check_logs_carry_no_payload(
        {
            "ClipboardHistoryCompat": history,
            "ClipboardPanelCompat": panel,
            "ClipboardAccessPointHandler": access_point,
            "SensitiveClipboardCompat": sensitive,
            "ClipboardSettingsScreen": settings,
        }
    )
    problems += check_sensitive_rules(history, panel, sensitive, settings)
    if problems:
        for problem in problems:
            print(f"FAIL: {problem}")
        return 1
    print("OK: clipboard history is local-only, logs no payloads, and masks sensitive entries")
    return 0


if __name__ == "__main__":
    raise SystemExit(main())
