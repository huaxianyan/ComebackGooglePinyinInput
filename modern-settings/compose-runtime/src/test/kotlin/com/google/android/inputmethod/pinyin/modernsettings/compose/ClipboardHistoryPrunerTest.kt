package com.google.android.inputmethod.pinyin.modernsettings.compose

import org.json.JSONArray
import org.json.JSONObject
import org.junit.Assert.assertEquals
import org.junit.Assert.assertTrue
import org.junit.Test

class ClipboardHistoryPrunerTest {
    @Test
    fun preservesLiteralNullAndTruncatesBetweenCodePoints() {
        val prefix = "x".repeat(MAX_CLIPBOARD_TEXT_LENGTH - 1)
        val raw = payload(listOf(
            entry(3, "null", 1, pinned = true),
            entry(2, "", 1).put("text", JSONObject.NULL),
            entry(1, prefix + "😀", 1),
        ))
        assertEquals(listOf("null", prefix), texts(pruneClipboardEntries(raw, 0L, 20, 2)))
    }

    private fun entry(
        id: Long,
        text: String,
        time: Long,
        pinned: Boolean = false,
        sensitive: Boolean = false,
    ): JSONObject = JSONObject()
        .put("id", id)
        .put("text", text)
        .put("time", time)
        .put("pinned", pinned)
        .put("sensitive", sensitive)

    private fun payload(items: List<JSONObject>): String =
        JSONArray(items).toString()

    private fun texts(raw: String): List<String> {
        val array = JSONArray(raw)
        return (0 until array.length()).map { array.getJSONObject(it).getString("text") }
    }

    @Test
    fun expiredEntriesExpireWhilePinnedEntriesStay() {
        val now = 100_000_000L
        val raw = payload(
            listOf(
                entry(3, "recent", now - 1_000),
                entry(2, "old-pinned", 1, pinned = true),
                entry(1, "old", 1),
            ),
        )
        val kept = pruneClipboardEntries(raw, 3_600_000L, 50, now)
        assertEquals(listOf("recent", "old-pinned"), texts(kept))
    }

    @Test
    fun capacityEvictsOldestUnpinnedOnly() {
        val now = 100_000_000L
        val items = (1..22).map { index ->
            entry(index.toLong(), "item$index", now - index * 1_000L, index == 21)
        }
        val kept = pruneClipboardEntries(payload(items), 0L, 20, now)
        val names = texts(kept)
        assertEquals(20, names.size)
        assertTrue("item21" in names)
        assertTrue("item1" in names)
        assertTrue("item22" !in names)
        assertTrue("item20" !in names)
    }

    @Test
    fun longTextIsTruncatedToLimit() {
        val raw = payload(listOf(entry(1, "x".repeat(MAX_CLIPBOARD_TEXT_LENGTH + 100), 1)))
        val kept = pruneClipboardEntries(raw, 0L, 50, 10)
        val text = JSONArray(kept).getJSONObject(0).getString("text")
        assertEquals(MAX_CLIPBOARD_TEXT_LENGTH, text.length)
    }

    @Test
    fun totalTextBudgetEvictsOldestUnpinned() {
        val itemSize = 4_000
        val items = (1..20).map { index ->
            entry(index.toLong(), "a".repeat(itemSize), index.toLong())
        }
        val kept = pruneClipboardEntries(payload(items), 0L, 200, 100)
        val array = JSONArray(kept)
        var total = 0
        for (index in 0 until array.length()) {
            total += array.getJSONObject(index).getString("text").length
        }
        assertTrue(total <= MAX_CLIPBOARD_TOTAL_TEXT_LENGTH)
        assertEquals(16, array.length())
    }

    @Test
    fun malformedJsonIsLeftUntouched() {
        val raw = "[{\"text\":\"broken\""
        assertEquals(raw, pruneClipboardEntries(raw, 3_600_000L, 50, 10))
    }

    @Test
    fun invalidEntriesAndRetentionFallbackAreHandled() {
        val now = 10_000_000L
        val raw = JSONArray()
            .put(entry(2, "null", 1).put("text", JSONObject.NULL))
            .put(entry(1, "live", now - 1))
            .toString()
        val kept = pruneClipboardEntries(raw, 9_999L, 50, now)
        assertEquals(listOf("live"), texts(kept))
        assertEquals(3_600_000L, normalizeClipboardRetention(9_999L))
        assertEquals(0L, normalizeClipboardRetention(0L))
    }
}
