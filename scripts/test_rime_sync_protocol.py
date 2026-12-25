#!/usr/bin/env python3
"""Compile and exercise the Rime snapshot and synchronization protocol APIs."""

from __future__ import annotations

import argparse
import os
from pathlib import Path
import shutil
import subprocess

from rime_sync_build_support import write_stubs

ROOT = Path(__file__).resolve().parents[1]
SOURCE_DIR = ROOT / "patches/java/com/google/android/inputmethod/pinyin/rimesync"
SOURCES = [
    SOURCE_DIR / "RimeUserDbSnapshot.java",
    SOURCE_DIR / "RimeSyncPlanner.java",
    SOURCE_DIR / "RimeSyncConfiguration.java",
    SOURCE_DIR / "RimeSyncCore.java",
    SOURCE_DIR / "RimeAutoSyncPolicy.java",
]
ANDROID_SOURCES = [
    SOURCE_DIR / "RimeSyncStateStore.java",
    SOURCE_DIR / "RimeSyncSafStore.java",
    SOURCE_DIR / "RimeAutoSync.java",
    SOURCE_DIR / "RimeAutoSyncJobService.java",
    SOURCE_DIR / "RimeAutoSyncReceiver.java",
]
NATIVE_BRIDGE_SOURCE = SOURCE_DIR / "GoogleNativeDictionaryBridge.java"
# The bridge parses backup files itself, so the protocol test builds that parser too.
BACKUP_TEXT_SOURCE = SOURCE_DIR.parent / "dictsafety/DictionaryBackupText.java"
SESSION_PLAN_SOURCE = SOURCE_DIR / "RimeSyncSessionPlan.java"
COORDINATOR_SOURCE = SOURCE_DIR / "RimeSyncCoordinator.java"
SETTINGS_SOURCE = SOURCE_DIR / "RimeSyncSettingsCompat.java"
RECOVERY_POLICY_SOURCE = SOURCE_DIR / "RimeSyncRecoveryPolicy.java"

RECOVERY_TEST_SOURCE = r'''
import com.google.android.inputmethod.pinyin.rimesync.RimeSyncRecoveryPolicy;

public final class RimeSyncRecoveryPolicyTest {
  private static void require(boolean condition, String message) {
    if (!condition) throw new AssertionError(message);
  }

  public static void main(String[] args) {
    require(RimeSyncRecoveryPolicy.canResetBaseline(0, false),
        "an idle synchronization can reset its baseline");
    require(RimeSyncRecoveryPolicy.canResetBaseline(0, true),
        "an idle synchronization with stale flags can reset its baseline");
    require(RimeSyncRecoveryPolicy.canResetBaseline(1, true),
        "a planned synchronization with a repeated native failure can be rebuilt");
    require(!RimeSyncRecoveryPolicy.canResetBaseline(1, false),
        "an active or first-failure planned synchronization can still be retried");
    require(!RimeSyncRecoveryPolicy.canResetBaseline(2, true),
        "a partially applied native phase cannot be reset");
    require(!RimeSyncRecoveryPolicy.canResetBaseline(3, true),
        "a published snapshot cannot be reset before commit");
  }
}
'''

TEST_SOURCE = r'''
import android.content.Context;
import com.google.android.apps.inputmethod.libs.hmm.AbstractHmmEngineFactory;
import com.google.android.apps.inputmethod.libs.hmm.MutableDictionaryAccessorInterface;
import com.google.android.apps.inputmethod.libs.hmm.MutableDictionaryAccessorInterface.Entry;
import com.google.android.inputmethod.pinyin.rimesync.GoogleNativeDictionaryBridge;
import com.google.android.inputmethod.pinyin.rimesync.RimeAutoSyncPolicy;
import com.google.android.inputmethod.pinyin.rimesync.RimeSyncConfiguration;
import com.google.android.inputmethod.pinyin.rimesync.RimeSyncCore;
import com.google.android.inputmethod.pinyin.rimesync.RimeSyncPlanner;
import com.google.android.inputmethod.pinyin.rimesync.RimeSyncSessionPlan;
import com.google.android.inputmethod.pinyin.rimesync.RimeUserDbSnapshot;
import java.io.StringReader;
import java.io.StringWriter;
import java.util.ArrayList;
import java.util.Arrays;
import java.util.List;
import java.util.Map;

public final class RimeUserDbSnapshotTest {
  private static RimeUserDbSnapshot read(String body) throws Exception {
    return RimeUserDbSnapshot.read(new StringReader(body));
  }

  private static void require(boolean condition, String message) {
    if (!condition) throw new AssertionError(message);
  }

  private static java.util.Set<String> valuesOf(FakeFactory factory) {
    java.util.Set<String> values = new java.util.HashSet<String>();
    for (Entry entry : factory.dictionary.durable) values.add(entry.value);
    return values;
  }

  private static java.util.Set<String> setOf(String... values) {
    return new java.util.HashSet<String>(java.util.Arrays.asList(values));
  }

  private static byte[] utf16Backup(String text) throws Exception {
    java.io.ByteArrayOutputStream out = new java.io.ByteArrayOutputStream();
    out.write(new byte[] {(byte) 0xFF, (byte) 0xFE});
    out.write(text.getBytes("UTF-16LE"));
    return out.toByteArray();
  }

  private static MutableDictionaryAccessorInterface.Entry nativeEntry(
      String[] tokens, String phrase, int count) {
    int[] languageIds = new int[tokens.length];
    Arrays.fill(languageIds, 16);
    return new MutableDictionaryAccessorInterface.Entry(
        tokens, languageIds, phrase, count, false, true, 0);
  }

  private static final class FakeContext extends Context {
    private final java.io.File dir;

    FakeContext() throws java.io.IOException {
      dir = java.nio.file.Files.createTempDirectory("dict-sample").toFile();
    }

    @Override public java.io.File getFileStreamPath(String name) {
      return new java.io.File(dir, name);
    }
  }

  private static final class FakeFactory extends AbstractHmmEngineFactory {
    final FakeDictionary dictionary;
    int notifications;

    FakeFactory(List<MutableDictionaryAccessorInterface.Entry> entries, int reportedCount) {
      dictionary = new FakeDictionary(entries, reportedCount);
    }

    @Override public MutableDictionaryAccessorInterface createMutableDictionaryAccessor(
        MutableDictionaryType type) {
      return dictionary;
    }

    @Override public void refreshMutableDictionaryData(MutableDictionaryType type) {
      dictionary.loaded = new ArrayList<Entry>(dictionary.durable);
      notifications++;
    }
  }

  private static final class FakeDictionary implements MutableDictionaryAccessorInterface {
    List<Entry> durable;
    List<Entry> loaded;
    List<Entry> staged;
    final int reportedCount;
    boolean failInsert;
    boolean failRemove;
    String failRemoveValue;
    final java.util.Set<String> incompatibleValues = new java.util.HashSet<String>();
    int insertAttempts;
    boolean dropLastOnPersist;
    boolean persisted;
    int weightDelta;

    FakeDictionary(List<Entry> entries, int reportedCount) {
      durable = new ArrayList<Entry>(entries);
      loaded = new ArrayList<Entry>(entries);
      this.reportedCount = reportedCount;
    }

    @Override public boolean duplicateDictionary() {
      staged = new ArrayList<Entry>(loaded);
      persisted = false;
      return true;
    }

    @Override public boolean clear() {
      staged.clear();
      return true;
    }

    @Override public Entry[] exportAllEntries() {
      List<Entry> source = staged == null ? loaded : staged;
      return source.toArray(new Entry[source.size()]);
    }

    @Override public int getDictionaryCount() {
      return Math.max(reportedCount, exportAllEntries().length);
    }

    @Override public int getDictionarySize() {
      return getDictionaryCount();
    }

    @Override public boolean compact(int target) {
      return true;
    }

    private static boolean matches(Entry entry, String[] tokens, int[] languageIds,
        String value) {
      return entry != null && value.equals(entry.value)
          && Arrays.equals(tokens, entry.tokens)
          && Arrays.equals(languageIds, entry.languageIds);
    }

    @Override public boolean insertOrUpdate(String[] tokens, int[] languageIds, String value,
        int count, boolean isModified, boolean isNormalizedToken) {
      insertAttempts++;
      if (count <= 0 || failInsert || incompatibleValues.contains(value)) return false;
      List<Entry> source = staged == null ? loaded : staged;
      Entry replacement = new Entry(tokens, languageIds, value, count,
          isModified, isNormalizedToken, 0);
      for (int index = 0; index < source.size(); index++) {
        if (matches(source.get(index), tokens, languageIds, value)) {
          source.set(index, replacement);
          return true;
        }
      }
      source.add(replacement);
      return true;
    }

    @Override public boolean remove(String[] tokens, int[] languageIds, String value) {
      if (failRemove || value.equals(failRemoveValue)) return false;
      List<Entry> source = staged == null ? loaded : staged;
      for (int index = 0; index < source.size(); index++) {
        Entry entry = source.get(index);
        if (!matches(entry, tokens, languageIds, value)) continue;
        source.set(index, new Entry(entry.tokens, entry.languageIds, entry.value, 0,
            entry.isModified, entry.isNormalizedToken, entry.tokenExpansionType));
        return true;
      }
      return false;
    }

    @Override public boolean persist(String path) {
      // A dictionary that was never prepared still has to be writable: creating one on a
      // fresh install persists the empty view the accessor loaded.
      durable = new ArrayList<Entry>(staged == null ? loaded : staged);
      if (weightDelta != 0) {
        List<Entry> rewritten = new ArrayList<Entry>(durable.size());
        for (Entry entry : durable) {
          rewritten.add(new Entry(entry.tokens, entry.languageIds, entry.value,
              entry.count + weightDelta, entry.isModified, entry.isNormalizedToken,
              entry.tokenExpansionType));
        }
        durable = rewritten;
      }
      if (dropLastOnPersist && !durable.isEmpty()) {
        durable.remove(durable.size() - 1);
      }
      persisted = true;
      return true;
    }

    @Override public void close() {
      staged = null;
    }
  }

  public static void main(String[] args) throws Exception {
    String own = "# Rime user dictionary\n"
        + "#@/db_name\tpinyin_simp\n"
        + "#@/db_type\tuserdb\n"
        + "#@/rime_version\t1.0\n"
        + "#@/tick\t100\n"
        + "#@/user_id\tbridge\n"
        + "ce shi\tsample-alpha\tc=8 d=4.0 t=80\n"
        + "ping ju\tsample-beta\tc=5 d=2.0 t=100\n";
    String peer = "# Rime user dictionary\n"
        + "#@/db_name\tpinyin_simp\n"
        + "#@/db_type\tuserdb\n"
        + "#@/rime_version\t1.0\n"
        + "#@/tick\t120\n"
        + "#@/user_id\tpeer\n"
        + "ce shi \tsample-alpha\tc=7 d=6.0 t=120\n"
        + "ping ju \tsample-beta\tc=-5 d=1.0 t=120\n"
        + "xin ci \tsample-gamma\tc=3 d=1.5 t=120\n";

    RimeUserDbSnapshot merged = read(own);
    require(merged.entries().containsKey("ce shi \tsample-alpha"),
        "parser must normalize the trailing code separator");
    merged.mergeFrom(read(peer), true);

    RimeUserDbSnapshot.Entry alpha = merged.entries().get("ce shi \tsample-alpha");
    require(alpha.commits == 8, "larger absolute commit count must win");
    require(Math.abs(alpha.dee - 6.0) < 0.0000001,
        "dynamic strength must decay on each source timeline and keep the maximum");
    require(alpha.tick == 120, "merged entries must advance to the maximum tick");

    RimeUserDbSnapshot.Entry beta = merged.entries().get("ping ju \tsample-beta");
    require(beta.commits == -5, "a tombstone must win an equal-magnitude tie");
    require(merged.entries().get("xin ci \tsample-gamma").commits == 3,
        "a peer-only phrase must be added");

    StringWriter output = new StringWriter();
    merged.write(output);
    RimeUserDbSnapshot roundTrip = read(output.toString());
    require(roundTrip.tick() == 120, "writer must preserve the merged tick");
    require(roundTrip.entries().size() == 3, "writer must preserve every merged entry");
    require(roundTrip.entries().get("ping ju \tsample-beta").commits == -5,
        "writer must preserve tombstones");

    RimeSyncConfiguration configuration = new RimeSyncConfiguration(
        "bridge-device", "pinyin_simp.userdb.txt");
    String recoverableBridge = own
        .replace("#@/rime_version\t1.0", "#@/rime_version\tgoogle-pinyin-bridge")
        .replace("#@/user_id\tbridge",
            "#@/user_id\t123e4567-e89b-12d3-a456-426614174000");
    require("123e4567-e89b-12d3-a456-426614174000".equals(
            RimeSyncCore.recoverBridgeUserId(read(recoverableBridge))),
        "a new Profile must recover the stable identity from its existing Bridge snapshot");
    boolean foreignBridgeRejected = false;
    try {
      RimeSyncCore.recoverBridgeUserId(read(own));
    } catch (java.io.IOException expected) {
      foreignBridgeRejected = true;
    }
    require(foreignBridgeRejected,
        "a snapshot without the Google Pinyin Bridge marker must not supply Profile identity");
    boolean malformedBridgeIdentityRejected = false;
    try {
      RimeSyncCore.recoverBridgeUserId(read(recoverableBridge.replace(
          "123e4567-e89b-12d3-a456-426614174000", "not-a-uuid")));
    } catch (java.io.IOException expected) {
      malformedBridgeIdentityRejected = true;
    }
    require(malformedBridgeIdentityRejected,
        "a malformed Bridge identity must not be adopted after local state loss");

    RimeUserDbSnapshot bridgeMerged = RimeSyncCore.merge(Arrays.asList(
        new RimeSyncCore.DeviceSnapshot("Bridge-Device", true, read(own)),
        new RimeSyncCore.DeviceSnapshot("Peer-Device", false, read(peer))),
        configuration, "bridge");
    require(bridgeMerged.tick() == 120 && bridgeMerged.entries().size() == 3,
        "Bridge must merge its own state with every peer snapshot");
    RimeUserDbSnapshot previewSnapshot = RimeSyncCore.merge(Arrays.asList(
        new RimeSyncCore.DeviceSnapshot("Peer-Device", false, read(peer))),
        configuration, "bridge");
    java.lang.reflect.Method previewTranslation = RimeSyncCore.class.getDeclaredMethod(
        "translationEntriesForPreview", RimeUserDbSnapshot.class);
    previewTranslation.setAccessible(true);
    Map<String, RimeSyncCore.CanonicalEntry> previewEntries =
        (Map<String, RimeSyncCore.CanonicalEntry>) previewTranslation.invoke(
            null, previewSnapshot);
    require(previewSnapshot.entries().isEmpty() && previewEntries.size() == 3
            && previewEntries.get("xin ci\tsample-gamma").commits == 3,
        "preview translation must consume its temporary snapshot and retain commit state");
    bridgeMerged.put(new RimeUserDbSnapshot.Entry("dan", "X", 100, 9.0, 120));
    require(RimeSyncCore.translationEntries(bridgeMerged).size() == 3,
        "single-code-point entries must remain in the full snapshot but leave translation");
    RimeUserDbSnapshot.Entry external = bridgeMerged.entries().get("xin ci \tsample-gamma");
    RimeSyncCore.apply(bridgeMerged, new RimeSyncCore.RimeChange(
        "xin ci", "sample-gamma", RimeSyncPlanner.RimeAction.ADD, 0));
    require(bridgeMerged.entries().get("xin ci \tsample-gamma") == external,
        "replaying ADD must preserve external learning");
    RimeSyncCore.apply(bridgeMerged, new RimeSyncCore.RimeChange(
        "xin ci", "sample-gamma", RimeSyncPlanner.RimeAction.DELETE, -4));
    require(bridgeMerged.entries().get("xin ci \tsample-gamma").commits == -4,
        "Rime changes must update the Bridge full snapshot");

    RimeUserDbSnapshot newer = new RimeUserDbSnapshot();
    newer.put(new RimeUserDbSnapshot.Entry("xin ci", "sample-gamma", 5, 2.0, 121));
    require(!RimeSyncCore.apply(newer, new RimeSyncCore.RimeChange(
        "xin ci", "sample-gamma", RimeSyncPlanner.RimeAction.DELETE, -4)),
        "skipped stale deletions must not count as applied");
    require(newer.entries().get("xin ci \tsample-gamma").commits == 5,
        "a stale pending deletion must preserve newer Rime learning");

    RimeSyncPlanner.Plan initialRimeWord = RimeSyncPlanner.plan(
        RimeSyncPlanner.History.UNKNOWN, RimeSyncPlanner.GoogleProjection.SUPPORTED, false,
        RimeSyncPlanner.RimeState.PRESENT, 12);
    require(initialRimeWord.googleAction == RimeSyncPlanner.GoogleAction.ADD,
        "an initial Rime-only phrase must be added to Google");

    RimeSyncPlanner.Plan initialGoogleWord = RimeSyncPlanner.plan(
        RimeSyncPlanner.History.UNKNOWN, RimeSyncPlanner.GoogleProjection.SUPPORTED, true,
        RimeSyncPlanner.RimeState.ABSENT, 0);
    require(initialGoogleWord.rimeAction == RimeSyncPlanner.RimeAction.ADD,
        "an initial Google-only phrase must be added to Rime");

    RimeSyncPlanner.Plan rimeDeletion = RimeSyncPlanner.plan(
        RimeSyncPlanner.History.PRESENT, RimeSyncPlanner.GoogleProjection.SUPPORTED, true,
        RimeSyncPlanner.RimeState.TOMBSTONE, -8);
    require(rimeDeletion.googleAction == RimeSyncPlanner.GoogleAction.DELETE,
        "a Rime tombstone must delete a previously synchronized Google phrase");

    RimeSyncPlanner.Plan googleDeletion = RimeSyncPlanner.plan(
        RimeSyncPlanner.History.PRESENT, RimeSyncPlanner.GoogleProjection.SUPPORTED, false,
        RimeSyncPlanner.RimeState.PRESENT, 8);
    require(googleDeletion.rimeAction == RimeSyncPlanner.RimeAction.DELETE
            && googleDeletion.rimeCommitValue == -9,
        "a Google deletion must create a dominating Rime tombstone");

    RimeSyncPlanner.Plan googleResurrection = RimeSyncPlanner.plan(
        RimeSyncPlanner.History.DELETED, RimeSyncPlanner.GoogleProjection.SUPPORTED, true,
        RimeSyncPlanner.RimeState.TOMBSTONE, -9);
    require(googleResurrection.rimeAction == RimeSyncPlanner.RimeAction.RESURRECT
            && googleResurrection.rimeCommitValue == 10,
        "a later Google addition must dominate and resurrect a Rime tombstone");

    RimeSyncPlanner.Plan rimeResurrection = RimeSyncPlanner.plan(
        RimeSyncPlanner.History.DELETED, RimeSyncPlanner.GoogleProjection.SUPPORTED, false,
        RimeSyncPlanner.RimeState.PRESENT, 10);
    require(rimeResurrection.googleAction == RimeSyncPlanner.GoogleAction.ADD,
        "a later Rime addition must restore the phrase to Google");

    RimeSyncPlanner.Plan rimeOnlyPresent = RimeSyncPlanner.plan(
        RimeSyncPlanner.History.PRESENT, RimeSyncPlanner.GoogleProjection.RIME_ONLY,
        false, RimeSyncPlanner.RimeState.PRESENT, 10);
    require(rimeOnlyPresent.googleAction == RimeSyncPlanner.GoogleAction.NONE
            && rimeOnlyPresent.nextGoogleProjection
                == RimeSyncPlanner.GoogleProjection.RIME_ONLY,
        "a Rime-only phrase must remain available without repeated Google insertion");
    RimeSyncPlanner.Plan rimeOnlyNowInGoogle = RimeSyncPlanner.plan(
        RimeSyncPlanner.History.PRESENT, RimeSyncPlanner.GoogleProjection.RIME_ONLY,
        true, RimeSyncPlanner.RimeState.PRESENT, 10);
    require(rimeOnlyNowInGoogle.nextGoogleProjection
            == RimeSyncPlanner.GoogleProjection.SUPPORTED,
        "a Rime-only phrase found in Google must return to ordinary synchronization");
    RimeSyncPlanner.Plan deletedRimeOnly = RimeSyncPlanner.plan(
        RimeSyncPlanner.History.PRESENT, RimeSyncPlanner.GoogleProjection.RIME_ONLY,
        false, RimeSyncPlanner.RimeState.TOMBSTONE, 10);
    require(deletedRimeOnly.nextHistory == RimeSyncPlanner.History.DELETED
            && deletedRimeOnly.nextGoogleProjection
                == RimeSyncPlanner.GoogleProjection.SUPPORTED,
        "deleting a Rime-only phrase must allow a later explicit addition to retry Google");

    require(java.util.Arrays.equals(RimeAutoSyncPolicy.intervalOptions(24),
            new int[]{6, 12, 24, 48, 72, 168}),
        "automatic sync offers the agreed list of intervals");
    require(java.util.Arrays.equals(RimeAutoSyncPolicy.intervalOptions(39),
            new int[]{6, 12, 24, 39, 48, 72, 168}),
        "the observed slider interval stays selected until the user changes it");
    require(RimeAutoSyncPolicy.DEFAULT_HOURS == 24
            && RimeAutoSyncPolicy.MIN_HOURS == 6 && RimeAutoSyncPolicy.MAX_HOURS == 168,
        "automatic sync starts with the user-approved interval and adjustment range");
    require(RimeAutoSyncPolicy.intervalMillis(6) == 21600000L
            && RimeAutoSyncPolicy.intervalMillis(24) == 86400000L
            && RimeAutoSyncPolicy.intervalMillis(168) == 604800000L,
        "choosing hours supplies the corresponding system scheduling interval");
    for (int outside : new int[]{5, 169}) {
      boolean refused = false;
      try { RimeAutoSyncPolicy.intervalMillis(outside); }
      catch (IllegalArgumentException expected) { refused = true; }
      require(refused, "interval input stays inside the agreed 6-hour to 7-day range");
    }

    RimeSyncConfiguration validatedConfiguration = new RimeSyncConfiguration(
        "pixel_10_pro", "pinyin_simp.userdb.txt");
    require("pinyin_simp".equals(validatedConfiguration.databaseName),
        "a Weasel snapshot uses the dictionary name without .userdb.txt");
    RimeUserDbSnapshot standardPeer = read(peer);
    RimeSyncCore.normalizeSnapshotDatabase(standardPeer, validatedConfiguration, false);
    require("pinyin_simp".equals(standardPeer.dbName()),
        "a standard Weasel snapshot is accepted unchanged");
    RimeUserDbSnapshot legacyBridge = read(own);
    legacyBridge.putMetadata("db_name", "pinyin_simp.userdb");
    legacyBridge.putMetadata("rime_version", "google-pinyin-bridge");
    legacyBridge.putMetadata("user_id", "11111111-2222-3333-4444-555555555555");
    // librime 1.13.1 UserDbHelper::GetDbName removes .userdb and its suffix.
    for (String storedName : Arrays.asList("pinyin_simp.userdb", "pinyin_simp.userdb.kct")) {
      RimeUserDbSnapshot suffixedPeer = read(peer);
      suffixedPeer.putMetadata("db_name", storedName);
      RimeSyncCore.normalizeSnapshotDatabase(suffixedPeer, validatedConfiguration, false);
      require("pinyin_simp".equals(suffixedPeer.dbName())
              && suffixedPeer.entries().size() == 3 && suffixedPeer.tick() == 120,
          "a Rime peer with a storage suffix previews the same dictionary and entries");
    }
    RimeUserDbSnapshot otherDatabase = read(peer);
    otherDatabase.putMetadata("db_name", "other.userdb");
    boolean otherDatabaseRejected = false;
    try {
      RimeSyncCore.normalizeSnapshotDatabase(otherDatabase, validatedConfiguration, false);
    } catch (java.io.IOException expected) {
      otherDatabaseRejected = true;
    }
    require(otherDatabaseRejected,
        "a different dictionary name cannot enter the configured dictionary");
    RimeSyncCore.normalizeSnapshotDatabase(legacyBridge, validatedConfiguration, true);
    require("pinyin_simp".equals(legacyBridge.dbName())
            && "11111111-2222-3333-4444-555555555555".equals(
                RimeSyncCore.recoverBridgeUserId(legacyBridge))
            && legacyBridge.entries().size() == 2 && legacyBridge.tick() == 100,
        "the old Bridge name migrates while identity, entries, and tick survive");
    RimeUserDbSnapshot ordinaryLegacy = read(own);
    ordinaryLegacy.putMetadata("db_name", "pinyin_simp.userdb");
    boolean unmarkedRejected = false;
    try {
      RimeSyncCore.normalizeSnapshotDatabase(ordinaryLegacy, validatedConfiguration, true);
    } catch (java.io.IOException expected) {
      unmarkedRejected = true;
    }
    require(unmarkedRejected,
        "an unmarked snapshot in the Bridge directory is not migrated");
    require("pixel_10_pro".equals(
            RimeSyncConfiguration.defaultDeviceName("Pixel 10 Pro")),
        "the default device name must normalize the Android model");
    require(RimeSyncConfiguration.isValidDeviceName("pixel_10-pro")
            && !RimeSyncConfiguration.isValidDeviceName("Pixel 10 Pro")
            && !RimeSyncConfiguration.isValidDeviceName("pixel.10"),
        "device names must use only lowercase letters, numbers, underscores, and hyphens");
    boolean unsafeRejected = false;
    try {
      new RimeSyncConfiguration("../peer", "pinyin_simp.userdb.txt");
    } catch (IllegalArgumentException expected) {
      unsafeRejected = true;
    }
    require(unsafeRejected, "a device directory must not escape the selected SAF root");

    List<MutableDictionaryAccessorInterface.Entry> nativeEntries =
        new ArrayList<MutableDictionaryAccessorInterface.Entry>();
    nativeEntries.add(nativeEntry(new String[] {"ce", "shi"}, "sample-delta", 9));
    nativeEntries.add(nativeEntry(new String[] {"dan"}, "X", 100));
    FakeFactory nativeFactory = new FakeFactory(nativeEntries, nativeEntries.size());
    GoogleNativeDictionaryBridge.Snapshot nativeSnapshot =
        GoogleNativeDictionaryBridge.read(new FakeContext(), nativeFactory);
    require(nativeSnapshot.totalEntryCount == 2 && nativeSnapshot.entries.size() == 1,
        "native export must count every entry while translating only multi-character pinyin");
    require(nativeSnapshot.entries.containsKey("ce shi\tsample-delta"),
        "native tokens and phrase must use the shared canonical key");

    List<GoogleNativeDictionaryBridge.Change> nativeChanges = Arrays.asList(
        new GoogleNativeDictionaryBridge.Change("ce shi", "sample-delta",
            RimeSyncPlanner.GoogleAction.DELETE),
        new GoogleNativeDictionaryBridge.Change("xin ci", "sample-epsilon",
            RimeSyncPlanner.GoogleAction.ADD));
    GoogleNativeDictionaryBridge.Result nativeResult = GoogleNativeDictionaryBridge.apply(
        new FakeContext(), nativeFactory, nativeChanges);
    require(nativeResult.addedCount == 1 && nativeResult.deletedCount == 1
            && nativeResult.totalEntryCount == 3
            && nativeResult.persisted && nativeFactory.notifications == 1,
        "native changes must persist once and refresh the engine once");
    require(nativeFactory.dictionary.durable.size() == 3,
        "native deletion must keep a tombstone and preserve unrelated and untranslatable entries");
    Entry deletedTombstone = null;
    for (Entry entry : nativeFactory.dictionary.durable) {
      if ("sample-delta".equals(entry.value)) deletedTombstone = entry;
    }
    require(deletedTombstone != null && deletedTombstone.count == 0,
        "native deletion must leave the target as a zero-weight tombstone");
    GoogleNativeDictionaryBridge.Result recoveredNative =
        GoogleNativeDictionaryBridge.recover(new FakeContext(), nativeFactory, nativeChanges);
    require(!recoveredNative.persisted && nativeFactory.notifications == 1,
        "native recovery must accept already-applied operations without rewriting the dictionary");
    Entry inserted = null;
    for (Entry entry : nativeFactory.dictionary.durable) {
      if ("sample-epsilon".equals(entry.value)) inserted = entry;
    }
    require(inserted != null && inserted.count == 1 && Arrays.equals(inserted.tokens,
            new String[] {"xin", "ci"}),
        "Rime words must enter Google with count one and normalized pinyin tokens");

    List<Entry> tombstoneRows = new ArrayList<Entry>();
    tombstoneRows.add(nativeEntry(new String[] {"ce", "shi"}, "sample-iota", 5));
    tombstoneRows.add(nativeEntry(new String[] {"dan"}, "X", 100));
    tombstoneRows.add(nativeEntry(new String[] {"ma", "ma"}, "sample-kappa", 0));
    FakeFactory tombstoneFactory = new FakeFactory(tombstoneRows, 3);
    GoogleNativeDictionaryBridge.Result tombstoneResult = GoogleNativeDictionaryBridge.apply(
        new FakeContext(), tombstoneFactory, Arrays.asList(
            new GoogleNativeDictionaryBridge.Change("ce shi", "sample-iota",
                RimeSyncPlanner.GoogleAction.DELETE),
            new GoogleNativeDictionaryBridge.Change("ma ma", "sample-kappa",
                RimeSyncPlanner.GoogleAction.ADD, 4)));
    require(tombstoneResult.persisted && tombstoneResult.deletedCount == 1
            && tombstoneResult.addedCount == 1 && tombstoneResult.totalEntryCount == 3
            && tombstoneFactory.dictionary.durable.size() == 3,
        "native tombstone deletion and revival must keep the original record count");
    for (Entry entry : tombstoneFactory.dictionary.durable) {
      if ("sample-iota".equals(entry.value)) {
        require(entry.count == 0, "the deleted entry must remain a tombstone");
      }
      if ("sample-kappa".equals(entry.value)) {
        require(entry.count == 4, "an existing tombstone must revive with the requested weight");
      }
    }

    List<Entry> rejectedTombstoneRows = new ArrayList<Entry>();
    rejectedTombstoneRows.add(nativeEntry(new String[] {"ce", "shi"}, "sample-lambda", 5));
    FakeFactory rejectedTombstoneFactory = new FakeFactory(rejectedTombstoneRows, 1);
    rejectedTombstoneFactory.dictionary.failRemove = true;
    GoogleNativeDictionaryBridge.NativeOperationException removeFailure = null;
    try {
      GoogleNativeDictionaryBridge.apply(new FakeContext(), rejectedTombstoneFactory,
          Arrays.asList(new GoogleNativeDictionaryBridge.Change(
              "ce shi", "sample-lambda", RimeSyncPlanner.GoogleAction.DELETE)));
    } catch (GoogleNativeDictionaryBridge.NativeOperationException expected) {
      removeFailure = expected;
    }
    require(removeFailure != null
            && removeFailure.failureKind == GoogleNativeDictionaryBridge.FAILURE_REBUILD
            && !rejectedTombstoneFactory.dictionary.persisted
            && rejectedTombstoneFactory.notifications == 0
            && rejectedTombstoneFactory.dictionary.durable.get(0).count == 5,
        "a failed native removal must abort without persistence or refresh");

    List<Entry> partialRows = new ArrayList<Entry>();
    partialRows.add(nativeEntry(new String[] {"ce", "shi"}, "sample-partial-a", 5));
    partialRows.add(nativeEntry(new String[] {"xin", "ci"}, "sample-partial-b", 7));
    FakeFactory partialFactory = new FakeFactory(partialRows, 2);
    partialFactory.dictionary.failRemoveValue = "sample-partial-b";
    GoogleNativeDictionaryBridge.NativeOperationException partialFailure = null;
    try {
      GoogleNativeDictionaryBridge.apply(new FakeContext(), partialFactory, Arrays.asList(
          new GoogleNativeDictionaryBridge.Change("ce shi", "sample-partial-a",
              RimeSyncPlanner.GoogleAction.DELETE),
          new GoogleNativeDictionaryBridge.Change("xin ci", "sample-partial-b",
              RimeSyncPlanner.GoogleAction.DELETE)));
    } catch (GoogleNativeDictionaryBridge.NativeOperationException expected) {
      partialFailure = expected;
    }
    require(partialFailure != null
            && partialFailure.failureKind == GoogleNativeDictionaryBridge.FAILURE_REBUILD
            && !partialFactory.dictionary.persisted
            && partialFactory.notifications == 0
            && partialFactory.dictionary.durable.size() == 2
            && partialFactory.dictionary.durable.get(0).count == 5
            && partialFactory.dictionary.durable.get(1).count == 7,
        "a partially completed deletion batch must discard every staged tombstone");

    List<Entry> combinedRows = new ArrayList<Entry>();
    combinedRows.add(nativeEntry(new String[] {"ce", "shi"}, "sample-combined-delete", 5));
    combinedRows.add(nativeEntry(new String[] {"ma", "ma"}, "sample-combined-revive", 0));
    combinedRows.add(nativeEntry(new String[] {"dan"}, "X", 100));
    FakeFactory combinedFactory = new FakeFactory(combinedRows, 3);
    combinedFactory.dictionary.incompatibleValues.add("sample-combined-zeta");
    combinedFactory.dictionary.incompatibleValues.add("sample-combined-theta");
    List<GoogleNativeDictionaryBridge.Change> combinedChanges = Arrays.asList(
        new GoogleNativeDictionaryBridge.Change("ce shi", "sample-combined-delete",
            RimeSyncPlanner.GoogleAction.DELETE),
        new GoogleNativeDictionaryBridge.Change("ma ma", "sample-combined-revive",
            RimeSyncPlanner.GoogleAction.ADD, 4),
        new GoogleNativeDictionaryBridge.Change("xin ci", "sample-combined-supported",
            RimeSyncPlanner.GoogleAction.ADD),
        new GoogleNativeDictionaryBridge.Change("shi bai", "sample-combined-zeta",
            RimeSyncPlanner.GoogleAction.ADD),
        new GoogleNativeDictionaryBridge.Change("ju jue", "sample-combined-theta",
            RimeSyncPlanner.GoogleAction.ADD));
    GoogleNativeDictionaryBridge.RejectedEntriesException combinedRejected = null;
    try {
      GoogleNativeDictionaryBridge.apply(
          new FakeContext(), combinedFactory, combinedChanges);
    } catch (GoogleNativeDictionaryBridge.RejectedEntriesException expected) {
      combinedRejected = expected;
    }
    require(combinedRejected != null && combinedRejected.rejectedCount == 2
            && !combinedFactory.dictionary.persisted,
        "combined native changes must stop for every rejected addition before persistence");
    GoogleNativeDictionaryBridge.Result combinedResult =
        GoogleNativeDictionaryBridge.recoverKeepingRejected(
            new FakeContext(), combinedFactory, combinedChanges, combinedRejected);
    require(combinedResult.persisted && combinedResult.addedCount == 2
            && combinedResult.deletedCount == 1 && combinedResult.totalEntryCount == 4
            && combinedFactory.dictionary.durable.size() == 4
            && combinedFactory.notifications == 1,
        "combined delete, revival, supported addition, and skipped rejections must commit once");
    Entry combinedDeleted = null;
    Entry combinedRevived = null;
    Entry combinedSupported = null;
    Entry combinedOpaque = null;
    for (Entry entry : combinedFactory.dictionary.durable) {
      if ("sample-combined-delete".equals(entry.value)) combinedDeleted = entry;
      if ("sample-combined-revive".equals(entry.value)) combinedRevived = entry;
      if ("sample-combined-supported".equals(entry.value)) combinedSupported = entry;
      if ("X".equals(entry.value)) combinedOpaque = entry;
    }
    require(combinedDeleted != null && combinedDeleted.count == 0
            && combinedRevived != null && combinedRevived.count == 4
            && combinedSupported != null && combinedSupported.count == 1
            && combinedOpaque != null && combinedOpaque.count == 100,
        "combined native changes must preserve tombstones, revivals, additions, and opaque rows");
    require(!valuesOf(combinedFactory).contains("sample-combined-zeta")
            && !valuesOf(combinedFactory).contains("sample-combined-theta"),
        "verified rejected additions must remain outside the native dictionary");

    FakeFactory failingFactory = new FakeFactory(nativeFactory.dictionary.durable, 3);
    failingFactory.dictionary.failInsert = true;
    List<GoogleNativeDictionaryBridge.Change> rejectedChanges = Arrays.asList(
        new GoogleNativeDictionaryBridge.Change(
            "shi bai", "sample-zeta", RimeSyncPlanner.GoogleAction.ADD),
        new GoogleNativeDictionaryBridge.Change(
            "ju jue", "sample-theta", RimeSyncPlanner.GoogleAction.ADD));
    GoogleNativeDictionaryBridge.RejectedEntriesException rejectedEntries = null;
    try {
      GoogleNativeDictionaryBridge.apply(
          new FakeContext(), failingFactory, rejectedChanges);
    } catch (GoogleNativeDictionaryBridge.RejectedEntriesException expected) {
      rejectedEntries = expected;
    }
    require(rejectedEntries != null && rejectedEntries.rejectedCount == 2
            && failingFactory.dictionary.insertAttempts == 2
            && !failingFactory.dictionary.persisted
            && failingFactory.dictionary.durable.size() == 3
            && failingFactory.notifications == 0,
        "rejected native entries must all be counted without persistence or refresh");
    boolean controlFailureStopped = false;
    try {
      GoogleNativeDictionaryBridge.recoverKeepingRejected(
          new FakeContext(), failingFactory, rejectedChanges, rejectedEntries);
    } catch (GoogleNativeDictionaryBridge.NativeOperationException expected) {
      controlFailureStopped = true;
    }
    require(controlFailureStopped && failingFactory.dictionary.durable.size() == 3,
        "global native failure must not become a compatibility exclusion");
    failingFactory.dictionary.failInsert = false;
    boolean contextDependentFailureStopped = false;
    try {
      GoogleNativeDictionaryBridge.recoverKeepingRejected(
          new FakeContext(), failingFactory, rejectedChanges, rejectedEntries);
    } catch (GoogleNativeDictionaryBridge.NativeOperationException expected) {
      contextDependentFailureStopped = true;
    }
    require(contextDependentFailureStopped && failingFactory.dictionary.durable.size() == 3,
        "an entry accepted in an empty copy must not be excluded as incompatible");
    failingFactory.dictionary.incompatibleValues.add("sample-zeta");
    failingFactory.dictionary.incompatibleValues.add("sample-theta");
    GoogleNativeDictionaryBridge.Result keptInRime =
        GoogleNativeDictionaryBridge.recoverKeepingRejected(
            new FakeContext(), failingFactory, rejectedChanges, rejectedEntries);
    require(!keptInRime.persisted && failingFactory.dictionary.durable.size() == 3
            && failingFactory.notifications == 0,
        "verified Rime-only entries must be skipped without changing the Google dictionary");

    FakeFactory lossyFactory = new FakeFactory(nativeFactory.dictionary.durable, 2);
    lossyFactory.dictionary.dropLastOnPersist = true;
    GoogleNativeDictionaryBridge.PersistenceVerificationException lossyFailure = null;
    try {
      GoogleNativeDictionaryBridge.apply(new FakeContext(), lossyFactory,
          Arrays.asList(new GoogleNativeDictionaryBridge.Change(
              "chi jiu", "sample-persistence", RimeSyncPlanner.GoogleAction.ADD)));
    } catch (GoogleNativeDictionaryBridge.PersistenceVerificationException expected) {
      lossyFailure = expected;
    }
    require(lossyFailure != null && lossyFactory.notifications == 1
            && lossyFailure.expectedNativeCount == 4
            && lossyFailure.actualNativeCount == 3
            && lossyFailure.missingCount == 1
            && lossyFailure.unexpectedCount == 0,
        "a silent Native loss must report privacy-safe counts without committing the baseline");

    FakeFactory weightedFactory = new FakeFactory(nativeFactory.dictionary.durable, 500000);
    int recordsBefore = weightedFactory.dictionary.durable.size();
    GoogleNativeDictionaryBridge.Result weightedResult = GoogleNativeDictionaryBridge.apply(
        new FakeContext(), weightedFactory,
        Arrays.asList(new GoogleNativeDictionaryBridge.Change(
            "quan zhong", "sample-weighted", RimeSyncPlanner.GoogleAction.ADD)));
    require(weightedResult.persisted
            && weightedFactory.dictionary.durable.size() == recordsBefore + 1,
        "entry weight sums must not trigger the distinct-record capacity limit");

    // Opaque rows stand for records outside the canonical multi-character projection.
    List<MutableDictionaryAccessorInterface.Entry> capacityRows =
        java.util.Collections.nCopies(500000, nativeEntry(new String[] {"dan"}, "单", 1));
    FakeFactory fullFactory = new FakeFactory(capacityRows, 500000);
    boolean capacityRejected = false;
    try {
      GoogleNativeDictionaryBridge.apply(new FakeContext(), fullFactory,
          Arrays.asList(new GoogleNativeDictionaryBridge.Change(
              "rong liang", "sample-eta", RimeSyncPlanner.GoogleAction.ADD)));
    } catch (GoogleNativeDictionaryBridge.CapacityException expected) {
      capacityRejected = true;
    }
    require(capacityRejected && !fullFactory.dictionary.persisted,
        "capacity preflight must reject a transaction before native mutation");
    List<Entry> fullRows = new ArrayList<Entry>(capacityRows);
    fullRows.set(0, nativeEntry(new String[] {"ce", "shi"}, "sample-mu", 1));
    FakeFactory fullDeleteFactory = new FakeFactory(fullRows, 500000);
    boolean deleteRebuildRejected = false;
    try {
      GoogleNativeDictionaryBridge.apply(new FakeContext(), fullDeleteFactory, Arrays.asList(
          new GoogleNativeDictionaryBridge.Change(
              "ce shi", "sample-mu", RimeSyncPlanner.GoogleAction.DELETE),
          new GoogleNativeDictionaryBridge.Change(
              "rong liang", "sample-nu", RimeSyncPlanner.GoogleAction.ADD)));
    } catch (GoogleNativeDictionaryBridge.CapacityException expected) {
      deleteRebuildRejected = true;
    }
    require(deleteRebuildRejected && !fullDeleteFactory.dictionary.persisted,
        "a tombstoned deletion must not free capacity for a new record");

    final RimeSyncSessionPlan.Baseline unknown = new RimeSyncSessionPlan.Baseline(
        RimeSyncPlanner.History.UNKNOWN, RimeSyncPlanner.GoogleProjection.SUPPORTED, 0);
    RimeSyncSessionPlan sessionPlan = RimeSyncSessionPlan.build(
        RimeSyncCore.translationEntries(bridgeMerged), nativeSnapshot,
        new RimeSyncSessionPlan.BaselineLookup() {
          @Override public RimeSyncSessionPlan.Baseline get(String key) {
            return unknown;
          }
        });
    require(sessionPlan.googleAdditionCount == 1
            && sessionPlan.rimeAdditionCount == 1,
        "session planning must form a non-destructive first-run union");
    require(!sessionPlan.requiresDeletionConfirmation()
            && sessionPlan.confirmationToken.length() == 64,
        "a first union must have a stable confirmation token without deletions");
    RimeSyncSessionPlan previewPlan = RimeSyncSessionPlan.buildPreview(
        RimeSyncCore.translationEntries(bridgeMerged), nativeSnapshot,
        new RimeSyncSessionPlan.BaselineLookup() {
          @Override public RimeSyncSessionPlan.Baseline get(String key) {
            return unknown;
          }
        });
    require(previewPlan.entries.isEmpty()
            && previewPlan.googleAdditionCount == sessionPlan.googleAdditionCount
            && previewPlan.rimeAdditionCount == sessionPlan.rimeAdditionCount
            && previewPlan.confirmationToken.equals(sessionPlan.confirmationToken),
        "preview planning must retain the full result without retaining entry plans");

    RimeSyncSessionPlan deletePlan = RimeSyncSessionPlan.build(
        RimeSyncCore.translationEntries(bridgeMerged), nativeSnapshot,
        new RimeSyncSessionPlan.BaselineLookup() {
          @Override public RimeSyncSessionPlan.Baseline get(String key) {
            return new RimeSyncSessionPlan.Baseline(
                RimeSyncPlanner.History.PRESENT,
                RimeSyncPlanner.GoogleProjection.SUPPORTED, 20);
          }
        });
    require(deletePlan.googleDeletionCount == 1
            && deletePlan.rimeDeletionCount == 1
            && deletePlan.requiresDeletionConfirmation(),
        "session planning must expose all deletion counts for confirmation");
    String review = deletePlan.reviewToken("first");
    require(review.startsWith("compact:first:") && !RimeSyncSessionPlan.automaticAllowed(review),
        "automatic sync must not approve compaction losses");
    require(!review.equals(deletePlan.reviewToken("second"))
            && !review.equals(RimeSyncSessionPlan.reviewToken("first", 1, "pending:1"))
            && !RimeSyncSessionPlan.automaticAllowed(
                    RimeSyncSessionPlan.reviewToken("first", 1, "pending:1")),
        "approvals must not transfer to a newer event or a recovered journal");
    require(deletePlan.reviewToken("").equals(deletePlan.confirmationToken)
            && RimeSyncSessionPlan.automaticAllowed(deletePlan.reviewToken(""))
            && RimeSyncSessionPlan.reviewToken("first", 0, "add").equals("add"),
        "ordinary deletion and non-destructive planning remain available");
    RimeSyncSessionPlan fresh = RimeSyncSessionPlan.buildPreview(
        RimeSyncCore.translationEntries(bridgeMerged), nativeSnapshot,
        RimeSyncSessionPlan.emptyBaseline());
    require(fresh.rimeDeletionCount == 0 && fresh.googleDeletionCount == 0,
        "a collapsed read needs a non-destructive preview without clearing durable history");
    boolean dominatingDeleteFound = false;
    for (RimeSyncSessionPlan.EntryPlan entry : deletePlan.entries) {
      if (entry.rimeAction == RimeSyncPlanner.RimeAction.DELETE) {
        require(entry.rimeCommitValue == -21,
            "a deletion must dominate both current and baseline Rime counts");
        dominatingDeleteFound = true;
      }
    }
    require(dominatingDeleteFound, "the deletion sample must produce a Rime tombstone");

    // A read that collapses below a committed baseline must be treated as a read failure,
    // never as a user deletion of the untouched side of the sync.
    require(RimeSyncSessionPlan.isCollapsed(100194, 4118)
            && RimeSyncSessionPlan.isCollapsed(1200, 599)
            && !RimeSyncSessionPlan.isCollapsed(1200, 600)
            && !RimeSyncSessionPlan.isCollapsed(1200, 1200)
            // An empty read with history is untrustworthy at any size. Below the floor an
            // accidental empty export would otherwise be planned as real deletions, which
            // automatic sync then propagates to Rime.
            && RimeSyncSessionPlan.isCollapsed(999, 0)
            && RimeSyncSessionPlan.isCollapsed(3, 0)
            && !RimeSyncSessionPlan.isCollapsed(0, 0),
        "a Google read below half of the committed baseline must not be trusted");

    // Backups written by other builds carry rows this one cannot store, and rows that differ only
    // by code case or inner whitespace. Planning drops and counts both, because handing two
    // spellings of one entry to prepare aborts the whole import.
    byte[] backup = utf16Backup("# backup\n"
        + "妈妈\t100\tma ma\n"
        + "妈妈\t100\tMA  MA\n"
        + "\ud842\udfb7\t50\tji\n"
        + "你好\t102\tni hao\n"
        + "坏行\n");
    GoogleNativeDictionaryBridge.ImportPlan plan =
        GoogleNativeDictionaryBridge.planBackupImport(backup);
    require(plan.changes.size() == 3, "distinct entries survive planning");
    require(plan.skippedCount == 2, "a duplicate spelling and a bad row are counted");
    java.util.Map<String, Integer> counts = new java.util.HashMap<String, Integer>();
    for (GoogleNativeDictionaryBridge.Change change : plan.changes) {
      counts.put(change.phrase, Integer.valueOf(change.count));
    }
    require(counts.get("妈妈").intValue() == 100, "the restored weight is the backup's weight");
    require(counts.get("你好").intValue() == 102, "the second weight survives planning");
    require(counts.get("\ud842\udfb7").intValue() == 50,
        "a supplementary-plane single character keeps its weight");

    // \N is a language marker, not data: the engine uses it for words that are not pinyin.
    // A code has to read back the way it was written, otherwise verification fails after the
    // batch is already on disk.
    byte[] english = utf16Backup("# backup\n"
        + "bilibili\t1\t\\0 b i l i b i l i\n"
        + "IQ\t7\t\\0 i q\n"
        + "嗯\t9\t\\0 a \\0 b\n"
        + "啊\t8\t\\16 a\n"
        + "哦\t6\t\\00 a\n"
        + "吧\t5\ta b \\0\n"
        + "呀\t4\t\\0\n");
    GoogleNativeDictionaryBridge.ImportPlan englishPlan =
        GoogleNativeDictionaryBridge.planBackupImport(english);
    java.util.Map<String, String> codes = new java.util.HashMap<String, String>();
    for (GoogleNativeDictionaryBridge.Change change : englishPlan.changes) {
      codes.put(change.phrase, change.code);
    }
    require("\\0 b i l i b i l i".equals(codes.get("bilibili")),
        "a non-pinyin code keeps its language marker");
    require("\\0 i q".equals(codes.get("IQ")),
        "every token of a non-pinyin code carries the marker");
    require("\\0 a b".equals(codes.get("嗯")),
        "a repeated marker is folded instead of spelling the code two ways");
    require("a".equals(codes.get("啊")), "an explicit pinyin marker is redundant and dropped");
    require("\\0 a".equals(codes.get("哦")), "leading zeros in a marker are folded");
    require("a b".equals(codes.get("吧")), "a marker with no token behind it is dropped");
    require(!codes.containsKey("呀"), "a code with no token at all is not plannable");
    require(englishPlan.skippedCount == 1, "only the empty code is skipped");

    // Restoring a backup is the only writer that handles single characters, a code with a language
    // marker and a weight the engine rewrites, so it needs its own coverage: the sync entry points
    // above never reach applyRestore.
    byte[] restoreBackup = utf16Backup("# backup\n"
        + "妈妈\t100\tma ma\n"
        + "我\t9\two\n"
        + "bilibili\t3\t\\0 b i l i b i l i\n");
    GoogleNativeDictionaryBridge.ImportPlan restorePlan =
        GoogleNativeDictionaryBridge.planBackupImport(restoreBackup);
    require(restorePlan.changes.size() == 3, "the restore plans every row");
    FakeFactory restoreFactory = new FakeFactory(new java.util.ArrayList<Entry>(), 0);
    restoreFactory.dictionary.weightDelta = -1;
    GoogleNativeDictionaryBridge.Result restored =
        GoogleNativeDictionaryBridge.applyRestore(
            new FakeContext(), restoreFactory, restorePlan.changes);
    require(restored.persisted, "the restore publishes its batch");
    require(restored.restoredCount == 3, "every planned entry is counted as restored");
    require(restored.weightAdjustedCount == 3,
        "a rewritten weight is recorded instead of failing the batch");
    java.util.Set<String> restoredValues = new java.util.HashSet<String>();
    for (Entry entry : restoreFactory.dictionary.durable) {
      restoredValues.add(entry.value);
      if (!"bilibili".equals(entry.value)) continue;
      for (int languageId : entry.languageIds) {
        require(languageId == 0, "a non-pinyin code keeps language id zero on every token");
      }
      require(entry.languageIds.length == 8, "every token of the code reaches the dictionary");
    }
    require(restoredValues.contains("妈妈") && restoredValues.contains("bilibili"),
        "pinyin and non-pinyin rows both reach the dictionary");
    require(restoredValues.contains("我"), "a single character is written, not dropped");
    GoogleNativeDictionaryBridge.Result restoredAgain =
        GoogleNativeDictionaryBridge.applyRestore(
            new FakeContext(), restoreFactory, restorePlan.changes);
    require(!restoredAgain.persisted && restoredAgain.existingCount == 3,
        "importing the same backup twice writes nothing the second time");
    require(restoredAgain.restoredCount == 3,
        "entries that already exist still count as imported");

    // The engine reads pinyin words from one dictionary and everything else from another, so a
    // restore has to write each row where its own input path will find it.
    byte[] splitBackup = utf16Backup("# backup\n"
        + "妈妈\t100\tma ma\n"
        + "bilibili\t3\t\\0 b i l i b i l i\n"
        + "嗯\t9\t\\0 a \\0 b\n");
    FakeFactory chineseDictionary = new FakeFactory(new java.util.ArrayList<Entry>(), 0);
    FakeFactory englishDictionary = new FakeFactory(new java.util.ArrayList<Entry>(), 0);
    GoogleNativeDictionaryBridge.ImportResult split = GoogleNativeDictionaryBridge.importBackup(
        new FakeContext(), chineseDictionary, englishDictionary, splitBackup);
    require(split.importedCount == 3, "every split row is reported as imported");
    require(valuesOf(chineseDictionary).equals(setOf("妈妈")),
        "a pinyin row stays in the pinyin dictionary");
    require(valuesOf(englishDictionary).equals(setOf("bilibili", "嗯")),
        "a row whose every token is marked non-pinyin goes to the English dictionary");
    FakeFactory chineseOnly = new FakeFactory(new java.util.ArrayList<Entry>(), 0);
    GoogleNativeDictionaryBridge.ImportResult noEnglish =
        GoogleNativeDictionaryBridge.importBackup(new FakeContext(), chineseOnly, splitBackup);
    require(noEnglish.importedCount == 1 && noEnglish.unsupportedCount == 2,
        "without an English dictionary the non-pinyin rows are skipped and counted");
    require(valuesOf(chineseOnly).equals(setOf("妈妈")),
        "a skipped non-pinyin row is not written into the pinyin dictionary");
    byte[] mixedBackup = utf16Backup("# backup\niPhone手机\t4\t\\0 i p h o n e \\16 shou ji\n");
    FakeFactory mixedChinese = new FakeFactory(new java.util.ArrayList<Entry>(), 0);
    FakeFactory mixedEnglish = new FakeFactory(new java.util.ArrayList<Entry>(), 0);
    GoogleNativeDictionaryBridge.importBackup(
        new FakeContext(), mixedChinese, mixedEnglish, mixedBackup);
    require(valuesOf(mixedChinese).equals(setOf("iPhone手机")),
        "a row that mixes pinyin and non-pinyin tokens keeps to the pinyin dictionary");
    require(valuesOf(mixedEnglish).isEmpty(), "a mixed row does not go to the English dictionary");
  }
}
'''


def verify_native_api(decoded: Path) -> None:
    refresh_call = "->refreshMutableDictionaryData(Lcom/google/android/apps/inputmethod/libs/hmm/AbstractHmmEngineFactory$MutableDictionaryType;)V"
    expected = {
        decoded / "smali/com/google/android/apps/inputmethod/libs/hmm/DictionaryAccessor.smali": [
            ".method public clearAllEntries()Z",
            ".method public compact(I)V",
            ".method public duplicateDictionary()Z",
            ".method public getAllEntries()[Lcom/google/android/apps/inputmethod/libs/hmm/MutableDictionaryAccessorInterface$Entry;",
            ".method public getDictionaryCount()I",
            ".method public getDictionarySize()I",
            ".method public insertOrUpdate(Lcom/google/android/apps/inputmethod/libs/hmm/MutableDictionaryAccessorInterface$Entry;)Z",
            ".method public persist()Z",
            ".method public remove(Lcom/google/android/apps/inputmethod/libs/hmm/MutableDictionaryAccessorInterface$Entry;)Z",
        ],
        decoded / "smali/com/google/android/apps/inputmethod/libs/hmm/AbstractHmmEngineFactory.smali": [
            ".field public static final USER_DICTIONARY_CAPACITY:I = 0x7a120",
            ".method public final refreshMutableDictionaryData(Lcom/google/android/apps/inputmethod/libs/hmm/AbstractHmmEngineFactory$MutableDictionaryType;)V",
        ],
        decoded / "smali/com/google/android/apps/inputmethod/libs/hmm/SaveDictionaryTask.smali": [
            ".field public static final sSaveLock:Ljava/lang/Object;",
        ],
        decoded / "smali/com/google/android/inputmethod/pinyin/dictsafety/DictionarySaveCoordinator.smali": [
            ".method public static saveDictionary(Landroid/content/Context;",
            "SaveDictionaryTask;->sSaveLock:Ljava/lang/Object;",
            refresh_call,
            "->compact(I)V",
        ],
        decoded / "smali/com/google/android/apps/inputmethod/libs/hmm/MutableDictionaryAccessorInterface$Entry.smali": [
            ".method public constructor <init>([Ljava/lang/String;[ILjava/lang/String;IZZI)V",
        ],
        decoded / "smali/com/google/android/apps/inputmethod/libs/hmm/userdictionary/UserDictExportTask.smali": [
            "SaveDictionaryTask;->sSaveLock:Ljava/lang/Object;",
            "monitor-enter",
        ],
        decoded / "smali/com/google/android/apps/inputmethod/libs/hmm/userdictionary/UserDictImportTask.smali": [
            "SaveDictionaryTask;->sSaveLock:Ljava/lang/Object;",
            "monitor-enter",
            refresh_call,
        ],
    }
    for path, needles in expected.items():
        text = path.read_text(encoding="utf-8")
        for needle in needles:
            if needle not in text:
                raise AssertionError(f"native API contract missing from {path}: {needle}")


def verify_smali(decoded: Path | None) -> None:
    patch_dir = ROOT / "patches/smali/rimesync"
    patch_files = sorted(patch_dir.glob("*.smali"))
    required = {
        "GoogleNativeDictionaryBridge.smali",
        "RimeSyncCoordinator.smali",
        "RimeAutoSync.smali",
        "RimeAutoSyncPolicy.smali",
        "RimeAutoSyncJobService.smali",
        "RimeAutoSyncReceiver.smali",
        "RimeSyncEngineFactoryProvider.smali",
        "RimeSyncRecoveryPolicy.smali",
        "RimeSyncSettingsCompat.smali",
        "RimeSyncStateStore.smali",
    }
    if not required.issubset({path.name for path in patch_files}):
        raise AssertionError("generated Rime Smali set is incomplete")
    state_store = (patch_dir / "RimeSyncStateStore.smali").read_text(encoding="utf-8")
    reset = state_store.split(" resetBaseline()V", 1)[1].split(".end method", 1)[0]
    begin = reset.find("beginTransaction()V")
    policy = reset.find("RimeSyncRecoveryPolicy;->canResetBaseline(IZ)Z")
    success = reset.rfind("setTransactionSuccessful()V")
    end = reset.rfind("endTransaction()V")
    if not (0 <= begin < policy < success < end):
        raise AssertionError("baseline reset must validate inside its write transaction")
    body = reset[begin:success]
    required = ("staged_baseline", "pending_operation", "native_failure_fingerprint=NULL",
                "native_failure_repeated=0", "native_failure_kind=0")
    if (any(marker not in reset for marker in required)
            or body.count("->delete(") < 3 or "->execSQL(" not in body):
        raise AssertionError("baseline reset must clear unfinished native state atomically")
    if "generation=0" in reset or "canResetBaseline()Z" not in state_store:
        raise AssertionError("baseline reset must preserve monotonic generation and expose reset availability")
    settings_class = (patch_dir / "RimeSyncSettingsCompat$Settings.smali").read_text(encoding="utf-8")
    if (".field public final canResetBaseline:Z" not in settings_class
            or "RimeSyncRecoveryPolicy;->canResetBaseline(IZ)Z" not in settings_class):
        raise AssertionError("settings snapshot must expose native recovery reset availability")
    coordinator = (patch_dir / "RimeSyncCoordinator.smali").read_text(encoding="utf-8")
    if "synchronize(Ljava/lang/String;ZZZ)" not in coordinator:
        raise AssertionError("coordinator must expose explicit manual stalled recovery")
    settings_files = sorted(patch_dir.glob("RimeSyncSettingsCompat*.smali"))
    four_arg_sync_calls = sum(
        path.read_text(encoding="utf-8").count(
            "RimeSyncCoordinator;->synchronize(Ljava/lang/String;ZZZ)")
        for path in settings_files
    )
    if four_arg_sync_calls != 3:
        raise AssertionError("all manual and automatic synchronize entries must pass recovery mode")
    reset_callers = [
        path.read_text(encoding="utf-8") for path in settings_files
        if "RimeSyncStateStore;->resetBaseline()V" in path.read_text(encoding="utf-8")
    ]
    if len(reset_callers) != 1:
        raise AssertionError("reset entry must call the state store once")
    reset_caller = reset_callers[0]
    call_markers = (
        "RimeSyncStateStore;->canResetBaseline()Z",
        "RimeAutoSync;->disableForReset(Landroid/content/Context;)Z",
        "RimeSyncStateStore;->resetBaseline()V",
    )
    call_positions = [reset_caller.find(marker) for marker in call_markers]
    if (any(position < 0 for position in call_positions)
            or call_positions != sorted(call_positions)):
        raise AssertionError("reset must validate and durably disable automatic sync before clearing")
    auto = (patch_dir / "RimeAutoSync.smali").read_text(encoding="utf-8")
    disable = auto.split(" disableForReset(Landroid/content/Context;)Z", 1)[1].split(
        ".end method", 1)[0]
    if "commit()Z" not in disable or "apply()V" in disable:
        raise AssertionError("reset-time automatic sync opt-out must be committed synchronously")
    bridge = (patch_dir / "GoogleNativeDictionaryBridge.smali").read_text(encoding="utf-8")
    if "rebuildWithoutDeletedEntries" in bridge:
        raise AssertionError("native deletion must tombstone entries instead of rebuilding them")
    apply_start = bridge.find(
        ".method private static applyInternal(Landroid/content/Context;"
        "Lcom/google/android/apps/inputmethod/libs/hmm/AbstractHmmEngineFactory;"
        "Ljava/util/List;ZLjava/util/Set;Z)")
    if apply_start < 0:
        raise AssertionError("native bridge applyInternal method is missing")
    apply_body = bridge[apply_start:].split(".end method", 1)[0]
    if ("->clearAllEntries()Z" in apply_body or "->remove(" not in apply_body
            or "->insertOrUpdate(" not in apply_body):
        raise AssertionError("native write path must delete in place and never clear the dictionary")
    provider = (patch_dir / "RimeSyncEngineFactoryProvider.smali").read_text(encoding="utf-8")
    if "Lbdt;->a(Landroid/content/Context;)Lbdt;" not in provider:
        raise AssertionError("Rime synchronization must use the Chinese Pinyin engine factory")
    auto = (patch_dir / "RimeAutoSync.smali").read_text(encoding="utf-8")
    record = auto.split(".method static recordResult(", 1)[1].split(".end method", 1)[0]
    if "0x14" not in record or "pauseForCompactionReview" not in record:
        raise AssertionError("compaction review must stop automatic sync on both paths")
    pause = auto.split(".method static pauseForCompactionReview(", 1)[1].split(".end method", 1)[0]
    if ("0x14" not in pause or "putBoolean" not in pause or "commit" not in pause
            or "reconcile" not in pause):
        raise AssertionError("compaction review pause must persist and cancel scheduling")
    reconcile = auto.split(".method public static reconcile(", 1)[1].split(".end method", 1)[0]
    if "0x14" not in reconcile or "cancel" not in reconcile:
        raise AssertionError("reconcile must cancel scheduling while compaction review is pending")
    if decoded is None:
        return
    deployed = decoded / "smali/com/google/android/inputmethod/pinyin/rimesync"
    deployed_files = sorted(deployed.glob("*.smali"))
    if [path.name for path in deployed_files] != [path.name for path in patch_files]:
        raise AssertionError("decoded APK does not contain the complete Primary DEX Rime classes")
    for patch in patch_files:
        expected = patch.read_text(encoding="utf-8").splitlines()
        actual = (deployed / patch.name).read_text(encoding="utf-8").splitlines()
        if expected != actual:
            raise AssertionError(f"decoded Rime Smali differs from patch artifact: {patch.name}")


def first_existing(*candidates: Path) -> Path:
    for candidate in candidates:
        if candidate.exists():
            return candidate
    return candidates[-1]


def default_jdk() -> Path:
    """Follow the machine conventions rather than one machine's old bundle layout."""
    home = os.environ.get("JAVA_HOME")
    candidates = [Path(home)] if home else []
    candidates += [
        Path("C:/Users/7inaBranford/scoop/apps/temurin17-jdk/current"),
        Path("C:/Users/7inaBranford/scoop/apps/openjdk17/current"),
        ROOT / "work/android-sdk-16kb/jdk",
    ]
    # A JAVA_HOME pointing at a JRE has no javac; keep looking instead of failing later.
    for candidate in candidates:
        if (candidate / "bin" / "javac.exe").exists():
            return candidate
    return candidates[-1]


def default_sdk() -> Path:
    return first_existing(Path("C:/Users/7inaBranford/scoop/apps/android-clt/current"),
                          ROOT / "work/android-sdk-16kb")


def default_decoded() -> Path:
    return first_existing(ROOT / "work/settings-transfer-build/decoded", ROOT / "work/decoded")


def main() -> int:
    parser = argparse.ArgumentParser()
    parser.add_argument("--jdk", type=Path, default=default_jdk())
    parser.add_argument("--sdk", type=Path, default=default_sdk())
    parser.add_argument("--decoded", type=Path, default=default_decoded())
    args = parser.parse_args()
    decoded = args.decoded.resolve()
    verify_native_api(decoded)
    verify_smali(decoded)
    javac = args.jdk.resolve() / "bin/javac.exe"
    java = args.jdk.resolve() / "bin/java.exe"
    android_jar = args.sdk.resolve() / "platforms/android-36/android.jar"
    for path in (*SOURCES, *ANDROID_SOURCES, NATIVE_BRIDGE_SOURCE, BACKUP_TEXT_SOURCE,
                 SESSION_PLAN_SOURCE, COORDINATOR_SOURCE, SETTINGS_SOURCE,
                 RECOVERY_POLICY_SOURCE, javac, java, android_jar):
        if not path.exists():
            raise FileNotFoundError(path)

    work = ROOT / "work/rime-userdb-snapshot-test"
    if work.exists():
        shutil.rmtree(work)
    classes = work / "classes"
    classes.mkdir(parents=True)
    test = work / "RimeUserDbSnapshotTest.java"
    test.write_text(TEST_SOURCE, encoding="utf-8")
    stubs = work / "stubs"
    stub_paths = write_stubs(stubs, include_android_context=True)
    subprocess.run(
        [str(javac), "-encoding", "UTF-8", "-source", "7", "-target", "7",
         "-d", str(classes), *(str(source) for source in SOURCES),
         str(NATIVE_BRIDGE_SOURCE), str(BACKUP_TEXT_SOURCE), str(SESSION_PLAN_SOURCE),
         *(str(path) for path in stub_paths), str(test)],
        cwd=ROOT,
        check=True,
    )
    subprocess.run([str(java), "-cp", str(classes), "RimeUserDbSnapshotTest"], check=True)

    android_classes = work / "android-classes"
    android_classes.mkdir()
    android_stub_paths = write_stubs(
        work / "android-stubs", include_android_context=False
    )
    subprocess.run(
        [str(javac), "-encoding", "UTF-8", "-source", "7", "-target", "7",
         "-bootclasspath", str(android_jar), "-d", str(android_classes),
         *(str(source) for source in SOURCES),
         *(str(source) for source in ANDROID_SOURCES), str(NATIVE_BRIDGE_SOURCE),
         str(BACKUP_TEXT_SOURCE), str(BACKUP_TEXT_SOURCE.with_name("DictionaryCompactionGuard.java")),
         str(SESSION_PLAN_SOURCE), str(COORDINATOR_SOURCE), str(SETTINGS_SOURCE),
         str(RECOVERY_POLICY_SOURCE),
         *(str(path) for path in android_stub_paths)],
        cwd=ROOT,
        check=True,
    )
    recovery_test = work / "RimeSyncRecoveryPolicyTest.java"
    recovery_test.write_text(RECOVERY_TEST_SOURCE, encoding="utf-8")
    runtime_classpath = f"{android_classes}{os.pathsep}{android_jar}"
    subprocess.run(
        [str(javac), "-encoding", "UTF-8", "-source", "7", "-target", "7",
         "-cp", runtime_classpath, "-d", str(android_classes), str(recovery_test)],
        cwd=ROOT,
        check=True,
    )
    subprocess.run(
        [str(java), "-cp", runtime_classpath, "RimeSyncRecoveryPolicyTest"],
        cwd=ROOT,
        check=True,
    )
    print("Rime snapshot, protocol, state store, SAF, native bridge, and coordinator verified")
    return 0


if __name__ == "__main__":
    raise SystemExit(main())
