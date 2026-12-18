package com.google.android.inputmethod.pinyin.modernsettings.compose

import android.content.Context
import android.content.SharedPreferences
import androidx.compose.foundation.layout.fillMaxWidth
import androidx.compose.foundation.lazy.LazyColumn
import androidx.compose.material.icons.Icons
import androidx.compose.material.icons.automirrored.filled.ArrowBack
import androidx.compose.material3.AlertDialog
import androidx.compose.material3.Icon
import androidx.compose.material3.IconButton
import androidx.compose.material3.Scaffold
import androidx.compose.material3.Text
import androidx.compose.material3.TextButton
import androidx.compose.material3.TopAppBar
import androidx.compose.runtime.Composable
import androidx.compose.runtime.getValue
import androidx.compose.runtime.mutableIntStateOf
import androidx.compose.runtime.mutableLongStateOf
import androidx.compose.runtime.mutableStateOf
import androidx.compose.runtime.remember
import androidx.compose.runtime.saveable.rememberSaveable
import androidx.compose.runtime.setValue
import androidx.compose.ui.Modifier
import androidx.compose.ui.platform.LocalContext
import androidx.compose.ui.res.stringResource

/**
 * Clipboard history retention and clearing, stored in the same preferences file the input method
 * reads. The input method watches the entries key, so the clear button reaches the live list too.
 */
private const val CLIPBOARD_PREFERENCES = "clipboard_history_preferences"
private const val ENABLED_KEY = "enabled"
private const val RETENTION_KEY = "retention_ms"
private const val CAPACITY_KEY = "capacity"
private const val ENTRIES_KEY = "entries"
private const val DEFAULT_RETENTION_MS = 3_600_000L
private const val DEFAULT_CAPACITY = 50

@Composable
internal fun ClipboardSettingsScreen(onNavigateBack: () -> Unit, onOpenQuickBar: () -> Unit) {
    val context = LocalContext.current
    val preferences = remember {
        context.getSharedPreferences(CLIPBOARD_PREFERENCES, Context.MODE_PRIVATE)
    }
    var enabled by remember {
        mutableStateOf(preferences.getBoolean(ENABLED_KEY, true))
    }
    var retention by remember {
        mutableLongStateOf(
            normalizeClipboardRetention(
                preferences.getLong(RETENTION_KEY, DEFAULT_RETENTION_MS),
            ),
        )
    }
    val capacityValues = listOf(20, 50, 100, 200)
    var capacity by remember {
        mutableIntStateOf(
            preferences.getInt(CAPACITY_KEY, DEFAULT_CAPACITY)
                .takeIf { it in capacityValues } ?: DEFAULT_CAPACITY,
        )
    }
    var confirmClear by rememberSaveable { mutableStateOf(false) }
    val retentionValues = listOf(3_600_000L, 21_600_000L, 86_400_000L, 0L)
    val retentionLabels = listOf(
        stringResource(R.string.modern_settings_clipboard_retention_1h),
        stringResource(R.string.modern_settings_clipboard_retention_6h),
        stringResource(R.string.modern_settings_clipboard_retention_24h),
        stringResource(R.string.modern_settings_clipboard_retention_forever),
    )
    val retentionIndex = retentionValues.indexOf(retention).takeIf { it >= 0 } ?: 0
    val capacityLabels = listOf(
        stringResource(R.string.modern_settings_clipboard_capacity_20),
        stringResource(R.string.modern_settings_clipboard_capacity_50),
        stringResource(R.string.modern_settings_clipboard_capacity_100),
        stringResource(R.string.modern_settings_clipboard_capacity_200),
    )
    val capacityIndex = capacityValues.indexOf(capacity).takeIf { it >= 0 } ?: 1
    Scaffold(
        topBar = {
            TopAppBar(
                title = { Text(stringResource(R.string.modern_settings_clipboard_title)) },
                navigationIcon = {
                    IconButton(onClick = onNavigateBack) {
                        Icon(
                            imageVector = Icons.AutoMirrored.Filled.ArrowBack,
                            contentDescription = stringResource(
                                R.string.modern_settings_navigate_back,
                            ),
                        )
                    }
                },
            )
        },
    ) { innerPadding ->
        LazyColumn(
            contentPadding = innerPadding,
            modifier = Modifier.fillMaxWidth(),
        ) {
            item {
                SettingsSwitchRow(
                    title = stringResource(R.string.modern_settings_clipboard_enabled_title),
                    checked = enabled,
                    onCheckedChange = {
                        enabled = it
                        preferences.edit().putBoolean(ENABLED_KEY, it).apply()
                    },
                )
            }
            item(key = "clipboard_retention", contentType = "list") {
                EnumeratedListSetting(
                    title = stringResource(R.string.modern_settings_clipboard_retention_title),
                    selectedIndex = retentionIndex,
                    selectedLabel = retentionLabels[retentionIndex],
                    labels = retentionLabels,
                    onSelect = { index ->
                        val value = retentionValues[index]
                        retention = value
                        preferences.edit().putLong(RETENTION_KEY, value).apply()
                        trimStoredHistory(preferences, value, capacity)
                    },
                )
            }
            item(key = "clipboard_capacity", contentType = "list") {
                EnumeratedListSetting(
                    title = stringResource(R.string.modern_settings_clipboard_capacity_title),
                    selectedIndex = capacityIndex,
                    selectedLabel = capacityLabels[capacityIndex],
                    labels = capacityLabels,
                    onSelect = { index ->
                        val value = capacityValues[index]
                        capacity = value
                        preferences.edit().putInt(CAPACITY_KEY, value).apply()
                        trimStoredHistory(preferences, retention, value)
                    },
                )
            }
            item {
                SettingsActionRow(
                    title = stringResource(R.string.modern_settings_clipboard_clear_title),
                    onClick = { confirmClear = true },
                )
            }
            item {
                QuickBarSettingsLinkRow(onClick = onOpenQuickBar)
            }
        }
    }
    if (confirmClear) {
        AlertDialog(
            onDismissRequest = { confirmClear = false },
            title = {
                Text(stringResource(R.string.modern_settings_clipboard_clear_confirm_title))
            },
            text = {
                Text(stringResource(R.string.modern_settings_clipboard_clear_confirm_message))
            },
            confirmButton = {
                TextButton(
                    onClick = {
                        confirmClear = false
                        preferences.edit().putString(ENTRIES_KEY, "[]").apply()
                    },
                ) {
                    Text(stringResource(R.string.modern_settings_clipboard_clear_confirm_action))
                }
            },
            dismissButton = {
                TextButton(onClick = { confirmClear = false }) {
                    Text(stringResource(R.string.modern_settings_cancel))
                }
            },
        )
    }
}

private fun trimStoredHistory(
    preferences: SharedPreferences,
    retentionMs: Long,
    capacity: Int,
) {
    val raw = preferences.getString(ENTRIES_KEY, null) ?: return
    if (raw.isEmpty()) return
    val pruned = pruneClipboardEntries(raw, retentionMs, capacity, System.currentTimeMillis())
    if (pruned != raw) preferences.edit().putString(ENTRIES_KEY, pruned).apply()
}
