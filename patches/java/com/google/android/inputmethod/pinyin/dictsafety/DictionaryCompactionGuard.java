package com.google.android.inputmethod.pinyin.dictsafety;

import android.content.Context;
import android.content.SharedPreferences;
import android.os.Build;
import android.util.Log;
import java.util.UUID;

public final class DictionaryCompactionGuard {
    private static final String SYNC = "sync";
    private static final String BACKUP = "backup";
    private static final String UNAVAILABLE = "unavailable";

    private DictionaryCompactionGuard() {}

    public static final class Recorded {
        final String id;
        final String previousSync;
        final String previousBackup;

        Recorded(String id, String previousSync, String previousBackup) {
            this.id = id;
            this.previousSync = previousSync;
            this.previousBackup = previousBackup;
        }
    }

    private static SharedPreferences store(Context context) {
        if (Build.VERSION.SDK_INT >= 24) context = context.createDeviceProtectedStorageContext();
        return context.getSharedPreferences("dictionary_compaction", Context.MODE_PRIVATE);
    }

    public static synchronized Recorded record(Context context, int before, int after) {
        if (after >= before) return new Recorded("", "", "");
        String id = UUID.randomUUID().toString();
        try {
            SharedPreferences prefs = store(context);
            String previousSync = prefs.getString(SYNC, "");
            String previousBackup = prefs.getString(BACKUP, "");
            // The native save can reach disk before an asynchronous preference write.
            if (prefs.edit().putString(SYNC, id).putString(BACKUP, id).commit()) {
                return new Recorded(id, previousSync, previousBackup);
            }
            SharedPreferences.Editor revert = prefs.edit().remove(SYNC).remove(BACKUP);
            if (!previousSync.isEmpty()) revert.putString(SYNC, previousSync);
            if (!previousBackup.isEmpty()) revert.putString(BACKUP, previousBackup);
            revert.commit();
        } catch (RuntimeException ignored) {
        }
        Log.e("DictionaryGuard", "Could not persist dictionary compaction event");
        return null;
    }

    private static synchronized String read(Context context, String key) {
        try {
            return store(context).getString(key, "");
        } catch (RuntimeException unavailable) {
            return UNAVAILABLE;
        }
    }

    public static String event(Context context) {
        return read(context, SYNC);
    }

    public static String backupEvent(Context context) {
        return read(context, BACKUP);
    }

    public static boolean isPending(Context context) {
        return !backupEvent(context).isEmpty();
    }

    public static boolean isUnavailable(String id) {
        return UNAVAILABLE.equals(id);
    }

    private static synchronized void clear(Context context, String key, String id) {
        if (id == null || id.isEmpty() || isUnavailable(id)) return;
        try {
            SharedPreferences prefs = store(context);
            if (!id.equals(prefs.getString(key, ""))) return;
            if (!prefs.edit().remove(key).commit()) {
                // A failed commit still changes the in-process preference cache.
                prefs.edit().putString(key, id).commit();
                Log.e("DictionaryGuard", "Could not persist compaction acknowledgement");
            }
        } catch (RuntimeException unavailable) {
            Log.e("DictionaryGuard", "Could not clear dictionary compaction event");
        }
    }

    public static void acknowledge(Context context, String id) {
        clear(context, SYNC, id);
    }

    public static void acknowledgeBackup(Context context, String id) {
        clear(context, BACKUP, id);
    }

    public static synchronized void discard(Context context, Recorded event) {
        if (event == null || event.id == null || event.id.isEmpty() || isUnavailable(event.id)) {
            return;
        }
        try {
            SharedPreferences prefs = store(context);
            String sync = prefs.getString(SYNC, "");
            String backup = prefs.getString(BACKUP, "");
            boolean restoreSync = event.id.equals(sync);
            boolean restoreBackup = event.id.equals(backup);
            if (!restoreSync && !restoreBackup) return;
            SharedPreferences.Editor editor = prefs.edit();
            if (restoreSync) putOrRemove(editor, SYNC, event.previousSync);
            if (restoreBackup) putOrRemove(editor, BACKUP, event.previousBackup);
            if (editor.commit()) return;
            SharedPreferences.Editor revert = prefs.edit();
            if (restoreSync) revert.putString(SYNC, sync);
            if (restoreBackup) revert.putString(BACKUP, backup);
            revert.commit();
        } catch (RuntimeException unavailable) {
        }
        Log.e("DictionaryGuard", "Could not discard dictionary compaction event");
    }

    private static void putOrRemove(SharedPreferences.Editor editor, String key, String value) {
        if (value == null || value.isEmpty()) editor.remove(key);
        else editor.putString(key, value);
    }
}
