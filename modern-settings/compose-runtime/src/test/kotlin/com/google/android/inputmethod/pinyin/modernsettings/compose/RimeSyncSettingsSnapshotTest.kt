package com.google.android.inputmethod.pinyin.modernsettings.compose

import kotlin.test.Test
import kotlin.test.assertEquals
import kotlin.test.assertFalse
import kotlin.test.assertNull
import kotlin.test.assertTrue

class RimeSyncSettingsSnapshotTest {
    @Test
    fun nativePersistenceDiagnosticsIncludeTotalCountMismatch() {
        assertTrue(
            RimeSyncSettingsSnapshot(
                nativeExpectedCount = 10,
                nativeActualCount = 9,
                nativeMissingCount = 0,
            ).hasNativePersistenceDiagnostics,
        )
    }

    @Test
    fun rejectedEntriesAreSeparateFromPersistenceDiagnostics() {
        val snapshot = RimeSyncSettingsSnapshot(
            nativeMissingCount = 2,
            nativeFailureKind = NativeFailureKind.Insert,
        )

        assertFalse(snapshot.hasNativePersistenceDiagnostics)
        assertTrue(snapshot.nativeRejectedCount == 2)
    }

    @Test
    fun emptyNativePersistenceDiagnosticsAreNotReported() {
        assertFalse(RimeSyncSettingsSnapshot().hasNativePersistenceDiagnostics)
    }

    @Test
    fun recoveryResetRequiresCompleteIdleOrExplicitlyRecoverableState() {
        val configured = RimeSyncSettingsSnapshot(
            rootUri = "content://rime",
            deviceDirectory = "pixel",
            phase = 1,
            nativeFailureKind = NativeFailureKind.Rebuild,
            nativeFailureRepeated = true,
            canResetBaseline = true,
        )

        assertTrue(rimeResetEnabled(configured))
        assertFalse(rimeResetEnabled(configured.copy(canResetBaseline = false)))
        assertFalse(rimeResetEnabled(configured.copy(operationInProgress = true)))
        assertFalse(rimeResetEnabled(configured.copy(rootUri = "")))
        assertEquals(
            R.string.modern_settings_rime_sync_reset_unfinished_message,
            rimeResetMessageResource(configured),
        )
        val idle = configured.copy(phase = 0, nativeFailureKind = NativeFailureKind.None)
        assertTrue(rimeResetEnabled(idle))
        assertEquals(
            R.string.modern_settings_rime_sync_reset_confirm_message,
            rimeResetMessageResource(idle),
        )
    }

    @Test
    fun nativeFailureReasonsCoverEveryReportedKind() {
        assertNull(rimeNativeFailureKindResource(NativeFailureKind.None))
        val expected = mapOf(
            NativeFailureKind.Persistence to R.string.modern_settings_rime_failure_persistence,
            NativeFailureKind.Io to R.string.modern_settings_rime_failure_io,
            NativeFailureKind.Memory to R.string.modern_settings_rime_failure_memory,
            NativeFailureKind.Runtime to R.string.modern_settings_rime_failure_runtime,
            NativeFailureKind.Duplicate to R.string.modern_settings_rime_failure_duplicate,
            NativeFailureKind.Insert to R.string.modern_settings_rime_failure_insert,
            NativeFailureKind.Persist to R.string.modern_settings_rime_failure_persist,
            NativeFailureKind.Rebuild to R.string.modern_settings_rime_failure_rebuild,
            NativeFailureKind.Export to R.string.modern_settings_rime_failure_export,
            NativeFailureKind.Data to R.string.modern_settings_rime_failure_data,
            NativeFailureKind.Stale to R.string.modern_settings_rime_failure_stale,
        )
        assertEquals(NativeFailureKind.entries.toSet() - NativeFailureKind.None, expected.keys)
        expected.forEach { (kind, resource) ->
            assertEquals(resource, rimeNativeFailureKindResource(kind))
        }
    }
}
