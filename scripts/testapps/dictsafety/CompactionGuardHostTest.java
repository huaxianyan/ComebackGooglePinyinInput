import android.content.Context;
import com.google.android.inputmethod.pinyin.dictsafety.DictionaryCompactionGuard;

public final class CompactionGuardHostTest {
    private static void require(boolean value, String message) {
        if (!value) throw new AssertionError(message);
    }

    public static void main(String[] args) {
        Context context = new Context();
        DictionaryCompactionGuard.Recorded older =
                DictionaryCompactionGuard.record(context, 100, 90);
        String oldId = DictionaryCompactionGuard.event(context);
        require(older != null && !oldId.isEmpty(), "initial event is recorded");
        require(oldId.equals(DictionaryCompactionGuard.backupEvent(context)),
                "both events share the generated id");

        DictionaryCompactionGuard.Recorded unchanged =
                DictionaryCompactionGuard.record(context, 50, 50);
        require(unchanged != null, "non-lossy compaction returns an empty event");
        require(oldId.equals(DictionaryCompactionGuard.event(context)),
                "non-lossy compaction leaves sync untouched");
        require(oldId.equals(DictionaryCompactionGuard.backupEvent(context)),
                "non-lossy compaction leaves backup untouched");

        Context.failCommit = true;
        require(DictionaryCompactionGuard.record(context, 90, 80) == null,
                "a failed commit reports no recorded event");
        Context.failCommit = false;
        require(oldId.equals(DictionaryCompactionGuard.event(context)),
                "failed record restores the previous sync event");
        require(oldId.equals(DictionaryCompactionGuard.backupEvent(context)),
                "failed record restores the previous backup event");

        DictionaryCompactionGuard.Recorded newer =
                DictionaryCompactionGuard.record(context, 90, 80);
        require(newer != null, "second event is recorded");
        String newerId = DictionaryCompactionGuard.event(context);
        require(!newerId.equals(oldId), "new event replaces the old id");
        Context.failCommit = true;
        DictionaryCompactionGuard.discard(context, newer);
        Context.failCommit = false;
        require(newerId.equals(DictionaryCompactionGuard.event(context)),
                "failed discard keeps the new sync event");
        require(newerId.equals(DictionaryCompactionGuard.backupEvent(context)),
                "failed discard keeps the new backup event");
        DictionaryCompactionGuard.discard(context, newer);
        require(oldId.equals(DictionaryCompactionGuard.event(context)),
                "discard restores the previous sync event");
        require(oldId.equals(DictionaryCompactionGuard.backupEvent(context)),
                "discard restores the previous backup event");

        DictionaryCompactionGuard.acknowledge(context, oldId);
        require(DictionaryCompactionGuard.event(context).isEmpty(),
                "acknowledged sync event is cleared");
        DictionaryCompactionGuard.Recorded third =
                DictionaryCompactionGuard.record(context, 80, 70);
        require(third != null, "third event is recorded");
        DictionaryCompactionGuard.discard(context, third);
        require(DictionaryCompactionGuard.event(context).isEmpty(),
                "discard keeps an already acknowledged sync event clear");
        require(oldId.equals(DictionaryCompactionGuard.backupEvent(context)),
                "discard restores only the still-pending backup event");
        System.out.println("Compaction guard host test passed");
    }
}
