package com.google.android.inputmethod.pinyin.modernsettings.compose

import android.content.Context
import android.content.SharedPreferences

/**
 * Shortcuts shown on the project-owned toolbar.
 *
 * The patch side reads the same file and the same encoding, so the two must stay in step;
 * changing the format in one place without the other silently empties the toolbar.
 *
 * The order of [Entry] in the stored value is the order on screen.
 */
object QuickBarSetting {
    const val PREFERENCES = "floating_keyboard_preferences"
    const val SHORTCUTS_KEY = "shortcuts"

    /**
     * How many shortcuts can be on at once.
     *
     * The bar lays the icons out evenly across its width. Four is the last count that still reads
     * as a row of separate targets; past that they have to be aimed at, so the rest stay off.
     */
    const val MAX_ENABLED = 4

    /** One shortcut. [id] is the access point id the patch side matches against. */
    data class Entry(
        val id: String,
        val labelRes: Int,
        val enabled: Boolean,
        val hintRes: Int? = null,
        /** 本版本不认识的 id 没有资源，显示 id 本身。0 传进 stringResource 会直接崩。 */
        val label: String? = null,
    )

    /**
     * Every shortcut the toolbar knows about, in its default order.
     *
     * The order is the stock one: theme, one-handed, settings, text editing. The floating entry
     * is inserted after one-handed and starts off, so a fresh install shows exactly what the stock
     * app shows and stays within [MAX_ENABLED] without the screen having to clamp it.
     */
    val catalog: List<Entry> = listOf(
        Entry("access_point_theme_setting", R.string.modern_settings_quick_bar_theme, true),
        Entry(
            "access_point_one_handed",
            R.string.modern_settings_quick_bar_one_handed,
            true,
            R.string.modern_settings_quick_bar_one_handed_hint,
        ),
        Entry("access_point_floating", R.string.modern_settings_quick_bar_floating, false),
        Entry("access_point_textediting", R.string.modern_settings_quick_bar_text_editing, true),
        Entry("access_point_settings", R.string.modern_settings_quick_bar_settings, true),
    )

    fun preferences(context: Context): SharedPreferences =
        context.getSharedPreferences(PREFERENCES, Context.MODE_PRIVATE)

    /**
     * Reads the stored list, using [catalog] as the default when nothing usable is saved.
     *
     * Unknown ids are kept as they are and missing ones are appended in their catalog order, so an
     * entry added in a later build shows up without the user having to reset anything. A list
     * written by an older build that switched on more than [MAX_ENABLED] is clamped here too, so
     * this screen and the toolbar never disagree about what is on.
     *
     * Read-only: callers that change the list persist it themselves.
     */
    fun entries(context: Context): List<Entry> =
        resolve(preferences(context).getString(SHORTCUTS_KEY, null), catalog, MAX_ENABLED)

    /**
     * 把存储里的字符串还原成完整清单：解析、去重、补齐缺项、封顶。
     *
     * 不依赖 Context，便于单测。`catalog` 与 `limit` 传参而不是直接读，是为了让测试能构造
     * 自己的入口表验证边界，不必造 SharedPreferences。
     */
    internal fun resolve(raw: String?, catalog: List<Entry>, limit: Int): List<Entry> {
        val stored = if (raw.isNullOrEmpty()) {
            emptyList()
        } else {
            val seen = mutableSetOf<String>()
            raw.split("|").mapNotNull { item ->
                val parts = item.split(":")
                if (parts.size != 2 || parts[0].isEmpty()) return@mapNotNull null
                // 重复 id 会让 LazyColumn 的 key 重复而崩溃，与原生侧一样只保留第一个。
                if (!seen.add(parts[0])) return@mapNotNull null
                // 本版本不认识的 id 原样保留，不丢。降级到旧版再进一次设置页会把新版加的
                // 入口永久删掉，与 AccessPointsOrder 的透传语义保持一致。
                val known = catalog.firstOrNull { it.id == parts[0] }
                    ?: return@mapNotNull Entry(
                        id = parts[0],
                        labelRes = 0,
                        enabled = parts[1] == "1",
                        label = parts[0],
                    )
                known.copy(enabled = parts[1] == "1")
            }
        }
        val missing = catalog.filter { known -> stored.none { it.id == known.id } }
        // 后加的入口在工具栏已满时默认关闭，否则一升级就会挤掉用户已有的选择。
        var room = limit - stored.count { it.enabled }
        val appended = missing.map { entry ->
            val on = entry.enabled && room > 0
            if (on) room--
            entry.copy(enabled = on)
        }
        return clamp(stored + appended, limit)
    }

    /** 关闭超出上限的尾部，保留前 [limit] 个，顺序不动。 */
    internal fun clamp(entries: List<Entry>, limit: Int): List<Entry> {
        var on = 0
        return entries.map { entry ->
            val keep = entry.enabled && on < limit
            if (keep) on++
            if (keep == entry.enabled) entry else entry.copy(enabled = false)
        }
    }

    /**
     * 能不能切换某一项。
     *
     * 两个方向都有约束：满了就不能再开，只剩一个就不能再关。后者是因为原生侧全关时会
     * 保留旧工具栏，设置页显示全部关闭、键盘上却还有图标，两边对不上。
     */
    internal fun canToggle(entries: List<Entry>, id: String, limit: Int): Boolean {
        val entry = entries.firstOrNull { it.id == id } ?: return false
        if (!entry.enabled) return entries.count { it.enabled } < limit
        return entries.count { it.enabled } > 1
    }

    /**
     * Reads the list and persists it when reading changed anything.
     *
     * The bar clamps the same way, but a list from an older build can hold more entries than
     * [MAX_ENABLED] and the bar would lay all of them out. Writing the clamped copy back once the
     * user has opened this screen keeps the two sides agreeing.
     */
    fun normalize(context: Context): List<Entry> {
        val entries = entries(context)
        val encoded = encode(entries)
        if (preferences(context).getString(SHORTCUTS_KEY, null) != encoded) {
            preferences(context).edit().putString(SHORTCUTS_KEY, encoded).apply()
        }
        return entries
    }

    fun setEntries(context: Context, entries: List<Entry>) {
        preferences(context).edit().putString(SHORTCUTS_KEY, encode(entries)).apply()
    }

    private fun encode(entries: List<Entry>): String =
        entries.joinToString("|") { "${it.id}:${if (it.enabled) 1 else 0}" }

    /** Moves one shortcut one place up or down, leaving the rest untouched. */
    fun move(context: Context, id: String, up: Boolean): List<Entry> {
        val entries = entries(context).toMutableList()
        val from = entries.indexOfFirst { it.id == id }
        if (from < 0) return entries
        val to = if (up) from - 1 else from + 1
        if (to !in entries.indices) return entries
        val moved = entries.removeAt(from)
        entries.add(to, moved)
        setEntries(context, entries)
        return entries
    }

    fun setEnabled(context: Context, id: String, enabled: Boolean): List<Entry> {
        val before = entries(context)
        // 判定走 canToggle，界面上的置灰和这里的实际行为用同一份规则，不会两处各说各话。
        if (!canToggle(before, id, MAX_ENABLED)) return before
        val entries = before.map { if (it.id == id) it.copy(enabled = enabled) else it }
        setEntries(context, entries)
        return entries
    }
}
