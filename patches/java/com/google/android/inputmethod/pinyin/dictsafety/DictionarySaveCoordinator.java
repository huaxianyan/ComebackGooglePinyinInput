package com.google.android.inputmethod.pinyin.dictsafety;

import android.content.Context;
import android.content.SharedPreferences;
import android.os.Build;
import android.os.Looper;
import android.util.Log;
import com.google.android.apps.inputmethod.libs.hmm.AbstractHmmEngineFactory;
import com.google.android.apps.inputmethod.libs.hmm.AbstractHmmEngineFactory.MutableDictionaryType;
import com.google.android.apps.inputmethod.libs.hmm.DictionaryAccessor;
import com.google.android.apps.inputmethod.libs.hmm.SaveDictionaryTask;
import java.util.HashSet;
import java.util.Set;
import java.util.concurrent.atomic.AtomicLong;

/**
 * Separates the short dictionary transaction from expensive native compaction.
 */
public final class DictionarySaveCoordinator {
    private static final String TAG = "DictionarySave";
    private static final String PENDING_PREFS = "dictionary_save_pending";
    private static final AtomicLong STATE_VERSION = new AtomicLong();
    private static final Object COMPACTION_LOCK = new Object();
    private static final Set<String> PENDING = new HashSet<String>();

    private DictionarySaveCoordinator() {}

    public static void noteMutation() {
        STATE_VERSION.incrementAndGet();
    }

    private static boolean isMainThread() {
        Looper main = Looper.getMainLooper();
        return main != null && main.getThread() == Thread.currentThread();
    }

    private static String pendingKey(AbstractHmmEngineFactory factory, MutableDictionaryType type) {
        return factory.getClass().getName() + ":" + type.name();
    }

    private static SharedPreferences pendingPrefs(Context context) {
        if (Build.VERSION.SDK_INT >= 24) {
            context = context.createDeviceProtectedStorageContext();
        }
        return context.getSharedPreferences(PENDING_PREFS, Context.MODE_PRIVATE);
    }

    private static synchronized void markPending(Context context, AbstractHmmEngineFactory factory,
            MutableDictionaryType type) {
        String key = pendingKey(factory, type);
        PENDING.add(key);
        try {
            if (!pendingPrefs(context).edit().putBoolean(key, true).commit()) {
                Log.e(TAG, "Could not persist pending dictionary save");
            }
        } catch (RuntimeException unavailable) {
            Log.e(TAG, "Could not persist pending dictionary save");
        }
    }

    private static synchronized void clearPending(Context context, AbstractHmmEngineFactory factory,
            MutableDictionaryType type) {
        String key = pendingKey(factory, type);
        boolean inMemory = PENDING.remove(key);
        try {
            SharedPreferences preferences = pendingPrefs(context);
            if (!inMemory && !preferences.contains(key)) return;
            if (!preferences.edit().remove(key).commit()) {
                PENDING.add(key);
                Log.e(TAG, "Could not clear pending dictionary save");
            }
        } catch (RuntimeException unavailable) {
            PENDING.add(key);
            Log.e(TAG, "Could not clear pending dictionary save");
        }
    }

    public static synchronized boolean needsBackgroundSave(Context context,
            AbstractHmmEngineFactory factory) {
        if (context == null || factory == null) return false;
        String prefix = factory.getClass().getName() + ":";
        for (String key : PENDING) {
            if (key.startsWith(prefix)) return true;
        }
        try {
            for (String key : pendingPrefs(context).getAll().keySet()) {
                if (key.startsWith(prefix)) return true;
            }
        } catch (RuntimeException unavailable) {
            return false;
        }
        return false;
    }

    public static void saveDictionary(Context context, AbstractHmmEngineFactory factory,
            MutableDictionaryType type) {
        if (context == null || factory == null || type == null) return;
        if (factory.getMutableDictionaryFileName(type) == null) return;
        boolean userDictionary = type == MutableDictionaryType.USER_DICTIONARY;
        int target = (int) ((userDictionary ? 500000 : 10000) * 0.9);
        if (isMainThread()) {
            saveOnMainThread(context, factory, type, target, userDictionary);
        } else {
            saveInBackground(context, factory, type, target, userDictionary);
        }
    }

    private static void saveOnMainThread(Context context, AbstractHmmEngineFactory factory,
            MutableDictionaryType type, int target, boolean userDictionary) {
        boolean deferred = false;
        boolean persisted = false;
        synchronized (SaveDictionaryTask.sSaveLock) {
            DictionaryAccessor accessor = null;
            try {
                accessor = new DictionaryAccessor(context, factory, type);
                if (!accessor.duplicateDictionary()) return;
                if (userDictionary || accessor.getDictionarySize() > target) {
                    deferred = true;
                } else {
                    accessor.compact(target);
                }
                try {
                    persisted = accessor.persist();
                } catch (RuntimeException failure) {
                    Log.e(TAG, "Could not persist dictionary");
                }
                try {
                    accessor.close();
                } catch (RuntimeException failure) {
                    Log.e(TAG, "Could not close dictionary accessor");
                } finally {
                    accessor = null;
                }
                try {
                    factory.refreshMutableDictionaryData(type);
                } catch (RuntimeException failure) {
                    Log.e(TAG, "Could not refresh dictionary data");
                }
                noteMutation();
                if (deferred || !persisted) {
                    markPending(context, factory, type);
                } else {
                    clearPending(context, factory, type);
                }
            } finally {
                if (accessor != null) {
                    try {
                        accessor.close();
                    } catch (RuntimeException ignored) {
                    }
                }
            }
        }
        if (deferred || !persisted) {
            try {
                SaveDictionaryTask.launchTaskIfNeeded(context, factory);
            } catch (RuntimeException unavailable) {
                Log.e(TAG, "Could not launch pending dictionary save");
            }
        }
    }

    private static void saveInBackground(Context context, AbstractHmmEngineFactory factory,
            MutableDictionaryType type, int target, boolean userDictionary) {
        synchronized (COMPACTION_LOCK) {
            DictionaryAccessor accessor = null;
            try {
                long stamp;
                synchronized (SaveDictionaryTask.sSaveLock) {
                    stamp = STATE_VERSION.get();
                    accessor = new DictionaryAccessor(context, factory, type);
                    if (!accessor.duplicateDictionary()) return;
                }
                boolean chineseUser = userDictionary
                        && "bdt".equals(factory.getClass().getName());
                int before = chineseUser ? accessor.getDictionaryCount() : 0;
                try {
                    accessor.compact(target);
                } catch (RuntimeException failure) {
                    markPending(context, factory, type);
                    Log.e(TAG, "Could not compact dictionary");
                    return;
                }
                synchronized (SaveDictionaryTask.sSaveLock) {
                    if (STATE_VERSION.get() != stamp) {
                        markPending(context, factory, type);
                        return;
                    }
                    DictionaryCompactionGuard.Recorded event = null;
                    if (chineseUser) {
                        int after = accessor.getDictionaryCount();
                        if (after < before) {
                            event = DictionaryCompactionGuard.record(context, before, after);
                            if (event == null) {
                                markPending(context, factory, type);
                                return;
                            }
                        }
                    }
                    boolean persisted = false;
                    try {
                        persisted = accessor.persist();
                    } catch (RuntimeException failure) {
                        Log.e(TAG, "Could not persist dictionary");
                    }
                    if (!persisted && event != null && !event.id.isEmpty()) {
                        DictionaryCompactionGuard.discard(context, event);
                    }
                    try {
                        accessor.close();
                    } catch (RuntimeException failure) {
                        Log.e(TAG, "Could not close dictionary accessor");
                    } finally {
                        accessor = null;
                    }
                    try {
                        factory.refreshMutableDictionaryData(type);
                    } catch (RuntimeException failure) {
                        Log.e(TAG, "Could not refresh dictionary data");
                    }
                    noteMutation();
                    if (persisted) {
                        clearPending(context, factory, type);
                    } else {
                        markPending(context, factory, type);
                    }
                }
            } finally {
                if (accessor != null) {
                    try {
                        accessor.close();
                    } catch (RuntimeException ignored) {
                    }
                }
            }
        }
    }
}
