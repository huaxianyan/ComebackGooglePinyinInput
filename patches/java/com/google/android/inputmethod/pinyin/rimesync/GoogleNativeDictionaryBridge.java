package com.google.android.inputmethod.pinyin.rimesync;

import android.content.Context;
import com.google.android.apps.inputmethod.libs.hmm.AbstractHmmEngineFactory;
import com.google.android.apps.inputmethod.libs.hmm.DictionaryAccessor;
import com.google.android.apps.inputmethod.libs.hmm.MutableDictionaryAccessorInterface;
import com.google.android.inputmethod.pinyin.dictsafety.DictionaryBackupText;
import com.google.android.apps.inputmethod.libs.hmm.SaveDictionaryTask;
import java.io.IOException;
import java.text.Normalizer;
import java.util.ArrayList;
import java.util.Arrays;
import java.util.Collections;
import java.util.HashSet;
import java.util.LinkedHashMap;
import java.util.List;
import java.util.Locale;
import java.util.Map;
import java.util.Set;

/** Narrow transactional adapter for the existing Google Pinyin native user dictionary. */
public final class GoogleNativeDictionaryBridge {
    public static final int USER_DICTIONARY_CAPACITY = 500000;
    public static final int FAILURE_DUPLICATE = 5;
    public static final int FAILURE_INSERT = 6;
    public static final int FAILURE_PERSIST = 7;

    /** The user dictionary file the engine loads and saves. */
    private static final String USER_DICTIONARY_FILE = "user_dict_3_3";
    private static final String ENGLISH_DICTIONARY_FILE = "user_dict_3_3_english";
    public static final int FAILURE_REBUILD = 8;
    public static final int FAILURE_EXPORT = 9;
    public static final int FAILURE_DATA = 10;
    public static final int FAILURE_STALE = 11;
    private static final int PINYIN_LANGUAGE_ID = 16;
    private static final int NEW_ENTRY_COUNT = 1;
    private static final GoogleEntry PRESENT = new GoogleEntry("", "", "", 0, null);

    private GoogleNativeDictionaryBridge() {}

    /**
     * Reads a stable native dictionary copy. Callers must use the same factory when applying a
     * plan. Entries that cannot be represented by the Rime protocol remain counted for capacity
     * purposes but are not exposed as translatable entries.
     */
    public static Snapshot read(Context context, AbstractHmmEngineFactory engineFactory)
            throws IOException {
        return readSnapshot(context, engineFactory, false);
    }

    /**
     * Imports an exported backup, keeping every entry's own weight.
     *
     * <p>This path builds the entries here instead of handing the file to the native import task,
     * so a batch is published only after every entry is accepted and a rejected row leaves no
     * partial result behind. The native task keeps weights too; do not repeat the earlier claim
     * that it does not, that was a misdiagnosis of our own lost counts.
     *
     * @return the number of entries written and the number of rows the build had to drop
     */
    public static ImportResult importBackup(Context context,
            AbstractHmmEngineFactory engineFactory, byte[] backup) throws IOException {
        return importBackup(context, engineFactory, null, backup);
    }


    /**
     * Imports a backup into the dictionary each row belongs to.
     *
     * <p>The engine keeps pinyin words in {@code user_dict_3_3} and words that are not pinyin in
     * {@code user_dict_3_3_english}, and each dictionary is only read by its own input path. A row
     * whose every token carries a non-pinyin language marker goes to the English dictionary; a row
     * that mixes both kinds keeps to the pinyin one, which is the only dictionary that can hold
     * both. Without an English factory the non-pinyin rows are counted as skipped, because writing
     * them into the pinyin dictionary would put words where nothing reads them.
     */
    public static ImportResult importBackup(Context context,
            AbstractHmmEngineFactory engineFactory, AbstractHmmEngineFactory englishEngineFactory,
            byte[] backup) throws IOException {
        requireArguments(context, engineFactory);
        ImportPlan plan = planBackupImport(backup);
        if (plan.changes.isEmpty()) {
            return new ImportResult(0, plan.skippedCount);
        }
        List<Change> pinyin = new ArrayList<Change>();
        List<Change> others = new ArrayList<Change>();
        for (Change change : plan.changes) {
            if (isNonPinyin(change.code)) others.add(change); else pinyin.add(change);
        }
        int skipped = plan.skippedCount;
        int restored = 0;
        if (!pinyin.isEmpty()) {
            restored += writeBatch(context, engineFactory, USER_DICTIONARY_FILE, pinyin);
        }
        if (!others.isEmpty()) {
            if (englishEngineFactory == null) {
                skipped += others.size();
            } else {
                restored += writeBatch(context, englishEngineFactory, ENGLISH_DICTIONARY_FILE, others);
            }
        }
        return new ImportResult(restored, skipped);
    }

    /** True when every token of a canonical code is marked as something other than pinyin. */
    private static boolean isNonPinyin(String code) {
        int languageId = PINYIN_LANGUAGE_ID;
        boolean sawToken = false;
        for (String token : code.split(" ")) {
            if (token.isEmpty()) continue;
            if (token.charAt(0) == '\\') {
                try {
                    languageId = Integer.parseInt(token.substring(1));
                } catch (NumberFormatException unreadable) {
                    return false;
                }
                continue;
            }
            sawToken = true;
            if (languageId == PINYIN_LANGUAGE_ID) return false;
        }
        return sawToken;
    }

    private static int writeBatch(Context context, AbstractHmmEngineFactory engineFactory,
            String dictionaryFile, List<Change> changes) throws IOException {
        materializeDictionaryIfMissing(context, engineFactory, dictionaryFile);
        Result result = applyRestore(context, engineFactory, changes);
        // persisted stays false when every entry was already present: nothing had to be written.
        if (!result.persisted && result.addedCount > 0) {
            throw nativeFailure(FAILURE_PERSIST, "Imported entries were not persisted");
        }
        return result.restoredCount;
    }

    /**
     * Decides which rows of a backup this build can write.
     *
     * <p>Rows the sync protocol cannot express, and rows that differ only in code case or inner
     * whitespace, are dropped and counted rather than passed on: preparing two spellings of one
     * entry aborts the entire import.
     */
    public static ImportPlan planBackupImport(byte[] backup) {
        DictionaryBackupText.Parsed parsed = DictionaryBackupText.parseWithCounts(backup);
        Map<String, Change> unique = new LinkedHashMap<String, Change>();
        int skipped = parsed.skippedCount;
        for (DictionaryBackupText.Entry entry : parsed.entries) {
            Change change;
            try {
                change = Change.restored(entry.code, entry.phrase, entry.count);
            } catch (IllegalArgumentException unsupported) {
                skipped++;
                continue;
            }
            if (unique.put(change.key, change) != null) skipped++;
        }
        return new ImportPlan(new ArrayList<Change>(unique.values()), skipped);
    }

    /**
     * Makes sure the engine has a dictionary to copy before an import is applied.
     *
     * <p>Import is applied to a copy that only replaces the live dictionary after every entry is
     * accepted, so a rejected entry can never leave a half-imported file behind. On a device that
     * has never saved a dictionary there is nothing to copy yet, and saving the empty dictionary
     * creates one.
     */
    private static void materializeDictionaryIfMissing(Context context,
            AbstractHmmEngineFactory engineFactory, String dictionaryFile) throws IOException {
        if (context.getFileStreamPath(dictionaryFile).length() > 0L) return;
        synchronized (SaveDictionaryTask.sSaveLock) {
            DictionaryAccessor accessor = open(context, engineFactory);
            try {
                if (!accessor.persist()) {
                    throw nativeFailure(FAILURE_PERSIST, "Empty dictionary could not be created");
                }
            } finally {
                accessor.close();
            }
        }
    }

    /** Reads only canonical presence for a preview that will not retain executable entries. */
    public static Snapshot readPresence(Context context, AbstractHmmEngineFactory engineFactory)
            throws IOException {
        return readSnapshot(context, engineFactory, true);
    }

    private static Snapshot readSnapshot(Context context,
            AbstractHmmEngineFactory engineFactory, boolean presenceOnly) throws IOException {
        requireArguments(context, engineFactory);
        synchronized (SaveDictionaryTask.sSaveLock) {
            DictionaryAccessor accessor = open(context, engineFactory);
            try {
                if (!accessor.duplicateDictionary()) {
                    throw nativeFailure(FAILURE_DUPLICATE,
                            "Google user dictionary could not be duplicated");
                }
                return snapshot(accessor, false, presenceOnly);
            } finally {
                accessor.close();
            }
        }
    }

    /**
     * Applies a plan to a fresh native dictionary copy and publishes it only after every mutation
     * succeeds. Expected presence is checked again so a stale preview cannot overwrite learning or
     * another dictionary operation.
     */
    public static Result apply(Context context, AbstractHmmEngineFactory engineFactory,
            List<Change> changes) throws IOException {
        return applyInternal(context, engineFactory, changes, false,
                Collections.<String>emptySet());
    }

    /** Idempotently converges pending operations after an interrupted synchronization. */
    public static Result recover(Context context, AbstractHmmEngineFactory engineFactory,
            List<Change> changes) throws IOException {
        return applyInternal(context, engineFactory, changes, true,
                Collections.<String>emptySet());
    }

    /**
     * Applies a backup restore: the widest acceptance this bridge offers.
     *
     * <p>Compared with a synchronization apply, a restore also
     * <ul>
     *   <li>keeps single characters and codes that carry a language marker, which synchronized
     *       entries never use,
     *   <li>records a weight the engine rewrites instead of failing the batch
     *       ({@link Result#weightAdjustedCount}),
     *   <li>leaves entries the dictionary already holds untouched and reports them as
     *       {@link Result#existingCount}, because the dictionary usually still has words typed
     *       since the backup was taken,
     *   <li>treats an operation the dictionary already holds as applied instead of stale.
     * </ul>
     */
    public static Result applyRestore(Context context,
            AbstractHmmEngineFactory engineFactory, List<Change> changes) throws IOException {
        return applyInternal(context, engineFactory, changes, true,
                Collections.<String>emptySet(), true);
    }

    /** Applies the supported subset after the caller verifies one exact rejected set. */
    public static Result recoverKeepingRejected(Context context,
            AbstractHmmEngineFactory engineFactory, List<Change> changes,
            RejectedEntriesException rejected) throws IOException {
        if (rejected == null) throw new IllegalArgumentException("rejected entries are required");
        return applyInternal(context, engineFactory, changes, true,
                new HashSet<String>(rejected.rejectedKeys));
    }

    private static Result applyInternal(Context context,
            AbstractHmmEngineFactory engineFactory, List<Change> changes,
            boolean tolerateAppliedChanges, Set<String> skippedAdditionKeys) throws IOException {
        return applyInternal(context, engineFactory, changes, tolerateAppliedChanges,
                skippedAdditionKeys, false);
    }

    private static Result applyInternal(Context context,
            AbstractHmmEngineFactory engineFactory, List<Change> changes,
            boolean tolerateAppliedChanges, Set<String> skippedAdditionKeys,
            boolean restoreMode) throws IOException {
        requireArguments(context, engineFactory);
        if (changes == null) throw new IllegalArgumentException("Google changes are required");
        synchronized (SaveDictionaryTask.sSaveLock) {
            DictionaryAccessor accessor = open(context, engineFactory);
            try {
                if (!accessor.duplicateDictionary()) {
                    throw nativeFailure(FAILURE_DUPLICATE,
                            "Google user dictionary could not be duplicated");
                }
                Snapshot before = snapshot(accessor, true, false, restoreMode);
                PreparedChanges prepared = prepare(
                        before, changes, tolerateAppliedChanges);
                if (!skippedAdditionKeys.isEmpty()) {
                    accessor.close();
                    accessor = null;
                    verifyRejectedInEmptyCopy(
                            context, engineFactory, prepared.adds, skippedAdditionKeys);
                    accessor = open(context, engineFactory);
                    if (!accessor.duplicateDictionary()) {
                        throw nativeFailure(FAILURE_DUPLICATE,
                                "Google user dictionary could not be duplicated");
                    }
                    before = snapshot(accessor, true, false, restoreMode);
                    prepared = prepare(before, changes, tolerateAppliedChanges);
                    List<Change> supportedAdds = new ArrayList<Change>();
                    Set<String> pendingAddKeys = new HashSet<String>();
                    for (Change addition : prepared.adds) {
                        pendingAddKeys.add(addition.key);
                        if (!skippedAdditionKeys.contains(addition.key)) {
                            supportedAdds.add(addition);
                        }
                    }
                    if (!pendingAddKeys.containsAll(skippedAdditionKeys)) {
                        throw nativeFailure(FAILURE_STALE,
                                "rejected Google entries changed before continuation");
                    }
                    prepared = new PreparedChanges(prepared.deletes, supportedAdds,
                            prepared.existingAdds, prepared.desiredKeys);
                }
                if (prepared.deletes.isEmpty() && prepared.adds.isEmpty()) {
                    // Nothing to write: every entry the backup asked for is already there.
                    return new Result(before.totalEntryCount, 0, 0, false,
                            prepared.existingAdds, 0, prepared.existingAdds);
                }
                int projectedCount = projectedRecordCount(before, prepared.adds);
                if (projectedCount > USER_DICTIONARY_CAPACITY) {
                    throw new CapacityException(before.totalEntryCount,
                            prepared.adds.size(), prepared.deletes.size());
                }
                // Native deletion keeps the record as a zero-weight tombstone. Rebuilding the
                // whole dictionary instead would reinsert tombstones and legacy spellings that
                // insertOrUpdate rejects, failing every synchronization that deletes a word.
                for (GoogleEntry deletion : prepared.deletes) {
                    if (!accessor.remove(deletion.source)) {
                        throw nativeFailure(FAILURE_REBUILD,
                                "Google user dictionary deletion failed");
                    }
                }
                List<String> rejectedKeys = new ArrayList<String>();
                for (Change addition : prepared.adds) {
                    if (!accessor.insertOrUpdate(
                            newEntry(addition.code, addition.phrase, addition.count,
                                    addition.restoreMode))) {
                        rejectedKeys.add(addition.key);
                    }
                }
                if (!rejectedKeys.isEmpty()) {
                    throw new RejectedEntriesException(rejectedKeys);
                }
                if (!accessor.persist()) {
                    throw nativeFailure(FAILURE_PERSIST,
                            "Google user dictionary persistence failed");
                }
                accessor.close();
                accessor = null;
                // Reload the durable data before taking another copy. Listener delivery remains
                // on the main thread, but verification never waits for that thread under the lock.
                engineFactory.refreshMutableDictionaryData(
                        AbstractHmmEngineFactory.MutableDictionaryType.USER_DICTIONARY);
                Snapshot persisted = readComplete(context, engineFactory,
                        restoreMode);
                int weightDrift = verifyPersisted(
                        before, persisted, prepared, restoreMode);
                int restored = 0;
                for (String desired : prepared.desiredKeys) {
                    if (persisted.entries.containsKey(desired)) restored++;
                }
                return new Result(projectedCount, prepared.adds.size(),
                        prepared.deletes.size(), true, prepared.existingAdds,
                        weightDrift, restored);
            } finally {
                // Closing an unpersisted duplicate discards its native in-memory mutations.
                if (accessor != null) accessor.close();
            }
        }
    }

    /**
     * A repeated failure in a populated dictionary alone is insufficient. Probe an
     * unpersisted empty copy, then verify a known-good synthetic positive control.
     * The probe copy is discarded; the caller's dictionary is not rebuilt from entries.
     */
    private static void verifyRejectedInEmptyCopy(Context context,
            AbstractHmmEngineFactory engineFactory, List<Change> additions,
            Set<String> rejected) throws IOException {
        DictionaryAccessor probe = open(context, engineFactory);
        try {
            if (!probe.duplicateDictionary()) {
                throw nativeFailure(FAILURE_DUPLICATE,
                        "Google user dictionary could not be duplicated");
            }
            Set<String> verified = new HashSet<String>();
            MutableDictionaryAccessorInterface.Entry control = newEntry("ce shi", "测试");
            for (Change addition : additions) {
                if (!rejected.contains(addition.key)) continue;
                if (!probe.clearAllEntries()) {
                    throw nativeFailure(FAILURE_REBUILD,
                            "compatibility copy could not be emptied");
                }
                boolean accepted = probe.insertOrUpdate(
                        newEntry(addition.code, addition.phrase, addition.count,
                                addition.restoreMode));
                MutableDictionaryAccessorInterface.Entry[] empty = probe.getAllEntries();
                if (accepted || empty == null || empty.length != 0) {
                    throw nativeFailure(FAILURE_INSERT,
                            "rejection is not reproducible in an empty dictionary");
                }
                if (!probe.insertOrUpdate(control)) {
                    throw nativeFailure(FAILURE_INSERT, "native compatibility control failed");
                }
                MutableDictionaryAccessorInterface.Entry[] checked = probe.getAllEntries();
                if (checked == null || checked.length != 1 || checked[0] == null
                        || !control.value.equals(checked[0].value)
                        || !Arrays.equals(control.tokens, checked[0].tokens)
                        || !Arrays.equals(control.languageIds, checked[0].languageIds)
                        || checked[0].count != control.count) {
                    throw nativeFailure(FAILURE_EXPORT,
                            "native compatibility control did not round trip");
                }
                verified.add(addition.key);
            }
            if (!verified.equals(rejected)) {
                throw nativeFailure(FAILURE_STALE,
                        "rejected entries changed before verification");
            }
        } finally {
            probe.close();
        }
    }

    private static int verifyPersisted(Snapshot before, Snapshot persisted,
            PreparedChanges changes, boolean restoreMode) throws IOException {
        Set<String> expectedKeys = new HashSet<String>(before.entries.keySet());
        for (GoogleEntry deletion : changes.deletes) expectedKeys.remove(deletion.key);
        for (Change addition : changes.adds) expectedKeys.add(addition.key);
        int drift = 0;
        int expectedNativeCount = projectedRecordCount(before, changes.adds);
        Set<String> missingKeys = new HashSet<String>(expectedKeys);
        missingKeys.removeAll(persisted.entries.keySet());
        Set<String> unexpectedKeys = new HashSet<String>(persisted.entries.keySet());
        unexpectedKeys.removeAll(expectedKeys);
        if (!missingKeys.isEmpty() || !unexpectedKeys.isEmpty()
                || persisted.allEntries.size() != expectedNativeCount) {
            throw new PersistenceVerificationException(
                    expectedNativeCount, persisted.allEntries.size(),
                    missingKeys, unexpectedKeys);
        }
        // Keys alone do not cover weights. An import that normalises every count to 1 still passes
        // a key-only check while the user's frequency ordering silently changes.
        for (GoogleEntry kept : before.entries.values()) {
            if (!expectedKeys.contains(kept.key)) continue;
            GoogleEntry after = persisted.entries.get(kept.key);
            if (after != null && after.count != kept.count) {
                if (!restoreMode) {
                    throw new WeightVerificationException(kept.key, kept.count, after.count);
                }
                drift++;
            }
        }
        for (Change addition : changes.adds) {
            GoogleEntry after = persisted.entries.get(addition.key);
            if (after != null && after.count != addition.count) {
                if (!restoreMode) {
                    throw new WeightVerificationException(addition.key, addition.count, after.count);
                }
                drift++;
            }
        }
        return drift;
    }

    static int projectedRecordCount(Snapshot before, List<Change> additions) {
        int revivedTombstones = 0;
        for (Change addition : additions) {
            if (before.tombstoneKeys.contains(addition.key)) revivedTombstones++;
        }
        return before.allEntries.size() + additions.size() - revivedTombstones;
    }

    /** A surviving entry's weight changed during persistence. */
    static final class WeightVerificationException extends IOException {
        WeightVerificationException(String key, int expected, int actual) {
            super("weight changed for " + key + ": expected " + expected + ", got " + actual);
        }
    }

    private static DictionaryAccessor open(Context context,
            AbstractHmmEngineFactory engineFactory) {
        return new DictionaryAccessor(context, engineFactory,
                AbstractHmmEngineFactory.MutableDictionaryType.USER_DICTIONARY);
    }

    private static Snapshot readComplete(Context context,
            AbstractHmmEngineFactory engineFactory) throws IOException {
        return readComplete(context, engineFactory, false);
    }

    private static Snapshot readComplete(Context context,
            AbstractHmmEngineFactory engineFactory, boolean restoreMode)
            throws IOException {
        synchronized (SaveDictionaryTask.sSaveLock) {
            DictionaryAccessor accessor = open(context, engineFactory);
            try {
                if (!accessor.duplicateDictionary()) {
                    throw nativeFailure(FAILURE_DUPLICATE,
                            "Google user dictionary could not be duplicated");
                }
                return snapshot(accessor, true, false, restoreMode);
            } finally {
                accessor.close();
            }
        }
    }

    private static Snapshot snapshot(DictionaryAccessor accessor, boolean retainSources,
            boolean presenceOnly) throws IOException {
        return snapshot(accessor, retainSources, presenceOnly, false);
    }

    /**
     * Builds a snapshot view, optionally keeping single-character entries.
     *
     * <p>The synchronization view drops them because the Rime protocol cannot express one
     * character, which would make an unrelated restore look like lost data.
     */
    private static Snapshot snapshot(DictionaryAccessor accessor, boolean retainSources,
            boolean presenceOnly, boolean restoreMode) throws IOException {
        MutableDictionaryAccessorInterface.Entry[] nativeEntries = accessor.getAllEntries();
        if (nativeEntries == null) {
            throw nativeFailure(FAILURE_EXPORT,
                    "Google user dictionary export failed");
        }
        Map<String, GoogleEntry> entries = new LinkedHashMap<String, GoogleEntry>();
        Set<String> tombstoneKeys = new HashSet<String>();
        int exportedEntryCount = nativeEntries.length;
        for (int index = 0; index < nativeEntries.length; index++) {
            MutableDictionaryAccessorInterface.Entry source = nativeEntries[index];
            GoogleEntry entry =
                    canonicalEntry(source, retainSources, restoreMode, tombstoneKeys);
            if (!retainSources) nativeEntries[index] = null;
            if (entry == null) continue;
            GoogleEntry previous = entries.put(entry.key, presenceOnly ? PRESENT : entry);
            if (previous != null) {
                throw nativeFailure(FAILURE_DATA,
                        "Google user dictionary has a duplicate normalized key");
            }
        }
        // Native getDictionaryCount() sums entry weights, not distinct records.
        // The export is already required here and includes unprojectable records.
        int totalCount = exportedEntryCount;
        List<MutableDictionaryAccessorInterface.Entry> allEntries = retainSources
                ? Arrays.asList(nativeEntries)
                : Collections.<MutableDictionaryAccessorInterface.Entry>emptyList();
        return new Snapshot(totalCount, entries, allEntries, tombstoneKeys, true);
    }

    private static PreparedChanges prepare(Snapshot before, List<Change> changes,
            boolean tolerateAppliedChanges) throws IOException {
        Map<String, Change> unique = new LinkedHashMap<String, Change>();
        for (Change change : changes) {
            if (change == null) throw new IllegalArgumentException("Google change is null");
            Change normalized = new Change(change.code, change.phrase, change.action,
                    change.count, change.restoreMode);
            if (unique.put(normalized.key, normalized) != null) {
                throw new IllegalArgumentException("duplicate Google change");
            }
        }
        List<GoogleEntry> deletes = new ArrayList<GoogleEntry>();
        List<Change> adds = new ArrayList<Change>();
        int existingAdds = 0;
        for (Change change : unique.values()) {
            GoogleEntry existing = before.entries.get(change.key);
            if (change.action == RimeSyncPlanner.GoogleAction.DELETE) {
                if (existing == null) {
                    if (!tolerateAppliedChanges) {
                        throw nativeFailure(FAILURE_STALE,
                                "Google synchronization preview is stale");
                    }
                } else {
                    deletes.add(existing);
                }
            } else if (change.action == RimeSyncPlanner.GoogleAction.ADD) {
                if (existing != null) {
                    if (!tolerateAppliedChanges) {
                        throw nativeFailure(FAILURE_STALE,
                                "Google synchronization preview is stale");
                    }
                    existingAdds++;
                } else {
                    adds.add(change);
                }
            }
        }
        return new PreparedChanges(deletes, adds, existingAdds, unique.keySet());
    }

    private static GoogleEntry canonicalEntry(
            MutableDictionaryAccessorInterface.Entry source, boolean retainSource,
            boolean restoreMode, Set<String> tombstoneKeys) throws IOException {
        if (source == null || source.tokens == null || source.languageIds == null
                || source.languageIds.length != source.tokens.length
                || source.value == null) {
            return null;
        }
        if (source.tokens.length == 0) return null;
        String phrase;
        try {
            phrase = normalizePhrase(source.value);
        } catch (IllegalArgumentException unsupported) {
            return null;
        }
        if (!restoreMode
                && phrase.codePointCount(0, phrase.length()) < 2) return null;
        StringBuilder code = new StringBuilder();
        int emittedLanguage = PINYIN_LANGUAGE_ID;
        for (int index = 0; index < source.tokens.length; index++) {
            int languageId = source.languageIds[index];
            if (languageId != PINYIN_LANGUAGE_ID && !restoreMode) return null;
            if (languageId != emittedLanguage) {
                emittedLanguage = languageId;
                if (code.length() > 0) code.append(' ');
                code.append('\\').append(emittedLanguage);
            }
            String token;
            try {
                token = normalizeToken(source.tokens[index]);
            } catch (IllegalArgumentException unsupported) {
                return null;
            }
            if (code.length() > 0) code.append(' ');
            code.append(token);
        }
        String normalizedCode = code.toString();
        String key = normalizedCode + '\t' + phrase;
        // A weight of zero is a tombstone: the engine keeps the record only to remember that the
        // word was deleted, and the backup text format already skips those rows. Record its key
        // so persistence verification can tell a revived tombstone from a newly added record.
        if (source.count <= 0) {
            if (tombstoneKeys != null) tombstoneKeys.add(key);
            return null;
        }
        return new GoogleEntry(key, normalizedCode, phrase, source.count,
                retainSource ? source : null);
    }

    private static MutableDictionaryAccessorInterface.Entry newEntry(String code, String phrase) {
        return newEntry(code, phrase, NEW_ENTRY_COUNT);
    }

    /** Keeps a restored entry's own weight instead of resetting it to the new-entry count. */
    private static MutableDictionaryAccessorInterface.Entry newEntry(String code, String phrase,
            int count) {
        return newEntry(code, phrase, count, false);
    }

    private static MutableDictionaryAccessorInterface.Entry newEntry(String code, String phrase,
            int count, boolean restoreMode) {
        if (count <= 0) {
            throw new IllegalArgumentException("Google entry weight must be positive");
        }
        String normalizedCode = normalizeCode(code, restoreMode);
        String normalizedPhrase = normalizePhrase(phrase);
        List<String> tokenList = new ArrayList<String>();
        List<Integer> languageList = new ArrayList<Integer>();
        int languageId = PINYIN_LANGUAGE_ID;
        if (normalizedCode.length() > 0) {
            for (String token : normalizedCode.split(" ")) {
                if (token.charAt(0) == '\\') {
                    languageId = Integer.parseInt(token.substring(1));
                    continue;
                }
                tokenList.add(token);
                languageList.add(Integer.valueOf(languageId));
            }
        }
        String[] tokens = tokenList.toArray(new String[tokenList.size()]);
        int[] languageIds = new int[languageList.size()];
        for (int index = 0; index < languageIds.length; index++) {
            languageIds[index] = languageList.get(index).intValue();
        }
        return new MutableDictionaryAccessorInterface.Entry(tokens, languageIds,
                normalizedPhrase, count, false, true,
                MutableDictionaryAccessorInterface.Entry.NO_EXPANSION);
    }

    /**
     * Canonical spelling of a code: lowercase tokens separated by single spaces.
     *
     * <p>A {@code \<language id>} token sets the language of the tokens after it, which is how the
     * engine stores words that are not pinyin. Markers are re-emitted only where the language
     * actually changes, and markers with no token behind them are dropped, so a code read back from
     * the dictionary spells the same way as the code that produced it.
     */
    private static String normalizeCode(String value, boolean restoreMode) {
        if (value == null) throw new IllegalArgumentException("Google pinyin is required");
        String trimmed = value.trim().toLowerCase(Locale.US);
        if (trimmed.length() == 0) throw new IllegalArgumentException("Google pinyin is empty");
        StringBuilder normalized = new StringBuilder(trimmed.length());
        int languageId = PINYIN_LANGUAGE_ID;
        int emittedLanguage = PINYIN_LANGUAGE_ID;
        boolean wroteToken = false;
        for (String token : trimmed.split("\\s+")) {
            if (token.length() == 0) continue;
            if (token.charAt(0) == '\\') {
                if (!restoreMode) {
                    throw new IllegalArgumentException("Google pinyin is not supported");
                }
                languageId = languageIdOf(token);
                continue;
            }
            for (int index = 0; index < token.length(); index++) {
                char character = token.charAt(index);
                if (character < 'a' || character > 'z') {
                    throw new IllegalArgumentException("Google pinyin is not supported");
                }
            }
            if (languageId != emittedLanguage) {
                emittedLanguage = languageId;
                if (normalized.length() > 0) normalized.append(' ');
                normalized.append('\\').append(emittedLanguage);
            }
            if (normalized.length() > 0) normalized.append(' ');
            normalized.append(token);
            wroteToken = true;
        }
        if (!wroteToken) throw new IllegalArgumentException("Google pinyin is empty");
        return normalized.toString();
    }

    private static int languageIdOf(String marker) {
        if (marker.length() < 2) {
            throw new IllegalArgumentException("Google pinyin is not supported");
        }
        for (int index = 1; index < marker.length(); index++) {
            char character = marker.charAt(index);
            if (character < '0' || character > '9') {
                throw new IllegalArgumentException("Google pinyin is not supported");
            }
        }
        try {
            int languageId = Integer.parseInt(marker.substring(1));
            if (languageId < 0) throw new IllegalArgumentException("Google pinyin is not supported");
            return languageId;
        } catch (NumberFormatException overflow) {
            throw new IllegalArgumentException("Google pinyin is not supported");
        }
    }

    private static String normalizeToken(String token) {
        String normalized = normalizeCode(token, false);
        if (normalized.indexOf(' ') >= 0) {
            throw new IllegalArgumentException("Google pinyin token contains a separator");
        }
        return normalized;
    }

    private static String normalizePhrase(String value) {
        if (value == null) throw new IllegalArgumentException("Google phrase is required");
        String normalized = Normalizer.normalize(value, Normalizer.Form.NFC);
        if (normalized.length() == 0 || !normalized.equals(normalized.trim())) {
            throw new IllegalArgumentException("Google phrase has invalid whitespace");
        }
        for (int index = 0; index < normalized.length();) {
            int codePoint = normalized.codePointAt(index);
            if (Character.isISOControl(codePoint)) {
                throw new IllegalArgumentException("Google phrase contains a control character");
            }
            index += Character.charCount(codePoint);
        }
        return normalized;
    }

    private static NativeOperationException nativeFailure(int failureKind, String message) {
        return new NativeOperationException(failureKind, message);
    }

    private static void requireArguments(Context context,
            AbstractHmmEngineFactory engineFactory) {
        if (context == null || engineFactory == null) {
            throw new IllegalArgumentException("Google dictionary context and factory are required");
        }
    }

    public static class NativeOperationException extends IOException {
        public final int failureKind;

        NativeOperationException(int failureKind, String message) {
            super(message);
            this.failureKind = failureKind;
        }
    }

    public static final class RejectedEntriesException extends NativeOperationException {
        public final int rejectedCount;
        final List<String> rejectedKeys;

        RejectedEntriesException(List<String> rejectedKeys) {
            super(FAILURE_INSERT, "Google user dictionary rejected synchronized entries");
            List<String> sortedKeys = new ArrayList<String>(rejectedKeys);
            Collections.sort(sortedKeys);
            this.rejectedKeys = Collections.unmodifiableList(sortedKeys);
            this.rejectedCount = sortedKeys.size();
        }
    }

    public static final class PersistenceVerificationException extends IOException {
        public final int expectedNativeCount;
        public final int actualNativeCount;
        public final int missingCount;
        public final int unexpectedCount;
        final List<String> missingKeys;
        final List<String> unexpectedKeys;

        PersistenceVerificationException(int expectedNativeCount, int actualNativeCount,
                Set<String> missingKeys, Set<String> unexpectedKeys) {
            super("Google user dictionary persistence verification failed");
            this.expectedNativeCount = expectedNativeCount;
            this.actualNativeCount = actualNativeCount;
            List<String> missing = new ArrayList<String>(missingKeys);
            List<String> unexpected = new ArrayList<String>(unexpectedKeys);
            Collections.sort(missing);
            Collections.sort(unexpected);
            this.missingKeys = Collections.unmodifiableList(missing);
            this.unexpectedKeys = Collections.unmodifiableList(unexpected);
            this.missingCount = missing.size();
            this.unexpectedCount = unexpected.size();
        }
    }

    public static final class Snapshot {
        public final int totalEntryCount;
        public final Map<String, GoogleEntry> entries;
        private final List<MutableDictionaryAccessorInterface.Entry> allEntries;
        final Set<String> tombstoneKeys;

        Snapshot(int totalEntryCount, Map<String, GoogleEntry> entries,
                List<MutableDictionaryAccessorInterface.Entry> allEntries) {
            this(totalEntryCount, new LinkedHashMap<String, GoogleEntry>(entries),
                    new ArrayList<MutableDictionaryAccessorInterface.Entry>(allEntries), true);
        }

        Snapshot(int totalEntryCount, Map<String, GoogleEntry> entries,
                List<MutableDictionaryAccessorInterface.Entry> allEntries,
                boolean ownedContainers) {
            this(totalEntryCount, entries, allEntries,
                    Collections.<String>emptySet(), ownedContainers);
        }

        Snapshot(int totalEntryCount, Map<String, GoogleEntry> entries,
                List<MutableDictionaryAccessorInterface.Entry> allEntries,
                Set<String> tombstoneKeys, boolean ownedContainers) {
            this.totalEntryCount = totalEntryCount;
            // snapshot() owns both containers; wrapping avoids duplicate full-size storage.
            this.entries = Collections.unmodifiableMap(entries);
            this.allEntries = Collections.unmodifiableList(allEntries);
            this.tombstoneKeys = Collections.unmodifiableSet(tombstoneKeys);
        }
    }

    public static final class GoogleEntry {
        public final String key;
        public final String code;
        public final String phrase;
        public final int count;
        private final MutableDictionaryAccessorInterface.Entry source;

        GoogleEntry(String key, String code, String phrase, int count,
                MutableDictionaryAccessorInterface.Entry source) {
            this.key = key;
            this.code = code;
            this.phrase = phrase;
            this.count = count;
            this.source = source;
        }
    }

    public static final class Change {
        public final String key;
        public final String code;
        public final String phrase;
        public final RimeSyncPlanner.GoogleAction action;
        public final int count;
        final boolean restoreMode;

        public Change(String code, String phrase, RimeSyncPlanner.GoogleAction action) {
            this(code, phrase, action, NEW_ENTRY_COUNT);
        }

        public Change(String code, String phrase, RimeSyncPlanner.GoogleAction action,
                int count) {
            this(code, phrase, action, count, false);
        }

        private Change(String code, String phrase, RimeSyncPlanner.GoogleAction action,
                int count, boolean restoreMode) {
            if (action == null || action == RimeSyncPlanner.GoogleAction.NONE) {
                throw new IllegalArgumentException("Google mutation action is required");
            }
            if (count <= 0) {
                throw new IllegalArgumentException("Google entry weight must be positive");
            }
            this.code = normalizeCode(code, restoreMode);
            this.phrase = normalizePhrase(phrase);
            if (!restoreMode
                    && this.phrase.codePointCount(0, this.phrase.length()) < 2) {
                throw new IllegalArgumentException("single-character Google entries are excluded");
            }
            this.key = this.code + '\t' + this.phrase;
            this.action = action;
            this.count = count;
            this.restoreMode = restoreMode;
        }

        /** An addition that carries the weight the entry had in the snapshot it came from. */
        public static Change addition(String code, String phrase, int count) {
            return new Change(code, phrase, RimeSyncPlanner.GoogleAction.ADD, count);
        }

        /**
         * An addition restored from a backup.
         *
         * <p>Single characters are excluded from synchronization because the Rime protocol cannot
         * express them, which is a limit of that protocol and not of the dictionary. A restore has
         * to bring them back.
         */
        static Change restored(String code, String phrase, int count) {
            return new Change(code, phrase, RimeSyncPlanner.GoogleAction.ADD, count, true);
        }
    }

    public static final class ImportPlan {
        public final List<Change> changes;
        public final int skippedCount;

        ImportPlan(List<Change> changes, int skippedCount) {
            this.changes = changes;
            this.skippedCount = skippedCount;
        }
    }

    /**
     * What a restore ended with.
     *
     * <p>{@code importedCount} counts the entries the backup asked for and the dictionary now
     * holds, whether this run wrote them or they were already there: the word is present either
     * way. {@code unsupportedCount} counts rows this build cannot write at all.
     */
    public static final class ImportResult {
        public final int importedCount;
        public final int unsupportedCount;

        ImportResult(int importedCount, int unsupportedCount) {
            this.importedCount = importedCount;
            this.unsupportedCount = unsupportedCount;
        }
    }

    public static final class Result {
        public final int totalEntryCount;
        public final int addedCount;
        public final int deletedCount;
        public final boolean persisted;
        public final int existingCount;
        public final int weightAdjustedCount;
        public final int restoredCount;

        Result(int totalEntryCount, int addedCount, int deletedCount, boolean persisted,
                int existingCount, int weightAdjustedCount, int restoredCount) {
            this.totalEntryCount = totalEntryCount;
            this.addedCount = addedCount;
            this.deletedCount = deletedCount;
            this.persisted = persisted;
            this.existingCount = existingCount;
            this.weightAdjustedCount = weightAdjustedCount;
            this.restoredCount = restoredCount;
        }
    }

    public static final class CapacityException extends IOException {
        public final int currentCount;
        public final int additionCount;
        public final int deletionCount;

        CapacityException(int currentCount, int additionCount, int deletionCount) {
            super("Google user dictionary capacity would be exceeded");
            this.currentCount = currentCount;
            this.additionCount = additionCount;
            this.deletionCount = deletionCount;
        }
    }

    private static final class PreparedChanges {
        final List<GoogleEntry> deletes;
        final List<Change> adds;
        final int existingAdds;
        final Set<String> desiredKeys;

        PreparedChanges(List<GoogleEntry> deletes, List<Change> adds, int existingAdds) {
            this(deletes, adds, existingAdds, Collections.<String>emptySet());
        }

        PreparedChanges(List<GoogleEntry> deletes, List<Change> adds, int existingAdds,
                Set<String> desiredKeys) {
            this.deletes = deletes;
            this.adds = adds;
            this.existingAdds = existingAdds;
            this.desiredKeys = desiredKeys;
        }
    }
}
