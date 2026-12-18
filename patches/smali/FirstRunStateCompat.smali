.class public final Lcom/google/android/inputmethod/pinyin/firstrun/FirstRunStateCompat;
.super Ljava/lang/Object;
.source "FirstRunStateCompat.java"


# static fields
.field private static final PREFS:Ljava/lang/String; = "first_run_local_state"
.field private static final KEY_COMPLETE:Ljava/lang/String; = "guide_complete"
.field private static final KEY_LEGACY_MIGRATION_CHECKED:Ljava/lang/String; = "legacy_migration_checked"
.field private static final KEY_DASHBOARD_PENDING:Ljava/lang/String; = "dashboard_pending"
.field private static volatile sGuideLaunchClaimed:Z


# direct methods
.method private constructor <init>()V
    .locals 0

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method

.method private static prefs(Landroid/content/Context;)Landroid/content/SharedPreferences;
    .locals 2

    invoke-virtual {p0}, Landroid/content/Context;->getApplicationContext()Landroid/content/Context;

    move-result-object v0

    const-string v1, "first_run_local_state"

    const/4 p0, 0x0

    invoke-virtual {v0, v1, p0}, Landroid/content/Context;->getSharedPreferences(Ljava/lang/String;I)Landroid/content/SharedPreferences;

    move-result-object v0

    return-object v0
.end method

.method private static isUserLocked(Landroid/content/Context;)Z
    .locals 3

    if-eqz p0, :unlocked

    sget v0, Landroid/os/Build$VERSION;->SDK_INT:I

    const/16 v1, 0x18

    if-lt v0, v1, :unlocked

    const-class v0, Landroid/os/UserManager;

    invoke-virtual {p0, v0}, Landroid/content/Context;->getSystemService(Ljava/lang/Class;)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Landroid/os/UserManager;

    if-eqz v0, :unlocked

    invoke-virtual {v0}, Landroid/os/UserManager;->isUserUnlocked()Z

    move-result v0

    if-eqz v0, :locked

    const/4 v0, 0x0

    return v0

    :unlocked
    const/4 v0, 0x0

    return v0

    :locked
    const/4 v0, 0x1

    return v0
.end method

.method public static isComplete(Landroid/content/Context;)Z
    .locals 4

    invoke-static {p0}, Lcom/google/android/inputmethod/pinyin/firstrun/FirstRunStateCompat;->isUserLocked(Landroid/content/Context;)Z

    move-result v0

    if-eqz v0, :user_unlocked

    const/4 v0, 0x0

    return v0

    :user_unlocked
    invoke-static {p0}, Lcom/google/android/inputmethod/pinyin/firstrun/FirstRunStateCompat;->prefs(Landroid/content/Context;)Landroid/content/SharedPreferences;

    move-result-object v0

    const-string v1, "guide_complete"

    invoke-interface {v0, v1}, Landroid/content/SharedPreferences;->contains(Ljava/lang/String;)Z

    move-result v2

    if-eqz v2, :check_migration

    const/4 v2, 0x0

    invoke-interface {v0, v1, v2}, Landroid/content/SharedPreferences;->getBoolean(Ljava/lang/String;Z)Z

    move-result v0

    return v0

    :check_migration
    const-string v1, "legacy_migration_checked"

    invoke-interface {v0, v1}, Landroid/content/SharedPreferences;->contains(Ljava/lang/String;)Z

    move-result v2

    if-eqz v2, :migrate_legacy

    const/4 v0, 0x0

    return v0

    :migrate_legacy
    # Snapshot HAD_FIRST_RUN before opening the guide. Lapy.onCreate() writes
    # that legacy key immediately, so it cannot be consulted again after Back.
    invoke-static {p0}, Landroid/preference/PreferenceManager;->getDefaultSharedPreferences(Landroid/content/Context;)Landroid/content/SharedPreferences;

    move-result-object v2

    const-string v3, "HAD_FIRST_RUN"

    invoke-interface {v2, v3}, Landroid/content/SharedPreferences;->contains(Ljava/lang/String;)Z

    move-result v2

    invoke-interface {v0}, Landroid/content/SharedPreferences;->edit()Landroid/content/SharedPreferences$Editor;

    move-result-object v0

    const-string v1, "legacy_migration_checked"

    const/4 v3, 0x1

    invoke-interface {v0, v1, v3}, Landroid/content/SharedPreferences$Editor;->putBoolean(Ljava/lang/String;Z)Landroid/content/SharedPreferences$Editor;

    move-result-object v0

    if-eqz v2, :commit_migration

    const-string v1, "guide_complete"

    invoke-interface {v0, v1, v3}, Landroid/content/SharedPreferences$Editor;->putBoolean(Ljava/lang/String;Z)Landroid/content/SharedPreferences$Editor;

    move-result-object v0

    :commit_migration
    invoke-interface {v0}, Landroid/content/SharedPreferences$Editor;->commit()Z

    return v2
.end method

.method public static declared-synchronized claimGuideLaunch(Landroid/content/Context;)Z
    .locals 1

    invoke-static {p0}, Lcom/google/android/inputmethod/pinyin/firstrun/FirstRunStateCompat;->isUserLocked(Landroid/content/Context;)Z

    move-result v0

    if-eqz v0, :unlocked

    const/4 v0, 0x0

    return v0

    :unlocked
    invoke-static {p0}, Lcom/google/android/inputmethod/pinyin/firstrun/FirstRunStateCompat;->isComplete(Landroid/content/Context;)Z

    move-result v0

    if-nez v0, :blocked

    sget-boolean v0, Lcom/google/android/inputmethod/pinyin/firstrun/FirstRunStateCompat;->sGuideLaunchClaimed:Z

    if-nez v0, :blocked

    const/4 v0, 0x1

    sput-boolean v0, Lcom/google/android/inputmethod/pinyin/firstrun/FirstRunStateCompat;->sGuideLaunchClaimed:Z

    return v0

    :blocked
    const/4 v0, 0x0

    return v0
.end method

.method public static activityCreated()V
    .locals 1

    const/4 v0, 0x1

    sput-boolean v0, Lcom/google/android/inputmethod/pinyin/firstrun/FirstRunStateCompat;->sGuideLaunchClaimed:Z

    return-void
.end method

.method public static releaseGuideLaunch(Landroid/content/Context;)V
    .locals 1

    invoke-static {p0}, Lcom/google/android/inputmethod/pinyin/firstrun/FirstRunStateCompat;->isComplete(Landroid/content/Context;)Z

    move-result v0

    if-nez v0, :done

    const/4 v0, 0x0

    sput-boolean v0, Lcom/google/android/inputmethod/pinyin/firstrun/FirstRunStateCompat;->sGuideLaunchClaimed:Z

    :done
    return-void
.end method

.method public static complete(Landroid/content/Context;)V
    .locals 3

    invoke-static {p0}, Lcom/google/android/inputmethod/pinyin/firstrun/FirstRunStateCompat;->isUserLocked(Landroid/content/Context;)Z

    move-result v0

    if-eqz v0, :unlocked

    return-void

    :unlocked
    # This file is not registered with BackupAgent. Commit synchronously before
    # the guide task is removed so IME startup cannot enqueue the guide again.
    invoke-static {p0}, Lcom/google/android/inputmethod/pinyin/firstrun/FirstRunStateCompat;->prefs(Landroid/content/Context;)Landroid/content/SharedPreferences;

    move-result-object v0

    invoke-interface {v0}, Landroid/content/SharedPreferences;->edit()Landroid/content/SharedPreferences$Editor;

    move-result-object v0

    const-string v1, "guide_complete"

    const/4 v2, 0x1

    invoke-interface {v0, v1, v2}, Landroid/content/SharedPreferences$Editor;->putBoolean(Ljava/lang/String;Z)Landroid/content/SharedPreferences$Editor;

    move-result-object v0

    const-string v1, "legacy_migration_checked"

    invoke-interface {v0, v1, v2}, Landroid/content/SharedPreferences$Editor;->putBoolean(Ljava/lang/String;Z)Landroid/content/SharedPreferences$Editor;

    move-result-object v0

    const-string v1, "dashboard_pending"

    invoke-interface {v0, v1, v2}, Landroid/content/SharedPreferences$Editor;->putBoolean(Ljava/lang/String;Z)Landroid/content/SharedPreferences$Editor;

    move-result-object v0

    invoke-interface {v0}, Landroid/content/SharedPreferences$Editor;->commit()Z

    # A restored USER_SELECTED_KEYBOARD value must not bypass the original
    # first keyboard-layout chooser after this installation's guide completes.
    invoke-static {p0}, Landroid/preference/PreferenceManager;->getDefaultSharedPreferences(Landroid/content/Context;)Landroid/content/SharedPreferences;

    move-result-object v0

    invoke-interface {v0}, Landroid/content/SharedPreferences;->edit()Landroid/content/SharedPreferences$Editor;

    move-result-object v0

    const-string v1, "USER_SELECTED_KEYBOARD"

    const/4 v2, 0x0

    invoke-interface {v0, v1, v2}, Landroid/content/SharedPreferences$Editor;->putBoolean(Ljava/lang/String;Z)Landroid/content/SharedPreferences$Editor;

    move-result-object v0

    invoke-interface {v0}, Landroid/content/SharedPreferences$Editor;->commit()Z

    return-void
.end method

.method public static clearRestoredSetupState(Landroid/content/Context;)V
    .locals 2

    invoke-static {p0}, Lcom/google/android/inputmethod/pinyin/firstrun/FirstRunStateCompat;->isUserLocked(Landroid/content/Context;)Z

    move-result v0

    if-eqz v0, :unlocked

    return-void

    :unlocked
    # HAD_FIRST_RUN and USER_SELECTED_KEYBOARD describe installation-local
    # setup, not portable user settings. Other preferences remain restored.
    invoke-static {p0}, Landroid/preference/PreferenceManager;->getDefaultSharedPreferences(Landroid/content/Context;)Landroid/content/SharedPreferences;

    move-result-object v0

    invoke-interface {v0}, Landroid/content/SharedPreferences;->edit()Landroid/content/SharedPreferences$Editor;

    move-result-object v0

    const-string v1, "HAD_FIRST_RUN"

    invoke-interface {v0, v1}, Landroid/content/SharedPreferences$Editor;->remove(Ljava/lang/String;)Landroid/content/SharedPreferences$Editor;

    move-result-object v0

    const-string v1, "USER_SELECTED_KEYBOARD"

    invoke-interface {v0, v1}, Landroid/content/SharedPreferences$Editor;->remove(Ljava/lang/String;)Landroid/content/SharedPreferences$Editor;

    move-result-object v0

    invoke-interface {v0}, Landroid/content/SharedPreferences$Editor;->commit()Z

    # The local file is intentionally outside BackupAgent. Clear every setup
    # marker defensively if a restore callback is nevertheless delivered.
    invoke-static {p0}, Lcom/google/android/inputmethod/pinyin/firstrun/FirstRunStateCompat;->prefs(Landroid/content/Context;)Landroid/content/SharedPreferences;

    move-result-object v0

    invoke-interface {v0}, Landroid/content/SharedPreferences;->edit()Landroid/content/SharedPreferences$Editor;

    move-result-object v0

    const-string v1, "guide_complete"

    invoke-interface {v0, v1}, Landroid/content/SharedPreferences$Editor;->remove(Ljava/lang/String;)Landroid/content/SharedPreferences$Editor;

    move-result-object v0

    const-string v1, "legacy_migration_checked"

    invoke-interface {v0, v1}, Landroid/content/SharedPreferences$Editor;->remove(Ljava/lang/String;)Landroid/content/SharedPreferences$Editor;

    move-result-object v0

    const-string v1, "dashboard_pending"

    invoke-interface {v0, v1}, Landroid/content/SharedPreferences$Editor;->remove(Ljava/lang/String;)Landroid/content/SharedPreferences$Editor;

    move-result-object v0

    invoke-interface {v0}, Landroid/content/SharedPreferences$Editor;->commit()Z

    return-void
.end method

.method public static prepareIncompleteGuideLaunch(Landroid/content/Context;)V
    .locals 2

    invoke-static {p0}, Lcom/google/android/inputmethod/pinyin/firstrun/FirstRunStateCompat;->isUserLocked(Landroid/content/Context;)Z

    move-result v0

    if-eqz v0, :unlocked

    return-void

    :unlocked
    # Lapy.onCreate() writes HAD_FIRST_RUN before the user completes the guide.
    # Once one-time migration has classified this installation as new, remove
    # that transient legacy marker before each launch attempt so Back remains
    # an exit path rather than an implicit completion path.
    invoke-static {p0}, Landroid/preference/PreferenceManager;->getDefaultSharedPreferences(Landroid/content/Context;)Landroid/content/SharedPreferences;

    move-result-object v0

    invoke-interface {v0}, Landroid/content/SharedPreferences;->edit()Landroid/content/SharedPreferences$Editor;

    move-result-object v0

    const-string v1, "HAD_FIRST_RUN"

    invoke-interface {v0, v1}, Landroid/content/SharedPreferences$Editor;->remove(Ljava/lang/String;)Landroid/content/SharedPreferences$Editor;

    move-result-object v0

    invoke-interface {v0}, Landroid/content/SharedPreferences$Editor;->commit()Z

    return-void
.end method

.method public static shouldForceDashboard(Landroid/content/Context;)Z
    .locals 3

    invoke-static {p0}, Lcom/google/android/inputmethod/pinyin/firstrun/FirstRunStateCompat;->isUserLocked(Landroid/content/Context;)Z

    move-result v0

    if-eqz v0, :user_unlocked

    const/4 v0, 0x0

    return v0

    :user_unlocked
    invoke-static {p0}, Lcom/google/android/inputmethod/pinyin/firstrun/FirstRunStateCompat;->prefs(Landroid/content/Context;)Landroid/content/SharedPreferences;

    move-result-object v0

    const-string v1, "dashboard_pending"

    const/4 v2, 0x0

    invoke-interface {v0, v1, v2}, Landroid/content/SharedPreferences;->getBoolean(Ljava/lang/String;Z)Z

    move-result v0

    if-eqz v0, :not_pending

    invoke-static {p0}, Landroid/preference/PreferenceManager;->getDefaultSharedPreferences(Landroid/content/Context;)Landroid/content/SharedPreferences;

    move-result-object v0

    const-string v1, "USER_SELECTED_KEYBOARD"

    invoke-interface {v0, v1, v2}, Landroid/content/SharedPreferences;->getBoolean(Ljava/lang/String;Z)Z

    move-result v0

    if-eqz v0, :pending

    invoke-static {p0}, Lcom/google/android/inputmethod/pinyin/firstrun/FirstRunStateCompat;->markDashboardHandled(Landroid/content/Context;)V

    :not_pending
    const/4 v0, 0x0

    return v0

    :pending
    const/4 v0, 0x1

    return v0
.end method

.method public static markDashboardHandled(Landroid/content/Context;)V
    .locals 2

    invoke-static {p0}, Lcom/google/android/inputmethod/pinyin/firstrun/FirstRunStateCompat;->isUserLocked(Landroid/content/Context;)Z

    move-result v0

    if-eqz v0, :user_unlocked

    return-void

    :user_unlocked
    invoke-static {p0}, Lcom/google/android/inputmethod/pinyin/firstrun/FirstRunStateCompat;->prefs(Landroid/content/Context;)Landroid/content/SharedPreferences;

    move-result-object v0

    invoke-interface {v0}, Landroid/content/SharedPreferences;->edit()Landroid/content/SharedPreferences$Editor;

    move-result-object v0

    const-string v1, "dashboard_pending"

    invoke-interface {v0, v1}, Landroid/content/SharedPreferences$Editor;->remove(Ljava/lang/String;)Landroid/content/SharedPreferences$Editor;

    move-result-object v0

    invoke-interface {v0}, Landroid/content/SharedPreferences$Editor;->apply()V

    return-void
.end method
