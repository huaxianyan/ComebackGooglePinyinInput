import com.google.android.inputmethod.pinyin.dictsafety.DictionaryBackupText;
import com.google.android.inputmethod.pinyin.dictsafety.DictionarySafetyKind;
import com.google.android.inputmethod.pinyin.dictsafety.DictionarySafetyPolicy;
import com.google.android.inputmethod.pinyin.dictsafety.DictionarySafetySnapshot;
import java.util.ArrayList;
import java.util.List;

public final class SafetyHostTest {
    private static void require(boolean value, String message) {
        if (!value) throw new AssertionError(message);
    }

    private static byte[] toUtf16(String text) {
        try {
            return text.getBytes("UTF-16LE");
        } catch (java.io.UnsupportedEncodingException impossible) {
            throw new AssertionError(impossible);
        }
    }

    public static void main(String[] args) {
        // Alarm follows this installation's own maximum, not any fixed count.
        require(!DictionarySafetyPolicy.isCollapsed(50, 0), "no history never alarms");
        require(DictionarySafetyPolicy.isCollapsed(3, 100_222), "a 28x drop alarms");
        require(!DictionarySafetyPolicy.isCollapsed(60_000, 100_222), "a partial drop stays quiet");
        require(!DictionarySafetyPolicy.isCollapsed(100_222, 100_222), "a full read never alarms");
        require(DictionarySafetyPolicy.nextKnownCount(900, 1_200) == 1_200, "max keeps growing");
        require(DictionarySafetyPolicy.nextKnownCount(900, 300) == 900, "max never shrinks");
        require(!DictionarySafetyPolicy.acceptsSnapshot(0, 900), "empty snapshot is rejected");
        require(DictionarySafetyPolicy.acceptsSnapshot(900, 900), "full snapshot is accepted");
        require(!DictionarySafetyPolicy.canRepairWith(120, 100_000), "a collapsed snapshot cannot repair");

        for (DictionarySafetyKind kind : DictionarySafetyKind.values()) {
            require(!DictionarySafetyPolicy.pauseSafety(kind, false), "normal checks continue");
            require(DictionarySafetyPolicy.pauseSafety(kind, true) == (kind == DictionarySafetyKind.CHINESE),
                    "only Chinese snapshots and automatic repairs pause during compaction");
        }
        require(DictionarySafetyPolicy.keepBackupWindow(900, 1000, true),
                "a modest loss during compaction must not evict healthy exports");
        require(DictionarySafetyPolicy.keepBackupWindow(900, 0, true),
                "compaction protects exports without a local baseline");
        require(!DictionarySafetyPolicy.keepBackupWindow(900, 1000, false),
                "normal exports rotate again after compaction is resolved");
        require(DictionarySafetyPolicy.keepBackupWindow(300, 1000, false),
                "a collapsed export still protects the window independently");

        List<DictionarySafetySnapshot.Entry> entries = new ArrayList<>();
        entries.add(new DictionarySafetySnapshot.Entry("以撒", "yi sa", 139));
        entries.add(new DictionarySafetySnapshot.Entry("阿罗阿罗岛", "a luo a luo dao", 1));
        String text = DictionarySafetySnapshot.serialize(96_670, entries);
        DictionarySafetySnapshot parsed = DictionarySafetySnapshot.parse(text);
        require(parsed != null, "round trip parses");
        require(parsed.totalEntryCount == 96_670, "total survives");
        require(parsed.entries.size() == 2, "entries survive");
        require(parsed.entries.get(0).count == 139, "weight survives");

        require(DictionarySafetySnapshot.parse("") == null, "empty text rejected");
        // A file that kept its bytes while the readable count fell is the shape that has to block a
    // whole-file rewrite, so the answer must not collapse to false when a baseline exists.
    require(DictionarySafetyPolicy.wordsLikelyStillOnDisk(0L, 1000L, 0, 0) == null,
        "without a baseline the file size says nothing");
    require(Boolean.TRUE.equals(DictionarySafetyPolicy.wordsLikelyStillOnDisk(1000L, 1000L, 0, 600)),
        "an empty read over an unchanged file means the words are still there");
    require(Boolean.TRUE.equals(DictionarySafetyPolicy.wordsLikelyStillOnDisk(1000L, 3000L, 100, 600)),
        "a file three times larger than the readable count explains is still holding words");
    require(Boolean.FALSE.equals(DictionarySafetyPolicy.wordsLikelyStillOnDisk(1000L, 1000L, 600, 600)),
        "a shrinking file with a matching count is a real deletion");
    require(Boolean.FALSE.equals(DictionarySafetyPolicy.wordsLikelyStillOnDisk(1000L, 1000L, 300, 600)),
        "a file that shrank with the count is a real deletion");

    require(DictionarySafetySnapshot.parse("GPISAFETY\t1\n5\n") == null, "missing entries rejected");
        require(DictionarySafetySnapshot.parse("GPISAFETY\t2\n5\n") == null, "unknown version rejected");
        require(DictionarySafetySnapshot.parse("GPISAFETY\t1\n2\n以撒\tyi sa\t1\n") == null,
                "truncated snapshot rejected instead of half applied");
        require(DictionarySafetySnapshot.parse("GPISAFETY\t1\n1\n以\tyi\t1\n") == null,
                "single-character entry rejected");
        require(DictionarySafetySnapshot.parse("GPISAFETY\t1\n1\n以撒\tyi sa\t1\n以撒\tyi sa\t2\n") == null,
                "duplicate key rejected");
        // A tombstone row must not void the whole snapshot: a single zero weight used to make
        // parse return null, which silently dropped the write.
        require(DictionarySafetySnapshot.parse("GPISAFETY\t1\n1\n以撒\tyi sa\t0\n") == null,
                "a snapshot holding only a tombstone is rejected");
        require(DictionarySafetySnapshot.parse("GPISAFETY\t1\n1\n以撒\tyi sa\t-3\n") == null,
                "a negative weight is treated as a tombstone too");
        require(DictionarySafetyPolicy.isFileCollapsed(2784, 5792),
                "a file that lost most of its bytes alarms");
        require(!DictionarySafetyPolicy.isFileCollapsed(5792, 5792),
                "an unchanged file stays quiet");
        require(!DictionarySafetyPolicy.isFileCollapsed(4000, 5792),
                "a partial shrink stays quiet");
        require(!DictionarySafetyPolicy.isFileCollapsed(0, 0),
                "no history never alarms");
        String backup = "\ufeff" + "# User dictionary for Google Pinyin Input\n"
                + "妈妈\t100\tma ma\n"
                + "你好\t102\tni hao\n"
                + "妈妈\t999\tma ma\n"
                + "我\t9\tx\n"
                + "坏行没有制表符\n";
        DictionaryBackupText.Parsed parsedBackup =
                DictionaryBackupText.parseWithCounts(toUtf16(backup));
        java.util.List<DictionaryBackupText.Entry> imported = parsedBackup.entries;
        require(imported.size() == 3, "comment, duplicate and malformed lines are skipped");
        require("妈妈".equals(imported.get(0).phrase), "phrase survives");
        require("ma ma".equals(imported.get(0).code), "code survives");
        require(imported.get(0).count == 100, "the first duplicate wins and keeps its weight");
        require(imported.get(1).count == 102, "second weight survives");
        require("我".equals(imported.get(2).phrase), "a single character is restored, not dropped");
        require(parsedBackup.skippedCount == 2,
                "a dropped duplicate and a malformed row are counted");
        String supplementary = "\ufeff" + "\ud842\udfb7\t50\tji\n" + "妈妈\t100\tma ma\n";
        DictionaryBackupText.Parsed parsedSupplementary =
                DictionaryBackupText.parseWithCounts(toUtf16(supplementary));
        require(parsedSupplementary.entries.size() == 2,
                "a supplementary-plane character is restored like any other entry");
        require("\ud842\udfb7".equals(parsedSupplementary.entries.get(0).phrase),
                "the supplementary-plane character keeps its phrase");
        require(parsedSupplementary.skippedCount == 0, "nothing is dropped");
        try {
            byte[] exact = DictionaryBackupText.readLimited(
                    new RepeatingInput(DictionaryBackupText.MAX_BACKUP_BYTES));
            require(exact.length == DictionaryBackupText.MAX_BACKUP_BYTES,
                    "a backup of exactly the limit is accepted");
            exact = null;
            boolean rejected = false;
            try {
                DictionaryBackupText.readLimited(
                        new RepeatingInput(DictionaryBackupText.MAX_BACKUP_BYTES + 1L));
            } catch (java.io.IOException expected) {
                rejected = true;
            }
            require(rejected, "a backup one byte over the limit is rejected");
        } catch (java.io.IOException impossible) {
            throw new AssertionError(impossible);
        }
        System.out.println("Dictionary safety host test passed");
    }

    private static final class RepeatingInput extends java.io.InputStream {
        private long remaining;

        RepeatingInput(long remaining) {
            this.remaining = remaining;
        }

        @Override public int read() {
            if (remaining <= 0L) return -1;
            remaining--;
            return 'a';
        }

        @Override public int read(byte[] buffer, int offset, int length) {
            if (remaining <= 0L) return -1;
            int count = (int) Math.min(length, remaining);
            java.util.Arrays.fill(buffer, offset, offset + count, (byte) 'a');
            remaining -= count;
            return count;
        }
    }
}
