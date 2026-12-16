package com.google.android.inputmethod.pinyin.modernsettings.compose

import android.os.Build
import androidx.compose.foundation.layout.fillMaxWidth
import androidx.compose.foundation.lazy.LazyColumn
import androidx.compose.foundation.lazy.LazyListScope
import androidx.compose.material.icons.Icons
import androidx.compose.material.icons.automirrored.filled.ArrowBack
import androidx.compose.material3.Icon
import androidx.compose.material3.IconButton
import androidx.compose.material3.Scaffold
import androidx.compose.material3.Text
import androidx.compose.material3.TopAppBar
import androidx.compose.runtime.Composable
import androidx.compose.ui.Modifier
import androidx.compose.ui.res.stringResource

internal fun LazyListScope.enhancementSettingsItems(
    snapshot: SettingsSnapshot,
    actions: SettingsActions,
    navigateTo: (SettingsRoute) -> Unit,
) {
    item {
        SettingsNavigationRow(
            title = stringResource(R.string.modern_settings_clipboard_title),
            onClick = { navigateTo(SettingsRoute.Clipboard) },
        )
    }
    item {
        SettingsNavigationRow(
            title = stringResource(R.string.modern_settings_floating_keyboard_title),
            supporting = stringResource(R.string.modern_settings_floating_keyboard_summary),
            onClick = { navigateTo(SettingsRoute.FloatingKeyboard) },
        )
    }
    item {
        SettingsNavigationRow(
            title = stringResource(R.string.modern_settings_quick_bar_title),
            supporting = stringResource(R.string.modern_settings_quick_bar_summary),
            onClick = { navigateTo(SettingsRoute.QuickBar) },
        )
    }
    if (Build.VERSION.SDK_INT >= Build.VERSION_CODES.R) {
        item {
            SettingsSwitchRow(
                title = stringResource(R.string.modern_settings_inline_autofill_title),
                supporting = stringResource(R.string.modern_settings_inline_autofill_summary),
                checked = snapshot.inlineAutofill.value,
                onCheckedChange = {
                    actions.onBooleanChange(BooleanSettingContracts.inlineAutofill, it)
                },
            )
        }
    }
}

@Composable
internal fun FloatingKeyboardSettingsScreen(
    snapshot: SettingsSnapshot,
    actions: SettingsActions,
    onNavigateBack: () -> Unit,
    onOpenQuickBar: () -> Unit,
) {
    Scaffold(
        topBar = {
            TopAppBar(
                title = { Text(stringResource(R.string.modern_settings_floating_keyboard_settings_title)) },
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
                // Independent of one-handed mode: that switch is hidden on devices whose
                // capability probe says no, and the card must stay reachable there too.
                SettingsSwitchRow(
                    title = stringResource(R.string.modern_settings_floating_keyboard_title),
                    supporting = stringResource(R.string.modern_settings_floating_keyboard_summary),
                    checked = snapshot.floatingKeyboardEnabled,
                    onCheckedChange = actions.onFloatingKeyboardEnabledChange,
                )
            }
            item {
                // Landscape reuses the portrait width. Portrait keeps the stock width either way,
                // so this only changes what landscape looks like.
                SettingsSwitchRow(
                    title = stringResource(R.string.modern_settings_follows_portrait_title),
                    supporting = stringResource(R.string.modern_settings_follows_portrait_summary),
                    checked = snapshot.followsPortraitInLandscape,
                    enabled = snapshot.floatingKeyboardEnabled,
                    onCheckedChange = actions.onFollowsPortraitInLandscapeChange,
                )
            }
            item {
                // A way back from a card dragged or scaled into a state that is hard to recover by
                // hand. Only geometry is forgotten, so the switches above keep their settings.
                SettingsActionRow(
                    title = stringResource(R.string.modern_settings_floating_keyboard_reset_title),
                    supporting = stringResource(
                        R.string.modern_settings_floating_keyboard_reset_summary,
                    ),
                    enabled = snapshot.floatingKeyboardEnabled,
                    onClick = actions.onFloatingKeyboardReset,
                )
            }
            item {
                QuickBarSettingsLinkRow(onClick = onOpenQuickBar)
            }
        }
    }
}
