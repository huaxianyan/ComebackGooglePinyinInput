package com.google.android.inputmethod.pinyin;

import android.content.Context;

import java.io.File;
import java.io.FileInputStream;
import java.util.ArrayList;
import java.util.List;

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

    /** How many shortcuts the toolbar shows at once. Same number as QuickBarSetting.MAX_ENABLED. */
    private static final int MAX_ENABLED = 4;

    /**
     * Entries the stock app shows before anyone touches the toolbar, in its own order.
     *
     * <p>The stock list carries exactly these three. Text editing comes from an extension and the
     * floating keyboard is ours, so neither of them starts on.
     */
    private static final String[] DEFAULT_ENABLED = {
        "access_point_one_handed",
        "access_point_settings",
        "access_point_theme_setting",
    };

    /** Every entry id the app can put on the toolbar. Anything else is dropped from the file. */
    private static final String[] KNOWN_IDS = {
        "access_point_theme_setting",
        "access_point_one_handed",
        "access_point_settings",
        "access_point_textediting",
        "access_point_floating",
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
     * Drops whatever the toolbar would draw past the limit.
     *
     * <p>The list holds the app's own entry objects, so it is trimmed by length only: the entries
     * it carries are the ones already switched on, and their order is the one the bar uses.
     */
    public static void apply(Context context, List ids) {
        if (ids == null) return;
        try {
            while (ids.size() > MAX_ENABLED) {
                ids.remove(ids.size() - 1);
            }
        } catch (Throwable error) {
            android.util.Log.i("AccessPointsOrder", "trim skipped: " + error);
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
     * <p>Unknown ids are dropped, entries past {@link #MAX_ENABLED} are switched off rather than
     * forgotten, and ids the file never mentioned are appended so a newly added entry shows up
     * without a reset. An empty or unreadable file becomes {@link #DEFAULT_ENABLED}.
     */
    private static List<Entry> normalize(Context context) {
        String raw = readShortcuts(context);
        List<Entry> entries = new ArrayList<Entry>();

        for (Entry stored : parse(raw)) {
            if (!isKnown(stored.id) || indexOf(entries, stored.id) >= 0) continue;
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

    private static boolean isKnown(String id) {
        for (String known : KNOWN_IDS) {
            if (known.equals(id)) return true;
        }
        return false;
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
        String fromFile = readFromFile(context);
        if (fromFile != null && !fromFile.isEmpty()) return fromFile;
        try {
            return context.getSharedPreferences(PREFERENCES, Context.MODE_PRIVATE)
                    .getString(SHORTCUTS_KEY, null);
        } catch (Throwable error) {
            android.util.Log.i("AccessPointsOrder", "shortcut preferences unreadable: " + error);
            return null;
        }
    }

    private static String readFromFile(Context context) {
        FileInputStream stream = null;
        try {
            File dir = context.getFilesDir().getParentFile();
            File file = new File(dir, "shared_prefs/" + PREFERENCES + ".xml");
            if (!file.isFile()) return null;
            stream = new FileInputStream(file);
            byte[] buffer = new byte[(int) file.length()];
            int read = stream.read(buffer);
            if (read <= 0) return null;
            String xml = new String(buffer, 0, read, "UTF-8");
            int start = xml.indexOf("name=\"" + SHORTCUTS_KEY + "\"");
            if (start < 0) return null;
            int valueStart = xml.indexOf('>', start);
            int valueEnd = xml.indexOf('<', valueStart);
            if (valueStart < 0 || valueEnd < 0) return null;
            return xml.substring(valueStart + 1, valueEnd);
        } catch (Throwable error) {
            return null;
        } finally {
            if (stream != null) {
                try {
                    stream.close();
                } catch (Throwable ignored) {
                    // Nothing useful to do while closing.
                }
            }
        }
    }
}
