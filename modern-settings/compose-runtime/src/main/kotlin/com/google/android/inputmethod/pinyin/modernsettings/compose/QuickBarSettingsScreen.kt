package com.google.android.inputmethod.pinyin.modernsettings.compose

import androidx.compose.foundation.selection.toggleable
import androidx.compose.foundation.layout.Arrangement
import androidx.compose.foundation.layout.Row
import androidx.compose.foundation.layout.padding
import androidx.compose.foundation.lazy.LazyColumn
import androidx.compose.foundation.lazy.items
import androidx.compose.material.icons.Icons
import androidx.compose.material.icons.automirrored.filled.ArrowBack
import androidx.compose.material.icons.filled.KeyboardArrowDown
import androidx.compose.material.icons.filled.KeyboardArrowUp
import androidx.compose.material3.AlertDialog
import androidx.compose.material3.Icon
import androidx.compose.material3.IconButton
import androidx.compose.material3.IconToggleButton
import androidx.compose.material3.LocalContentColor
import androidx.compose.material3.ListItem
import androidx.compose.material3.MaterialTheme
import androidx.compose.material3.Scaffold
import androidx.compose.material3.Switch
import androidx.compose.material3.Text
import androidx.compose.material3.TextButton
import androidx.compose.material3.TopAppBar
import androidx.compose.runtime.Composable
import androidx.compose.runtime.LaunchedEffect
import androidx.compose.runtime.getValue
import androidx.compose.runtime.mutableStateOf
import androidx.compose.runtime.remember
import androidx.compose.runtime.saveable.rememberSaveable
import androidx.compose.runtime.setValue
import androidx.compose.ui.Alignment
import androidx.compose.ui.Modifier
import androidx.compose.ui.platform.LocalContext
import androidx.compose.ui.res.painterResource
import androidx.compose.ui.res.stringResource
import androidx.compose.ui.semantics.Role
import androidx.compose.ui.unit.dp

/**
 * Toolbar shortcut list: switch each one on or off, and move it up or down.
 *
 * The order on this screen is the order on the keyboard, so a change is written straight to the
 * shared preferences file the input method service reads.
 */
@Composable
internal fun QuickBarSettingsScreen(onNavigateBack: () -> Unit) {
    val context = LocalContext.current
    var entries by remember { mutableStateOf(QuickBarSetting.entries(context)) }
    var pendingPinId by rememberSaveable { mutableStateOf<String?>(null) }
    // Clamp a list written by an older build so the keyboard reads the same one next time.
    LaunchedEffect(Unit) {
        entries = QuickBarSetting.normalize(context)
    }

    Scaffold(
        topBar = {
            TopAppBar(
                title = { Text(stringResource(R.string.modern_settings_quick_bar_title)) },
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
            modifier = Modifier.padding(innerPadding),
            verticalArrangement = Arrangement.spacedBy(4.dp),
        ) {
            // Always shown: appearing only at the limit would shift every row below it.
            item {
                Text(
                    text = stringResource(
                        R.string.modern_settings_quick_bar_limit,
                        QuickBarSetting.MAX_ENABLED,
                    ),
                    style = MaterialTheme.typography.bodySmall,
                    color = MaterialTheme.colorScheme.onSurfaceVariant,
                    modifier = Modifier.padding(horizontal = 16.dp, vertical = 8.dp),
                )
            }
            items(entries, key = { it.id }) { entry ->
                val label = entry.label ?: stringResource(entry.labelRes)
                // Same rule the toggle actually applies, so the greying out cannot drift.
                val canToggle = QuickBarSetting.canToggle(entries, entry.id, QuickBarSetting.MAX_ENABLED)
                ListItem(
                    modifier = Modifier.toggleable(
                        value = entry.enabled,
                        enabled = canToggle,
                        role = Role.Switch,
                        onValueChange = { checked ->
                            entries = QuickBarSetting.setEnabled(context, entry.id, checked)
                        },
                    ),
                    headlineContent = { Text(label) },
                    supportingContent = entry.hintRes?.let { hint ->
                        @Composable { Text(stringResource(hint)) }
                    },
                    leadingContent = {
                        Switch(
                            checked = entry.enabled,
                            onCheckedChange = null,
                            enabled = canToggle,
                        )
                    },
                    trailingContent = {
                        Row(
                            horizontalArrangement = Arrangement.spacedBy(4.dp),
                            verticalAlignment = Alignment.CenterVertically,
                        ) {
                            val index = entries.indexOfFirst { it.id == entry.id }
                            val canPin = entry.pinned || QuickBarSetting.canPin(entries, entry.id)
                            IconToggleButton(
                                checked = entry.pinned,
                                onCheckedChange = { checked ->
                                    when {
                                        entry.pinned || !checked -> {
                                            entries = QuickBarSetting.setPinned(context, entry.id, false)
                                        }
                                        entries.count { it.pinned } == QuickBarSetting.MAX_PINNED - 1 ->
                                            pendingPinId = entry.id
                                        else -> {
                                            entries = QuickBarSetting.setPinned(context, entry.id, true)
                                        }
                                    }
                                },
                                enabled = canPin,
                            ) {
                                Icon(
                                    painter = painterResource(R.drawable.ic_quick_bar_pin),
                                    contentDescription = stringResource(
                                        if (entry.pinned) {
                                            R.string.modern_settings_quick_bar_unpin
                                        } else {
                                            R.string.modern_settings_quick_bar_pin
                                        },
                                        label,
                                    ),
                                    tint = if (entry.pinned) {
                                        MaterialTheme.colorScheme.primary
                                    } else {
                                        LocalContentColor.current
                                    },
                                )
                            }
                            IconButton(
                                onClick = {
                                    entries = QuickBarSetting.move(context, entry.id, up = true)
                                },
                                enabled = index > 0,
                            ) {
                                Icon(
                                    imageVector = Icons.Filled.KeyboardArrowUp,
                                    contentDescription = stringResource(
                                        R.string.modern_settings_quick_bar_move_up,
                                        label,
                                    ),
                                )
                            }
                            IconButton(
                                onClick = {
                                    entries = QuickBarSetting.move(context, entry.id, up = false)
                                },
                                enabled = index < entries.lastIndex,
                            ) {
                                Icon(
                                    imageVector = Icons.Filled.KeyboardArrowDown,
                                    contentDescription = stringResource(
                                        R.string.modern_settings_quick_bar_move_down,
                                        label,
                                    ),
                                )
                            }
                        }
                    },
                    colors = androidx.compose.material3.ListItemDefaults.colors(),
                )
            }
        }
    }
    pendingPinId?.let { id ->
        AlertDialog(
            onDismissRequest = { pendingPinId = null },
            title = { Text(stringResource(R.string.modern_settings_quick_bar_pin_dialog_title)) },
            text = { Text(stringResource(R.string.modern_settings_quick_bar_pin_dialog_message)) },
            confirmButton = {
                TextButton(
                    onClick = {
                        entries = QuickBarSetting.setPinned(context, id, true)
                        pendingPinId = null
                    },
                ) {
                    Text(stringResource(R.string.modern_settings_quick_bar_pin_confirm))
                }
            },
            dismissButton = {
                TextButton(onClick = { pendingPinId = null }) {
                    Text(stringResource(R.string.modern_settings_quick_bar_pin_cancel))
                }
            },
        )
    }
}
