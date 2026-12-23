package com.google.android.inputmethod.pinyin.modernsettings.compose

import org.json.JSONArray
import org.json.JSONObject

internal const val MAX_CLIPBOARD_TEXT_LENGTH = 4096
internal const val MAX_CLIPBOARD_TOTAL_TEXT_LENGTH = 65536

internal fun normalizeClipboardRetention(value: Long): Long {
    return when (value) {
        0L, 3_600_000L, 21_600_000L, 86_400_000L -> value
        else -> 3_600_000L
    }
}

internal fun pruneClipboardEntries(
    raw: String,
    retentionMs: Long,
    capacity: Int,
    now: Long,
): String {
    val array = try {
        JSONArray(raw)
    } catch (unusable: Exception) {
        return raw
    }
    val retention = normalizeClipboardRetention(retentionMs)
    val kept = ArrayList<JSONObject>(array.length())
    for (index in 0 until array.length()) {
        val item = array.optJSONObject(index) ?: continue
        val text = item.opt("text") as? String ?: continue
        if (text.isEmpty()) continue
        val pinned = item.optBoolean("pinned")
        val time = item.optLong("time")
        if (retention > 0 && !pinned && now - time > retention) continue
        if (text.length > MAX_CLIPBOARD_TEXT_LENGTH) {
            val end = MAX_CLIPBOARD_TEXT_LENGTH
            item.put("text", text.take(if (text[end - 1].isHighSurrogate()) end - 1 else end))
        }
        kept.add(item)
    }
    var index = kept.size - 1
    while (kept.size > capacity && index >= 0) {
        if (!kept[index].optBoolean("pinned")) kept.removeAt(index)
        index--
    }
    var total = kept.sumOf { it.optString("text").length }
    index = kept.size - 1
    while (total > MAX_CLIPBOARD_TOTAL_TEXT_LENGTH && index >= 0) {
        val item = kept[index]
        if (!item.optBoolean("pinned")) {
            total -= item.optString("text").length
            kept.removeAt(index)
        }
        index--
    }
    return JSONArray(kept).toString()
}
