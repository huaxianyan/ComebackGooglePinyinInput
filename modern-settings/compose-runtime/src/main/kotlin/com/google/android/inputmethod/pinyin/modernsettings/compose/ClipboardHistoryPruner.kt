package com.google.android.inputmethod.pinyin.modernsettings.compose

import org.json.JSONArray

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
    val kept = ArrayList<org.json.JSONObject>(array.length())
    for (index in 0 until array.length()) {
        val item = array.optJSONObject(index) ?: continue
        val text = item.optString("text")
        if (text.isEmpty() || text == "null") continue
        val pinned = item.optBoolean("pinned")
        val time = item.optLong("time")
        if (retentionMs > 0 && !pinned && now - time > retentionMs) continue
        kept.add(item)
    }
    var index = kept.size - 1
    while (kept.size > capacity && index >= 0) {
        if (!kept[index].optBoolean("pinned")) kept.removeAt(index)
        index--
    }
    return JSONArray(kept).toString()
}
