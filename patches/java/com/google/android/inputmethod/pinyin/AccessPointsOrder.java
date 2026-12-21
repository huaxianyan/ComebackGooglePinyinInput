package com.google.android.inputmethod.pinyin;

import android.content.Context;

import java.util.ArrayList;
import java.util.Collections;
import java.util.HashMap;
import java.util.HashSet;
import java.util.List;
import java.util.Map;
import java.util.Set;

/**
 * Keeps the stored shortcut preferences valid and lays the native entry list out to match.
 *
 * <p>Repairing the file rather than defending at render time covers what the settings screen
 * cannot: a config written by a build that allowed more entries, a restored backup, or one edited
 * over adb.
 */
public final class AccessPointsOrder {

    private static final String PREFERENCES = "floating_keyboard_preferences";
    private static final String SHORTCUTS_KEY = "shortcuts";
    private static final String PINNED_KEY = "pinned";
    private static final String LEGACY_TOGGLE_KEY = "show_simplified_traditional_header_toggle";
    private static final String LEGACY_PINNED_ID = "access_point_simplified_traditional";

    /** How many shortcuts the toolbar shows at once, matching QuickBarSetting.MAX_ENABLED. */
    private static final int MAX_ENABLED = 4;
    private static final int MAX_PINNED = 2;

    /** Entries the stock app shows before anyone touches the toolbar, in its own order. */
    private static final String[] DEFAULT_ENABLED = {
        "access_point_theme_setting",
        "access_point_one_handed",
        "access_point_textediting",
        "access_point_settings",
    };

    /** Every entry id, in display order. Mirrors the catalog in QuickBarSetting.kt. */
    private static final String[] KNOWN_IDS = {
        "access_point_theme_setting",
        "access_point_one_handed",
        "access_point_floating",
        "access_point_clipboard",
        "access_point_textediting",
        "access_point_settings",
        LEGACY_PINNED_ID,
    };

    private static final String[] DEFAULT_PINNED = {
        LEGACY_PINNED_ID,
    };

    private static volatile List<String> pinnedSnapshot = Collections.emptyList();
    private static volatile Map<String, Object> availableEntries = Collections.emptyMap();
    private static volatile Map<String, Object> registeredEntries = Collections.emptyMap();
    private static volatile boolean availablePublished;

    private AccessPointsOrder() {
    }

    /** One stored shortcut. */
    private static final class Entry {
        final String id;
        boolean enabled;
        boolean pinned;

        Entry(String id, boolean enabled) {
            this(id, enabled, false);
        }

        Entry(String id, boolean enabled, boolean pinned) {
            this.id = id;
            this.enabled = enabled;
            this.pinned = pinned;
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
        if (context == null || ids == null) return;
        try {
            Map<String, Object> available = new HashMap<String, Object>();
            for (Object item : ids) {
                String id = idOf(item);
                if (id != null) available.put(id, item);
            }
            availableEntries = Collections.unmodifiableMap(available);
            availablePublished = true;
            if (!SimplifiedTraditionalToggleKeyView.hasActiveHeader()) {
                for (int i = ids.size() - 1; i >= 0; i--) {
                    if (LEGACY_PINNED_ID.equals(idOf(ids.get(i)))) ids.remove(i);
                }
            }

            List<Entry> entries = normalize(context);
            publishPinned(entries);
            if (ids.isEmpty()) {
                SimplifiedTraditionalToggleKeyView.refreshAllPins();
                return;
            }

            List<String> enabled = new ArrayList<String>();
            Set<String> disabled = new HashSet<String>();
            for (Entry entry : entries) {
                if (entry.enabled) {
                    enabled.add(entry.id);
                } else {
                    disabled.add(entry.id);
                }
            }
            if (enabled.isEmpty()) {
                android.util.Log.i("AccessPointsOrder", "every shortcut is off, leaving the bar alone");
                SimplifiedTraditionalToggleKeyView.refreshAllPins();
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
            SimplifiedTraditionalToggleKeyView.refreshAllPins();
        } catch (Throwable error) {
            android.util.Log.i("AccessPointsOrder", "layout skipped: " + error);
        }
    }

    /** Ordered pinned ids for the current header layout. */
    public static List<String> currentPinnedIds() {
        return pinnedSnapshot;
    }

    /** Records registered native entry metadata before the first render publishes availability. */
    public static void registerEntry(Object item) {
        if (item == null) return;
        try {
            String id = idOf(item);
            if (id == null) return;
            Map<String, Object> copy = new HashMap<String, Object>(registeredEntries);
            copy.put(id, item);
            registeredEntries = Collections.unmodifiableMap(copy);
        } catch (Throwable error) {
            android.util.Log.i("AccessPointsOrder", "entry registration skipped: " + error);
        }
    }

    /** Native access point entry metadata for [id], or null when unavailable right now. */
    public static Object currentEntry(String id) {
        if (id == null) return null;
        Object entry = availableEntries.get(id);
        if (entry == null && !availablePublished) entry = registeredEntries.get(id);
        return entry;
    }

    /** Re-reads pinned preferences after a settings change and refreshes visible headers. */
    public static void refreshHeaderPins(Context context) {
        if (context == null) return;
        try {
            publishPinned(normalize(context));
        } catch (Throwable error) {
            android.util.Log.i("AccessPointsOrder", "pinned refresh failed: " + error);
        }
        SimplifiedTraditionalToggleKeyView.refreshAllPins();
    }

    private static void publishPinned(List<Entry> entries) {
        List<String> ids = new ArrayList<String>();
        for (Entry entry : entries) {
            if (entry.pinned) ids.add(entry.id);
        }
        pinnedSnapshot = Collections.unmodifiableList(ids);
    }

    /**
     * Reads an entry's id off the {@code aon} object this patch cannot name at compile time.
     * Returns null on anything unexpected.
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
            publishPinned(normalize(context));
        } catch (Throwable error) {
            android.util.Log.i("AccessPointsOrder", "start-up normalization failed: " + error);
        }
    }

    /**
     * Parses the stored file, repairs it, and writes it back when anything changed.
     *
     * <p>Over-limit entries are switched off rather than forgotten, ids this build does not
     * recognise pass through untouched, and an empty file becomes {@link #DEFAULT_ENABLED}.
     */
    private static List<Entry> normalize(Context context) {
        String raw = readShortcuts(context);
        String pinnedRaw = readPinned(context);
        boolean legacyPinnedEnabled = pinnedRaw == null ? readLegacyToggle(context) : true;
        Set<String> pinnedIds = pinnedRaw == null ? null : parsePinned(pinnedRaw);
        List<Entry> entries = new ArrayList<Entry>();

        // Unknown ids are kept as they are: dropping them would delete a newer build's setting
        // the moment an older one starts, and the user would lose it for good.
        for (Entry stored : parse(raw)) {
            if (indexOf(entries, stored.id) >= 0) continue;
            boolean pinned = pinnedIds != null
                    ? pinnedIds.contains(stored.id)
                    : isDefaultPinned(stored.id) && legacyPinnedEnabled;
            entries.add(new Entry(stored.id, stored.enabled, pinned));
        }
        for (String id : KNOWN_IDS) {
            if (indexOf(entries, id) >= 0) continue;
            boolean pinned = pinnedIds == null
                    && isDefaultPinned(id)
                    && legacyPinnedEnabled;
            entries.add(new Entry(id, isDefaultOn(id), pinned));
        }

        int pinnedCount = 0;
        for (Entry entry : entries) {
            if (!entry.pinned) continue;
            if (pinnedCount < MAX_PINNED) {
                pinnedCount++;
            } else {
                entry.pinned = false;
            }
        }
        for (Entry entry : entries) {
            if (entry.pinned) entry.enabled = false;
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
        if (on == 0) {
            for (Entry entry : entries) {
                if (entry.pinned) continue;
                entry.enabled = true;
                break;
            }
        }

        String encoded = encode(entries);
        String pinnedEncoded = encodePinned(entries);
        if (!encoded.equals(raw)) writeShortcuts(context, encoded);
        if (!pinnedEncoded.equals(pinnedRaw)) writePinned(context, pinnedEncoded);
        return entries;
    }

    /** Stored entries in file order; unparsable fragments are skipped. */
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

    private static Set<String> parsePinned(String raw) {
        Set<String> ids = new HashSet<String>();
        if (raw == null || raw.isEmpty()) return ids;
        for (String id : raw.split("\\|")) {
            if (!id.isEmpty()) ids.add(id);
        }
        return ids;
    }

    private static String encode(List<Entry> entries) {
        StringBuilder builder = new StringBuilder();
        for (Entry entry : entries) {
            if (builder.length() > 0) builder.append('|');
            builder.append(entry.id).append(':').append(entry.enabled ? '1' : '0');
        }
        return builder.toString();
    }

    private static String encodePinned(List<Entry> entries) {
        StringBuilder builder = new StringBuilder();
        for (Entry entry : entries) {
            if (!entry.pinned) continue;
            if (builder.length() > 0) builder.append('|');
            builder.append(entry.id);
        }
        return builder.toString();
    }

    private static boolean isDefaultOn(String id) {
        for (String id2 : DEFAULT_ENABLED) {
            if (id2.equals(id)) return true;
        }
        return false;
    }

    private static boolean isDefaultPinned(String id) {
        for (String id2 : DEFAULT_PINNED) {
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

    private static void writePinned(Context context, String encoded) {
        try {
            context.getSharedPreferences(PREFERENCES, Context.MODE_PRIVATE)
                    .edit()
                    .putString(PINNED_KEY, encoded)
                    .apply();
        } catch (Throwable error) {
            android.util.Log.i("AccessPointsOrder", "pinned preferences unwritable: " + error);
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

    private static String readPinned(Context context) {
        try {
            return context.getSharedPreferences(PREFERENCES, Context.MODE_PRIVATE)
                    .getString(PINNED_KEY, null);
        } catch (Throwable error) {
            android.util.Log.i("AccessPointsOrder", "pinned preferences unreadable: " + error);
            return null;
        }
    }

    static boolean readLegacyToggle(Context context) {
        try {
            return context.getSharedPreferences(
                            context.getPackageName() + "_preferences",
                            Context.MODE_PRIVATE)
                    .getBoolean(LEGACY_TOGGLE_KEY, true);
        } catch (Throwable error) {
            return true;
        }
    }
}
