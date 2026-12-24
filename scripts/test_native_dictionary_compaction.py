"""Verify the save hook in the patched legacy sources."""
import sys
import unittest
from pathlib import Path


class NativeDictionaryCompactionTest(unittest.TestCase):
    def test_acknowledgement_survives_immediate_exit(self):
        guard = decoded / "smali/com/google/android/inputmethod/pinyin/dictsafety/DictionaryCompactionGuard.smali"
        text = guard.read_text(encoding="utf-8")
        clear = text.split(" clear(", 1)[1].split(".end method", 1)[0]
        self.assertIn("->commit()Z", clear)
        self.assertNotIn("->apply()V", clear)
        self.assertIn("record(Landroid/content/Context;II)", text)
        self.assertIn("DictionaryCompactionGuard$Recorded;", text)
        self.assertIn("discard(Landroid/content/Context;", text)
        record = text.split(" record(", 1)[1].split(".end method", 1)[0]
        self.assertIn("->commit()Z", record)
        self.assertIn("isUnavailable", text)

    def test_backup_review_uses_location_availability(self):
        package = decoded / "smali/com/google/android/inputmethod/pinyin"
        backup = (package / "DictionaryAutoBackupCompat.smali").read_text(encoding="utf-8")
        controller = (package / "DictionaryAutoBackupSettingsCompat$Controller.smali").read_text(encoding="utf-8")
        signature = "pauseSummary(Landroid/content/Context;Z)Ljava/lang/String;"
        self.assertIn(signature, backup)
        self.assertIn("->" + signature, controller)

    def test_save_and_compact(self):
        hmm = decoded / "smali/com/google/android/apps/inputmethod/libs/hmm"
        task = (hmm / "SaveDictionaryTask.smali").read_text(encoding="utf-8")
        method = task.split(".method private saveAndCompactDictionary(", 1)[1].split(".end method", 1)[0]
        self.assertIn("DictionarySaveCoordinator;->saveDictionary(", method)
        need = task.split(".method private static needLaunchTask(", 1)[1].split(".end method", 1)[0]
        self.assertIn("DictionarySaveCoordinator;->needsBackgroundSave(", need)
        coordinator = (decoded / "smali/com/google/android/inputmethod/pinyin/dictsafety/DictionarySaveCoordinator.smali").read_text(encoding="utf-8")
        for needle in (
            ".method public static saveDictionary(Landroid/content/Context;",
            "SaveDictionaryTask;->sSaveLock:Ljava/lang/Object;",
            "->duplicateDictionary()Z",
            "->getDictionarySize()I",
            "->getDictionaryCount()I",
            "->compact(I)V",
            "->persist()Z",
            "DictionaryCompactionGuard;->record(",
            "->refreshMutableDictionaryData(",
            "SaveDictionaryTask;->launchTaskIfNeeded(",
        ):
            self.assertIn(needle, coordinator)
        self.assertEqual(coordinator.count("->compact(I)V"), 2)
        self.assertEqual(coordinator.count("->refreshMutableDictionaryData("), 2)
        self.assertEqual(coordinator.count("DictionaryCompactionGuard;->record("), 1)
        main = coordinator.split(".method private static saveOnMainThread(", 1)[1].split(".end method", 1)[0]
        self.assertIn("->clearPending(", main)
        self.assertIn("->markPending(", main)
        background = coordinator.split(".method private static saveInBackground(", 1)[1].split(".end method", 1)[0]
        self.assertIn("COMPACTION_LOCK", background)
        self.assertIn("STATE_VERSION", background)
        self.assertIn("->clearPending(", background)
        self.assertIn("->markPending(", background)
        self.assertIn("DictionaryCompactionGuard;->discard(", background)
        record_at = background.index("DictionaryCompactionGuard;->record(")
        persist_at = background.index("->persist()Z", record_at)
        discard_at = background.index("DictionaryCompactionGuard;->discard(", persist_at)
        self.assertLess(record_at, persist_at)
        self.assertLess(persist_at, discard_at)

    def test_backup_validation_matches_import_parser(self):
        package = decoded / "smali/com/google/android/inputmethod/pinyin"
        backup = (package / "DictionaryAutoBackupCompat.smali").read_text(encoding="utf-8")
        self.assertNotIn("countEntries", backup)
        validate = backup.split(" validateAndHash(", 1)[1].split(".end method", 1)[0]
        self.assertIn("DictionaryBackupText;->parseWithCounts(", validate)
        self.assertIn("DictionaryBackupText;->readLimited(", validate)
        importer = (package / "LocalBackupImportActivity.smali").read_text(encoding="utf-8")
        read_all = importer.split(".method private static readAll(", 1)[1].split(".end method", 1)[0]
        self.assertIn("DictionaryBackupText;->readLimited(", read_all)
        self.assertNotIn("->read([B)I", read_all)
        backup_text = (package / "dictsafety/DictionaryBackupText.smali").read_text(encoding="utf-8")
        self.assertIn("0x4000000", backup_text)
        self.assertIn("readLimited", backup_text)

    def test_state_version_hooks(self):
        impl = (decoded / "smali/com/google/android/apps/inputmethod/libs/hmm/MutableDictionaryAccessorInterfaceImpl.smali").read_text(encoding="utf-8")
        self.assertEqual(impl.count("DictionarySaveCoordinator;->noteMutation()V"), 12)
        for signature in ("refreshData()V", "setLastSyncTime(J)V", "compact(I)Z"):
            self.assertIn(".method public " + signature, impl)
        snap = (decoded / "smali/com/google/android/inputmethod/pinyin/dictsafety/DictionaryFileSnapshot.smali").read_text(encoding="utf-8")
        restore = snap.split(".method restore(", 1)[1].split(".end method", 1)[0]
        self.assertIn("DictionarySaveCoordinator;->noteMutation()V", restore)

    def test_recovery_mutations_advance_version(self):
        recovery = (decoded / "smali/com/google/android/inputmethod/pinyin/DictionaryRecoveryCompat.smali").read_text(encoding="utf-8")
        self.assertEqual(recovery.count("DictionarySaveCoordinator;->noteMutation()V"), 3)

    def test_backup_collapse_check_is_background_only(self):
        package = decoded / "smali/com/google/android/inputmethod/pinyin"
        backup = (package / "DictionaryAutoBackupCompat.smali").read_text(encoding="utf-8")
        request = backup.split(".method private static request(", 1)[1].split(".end method", 1)[0]
        self.assertNotIn("readableEntryCount", request)
        workers = [path.read_text(encoding="utf-8")
                   for path in package.glob("DictionaryAutoBackupCompat$*.smali")]
        self.assertTrue(any("readableEntryCount" in text for text in workers))

    def test_clear_resets_backup_history(self):
        package = decoded / "smali/com/google/android/inputmethod/pinyin"
        backup = (package / "DictionaryAutoBackupCompat.smali").read_text(encoding="utf-8")
        self.assertIn(".method public static forgetHistory(Landroid/content/Context;)V", backup)
        history = backup.split(".method public static forgetHistory", 1)[1].split(".end method", 1)[0]
        self.assertIn("->commit()Z", history)
        self.assertNotIn("->apply()V", history)
        operations = (package / "DictionaryOperationsCompat.smali").read_text(encoding="utf-8")
        reset = operations.split(".method private static resetBaselinesAfterClear()V", 1)[1].split(".end method", 1)[0]
        self.assertIn("DictionaryAutoBackupCompat", reset)
        self.assertIn("forgetHistory", reset)
        safety = (decoded / "smali/com/google/android/inputmethod/pinyin/dictsafety/DictionarySafetyGuard.smali").read_text(encoding="utf-8")
        self.assertIn("acceptManualBackup(Landroid/content/Context;Ljava/lang/String;)Z", safety)
        accept = safety.split(" acceptManualBackup(", 1)[1].split(".end method", 1)[0]
        self.assertIn("isUnavailable", accept)
        forget = safety.split(" forget(", 1)[1].split(".end method", 1)[0]
        self.assertIn("acknowledgeBackup", forget)
        self.assertIn("DictionarySafetyKind;->ENGLISH_USER", forget)
        self.assertIn("DictionarySafetyStore;->forget()V", forget)
        self.assertIn("DictionaryFileSnapshot;->forget()V", forget)
        self.assertIn("SharedPreferences$Editor;->clear()", forget)
        self.assertIn("->commit()Z", forget)
        self.assertNotIn("->apply()V", forget)

    def test_file_snapshot_read_uses_save_lock(self):
        guard = (decoded / "smali/com/google/android/inputmethod/pinyin/dictsafety/"
                 "DictionarySafetyGuard.smali").read_text(encoding="utf-8")
        protect = guard.split(".method private static protectFile(", 1)[1].split(
            ".end method", 1)[0]
        self.assertIn("SaveDictionaryTask;->sSaveLock", protect)


if __name__ == "__main__":
    decoded = Path(sys.argv.pop(1)) if len(sys.argv) > 1 else Path("work/release-build/decoded")
    unittest.main()
