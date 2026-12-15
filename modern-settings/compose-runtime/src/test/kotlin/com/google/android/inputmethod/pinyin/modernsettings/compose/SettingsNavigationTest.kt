package com.google.android.inputmethod.pinyin.modernsettings.compose

import org.junit.Assert.assertEquals
import org.junit.Assert.assertFalse
import org.junit.Assert.assertTrue
import org.junit.Test

class SettingsNavigationTest {
    @Test
    fun initialPathIsHomeAndCannotPop() {
        assertEquals(SettingsRoute.Home, SettingsRouteStack.current(SettingsRouteStack.initialPath))
        assertFalse(SettingsRouteStack.canPop(SettingsRouteStack.initialPath))
        assertEquals(SettingsRouteStack.initialPath, SettingsRouteStack.pop(SettingsRouteStack.initialPath))
    }

    @Test
    fun nestedRoutePushAndPopPreserveHierarchy() {
        val input = SettingsRouteStack.push(SettingsRouteStack.initialPath, SettingsRoute.Input)
        val chinese = SettingsRouteStack.push(input, SettingsRoute.ChineseInput)
        val fuzzy = SettingsRouteStack.push(chinese, SettingsRoute.FuzzyPinyin)

        assertEquals(SettingsRoute.FuzzyPinyin, SettingsRouteStack.current(fuzzy))
        assertTrue(SettingsRouteStack.canPop(fuzzy))
        assertEquals(chinese, SettingsRouteStack.pop(fuzzy))
        assertEquals(input, SettingsRouteStack.pop(chinese))
        assertEquals(SettingsRouteStack.initialPath, SettingsRouteStack.pop(input))
    }

    @Test
    fun routeDepthDeterminesTransitionDirection() {
        val input = SettingsRouteStack.push(SettingsRouteStack.initialPath, SettingsRoute.Input)
        val chinese = SettingsRouteStack.push(input, SettingsRoute.ChineseInput)

        assertEquals(
            SettingsNavigationDirection.Forward,
            SettingsRouteStack.direction(input, chinese),
        )
        assertEquals(
            SettingsNavigationDirection.Backward,
            SettingsRouteStack.direction(chinese, input),
        )
        assertEquals(
            SettingsNavigationDirection.None,
            SettingsRouteStack.direction(input, input),
        )
    }

    @Test(expected = IllegalArgumentException::class)
    fun homeCannotBePushedAsAChild() {
        SettingsRouteStack.push(SettingsRouteStack.initialPath, SettingsRoute.Home)
    }

    @Test
    fun invalidRestoredPathFallsBackToHome() {
        assertEquals(listOf(SettingsRoute.Home), SettingsRouteStack.decode("RemovedRoute"))
        assertEquals(SettingsRoute.Home, SettingsRouteStack.current("RemovedRoute"))
    }

    @Test
    fun keyboardThemeShortcutOpensAsRootAndSettingsEntryReturnsToAppearance() {
        val shortcut = LegacySettingsNavigation.themeRoutePath
        assertEquals(listOf(SettingsRoute.ThemeCatalog), SettingsRouteStack.decode(shortcut))
        assertFalse(SettingsRouteStack.canPop(shortcut))
        assertEquals(shortcut, SettingsRouteStack.pop(shortcut))

        val appearance = SettingsRouteStack.push(
            SettingsRouteStack.push(SettingsRouteStack.initialPath, SettingsRoute.Keyboard),
            SettingsRoute.KeyboardAppearance,
        )
        val theme = SettingsRouteStack.push(appearance, SettingsRoute.ThemeCatalog)
        assertEquals(appearance, SettingsRouteStack.pop(theme))
    }

    @Test
    fun quickBarJumpReturnsToOriginPage() {
        val enhancementPath = SettingsRouteStack.push(
            SettingsRouteStack.initialPath,
            SettingsRoute.Enhancements,
        )
        val appearance = SettingsRouteStack.push(
            SettingsRouteStack.push(
                SettingsRouteStack.initialPath,
                SettingsRoute.Keyboard,
            ),
            SettingsRoute.KeyboardAppearance,
        )
        val origins = listOf(
            SettingsRouteStack.push(enhancementPath, SettingsRoute.Clipboard),
            SettingsRouteStack.push(enhancementPath, SettingsRoute.FloatingKeyboard),
            SettingsRouteStack.push(appearance, SettingsRoute.ThemeCatalog),
            LegacySettingsNavigation.themeRoutePath,
            enhancementPath,
            appearance,
        )
        origins.forEach { origin ->
            val quickBar = SettingsRouteStack.push(origin, SettingsRoute.QuickBar)
            assertEquals(SettingsRoute.QuickBar, SettingsRouteStack.current(quickBar))
            assertTrue(SettingsRouteStack.canPop(quickBar))
            assertEquals(origin, SettingsRouteStack.pop(quickBar))
        }
    }

    @Test
    fun pushingCurrentRouteTwiceDoesNotStack() {
        val origin = SettingsRouteStack.push(
            SettingsRouteStack.push(
                SettingsRouteStack.initialPath,
                SettingsRoute.Enhancements,
            ),
            SettingsRoute.Clipboard,
        )
        val once = SettingsRouteStack.push(origin, SettingsRoute.QuickBar)
        assertEquals(once, SettingsRouteStack.push(once, SettingsRoute.QuickBar))
    }
}
