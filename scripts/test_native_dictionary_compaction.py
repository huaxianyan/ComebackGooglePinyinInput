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
        self.assertIn("DictionarySaveCoordinator;->needsBackgroundSave(", task)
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
        ):
            self.assertIn(needle, coordinator)
        self.assertEqual(coordinator.count("->compact(I)V"), 2)
        self.assertEqual(coordinator.count("->refreshMutableDictionaryData("), 2)
        self.assertEqual(coordinator.count("DictionaryCompactionGuard;->record("), 2)


if __name__ == "__main__":
    decoded = Path(sys.argv.pop(1)) if len(sys.argv) > 1 else Path("work/release-build/decoded")
    unittest.main()
