package com.google.android.inputmethod.pinyin;

import android.content.Context;

import java.util.ArrayList;
import java.util.HashSet;
import java.util.List;
import java.util.Set;

/**
 * Keeps the stored shortcut preferences valid, and lays the native entry list out to match.
 *
 * <p>The stored file is the single source of truth: which entries exist, which are on, and in what
 * order. It is repaired here rather than defended against at render time, so anything downstream
 * can assume the file is sane.
 *
 * <p>Repair covers the cases the settings screen cannot reach: a file written by a build that
 * allowed more entries, a restored backup, or one edited by hand over adb. Whenever the parsed
 * content differs from what the file holds, the repaired version is written back.
 */
public final class AccessPointsOrder {

    private static final String PREFERENCES = "floating_keyboard_preferences";
    private static final String SHORTCUTS_KEY = "shortcuts";

    /**
     * How many shortcuts the toolbar shows at once. Same number as QuickBarSetting.MAX_ENABLED.
     *
     * <p>The bar has a limit of its own, but the theme sets it to five and the bar only starts
     * collapsing into an overflow panel past it. A five-entry list is therefore drawn in full,
     * which is the whole reason this clamp exists here instead of being left to the bar.
     */
    private static final int MAX_ENABLED = 4;

    /**
     * Entries the stock app shows before anyone touches the toolbar, in its own order.
     *
     * <p>The stock toolbar shows theme, one-handed and settings, plus text editing from an
     * extension. Those four start on, in the stock order. The floating keyboard is this project's
     * addition and starts off.
     */
    private static final String[] DEFAULT_ENABLED = {
        "access_point_theme_setting",
        "access_point_one_handed",
        "access_point_textediting",
        "access_point_settings",
    };

    /**
     * Every entry id the app can put on the toolbar, in display order.
     *
     * <p>Mirrors the catalog in QuickBarSetting.kt. Keep the two in the same order: this one
     * decides where a newly seen id lands.
     */
    private static final String[] KNOWN_IDS = {
        "access_point_theme_setting",
        "access_point_one_handed",
        "access_point_floating",
        "access_point_textediting",
        "access_point_settings",
    };

    private AccessPointsOrder() {
    }

    /** One stored shortcut: which entry, and whether it is switched on. */
    private static final class Entry {
        final String id;
        boolean enabled;

        Entry(String id, boolean enabled) {
            this.id = id;
            this.enabled = enabled;
        }
    }

    /**
     * Puts the configured entries first, in their configured order, and drops the ones switched
     * off.
     *
     * <p>Runs on the manager's own list right before it is handed to the bar. The entries in it
     * are opaque objects, not ids, so each one's id is read reflectively off its public {@code a}
     * field. Anything whose id cannot be read is left alone.
     *
     * <p>Entries the configuration never mentions keep their order relative to each other, but
     * they are placed after the configured ones and can therefore be pushed past the limit.
     */
    public static void apply(Context context, List ids) {
        if (context == null || ids == null || ids.isEmpty()) return;
        try {
            List<String> enabled = new ArrayList<String>();
            Set<String> disabled = new HashSet<String>();
            for (Entry entry : normalize(context)) {
                if (entry.enabled) {
                    enabled.add(entry.id);
                } else {
                    disabled.add(entry.id);
                }
            }
            if (enabled.isEmpty()) {
                android.util.Log.i("AccessPointsOrder", "every shortcut is off, leaving the bar alone");
                return;
            }

            int count = ids.size();
            String[] idsOfItems = new String[count];
            for (int i = 0; i < count; i++) idsOfItems[i] = idOf(ids.get(i));

            boolean[] taken = new boolean[count];
            List<Object> ordered = new ArrayList<Object>();
            for (String id : enabled) {
                for (int i = 0; i < count; i++) {
                    if (taken[i] || !id.equals(idsOfItems[i])) continue;
                    ordered.add(ids.get(i));
                    taken[i] = true;
                }
            }
            for (int i = 0; i < count; i++) {
                if (taken[i] || disabled.contains(idsOfItems[i])) continue;
                ordered.add(ids.get(i));
            }

            ids.clear();
            ids.addAll(ordered);
            while (ids.size() > MAX_ENABLED) ids.remove(ids.size() - 1);
        } catch (Throwable error) {
            android.util.Log.i("AccessPointsOrder", "layout skipped: " + error);
        }
    }

    /**
     * Reads an entry's id.
     *
     * <p>The entries are the app's own {@code aon} objects, which this patch cannot name at compile
     * time. Their id sits in a public field called {@code a}, so it is read reflectively. Null on
     * anything unexpected.
     */
    private static String idOf(Object item) {
        if (item == null) return null;
        try {
            // The class carries three fields named "a" (int, String, boolean), which Java source
            // cannot express but dex can. Lookup by name alone is ambiguous, so pick the String one.
            for (java.lang.reflect.Field field : item.getClass().getFields()) {
                if (!"a".equals(field.getName())) continue;
                if (field.getType() != String.class) continue;
                Object value = field.get(item);
                return value instanceof String ? (String) value : null;
            }
            return null;
        } catch (Throwable error) {
            return null;
        }
    }

    /** Repairs the stored file on start-up, before anything can read a stale copy. */
    public static void normalizeNow(Context context) {
        if (context == null) return;
        try {
            normalize(context);
        } catch (Throwable error) {
            android.util.Log.i("AccessPointsOrder", "start-up normalization failed: " + error);
        }
    }

    /**
     * Parses the stored file, repairs it, and writes it back when anything changed.
     *
     * <p>Entries past {@link #MAX_ENABLED} are switched off rather than forgotten, known ids the
     * file never mentioned are appended so a newly added entry shows up without a reset, and ids
     * this build does not recognise are passed through untouched. An empty or unreadable file
     * becomes {@link #DEFAULT_ENABLED}.
     */
    private static List<Entry> normalize(Context context) {
        String raw = readShortcuts(context);
        List<Entry> entries = new ArrayList<Entry>();

        // Unknown ids are kept as they are: dropping them would delete a newer build's setting
        // the moment an older one starts, and the user would lose it for good.
        for (Entry stored : parse(raw)) {
            if (indexOf(entries, stored.id) >= 0) continue;
            entries.add(stored);
        }
        for (String id : KNOWN_IDS) {
            if (indexOf(entries, id) < 0) entries.add(new Entry(id, isDefaultOn(id)));
        }

        // Only the tail loses its place; the stored order is the user's own.
        int on = 0;
        for (Entry entry : entries) {
            if (!entry.enabled) continue;
            if (on < MAX_ENABLED) {
                on++;
            } else {
                entry.enabled = false;
            }
        }

        String encoded = encode(entries);
        if (!encoded.equals(raw)) writeShortcuts(context, encoded);
        return entries;
    }

    /** Reads the stored entries in file order. Unparsable fragments are skipped. */
    private static List<Entry> parse(String raw) {
        List<Entry> entries = new ArrayList<Entry>();
        if (raw == null || raw.isEmpty()) return entries;
        for (String item : raw.split("\\|")) {
            String[] parts = item.split(":");
            if (parts.length != 2) continue;
            String id = parts[0];
            if (id.isEmpty()) continue;
            entries.add(new Entry(id, "1".equals(parts[1])));
        }
        return entries;
    }

    private static String encode(List<Entry> entries) {
        StringBuilder builder = new StringBuilder();
        for (Entry entry : entries) {
            if (builder.length() > 0) builder.append('|');
            builder.append(entry.id).append(':').append(entry.enabled ? '1' : '0');
        }
        return builder.toString();
    }

    private static boolean isDefaultOn(String id) {
        for (String id2 : DEFAULT_ENABLED) {
            if (id2.equals(id)) return true;
        }
        return false;
    }

    private static int indexOf(List<Entry> entries, String id) {
        for (int i = 0; i < entries.size(); i++) {
            if (entries.get(i).id.equals(id)) return i;
        }
        return -1;
    }

    private static void writeShortcuts(Context context, String encoded) {
        try {
            context.getSharedPreferences(PREFERENCES, Context.MODE_PRIVATE)
                    .edit()
                    .putString(SHORTCUTS_KEY, encoded)
                    .apply();
        } catch (Throwable error) {
            android.util.Log.i("AccessPointsOrder", "shortcut preferences unwritable: " + error);
        }
    }

    private static String readShortcuts(Context context) {
        try {
            return context.getSharedPreferences(PREFERENCES, Context.MODE_PRIVATE)
                    .getString(SHORTCUTS_KEY, null);
        } catch (Throwable error) {
            android.util.Log.i("AccessPointsOrder", "shortcut preferences unreadable: " + error);
            return null;
        }
    }

}
