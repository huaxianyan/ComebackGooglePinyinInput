package com.google.android.inputmethod.pinyin.modernsettings.compose

import org.junit.Assert.assertEquals
import org.junit.Assert.assertFalse
import org.junit.Assert.assertTrue
import org.junit.Test

/**
 * 快捷栏的解析与配额规则。
 *
 * 这些逻辑原来埋在 `entries(context)` 里，要测就得造 SharedPreferences。抽成纯函数之后
 * 可以直接构造字符串验证边界。第 4 批修的两个崩溃/不一致问题都靠这里兜住：
 * 重复 id 会让 LazyColumn 崩溃，全关会让设置页与工具栏对不上。
 */
class QuickBarSettingResolveTest {
    private val catalog = listOf(
        QuickBarSetting.Entry("theme", 1, true),
        QuickBarSetting.Entry("one_handed", 2, true),
        QuickBarSetting.Entry("floating", 3, false),
        QuickBarSetting.Entry("text", 4, true),
        QuickBarSetting.Entry("settings", 5, true),
    )
    private val limit = 4

    private fun resolve(raw: String?) = QuickBarSetting.resolve(raw, catalog, limit)

    @Test
    fun emptyConfigUsesCatalogDefaultsWithinLimit() {
        val entries = resolve(null)
        assertEquals(listOf("theme", "one_handed", "floating", "text", "settings"), entries.map { it.id })
        // catalog 里有四项默认开启，正好等于上限，所以全都保留。
        assertEquals(listOf("theme", "one_handed", "text", "settings"), entries.filter { it.enabled }.map { it.id })
    }

    @Test
    fun duplicateIdsKeepOnlyTheFirst() {
        val entries = resolve("theme:1|theme:0|one_handed:1")
        assertEquals(listOf("theme"), entries.filter { it.id == "theme" }.map { it.id })
        // 保留的是第一个，也就是开启的那个。
        assertTrue(entries.first { it.id == "theme" }.enabled)
    }

    @Test
    fun unknownIdsAreKeptWithTheirOwnLabel() {
        val entries = resolve("unknown_entry:1|theme:1")
        val unknown = entries.first { it.id == "unknown_entry" }
        assertTrue(unknown.enabled)
        // labelRes 为 0 时 UI 用 label 兜底，否则 stringResource(0) 直接崩。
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
        // 解析失败的片段既不产生条目，也不会顶掉 catalog 的补齐。
        assertTrue(entries.none { it.id.isEmpty() })
        assertTrue(entries.none { it.id == "garbage" || it.id == "nocolon" })
        assertEquals(listOf("theme"), entries.take(1).map { it.id })
    }

    @Test
    fun addedEntriesStartOffWhenTheLimitIsAlreadyFull() {
        // 存储里只提到 theme，其余四项来自 catalog。上限 4，theme 已占一格，
        // catalog 里默认开启的三项抢剩下的三格，floating 默认关闭仍是关的。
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
        // 全关之后原生会保留旧工具栏，设置页却显示全关，两边就对不上。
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
}
