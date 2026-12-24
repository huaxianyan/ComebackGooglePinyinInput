package com.google.android.inputmethod.pinyin.dictsafety;

import android.content.Context;
import android.content.SharedPreferences;
import android.util.Log;

import com.google.android.apps.inputmethod.libs.hmm.AbstractHmmEngineFactory;
import com.google.android.apps.inputmethod.libs.hmm.SaveDictionaryTask;
import com.google.android.inputmethod.pinyin.rimesync.GoogleNativeDictionaryBridge;

import java.util.ArrayList;
import java.util.Collection;
import java.util.List;
import java.util.concurrent.atomic.AtomicBoolean;

/**
 * The private safety net for users who never configure anything.
 *
 * <p>It keeps a few verified snapshots of the dictionary the engine could actually read, and when
 * that readable view collapses it puts the missing entries back. Nothing is ever deleted, so the
 * repair is idempotent: running it twice, or losing power halfway, cannot make the dictionary worse.
 *
 * <p>No user-facing surface. No dependency on the backup location, on Rime sync, or on the user
 * doing anything at all.
 */
public final class DictionarySafetyGuard {

    private static final String SAVE_LOCK_CLASS =
            "com.google.android.apps.inputmethod.libs.hmm.SaveDictionaryTask";
    private static final String SAVE_LOCK_FIELD = "sSaveLock";

    private static final long CHECK_INTERVAL_MS = 6L * 60L * 60L * 1000L;
    private static final long REPAIR_INTERVAL_MS = 24L * 60L * 60L * 1000L;
    private static final int STRIKES_BEFORE_REPAIR = 2;

    /**
     * One check at a time per dictionary, so two triggers cannot race on the same snapshot.
     *
     * <p>A plain timestamp is not enough: get-then-put is racy, and a timed-out worker would clear
     * the mark of a newer one. Each claim is unique, so a worker can only remove its own.
     */
    private static final java.util.concurrent.ConcurrentMap<DictionarySafetyKind, Claim> BUSY =
            new java.util.concurrent.ConcurrentHashMap<DictionarySafetyKind, Claim>();
    private static final java.util.concurrent.atomic.AtomicLong NEXT_CLAIM =
            new java.util.concurrent.atomic.AtomicLong();

    /** Identifies one worker. Immutable, so identity and equality both work for remove(). */
    private static final class Claim {
        final long started;
        final long id;

        Claim(long started) {
            this.started = started;
            this.id = NEXT_CLAIM.incrementAndGet();
        }
    }
    /**
     * A check that has run this long is treated as stuck and replaced. Reading the dictionary
     * queues behind the app's own save lock, which can wait indefinitely while the keyboard is
     * busy; without this the safety net would silently stop checking for the rest of the process.
     */
    private static final long BUSY_TIMEOUT_MS = 2L * 60L * 1000L;
    private static final Object REPAIR_LOCK = new Object();
    private static final Object RESET_LOCK = new Object();
    private static long sResetGeneration;
    /** How often an unchanged size is worth journaling again. */
    private static final long SAMPLE_INTERVAL_MS = 30L * 1000L;
    /** Sizes kept in the save journal. */
    private static final int SAVE_JOURNAL_LIMIT = 12;

    private DictionarySafetyGuard() {}

    /**
     * Records the dictionary sizes seen at each save boundary. A collapse leaves its own trail here:
     * the last sample before the size drops is the save that lost the entries.
     */
    private static void sampleSave(Context app, DictionarySafetyStore store,
            DictionarySafetyKind kind, long now) {
        long size = DictionarySafetyStore.mainDictionarySize(app, kind);
        long backup = DictionarySafetyStore.backupDictionarySize(app, kind);
        String sample = size + "/" + backup;
        String journal = store.preferences().getString(DictionarySafetyStore.KEY_SAVE_JOURNAL, "");
        if (!journal.isEmpty()) {
            String last = journal.substring(journal.lastIndexOf(';') + 1);
            int colon = last.indexOf(':');
            if (last.endsWith(sample) && colon > 0) {
                try {
                    if (now - Long.parseLong(last.substring(0, colon)) < SAMPLE_INTERVAL_MS) return;
                } catch (NumberFormatException ignored) {
                    // A journal entry we cannot read is simply replaced by a fresh one.
                }
            }
        }
        StringBuilder builder = new StringBuilder();
        String[] parts = (journal.isEmpty() ? "" : journal + ";").concat(now + ":" + sample)
                .split(";");
        for (int index = Math.max(0, parts.length - SAVE_JOURNAL_LIMIT); index < parts.length;
                index++) {
            if (builder.length() > 0) builder.append(';');
            builder.append(parts[index]);
        }
        store.preferences().edit()
                .putString(DictionarySafetyStore.KEY_SAVE_JOURNAL, builder.toString())
                .apply();
    }

    /** Puts the save history next to a collapse, where it survives the next check. */
    private static void markCollapse(long generation, DictionarySafetyStore store, String detail) {
        synchronized (RESET_LOCK) {
            if (generation != sResetGeneration) return;
            store.preferences().edit()
                    .putString(DictionarySafetyStore.KEY_DEBUG, detail + " journal="
                            + store.preferences().getString(
                                    DictionarySafetyStore.KEY_SAVE_JOURNAL, ""))
                    .apply();
        }
    }

    /** Entries the engine can read right now, or -1 when it cannot be asked. */
    public static int readableEntryCount(Context context) {
        if (context == null) return -1;
        Context app = context.getApplicationContext();
        if (app == null) app = context;
        Object factory = engineFactory(app, DictionarySafetyKind.CHINESE);
        return factory == null ? -1 : readableCount(app, factory);
    }

    /**
     * The repair the safety net performed last, worded for the reader, or empty when the last note
     * was not a repair. The status page shows this instead of a warning the repair already fixed.
     */
    public static String lastRepairNote(Context context) {
        if (context == null) return "";
        Context app = context.getApplicationContext();
        if (app == null) app = context;
        String note = new DictionarySafetyStore(app, DictionarySafetyKind.CHINESE)
                .preferences().getString(DictionarySafetyStore.KEY_NOTE, "");
        return note.startsWith("词库文件从") ? note : "";
    }

    /**
     * The last few sizes the Chinese dictionary had at save boundaries, oldest first, as a single
     * line the status page can show. Empty when nothing has been recorded yet.
     */
    public static String recentSaveSizes(Context context, DictionarySafetyKind kind) {
        if (context == null) return "";
        Context app = context.getApplicationContext();
        if (app == null) app = context;
        String journal = new DictionarySafetyStore(app, kind)
                .preferences().getString(DictionarySafetyStore.KEY_SAVE_JOURNAL, "");
        if (journal.isEmpty()) return "";
        String[] parts = journal.split(";");
        StringBuilder builder = new StringBuilder();
        for (int index = Math.max(0, parts.length - 5); index < parts.length; index++) {
            int colon = parts[index].indexOf(':');
            int slash = parts[index].indexOf('/');
            if (colon < 0 || slash < colon) continue;
            long size;
            try {
                size = Long.parseLong(parts[index].substring(colon + 1, slash));
            } catch (NumberFormatException unreadable) {
                continue;
            }
            // Samples taken before the dictionary existed say nothing useful to a reader.
            if (size <= 0L) continue;
            if (builder.length() > 0) builder.append("、");
            builder.append(formatSize(size));
        }
        return builder.toString();
    }

    private static String formatSize(long bytes) {
        if (bytes < 1024L) return bytes + " 字节";
        long kilobytes = Math.round(bytes / 1024.0);
        return kilobytes + " KB";
    }

    /** Entry point used by the existing dictionary-save hooks. Cheap when it is not time to look. */
    public static void request(final Context context) {
        if (context == null) return;
        final Context app = context.getApplicationContext();
        if (app == null) return;
        if (android.os.Build.VERSION.SDK_INT >= 24) {
            android.os.UserManager users =
                    app.getSystemService(android.os.UserManager.class);
            if (users != null && !users.isUserUnlocked()) return;
        }
        long now = System.currentTimeMillis();
        app.getSharedPreferences(DictionarySafetyKind.CHINESE.preferencesName,
                Context.MODE_PRIVATE).edit()
                .putString(DictionarySafetyStore.KEY_DEBUG, "request-entered " + now)
                .apply();
        for (final DictionarySafetyKind kind : DictionarySafetyKind.values()) {
            final DictionarySafetyStore store = new DictionarySafetyStore(app, kind);
            sampleSave(app, store, kind, now);
            if (paused(app, kind)) continue;
            if (now - store.preferences().getLong(
                    DictionarySafetyStore.KEY_LAST_CHECK, 0L) < CHECK_INTERVAL_MS) {
                continue;
            }
            // Mark the attempt before starting: a check that dies still counts as this round's
            // attempt, and the timestamp proves the entry point was reached.
            store.preferences().edit()
                    .putLong(DictionarySafetyStore.KEY_LAST_CHECK, now)
                    .apply();
            final Claim claim = new Claim(now);
            Claim running = BUSY.putIfAbsent(kind, claim);
            if (running != null) {
                if (now - running.started < BUSY_TIMEOUT_MS) continue;
                // Timed out, but the old worker may still be writing. Replace only if nobody else
                // beat us to it, and keep the old claim object so it can never clear our mark.
                if (!BUSY.replace(kind, running, claim)) continue;
            }
            final long resetGeneration;
            synchronized (RESET_LOCK) {
                resetGeneration = sResetGeneration;
            }
            Thread worker = new Thread(new Runnable() {
                @Override public void run() {
                    synchronized (RESET_LOCK) {
                        if (resetGeneration == sResetGeneration) {
                            store.preferences().edit()
                                    .putString(DictionarySafetyStore.KEY_DEBUG, "worker-started")
                                    .apply();
                        }
                    }
                    try {
                        runOnce(app, store, kind, resetGeneration);
                    } catch (Throwable unrecoverable) {
                        record(resetGeneration, store,
                                "检查未完成：" + unrecoverable.getClass().getSimpleName());
                    } finally {
                        synchronized (RESET_LOCK) {
                            if (resetGeneration == sResetGeneration) {
                                store.preferences().edit()
                                        .putLong(DictionarySafetyStore.KEY_LAST_CHECK,
                                                System.currentTimeMillis())
                                        .apply();
                                // Keep a collapse record: it carries the save journal that explains
                                // when the dictionary last shrank, and the ordinary finish marker
                                // would erase it.
                                String debug = store.preferences().getString(
                                        DictionarySafetyStore.KEY_DEBUG, "");
                                if (!debug.startsWith("file-collapsed")
                                        && !debug.startsWith("count-collapsed")) {
                                    store.preferences().edit()
                                            .putString(DictionarySafetyStore.KEY_DEBUG,
                                                    "worker-finished")
                                            .apply();
                                }
                            }
                        }
                        BUSY.remove(kind, claim);
                    }
                }
            }, "dictionary-safety");
            worker.setPriority(Thread.MIN_PRIORITY);
            worker.start();
        }
    }

    public static boolean acceptManualBackup(Context context, String event) {
        if (event == null || event.isEmpty() || DictionaryCompactionGuard.isUnavailable(event)
                || !event.equals(DictionaryCompactionGuard.backupEvent(context))) return false;
        DictionarySafetyKind kind = DictionarySafetyKind.CHINESE;
        long size = DictionarySafetyStore.mainDictionarySize(context, kind);
        int readable = readableEntryCount(context);
        if (size <= 0L || readable <= 0) return false;
        synchronized (com.google.android.apps.inputmethod.libs.hmm.SaveDictionaryTask.sSaveLock) {
            if (!event.equals(DictionaryCompactionGuard.backupEvent(context))
                    || DictionarySafetyStore.mainDictionarySize(context, kind) != size) return false;
            // The pre-compaction high water would otherwise roll back the accepted dictionary.
            if (!new DictionarySafetyStore(context, kind).preferences().edit()
                    .putLong(DictionarySafetyStore.KEY_FILE_HIGH_WATER, size)
                    .putLong(DictionarySafetyStore.KEY_KNOWN_FILE_SIZE, size)
                    .putInt(DictionarySafetyStore.KEY_KNOWN_COUNT, readable)
                    .putInt(DictionarySafetyStore.KEY_STRIKES, 0).commit()) return false;
            DictionaryCompactionGuard.acknowledgeBackup(context, event);
            return true;
        }
    }

    static boolean paused(Context context, DictionarySafetyKind kind) {
        if (kind != DictionarySafetyKind.CHINESE) return false;
        return DictionarySafetyPolicy.pauseSafety(kind, DictionaryCompactionGuard.isPending(context));
    }

    private static void runOnce(Context context, DictionarySafetyStore store,
            DictionarySafetyKind kind, long generation) {
        if (!isCurrent(generation)) return;
        if (paused(context, kind) || protectFile(context, store, kind, generation)) {
            // The engine still holds the file that was on disk before the repair, so whatever it
            // reports now describes the old dictionary. Leave every baseline alone and let the
            // repair note stand instead of overwriting it with a stale count.
            return;
        }
        if (!isCurrent(generation)) return;
        Object factory = engineFactory(context, kind);
        if (factory == null) {
            record(generation, store, "引擎尚未就绪，本次跳过");
            return;
        }
        if (!kind.entryCounts) {
            // The factory does not list this file's entries, so only the bytes can be watched.
            capture(context, store, kind, factory, -1, 0, generation);
            rotate(generation, store);
            return;
        }
        int readable = readableCount(context, factory);
        if (!isCurrent(generation) || paused(context, kind)) return;
        if (readable < 0) {
            record(generation, store, "暂时读不出条目数，本次跳过");
            return;
        }

        SharedPreferences preferences = store.preferences();
        final int known;
        synchronized (RESET_LOCK) {
            if (generation != sResetGeneration) return;
            known = DictionarySafetyPolicy.nextKnownCount(
                    preferences.getInt(DictionarySafetyStore.KEY_KNOWN_COUNT, 0), readable);
            preferences.edit().putInt(DictionarySafetyStore.KEY_KNOWN_COUNT, known).apply();
        }

        if (!DictionarySafetyPolicy.isCollapsed(readable, known)) {
            synchronized (RESET_LOCK) {
                if (generation != sResetGeneration) return;
                preferences.edit().putInt(DictionarySafetyStore.KEY_STRIKES, 0).apply();
            }
            capture(context, store, kind, factory, readable, known, generation);
            rotate(generation, store);
            return;
        }
        if (!isCurrent(generation)) return;
        markCollapse(generation, store, "count-collapsed " + readable + "/" + known);
        Boolean stillOnDisk = entriesCouldStillBeOnDisk(
                context, kind, preferences, readable, known);
        if (!isCurrent(generation) || paused(context, kind)) return;
        if (stillOnDisk == null) {
            // Nothing recorded to compare against yet. Learn the current file size and leave the
            // dictionary alone this round rather than guessing in either direction.
            long size = DictionarySafetyStore.mainDictionarySize(context, kind);
            if (size > 0L) {
                synchronized (RESET_LOCK) {
                    if (generation != sResetGeneration) return;
                    preferences.edit()
                            .putLong(DictionarySafetyStore.KEY_KNOWN_FILE_SIZE, size).apply();
                }
            }
            record(generation, store,
                    "词条数从 " + known + " 条降到 " + readable + " 条，缺少文件大小基线");
            return;
        }
        if (!stillOnDisk.booleanValue()) {
            // The file shrank with the count, so the words really are gone: the user deleted them,
            // or something else did. Adopt the smaller dictionary instead of resurrecting words
            // nobody asked for.
            synchronized (RESET_LOCK) {
                if (generation != sResetGeneration) return;
                preferences.edit()
                        .putInt(DictionarySafetyStore.KEY_STRIKES, 0)
                        .putInt(DictionarySafetyStore.KEY_KNOWN_COUNT, readable)
                        .apply();
            }
            record(generation, store,
                    "词条数降到 " + readable + " 条，文件同步变小，按删除处理");
            capture(context, store, kind, factory, readable, readable, generation);
            rotate(generation, store);
            return;
        }

        final int strikes;
        synchronized (RESET_LOCK) {
            if (generation != sResetGeneration) return;
            strikes = preferences.getInt(DictionarySafetyStore.KEY_STRIKES, 0) + 1;
            preferences.edit().putInt(DictionarySafetyStore.KEY_STRIKES, strikes).apply();
        }
        if (strikes < STRIKES_BEFORE_REPAIR) {
            record(generation, store,
                    "词条数从 " + known + " 条降到 " + readable + " 条，等待复核");
            return;
        }
        synchronized (RESET_LOCK) {
            if (generation != sResetGeneration) return;
            if (System.currentTimeMillis() - preferences.getLong(
                    DictionarySafetyStore.KEY_LAST_REPAIR, 0L) < REPAIR_INTERVAL_MS) {
                return;
            }
            preferences.edit()
                    .putLong(DictionarySafetyStore.KEY_LAST_REPAIR, System.currentTimeMillis())
                    .apply();
        }
        repair(context, store, kind, factory, readable, known, generation);
    }

    private static boolean isCurrent(long generation) {
        synchronized (RESET_LOCK) {
            return generation == sResetGeneration;
        }
    }

    private static void rotate(long generation, DictionarySafetyStore store) {
        synchronized (RESET_LOCK) {
            if (generation != sResetGeneration) return;
            store.rotate(true);
        }
    }

    /**
     * Keeps the dictionary file itself safe, without asking the engine anything.
     *
     * <p>The engine holds the user dictionary in memory and does not read the file back, so its
     * export can come back empty while the words are all still on disk. Byte copies keep the words
     * recoverable in that state, and a file that suddenly shrinks is the one loss signal that does
     * not depend on the engine at all.
     */
    private static boolean protectFile(Context context, DictionarySafetyStore store,
            DictionarySafetyKind kind, long generation) {
        SharedPreferences preferences = store.preferences();
        DictionaryFileSnapshot files = new DictionaryFileSnapshot(context, kind);
        if (!isCurrent(generation)) return true;
        byte[] current;
        try {
            synchronized (SaveDictionaryTask.sSaveLock) {
                current = files.readOrThrow();
            }
        } catch (java.io.IOException unreadable) {
            // A failed read is not an empty file. Permissions, transient I/O errors and handle
            // exhaustion all land here; updating the baseline or restoring a copy from here would
            // turn one failed read into a real rollback.
            record(generation, store, "词库文件读取失败，已跳过本次检查");
            return false;
        }
        if (!isCurrent(generation) || paused(context, kind)) return true;
        long size = current == null ? 0L : current.length;
        final long high;
        synchronized (RESET_LOCK) {
            if (generation != sResetGeneration) return true;
            high = preferences.getLong(DictionarySafetyStore.KEY_FILE_HIGH_WATER, 0L);
            if (size > high) {
                preferences.edit()
                        .putLong(DictionarySafetyStore.KEY_FILE_HIGH_WATER, size)
                        .apply();
            }
        }
        if (!DictionarySafetyPolicy.isFileCollapsed(size, high)) {
            synchronized (RESET_LOCK) {
                if (generation != sResetGeneration) return true;
                files.keep(current);
            }
            return false;
        }
        markCollapse(generation, store, "file-collapsed " + size + "/" + high);
        synchronized (RESET_LOCK) {
            if (generation != sResetGeneration) return true;
            byte[] recovered = files.newestAtLeast(high / 2L);
            if (paused(context, kind)) return true;
            if (recovered != null && files.restore(recovered, current)) {
                record(generation, store,
                        "词库文件从 " + size + " 字节恢复到 " + recovered.length + " 字节，"
                        + "重启输入法后生效");
                return true;
            }
        }
        if (!isCurrent(generation) || paused(context, kind)) return true;
        record(generation, store, "词库文件只剩 " + size + " 字节，暂时没有可用的完整副本");
        return false;
    }

    /**
     * True when the engine's view of the dictionary collapsed while the file still holds the words.
     *
     * <p>Every writer goes through that view: it is what prepare reads and what persist writes back.
     * A caller about to replace the file therefore has to know that writing would drop everything
     * the view cannot see, which is a loss the file copies can only fix afterwards.
     */
    public static boolean looksCollapsed(Context context, DictionarySafetyKind kind) {
        if (context == null) return false;
        Context app = context.getApplicationContext();
        if (app == null) app = context;
        Object factory = engineFactory(app, kind);
        if (factory == null) return false;
        int readable = readableCount(app, factory);
        if (readable < 0) return false;
        SharedPreferences preferences = new DictionarySafetyStore(app, kind).preferences();
        int known = preferences.getInt(DictionarySafetyStore.KEY_KNOWN_COUNT, 0);
        if (!DictionarySafetyPolicy.isCollapsed(readable, known)) return false;
        return Boolean.TRUE.equals(
                entriesCouldStillBeOnDisk(app, kind, preferences, readable, known));
    }

    /** Drops the file baseline and copies, used when the user deliberately clears the dictionary. */
    public static void forget(Context context) {
        if (context == null) return;
        Context app = context.getApplicationContext();
        if (app == null) app = context;
        synchronized (RESET_LOCK) {
            sResetGeneration++;
            // The clear task empties USER_DICTIONARY for both pinyin and English; the learned
            // Personal.en.dict dictionary is not part of that action.
            for (DictionarySafetyKind kind : new DictionarySafetyKind[] {
                    DictionarySafetyKind.CHINESE, DictionarySafetyKind.ENGLISH_USER}) {
                DictionarySafetyStore store = new DictionarySafetyStore(app, kind);
                store.forget();
                new DictionaryFileSnapshot(app, kind).forget();
                if (!store.preferences().edit().clear().commit()) {
                    Log.e("DictionarySafety", "Could not reset safety history");
                }
            }
        }
        DictionaryCompactionGuard.acknowledgeBackup(
                app, DictionaryCompactionGuard.backupEvent(app));
    }

    /**
     * True when the dictionary file is far larger than the readable count can explain, which means
     * the entries are still on disk and only the engine's view of them shrank.
     *
     * <p>Both sides of this comparison come from this installation's own history: the recorded
     * count and the file size recorded with it. No fixed byte counts are assumed, because every
     * user's dictionary has its own size per entry.
     */
    private static Boolean entriesCouldStillBeOnDisk(Context context, DictionarySafetyKind kind,
            SharedPreferences preferences, int readable, int known) {
        return DictionarySafetyPolicy.wordsLikelyStillOnDisk(
                preferences.getLong(DictionarySafetyStore.KEY_KNOWN_FILE_SIZE, 0L),
                DictionarySafetyStore.mainDictionarySize(context, kind), readable, known);
    }

    /** Writes a snapshot of a dictionary that currently reads as healthy. */
    private static void capture(Context context, DictionarySafetyStore store,
            DictionarySafetyKind kind, Object factory,
            int readable, int known, long generation) {
        synchronized (RESET_LOCK) {
            if (generation != sResetGeneration || paused(context, kind)) return;
            // Every kind records its file size, which is what looksCollapsed needs before anything
            // can be compared; only the Chinese dictionary also stores an entry snapshot.
            store.preferences().edit()
                    .putLong(DictionarySafetyStore.KEY_KNOWN_FILE_SIZE,
                            DictionarySafetyStore.mainDictionarySize(context, kind))
                    .apply();
        }
        if (kind != DictionarySafetyKind.CHINESE) return;
        if (!DictionarySafetyPolicy.acceptsSnapshot(readable, known)) return;
        List<DictionarySafetySnapshot.Entry> entries = entries(
                generation, store, context, factory);
        if (!isCurrent(generation)) return;
        if (entries == null || entries.isEmpty()) {
            record(generation, store,
                    "词条明细暂时读不出（计数 " + readable + " 条），本次跳过快照");
            return;
        }
        DictionarySafetySnapshot snapshot = DictionarySafetySnapshot.of(readable, entries);
        synchronized (RESET_LOCK) {
            if (generation != sResetGeneration || paused(context, kind)) return;
            List<DictionarySafetyStore.StoredSnapshot> stored = store.snapshots();
            if (!stored.isEmpty() && DictionarySafetyStore.fingerprint(stored.get(0).snapshot)
                    == DictionarySafetyStore.fingerprint(snapshot)) {
                return;
            }
            store.write(snapshot);
        }
    }

    /** Puts back entries the readable view lost. Never deletes anything. */
    private static void repair(Context context, DictionarySafetyStore store,
            DictionarySafetyKind kind, Object factory,
            int readable, int known, long generation) {
        DictionarySafetyStore.StoredSnapshot source;
        synchronized (RESET_LOCK) {
            if (generation != sResetGeneration) return;
            source = store.newestRepairable(known);
        }
        if (source == null) {
            record(generation, store, "词条数降到 " + readable + " 条，但没有可用的安全快照");
            return;
        }
        List<GoogleNativeDictionaryBridge.Change> changes =
                new ArrayList<GoogleNativeDictionaryBridge.Change>(
                        source.snapshot.entries.size());
        for (DictionarySafetySnapshot.Entry entry : source.snapshot.entries) {
            changes.add(GoogleNativeDictionaryBridge.Change.addition(
                    entry.code, entry.phrase, entry.count));
        }
        synchronized (RESET_LOCK) {
            if (generation != sResetGeneration) return;
            Object lock = saveLock();
            synchronized (lock == null ? REPAIR_LOCK : lock) {
                if (paused(context, kind)) return;
                try {
                    GoogleNativeDictionaryBridge.recover(
                            context, (AbstractHmmEngineFactory) factory, changes);
                } catch (Throwable failed) {
                    record(generation, store,
                            "恢复未完成：" + failed.getClass().getSimpleName());
                    return;
                }
            }
        }
        if (!isCurrent(generation)) return;
        int restored = readableCount(context, factory);
        if (!isCurrent(generation)) return;
        if (DictionarySafetyPolicy.isCollapsed(restored, known)) {
            record(generation, store,
                    "恢复后仍只有 " + restored + " 条，快照 " + source.file.getName());
            return;
        }
        record(generation, store, "已从安全快照恢复，词条数回到 " + restored + " 条");
        synchronized (RESET_LOCK) {
            if (generation != sResetGeneration) return;
            store.preferences().edit().putInt(DictionarySafetyStore.KEY_STRIKES, 0).apply();
        }
        capture(context, store, kind, factory, restored, known, generation);
    }

    private static int readableCount(Context context, Object factory) {
        try {
            return GoogleNativeDictionaryBridge.readPresence(
                    context, (AbstractHmmEngineFactory) factory).totalEntryCount;
        } catch (Throwable unavailable) {
            return -1;
        }
    }

    private static List<DictionarySafetySnapshot.Entry> entries(
            long generation, DictionarySafetyStore store, Context context, Object factory) {
        try {
            Collection<GoogleNativeDictionaryBridge.GoogleEntry> readable =
                    GoogleNativeDictionaryBridge.read(
                            context, (AbstractHmmEngineFactory) factory).entries.values();
            List<DictionarySafetySnapshot.Entry> entries =
                    new ArrayList<DictionarySafetySnapshot.Entry>(readable.size());
            for (GoogleNativeDictionaryBridge.GoogleEntry entry : readable) {
                entries.add(new DictionarySafetySnapshot.Entry(
                        entry.phrase, entry.code, entry.count));
            }
            return entries;
        } catch (Throwable unavailable) {
            record(generation, store, "读取词条失败：" + unavailable);
            return null;
        }
    }

    private static Object engineFactory(Context context, DictionarySafetyKind kind) {
        try {
            Object factory = Class.forName(kind.engineFactoryClass)
                    .getMethod("a", Context.class).invoke(null, context);
            return factory instanceof AbstractHmmEngineFactory ? factory : null;
        } catch (Throwable unavailable) {
            return null;
        }
    }

    private static Object saveLock() {
        try {
            return Class.forName(SAVE_LOCK_CLASS).getField(SAVE_LOCK_FIELD).get(null);
        } catch (Throwable unavailable) {
            return null;
        }
    }

    private static void record(long generation, DictionarySafetyStore store, String note) {
        synchronized (RESET_LOCK) {
            if (generation != sResetGeneration) return;
            store.preferences().edit()
                    .putString(DictionarySafetyStore.KEY_NOTE, note)
                    .putLong(DictionarySafetyStore.KEY_LAST_CHECK, System.currentTimeMillis())
                    .apply();
        }
    }
}
