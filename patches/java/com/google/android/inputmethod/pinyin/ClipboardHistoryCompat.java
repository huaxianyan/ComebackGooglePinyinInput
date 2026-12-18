package com.google.android.inputmethod.pinyin;

import android.content.BroadcastReceiver;
import android.content.ClipData;
import android.content.ClipDescription;
import android.content.ClipboardManager;
import android.content.Context;
import android.content.Intent;
import android.content.IntentFilter;
import android.content.SharedPreferences;
import android.os.Build;

import org.json.JSONArray;
import org.json.JSONObject;

import java.util.ArrayList;
import java.util.List;

/**
 * Local clipboard history for the clipboard panel.
 *
 * <p>The stock candidate path keeps a single clip for 120 seconds. The panel needs a list, so this
 * class owns the history instead: it listens to {@link ClipboardManager}, stores text clips with
 * their timestamp, pin state and sensitivity flag, and persists them in the app's preferences.
 * Nothing leaves the device and no clip text is written to the log.
 */
public final class ClipboardHistoryCompat {
    private static final String PREFERENCES = "clipboard_history_preferences";
    private static final String KEY_ENTRIES = "entries";
    private static final String KEY_RETENTION = "retention_ms";
    private static final String KEY_ENABLED = "enabled";
    private static final String KEY_CAPACITY = "capacity";
    private static final String TAG = "ClipboardHistory";
    private static boolean unlockReceiverPending;

    /** Matches ClipboardSettingsScreen.DEFAULT_RETENTION_MS; 0 means keep until cleared. */
    private static final long DEFAULT_RETENTION_MS = 60 * 60 * 1000L;
    /** Matches ClipboardSettingsScreen.DEFAULT_CAPACITY. */
    private static final int DEFAULT_CAPACITY = 50;
    private static final int MAX_TEXT_LENGTH = 4096;
    private static final int MAX_TOTAL_TEXT_LENGTH = 65536;

    private static volatile ClipboardHistoryCompat current;

    private final Context context;
    private final ClipboardManager clipboardManager;
    private final SharedPreferences preferences;
    private final List<Entry> entries = new ArrayList<>();
    private volatile boolean enabled;
    private boolean listening;
    private volatile int capacity;
    private long lastId;
    private final ClipboardManager.OnPrimaryClipChangedListener listener =
            new ClipboardManager.OnPrimaryClipChangedListener() {
                @Override public void onPrimaryClipChanged() {
                    capture();
                }
            };

    /** One saved clip. {@code id} is monotonic so panel state keys stay unique. */
    public static final class Entry {
        public final long id;
        public final String text;
        public final long time;
        public final boolean pinned;
        public final boolean sensitive;

        Entry(long id, String text, long time, boolean pinned, boolean sensitive) {
            this.id = id;
            this.text = text;
            this.time = time;
            this.pinned = pinned;
            this.sensitive = sensitive;
        }
    }

    private final SharedPreferences.OnSharedPreferenceChangeListener preferenceListener =
            new SharedPreferences.OnSharedPreferenceChangeListener() {
                @Override public void onSharedPreferenceChanged(
                        SharedPreferences sharedPreferences, String key) {
                    if (KEY_ENABLED.equals(key)) {
                        synchronized (ClipboardHistoryCompat.this) {
                            enabled = sharedPreferences.getBoolean(KEY_ENABLED, true);
                            syncListener();
                        }
                        return;
                    }
                    if (KEY_CAPACITY.equals(key)) {
                        synchronized (ClipboardHistoryCompat.this) {
                            capacity = normalizeCapacity(
                                    sharedPreferences.getInt(KEY_CAPACITY, DEFAULT_CAPACITY));
                            prune(System.currentTimeMillis());
                        }
                        return;
                    }
                    if (KEY_RETENTION.equals(key)) {
                        synchronized (ClipboardHistoryCompat.this) {
                            prune(System.currentTimeMillis());
                        }
                        return;
                    }
                    if (!KEY_ENTRIES.equals(key)) return;
                    String raw = sharedPreferences.getString(KEY_ENTRIES, "");
                    if (raw == null || raw.isEmpty() || "[]".equals(raw)) {
                        synchronized (ClipboardHistoryCompat.this) {
                            entries.clear();
                        }
                    }
                }
            };

    private ClipboardHistoryCompat(Context context) {
        this.context = context.getApplicationContext();
        this.clipboardManager =
                (ClipboardManager) context.getSystemService(Context.CLIPBOARD_SERVICE);
        this.preferences = context.getSharedPreferences(PREFERENCES, Context.MODE_PRIVATE);
        this.enabled = preferences.getBoolean(KEY_ENABLED, true);
        this.capacity = normalizeCapacity(
                preferences.getInt(KEY_CAPACITY, DEFAULT_CAPACITY));
        this.preferences.registerOnSharedPreferenceChangeListener(preferenceListener);
        load();
    }

    private static int normalizeCapacity(int value) {
        if (value == 20 || value == 50 || value == 100 || value == 200) return value;
        return DEFAULT_CAPACITY;
    }

    private static long normalizeRetention(long value) {
        if (value == 0L || value == 3_600_000L || value == 21_600_000L
                || value == 86_400_000L) {
            return value;
        }
        return DEFAULT_RETENTION_MS;
    }

    private void syncListener() {
        if (clipboardManager == null) return;
        if (enabled && !listening) {
            clipboardManager.addPrimaryClipChangedListener(listener);
            listening = true;
        } else if (!enabled && listening) {
            clipboardManager.removePrimaryClipChangedListener(listener);
            listening = false;
        }
    }

    /** Registers the clip listener once per process. Safe to call from every service start. */
    public static void install(Context context) {
        if (context == null) return;
        synchronized (ClipboardHistoryCompat.class) {
            if (current != null) return;
            if (Build.VERSION.SDK_INT >= Build.VERSION_CODES.N) {
                android.os.UserManager users =
                        context.getSystemService(android.os.UserManager.class);
                if (users != null && !users.isUserUnlocked()) {
                    deferUntilUnlocked(context);
                    return;
                }
            }
            ClipboardHistoryCompat instance = new ClipboardHistoryCompat(context);
            instance.syncListener();
            instance.prune(System.currentTimeMillis());
            current = instance;
            android.util.Log.i(TAG, "installed entries=" + instance.entries.size()
                    + " enabled=" + instance.enabled);
        }
    }

    private static void deferUntilUnlocked(Context context) {
        if (unlockReceiverPending) return;
        Context app = context.getApplicationContext();
        if (app == null) app = context;
        final Context receiverContext = app;
        BroadcastReceiver receiver = new BroadcastReceiver() {
            @Override public void onReceive(Context received, Intent intent) {
                if (!Intent.ACTION_USER_UNLOCKED.equals(intent.getAction())) return;
                try {
                    receiverContext.unregisterReceiver(this);
                } catch (IllegalArgumentException ignored) {
                    // Already unregistered after a repeated unlock broadcast.
                }
                synchronized (ClipboardHistoryCompat.class) {
                    unlockReceiverPending = false;
                }
                install(receiverContext);
            }
        };
        IntentFilter filter = new IntentFilter(Intent.ACTION_USER_UNLOCKED);
        if (Build.VERSION.SDK_INT >= 33) {
            receiverContext.registerReceiver(receiver, filter, Context.RECEIVER_NOT_EXPORTED);
        } else {
            receiverContext.registerReceiver(receiver, filter);
        }
        unlockReceiverPending = true;
        android.util.Log.i(TAG, "deferred until user unlock");
    }

    public static List<Entry> snapshot() {
        ClipboardHistoryCompat instance = current;
        if (instance == null) return new ArrayList<>();
        synchronized (instance) {
            instance.prune(System.currentTimeMillis());
            return new ArrayList<>(instance.entries);
        }
    }

    public static void togglePin(long id) {
        ClipboardHistoryCompat instance = current;
        if (instance == null) return;
        synchronized (instance) {
            for (int index = 0; index < instance.entries.size(); index++) {
                Entry entry = instance.entries.get(index);
                if (entry.id != id) continue;
                instance.entries.set(index, new Entry(entry.id, entry.text, entry.time,
                        !entry.pinned, entry.sensitive));
                if (!instance.prune(System.currentTimeMillis())) instance.save();
                return;
            }
        }
    }

    public static void delete(long id) {
        ClipboardHistoryCompat instance = current;
        if (instance == null) return;
        synchronized (instance) {
            for (int index = 0; index < instance.entries.size(); index++) {
                if (instance.entries.get(index).id == id) {
                    instance.entries.remove(index);
                    instance.save();
                    return;
                }
            }
        }
    }

    public static void clear() {
        ClipboardHistoryCompat instance = current;
        if (instance == null) return;
        synchronized (instance) {
            instance.entries.clear();
            instance.save();
        }
    }

    private void capture() {
        if (!enabled || clipboardManager == null || !clipboardManager.hasPrimaryClip()) return;
        ClipData clip = clipboardManager.getPrimaryClip();
        if (clip == null || clip.getItemCount() == 0) return;
        CharSequence text = clip.getItemAt(0).getText();
        if (text == null) return;
        String value = text.toString();
        if (value.isEmpty()) return;
        boolean sensitive = SensitiveClipboardCompat.isSourceSensitive(clip.getDescription());
        if (sensitive) {
            // Source-marked clips stay out of the on-disk history; the stock candidate path
            // already offers one-tap paste for the current clip.
            android.util.Log.i(TAG, "capture skip sensitive length=" + value.length());
            return;
        }
        if (value.length() > MAX_TEXT_LENGTH) value = value.substring(0, MAX_TEXT_LENGTH);
        long now = System.currentTimeMillis();
        synchronized (this) {
            for (int index = 0; index < entries.size(); index++) {
                Entry existing = entries.get(index);
                if (existing.text.equals(value)) {
                    entries.remove(index);
                    entries.add(0, new Entry(existing.id, value, now, existing.pinned, sensitive));
                    if (!prune(now)) save();
                    android.util.Log.i(TAG, "capture dedupe length=" + value.length()
                            + " total=" + entries.size());
                    return;
                }
            }
            entries.add(0, new Entry(nextId(now), value, now, false, sensitive));
            if (!prune(now)) save();
            android.util.Log.i(TAG, "capture length=" + value.length()
                    + " sensitive=" + sensitive + " total=" + entries.size());
        }
    }

    private long nextId(long now) {
        lastId = Math.max(now, lastId + 1);
        return lastId;
    }

    private boolean prune(long now) {
        long retention = normalizeRetention(
                preferences.getLong(KEY_RETENTION, DEFAULT_RETENTION_MS));
        boolean changed = false;
        for (int index = 0; index < entries.size(); index++) {
            Entry entry = entries.get(index);
            if (entry.text.length() > MAX_TEXT_LENGTH) {
                entries.set(index, new Entry(entry.id,
                        entry.text.substring(0, MAX_TEXT_LENGTH), entry.time,
                        entry.pinned, entry.sensitive));
                changed = true;
            }
        }
        if (retention > 0) {
            for (int index = entries.size() - 1; index >= 0; index--) {
                Entry entry = entries.get(index);
                if (!entry.pinned && now - entry.time > retention) {
                    entries.remove(index);
                    changed = true;
                }
            }
        }
        if (entries.size() > capacity) {
            for (int index = entries.size() - 1; index >= 0 && entries.size() > capacity;
                    index--) {
                if (!entries.get(index).pinned) {
                    entries.remove(index);
                    changed = true;
                }
            }
        }
        long total = 0;
        for (Entry entry : entries) total += entry.text.length();
        for (int index = entries.size() - 1;
                index >= 0 && total > MAX_TOTAL_TEXT_LENGTH; index--) {
            Entry entry = entries.get(index);
            if (!entry.pinned) {
                total -= entry.text.length();
                entries.remove(index);
                changed = true;
            }
        }
        if (changed) save();
        return changed;
    }

    private void load() {
        String raw = preferences.getString(KEY_ENTRIES, "");
        if (raw.isEmpty()) return;
        try {
            JSONArray array = new JSONArray(raw);
            for (int index = 0; index < array.length(); index++) {
                JSONObject item = array.optJSONObject(index);
                if (item == null) continue;
                String text = item.optString("text");
                if (text.isEmpty() || "null".equals(text)) continue;
                long id = item.optLong("id");
                entries.add(new Entry(
                        id,
                        text,
                        item.optLong("time"),
                        item.optBoolean("pinned"),
                        item.optBoolean("sensitive")));
                if (id > lastId) lastId = id;
            }
        } catch (Exception unusable) {
            entries.clear();
        }
    }

    private void save() {
        try {
            JSONArray array = new JSONArray();
            for (Entry entry : entries) {
                JSONObject item = new JSONObject();
                item.put("id", entry.id);
                item.put("text", entry.text);
                item.put("time", entry.time);
                item.put("pinned", entry.pinned);
                item.put("sensitive", entry.sensitive);
                array.put(item);
            }
            preferences.edit().putString(KEY_ENTRIES, array.toString()).apply();
        } catch (Exception unusable) {
            // Persistence is best effort; the in-memory list still works for this session.
        }
    }
}
