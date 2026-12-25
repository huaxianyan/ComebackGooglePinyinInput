package com.google.android.inputmethod.pinyin.rimesync;

import android.content.Context;
import com.google.android.apps.inputmethod.libs.hmm.AbstractHmmEngineFactory;
import com.google.android.inputmethod.pinyin.dictsafety.DictionaryCompactionGuard;
import java.io.IOException;
import java.util.ArrayList;
import java.util.List;
import java.util.Map;

/** Manual synchronization coordinator with durable, resumable external-store phases. */
public final class RimeSyncCoordinator {
    public static final int PREVIEW_STAGE_SOURCE_LIST = 1;
    public static final int PREVIEW_STAGE_SOURCE_OPEN = 2;
    public static final int PREVIEW_STAGE_SOURCE_PARSE = 3;
    public static final int PREVIEW_STAGE_SOURCE_DATABASE = 4;
    public static final int PREVIEW_STAGE_SOURCE_CLOSE = 5;
    public static final int PREVIEW_STAGE_RIME_MERGE = 6;
    public static final int PREVIEW_STAGE_GOOGLE_EXPORT = 7;
    public static final int PREVIEW_STAGE_SESSION_PLAN = 8;
    public static final int PREVIEW_STAGE_BRIDGE_MISSING = 9;
    public static final int PREVIEW_STAGE_BRIDGE_IDENTITY = 10;

    private final Context context;
    private final AbstractHmmEngineFactory engineFactory;
    private final RimeSyncSafStore safStore;
    private final RimeSyncStateStore stateStore;
    private final RimeSyncConfiguration configuration;

    public RimeSyncCoordinator(Context context, AbstractHmmEngineFactory engineFactory,
            RimeSyncSafStore safStore, RimeSyncStateStore stateStore,
            RimeSyncConfiguration configuration) {
        if (context == null || engineFactory == null || safStore == null
                || stateStore == null || configuration == null) {
            throw new IllegalArgumentException("Rime synchronization coordinator is invalid");
        }
        this.context = context.getApplicationContext();
        this.engineFactory = engineFactory;
        this.safStore = safStore;
        this.stateStore = stateStore;
        this.configuration = configuration;
    }

    /** Builds an in-memory preview without changing SQLite, Google, or Rime. */
    public Preview preview() throws IOException {
        RimeSyncStateStore.Profile profile = requireProfile();
        if (profile.phase != RimeSyncStateStore.PHASE_IDLE) {
            String event = DictionaryCompactionGuard.event(context);
            if (!event.isEmpty() && (profile.phase == RimeSyncStateStore.PHASE_PLANNED
                    || profile.phase == RimeSyncStateStore.PHASE_GOOGLE_APPLIED)) {
                Preview pending = new Preview(profile, stateStore.pendingOperations(), event);
                if (pending.requiresDeletionConfirmation) return pending;
            }
            throw new IllegalStateException(
                    "unfinished Rime synchronization must be recovered before preview");
        }
        Session session = buildSession(profile, false);
        return new Preview(session.plan, reviewEvent(session.plan.rimeDeletionCount));
    }

    private String reviewEvent(int deletes) {
        return deletes == 0 ? "" : DictionaryCompactionGuard.event(context);
    }

    private void publish(RimeUserDbSnapshot snapshot, String bridgeUserId, int deletes,
            String reviewedEvent) throws IOException {
        if (!reviewedEvent.equals(reviewEvent(deletes))) throw new CompactionReviewException(null);
        safStore.publish(snapshot, bridgeUserId);
        stateStore.markSnapshotPublished();
    }

    private void commit(long generation, String reviewedEvent) {
        stateStore.commitStage(generation, System.currentTimeMillis());
        if (!reviewedEvent.isEmpty()) DictionaryCompactionGuard.acknowledge(context, reviewedEvent);
    }

    /** Rebuilds and verifies the preview before creating the durable operation journal. */
    public Result execute(String confirmationToken, boolean deletionConfirmed)
            throws IOException {
        if (confirmationToken == null) {
            throw new IllegalArgumentException("Rime synchronization confirmation is required");
        }
        RimeSyncStateStore.Profile profile = requireProfile();
        if (profile.phase != RimeSyncStateStore.PHASE_IDLE) {
            throw new IllegalStateException(
                    "unfinished Rime synchronization must be recovered before execution");
        }
        String observed = DictionaryCompactionGuard.event(context);
        Session session = buildSession(profile, true);
        if (!observed.equals(DictionaryCompactionGuard.event(context))) throw new PreviewChangedException();
        String event = reviewEvent(session.plan.rimeDeletionCount);
        if (!confirmationToken.equals(session.plan.reviewToken(event))) {
            if (!event.isEmpty() && !confirmationToken.startsWith("compact:")) {
                throw new CompactionReviewException(new Preview(session.plan, event));
            }
            throw new PreviewChangedException();
        }
        if (session.plan.requiresDeletionConfirmation() && !deletionConfirmed) {
            throw new DeletionConfirmationException(
                    session.plan.googleDeletionCount, session.plan.rimeDeletionCount);
        }
        if (!observed.equals(DictionaryCompactionGuard.event(context))) throw new PreviewChangedException();
        long generation = stage(session.plan);
        GoogleNativeDictionaryBridge.Result googleResult;
        try {
            googleResult = GoogleNativeDictionaryBridge.apply(
                    context, engineFactory, session.plan.googleChanges());
        } catch (GoogleNativeDictionaryBridge.PersistenceVerificationException failure) {
            stateStore.recordNativePersistenceFailure(failure);
            throw failure;
        } catch (GoogleNativeDictionaryBridge.RejectedEntriesException failure) {
            stateStore.recordNativeRejectedEntriesFailure(failure);
            throw failure;
        } catch (GoogleNativeDictionaryBridge.NativeOperationException failure) {
            stateStore.recordNativeOperationFailure(failure.failureKind);
            throw failure;
        } catch (IOException failure) {
            stateStore.recordNativeOperationFailure(RimeSyncStateStore.NATIVE_FAILURE_IO);
            throw failure;
        } catch (OutOfMemoryError failure) {
            stateStore.recordNativeOperationFailure(RimeSyncStateStore.NATIVE_FAILURE_MEMORY);
            throw failure;
        } catch (RuntimeException failure) {
            stateStore.recordNativeOperationFailure(RimeSyncStateStore.NATIVE_FAILURE_RUNTIME);
            throw failure;
        }
        stateStore.markGoogleApplied();
        applyRimeChanges(session.snapshot, session.plan.rimeChanges());
        publish(session.snapshot, profile.bridgeUserId, session.plan.rimeDeletionCount, event);
        commit(generation, observed);
        return new Result(generation, googleResult.addedCount, googleResult.deletedCount,
                session.plan.rimeAdditionCount, session.plan.rimeDeletionCount,
                session.plan.rimeResurrectionCount, false);
    }

    /** Shared manual/automatic execution, including bounded compatibility verification. */
    public Result synchronize(String confirmationToken, boolean deletionConfirmed,
            boolean allowCompatibleExclusions) throws IOException {
        return synchronize(confirmationToken, deletionConfirmed, allowCompatibleExclusions, false);
    }

    public Result synchronize(String confirmationToken, boolean deletionConfirmed,
            boolean allowCompatibleExclusions, boolean allowStalledRecovery) throws IOException {
        RimeSyncStateStore.Profile profile = requireProfile();
        String approval = deletionConfirmed ? confirmationToken : null;
        if (profile.nativeFailureRepeated && profile.nativeMissingCount > 0
                && profile.nativeFailureKind == GoogleNativeDictionaryBridge.FAILURE_INSERT) {
            if (!allowCompatibleExclusions) throw new CompatibilityConsentException();
            return recoverKeepingRejected(approval);
        }
        try {
            return profile.phase == RimeSyncStateStore.PHASE_IDLE
                    ? execute(confirmationToken, deletionConfirmed)
                    : recover(approval, allowStalledRecovery);
        } catch (GoogleNativeDictionaryBridge.RejectedEntriesException first) {
            if (!allowCompatibleExclusions) throw new CompatibilityConsentException();
            if (requireProfile().nativeFailureRepeated) return recoverKeepingRejected(approval);
            // One fresh full attempt establishes the exact stable set. This is not
            // a retry loop: changed sets or any other fault stop this invocation.
            try {
                return recover(approval, allowStalledRecovery);
            } catch (GoogleNativeDictionaryBridge.RejectedEntriesException repeated) {
                if (!requireProfile().nativeFailureRepeated) throw repeated;
                return recoverKeepingRejected(approval);
            }
        }
    }

    static final class CompactionReviewException extends IOException {
        final Preview preview;

        CompactionReviewException(Preview preview) {
            this.preview = preview;
        }
    }

    private String reviewPending(RimeSyncStateStore.Profile profile,
            List<RimeSyncStateStore.PendingOperation> pending, String approval) throws IOException {
        String event = DictionaryCompactionGuard.event(context);
        if (event.isEmpty()) {
            if (approval != null && approval.startsWith("compact:")) throw new PreviewChangedException();
            return "";
        }
        Preview preview = new Preview(profile, pending, event);
        if (preview.rimeDeletionCount == 0) return "";
        if (!preview.confirmationToken.equals(approval)) throw new CompactionReviewException(preview);
        return event;
    }

    public static final class CompatibilityConsentException extends IOException {
        CompatibilityConsentException() { super("compatibility policy approval is required"); }
    }

    /** Completes a locked transaction while retaining one verified rejected set in Rime. */
    public Result recoverKeepingRejected() throws IOException {
        return recoverKeepingRejected(null);
    }

    private Result recoverKeepingRejected(String approval) throws IOException {
        RimeSyncStateStore.Profile profile = requireProfile();
        if (profile.phase != RimeSyncStateStore.PHASE_PLANNED
                || profile.nativeFailureKind != GoogleNativeDictionaryBridge.FAILURE_INSERT
                || !profile.nativeFailureRepeated || profile.nativeMissingCount <= 0) {
            throw new IllegalStateException("Rime-only continuation is unavailable");
        }
        List<RimeSyncStateStore.PendingOperation> pending = stateStore.pendingOperations();
        reviewPending(profile, pending, approval);
        List<GoogleNativeDictionaryBridge.Change> googleChanges =
                new ArrayList<GoogleNativeDictionaryBridge.Change>();
        for (RimeSyncStateStore.PendingOperation operation : pending) {
            if (operation.googleAction != RimeSyncPlanner.GoogleAction.NONE) {
                googleChanges.add(new GoogleNativeDictionaryBridge.Change(operation.code,
                        operation.phrase, operation.googleAction));
            }
        }
        GoogleNativeDictionaryBridge.RejectedEntriesException rejected = null;
        try {
            GoogleNativeDictionaryBridge.recover(context, engineFactory, googleChanges);
        } catch (GoogleNativeDictionaryBridge.RejectedEntriesException failure) {
            rejected = failure;
        } catch (GoogleNativeDictionaryBridge.PersistenceVerificationException failure) {
            stateStore.recordNativePersistenceFailure(failure);
            throw failure;
        } catch (GoogleNativeDictionaryBridge.NativeOperationException failure) {
            stateStore.recordNativeOperationFailure(failure.failureKind);
            throw failure;
        } catch (IOException failure) {
            stateStore.recordNativeOperationFailure(RimeSyncStateStore.NATIVE_FAILURE_IO);
            throw failure;
        }
        if (rejected == null) {
            stateStore.markGoogleApplied();
            return recover(approval);
        }
        stateStore.verifyRecordedRejectedEntries(rejected);
        try {
            GoogleNativeDictionaryBridge.recoverKeepingRejected(
                    context, engineFactory, googleChanges, rejected);
        } catch (GoogleNativeDictionaryBridge.PersistenceVerificationException failure) {
            stateStore.recordNativePersistenceFailure(failure);
            throw failure;
        } catch (GoogleNativeDictionaryBridge.NativeOperationException failure) {
            stateStore.recordNativeOperationFailure(failure.failureKind);
            throw failure;
        } catch (IOException failure) {
            stateStore.recordNativeOperationFailure(RimeSyncStateStore.NATIVE_FAILURE_IO);
            throw failure;
        }
        stateStore.markGoogleAppliedWithRimeOnly(rejected);
        return recover(approval);
    }

    /** Resumes any phase. PLANNED is converged idempotently because persistence may have finished. */
    public Result recover() throws IOException {
        return recover(null);
    }

    private Result recover(String approval) throws IOException {
        return recover(approval, false);
    }

    private Result recover(String approval, boolean allowStalledRecovery) throws IOException {
        RimeSyncStateStore.Profile profile = requireProfile();
        if (profile.phase == RimeSyncStateStore.PHASE_IDLE) {
            return new Result(profile.generation, 0, 0, 0, 0, 0, true);
        }
        if (profile.phase == RimeSyncStateStore.PHASE_PLANNED
                && profile.nativeFailureRepeated && !allowStalledRecovery) {
            throw new PersistenceStalledException(profile.nativeMissingCount);
        }
        long generation = profile.generation + 1L;
        if (profile.phase == RimeSyncStateStore.PHASE_SNAPSHOT_PUBLISHED) {
            commit(generation, "");
            return new Result(generation, 0, 0, 0, 0, 0, true);
        }
        List<RimeSyncStateStore.PendingOperation> pending = stateStore.pendingOperations();
        String event = reviewPending(profile, pending, approval);
        int googleAdds = 0;
        int googleDeletes = 0;
        int rimeAdds = 0;
        int rimeDeletes = 0;
        int rimeResurrections = 0;
        if (profile.phase == RimeSyncStateStore.PHASE_PLANNED) {
            List<GoogleNativeDictionaryBridge.Change> googleChanges =
                    new ArrayList<GoogleNativeDictionaryBridge.Change>();
            for (RimeSyncStateStore.PendingOperation operation : pending) {
                if (operation.googleAction == RimeSyncPlanner.GoogleAction.NONE) continue;
                googleChanges.add(new GoogleNativeDictionaryBridge.Change(operation.code,
                        operation.phrase, operation.googleAction));
                if (operation.googleAction == RimeSyncPlanner.GoogleAction.ADD) googleAdds++;
                if (operation.googleAction == RimeSyncPlanner.GoogleAction.DELETE) googleDeletes++;
            }
            try {
                GoogleNativeDictionaryBridge.recover(
                        context, engineFactory, googleChanges);
            } catch (GoogleNativeDictionaryBridge.PersistenceVerificationException failure) {
                stateStore.recordNativePersistenceFailure(failure);
                throw failure;
            } catch (GoogleNativeDictionaryBridge.RejectedEntriesException failure) {
                stateStore.recordNativeRejectedEntriesFailure(failure);
                throw failure;
            } catch (GoogleNativeDictionaryBridge.NativeOperationException failure) {
                stateStore.recordNativeOperationFailure(failure.failureKind);
                throw failure;
            } catch (IOException failure) {
                stateStore.recordNativeOperationFailure(RimeSyncStateStore.NATIVE_FAILURE_IO);
                throw failure;
            } catch (OutOfMemoryError failure) {
                stateStore.recordNativeOperationFailure(RimeSyncStateStore.NATIVE_FAILURE_MEMORY);
                throw failure;
            } catch (RuntimeException failure) {
                stateStore.recordNativeOperationFailure(RimeSyncStateStore.NATIVE_FAILURE_RUNTIME);
                throw failure;
            }
            stateStore.markGoogleApplied();
            profile = requireProfile();
        }
        if (profile.phase == RimeSyncStateStore.PHASE_GOOGLE_APPLIED) {
            RimeUserDbSnapshot snapshot = loadMergedSnapshot(profile);
            int plannedDeletes = 0;
            for (RimeSyncStateStore.PendingOperation operation : pending) {
                if (operation.rimeAction == RimeSyncPlanner.RimeAction.NONE) continue;
                if (operation.rimeAction == RimeSyncPlanner.RimeAction.DELETE) plannedDeletes++;
                if (!RimeSyncCore.apply(snapshot, new RimeSyncCore.RimeChange(operation.code,
                        operation.phrase, operation.rimeAction, operation.rimeCommitValue))) continue;
                if (operation.rimeAction == RimeSyncPlanner.RimeAction.ADD) rimeAdds++;
                if (operation.rimeAction == RimeSyncPlanner.RimeAction.DELETE) rimeDeletes++;
                if (operation.rimeAction == RimeSyncPlanner.RimeAction.RESURRECT) {
                    rimeResurrections++;
                }
            }
            publish(snapshot, profile.bridgeUserId, plannedDeletes, event);
            profile = requireProfile();
        }
        if (profile.phase != RimeSyncStateStore.PHASE_SNAPSHOT_PUBLISHED) {
            throw new IllegalStateException("Rime synchronization recovery phase is invalid");
        }
        // A recovered journal may predate the compaction. Only a fresh comparison can clear it.
        commit(generation, "");
        return new Result(generation, googleAdds, googleDeletes,
                rimeAdds, rimeDeletes, rimeResurrections, true);
    }

    private Session buildSession(RimeSyncStateStore.Profile profile, boolean retainEntries)
            throws IOException {
        RimeUserDbSnapshot snapshot = loadMergedSnapshot(profile);
        GoogleNativeDictionaryBridge.Snapshot google;
        try {
            google = retainEntries
                    ? GoogleNativeDictionaryBridge.read(context, engineFactory)
                    : GoogleNativeDictionaryBridge.readPresence(context, engineFactory);
        } catch (IOException failure) {
            throw new PreviewStageException(PREVIEW_STAGE_GOOGLE_EXPORT, failure);
        }
        RimeSyncSessionPlan plan;
        try {
            // A read that collapsed below the committed baseline is a read failure, not user
            // deletions: compare both dictionaries from scratch instead of deleting anything.
            boolean collapsed = RimeSyncSessionPlan.isCollapsed(
                    stateStore.presentBaselineCount(), google.totalEntryCount)
                    && DictionaryCompactionGuard.event(context).isEmpty();
            RimeSyncSessionPlan.BaselineLookup baselines = collapsed
                    ? RimeSyncSessionPlan.emptyBaseline() : stateStore.baselineLookup();
            Map<String, RimeSyncCore.CanonicalEntry> rimeEntries = retainEntries
                    ? RimeSyncCore.translationEntries(snapshot)
                    : RimeSyncCore.translationEntriesForPreview(snapshot);
            if (retainEntries) {
                plan = RimeSyncSessionPlan.build(
                        rimeEntries, google, baselines);
            } else {
                plan = RimeSyncSessionPlan.buildPreview(
                        rimeEntries, google, baselines);
            }
        } catch (IOException failure) {
            throw new PreviewStageException(PREVIEW_STAGE_SESSION_PLAN, failure);
        }
        return new Session(snapshot, plan);
    }

    private RimeUserDbSnapshot loadMergedSnapshot(RimeSyncStateStore.Profile profile)
            throws IOException {
        List<RimeSyncSafStore.SnapshotDocument> documents;
        try {
            documents = safStore.listSnapshots();
        } catch (IOException failure) {
            throw new PreviewStageException(PREVIEW_STAGE_SOURCE_LIST, failure);
        }
        boolean hasBridgeSnapshot = false;
        for (RimeSyncSafStore.SnapshotDocument document : documents) {
            if (document.bridgeOwned) hasBridgeSnapshot = true;
        }
        // A missing relocated snapshot must not turn the existing baseline into
        // mass deletions. Retry against files present on the next invocation.
        if (profile.lastSuccess > 0L && !hasBridgeSnapshot) {
            throw new PreviewStageException(PREVIEW_STAGE_BRIDGE_MISSING,
                    new IOException("previously synchronized Bridge snapshot is missing"));
        }
        List<RimeSyncCore.DeviceSnapshot> devices =
                new ArrayList<RimeSyncCore.DeviceSnapshot>();
        for (RimeSyncSafStore.SnapshotDocument document : documents) {
            try {
                devices.add(new RimeSyncCore.DeviceSnapshot(document.deviceDirectoryName,
                        document.bridgeOwned, safStore.readSnapshot(document)));
            } catch (RimeSyncSafStore.SnapshotReadException failure) {
                int stage = PREVIEW_STAGE_SOURCE_CLOSE;
                if (failure.kind == RimeSyncSafStore.SNAPSHOT_READ_OPEN) {
                    stage = PREVIEW_STAGE_SOURCE_OPEN;
                } else if (failure.kind == RimeSyncSafStore.SNAPSHOT_READ_PARSE) {
                    stage = PREVIEW_STAGE_SOURCE_PARSE;
                } else if (failure.kind == RimeSyncSafStore.SNAPSHOT_READ_DATABASE) {
                    stage = PREVIEW_STAGE_SOURCE_DATABASE;
                }
                throw new PreviewStageException(stage, failure);
            } catch (IOException failure) {
                throw new PreviewStageException(PREVIEW_STAGE_SOURCE_CLOSE, failure);
            }
        }
        try {
            return RimeSyncCore.merge(devices, configuration, profile.bridgeUserId);
        } catch (RimeSyncCore.IdentityConflictException failure) {
            throw new PreviewStageException(PREVIEW_STAGE_BRIDGE_IDENTITY, failure);
        } catch (IOException failure) {
            throw new PreviewStageException(PREVIEW_STAGE_RIME_MERGE, failure);
        }
    }

    private long stage(RimeSyncSessionPlan plan) {
        RimeSyncStateStore.Stage stage = stateStore.beginStage();
        boolean finished = false;
        try {
            for (RimeSyncSessionPlan.EntryPlan entry : plan.entries) {
                stage.putBaseline(entry.key, entry.nextHistory,
                        entry.nextGoogleProjection, entry.nextRimeAbsCount);
                if (entry.googleAction != RimeSyncPlanner.GoogleAction.NONE
                        || entry.rimeAction != RimeSyncPlanner.RimeAction.NONE) {
                    stage.putOperation(new RimeSyncStateStore.PendingOperation(
                            entry.code, entry.phrase, entry.googleAction,
                            entry.rimeAction, entry.rimeCommitValue));
                }
            }
            long generation = stage.generation;
            stage.finish();
            finished = true;
            return generation;
        } finally {
            if (!finished) stage.close();
        }
    }

    private static void applyRimeChanges(RimeUserDbSnapshot snapshot,
            List<RimeSyncCore.RimeChange> changes) throws IOException {
        for (RimeSyncCore.RimeChange change : changes) {
            RimeSyncCore.apply(snapshot, change);
        }
    }

    private RimeSyncStateStore.Profile requireProfile() {
        RimeSyncStateStore.Profile profile = stateStore.profile();
        if (profile == null
                || !profile.deviceDirectoryName.equals(configuration.deviceDirectoryName)
                || !profile.snapshotFileName.equals(configuration.snapshotFileName)) {
            throw new IllegalStateException("Rime synchronization profile does not match");
        }
        return profile;
    }

    private static final class Session {
        final RimeUserDbSnapshot snapshot;
        final RimeSyncSessionPlan plan;

        Session(RimeUserDbSnapshot snapshot, RimeSyncSessionPlan plan) {
            this.snapshot = snapshot;
            this.plan = plan;
        }
    }

    public static final class Preview {
        public final int googleAdditionCount;
        public final int googleDeletionCount;
        public final int rimeAdditionCount;
        public final int rimeDeletionCount;
        public final int rimeResurrectionCount;
        public final int projectedGoogleEntryCount;
        public final boolean requiresDeletionConfirmation;
        public final String confirmationToken;

        Preview(RimeSyncSessionPlan plan, String event) {
            googleAdditionCount = plan.googleAdditionCount;
            googleDeletionCount = plan.googleDeletionCount;
            rimeAdditionCount = plan.rimeAdditionCount;
            rimeDeletionCount = plan.rimeDeletionCount;
            rimeResurrectionCount = plan.rimeResurrectionCount;
            projectedGoogleEntryCount = plan.projectedGoogleEntryCount;
            requiresDeletionConfirmation = plan.requiresDeletionConfirmation();
            confirmationToken = plan.reviewToken(event);
        }

        Preview(RimeSyncStateStore.Profile profile,
                List<RimeSyncStateStore.PendingOperation> pending, String event) {
            int ga = 0, gd = 0, ra = 0, rd = 0, rr = 0;
            for (RimeSyncStateStore.PendingOperation op : pending) {
                if (profile.phase == RimeSyncStateStore.PHASE_PLANNED) {
                    if (op.googleAction == RimeSyncPlanner.GoogleAction.ADD) ga++;
                    if (op.googleAction == RimeSyncPlanner.GoogleAction.DELETE) gd++;
                }
                if (op.rimeAction == RimeSyncPlanner.RimeAction.ADD) ra++;
                if (op.rimeAction == RimeSyncPlanner.RimeAction.DELETE) rd++;
                if (op.rimeAction == RimeSyncPlanner.RimeAction.RESURRECT) rr++;
            }
            googleAdditionCount = ga;
            googleDeletionCount = gd;
            rimeAdditionCount = ra;
            rimeDeletionCount = rd;
            rimeResurrectionCount = rr;
            projectedGoogleEntryCount = 0;
            requiresDeletionConfirmation = rd > 0;
            // Pending operations are immutable until this generation commits.
            confirmationToken = RimeSyncSessionPlan.reviewToken(event, rd, "pending:" + profile.bridgeUserId + ":"
                    + profile.generation + ":" + profile.lastSuccess);
        }
    }

    public static final class Result {
        public final long generation;
        public final int googleAdditionCount;
        public final int googleDeletionCount;
        public final int rimeAdditionCount;
        public final int rimeDeletionCount;
        public final int rimeResurrectionCount;
        public final boolean recovered;

        Result(long generation, int googleAdditionCount, int googleDeletionCount,
                int rimeAdditionCount, int rimeDeletionCount,
                int rimeResurrectionCount, boolean recovered) {
            this.generation = generation;
            this.googleAdditionCount = googleAdditionCount;
            this.googleDeletionCount = googleDeletionCount;
            this.rimeAdditionCount = rimeAdditionCount;
            this.rimeDeletionCount = rimeDeletionCount;
            this.rimeResurrectionCount = rimeResurrectionCount;
            this.recovered = recovered;
        }
    }

    public static final class PreviewStageException extends IOException {
        public final int stage;

        public PreviewStageException(int stage, IOException cause) {
            super("Rime synchronization preview failed", cause);
            this.stage = stage;
        }
    }

    public static final class PersistenceStalledException extends IOException {
        public final int missingCount;

        PersistenceStalledException(int missingCount) {
            super("Google user dictionary persistence did not converge");
            this.missingCount = missingCount;
        }
    }

    public static final class PreviewChangedException extends IOException {
        PreviewChangedException() {
            super("Rime synchronization preview changed");
        }
    }

    public static final class DeletionConfirmationException extends IOException {
        public final int googleDeletionCount;
        public final int rimeDeletionCount;

        DeletionConfirmationException(int googleDeletionCount, int rimeDeletionCount) {
            super("Rime synchronization deletion confirmation is required");
            this.googleDeletionCount = googleDeletionCount;
            this.rimeDeletionCount = rimeDeletionCount;
        }
    }
}
