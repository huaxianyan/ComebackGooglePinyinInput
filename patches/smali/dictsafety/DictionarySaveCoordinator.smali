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


# direct methods
.method static constructor <clinit>()V
    .locals 1

    .line 21
    new-instance v0, Ljava/util/concurrent/atomic/AtomicLong;

    invoke-direct {v0}, Ljava/util/concurrent/atomic/AtomicLong;-><init>()V

    sput-object v0, Lcom/google/android/inputmethod/pinyin/dictsafety/DictionarySaveCoordinator;->STATE_VERSION:Ljava/util/concurrent/atomic/AtomicLong;

    .line 22
    new-instance v0, Ljava/lang/Object;

    invoke-direct {v0}, Ljava/lang/Object;-><init>()V

    sput-object v0, Lcom/google/android/inputmethod/pinyin/dictsafety/DictionarySaveCoordinator;->COMPACTION_LOCK:Ljava/lang/Object;

    .line 23
    new-instance v0, Ljava/util/HashSet;

    invoke-direct {v0}, Ljava/util/HashSet;-><init>()V

    sput-object v0, Lcom/google/android/inputmethod/pinyin/dictsafety/DictionarySaveCoordinator;->PENDING:Ljava/util/Set;

    return-void
.end method

.method private constructor <init>()V
    .locals 0

    .line 25
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method

.method private static declared-synchronized clearPending(Landroid/content/Context;Lcom/google/android/apps/inputmethod/libs/hmm/AbstractHmmEngineFactory;Lcom/google/android/apps/inputmethod/libs/hmm/AbstractHmmEngineFactory$MutableDictionaryType;)V
    .locals 1

    const-class v0, Lcom/google/android/inputmethod/pinyin/dictsafety/DictionarySaveCoordinator;

    monitor-enter v0

    .line 60
    :try_start_0
    invoke-static {p1, p2}, Lcom/google/android/inputmethod/pinyin/dictsafety/DictionarySaveCoordinator;->pendingKey(Lcom/google/android/apps/inputmethod/libs/hmm/AbstractHmmEngineFactory;Lcom/google/android/apps/inputmethod/libs/hmm/AbstractHmmEngineFactory$MutableDictionaryType;)Ljava/lang/String;

    move-result-object p1

    .line 61
    sget-object p2, Lcom/google/android/inputmethod/pinyin/dictsafety/DictionarySaveCoordinator;->PENDING:Ljava/util/Set;

    invoke-interface {p2, p1}, Ljava/util/Set;->remove(Ljava/lang/Object;)Z
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    .line 63
    :try_start_1
    invoke-static {p0}, Lcom/google/android/inputmethod/pinyin/dictsafety/DictionarySaveCoordinator;->pendingPrefs(Landroid/content/Context;)Landroid/content/SharedPreferences;

    move-result-object p0

    invoke-interface {p0}, Landroid/content/SharedPreferences;->edit()Landroid/content/SharedPreferences$Editor;

    move-result-object p0

    invoke-interface {p0, p1}, Landroid/content/SharedPreferences$Editor;->remove(Ljava/lang/String;)Landroid/content/SharedPreferences$Editor;

    move-result-object p0

    invoke-interface {p0}, Landroid/content/SharedPreferences$Editor;->commit()Z
    :try_end_1
    .catch Ljava/lang/RuntimeException; {:try_start_1 .. :try_end_1} :catch_0
    .catchall {:try_start_1 .. :try_end_1} :catchall_0

    .line 66
    goto :goto_0

    .line 64
    :catch_0
    move-exception p0

    .line 65
    :try_start_2
    const-string p0, "DictionarySave"

    const-string p1, "Could not clear pending dictionary save"

    invoke-static {p0, p1}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;)I
    :try_end_2
    .catchall {:try_start_2 .. :try_end_2} :catchall_0

    .line 67
    :goto_0
    monitor-exit v0

    return-void

    .line 59
    :catchall_0
    move-exception p0

    :try_start_3
    monitor-exit v0
    :try_end_3
    .catchall {:try_start_3 .. :try_end_3} :catchall_0

    throw p0
.end method

.method private static isMainThread()Z
    .locals 2

    .line 32
    invoke-static {}, Landroid/os/Looper;->getMainLooper()Landroid/os/Looper;

    move-result-object v0

    .line 33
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

    .line 49
    :try_start_0
    invoke-static {p1, p2}, Lcom/google/android/inputmethod/pinyin/dictsafety/DictionarySaveCoordinator;->pendingKey(Lcom/google/android/apps/inputmethod/libs/hmm/AbstractHmmEngineFactory;Lcom/google/android/apps/inputmethod/libs/hmm/AbstractHmmEngineFactory$MutableDictionaryType;)Ljava/lang/String;

    move-result-object p1

    .line 50
    sget-object p2, Lcom/google/android/inputmethod/pinyin/dictsafety/DictionarySaveCoordinator;->PENDING:Ljava/util/Set;

    invoke-interface {p2, p1}, Ljava/util/Set;->add(Ljava/lang/Object;)Z
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    .line 52
    :try_start_1
    invoke-static {p0}, Lcom/google/android/inputmethod/pinyin/dictsafety/DictionarySaveCoordinator;->pendingPrefs(Landroid/content/Context;)Landroid/content/SharedPreferences;

    move-result-object p0

    invoke-interface {p0}, Landroid/content/SharedPreferences;->edit()Landroid/content/SharedPreferences$Editor;

    move-result-object p0

    const/4 p2, 0x1

    invoke-interface {p0, p1, p2}, Landroid/content/SharedPreferences$Editor;->putBoolean(Ljava/lang/String;Z)Landroid/content/SharedPreferences$Editor;

    move-result-object p0

    invoke-interface {p0}, Landroid/content/SharedPreferences$Editor;->commit()Z
    :try_end_1
    .catch Ljava/lang/RuntimeException; {:try_start_1 .. :try_end_1} :catch_0
    .catchall {:try_start_1 .. :try_end_1} :catchall_0

    .line 55
    goto :goto_0

    .line 53
    :catch_0
    move-exception p0

    .line 54
    :try_start_2
    const-string p0, "DictionarySave"

    const-string p1, "Could not persist pending dictionary save"

    invoke-static {p0, p1}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;)I
    :try_end_2
    .catchall {:try_start_2 .. :try_end_2} :catchall_0

    .line 56
    :goto_0
    monitor-exit v0

    return-void

    .line 48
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

    .line 71
    const/4 v1, 0x0

    if-eqz p0, :cond_5

    if-nez p1, :cond_0

    goto :goto_2

    .line 72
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

    .line 73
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

    .line 74
    invoke-virtual {v3, p1}, Ljava/lang/String;->startsWith(Ljava/lang/String;)Z

    move-result v3
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    if-eqz v3, :cond_1

    monitor-exit v0

    return v4

    .line 75
    :cond_1
    goto :goto_0

    .line 77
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

    .line 78
    invoke-virtual {v2, p1}, Ljava/lang/String;->startsWith(Ljava/lang/String;)Z

    move-result v2
    :try_end_1
    .catch Ljava/lang/RuntimeException; {:try_start_1 .. :try_end_1} :catch_0
    .catchall {:try_start_1 .. :try_end_1} :catchall_0

    if-eqz v2, :cond_3

    monitor-exit v0

    return v4

    .line 79
    :cond_3
    goto :goto_1

    .line 82
    :cond_4
    nop

    .line 83
    monitor-exit v0

    return v1

    .line 80
    :catch_0
    move-exception p0

    .line 81
    monitor-exit v0

    return v1

    .line 70
    :catchall_0
    move-exception p0

    :try_start_2
    monitor-exit v0
    :try_end_2
    .catchall {:try_start_2 .. :try_end_2} :catchall_0

    throw p0

    .line 71
    :cond_5
    :goto_2
    monitor-exit v0

    return v1
.end method

.method public static noteMutation()V
    .locals 1

    .line 28
    sget-object v0, Lcom/google/android/inputmethod/pinyin/dictsafety/DictionarySaveCoordinator;->STATE_VERSION:Ljava/util/concurrent/atomic/AtomicLong;

    invoke-virtual {v0}, Ljava/util/concurrent/atomic/AtomicLong;->incrementAndGet()J

    .line 29
    return-void
.end method

.method private static pendingKey(Lcom/google/android/apps/inputmethod/libs/hmm/AbstractHmmEngineFactory;Lcom/google/android/apps/inputmethod/libs/hmm/AbstractHmmEngineFactory$MutableDictionaryType;)Ljava/lang/String;
    .locals 1

    .line 37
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

    .line 41
    sget v0, Landroid/os/Build$VERSION;->SDK_INT:I

    const/16 v1, 0x18

    if-lt v0, v1, :cond_0

    .line 42
    invoke-virtual {p0}, Landroid/content/Context;->createDeviceProtectedStorageContext()Landroid/content/Context;

    move-result-object p0

    .line 44
    :cond_0
    const-string v0, "dictionary_save_pending"

    const/4 v1, 0x0

    invoke-virtual {p0, v0, v1}, Landroid/content/Context;->getSharedPreferences(Ljava/lang/String;I)Landroid/content/SharedPreferences;

    move-result-object p0

    return-object p0
.end method

.method public static saveDictionary(Landroid/content/Context;Lcom/google/android/apps/inputmethod/libs/hmm/AbstractHmmEngineFactory;Lcom/google/android/apps/inputmethod/libs/hmm/AbstractHmmEngineFactory$MutableDictionaryType;)V
    .locals 5

    .line 88
    if-eqz p0, :cond_5

    if-eqz p1, :cond_5

    if-nez p2, :cond_0

    goto :goto_3

    .line 89
    :cond_0
    invoke-virtual {p1, p2}, Lcom/google/android/apps/inputmethod/libs/hmm/AbstractHmmEngineFactory;->getMutableDictionaryFileName(Lcom/google/android/apps/inputmethod/libs/hmm/AbstractHmmEngineFactory$MutableDictionaryType;)Ljava/lang/String;

    move-result-object v0

    if-nez v0, :cond_1

    return-void

    .line 90
    :cond_1
    sget-object v0, Lcom/google/android/apps/inputmethod/libs/hmm/AbstractHmmEngineFactory$MutableDictionaryType;->USER_DICTIONARY:Lcom/google/android/apps/inputmethod/libs/hmm/AbstractHmmEngineFactory$MutableDictionaryType;

    if-ne p2, v0, :cond_2

    const/4 v0, 0x1

    goto :goto_0

    :cond_2
    const/4 v0, 0x0

    .line 91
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

    .line 92
    invoke-static {}, Lcom/google/android/inputmethod/pinyin/dictsafety/DictionarySaveCoordinator;->isMainThread()Z

    move-result v2

    if-eqz v2, :cond_4

    .line 93
    invoke-static {p0, p1, p2, v1, v0}, Lcom/google/android/inputmethod/pinyin/dictsafety/DictionarySaveCoordinator;->saveOnMainThread(Landroid/content/Context;Lcom/google/android/apps/inputmethod/libs/hmm/AbstractHmmEngineFactory;Lcom/google/android/apps/inputmethod/libs/hmm/AbstractHmmEngineFactory$MutableDictionaryType;IZ)V

    goto :goto_2

    .line 95
    :cond_4
    invoke-static {p0, p1, p2, v1, v0}, Lcom/google/android/inputmethod/pinyin/dictsafety/DictionarySaveCoordinator;->saveInBackground(Landroid/content/Context;Lcom/google/android/apps/inputmethod/libs/hmm/AbstractHmmEngineFactory;Lcom/google/android/apps/inputmethod/libs/hmm/AbstractHmmEngineFactory$MutableDictionaryType;IZ)V

    .line 97
    :goto_2
    return-void

    .line 88
    :cond_5
    :goto_3
    return-void
.end method

.method private static saveInBackground(Landroid/content/Context;Lcom/google/android/apps/inputmethod/libs/hmm/AbstractHmmEngineFactory;Lcom/google/android/apps/inputmethod/libs/hmm/AbstractHmmEngineFactory$MutableDictionaryType;IZ)V
    .locals 9

    .line 142
    sget-object v0, Lcom/google/android/inputmethod/pinyin/dictsafety/DictionarySaveCoordinator;->COMPACTION_LOCK:Ljava/lang/Object;

    monitor-enter v0

    .line 143
    nop

    .line 146
    const/4 v1, 0x0

    :try_start_0
    sget-object v2, Lcom/google/android/apps/inputmethod/libs/hmm/SaveDictionaryTask;->sSaveLock:Ljava/lang/Object;

    monitor-enter v2
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_5

    .line 147
    :try_start_1
    sget-object v3, Lcom/google/android/inputmethod/pinyin/dictsafety/DictionarySaveCoordinator;->STATE_VERSION:Ljava/util/concurrent/atomic/AtomicLong;

    invoke-virtual {v3}, Ljava/util/concurrent/atomic/AtomicLong;->get()J

    move-result-wide v3

    .line 148
    new-instance v5, Lcom/google/android/apps/inputmethod/libs/hmm/DictionaryAccessor;

    invoke-direct {v5, p0, p1, p2}, Lcom/google/android/apps/inputmethod/libs/hmm/DictionaryAccessor;-><init>(Landroid/content/Context;Lcom/google/android/apps/inputmethod/libs/hmm/AbstractHmmEngineFactory;Lcom/google/android/apps/inputmethod/libs/hmm/AbstractHmmEngineFactory$MutableDictionaryType;)V
    :try_end_1
    .catchall {:try_start_1 .. :try_end_1} :catchall_4

    .line 149
    :try_start_2
    invoke-virtual {v5}, Lcom/google/android/apps/inputmethod/libs/hmm/DictionaryAccessor;->duplicateDictionary()Z

    move-result v6

    if-nez v6, :cond_0

    monitor-exit v2
    :try_end_2
    .catchall {:try_start_2 .. :try_end_2} :catchall_3

    .line 179
    :try_start_3
    invoke-virtual {v5}, Lcom/google/android/apps/inputmethod/libs/hmm/DictionaryAccessor;->close()V

    monitor-exit v0
    :try_end_3
    .catchall {:try_start_3 .. :try_end_3} :catchall_6

    .line 149
    return-void

    .line 150
    :cond_0
    :try_start_4
    monitor-exit v2
    :try_end_4
    .catchall {:try_start_4 .. :try_end_4} :catchall_3

    .line 151
    const/4 v2, 0x0

    if-eqz p4, :cond_1

    :try_start_5
    const-string p4, "bdt"

    .line 152
    invoke-virtual {p1}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    move-result-object v6

    invoke-virtual {v6}, Ljava/lang/Class;->getName()Ljava/lang/String;

    move-result-object v6

    invoke-virtual {p4, v6}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result p4

    if-eqz p4, :cond_1

    const/4 p4, 0x1

    goto :goto_0

    .line 179
    :catchall_0
    move-exception p0

    move-object v1, v5

    goto :goto_4

    .line 152
    :cond_1
    const/4 p4, 0x0

    .line 153
    :goto_0
    if-eqz p4, :cond_2

    invoke-virtual {v5}, Lcom/google/android/apps/inputmethod/libs/hmm/DictionaryAccessor;->getDictionaryCount()I

    move-result v2

    .line 154
    :cond_2
    invoke-virtual {v5, p3}, Lcom/google/android/apps/inputmethod/libs/hmm/DictionaryAccessor;->compact(I)V

    .line 155
    sget-object p3, Lcom/google/android/apps/inputmethod/libs/hmm/SaveDictionaryTask;->sSaveLock:Ljava/lang/Object;

    monitor-enter p3
    :try_end_5
    .catchall {:try_start_5 .. :try_end_5} :catchall_0

    .line 156
    :try_start_6
    sget-object v6, Lcom/google/android/inputmethod/pinyin/dictsafety/DictionarySaveCoordinator;->STATE_VERSION:Ljava/util/concurrent/atomic/AtomicLong;

    invoke-virtual {v6}, Ljava/util/concurrent/atomic/AtomicLong;->get()J

    move-result-wide v6

    cmp-long v8, v6, v3

    if-eqz v8, :cond_3

    .line 157
    invoke-static {p0, p1, p2}, Lcom/google/android/inputmethod/pinyin/dictsafety/DictionarySaveCoordinator;->markPending(Landroid/content/Context;Lcom/google/android/apps/inputmethod/libs/hmm/AbstractHmmEngineFactory;Lcom/google/android/apps/inputmethod/libs/hmm/AbstractHmmEngineFactory$MutableDictionaryType;)V

    .line 158
    monitor-exit p3
    :try_end_6
    .catchall {:try_start_6 .. :try_end_6} :catchall_1

    .line 179
    :try_start_7
    invoke-virtual {v5}, Lcom/google/android/apps/inputmethod/libs/hmm/DictionaryAccessor;->close()V

    monitor-exit v0
    :try_end_7
    .catchall {:try_start_7 .. :try_end_7} :catchall_6

    .line 158
    return-void

    .line 160
    :cond_3
    if-eqz p4, :cond_4

    .line 161
    :try_start_8
    invoke-virtual {v5}, Lcom/google/android/apps/inputmethod/libs/hmm/DictionaryAccessor;->getDictionaryCount()I

    move-result p4

    .line 162
    if-ge p4, v2, :cond_4

    .line 163
    invoke-static {p0, v2, p4}, Lcom/google/android/inputmethod/pinyin/dictsafety/DictionaryCompactionGuard;->record(Landroid/content/Context;II)Z

    move-result p4

    if-nez p4, :cond_4

    .line 164
    monitor-exit p3
    :try_end_8
    .catchall {:try_start_8 .. :try_end_8} :catchall_1

    .line 179
    :try_start_9
    invoke-virtual {v5}, Lcom/google/android/apps/inputmethod/libs/hmm/DictionaryAccessor;->close()V

    monitor-exit v0
    :try_end_9
    .catchall {:try_start_9 .. :try_end_9} :catchall_6

    .line 164
    return-void

    .line 167
    :cond_4
    :try_start_a
    invoke-virtual {v5}, Lcom/google/android/apps/inputmethod/libs/hmm/DictionaryAccessor;->persist()Z

    move-result p4

    .line 168
    invoke-virtual {v5}, Lcom/google/android/apps/inputmethod/libs/hmm/DictionaryAccessor;->close()V
    :try_end_a
    .catchall {:try_start_a .. :try_end_a} :catchall_1

    .line 169
    nop

    .line 170
    :try_start_b
    invoke-virtual {p1, p2}, Lcom/google/android/apps/inputmethod/libs/hmm/AbstractHmmEngineFactory;->refreshMutableDictionaryData(Lcom/google/android/apps/inputmethod/libs/hmm/AbstractHmmEngineFactory$MutableDictionaryType;)V

    .line 171
    invoke-static {}, Lcom/google/android/inputmethod/pinyin/dictsafety/DictionarySaveCoordinator;->noteMutation()V

    .line 172
    if-eqz p4, :cond_5

    .line 173
    invoke-static {p0, p1, p2}, Lcom/google/android/inputmethod/pinyin/dictsafety/DictionarySaveCoordinator;->clearPending(Landroid/content/Context;Lcom/google/android/apps/inputmethod/libs/hmm/AbstractHmmEngineFactory;Lcom/google/android/apps/inputmethod/libs/hmm/AbstractHmmEngineFactory$MutableDictionaryType;)V

    goto :goto_1

    .line 175
    :cond_5
    invoke-static {p0, p1, p2}, Lcom/google/android/inputmethod/pinyin/dictsafety/DictionarySaveCoordinator;->markPending(Landroid/content/Context;Lcom/google/android/apps/inputmethod/libs/hmm/AbstractHmmEngineFactory;Lcom/google/android/apps/inputmethod/libs/hmm/AbstractHmmEngineFactory$MutableDictionaryType;)V

    .line 177
    :goto_1
    monitor-exit p3
    :try_end_b
    .catchall {:try_start_b .. :try_end_b} :catchall_2

    .line 179
    nop

    .line 181
    :try_start_c
    monitor-exit v0
    :try_end_c
    .catchall {:try_start_c .. :try_end_c} :catchall_6

    .line 182
    return-void

    .line 177
    :catchall_1
    move-exception p0

    move-object v1, v5

    :goto_2
    :try_start_d
    monitor-exit p3
    :try_end_d
    .catchall {:try_start_d .. :try_end_d} :catchall_2

    :try_start_e
    throw p0
    :try_end_e
    .catchall {:try_start_e .. :try_end_e} :catchall_5

    :catchall_2
    move-exception p0

    goto :goto_2

    .line 150
    :catchall_3
    move-exception p0

    move-object v1, v5

    goto :goto_3

    :catchall_4
    move-exception p0

    :goto_3
    :try_start_f
    monitor-exit v2
    :try_end_f
    .catchall {:try_start_f .. :try_end_f} :catchall_4

    :try_start_10
    throw p0
    :try_end_10
    .catchall {:try_start_10 .. :try_end_10} :catchall_5

    .line 179
    :catchall_5
    move-exception p0

    :goto_4
    if-eqz v1, :cond_6

    :try_start_11
    invoke-virtual {v1}, Lcom/google/android/apps/inputmethod/libs/hmm/DictionaryAccessor;->close()V

    .line 180
    :cond_6
    throw p0

    .line 181
    :catchall_6
    move-exception p0

    monitor-exit v0
    :try_end_11
    .catchall {:try_start_11 .. :try_end_11} :catchall_6

    goto :goto_6

    :goto_5
    throw p0

    :goto_6
    goto :goto_5
.end method

.method private static saveOnMainThread(Landroid/content/Context;Lcom/google/android/apps/inputmethod/libs/hmm/AbstractHmmEngineFactory;Lcom/google/android/apps/inputmethod/libs/hmm/AbstractHmmEngineFactory$MutableDictionaryType;IZ)V
    .locals 5

    .line 101
    nop

    .line 102
    nop

    .line 103
    sget-object v0, Lcom/google/android/apps/inputmethod/libs/hmm/SaveDictionaryTask;->sSaveLock:Ljava/lang/Object;

    monitor-enter v0

    .line 104
    :try_start_0
    new-instance v1, Lcom/google/android/apps/inputmethod/libs/hmm/DictionaryAccessor;

    invoke-direct {v1, p0, p1, p2}, Lcom/google/android/apps/inputmethod/libs/hmm/DictionaryAccessor;-><init>(Landroid/content/Context;Lcom/google/android/apps/inputmethod/libs/hmm/AbstractHmmEngineFactory;Lcom/google/android/apps/inputmethod/libs/hmm/AbstractHmmEngineFactory$MutableDictionaryType;)V
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_1

    .line 106
    :try_start_1
    invoke-virtual {v1}, Lcom/google/android/apps/inputmethod/libs/hmm/DictionaryAccessor;->duplicateDictionary()Z

    move-result v2
    :try_end_1
    .catchall {:try_start_1 .. :try_end_1} :catchall_0

    if-nez v2, :cond_0

    .line 128
    :try_start_2
    invoke-virtual {v1}, Lcom/google/android/apps/inputmethod/libs/hmm/DictionaryAccessor;->close()V

    monitor-exit v0
    :try_end_2
    .catchall {:try_start_2 .. :try_end_2} :catchall_1

    .line 106
    return-void

    .line 107
    :cond_0
    const/4 v2, 0x1

    const/4 v3, 0x0

    if-eqz p4, :cond_1

    :try_start_3
    const-string p4, "bdt"

    invoke-virtual {p1}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    move-result-object v4

    invoke-virtual {v4}, Ljava/lang/Class;->getName()Ljava/lang/String;

    move-result-object v4

    invoke-virtual {p4, v4}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result p4

    if-eqz p4, :cond_1

    const/4 p4, 0x1

    goto :goto_0

    :cond_1
    const/4 p4, 0x0

    .line 108
    :goto_0
    invoke-virtual {v1}, Lcom/google/android/apps/inputmethod/libs/hmm/DictionaryAccessor;->getDictionarySize()I

    move-result v4

    if-le v4, p3, :cond_2

    .line 109
    goto :goto_2

    .line 111
    :cond_2
    if-eqz p4, :cond_3

    invoke-virtual {v1}, Lcom/google/android/apps/inputmethod/libs/hmm/DictionaryAccessor;->getDictionaryCount()I

    move-result v2

    goto :goto_1

    :cond_3
    const/4 v2, 0x0

    .line 112
    :goto_1
    invoke-virtual {v1, p3}, Lcom/google/android/apps/inputmethod/libs/hmm/DictionaryAccessor;->compact(I)V

    .line 113
    if-eqz p4, :cond_4

    .line 114
    invoke-virtual {v1}, Lcom/google/android/apps/inputmethod/libs/hmm/DictionaryAccessor;->getDictionaryCount()I

    move-result p3

    .line 115
    if-ge p3, v2, :cond_4

    .line 116
    invoke-static {p0, v2, p3}, Lcom/google/android/inputmethod/pinyin/dictsafety/DictionaryCompactionGuard;->record(Landroid/content/Context;II)Z

    move-result p3
    :try_end_3
    .catchall {:try_start_3 .. :try_end_3} :catchall_0

    if-nez p3, :cond_4

    .line 128
    :try_start_4
    invoke-virtual {v1}, Lcom/google/android/apps/inputmethod/libs/hmm/DictionaryAccessor;->close()V

    monitor-exit v0
    :try_end_4
    .catchall {:try_start_4 .. :try_end_4} :catchall_1

    .line 117
    return-void

    .line 121
    :cond_4
    const/4 v2, 0x0

    :goto_2
    :try_start_5
    invoke-virtual {v1}, Lcom/google/android/apps/inputmethod/libs/hmm/DictionaryAccessor;->persist()Z

    move-result p3

    .line 122
    invoke-virtual {v1}, Lcom/google/android/apps/inputmethod/libs/hmm/DictionaryAccessor;->close()V

    .line 123
    nop

    .line 124
    const/4 v1, 0x0

    invoke-virtual {p1, p2}, Lcom/google/android/apps/inputmethod/libs/hmm/AbstractHmmEngineFactory;->refreshMutableDictionaryData(Lcom/google/android/apps/inputmethod/libs/hmm/AbstractHmmEngineFactory$MutableDictionaryType;)V

    .line 125
    invoke-static {}, Lcom/google/android/inputmethod/pinyin/dictsafety/DictionarySaveCoordinator;->noteMutation()V

    .line 126
    if-nez v2, :cond_5

    if-nez p3, :cond_6

    :cond_5
    invoke-static {p0, p1, p2}, Lcom/google/android/inputmethod/pinyin/dictsafety/DictionarySaveCoordinator;->markPending(Landroid/content/Context;Lcom/google/android/apps/inputmethod/libs/hmm/AbstractHmmEngineFactory;Lcom/google/android/apps/inputmethod/libs/hmm/AbstractHmmEngineFactory$MutableDictionaryType;)V
    :try_end_5
    .catchall {:try_start_5 .. :try_end_5} :catchall_0

    .line 128
    :cond_6
    nop

    .line 130
    :try_start_6
    monitor-exit v0
    :try_end_6
    .catchall {:try_start_6 .. :try_end_6} :catchall_1

    .line 131
    if-nez v2, :cond_7

    if-nez p3, :cond_8

    .line 133
    :cond_7
    :try_start_7
    invoke-static {p0, p1}, Lcom/google/android/apps/inputmethod/libs/hmm/SaveDictionaryTask;->launchTaskIfNeeded(Landroid/content/Context;Lcom/google/android/apps/inputmethod/libs/hmm/AbstractHmmEngineFactory;)V
    :try_end_7
    .catch Ljava/lang/RuntimeException; {:try_start_7 .. :try_end_7} :catch_0

    .line 136
    goto :goto_3

    .line 134
    :catch_0
    move-exception p0

    .line 135
    const-string p0, "DictionarySave"

    const-string p1, "Could not launch pending dictionary save"

    invoke-static {p0, p1}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;)I

    .line 138
    :cond_8
    :goto_3
    return-void

    .line 128
    :catchall_0
    move-exception p0

    if-eqz v1, :cond_9

    :try_start_8
    invoke-virtual {v1}, Lcom/google/android/apps/inputmethod/libs/hmm/DictionaryAccessor;->close()V

    .line 129
    :cond_9
    throw p0

    .line 130
    :catchall_1
    move-exception p0

    monitor-exit v0
    :try_end_8
    .catchall {:try_start_8 .. :try_end_8} :catchall_1

    throw p0
.end method
