.class public final Lcom/google/android/inputmethod/pinyin/dictsafety/DictionaryCompactionGuard;
.super Ljava/lang/Object;
.source "DictionaryCompactionGuard.java"


# annotations
.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Lcom/google/android/inputmethod/pinyin/dictsafety/DictionaryCompactionGuard$Recorded;
    }
.end annotation


# static fields
.field private static final BACKUP:Ljava/lang/String; = "backup"

.field private static final SYNC:Ljava/lang/String; = "sync"

.field private static final UNAVAILABLE:Ljava/lang/String; = "unavailable"


# direct methods
.method private constructor <init>()V
    .locals 0

    .line 14
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method

.method public static acknowledge(Landroid/content/Context;Ljava/lang/String;)V
    .locals 1

    .line 94
    const-string v0, "sync"

    invoke-static {p0, v0, p1}, Lcom/google/android/inputmethod/pinyin/dictsafety/DictionaryCompactionGuard;->clear(Landroid/content/Context;Ljava/lang/String;Ljava/lang/String;)V

    .line 95
    return-void
.end method

.method public static acknowledgeBackup(Landroid/content/Context;Ljava/lang/String;)V
    .locals 1

    .line 98
    const-string v0, "backup"

    invoke-static {p0, v0, p1}, Lcom/google/android/inputmethod/pinyin/dictsafety/DictionaryCompactionGuard;->clear(Landroid/content/Context;Ljava/lang/String;Ljava/lang/String;)V

    .line 99
    return-void
.end method

.method public static backupEvent(Landroid/content/Context;)Ljava/lang/String;
    .locals 1

    .line 67
    const-string v0, "backup"

    invoke-static {p0, v0}, Lcom/google/android/inputmethod/pinyin/dictsafety/DictionaryCompactionGuard;->read(Landroid/content/Context;Ljava/lang/String;)Ljava/lang/String;

    move-result-object p0

    return-object p0
.end method

.method private static declared-synchronized clear(Landroid/content/Context;Ljava/lang/String;Ljava/lang/String;)V
    .locals 2

    const-class v0, Lcom/google/android/inputmethod/pinyin/dictsafety/DictionaryCompactionGuard;

    monitor-enter v0

    .line 79
    if-eqz p2, :cond_3

    :try_start_0
    invoke-virtual {p2}, Ljava/lang/String;->isEmpty()Z

    move-result v1

    if-nez v1, :cond_3

    invoke-static {p2}, Lcom/google/android/inputmethod/pinyin/dictsafety/DictionaryCompactionGuard;->isUnavailable(Ljava/lang/String;)Z

    move-result v1
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    if-eqz v1, :cond_0

    goto :goto_1

    .line 81
    :cond_0
    :try_start_1
    invoke-static {p0}, Lcom/google/android/inputmethod/pinyin/dictsafety/DictionaryCompactionGuard;->store(Landroid/content/Context;)Landroid/content/SharedPreferences;

    move-result-object p0

    .line 82
    const-string v1, ""

    invoke-interface {p0, p1, v1}, Landroid/content/SharedPreferences;->getString(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v1

    invoke-virtual {p2, v1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v1
    :try_end_1
    .catch Ljava/lang/RuntimeException; {:try_start_1 .. :try_end_1} :catch_0
    .catchall {:try_start_1 .. :try_end_1} :catchall_0

    if-nez v1, :cond_1

    monitor-exit v0

    return-void

    .line 83
    :cond_1
    :try_start_2
    invoke-interface {p0}, Landroid/content/SharedPreferences;->edit()Landroid/content/SharedPreferences$Editor;

    move-result-object v1

    invoke-interface {v1, p1}, Landroid/content/SharedPreferences$Editor;->remove(Ljava/lang/String;)Landroid/content/SharedPreferences$Editor;

    move-result-object v1

    invoke-interface {v1}, Landroid/content/SharedPreferences$Editor;->commit()Z

    move-result v1

    if-nez v1, :cond_2

    .line 85
    invoke-interface {p0}, Landroid/content/SharedPreferences;->edit()Landroid/content/SharedPreferences$Editor;

    move-result-object p0

    invoke-interface {p0, p1, p2}, Landroid/content/SharedPreferences$Editor;->putString(Ljava/lang/String;Ljava/lang/String;)Landroid/content/SharedPreferences$Editor;

    move-result-object p0

    invoke-interface {p0}, Landroid/content/SharedPreferences$Editor;->commit()Z

    .line 86
    const-string p0, "DictionaryGuard"

    const-string p1, "Could not persist compaction acknowledgement"

    invoke-static {p0, p1}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;)I
    :try_end_2
    .catch Ljava/lang/RuntimeException; {:try_start_2 .. :try_end_2} :catch_0
    .catchall {:try_start_2 .. :try_end_2} :catchall_0

    .line 90
    :cond_2
    goto :goto_0

    .line 88
    :catch_0
    move-exception p0

    .line 89
    :try_start_3
    const-string p0, "DictionaryGuard"

    const-string p1, "Could not clear dictionary compaction event"

    invoke-static {p0, p1}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;)I
    :try_end_3
    .catchall {:try_start_3 .. :try_end_3} :catchall_0

    .line 91
    :goto_0
    monitor-exit v0

    return-void

    .line 78
    :catchall_0
    move-exception p0

    :try_start_4
    monitor-exit v0
    :try_end_4
    .catchall {:try_start_4 .. :try_end_4} :catchall_0

    throw p0

    .line 79
    :cond_3
    :goto_1
    monitor-exit v0

    return-void
.end method

.method public static declared-synchronized discard(Landroid/content/Context;Lcom/google/android/inputmethod/pinyin/dictsafety/DictionaryCompactionGuard$Recorded;)V
    .locals 8

    const-class v0, Lcom/google/android/inputmethod/pinyin/dictsafety/DictionaryCompactionGuard;

    monitor-enter v0

    .line 102
    if-eqz p1, :cond_7

    :try_start_0
    iget-object v1, p1, Lcom/google/android/inputmethod/pinyin/dictsafety/DictionaryCompactionGuard$Recorded;->id:Ljava/lang/String;

    if-eqz v1, :cond_7

    iget-object v1, p1, Lcom/google/android/inputmethod/pinyin/dictsafety/DictionaryCompactionGuard$Recorded;->id:Ljava/lang/String;

    invoke-virtual {v1}, Ljava/lang/String;->isEmpty()Z

    move-result v1

    if-nez v1, :cond_7

    iget-object v1, p1, Lcom/google/android/inputmethod/pinyin/dictsafety/DictionaryCompactionGuard$Recorded;->id:Ljava/lang/String;

    invoke-static {v1}, Lcom/google/android/inputmethod/pinyin/dictsafety/DictionaryCompactionGuard;->isUnavailable(Ljava/lang/String;)Z

    move-result v1
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    if-eqz v1, :cond_0

    goto :goto_1

    .line 106
    :cond_0
    :try_start_1
    invoke-static {p0}, Lcom/google/android/inputmethod/pinyin/dictsafety/DictionaryCompactionGuard;->store(Landroid/content/Context;)Landroid/content/SharedPreferences;

    move-result-object p0

    .line 107
    const-string v1, "sync"

    const-string v2, ""

    invoke-interface {p0, v1, v2}, Landroid/content/SharedPreferences;->getString(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v1

    .line 108
    const-string v2, "backup"

    const-string v3, ""

    invoke-interface {p0, v2, v3}, Landroid/content/SharedPreferences;->getString(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v2

    .line 109
    iget-object v3, p1, Lcom/google/android/inputmethod/pinyin/dictsafety/DictionaryCompactionGuard$Recorded;->id:Ljava/lang/String;

    invoke-virtual {v3, v1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v3

    .line 110
    iget-object v4, p1, Lcom/google/android/inputmethod/pinyin/dictsafety/DictionaryCompactionGuard$Recorded;->id:Ljava/lang/String;

    invoke-virtual {v4, v2}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v4
    :try_end_1
    .catch Ljava/lang/RuntimeException; {:try_start_1 .. :try_end_1} :catch_0
    .catchall {:try_start_1 .. :try_end_1} :catchall_0

    .line 111
    if-nez v3, :cond_1

    if-nez v4, :cond_1

    monitor-exit v0

    return-void

    .line 112
    :cond_1
    :try_start_2
    invoke-interface {p0}, Landroid/content/SharedPreferences;->edit()Landroid/content/SharedPreferences$Editor;

    move-result-object v5

    .line 113
    if-eqz v3, :cond_2

    const-string v6, "sync"

    iget-object v7, p1, Lcom/google/android/inputmethod/pinyin/dictsafety/DictionaryCompactionGuard$Recorded;->previousSync:Ljava/lang/String;

    invoke-static {v5, v6, v7}, Lcom/google/android/inputmethod/pinyin/dictsafety/DictionaryCompactionGuard;->putOrRemove(Landroid/content/SharedPreferences$Editor;Ljava/lang/String;Ljava/lang/String;)V

    .line 114
    :cond_2
    if-eqz v4, :cond_3

    const-string v6, "backup"

    iget-object p1, p1, Lcom/google/android/inputmethod/pinyin/dictsafety/DictionaryCompactionGuard$Recorded;->previousBackup:Ljava/lang/String;

    invoke-static {v5, v6, p1}, Lcom/google/android/inputmethod/pinyin/dictsafety/DictionaryCompactionGuard;->putOrRemove(Landroid/content/SharedPreferences$Editor;Ljava/lang/String;Ljava/lang/String;)V

    .line 115
    :cond_3
    invoke-interface {v5}, Landroid/content/SharedPreferences$Editor;->commit()Z

    move-result p1
    :try_end_2
    .catch Ljava/lang/RuntimeException; {:try_start_2 .. :try_end_2} :catch_0
    .catchall {:try_start_2 .. :try_end_2} :catchall_0

    if-eqz p1, :cond_4

    monitor-exit v0

    return-void

    .line 116
    :cond_4
    :try_start_3
    invoke-interface {p0}, Landroid/content/SharedPreferences;->edit()Landroid/content/SharedPreferences$Editor;

    move-result-object p0

    .line 117
    if-eqz v3, :cond_5

    const-string p1, "sync"

    invoke-interface {p0, p1, v1}, Landroid/content/SharedPreferences$Editor;->putString(Ljava/lang/String;Ljava/lang/String;)Landroid/content/SharedPreferences$Editor;

    .line 118
    :cond_5
    if-eqz v4, :cond_6

    const-string p1, "backup"

    invoke-interface {p0, p1, v2}, Landroid/content/SharedPreferences$Editor;->putString(Ljava/lang/String;Ljava/lang/String;)Landroid/content/SharedPreferences$Editor;

    .line 119
    :cond_6
    invoke-interface {p0}, Landroid/content/SharedPreferences$Editor;->commit()Z
    :try_end_3
    .catch Ljava/lang/RuntimeException; {:try_start_3 .. :try_end_3} :catch_0
    .catchall {:try_start_3 .. :try_end_3} :catchall_0

    .line 121
    goto :goto_0

    .line 120
    :catch_0
    move-exception p0

    .line 122
    :goto_0
    :try_start_4
    const-string p0, "DictionaryGuard"

    const-string p1, "Could not discard dictionary compaction event"

    invoke-static {p0, p1}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;)I
    :try_end_4
    .catchall {:try_start_4 .. :try_end_4} :catchall_0

    .line 123
    monitor-exit v0

    return-void

    .line 101
    :catchall_0
    move-exception p0

    :try_start_5
    monitor-exit v0
    :try_end_5
    .catchall {:try_start_5 .. :try_end_5} :catchall_0

    throw p0

    .line 103
    :cond_7
    :goto_1
    monitor-exit v0

    return-void
.end method

.method public static event(Landroid/content/Context;)Ljava/lang/String;
    .locals 1

    .line 63
    const-string v0, "sync"

    invoke-static {p0, v0}, Lcom/google/android/inputmethod/pinyin/dictsafety/DictionaryCompactionGuard;->read(Landroid/content/Context;Ljava/lang/String;)Ljava/lang/String;

    move-result-object p0

    return-object p0
.end method

.method public static isPending(Landroid/content/Context;)Z
    .locals 0

    .line 71
    invoke-static {p0}, Lcom/google/android/inputmethod/pinyin/dictsafety/DictionaryCompactionGuard;->backupEvent(Landroid/content/Context;)Ljava/lang/String;

    move-result-object p0

    invoke-virtual {p0}, Ljava/lang/String;->isEmpty()Z

    move-result p0

    xor-int/lit8 p0, p0, 0x1

    return p0
.end method

.method public static isUnavailable(Ljava/lang/String;)Z
    .locals 1

    .line 75
    const-string v0, "unavailable"

    invoke-virtual {v0, p0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result p0

    return p0
.end method

.method private static putOrRemove(Landroid/content/SharedPreferences$Editor;Ljava/lang/String;Ljava/lang/String;)V
    .locals 1

    .line 126
    if-eqz p2, :cond_1

    invoke-virtual {p2}, Ljava/lang/String;->isEmpty()Z

    move-result v0

    if-eqz v0, :cond_0

    goto :goto_0

    .line 127
    :cond_0
    invoke-interface {p0, p1, p2}, Landroid/content/SharedPreferences$Editor;->putString(Ljava/lang/String;Ljava/lang/String;)Landroid/content/SharedPreferences$Editor;

    goto :goto_1

    .line 126
    :cond_1
    :goto_0
    invoke-interface {p0, p1}, Landroid/content/SharedPreferences$Editor;->remove(Ljava/lang/String;)Landroid/content/SharedPreferences$Editor;

    .line 128
    :goto_1
    return-void
.end method

.method private static declared-synchronized read(Landroid/content/Context;Ljava/lang/String;)Ljava/lang/String;
    .locals 2

    const-class v0, Lcom/google/android/inputmethod/pinyin/dictsafety/DictionaryCompactionGuard;

    monitor-enter v0

    .line 56
    :try_start_0
    invoke-static {p0}, Lcom/google/android/inputmethod/pinyin/dictsafety/DictionaryCompactionGuard;->store(Landroid/content/Context;)Landroid/content/SharedPreferences;

    move-result-object p0

    const-string v1, ""

    invoke-interface {p0, p1, v1}, Landroid/content/SharedPreferences;->getString(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object p0
    :try_end_0
    .catch Ljava/lang/RuntimeException; {:try_start_0 .. :try_end_0} :catch_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    monitor-exit v0

    return-object p0

    .line 55
    :catchall_0
    move-exception p0

    goto :goto_0

    .line 57
    :catch_0
    move-exception p0

    .line 58
    :try_start_1
    const-string p0, "unavailable"
    :try_end_1
    .catchall {:try_start_1 .. :try_end_1} :catchall_0

    monitor-exit v0

    return-object p0

    .line 55
    :goto_0
    :try_start_2
    monitor-exit v0
    :try_end_2
    .catchall {:try_start_2 .. :try_end_2} :catchall_0

    throw p0
.end method

.method public static declared-synchronized record(Landroid/content/Context;II)Lcom/google/android/inputmethod/pinyin/dictsafety/DictionaryCompactionGuard$Recorded;
    .locals 4

    const-class v0, Lcom/google/android/inputmethod/pinyin/dictsafety/DictionaryCompactionGuard;

    monitor-enter v0

    .line 34
    if-lt p2, p1, :cond_0

    :try_start_0
    new-instance p0, Lcom/google/android/inputmethod/pinyin/dictsafety/DictionaryCompactionGuard$Recorded;

    const-string p1, ""

    const-string p2, ""

    const-string v1, ""

    invoke-direct {p0, p1, p2, v1}, Lcom/google/android/inputmethod/pinyin/dictsafety/DictionaryCompactionGuard$Recorded;-><init>(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)V
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    monitor-exit v0

    return-object p0

    .line 35
    :cond_0
    :try_start_1
    invoke-static {}, Ljava/util/UUID;->randomUUID()Ljava/util/UUID;

    move-result-object p1

    invoke-virtual {p1}, Ljava/util/UUID;->toString()Ljava/lang/String;

    move-result-object p1
    :try_end_1
    .catchall {:try_start_1 .. :try_end_1} :catchall_0

    .line 37
    :try_start_2
    invoke-static {p0}, Lcom/google/android/inputmethod/pinyin/dictsafety/DictionaryCompactionGuard;->store(Landroid/content/Context;)Landroid/content/SharedPreferences;

    move-result-object p0

    .line 38
    const-string p2, "sync"

    const-string v1, ""

    invoke-interface {p0, p2, v1}, Landroid/content/SharedPreferences;->getString(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object p2

    .line 39
    const-string v1, "backup"

    const-string v2, ""

    invoke-interface {p0, v1, v2}, Landroid/content/SharedPreferences;->getString(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v1

    .line 41
    invoke-interface {p0}, Landroid/content/SharedPreferences;->edit()Landroid/content/SharedPreferences$Editor;

    move-result-object v2

    const-string v3, "sync"

    invoke-interface {v2, v3, p1}, Landroid/content/SharedPreferences$Editor;->putString(Ljava/lang/String;Ljava/lang/String;)Landroid/content/SharedPreferences$Editor;

    move-result-object v2

    const-string v3, "backup"

    invoke-interface {v2, v3, p1}, Landroid/content/SharedPreferences$Editor;->putString(Ljava/lang/String;Ljava/lang/String;)Landroid/content/SharedPreferences$Editor;

    move-result-object v2

    invoke-interface {v2}, Landroid/content/SharedPreferences$Editor;->commit()Z

    move-result v2

    if-eqz v2, :cond_1

    .line 42
    new-instance p0, Lcom/google/android/inputmethod/pinyin/dictsafety/DictionaryCompactionGuard$Recorded;

    invoke-direct {p0, p1, p2, v1}, Lcom/google/android/inputmethod/pinyin/dictsafety/DictionaryCompactionGuard$Recorded;-><init>(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)V
    :try_end_2
    .catch Ljava/lang/RuntimeException; {:try_start_2 .. :try_end_2} :catch_0
    .catchall {:try_start_2 .. :try_end_2} :catchall_0

    monitor-exit v0

    return-object p0

    .line 44
    :cond_1
    :try_start_3
    invoke-interface {p0}, Landroid/content/SharedPreferences;->edit()Landroid/content/SharedPreferences$Editor;

    move-result-object p0

    const-string p1, "sync"

    invoke-interface {p0, p1}, Landroid/content/SharedPreferences$Editor;->remove(Ljava/lang/String;)Landroid/content/SharedPreferences$Editor;

    move-result-object p0

    const-string p1, "backup"

    invoke-interface {p0, p1}, Landroid/content/SharedPreferences$Editor;->remove(Ljava/lang/String;)Landroid/content/SharedPreferences$Editor;

    move-result-object p0

    .line 45
    invoke-virtual {p2}, Ljava/lang/String;->isEmpty()Z

    move-result p1

    if-nez p1, :cond_2

    const-string p1, "sync"

    invoke-interface {p0, p1, p2}, Landroid/content/SharedPreferences$Editor;->putString(Ljava/lang/String;Ljava/lang/String;)Landroid/content/SharedPreferences$Editor;

    .line 46
    :cond_2
    invoke-virtual {v1}, Ljava/lang/String;->isEmpty()Z

    move-result p1

    if-nez p1, :cond_3

    const-string p1, "backup"

    invoke-interface {p0, p1, v1}, Landroid/content/SharedPreferences$Editor;->putString(Ljava/lang/String;Ljava/lang/String;)Landroid/content/SharedPreferences$Editor;

    .line 47
    :cond_3
    invoke-interface {p0}, Landroid/content/SharedPreferences$Editor;->commit()Z
    :try_end_3
    .catch Ljava/lang/RuntimeException; {:try_start_3 .. :try_end_3} :catch_0
    .catchall {:try_start_3 .. :try_end_3} :catchall_0

    .line 49
    goto :goto_0

    .line 48
    :catch_0
    move-exception p0

    .line 50
    :goto_0
    :try_start_4
    const-string p0, "DictionaryGuard"

    const-string p1, "Could not persist dictionary compaction event"

    invoke-static {p0, p1}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;)I
    :try_end_4
    .catchall {:try_start_4 .. :try_end_4} :catchall_0

    .line 51
    monitor-exit v0

    const/4 p0, 0x0

    return-object p0

    .line 33
    :catchall_0
    move-exception p0

    :try_start_5
    monitor-exit v0
    :try_end_5
    .catchall {:try_start_5 .. :try_end_5} :catchall_0

    throw p0
.end method

.method private static store(Landroid/content/Context;)Landroid/content/SharedPreferences;
    .locals 2

    .line 29
    sget v0, Landroid/os/Build$VERSION;->SDK_INT:I

    const/16 v1, 0x18

    if-lt v0, v1, :cond_0

    invoke-virtual {p0}, Landroid/content/Context;->createDeviceProtectedStorageContext()Landroid/content/Context;

    move-result-object p0

    .line 30
    :cond_0
    const-string v0, "dictionary_compaction"

    const/4 v1, 0x0

    invoke-virtual {p0, v0, v1}, Landroid/content/Context;->getSharedPreferences(Ljava/lang/String;I)Landroid/content/SharedPreferences;

    move-result-object p0

    return-object p0
.end method
