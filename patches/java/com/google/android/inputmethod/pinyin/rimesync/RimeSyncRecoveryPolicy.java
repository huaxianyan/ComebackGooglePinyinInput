package com.google.android.inputmethod.pinyin.rimesync;

public final class RimeSyncRecoveryPolicy {
    private RimeSyncRecoveryPolicy() {}

    public static boolean canResetBaseline(int phase, boolean nativeFailureRepeated) {
        return phase == RimeSyncStateStore.PHASE_IDLE
                || (phase == RimeSyncStateStore.PHASE_PLANNED && nativeFailureRepeated);
    }
}
