package com.google.android.inputmethod.pinyin.modernsettings.compose

import android.content.Context
import androidx.compose.foundation.layout.Column
import androidx.compose.foundation.layout.Row
import androidx.compose.foundation.layout.fillMaxWidth
import androidx.compose.foundation.layout.padding
import androidx.compose.foundation.lazy.LazyColumn
import androidx.compose.foundation.selection.selectable
import androidx.compose.foundation.selection.selectableGroup
import androidx.compose.material.icons.Icons
import androidx.compose.material.icons.automirrored.filled.ArrowBack
import androidx.compose.material3.AlertDialog
import androidx.compose.material3.Icon
import androidx.compose.material3.IconButton
import androidx.compose.material3.MaterialTheme
import androidx.compose.material3.RadioButton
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
import androidx.compose.runtime.setValue
import androidx.compose.ui.Alignment
import androidx.compose.ui.Modifier
import androidx.compose.ui.platform.LocalContext
import androidx.compose.ui.res.stringResource
import androidx.compose.ui.semantics.Role
import androidx.compose.ui.unit.dp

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
        mutableLongStateOf(preferences.getLong(RETENTION_KEY, DEFAULT_RETENTION_MS))
    }
    var capacity by remember {
        mutableIntStateOf(preferences.getInt(CAPACITY_KEY, DEFAULT_CAPACITY))
    }
    var confirmClear by remember { mutableStateOf(false) }
    val options = listOf(
        3_600_000L to R.string.modern_settings_clipboard_retention_1h,
        21_600_000L to R.string.modern_settings_clipboard_retention_6h,
        86_400_000L to R.string.modern_settings_clipboard_retention_24h,
        0L to R.string.modern_settings_clipboard_retention_forever,
    )
    val capacityOptions = listOf(
        20 to R.string.modern_settings_clipboard_capacity_20,
        50 to R.string.modern_settings_clipboard_capacity_50,
        100 to R.string.modern_settings_clipboard_capacity_100,
        200 to R.string.modern_settings_clipboard_capacity_200,
    )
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
            item {
                Text(
                    text = stringResource(R.string.modern_settings_clipboard_retention_title),
                    style = MaterialTheme.typography.titleSmall,
                    color = MaterialTheme.colorScheme.primary,
                    modifier = Modifier.padding(start = 24.dp, top = 16.dp, bottom = 8.dp),
                )
            }
            item {
                Column(modifier = Modifier.selectableGroup()) {
                    options.forEach { (value, labelRes) ->
                        RadioOptionRow(
                            label = stringResource(labelRes),
                            selected = retention == value,
                            onSelect = {
                                retention = value
                                preferences.edit().putLong(RETENTION_KEY, value).apply()
                            },
                        )
                    }
                }
            }
            item {
                Text(
                    text = stringResource(R.string.modern_settings_clipboard_capacity_title),
                    style = MaterialTheme.typography.titleSmall,
                    color = MaterialTheme.colorScheme.primary,
                    modifier = Modifier.padding(start = 24.dp, top = 16.dp, bottom = 8.dp),
                )
            }
            item {
                Column(modifier = Modifier.selectableGroup()) {
                    capacityOptions.forEach { (value, labelRes) ->
                        RadioOptionRow(
                            label = stringResource(labelRes),
                            selected = capacity == value,
                            onSelect = {
                                capacity = value
                                preferences.edit().putInt(CAPACITY_KEY, value).apply()
                            },
                        )
                    }
                }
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

@Composable
private fun RadioOptionRow(label: String, selected: Boolean, onSelect: () -> Unit) {
    Row(
        modifier = Modifier
            .fillMaxWidth()
            .selectable(selected = selected, onClick = onSelect, role = Role.RadioButton)
            .padding(horizontal = 24.dp, vertical = 12.dp),
        verticalAlignment = Alignment.CenterVertically,
    ) {
        RadioButton(selected = selected, onClick = null)
        Text(
            text = label,
            modifier = Modifier.padding(start = 16.dp),
            style = MaterialTheme.typography.bodyLarge,
        )
    }
}
