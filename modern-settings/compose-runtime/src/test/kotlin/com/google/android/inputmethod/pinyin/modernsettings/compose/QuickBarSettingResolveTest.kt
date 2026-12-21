package com.google.android.inputmethod.pinyin.modernsettings.compose

import org.junit.Assert.assertEquals
import org.junit.Assert.assertFalse
import org.junit.Assert.assertTrue
import org.junit.Test

/** Parsing and quota rules for the shortcut bar, kept free of SharedPreferences. */
class QuickBarSettingResolveTest {
    private val catalog = listOf(
        QuickBarSetting.Entry("theme", 1, true),
        QuickBarSetting.Entry("one_handed", 2, true),
        QuickBarSetting.Entry("floating", 3, false),
        QuickBarSetting.Entry("text", 4, true),
        QuickBarSetting.Entry("settings", 5, true),
    )
    private val limit = 4

    private fun resolve(raw: String?, pinnedRaw: String? = null) =
        QuickBarSetting.resolve(raw, catalog, limit, pinnedRaw)

    @Test
    fun emptyConfigUsesCatalogDefaultsWithinLimit() {
        val entries = resolve(null)
        assertEquals(listOf("theme", "one_handed", "floating", "text", "settings"), entries.map { it.id })
        // Four catalog entries default on, exactly the limit, so all survive.
        assertEquals(listOf("theme", "one_handed", "text", "settings"), entries.filter { it.enabled }.map { it.id })
    }

    @Test
    fun duplicateIdsKeepOnlyTheFirst() {
        val entries = resolve("theme:1|theme:0|one_handed:1")
        assertEquals(listOf("theme"), entries.filter { it.id == "theme" }.map { it.id })
        // The first occurrence wins, which is the enabled one.
        assertTrue(entries.first { it.id == "theme" }.enabled)
    }

    @Test
    fun unknownIdsAreKeptWithTheirOwnLabel() {
        val entries = resolve("unknown_entry:1|theme:1")
        val unknown = entries.first { it.id == "unknown_entry" }
        assertTrue(unknown.enabled)
        // The UI falls back to label; stringResource(0) would crash.
        assertEquals("unknown_entry", unknown.label)
    }

    @Test
    fun storedOrderWinsOverCatalogOrder() {
        val entries = resolve("settings:1|theme:1")
        assertEquals(listOf("settings", "theme"), entries.take(2).map { it.id })
    }

    @Test
    fun overLimitConfigKeepsTheFirstFour() {
        val entries = resolve("theme:1|one_handed:1|floating:1|text:1|settings:1")
        assertEquals(listOf("theme", "one_handed", "floating", "text"), entries.filter { it.enabled }.map { it.id })
        assertFalse(entries.first { it.id == "settings" }.enabled)
    }

    @Test
    fun malformedFragmentsAreSkipped() {
        val entries = resolve("garbage|theme:1|:1|nocolon")
        // Unparsable fragments produce nothing and do not disturb the appended entries.
        assertTrue(entries.none { it.id.isEmpty() })
        assertTrue(entries.none { it.id == "garbage" || it.id == "nocolon" })
        assertEquals(listOf("theme"), entries.take(1).map { it.id })
    }

    @Test
    fun addedEntriesStartOffWhenTheLimitIsAlreadyFull() {
        // Only theme is stored. With theme taking one slot, the three default-on catalog
        // entries fill the rest; floating stays off.
        val entries = resolve("theme:1")
        assertEquals(4, entries.count { it.enabled })
        assertEquals(listOf("theme", "one_handed", "text", "settings"), entries.filter { it.enabled }.map { it.id })
    }

    @Test
    fun canToggleRefusesToOpenPastTheLimit() {
        val full = resolve("theme:1|one_handed:1|floating:0|text:1|settings:1")
        assertFalse(QuickBarSetting.canToggle(full, "floating", limit))
    }

    @Test
    fun canToggleRefusesToCloseTheLastOne() {
        val single = resolve("theme:1|one_handed:0|floating:0|text:0|settings:0")
        assertEquals(1, single.count { it.enabled })
        // With everything off the stock bar keeps its old list, so the two sides disagree.
        assertFalse(QuickBarSetting.canToggle(single, "theme", limit))
    }

    @Test
    fun canToggleAllowsClosingWhenMoreThanOneIsOn() {
        val two = resolve("theme:1|one_handed:1|floating:0|text:0|settings:0")
        assertTrue(QuickBarSetting.canToggle(two, "theme", limit))
    }

    @Test
    fun clampKeepsOrderAndOnlyDropsTheTail() {
        val entries = listOf(
            QuickBarSetting.Entry("a", 0, true),
            QuickBarSetting.Entry("b", 0, true),
            QuickBarSetting.Entry("c", 0, true),
        )
        val clamped = QuickBarSetting.clamp(entries, 2)
        assertEquals(listOf(true, true, false), clamped.map { it.enabled })
    }

    @Test
    fun pinnedEntryDefaultsOnUnlessLegacyToggleWasOff() {
        val pinnedCatalog = catalog + QuickBarSetting.Entry(
            QuickBarSetting.LEGACY_PINNED_ID,
            6,
            false,
            pinned = true,
        )
        val fresh = QuickBarSetting.resolve(null, pinnedCatalog, limit)
        assertTrue(fresh.first { it.id == QuickBarSetting.LEGACY_PINNED_ID }.pinned)
        val migrated = QuickBarSetting.resolve(
            null,
            pinnedCatalog,
            limit,
            pinnedRaw = null,
            legacyPinnedEnabled = false,
        )
        assertFalse(migrated.first { it.id == QuickBarSetting.LEGACY_PINNED_ID }.pinned)
        assertFalse(migrated.first { it.id == QuickBarSetting.LEGACY_PINNED_ID }.enabled)
    }

    @Test
    fun explicitPinnedKeyKeepsMissingCatalogEntryUnpinned() {
        val pinnedCatalog = catalog + QuickBarSetting.Entry(
            QuickBarSetting.LEGACY_PINNED_ID,
            6,
            false,
            pinned = true,
        )
        val emptyPins = QuickBarSetting.resolve(
            null,
            pinnedCatalog,
            limit,
            pinnedRaw = "",
            legacyPinnedEnabled = true,
        )
        assertFalse(emptyPins.first { it.id == QuickBarSetting.LEGACY_PINNED_ID }.pinned)
        assertFalse(emptyPins.first { it.id == QuickBarSetting.LEGACY_PINNED_ID }.enabled)
    }

    @Test
    fun explicitPinnedKeyIgnoresLegacyToggleAndUnknownDuplicates() {
        val pinnedCatalog = catalog + listOf(
            QuickBarSetting.Entry("extra", 6, false),
            QuickBarSetting.Entry("another", 7, false),
        )
        val entries = QuickBarSetting.resolve(
            "theme:1|one_handed:1|extra:1|another:1",
            pinnedCatalog,
            limit,
            pinnedRaw = "unknown|extra|extra|another",
            legacyPinnedEnabled = false,
        )
        assertEquals(
            listOf("extra", "another"),
            entries.filter { it.pinned }.map { it.id },
        )
        assertFalse(entries.first { it.id == "theme" }.pinned)
    }

    @Test
    fun pinnedIdsClearToolbarSwitchAndKeepFirstTwoInOrder() {
        val pinnedCatalog = catalog + QuickBarSetting.Entry("extra", 6, false)
        val entries = QuickBarSetting.resolve(
            "theme:1|one_handed:1|extra:1|floating:0|text:0|settings:0",
            pinnedCatalog,
            limit,
            pinnedRaw = "theme|extra|one_handed",
        )
        assertEquals(
            listOf("theme", "one_handed"),
            entries.filter { it.pinned }.map { it.id },
        )
        assertFalse(entries.first { it.id == "theme" }.enabled)
        assertFalse(entries.first { it.id == "one_handed" }.enabled)
        assertFalse(entries.first { it.id == "extra" }.pinned)
        assertTrue(entries.first { it.id == "extra" }.enabled)
    }

    @Test
    fun canPinStopsAtTwoAndRefusesTheLastToolbarEntry() {
        val pinnedCatalog = catalog + QuickBarSetting.Entry("extra", 6, false)
        val onePinned = QuickBarSetting.resolve(
            "theme:1|one_handed:1|extra:0|floating:0|text:0|settings:0",
            pinnedCatalog,
            limit,
            pinnedRaw = "theme",
        )
        assertTrue(QuickBarSetting.canPin(onePinned, "extra"))
        val twoPinned = QuickBarSetting.resolve(
            "theme:1|one_handed:1|extra:0|floating:0|text:0|settings:0",
            pinnedCatalog,
            limit,
            pinnedRaw = "theme|one_handed",
        )
        assertFalse(QuickBarSetting.canPin(twoPinned, "extra"))
        assertTrue(QuickBarSetting.canPin(onePinned, "floating"))
        // one_handed is the last enabled entry in onePinned.
        assertFalse(QuickBarSetting.canPin(onePinned, "one_handed"))
    }

    @Test
    fun allDisabledRestoresFirstUnpinnedEntry() {
        val entries = resolve(
            "theme:0|one_handed:0|floating:0|text:0|settings:0",
            pinnedRaw = "",
        )
        assertEquals(listOf("theme"), entries.filter { it.enabled }.map { it.id })
    }

    @Test
    fun onlyPinnedEnabledRestoresFirstUnpinnedEntry() {
        val entries = resolve(
            "theme:1|one_handed:0|floating:0|text:0|settings:0",
            pinnedRaw = "theme",
        )
        assertEquals(listOf("theme"), entries.filter { it.pinned }.map { it.id })
        assertEquals(listOf("one_handed"), entries.filter { it.enabled }.map { it.id })
    }
}
