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
        hmm = Path("smali/com/google/android/apps/inputmethod/libs/hmm")
        text = (decoded / hmm / "SaveDictionaryTask.smali").read_text(encoding="utf-8")
        method = text.split(".method private saveAndCompactDictionary(", 1)[1].split(".end method", 1)[0]
        self.assertEqual(text.count("->getDictionaryCount()I"), 2)
        for call in ("->compact(I)V", "->persist()Z", "DictionaryCompactionGuard;->record("):
            self.assertEqual(text.count(call), 1)
        base = "Lcom/google/android/apps/inputmethod/libs/hmm/"
        factory = base + "AbstractHmmEngineFactory;"
        kind = base + "AbstractHmmEngineFactory$MutableDictionaryType;"
        accessor = base + "DictionaryAccessor;"
        save = base + "SaveDictionaryTask;"
        count = f"invoke-virtual {{v1}}, {accessor}->getDictionaryCount()I"
        lines = [line.strip() for line in method.splitlines() if line.strip() and not line.strip().startswith(".line")]
        self.assertIn(".locals 6", lines)
        self.assertEqual(lines[lines.index("double-to-int v0, v2"):], [
            "double-to-int v0, v2",
            "const/4 v2, 0x0",
            "const/4 v3, 0x0",
            f"sget-object v4, {kind}->USER_DICTIONARY:{kind}",
            "if-ne p1, v4, :compact_dictionary",
            f"iget-object v4, p0, {save}->mEngineFactory:{factory}",
            "instance-of v2, v4, Lbdt;",
            "if-eqz v2, :compact_dictionary",
            count,
            "move-result v3",
            ":compact_dictionary",
            f"invoke-virtual {{v1, v0}}, {accessor}->compact(I)V",
            "if-eqz v2, :persist_dictionary",
            count,
            "move-result v4",
            "if-ge v4, v3, :persist_dictionary",
            f"iget-object v0, p0, {save}->mContext:Landroid/content/Context;",
            "invoke-static {v0, v3, v4}, Lcom/google/android/inputmethod/pinyin/dictsafety/DictionaryCompactionGuard;->record(Landroid/content/Context;II)Z",
            "move-result v2",
            "if-nez v2, :persist_dictionary",
            f"invoke-virtual {{v1}}, {accessor}->close()V",
            "goto :goto_0",
            ":persist_dictionary",
            f"invoke-virtual {{v1}}, {accessor}->persist()Z",
            f"invoke-virtual {{v1}}, {accessor}->close()V",
            f"iget-object v0, p0, {save}->mEngineFactory:{factory}",
            f"invoke-virtual {{v0, p1}}, {factory}->refreshMutableDictionaryData({kind})V",
            "goto :goto_0",
        ])


if __name__ == "__main__":
    decoded = Path(sys.argv.pop(1)) if len(sys.argv) > 1 else Path("work/release-build/decoded")
    unittest.main()
