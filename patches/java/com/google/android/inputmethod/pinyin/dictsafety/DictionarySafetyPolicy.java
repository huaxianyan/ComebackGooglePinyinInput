package com.google.android.inputmethod.pinyin.dictsafety;

/**
 * The single definition of "healthy" used by every part of the safety net.
 *
 * <p>Nothing here is an absolute count taken from one device. The baseline is the largest entry
 * count this installation has ever read, so a user with 400 words and a user with 100,000 words
 * are judged by the same rule: a dictionary does not lose half of itself without someone asking.
 *
 * <p>Snapshot admission, snapshot rotation and post-restore verification all call
 * {@link #isCollapsed(int, int)} so the three never drift apart.
 */
public final class DictionarySafetyPolicy {

    private DictionarySafetyPolicy() {}

    public static boolean pauseSafety(DictionarySafetyKind kind, boolean compactionPending) {
        return kind == DictionarySafetyKind.CHINESE && compactionPending;
    }

    public static boolean keepBackupWindow(int exported, int highWater, boolean compactionPending) {
        return compactionPending || isCollapsed(exported, highWater);
    }

    /**
     * True when the dictionary file is less than half the largest it has been on this device.
     *
     * <p>This measures the file on disk, so it still reports a loss while the engine is unable to
     * read that file at all.
     */
    public static boolean isFileCollapsed(long currentBytes, long highWaterBytes) {
        return highWaterBytes > 0L && currentBytes * 2L < highWaterBytes;
    }

    /** True when the engine reads less than half of what this installation has seen before. */
    /**
     * True when a file that still holds its words is far larger than the readable count explains.
     *
     * <p>Answers are three-valued: {@code null} when there is no baseline to compare against,
     * because a missing baseline says nothing about the file.
     */
    public static Boolean wordsLikelyStillOnDisk(long recordedBytes, long currentBytes,
            int currentCount, int knownCount) {
        if (recordedBytes <= 0L || currentBytes <= 0L) return null;
        if (currentCount <= 0) {
            // An empty read over a file that still has bytes is the case worth guarding: treating
            // it as a real deletion would turn one failed read into permanent loss.
            return Boolean.TRUE;
        }
        if (knownCount <= 0) return null;
        long expected = recordedBytes * currentCount / knownCount;
        return Boolean.valueOf(currentBytes > expected * 2L);
    }

    public static boolean isCollapsed(int currentCount, int knownCount) {
        if (currentCount < 0) return false;
        if (knownCount <= 0) return false;
        return (long) currentCount * 2L < (long) knownCount;
    }

    /** Highest entry count this installation has read so far. */
    public static int nextKnownCount(int knownCount, int currentCount) {
        return Math.max(knownCount, Math.max(currentCount, 0));
    }

    /** A snapshot may enter rotation only if it would not itself raise the alarm. */
    public static boolean acceptsSnapshot(int snapshotCount, int knownCount) {
        if (snapshotCount <= 0) return false;
        if (knownCount <= 0) return true;
        return !isCollapsed(snapshotCount, knownCount);
    }

    /** A snapshot may be used for repair only if importing it could clear the alarm. */
    public static boolean canRepairWith(int snapshotCount, int knownCount) {
        return acceptsSnapshot(snapshotCount, knownCount);
    }
}
