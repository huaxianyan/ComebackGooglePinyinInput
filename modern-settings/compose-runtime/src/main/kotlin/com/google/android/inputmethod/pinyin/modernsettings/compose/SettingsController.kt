package com.google.android.inputmethod.pinyin.modernsettings.compose

import android.content.Intent

/** Coordinates typed persistence and one-shot platform effects without owning Compose state. */
class SettingsController(
    private val repository: LegacySettingsRepository,
    private val previewEffects: SettingsPreviewEffects,
) {
    fun read(): SettingsSnapshot = repository.readSnapshot()

    fun setDynamicColorEnabled(enabled: Boolean): SettingsSnapshot =
        repository.setDynamicColorEnabled(enabled)

    fun setSystemAutoThemeEnabled(enabled: Boolean): SettingsSnapshot =
        repository.setSystemAutoThemeEnabled(enabled)

    fun applyTheme(themeValue: String): SettingsSnapshot =
        repository.applyTheme(themeValue)

    fun assignThemeSlotFollowingSystem(
        slot: ThemeSelectionSlot,
        themeValue: String,
    ): SettingsSnapshot = repository.assignThemeSlotFollowingSystem(slot, themeValue)

    fun applyCustomTheme(fileName: String): SettingsSnapshot =
        repository.applyCustomTheme(fileName)

    fun deleteUserTheme(themeValue: String): SettingsSnapshot =
        repository.deleteUserTheme(themeValue)

    fun applyCustomThemeEditResult(data: Intent?): SettingsSnapshot =
        repository.applyCustomThemeEditResult(data)

    fun setLauncherIconVisible(visible: Boolean): SettingsSnapshot =
        repository.setLauncherIconVisible(visible)

    fun setSoundEnabled(enabled: Boolean): SettingsSnapshot =
        repository.setSoundEnabled(enabled)

    fun setVolumePercent(percent: Int): SettingsSnapshot {
        val snapshot = repository.setVolumePercent(percent)
        previewEffects.previewVolume(percent)
        return snapshot
    }

    fun restoreVolumeDefault(): SettingsSnapshot = repository.restoreVolumeDefault()

    fun setVibrationEnabled(enabled: Boolean): SettingsSnapshot =
        repository.setVibrationEnabled(enabled)

    fun setOneHandedModeIndex(index: Int): SettingsSnapshot =
        repository.setOneHandedModeIndex(index)

    fun setFloatingKeyboardEnabled(enabled: Boolean): SettingsSnapshot =
        repository.setFloatingKeyboardEnabled(enabled)

    fun resetFloatingGeometry(): SettingsSnapshot =
        repository.resetFloatingGeometry()

    fun setIdleFadeEnabled(enabled: Boolean): SettingsSnapshot =
        repository.setIdleFadeEnabled(enabled)

    fun setFollowsPortraitInLandscape(enabled: Boolean): SettingsSnapshot =
        repository.setFollowsPortraitInLandscape(enabled)

    fun setPinyinSchemeIndex(index: Int): SettingsSnapshot =
        repository.setPinyinSchemeIndex(index)

    fun setEnglishT9MultitapIntervalIndex(index: Int): SettingsSnapshot =
        repository.setEnglishT9MultitapIntervalIndex(index)

    fun setGestureInputEnabled(enabled: Boolean): SettingsSnapshot =
        repository.setGestureInputEnabled(enabled)

    fun setBoolean(
        contract: BooleanSettingContract,
        enabled: Boolean,
    ): SettingsSnapshot = repository.setBoolean(contract, enabled)

    fun setVibrationDuration(milliseconds: Int): SettingsSnapshot {
        val snapshot = repository.setVibrationDuration(milliseconds)
        previewEffects.previewVibration(milliseconds)
        return snapshot
    }

    fun restoreVibrationDefault(): SettingsSnapshot =
        repository.restoreVibrationDefault()

    fun setKeyboardHeightIndex(index: Int): SettingsSnapshot =
        repository.setKeyboardHeightIndex(index)

    fun setSlideSensitivityIndex(index: Int): SettingsSnapshot =
        repository.setSlideSensitivityIndex(index)

    fun setLongPressDelay(milliseconds: Int): SettingsSnapshot =
        repository.setLongPressDelay(milliseconds)

    fun restoreLongPressDefault(): SettingsSnapshot =
        repository.restoreLongPressDefault()

    fun setHandwritingTimeoutIndex(index: Int): SettingsSnapshot =
        repository.setHandwritingTimeoutIndex(index)

    fun setHandwritingStrokeWidthIndex(index: Int): SettingsSnapshot =
        repository.setHandwritingStrokeWidthIndex(index)
}
