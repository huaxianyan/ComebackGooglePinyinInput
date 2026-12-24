package com.google.android.inputmethod.pinyin;

import android.content.ContentResolver;
import android.content.Context;
import android.content.SharedPreferences;
import android.content.UriPermission;
import android.database.Cursor;
import android.net.Uri;
import android.os.Build;
import android.os.Handler;
import android.os.Looper;
import android.provider.DocumentsContract;
import android.util.Log;
import android.widget.Toast;

import com.google.android.apps.inputmethod.libs.framework.core.TaskListener;
import com.google.android.inputmethod.pinyin.dictsafety.DictionaryCompactionGuard;
import com.google.android.inputmethod.pinyin.dictsafety.DictionarySafetyGuard;
import com.google.android.inputmethod.pinyin.dictsafety.DictionarySafetyPolicy;

import java.io.ByteArrayOutputStream;
import java.io.InputStream;
import java.io.OutputStream;
import java.lang.reflect.Constructor;
import java.lang.reflect.Method;
import java.security.MessageDigest;
import java.text.SimpleDateFormat;
import java.util.ArrayList;
import java.util.Collections;
import java.util.Comparator;
import java.util.Date;
import java.util.List;
import java.util.Locale;
import java.util.UUID;
import java.util.concurrent.ExecutorService;
import java.util.concurrent.Executors;

/** Provider-backed rotating exports for manual recovery after clear-data/uninstall. */
public final class DictionaryAutoBackupCompat {
    static final String PREFS = "dictionary_local_backup_preferences";
    static final String KEY_ENABLED = "dictionary_auto_backup_enabled";
    static final String KEY_TREE_URI = "dictionary_auto_backup_tree_uri";
    static final String KEY_TREE_LABEL = "dictionary_auto_backup_tree_label";
    static final String KEY_INTERVAL = "dictionary_auto_backup_interval_days";
    static final String KEY_RETENTION = "dictionary_auto_backup_retention_count";
    static final String KEY_LAST_ENTRY_COUNT = "dictionary_auto_backup_last_entry_count";
    static final String KEY_HIGH_WATER_ENTRY_COUNT =
            "dictionary_auto_backup_high_water_entry_count";
    static final String KEY_KEPT_WHILE_COLLAPSED = "dictionary_auto_backup_kept_while_collapsed";
    static final String KEY_LAST_SUCCESS = "dictionary_auto_backup_last_success_time";
    static final String KEY_LAST_ATTEMPT = "dictionary_auto_backup_last_attempt_time";
    static final String KEY_LAST_STATUS = "dictionary_auto_backup_last_status";
    /** What actually failed, so a failure in the field can be diagnosed without a rebuild. */
    static final String KEY_LAST_ERROR = "dictionary_auto_backup_last_error";
    static final String KEY_LAST_URI = "dictionary_auto_backup_last_document_uri";
    static final String KEY_LAST_SHA256 = "dictionary_auto_backup_last_sha256";
    static final String KEY_FAILURES = "dictionary_auto_backup_consecutive_failures";
    static final String KEY_BACKUP_NOW = "dictionary_auto_backup_now";
    static final String KEY_IMPORT_BACKUP = "dictionary_auto_backup_import";

    static final String EXTERNAL_STORAGE_AUTHORITY = "com.android.externalstorage.documents";
    private static final String PREFIX = "google-pinyin-user-dictionary-";
    private static final String PARTIAL_SUFFIX = ".txt.partial";
    private static final String FINAL_SUFFIX = ".txt";
    private static final long HOUR_MS = 60L * 60L * 1000L;
    private static final long DAY_MS = 24L * HOUR_MS;
    private static final long PARTIAL_MAX_AGE_MS = DAY_MS;

    private static final Handler MAIN = new Handler(Looper.getMainLooper());
    private static final ExecutorService IO = Executors.newSingleThreadExecutor();
    private static boolean sInProgress;

    private DictionaryAutoBackupCompat() {}

    private static boolean isUserLocked(Context context) {
        if (context == null || Build.VERSION.SDK_INT < Build.VERSION_CODES.N) return false;
        android.os.UserManager users =
                context.getSystemService(android.os.UserManager.class);
        return users != null && !users.isUserUnlocked();
    }

    static SharedPreferences prefs(Context context) {
        return context.getApplicationContext().getSharedPreferences(PREFS, Context.MODE_PRIVATE);
    }

    public static void forgetHistory(Context context) {
        if (context == null) return;
        try {
            if (!prefs(context).edit()
                    .putInt(KEY_HIGH_WATER_ENTRY_COUNT, 0)
                    .putInt(KEY_LAST_ENTRY_COUNT, 0)
                    .remove(KEY_KEPT_WHILE_COLLAPSED)
                    .commit()) {
                Log.e("DictionaryAutoBackup", "Could not reset backup history");
            }
        } catch (Throwable ignored) {
            // A failed history reset must not fail an already completed dictionary clear.
        }
    }

    public static boolean isInProgress() {
        synchronized (DictionaryAutoBackupCompat.class) {
            return sInProgress;
        }
    }

    static boolean isSupportedTree(Uri uri) {
        if (Build.VERSION.SDK_INT < 21 || uri == null
                || !ContentResolver.SCHEME_CONTENT.equals(uri.getScheme())
                || uri.getAuthority() == null || uri.getAuthority().length() == 0) {
            return false;
        }
        try {
            return DocumentsContract.isTreeUri(uri);
        } catch (RuntimeException ignored) {
            return false;
        }
    }

    static boolean hasPersistedAccess(Context context, Uri uri) {
        if (!isSupportedTree(uri)) return false;
        try {
            List<UriPermission> permissions = context.getContentResolver().getPersistedUriPermissions();
            for (UriPermission permission : permissions) {
                if (uri.equals(permission.getUri()) && permission.isReadPermission()
                        && permission.isWritePermission()) {
                    return true;
                }
            }
        } catch (RuntimeException ignored) {
        }
        return false;
    }

    public static String pauseSummary(Context context, boolean accessible) {
        if (!DictionaryCompactionGuard.isPending(context)) return null;
        SharedPreferences p = prefs(context);
        String failure = p.getInt(KEY_FAILURES, 0) > 0 ? p.getString(KEY_LAST_STATUS, "") : "";
        String pause = accessible
                ? "词典压缩后已暂停更新备份。点击「立即备份」即可恢复。"
                : "词典压缩后已暂停更新备份。请先选择「备份和导入位置」，再点击「立即备份」。";
        return failure.isEmpty() ? pause : failure + "\n" + pause;
    }

    public static void requestNow(Context source) {
        request(source, true, true);
    }

    public static void request(Context source, boolean force) {
        request(source, force, false);
    }

    private static void request(Context source, boolean force, boolean manual) {
        if (source == null) return;
        final Context context = source.getApplicationContext();
        if (context == null || isUserLocked(context)) return;
        final String event = manual ? DictionaryCompactionGuard.backupEvent(context) : "";
        final SharedPreferences preferences = prefs(context);
        final long now = System.currentTimeMillis();
        final Uri tree;

        synchronized (DictionaryAutoBackupCompat.class) {
            if (sInProgress) {
                if (force) showToast(context, "用户词典备份正在进行");
                return;
            }
            if (Build.VERSION.SDK_INT < 21) {
                if (force) showToast(context, "自定义目录备份需要 Android 5.0 或更高版本");
                return;
            }
            if (!force && !preferences.getBoolean(KEY_ENABLED, false)) return;
            if (!manual && DictionaryCompactionGuard.isPending(context)) return;
            if (!force) {
                int intervalDays = clamp(preferences.getInt(KEY_INTERVAL, 7), 1, 365, 7);
                long lastSuccess = preferences.getLong(KEY_LAST_SUCCESS, 0L);
                boolean due = lastSuccess <= 0L || now < lastSuccess
                        || now - lastSuccess >= intervalDays * DAY_MS;
                if (!due) return;
                long lastAttempt = preferences.getLong(KEY_LAST_ATTEMPT, 0L);
                if (lastAttempt > 0L && now >= lastAttempt && now - lastAttempt < HOUR_MS
                        && preferences.getInt(KEY_FAILURES, 0) > 0) {
                    return;
                }
            }
            String treeValue = preferences.getString(KEY_TREE_URI, null);
            if (treeValue == null || treeValue.length() == 0) {
                failWithoutStarting(context, force, "未选择备份和导入位置");
                return;
            }
            try {
                tree = Uri.parse(treeValue);
            } catch (RuntimeException e) {
                failWithoutStarting(context, force, "备份和导入位置无效");
                return;
            }
            if (!hasPersistedAccess(context, tree)) {
                failWithoutStarting(context, force, "备份和导入位置不可访问，请重新选择");
                return;
            }
            sInProgress = true;
        }

        IO.execute(new Runnable() {
            @Override public void run() {
                if (!force && DictionarySafetyPolicy.isCollapsed(
                        DictionarySafetyGuard.readableEntryCount(context),
                        preferences.getInt(KEY_HIGH_WATER_ENTRY_COUNT, 0))) {
                    // Writing this copy would only record the words the engine still reads, and
                    // it would push a healthy copy out of the window. Wait for recovery.
                    preferences.edit()
                            .putString(KEY_LAST_STATUS, "词条数比往年少，本次未自动备份")
                            .apply();
                    synchronized (DictionaryAutoBackupCompat.class) { sInProgress = false; }
                    refreshLater();
                    return;
                }
                preferences.edit().putLong(KEY_LAST_ATTEMPT, now)
                        .putString(KEY_LAST_STATUS, "正在备份").apply();
                refreshLater();
                prepareAndStart(context, tree, force, event);
            }
        });
    }

    private static void refreshLater() {
        MAIN.post(new Runnable() {
            @Override public void run() {
                DictionaryAutoBackupSettingsCompat.refreshAll();
            }
        });
    }

    private static void failWithoutStarting(Context context, boolean force, String message) {
        SharedPreferences p = prefs(context);
        p.edit().putLong(KEY_LAST_ATTEMPT, System.currentTimeMillis())
                .putString(KEY_LAST_STATUS, message)
                .putInt(KEY_FAILURES, p.getInt(KEY_FAILURES, 0) + 1).apply();
        if (force) showToast(context, message);
        DictionaryAutoBackupSettingsCompat.refreshAll();
    }

    private static void prepareAndStart(final Context context, final Uri tree,
            final boolean force, final String event) {
        Uri partial = null;
        try {
            cleanupOldPartials(context, tree);
            String stamp = new SimpleDateFormat("yyyy-MM-dd_HH-mm-ss-SSS", Locale.US)
                    .format(new Date());
            String finalName = PREFIX + stamp + FINAL_SUFFIX;
            String partialName = finalName + ".partial";
            Uri parent = treeDocumentUri(tree);
            partial = DocumentsContract.createDocument(context.getContentResolver(), parent,
                    "text/plain", partialName);
            if (partial == null) throw new IllegalStateException("createDocument returned null");
            final Uri created = partial;
            final String outputName = finalName;
            MAIN.post(new Runnable() {
                @Override public void run() {
                    enqueueNativeExport(context, tree, created, outputName, force, event);
                }
            });
        } catch (Throwable t) {
            if (partial != null) deleteQuietly(context, partial);
            finishFailure(context, force, "无法在所选备份目录创建文件", t);
        }
    }

    private static void enqueueNativeExport(Context context, Uri tree, Uri partial,
            String finalName, boolean force, String event) {
        try {
            Class<?> managerClass = Class.forName("aib");
            Object manager = managerClass.getMethod("a").invoke(null);
            Class<?> factoryInterface = Class.forName(
                    "com.google.android.apps.inputmethod.libs.framework.core.TaskFactory");
            Class<?> factoryClass = Class.forName("beg");
            Constructor<?> constructor = factoryClass.getConstructor(Context.class,
                    TaskListener.class, Uri.class);
            TaskListener listener = new ExportListener(context, tree, partial, finalName, force, event);
            Object factory = constructor.newInstance(context, listener, partial);
            Method schedule = managerClass.getMethod("a", String.class, factoryInterface,
                    Long.TYPE);
            schedule.invoke(manager, "user_dict_auto_backup", factory, 0L);
        } catch (Throwable t) {
            deleteQuietly(context, partial);
            finishFailure(context, force, "无法启动原生用户词典导出", t);
        }
    }

    private static final class ExportListener implements TaskListener {
        private final Context context;
        private final Uri tree;
        private final Uri partial;
        private final String finalName;
        private final boolean force;
        private final String event;
        private final boolean pendingAtStart;
        private int taskError;

        ExportListener(Context context, Uri tree, Uri partial, String finalName, boolean force,
                String event) {
            this.context = context.getApplicationContext();
            this.tree = tree;
            this.partial = partial;
            this.finalName = finalName;
            this.force = force;
            this.event = event;
            this.pendingAtStart = DictionaryCompactionGuard.isPending(context);
        }

        @Override public void onTaskStart() {}
        @Override public void onTaskProgress(int progress) {}
        @Override public void onTaskError(int error) { taskError = error; }

        @Override public void onTaskFinished(final boolean success, Object result) {
            IO.execute(new Runnable() {
                @Override public void run() {
                    if (!success || taskError != 0) {
                        deleteQuietly(context, partial);
                        finishFailure(context, force,
                                taskError == 0 ? "原生用户词典导出失败" :
                                        "原生用户词典导出失败（" + taskError + "）", null);
                        return;
                    }
                    finalizeExport(context, tree, partial, finalName, force, event, pendingAtStart);
                }
            });
        }
    }

    private static void finalizeExport(Context context, Uri tree, Uri partial,
            String finalName, boolean force, String event, boolean pendingAtStart) {
        try {
            ExportFile exported = validateAndHash(context, partial);
            if (exported.entryCount == 0) {
                // An empty export cannot restore anything, and publishing it would push a usable
                // copy out of the retention window while reporting success.
                deleteQuietly(context, partial);
                finishFailure(context, force, "引擎暂时读不到词条，本次没有生成备份", null);
                return;
            }
            String sha256 = exported.sha256;
            Uri completed = DocumentsContract.renameDocument(context.getContentResolver(),
                    partial, finalName);
            if (completed == null) throw new IllegalStateException("renameDocument returned null");
            long now = System.currentTimeMillis();
            SharedPreferences p = prefs(context);
            p.edit().putLong(KEY_LAST_SUCCESS, now)
                    .putString(KEY_LAST_STATUS, "备份成功")
                    .putString(KEY_LAST_URI, completed.toString())
                    .putString(KEY_LAST_SHA256, sha256)
                    .putInt(KEY_LAST_ENTRY_COUNT, exported.entryCount)
                    .putInt(KEY_HIGH_WATER_ENTRY_COUNT, Math.max(
                            p.getInt(KEY_HIGH_WATER_ENTRY_COUNT, 0), exported.entryCount))
                    .putInt(KEY_FAILURES, 0).apply();
            boolean protectWindow = !event.isEmpty() || pendingAtStart
                    || DictionaryCompactionGuard.isPending(context);
            boolean cleanupOk = protectWindow || rotate(context, tree, completed,
                    clamp(p.getInt(KEY_RETENTION, 10), 1, 100, 10));
            if (!cleanupOk) {
                p.edit().putString(KEY_LAST_STATUS, "备份成功，但旧版本清理失败").apply();
            } else if (!event.isEmpty()) {
                if (DictionarySafetyGuard.acceptManualBackup(context, event)) {
                    p.edit().putInt(KEY_HIGH_WATER_ENTRY_COUNT, exported.entryCount)
                            .putBoolean(KEY_KEPT_WHILE_COLLAPSED, false).apply();
                }
            }
            finishSuccess(context, force);
        } catch (Throwable t) {
            deleteQuietly(context, partial);
            finishFailure(context, force, "备份校验或发布失败", t);
        }
    }

    /** A validated export: its digest and the number of entries a reader can see in it. */
    private static final class ExportFile {
        final String sha256;
        final int entryCount;

        ExportFile(String sha256, int entryCount) {
            this.sha256 = sha256;
            this.entryCount = entryCount;
        }
    }

    private static ExportFile validateAndHash(Context context, Uri uri) throws Exception {
        InputStream in = null;
        ByteArrayOutputStream bytes = new ByteArrayOutputStream();
        try {
            in = context.getContentResolver().openInputStream(uri);
            if (in == null) throw new IllegalStateException("openInputStream returned null");
            byte[] buffer = new byte[8192];
            int count;
            long total = 0L;
            while ((count = in.read(buffer)) != -1) {
                total += count;
                // Providers can lie about length and synced files can be huge; reading it all into
                // memory first would run the process out of heap.
                if (total > MAX_BACKUP_BYTES) {
                    throw new IllegalStateException("backup exceeds " + MAX_BACKUP_BYTES + " bytes");
                }
                bytes.write(buffer, 0, count);
            }
        } finally {
            if (in != null) in.close();
        }
        byte[] data = bytes.toByteArray();
        byte[] header = ("\ufeff# User dictionary for Google Pinyin Input\n")
                .getBytes("UTF-16LE");
        if (data.length < header.length) throw new IllegalStateException("backup too short");
        for (int i = 0; i < header.length; i++) {
            if (data[i] != header[i]) throw new IllegalStateException("invalid backup header");
        }
        MessageDigest digest = MessageDigest.getInstance("SHA-256");
        byte[] hash = digest.digest(data);
        StringBuilder out = new StringBuilder(hash.length * 2);
        for (byte value : hash) out.append(String.format(Locale.US, "%02x", value & 0xff));
        return new ExportFile(out.toString(), countEntries(data));
    }

    /** Refuse a backup this large instead of exhausting the heap reading it. */
    private static final long MAX_BACKUP_BYTES = 64L * 1024L * 1024L;

    private static final String NEWLINE = Character.toString((char) 10);
    private static final String CR = Character.toString((char) 13);

    /** Counts the entry lines the engine would read back from this export. */
    private static int countEntries(byte[] data) {
        String text;
        try {
            text = new String(data, "UTF-16LE");
        } catch (java.io.UnsupportedEncodingException impossible) {
            return 0;
        }
        int entries = 0;
        int index = 0;
        while (index < text.length()) {
            int end = text.indexOf(NEWLINE, index);
            if (end < 0) end = text.length();
            String line = text.substring(index, end).replace(CR, "");
            index = end + 1;
            if (line.isEmpty() || line.charAt(0) == '﻿' || line.charAt(0) == '#') continue;
            int tabs = 0;
            for (int i = 0; i < line.length(); i++) {
                if (line.charAt(i) == '	') tabs++;
            }
            if (tabs >= 2) entries++;
        }
        return entries;
    }

    public interface BackupListCallback {
        void onBackupListLoaded(List<BackupEntry> entries);
    }

    public static void listBackupsAsync(final Context source, final BackupListCallback callback) {
        final Context context = source.getApplicationContext();
        IO.execute(new Runnable() {
            @Override public void run() {
                final List<BackupEntry> entries = listConfiguredBackups(context);
                MAIN.post(new Runnable() {
                    @Override public void run() { callback.onBackupListLoaded(entries); }
                });
            }
        });
    }

    private static List<BackupEntry> listConfiguredBackups(Context context) {
        SharedPreferences p = prefs(context);
        String value = p.getString(KEY_TREE_URI, null);
        if (value == null || value.length() == 0) return new ArrayList<BackupEntry>();
        try {
            Uri tree = Uri.parse(value);
            if (!hasPersistedAccess(context, tree)) return new ArrayList<BackupEntry>();
            return listBackups(context, tree);
        } catch (Throwable ignored) {
            return new ArrayList<BackupEntry>();
        }
    }

    private static List<BackupEntry> listBackups(Context context, Uri tree) throws Exception {
        List<BackupEntry> backups = new ArrayList<BackupEntry>();
        Cursor cursor = null;
        try {
            Uri children = DocumentsContract.buildChildDocumentsUriUsingTree(tree,
                    DocumentsContract.getTreeDocumentId(tree));
            String[] projection = {
                    DocumentsContract.Document.COLUMN_DOCUMENT_ID,
                    DocumentsContract.Document.COLUMN_DISPLAY_NAME,
                    DocumentsContract.Document.COLUMN_MIME_TYPE
            };
            cursor = context.getContentResolver().query(children, projection, null, null, null);
            if (cursor == null) throw new IllegalStateException("backup directory query failed");
            while (cursor.moveToNext()) {
                String name = cursor.getString(1);
                if (name != null && name.startsWith(PREFIX) && name.endsWith(FINAL_SUFFIX)
                        && !cursor.isNull(2) && !DocumentsContract.Document.MIME_TYPE_DIR.equals(cursor.getString(2))) {
                    backups.add(new BackupEntry(name,
                            DocumentsContract.buildDocumentUriUsingTree(tree, cursor.getString(0))));
                }
            }
        } finally {
            if (cursor != null) cursor.close();
        }
        Collections.sort(backups, new Comparator<BackupEntry>() {
            @Override public int compare(BackupEntry left, BackupEntry right) {
                return right.name.compareTo(left.name);
            }
        });
        return backups;
    }

    public static final class BackupEntry {
        final String name;
        final Uri uri;
        BackupEntry(String name, Uri uri) { this.name = name; this.uri = uri; }
        public String getName() { return name; }
        public Uri getUri() { return uri; }
    }

    private static boolean managedName(String name, String suffix) {
        if (name == null || !name.startsWith(PREFIX) || !name.endsWith(suffix)
                || name.length() != PREFIX.length() + 23 + suffix.length()) return false;
        String stamp = name.substring(PREFIX.length(), name.length() - suffix.length());
        SimpleDateFormat format = new SimpleDateFormat("yyyy-MM-dd_HH-mm-ss-SSS", Locale.US);
        format.setTimeZone(java.util.TimeZone.getTimeZone("UTC"));
        format.setLenient(false);
        Date parsed = format.parse(stamp, new java.text.ParsePosition(0));
        return parsed != null && stamp.equals(format.format(parsed));
    }

    private static boolean rotate(Context context, Uri tree, Uri completed, int retention) {
        boolean ok = true;
        try {
            SharedPreferences p = prefs(context);
            if (keepWholeWindow(p, DictionaryCompactionGuard.isPending(context))) return true;
            List<BackupEntry> backups = listBackups(context, tree);
            ContentResolver resolver = context.getContentResolver();
            String latest = DocumentsContract.getDocumentId(completed);
            int kept = 1;
            for (BackupEntry entry : backups) {
                if (latest.equals(DocumentsContract.getDocumentId(entry.uri))
                        || !managedName(entry.name, FINAL_SUFFIX)) continue;
                if (kept++ < retention) continue;
                if (DictionaryCompactionGuard.isPending(context)) return ok;
                try {
                    if (!DocumentsContract.deleteDocument(resolver, entry.uri)) ok = false;
                } catch (Throwable ignored) {
                    ok = false;
                }
            }
        } catch (Throwable ignored) {
            ok = false;
        }
        return ok;
    }

    /**
     * True while the newest export is smaller than this installation has seen before, which means
     * the engine could not read the whole dictionary when it was written. Rotating then would throw
     * away the last good copies, so the window is kept whole until an export reads normally again.
     */
    private static boolean keepWholeWindow(SharedPreferences p, boolean compactionPending) {
        int last = p.getInt(KEY_LAST_ENTRY_COUNT, 0);
        int highWater = p.getInt(KEY_HIGH_WATER_ENTRY_COUNT, 0);
        boolean collapsed = DictionarySafetyPolicy.keepBackupWindow(last, highWater, compactionPending);
        if (collapsed && !p.getBoolean(KEY_KEPT_WHILE_COLLAPSED, false)) {
            p.edit().putBoolean(KEY_KEPT_WHILE_COLLAPSED, true).apply();
        } else if (!collapsed && p.getBoolean(KEY_KEPT_WHILE_COLLAPSED, false)) {
            p.edit().putBoolean(KEY_KEPT_WHILE_COLLAPSED, false).apply();
        }
        return collapsed;
    }

    private static void cleanupOldPartials(Context context, Uri tree) {
        Cursor cursor = null;
        try {
            ContentResolver resolver = context.getContentResolver();
            Uri children = DocumentsContract.buildChildDocumentsUriUsingTree(tree,
                    DocumentsContract.getTreeDocumentId(tree));
            String[] projection = {
                    DocumentsContract.Document.COLUMN_DOCUMENT_ID,
                    DocumentsContract.Document.COLUMN_DISPLAY_NAME,
                    DocumentsContract.Document.COLUMN_LAST_MODIFIED,
                    DocumentsContract.Document.COLUMN_MIME_TYPE
            };
            cursor = resolver.query(children, projection, null, null, null);
            if (cursor == null) return;
            long now = System.currentTimeMillis();
            while (cursor.moveToNext()) {
                String name = cursor.getString(1);
                long modified = cursor.isNull(2) ? 0L : cursor.getLong(2);
                if (managedName(name, PARTIAL_SUFFIX) && !cursor.isNull(3)
                        && !DocumentsContract.Document.MIME_TYPE_DIR.equals(cursor.getString(3))
                        && modified > 0L && now >= modified
                        && now - modified >= PARTIAL_MAX_AGE_MS) {
                    Uri child = DocumentsContract.buildDocumentUriUsingTree(tree,
                            cursor.getString(0));
                    try { DocumentsContract.deleteDocument(resolver, child); }
                    catch (Throwable ignored) {}
                }
            }
        } catch (Throwable ignored) {
        } finally {
            if (cursor != null) cursor.close();
        }
    }

    interface ValidationCallback {
        void onValidationFinished(Uri tree, String error);
    }

    static void validateTreeAsync(final Context source, final Uri tree,
            final ValidationCallback callback) {
        final Context context = source.getApplicationContext();
        IO.execute(new Runnable() {
            @Override public void run() {
                final String error = validateTree(context, tree);
                MAIN.post(new Runnable() {
                    @Override public void run() {
                        callback.onValidationFinished(tree, error);
                    }
                });
            }
        });
    }

    private static String validateTree(Context context, Uri tree) {
        if (!isSupportedTree(tree)) return "请选择系统目录选择器提供的文件夹";
        if (!hasPersistedAccess(context, tree)) return "未获得所选目录的持久读写权限";
        Uri created = null;
        Uri renamed = null;
        try {
            ContentResolver resolver = context.getContentResolver();
            Uri parent = treeDocumentUri(tree);
            String token = UUID.randomUUID().toString();
            created = DocumentsContract.createDocument(resolver, parent, "text/plain",
                    ".google-pinyin-backup-test-" + token + ".tmp");
            if (created == null) return "该目录不支持创建备份文件";
            OutputStream out = resolver.openOutputStream(created, "w");
            if (out == null) return "该目录不支持写入备份文件";
            out.write(new byte[] {0x47, 0x50, 0x49});
            out.close();
            InputStream in = resolver.openInputStream(created);
            if (in == null || in.read() != 0x47 || in.read() != 0x50 || in.read() != 0x49) {
                if (in != null) in.close();
                return "该目录不支持可靠读取备份文件";
            }
            in.close();
            renamed = DocumentsContract.renameDocument(resolver, created,
                    ".google-pinyin-backup-test-renamed-" + token + ".tmp");
            if (renamed == null) return "该目录不支持安全发布备份文件";
            created = null;
            if (!DocumentsContract.deleteDocument(resolver, renamed)) {
                return "该目录不支持删除旧备份版本";
            }
            renamed = null;
            return null;
        } catch (Throwable t) {
            return "所选存储位置不支持安全自动备份";
        } finally {
            if (created != null) deleteQuietly(context, created);
            if (renamed != null) deleteQuietly(context, renamed);
        }
    }

    private static Uri treeDocumentUri(Uri tree) {
        return DocumentsContract.buildDocumentUriUsingTree(tree,
                DocumentsContract.getTreeDocumentId(tree));
    }

    private static void finishSuccess(final Context context, final boolean force) {
        synchronized (DictionaryAutoBackupCompat.class) { sInProgress = false; }
        MAIN.post(new Runnable() {
            @Override public void run() {
                DictionaryAutoBackupSettingsCompat.refreshAll();
                if (force) showToast(context, "用户词典备份成功");
            }
        });
    }

    private static String describe(Throwable throwable) {
        if (throwable == null) return "";
        String text = throwable.toString();
        StackTraceElement[] frames = throwable.getStackTrace();
        if (frames != null && frames.length > 0) {
            text = text + " @ " + frames[0];
        }
        return text.length() > 300 ? text.substring(0, 300) : text;
    }

    private static void finishFailure(final Context context, final boolean force,
            final String message, Throwable throwable) {
        SharedPreferences p = prefs(context);
        p.edit().putString(KEY_LAST_STATUS, message)
                .putString(KEY_LAST_ERROR, describe(throwable))
                .putInt(KEY_FAILURES, p.getInt(KEY_FAILURES, 0) + 1).apply();
        synchronized (DictionaryAutoBackupCompat.class) { sInProgress = false; }
        MAIN.post(new Runnable() {
            @Override public void run() {
                DictionaryAutoBackupSettingsCompat.refreshAll();
                if (force) showToast(context, message);
            }
        });
    }

    private static void deleteQuietly(Context context, Uri uri) {
        try { DocumentsContract.deleteDocument(context.getContentResolver(), uri); }
        catch (Throwable ignored) {}
    }

    private static void showToast(final Context context, final String text) {
        if (Looper.myLooper() == Looper.getMainLooper()) {
            Toast.makeText(context, text, Toast.LENGTH_SHORT).show();
        } else {
            MAIN.post(new Runnable() {
                @Override public void run() {
                    Toast.makeText(context, text, Toast.LENGTH_SHORT).show();
                }
            });
        }
    }

    private static int clamp(int value, int min, int max, int fallback) {
        return value < min || value > max ? fallback : value;
    }
}
