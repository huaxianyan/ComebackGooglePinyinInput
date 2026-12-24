.class public final Lcom/google/android/inputmethod/pinyin/dictsafety/DictionarySaveCoordinator;
.super Ljava/lang/Object;
.source "DictionarySaveCoordinator.java"


# static fields
.field private static final COMPACTION_LOCK:Ljava/lang/Object;

.field private static final PENDING:Ljava/util/Set;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/Set<",
            "Ljava/lang/String;",
            ">;"
        }
    .end annotation
.end field

.field private static final PENDING_PREFS:Ljava/lang/String; = "dictionary_save_pending"

.field private static final STATE_VERSION:Ljava/util/concurrent/atomic/AtomicLong;

.field private static final TAG:Ljava/lang/String; = "DictionarySave"


# direct methods
.method static constructor <clinit>()V
    .locals 1

    .line 22
    new-instance v0, Ljava/util/concurrent/atomic/AtomicLong;

    invoke-direct {v0}, Ljava/util/concurrent/atomic/AtomicLong;-><init>()V

    sput-object v0, Lcom/google/android/inputmethod/pinyin/dictsafety/DictionarySaveCoordinator;->STATE_VERSION:Ljava/util/concurrent/atomic/AtomicLong;

    .line 23
    new-instance v0, Ljava/lang/Object;

    invoke-direct {v0}, Ljava/lang/Object;-><init>()V

    sput-object v0, Lcom/google/android/inputmethod/pinyin/dictsafety/DictionarySaveCoordinator;->COMPACTION_LOCK:Ljava/lang/Object;

    .line 24
    new-instance v0, Ljava/util/HashSet;

    invoke-direct {v0}, Ljava/util/HashSet;-><init>()V

    sput-object v0, Lcom/google/android/inputmethod/pinyin/dictsafety/DictionarySaveCoordinator;->PENDING:Ljava/util/Set;

    return-void
.end method

.method private constructor <init>()V
    .locals 0

    .line 26
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method

.method private static declared-synchronized clearPending(Landroid/content/Context;Lcom/google/android/apps/inputmethod/libs/hmm/AbstractHmmEngineFactory;Lcom/google/android/apps/inputmethod/libs/hmm/AbstractHmmEngineFactory$MutableDictionaryType;)V
    .locals 1

    const-class v0, Lcom/google/android/inputmethod/pinyin/dictsafety/DictionarySaveCoordinator;

    monitor-enter v0

    .line 63
    :try_start_0
    invoke-static {p1, p2}, Lcom/google/android/inputmethod/pinyin/dictsafety/DictionarySaveCoordinator;->pendingKey(Lcom/google/android/apps/inputmethod/libs/hmm/AbstractHmmEngineFactory;Lcom/google/android/apps/inputmethod/libs/hmm/AbstractHmmEngineFactory$MutableDictionaryType;)Ljava/lang/String;

    move-result-object p1

    .line 64
    sget-object p2, Lcom/google/android/inputmethod/pinyin/dictsafety/DictionarySaveCoordinator;->PENDING:Ljava/util/Set;

    invoke-interface {p2, p1}, Ljava/util/Set;->remove(Ljava/lang/Object;)Z

    move-result p2
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    .line 66
    :try_start_1
    invoke-static {p0}, Lcom/google/android/inputmethod/pinyin/dictsafety/DictionarySaveCoordinator;->pendingPrefs(Landroid/content/Context;)Landroid/content/SharedPreferences;

    move-result-object p0

    .line 67
    if-nez p2, :cond_0

    invoke-interface {p0, p1}, Landroid/content/SharedPreferences;->contains(Ljava/lang/String;)Z

    move-result p2
    :try_end_1
    .catch Ljava/lang/RuntimeException; {:try_start_1 .. :try_end_1} :catch_0
    .catchall {:try_start_1 .. :try_end_1} :catchall_0

    if-nez p2, :cond_0

    monitor-exit v0

    return-void

    .line 68
    :cond_0
    :try_start_2
    invoke-interface {p0}, Landroid/content/SharedPreferences;->edit()Landroid/content/SharedPreferences$Editor;

    move-result-object p0

    invoke-interface {p0, p1}, Landroid/content/SharedPreferences$Editor;->remove(Ljava/lang/String;)Landroid/content/SharedPreferences$Editor;

    move-result-object p0

    invoke-interface {p0}, Landroid/content/SharedPreferences$Editor;->commit()Z

    move-result p0

    if-nez p0, :cond_1

    .line 69
    sget-object p0, Lcom/google/android/inputmethod/pinyin/dictsafety/DictionarySaveCoordinator;->PENDING:Ljava/util/Set;

    invoke-interface {p0, p1}, Ljava/util/Set;->add(Ljava/lang/Object;)Z

    .line 70
    const-string p0, "DictionarySave"

    const-string p2, "Could not clear pending dictionary save"

    invoke-static {p0, p2}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;)I
    :try_end_2
    .catch Ljava/lang/RuntimeException; {:try_start_2 .. :try_end_2} :catch_0
    .catchall {:try_start_2 .. :try_end_2} :catchall_0

    .line 75
    :cond_1
    goto :goto_0

    .line 72
    :catch_0
    move-exception p0

    .line 73
    :try_start_3
    sget-object p0, Lcom/google/android/inputmethod/pinyin/dictsafety/DictionarySaveCoordinator;->PENDING:Ljava/util/Set;

    invoke-interface {p0, p1}, Ljava/util/Set;->add(Ljava/lang/Object;)Z

    .line 74
    const-string p0, "DictionarySave"

    const-string p1, "Could not clear pending dictionary save"

    invoke-static {p0, p1}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;)I
    :try_end_3
    .catchall {:try_start_3 .. :try_end_3} :catchall_0

    .line 76
    :goto_0
    monitor-exit v0

    return-void

    .line 62
    :catchall_0
    move-exception p0

    :try_start_4
    monitor-exit v0
    :try_end_4
    .catchall {:try_start_4 .. :try_end_4} :catchall_0

    throw p0
.end method

.method private static isMainThread()Z
    .locals 2

    .line 33
    invoke-static {}, Landroid/os/Looper;->getMainLooper()Landroid/os/Looper;

    move-result-object v0

    .line 34
    if-eqz v0, :cond_0

    invoke-virtual {v0}, Landroid/os/Looper;->getThread()Ljava/lang/Thread;

    move-result-object v0

    invoke-static {}, Ljava/lang/Thread;->currentThread()Ljava/lang/Thread;

    move-result-object v1

    if-ne v0, v1, :cond_0

    const/4 v0, 0x1

    goto :goto_0

    :cond_0
    const/4 v0, 0x0

    :goto_0
    return v0
.end method

.method private static declared-synchronized markPending(Landroid/content/Context;Lcom/google/android/apps/inputmethod/libs/hmm/AbstractHmmEngineFactory;Lcom/google/android/apps/inputmethod/libs/hmm/AbstractHmmEngineFactory$MutableDictionaryType;)V
    .locals 1

    const-class v0, Lcom/google/android/inputmethod/pinyin/dictsafety/DictionarySaveCoordinator;

    monitor-enter v0

    .line 50
    :try_start_0
    invoke-static {p1, p2}, Lcom/google/android/inputmethod/pinyin/dictsafety/DictionarySaveCoordinator;->pendingKey(Lcom/google/android/apps/inputmethod/libs/hmm/AbstractHmmEngineFactory;Lcom/google/android/apps/inputmethod/libs/hmm/AbstractHmmEngineFactory$MutableDictionaryType;)Ljava/lang/String;

    move-result-object p1

    .line 51
    sget-object p2, Lcom/google/android/inputmethod/pinyin/dictsafety/DictionarySaveCoordinator;->PENDING:Ljava/util/Set;

    invoke-interface {p2, p1}, Ljava/util/Set;->add(Ljava/lang/Object;)Z
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    .line 53
    :try_start_1
    invoke-static {p0}, Lcom/google/android/inputmethod/pinyin/dictsafety/DictionarySaveCoordinator;->pendingPrefs(Landroid/content/Context;)Landroid/content/SharedPreferences;

    move-result-object p0

    invoke-interface {p0}, Landroid/content/SharedPreferences;->edit()Landroid/content/SharedPreferences$Editor;

    move-result-object p0

    const/4 p2, 0x1

    invoke-interface {p0, p1, p2}, Landroid/content/SharedPreferences$Editor;->putBoolean(Ljava/lang/String;Z)Landroid/content/SharedPreferences$Editor;

    move-result-object p0

    invoke-interface {p0}, Landroid/content/SharedPreferences$Editor;->commit()Z

    move-result p0

    if-nez p0, :cond_0

    .line 54
    const-string p0, "DictionarySave"

    const-string p1, "Could not persist pending dictionary save"

    invoke-static {p0, p1}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;)I
    :try_end_1
    .catch Ljava/lang/RuntimeException; {:try_start_1 .. :try_end_1} :catch_0
    .catchall {:try_start_1 .. :try_end_1} :catchall_0

    .line 58
    :cond_0
    goto :goto_0

    .line 56
    :catch_0
    move-exception p0

    .line 57
    :try_start_2
    const-string p0, "DictionarySave"

    const-string p1, "Could not persist pending dictionary save"

    invoke-static {p0, p1}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;)I
    :try_end_2
    .catchall {:try_start_2 .. :try_end_2} :catchall_0

    .line 59
    :goto_0
    monitor-exit v0

    return-void

    .line 49
    :catchall_0
    move-exception p0

    :try_start_3
    monitor-exit v0
    :try_end_3
    .catchall {:try_start_3 .. :try_end_3} :catchall_0

    throw p0
.end method

.method public static declared-synchronized needsBackgroundSave(Landroid/content/Context;Lcom/google/android/apps/inputmethod/libs/hmm/AbstractHmmEngineFactory;)Z
    .locals 5

    const-class v0, Lcom/google/android/inputmethod/pinyin/dictsafety/DictionarySaveCoordinator;

    monitor-enter v0

    .line 80
    const/4 v1, 0x0

    if-eqz p0, :cond_5

    if-nez p1, :cond_0

    goto :goto_2

    .line 81
    :cond_0
    :try_start_0
    new-instance v2, Ljava/lang/StringBuilder;

    invoke-direct {v2}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {p1}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    move-result-object p1

    invoke-virtual {p1}, Ljava/lang/Class;->getName()Ljava/lang/String;

    move-result-object p1

    invoke-virtual {v2, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p1

    const-string v2, ":"

    invoke-virtual {p1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p1

    invoke-virtual {p1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    .line 82
    sget-object v2, Lcom/google/android/inputmethod/pinyin/dictsafety/DictionarySaveCoordinator;->PENDING:Ljava/util/Set;

    invoke-interface {v2}, Ljava/util/Set;->iterator()Ljava/util/Iterator;

    move-result-object v2

    :goto_0
    invoke-interface {v2}, Ljava/util/Iterator;->hasNext()Z

    move-result v3

    const/4 v4, 0x1

    if-eqz v3, :cond_2

    invoke-interface {v2}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v3

    check-cast v3, Ljava/lang/String;

    .line 83
    invoke-virtual {v3, p1}, Ljava/lang/String;->startsWith(Ljava/lang/String;)Z

    move-result v3
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    if-eqz v3, :cond_1

    monitor-exit v0

    return v4

    .line 84
    :cond_1
    goto :goto_0

    .line 86
    :cond_2
    :try_start_1
    invoke-static {p0}, Lcom/google/android/inputmethod/pinyin/dictsafety/DictionarySaveCoordinator;->pendingPrefs(Landroid/content/Context;)Landroid/content/SharedPreferences;

    move-result-object p0

    invoke-interface {p0}, Landroid/content/SharedPreferences;->getAll()Ljava/util/Map;

    move-result-object p0

    invoke-interface {p0}, Ljava/util/Map;->keySet()Ljava/util/Set;

    move-result-object p0

    invoke-interface {p0}, Ljava/util/Set;->iterator()Ljava/util/Iterator;

    move-result-object p0

    :goto_1
    invoke-interface {p0}, Ljava/util/Iterator;->hasNext()Z

    move-result v2

    if-eqz v2, :cond_4

    invoke-interface {p0}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Ljava/lang/String;

    .line 87
    invoke-virtual {v2, p1}, Ljava/lang/String;->startsWith(Ljava/lang/String;)Z

    move-result v2
    :try_end_1
    .catch Ljava/lang/RuntimeException; {:try_start_1 .. :try_end_1} :catch_0
    .catchall {:try_start_1 .. :try_end_1} :catchall_0

    if-eqz v2, :cond_3

    monitor-exit v0

    return v4

    .line 88
    :cond_3
    goto :goto_1

    .line 91
    :cond_4
    nop

    .line 92
    monitor-exit v0

    return v1

    .line 89
    :catch_0
    move-exception p0

    .line 90
    monitor-exit v0

    return v1

    .line 79
    :catchall_0
    move-exception p0

    :try_start_2
    monitor-exit v0
    :try_end_2
    .catchall {:try_start_2 .. :try_end_2} :catchall_0

    throw p0

    .line 80
    :cond_5
    :goto_2
    monitor-exit v0

    return v1
.end method

.method public static noteMutation()V
    .locals 1

    .line 29
    sget-object v0, Lcom/google/android/inputmethod/pinyin/dictsafety/DictionarySaveCoordinator;->STATE_VERSION:Ljava/util/concurrent/atomic/AtomicLong;

    invoke-virtual {v0}, Ljava/util/concurrent/atomic/AtomicLong;->incrementAndGet()J

    .line 30
    return-void
.end method

.method private static pendingKey(Lcom/google/android/apps/inputmethod/libs/hmm/AbstractHmmEngineFactory;Lcom/google/android/apps/inputmethod/libs/hmm/AbstractHmmEngineFactory$MutableDictionaryType;)Ljava/lang/String;
    .locals 1

    .line 38
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {p0}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    move-result-object p0

    invoke-virtual {p0}, Ljava/lang/Class;->getName()Ljava/lang/String;

    move-result-object p0

    invoke-virtual {v0, p0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p0

    const-string v0, ":"

    invoke-virtual {p0, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p0

    invoke-virtual {p1}, Lcom/google/android/apps/inputmethod/libs/hmm/AbstractHmmEngineFactory$MutableDictionaryType;->name()Ljava/lang/String;

    move-result-object p1

    invoke-virtual {p0, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p0

    invoke-virtual {p0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p0

    return-object p0
.end method

.method private static pendingPrefs(Landroid/content/Context;)Landroid/content/SharedPreferences;
    .locals 2

    .line 42
    sget v0, Landroid/os/Build$VERSION;->SDK_INT:I

    const/16 v1, 0x18

    if-lt v0, v1, :cond_0

    .line 43
    invoke-virtual {p0}, Landroid/content/Context;->createDeviceProtectedStorageContext()Landroid/content/Context;

    move-result-object p0

    .line 45
    :cond_0
    const-string v0, "dictionary_save_pending"

    const/4 v1, 0x0

    invoke-virtual {p0, v0, v1}, Landroid/content/Context;->getSharedPreferences(Ljava/lang/String;I)Landroid/content/SharedPreferences;

    move-result-object p0

    return-object p0
.end method

.method public static saveDictionary(Landroid/content/Context;Lcom/google/android/apps/inputmethod/libs/hmm/AbstractHmmEngineFactory;Lcom/google/android/apps/inputmethod/libs/hmm/AbstractHmmEngineFactory$MutableDictionaryType;)V
    .locals 5

    .line 97
    if-eqz p0, :cond_5

    if-eqz p1, :cond_5

    if-nez p2, :cond_0

    goto :goto_3

    .line 98
    :cond_0
    invoke-virtual {p1, p2}, Lcom/google/android/apps/inputmethod/libs/hmm/AbstractHmmEngineFactory;->getMutableDictionaryFileName(Lcom/google/android/apps/inputmethod/libs/hmm/AbstractHmmEngineFactory$MutableDictionaryType;)Ljava/lang/String;

    move-result-object v0

    if-nez v0, :cond_1

    return-void

    .line 99
    :cond_1
    sget-object v0, Lcom/google/android/apps/inputmethod/libs/hmm/AbstractHmmEngineFactory$MutableDictionaryType;->USER_DICTIONARY:Lcom/google/android/apps/inputmethod/libs/hmm/AbstractHmmEngineFactory$MutableDictionaryType;

    if-ne p2, v0, :cond_2

    const/4 v0, 0x1

    goto :goto_0

    :cond_2
    const/4 v0, 0x0

    .line 100
    :goto_0
    if-eqz v0, :cond_3

    const v1, 0x7a120

    goto :goto_1

    :cond_3
    const/16 v1, 0x2710

    :goto_1
    int-to-double v1, v1

    const-wide v3, 0x3feccccccccccccdL    # 0.9

    invoke-static {v1, v2}, Ljava/lang/Double;->isNaN(D)Z

    mul-double v1, v1, v3

    double-to-int v1, v1

    .line 101
    invoke-static {}, Lcom/google/android/inputmethod/pinyin/dictsafety/DictionarySaveCoordinator;->isMainThread()Z

    move-result v2

    if-eqz v2, :cond_4

    .line 102
    invoke-static {p0, p1, p2, v1, v0}, Lcom/google/android/inputmethod/pinyin/dictsafety/DictionarySaveCoordinator;->saveOnMainThread(Landroid/content/Context;Lcom/google/android/apps/inputmethod/libs/hmm/AbstractHmmEngineFactory;Lcom/google/android/apps/inputmethod/libs/hmm/AbstractHmmEngineFactory$MutableDictionaryType;IZ)V

    goto :goto_2

    .line 104
    :cond_4
    invoke-static {p0, p1, p2, v1, v0}, Lcom/google/android/inputmethod/pinyin/dictsafety/DictionarySaveCoordinator;->saveInBackground(Landroid/content/Context;Lcom/google/android/apps/inputmethod/libs/hmm/AbstractHmmEngineFactory;Lcom/google/android/apps/inputmethod/libs/hmm/AbstractHmmEngineFactory$MutableDictionaryType;IZ)V

    .line 106
    :goto_2
    return-void

    .line 97
    :cond_5
    :goto_3
    return-void
.end method

.method private static saveInBackground(Landroid/content/Context;Lcom/google/android/apps/inputmethod/libs/hmm/AbstractHmmEngineFactory;Lcom/google/android/apps/inputmethod/libs/hmm/AbstractHmmEngineFactory$MutableDictionaryType;IZ)V
    .locals 10

    .line 165
    sget-object v0, Lcom/google/android/inputmethod/pinyin/dictsafety/DictionarySaveCoordinator;->COMPACTION_LOCK:Ljava/lang/Object;

    monitor-enter v0

    .line 166
    nop

    .line 169
    const/4 v1, 0x0

    :try_start_0
    sget-object v2, Lcom/google/android/apps/inputmethod/libs/hmm/SaveDictionaryTask;->sSaveLock:Ljava/lang/Object;

    monitor-enter v2
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_6

    .line 170
    :try_start_1
    sget-object v3, Lcom/google/android/inputmethod/pinyin/dictsafety/DictionarySaveCoordinator;->STATE_VERSION:Ljava/util/concurrent/atomic/AtomicLong;

    invoke-virtual {v3}, Ljava/util/concurrent/atomic/AtomicLong;->get()J

    move-result-wide v3

    .line 171
    new-instance v5, Lcom/google/android/apps/inputmethod/libs/hmm/DictionaryAccessor;

    invoke-direct {v5, p0, p1, p2}, Lcom/google/android/apps/inputmethod/libs/hmm/DictionaryAccessor;-><init>(Landroid/content/Context;Lcom/google/android/apps/inputmethod/libs/hmm/AbstractHmmEngineFactory;Lcom/google/android/apps/inputmethod/libs/hmm/AbstractHmmEngineFactory$MutableDictionaryType;)V
    :try_end_1
    .catchall {:try_start_1 .. :try_end_1} :catchall_5

    .line 172
    :try_start_2
    invoke-virtual {v5}, Lcom/google/android/apps/inputmethod/libs/hmm/DictionaryAccessor;->duplicateDictionary()Z

    move-result v6

    if-nez v6, :cond_0

    monitor-exit v2
    :try_end_2
    .catchall {:try_start_2 .. :try_end_2} :catchall_4

    .line 229
    nop

    .line 231
    :try_start_3
    invoke-virtual {v5}, Lcom/google/android/apps/inputmethod/libs/hmm/DictionaryAccessor;->close()V
    :try_end_3
    .catch Ljava/lang/RuntimeException; {:try_start_3 .. :try_end_3} :catch_0
    .catchall {:try_start_3 .. :try_end_3} :catchall_7

    .line 233
    goto :goto_0

    .line 232
    :catch_0
    move-exception p0

    .line 233
    :goto_0
    :try_start_4
    monitor-exit v0
    :try_end_4
    .catchall {:try_start_4 .. :try_end_4} :catchall_7

    .line 172
    return-void

    .line 173
    :cond_0
    :try_start_5
    monitor-exit v2
    :try_end_5
    .catchall {:try_start_5 .. :try_end_5} :catchall_4

    .line 174
    const/4 v2, 0x0

    if-eqz p4, :cond_1

    :try_start_6
    const-string p4, "bdt"

    .line 175
    invoke-virtual {p1}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    move-result-object v6

    invoke-virtual {v6}, Ljava/lang/Class;->getName()Ljava/lang/String;

    move-result-object v6

    invoke-virtual {p4, v6}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result p4

    if-eqz p4, :cond_1

    const/4 p4, 0x1

    goto :goto_1

    .line 229
    :catchall_0
    move-exception p0

    move-object v1, v5

    goto/16 :goto_e

    .line 175
    :cond_1
    const/4 p4, 0x0

    .line 176
    :goto_1
    if-eqz p4, :cond_2

    invoke-virtual {v5}, Lcom/google/android/apps/inputmethod/libs/hmm/DictionaryAccessor;->getDictionaryCount()I

    move-result v6
    :try_end_6
    .catchall {:try_start_6 .. :try_end_6} :catchall_0

    goto :goto_2

    :cond_2
    const/4 v6, 0x0

    .line 178
    :goto_2
    :try_start_7
    invoke-virtual {v5, p3}, Lcom/google/android/apps/inputmethod/libs/hmm/DictionaryAccessor;->compact(I)V
    :try_end_7
    .catch Ljava/lang/RuntimeException; {:try_start_7 .. :try_end_7} :catch_6
    .catchall {:try_start_7 .. :try_end_7} :catchall_0

    .line 183
    nop

    .line 184
    :try_start_8
    sget-object p3, Lcom/google/android/apps/inputmethod/libs/hmm/SaveDictionaryTask;->sSaveLock:Ljava/lang/Object;

    monitor-enter p3
    :try_end_8
    .catchall {:try_start_8 .. :try_end_8} :catchall_0

    .line 185
    :try_start_9
    sget-object v7, Lcom/google/android/inputmethod/pinyin/dictsafety/DictionarySaveCoordinator;->STATE_VERSION:Ljava/util/concurrent/atomic/AtomicLong;

    invoke-virtual {v7}, Ljava/util/concurrent/atomic/AtomicLong;->get()J

    move-result-wide v7

    cmp-long v9, v7, v3

    if-eqz v9, :cond_3

    .line 186
    invoke-static {p0, p1, p2}, Lcom/google/android/inputmethod/pinyin/dictsafety/DictionarySaveCoordinator;->markPending(Landroid/content/Context;Lcom/google/android/apps/inputmethod/libs/hmm/AbstractHmmEngineFactory;Lcom/google/android/apps/inputmethod/libs/hmm/AbstractHmmEngineFactory$MutableDictionaryType;)V

    .line 187
    monitor-exit p3
    :try_end_9
    .catchall {:try_start_9 .. :try_end_9} :catchall_2

    .line 229
    nop

    .line 231
    :try_start_a
    invoke-virtual {v5}, Lcom/google/android/apps/inputmethod/libs/hmm/DictionaryAccessor;->close()V
    :try_end_a
    .catch Ljava/lang/RuntimeException; {:try_start_a .. :try_end_a} :catch_1
    .catchall {:try_start_a .. :try_end_a} :catchall_7

    .line 233
    goto :goto_3

    .line 232
    :catch_1
    move-exception p0

    .line 233
    :goto_3
    :try_start_b
    monitor-exit v0
    :try_end_b
    .catchall {:try_start_b .. :try_end_b} :catchall_7

    .line 187
    return-void

    .line 189
    :cond_3
    nop

    .line 190
    if-eqz p4, :cond_4

    .line 191
    :try_start_c
    invoke-virtual {v5}, Lcom/google/android/apps/inputmethod/libs/hmm/DictionaryAccessor;->getDictionaryCount()I

    move-result p4

    .line 192
    if-ge p4, v6, :cond_4

    .line 193
    invoke-static {p0, v6, p4}, Lcom/google/android/inputmethod/pinyin/dictsafety/DictionaryCompactionGuard;->record(Landroid/content/Context;II)Lcom/google/android/inputmethod/pinyin/dictsafety/DictionaryCompactionGuard$Recorded;

    move-result-object p4

    .line 194
    if-nez p4, :cond_5

    .line 195
    invoke-static {p0, p1, p2}, Lcom/google/android/inputmethod/pinyin/dictsafety/DictionarySaveCoordinator;->markPending(Landroid/content/Context;Lcom/google/android/apps/inputmethod/libs/hmm/AbstractHmmEngineFactory;Lcom/google/android/apps/inputmethod/libs/hmm/AbstractHmmEngineFactory$MutableDictionaryType;)V

    .line 196
    monitor-exit p3
    :try_end_c
    .catchall {:try_start_c .. :try_end_c} :catchall_2

    .line 229
    nop

    .line 231
    :try_start_d
    invoke-virtual {v5}, Lcom/google/android/apps/inputmethod/libs/hmm/DictionaryAccessor;->close()V
    :try_end_d
    .catch Ljava/lang/RuntimeException; {:try_start_d .. :try_end_d} :catch_2
    .catchall {:try_start_d .. :try_end_d} :catchall_7

    .line 233
    goto :goto_4

    .line 232
    :catch_2
    move-exception p0

    .line 233
    :goto_4
    :try_start_e
    monitor-exit v0
    :try_end_e
    .catchall {:try_start_e .. :try_end_e} :catchall_7

    .line 196
    return-void

    .line 200
    :cond_4
    move-object p4, v1

    :cond_5
    nop

    .line 202
    :try_start_f
    invoke-virtual {v5}, Lcom/google/android/apps/inputmethod/libs/hmm/DictionaryAccessor;->persist()Z

    move-result v2
    :try_end_f
    .catch Ljava/lang/RuntimeException; {:try_start_f .. :try_end_f} :catch_3
    .catchall {:try_start_f .. :try_end_f} :catchall_2

    .line 205
    goto :goto_5

    .line 203
    :catch_3
    move-exception v3

    .line 204
    :try_start_10
    const-string v3, "DictionarySave"

    const-string v4, "Could not persist dictionary"

    invoke-static {v3, v4}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;)I

    .line 206
    :goto_5
    if-nez v2, :cond_6

    if-eqz p4, :cond_6

    iget-object v3, p4, Lcom/google/android/inputmethod/pinyin/dictsafety/DictionaryCompactionGuard$Recorded;->id:Ljava/lang/String;

    invoke-virtual {v3}, Ljava/lang/String;->isEmpty()Z

    move-result v3

    if-nez v3, :cond_6

    .line 207
    invoke-static {p0, p4}, Lcom/google/android/inputmethod/pinyin/dictsafety/DictionaryCompactionGuard;->discard(Landroid/content/Context;Lcom/google/android/inputmethod/pinyin/dictsafety/DictionaryCompactionGuard$Recorded;)V
    :try_end_10
    .catchall {:try_start_10 .. :try_end_10} :catchall_2

    .line 210
    :cond_6
    :try_start_11
    invoke-virtual {v5}, Lcom/google/android/apps/inputmethod/libs/hmm/DictionaryAccessor;->close()V
    :try_end_11
    .catch Ljava/lang/RuntimeException; {:try_start_11 .. :try_end_11} :catch_4
    .catchall {:try_start_11 .. :try_end_11} :catchall_1

    .line 214
    :goto_6
    nop

    .line 215
    goto :goto_7

    .line 214
    :catchall_1
    move-exception p0

    goto :goto_a

    .line 211
    :catch_4
    move-exception p4

    .line 212
    :try_start_12
    const-string p4, "DictionarySave"

    const-string v3, "Could not close dictionary accessor"

    invoke-static {p4, v3}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;)I
    :try_end_12
    .catchall {:try_start_12 .. :try_end_12} :catchall_1

    goto :goto_6

    .line 217
    :goto_7
    :try_start_13
    invoke-virtual {p1, p2}, Lcom/google/android/apps/inputmethod/libs/hmm/AbstractHmmEngineFactory;->refreshMutableDictionaryData(Lcom/google/android/apps/inputmethod/libs/hmm/AbstractHmmEngineFactory$MutableDictionaryType;)V
    :try_end_13
    .catch Ljava/lang/RuntimeException; {:try_start_13 .. :try_end_13} :catch_5
    .catchall {:try_start_13 .. :try_end_13} :catchall_3

    .line 220
    goto :goto_8

    .line 218
    :catch_5
    move-exception p4

    .line 219
    :try_start_14
    const-string p4, "DictionarySave"

    const-string v3, "Could not refresh dictionary data"

    invoke-static {p4, v3}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;)I

    .line 221
    :goto_8
    invoke-static {}, Lcom/google/android/inputmethod/pinyin/dictsafety/DictionarySaveCoordinator;->noteMutation()V

    .line 222
    if-eqz v2, :cond_7

    .line 223
    invoke-static {p0, p1, p2}, Lcom/google/android/inputmethod/pinyin/dictsafety/DictionarySaveCoordinator;->clearPending(Landroid/content/Context;Lcom/google/android/apps/inputmethod/libs/hmm/AbstractHmmEngineFactory;Lcom/google/android/apps/inputmethod/libs/hmm/AbstractHmmEngineFactory$MutableDictionaryType;)V

    goto :goto_9

    .line 225
    :cond_7
    invoke-static {p0, p1, p2}, Lcom/google/android/inputmethod/pinyin/dictsafety/DictionarySaveCoordinator;->markPending(Landroid/content/Context;Lcom/google/android/apps/inputmethod/libs/hmm/AbstractHmmEngineFactory;Lcom/google/android/apps/inputmethod/libs/hmm/AbstractHmmEngineFactory$MutableDictionaryType;)V

    .line 227
    :goto_9
    monitor-exit p3
    :try_end_14
    .catchall {:try_start_14 .. :try_end_14} :catchall_3

    .line 229
    nop

    .line 236
    :try_start_15
    monitor-exit v0
    :try_end_15
    .catchall {:try_start_15 .. :try_end_15} :catchall_7

    .line 237
    return-void

    .line 215
    :goto_a
    :try_start_16
    throw p0

    .line 227
    :catchall_2
    move-exception p0

    move-object v1, v5

    :goto_b
    monitor-exit p3
    :try_end_16
    .catchall {:try_start_16 .. :try_end_16} :catchall_3

    :try_start_17
    throw p0
    :try_end_17
    .catchall {:try_start_17 .. :try_end_17} :catchall_6

    :catchall_3
    move-exception p0

    goto :goto_b

    .line 179
    :catch_6
    move-exception p3

    .line 180
    :try_start_18
    invoke-static {p0, p1, p2}, Lcom/google/android/inputmethod/pinyin/dictsafety/DictionarySaveCoordinator;->markPending(Landroid/content/Context;Lcom/google/android/apps/inputmethod/libs/hmm/AbstractHmmEngineFactory;Lcom/google/android/apps/inputmethod/libs/hmm/AbstractHmmEngineFactory$MutableDictionaryType;)V

    .line 181
    const-string p0, "DictionarySave"

    const-string p1, "Could not compact dictionary"

    invoke-static {p0, p1}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;)I
    :try_end_18
    .catchall {:try_start_18 .. :try_end_18} :catchall_0

    .line 229
    nop

    .line 231
    :try_start_19
    invoke-virtual {v5}, Lcom/google/android/apps/inputmethod/libs/hmm/DictionaryAccessor;->close()V
    :try_end_19
    .catch Ljava/lang/RuntimeException; {:try_start_19 .. :try_end_19} :catch_7
    .catchall {:try_start_19 .. :try_end_19} :catchall_7

    .line 233
    goto :goto_c

    .line 232
    :catch_7
    move-exception p0

    .line 233
    :goto_c
    :try_start_1a
    monitor-exit v0
    :try_end_1a
    .catchall {:try_start_1a .. :try_end_1a} :catchall_7

    .line 182
    return-void

    .line 173
    :catchall_4
    move-exception p0

    move-object v1, v5

    goto :goto_d

    :catchall_5
    move-exception p0

    :goto_d
    :try_start_1b
    monitor-exit v2
    :try_end_1b
    .catchall {:try_start_1b .. :try_end_1b} :catchall_5

    :try_start_1c
    throw p0
    :try_end_1c
    .catchall {:try_start_1c .. :try_end_1c} :catchall_6

    .line 229
    :catchall_6
    move-exception p0

    :goto_e
    if-eqz v1, :cond_8

    .line 231
    :try_start_1d
    invoke-virtual {v1}, Lcom/google/android/apps/inputmethod/libs/hmm/DictionaryAccessor;->close()V
    :try_end_1d
    .catch Ljava/lang/RuntimeException; {:try_start_1d .. :try_end_1d} :catch_8
    .catchall {:try_start_1d .. :try_end_1d} :catchall_7

    .line 233
    goto :goto_f

    .line 232
    :catch_8
    move-exception p1

    .line 235
    :cond_8
    :goto_f
    :try_start_1e
    throw p0

    .line 236
    :catchall_7
    move-exception p0

    monitor-exit v0
    :try_end_1e
    .catchall {:try_start_1e .. :try_end_1e} :catchall_7

    goto :goto_11

    :goto_10
    throw p0

    :goto_11
    goto :goto_10
.end method

.method private static saveOnMainThread(Landroid/content/Context;Lcom/google/android/apps/inputmethod/libs/hmm/AbstractHmmEngineFactory;Lcom/google/android/apps/inputmethod/libs/hmm/AbstractHmmEngineFactory$MutableDictionaryType;IZ)V
    .locals 5

    .line 110
    nop

    .line 111
    nop

    .line 112
    sget-object v0, Lcom/google/android/apps/inputmethod/libs/hmm/SaveDictionaryTask;->sSaveLock:Ljava/lang/Object;

    monitor-enter v0

    .line 113
    nop

    .line 115
    const/4 v1, 0x0

    :try_start_0
    new-instance v2, Lcom/google/android/apps/inputmethod/libs/hmm/DictionaryAccessor;

    invoke-direct {v2, p0, p1, p2}, Lcom/google/android/apps/inputmethod/libs/hmm/DictionaryAccessor;-><init>(Landroid/content/Context;Lcom/google/android/apps/inputmethod/libs/hmm/AbstractHmmEngineFactory;Lcom/google/android/apps/inputmethod/libs/hmm/AbstractHmmEngineFactory$MutableDictionaryType;)V
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_2

    .line 116
    :try_start_1
    invoke-virtual {v2}, Lcom/google/android/apps/inputmethod/libs/hmm/DictionaryAccessor;->duplicateDictionary()Z

    move-result v3
    :try_end_1
    .catchall {:try_start_1 .. :try_end_1} :catchall_1

    if-nez v3, :cond_0

    .line 146
    nop

    .line 148
    :try_start_2
    invoke-virtual {v2}, Lcom/google/android/apps/inputmethod/libs/hmm/DictionaryAccessor;->close()V
    :try_end_2
    .catch Ljava/lang/RuntimeException; {:try_start_2 .. :try_end_2} :catch_0
    .catchall {:try_start_2 .. :try_end_2} :catchall_3

    .line 150
    goto :goto_0

    .line 149
    :catch_0
    move-exception p0

    .line 150
    :goto_0
    :try_start_3
    monitor-exit v0
    :try_end_3
    .catchall {:try_start_3 .. :try_end_3} :catchall_3

    .line 116
    return-void

    .line 117
    :cond_0
    const/4 v3, 0x0

    if-nez p4, :cond_2

    :try_start_4
    invoke-virtual {v2}, Lcom/google/android/apps/inputmethod/libs/hmm/DictionaryAccessor;->getDictionarySize()I

    move-result p4

    if-le p4, p3, :cond_1

    goto :goto_1

    .line 120
    :cond_1
    invoke-virtual {v2, p3}, Lcom/google/android/apps/inputmethod/libs/hmm/DictionaryAccessor;->compact(I)V
    :try_end_4
    .catchall {:try_start_4 .. :try_end_4} :catchall_1

    const/4 p3, 0x0

    goto :goto_2

    .line 118
    :cond_2
    :goto_1
    const/4 p3, 0x1

    .line 123
    :goto_2
    :try_start_5
    invoke-virtual {v2}, Lcom/google/android/apps/inputmethod/libs/hmm/DictionaryAccessor;->persist()Z

    move-result v3
    :try_end_5
    .catch Ljava/lang/RuntimeException; {:try_start_5 .. :try_end_5} :catch_1
    .catchall {:try_start_5 .. :try_end_5} :catchall_1

    .line 126
    goto :goto_3

    .line 124
    :catch_1
    move-exception p4

    .line 125
    :try_start_6
    const-string p4, "DictionarySave"

    const-string v4, "Could not persist dictionary"

    invoke-static {p4, v4}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;)I
    :try_end_6
    .catchall {:try_start_6 .. :try_end_6} :catchall_1

    .line 128
    :goto_3
    :try_start_7
    invoke-virtual {v2}, Lcom/google/android/apps/inputmethod/libs/hmm/DictionaryAccessor;->close()V
    :try_end_7
    .catch Ljava/lang/RuntimeException; {:try_start_7 .. :try_end_7} :catch_2
    .catchall {:try_start_7 .. :try_end_7} :catchall_0

    .line 132
    :goto_4
    nop

    .line 133
    goto :goto_5

    .line 132
    :catchall_0
    move-exception p0

    goto :goto_a

    .line 129
    :catch_2
    move-exception p4

    .line 130
    :try_start_8
    const-string p4, "DictionarySave"

    const-string v2, "Could not close dictionary accessor"

    invoke-static {p4, v2}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;)I
    :try_end_8
    .catchall {:try_start_8 .. :try_end_8} :catchall_0

    goto :goto_4

    .line 135
    :goto_5
    :try_start_9
    invoke-virtual {p1, p2}, Lcom/google/android/apps/inputmethod/libs/hmm/AbstractHmmEngineFactory;->refreshMutableDictionaryData(Lcom/google/android/apps/inputmethod/libs/hmm/AbstractHmmEngineFactory$MutableDictionaryType;)V
    :try_end_9
    .catch Ljava/lang/RuntimeException; {:try_start_9 .. :try_end_9} :catch_3
    .catchall {:try_start_9 .. :try_end_9} :catchall_2

    .line 138
    goto :goto_6

    .line 136
    :catch_3
    move-exception p4

    .line 137
    :try_start_a
    const-string p4, "DictionarySave"

    const-string v2, "Could not refresh dictionary data"

    invoke-static {p4, v2}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;)I

    .line 139
    :goto_6
    invoke-static {}, Lcom/google/android/inputmethod/pinyin/dictsafety/DictionarySaveCoordinator;->noteMutation()V

    .line 140
    if-nez p3, :cond_4

    if-nez v3, :cond_3

    goto :goto_7

    .line 143
    :cond_3
    invoke-static {p0, p1, p2}, Lcom/google/android/inputmethod/pinyin/dictsafety/DictionarySaveCoordinator;->clearPending(Landroid/content/Context;Lcom/google/android/apps/inputmethod/libs/hmm/AbstractHmmEngineFactory;Lcom/google/android/apps/inputmethod/libs/hmm/AbstractHmmEngineFactory$MutableDictionaryType;)V

    goto :goto_8

    .line 141
    :cond_4
    :goto_7
    invoke-static {p0, p1, p2}, Lcom/google/android/inputmethod/pinyin/dictsafety/DictionarySaveCoordinator;->markPending(Landroid/content/Context;Lcom/google/android/apps/inputmethod/libs/hmm/AbstractHmmEngineFactory;Lcom/google/android/apps/inputmethod/libs/hmm/AbstractHmmEngineFactory$MutableDictionaryType;)V
    :try_end_a
    .catchall {:try_start_a .. :try_end_a} :catchall_2

    .line 146
    :goto_8
    nop

    .line 153
    :try_start_b
    monitor-exit v0
    :try_end_b
    .catchall {:try_start_b .. :try_end_b} :catchall_3

    .line 154
    if-nez p3, :cond_5

    if-nez v3, :cond_6

    .line 156
    :cond_5
    :try_start_c
    invoke-static {p0, p1}, Lcom/google/android/apps/inputmethod/libs/hmm/SaveDictionaryTask;->launchTaskIfNeeded(Landroid/content/Context;Lcom/google/android/apps/inputmethod/libs/hmm/AbstractHmmEngineFactory;)V
    :try_end_c
    .catch Ljava/lang/RuntimeException; {:try_start_c .. :try_end_c} :catch_4

    .line 159
    goto :goto_9

    .line 157
    :catch_4
    move-exception p0

    .line 158
    const-string p0, "DictionarySave"

    const-string p1, "Could not launch pending dictionary save"

    invoke-static {p0, p1}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;)I

    .line 161
    :cond_6
    :goto_9
    return-void

    .line 133
    :goto_a
    :try_start_d
    throw p0
    :try_end_d
    .catchall {:try_start_d .. :try_end_d} :catchall_2

    .line 146
    :catchall_1
    move-exception p0

    move-object v1, v2

    goto :goto_b

    :catchall_2
    move-exception p0

    :goto_b
    if-eqz v1, :cond_7

    .line 148
    :try_start_e
    invoke-virtual {v1}, Lcom/google/android/apps/inputmethod/libs/hmm/DictionaryAccessor;->close()V
    :try_end_e
    .catch Ljava/lang/RuntimeException; {:try_start_e .. :try_end_e} :catch_5
    .catchall {:try_start_e .. :try_end_e} :catchall_3

    .line 150
    goto :goto_c

    .line 149
    :catch_5
    move-exception p1

    .line 152
    :cond_7
    :goto_c
    :try_start_f
    throw p0

    .line 153
    :catchall_3
    move-exception p0

    monitor-exit v0
    :try_end_f
    .catchall {:try_start_f .. :try_end_f} :catchall_3

    goto :goto_e

    :goto_d
    throw p0

    :goto_e
    goto :goto_d
.end method
