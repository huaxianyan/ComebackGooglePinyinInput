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

    private static SharedPreferences store(Context context) {
        if (Build.VERSION.SDK_INT >= 24) context = context.createDeviceProtectedStorageContext();
        return context.getSharedPreferences("dictionary_compaction", Context.MODE_PRIVATE);
    }

    public static synchronized boolean record(Context context, int before, int after) {
        if (after >= before) return true;
        String id = UUID.randomUUID().toString();
        try {
            // The native save can reach disk before an asynchronous preference write.
            if (store(context).edit().putString(SYNC, id).putString(BACKUP, id).commit()) return true;
        } catch (RuntimeException ignored) {
        }
        Log.e("DictionaryGuard", "Could not persist dictionary compaction event");
        return false;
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

    private static synchronized void clear(Context context, String key, String id) {
        if (id == null || id.isEmpty() || UNAVAILABLE.equals(id)) return;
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
}
