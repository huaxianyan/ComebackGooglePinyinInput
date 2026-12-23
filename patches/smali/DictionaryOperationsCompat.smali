.class public final Lcom/google/android/inputmethod/pinyin/DictionaryOperationsCompat;
.super Ljava/lang/Object;
.source "DictionaryOperationsCompat.java"


# annotations
.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Lcom/google/android/inputmethod/pinyin/DictionaryOperationsCompat$ClearCallback;
    }
.end annotation


# static fields
.field private static clearCallback:Lcom/google/android/inputmethod/pinyin/DictionaryOperationsCompat$ClearCallback;

.field private static clearContext:Landroid/content/Context;

.field private static clearController:Ljava/lang/Object;

.field private static clearInProgress:Z

.field private static pendingClearResult:Ljava/lang/Boolean;


# direct methods
.method private constructor <init>()V
    .locals 0

    .line 29
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method

.method public static declared-synchronized clearClearCallback(Lcom/google/android/inputmethod/pinyin/DictionaryOperationsCompat$ClearCallback;)V
    .locals 2

    const-class v0, Lcom/google/android/inputmethod/pinyin/DictionaryOperationsCompat;

    monitor-enter v0

    .line 64
    :try_start_0
    sget-object v1, Lcom/google/android/inputmethod/pinyin/DictionaryOperationsCompat;->clearCallback:Lcom/google/android/inputmethod/pinyin/DictionaryOperationsCompat$ClearCallback;

    if-ne v1, p0, :cond_0

    const/4 p0, 0x0

    sput-object p0, Lcom/google/android/inputmethod/pinyin/DictionaryOperationsCompat;->clearCallback:Lcom/google/android/inputmethod/pinyin/DictionaryOperationsCompat$ClearCallback;
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    .line 65
    :cond_0
    monitor-exit v0

    return-void

    .line 63
    :catchall_0
    move-exception p0

    :try_start_1
    monitor-exit v0
    :try_end_1
    .catchall {:try_start_1 .. :try_end_1} :catchall_0

    throw p0
.end method

.method public static hasContactsPermission(Landroid/content/Context;)Z
    .locals 1

    .line 32
    const-string v0, "android.permission.READ_CONTACTS"

    invoke-virtual {p0, v0}, Landroid/content/Context;->checkCallingOrSelfPermission(Ljava/lang/String;)I

    move-result p0

    if-nez p0, :cond_0

    const/4 p0, 0x1

    goto :goto_0

    :cond_0
    const/4 p0, 0x0

    :goto_0
    return p0
.end method

.method public static declared-synchronized isClearInProgress()Z
    .locals 2

    const-class v0, Lcom/google/android/inputmethod/pinyin/DictionaryOperationsCompat;

    monitor-enter v0

    .line 48
    :try_start_0
    sget-boolean v1, Lcom/google/android/inputmethod/pinyin/DictionaryOperationsCompat;->clearInProgress:Z
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    monitor-exit v0

    return v1

    .line 48
    :catchall_0
    move-exception v1

    :try_start_1
    monitor-exit v0
    :try_end_1
    .catchall {:try_start_1 .. :try_end_1} :catchall_0

    throw v1
.end method

.method public static isContactSuggestionsEnabled(Landroid/content/Context;)Z
    .locals 2

    .line 37
    invoke-static {p0}, Lcom/google/android/inputmethod/pinyin/DictionaryOperationsCompat;->hasContactsPermission(Landroid/content/Context;)Z

    move-result v0

    const/4 v1, 0x0

    if-eqz v0, :cond_0

    .line 38
    invoke-static {p0}, Lcom/google/android/inputmethod/pinyin/DictionaryOperationsCompat;->preferences(Landroid/content/Context;)Landroid/content/SharedPreferences;

    move-result-object p0

    const-string v0, "import_user_contacts"

    invoke-interface {p0, v0, v1}, Landroid/content/SharedPreferences;->getBoolean(Ljava/lang/String;Z)Z

    move-result p0

    if-eqz p0, :cond_0

    const/4 v1, 0x1

    goto :goto_0

    :cond_0
    nop

    .line 37
    :goto_0
    return v1
.end method

.method static notifyClearFinished(Ljava/lang/Object;Z)V
    .locals 2

    .line 134
    const-class v0, Lcom/google/android/inputmethod/pinyin/DictionaryOperationsCompat;

    monitor-enter v0

    .line 135
    :try_start_0
    sget-object v1, Lcom/google/android/inputmethod/pinyin/DictionaryOperationsCompat;->clearController:Ljava/lang/Object;

    if-eq v1, p0, :cond_0

    monitor-exit v0

    return-void

    .line 136
    :cond_0
    const/4 p0, 0x0

    sput-boolean p0, Lcom/google/android/inputmethod/pinyin/DictionaryOperationsCompat;->clearInProgress:Z

    .line 137
    const/4 p0, 0x0

    sput-object p0, Lcom/google/android/inputmethod/pinyin/DictionaryOperationsCompat;->clearController:Ljava/lang/Object;

    .line 138
    sget-object p0, Lcom/google/android/inputmethod/pinyin/DictionaryOperationsCompat;->clearCallback:Lcom/google/android/inputmethod/pinyin/DictionaryOperationsCompat$ClearCallback;

    .line 139
    if-nez p0, :cond_1

    invoke-static {p1}, Ljava/lang/Boolean;->valueOf(Z)Ljava/lang/Boolean;

    move-result-object v1

    sput-object v1, Lcom/google/android/inputmethod/pinyin/DictionaryOperationsCompat;->pendingClearResult:Ljava/lang/Boolean;

    .line 140
    :cond_1
    monitor-exit v0
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    .line 141
    if-eqz p1, :cond_2

    .line 142
    invoke-static {}, Lcom/google/android/inputmethod/pinyin/DictionaryOperationsCompat;->resetBaselinesAfterClear()V

    .line 144
    :cond_2
    if-eqz p0, :cond_3

    invoke-interface {p0, p1}, Lcom/google/android/inputmethod/pinyin/DictionaryOperationsCompat$ClearCallback;->onClearFinished(Z)V

    .line 145
    :cond_3
    return-void

    .line 140
    :catchall_0
    move-exception p0

    :try_start_1
    monitor-exit v0
    :try_end_1
    .catchall {:try_start_1 .. :try_end_1} :catchall_0

    throw p0
.end method

.method static declared-synchronized notifyClearStarted()V
    .locals 2

    const-class v0, Lcom/google/android/inputmethod/pinyin/DictionaryOperationsCompat;

    monitor-enter v0

    .line 128
    const/4 v1, 0x1

    :try_start_0
    sput-boolean v1, Lcom/google/android/inputmethod/pinyin/DictionaryOperationsCompat;->clearInProgress:Z

    .line 129
    sget-object v1, Lcom/google/android/inputmethod/pinyin/DictionaryOperationsCompat;->clearCallback:Lcom/google/android/inputmethod/pinyin/DictionaryOperationsCompat$ClearCallback;

    if-eqz v1, :cond_0

    sget-object v1, Lcom/google/android/inputmethod/pinyin/DictionaryOperationsCompat;->clearCallback:Lcom/google/android/inputmethod/pinyin/DictionaryOperationsCompat$ClearCallback;

    invoke-interface {v1}, Lcom/google/android/inputmethod/pinyin/DictionaryOperationsCompat$ClearCallback;->onClearStarted()V
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    .line 130
    :cond_0
    monitor-exit v0

    return-void

    .line 127
    :catchall_0
    move-exception v1

    :try_start_1
    monitor-exit v0
    :try_end_1
    .catchall {:try_start_1 .. :try_end_1} :catchall_0

    throw v1
.end method

.method private static preferences(Landroid/content/Context;)Landroid/content/SharedPreferences;
    .locals 2

    .line 184
    invoke-virtual {p0}, Landroid/content/Context;->getApplicationContext()Landroid/content/Context;

    move-result-object p0

    .line 185
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {p0}, Landroid/content/Context;->getPackageName()Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    const-string v1, "_preferences"

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    const/4 v1, 0x0

    invoke-virtual {p0, v0, v1}, Landroid/content/Context;->getSharedPreferences(Ljava/lang/String;I)Landroid/content/SharedPreferences;

    move-result-object p0

    return-object p0
.end method

.method private static resetBaselinesAfterClear()V
    .locals 9

    .line 158
    const-string v0, "forgetHistory"

    sget-object v1, Lcom/google/android/inputmethod/pinyin/DictionaryOperationsCompat;->clearContext:Landroid/content/Context;

    .line 159
    if-nez v1, :cond_0

    return-void

    .line 161
    :cond_0
    const/4 v2, 0x0

    const/4 v3, 0x0

    const/4 v4, 0x1

    :try_start_0
    const-string v5, "com.google.android.inputmethod.pinyin.dictsafety.DictionarySafetyGuard"

    invoke-static {v5}, Ljava/lang/Class;->forName(Ljava/lang/String;)Ljava/lang/Class;

    move-result-object v5

    const-string v6, "forget"

    new-array v7, v4, [Ljava/lang/Class;

    const-class v8, Landroid/content/Context;

    aput-object v8, v7, v3

    .line 162
    invoke-virtual {v5, v6, v7}, Ljava/lang/Class;->getMethod(Ljava/lang/String;[Ljava/lang/Class;)Ljava/lang/reflect/Method;

    move-result-object v5

    new-array v6, v4, [Ljava/lang/Object;

    aput-object v1, v6, v3

    .line 163
    invoke-virtual {v5, v2, v6}, Ljava/lang/reflect/Method;->invoke(Ljava/lang/Object;[Ljava/lang/Object;)Ljava/lang/Object;
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    .line 166
    goto :goto_0

    .line 164
    :catchall_0
    move-exception v5

    .line 168
    :goto_0
    :try_start_1
    const-string v5, "com.google.android.inputmethod.pinyin.DictionaryAutoBackupCompat"

    invoke-static {v5}, Ljava/lang/Class;->forName(Ljava/lang/String;)Ljava/lang/Class;

    move-result-object v5

    new-array v6, v4, [Ljava/lang/Class;

    const-class v7, Landroid/content/Context;

    aput-object v7, v6, v3

    .line 169
    invoke-virtual {v5, v0, v6}, Ljava/lang/Class;->getMethod(Ljava/lang/String;[Ljava/lang/Class;)Ljava/lang/reflect/Method;

    move-result-object v5

    new-array v6, v4, [Ljava/lang/Object;

    aput-object v1, v6, v3

    .line 170
    invoke-virtual {v5, v2, v6}, Ljava/lang/reflect/Method;->invoke(Ljava/lang/Object;[Ljava/lang/Object;)Ljava/lang/Object;
    :try_end_1
    .catchall {:try_start_1 .. :try_end_1} :catchall_1

    .line 173
    goto :goto_1

    .line 171
    :catchall_1
    move-exception v5

    .line 175
    :goto_1
    :try_start_2
    const-string v5, "com.google.android.inputmethod.pinyin.DictionaryHealthStatusCompat"

    invoke-static {v5}, Ljava/lang/Class;->forName(Ljava/lang/String;)Ljava/lang/Class;

    move-result-object v5

    new-array v6, v4, [Ljava/lang/Class;

    const-class v7, Landroid/content/Context;

    aput-object v7, v6, v3

    .line 176
    invoke-virtual {v5, v0, v6}, Ljava/lang/Class;->getMethod(Ljava/lang/String;[Ljava/lang/Class;)Ljava/lang/reflect/Method;

    move-result-object v0

    new-array v4, v4, [Ljava/lang/Object;

    aput-object v1, v4, v3

    .line 177
    invoke-virtual {v0, v2, v4}, Ljava/lang/reflect/Method;->invoke(Ljava/lang/Object;[Ljava/lang/Object;)Ljava/lang/Object;
    :try_end_2
    .catchall {:try_start_2 .. :try_end_2} :catchall_2

    .line 180
    goto :goto_2

    .line 178
    :catchall_2
    move-exception v0

    .line 181
    :goto_2
    return-void
.end method

.method public static declared-synchronized setClearCallback(Lcom/google/android/inputmethod/pinyin/DictionaryOperationsCompat$ClearCallback;)V
    .locals 3

    const-class v0, Lcom/google/android/inputmethod/pinyin/DictionaryOperationsCompat;

    monitor-enter v0

    .line 52
    :try_start_0
    sput-object p0, Lcom/google/android/inputmethod/pinyin/DictionaryOperationsCompat;->clearCallback:Lcom/google/android/inputmethod/pinyin/DictionaryOperationsCompat$ClearCallback;
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    .line 53
    if-nez p0, :cond_0

    monitor-exit v0

    return-void

    .line 54
    :cond_0
    :try_start_1
    sget-object v1, Lcom/google/android/inputmethod/pinyin/DictionaryOperationsCompat;->pendingClearResult:Ljava/lang/Boolean;

    if-eqz v1, :cond_1

    .line 55
    sget-object v1, Lcom/google/android/inputmethod/pinyin/DictionaryOperationsCompat;->pendingClearResult:Ljava/lang/Boolean;

    invoke-virtual {v1}, Ljava/lang/Boolean;->booleanValue()Z

    move-result v1

    .line 56
    const/4 v2, 0x0

    sput-object v2, Lcom/google/android/inputmethod/pinyin/DictionaryOperationsCompat;->pendingClearResult:Ljava/lang/Boolean;

    .line 57
    invoke-interface {p0, v1}, Lcom/google/android/inputmethod/pinyin/DictionaryOperationsCompat$ClearCallback;->onClearFinished(Z)V

    goto :goto_0

    .line 58
    :cond_1
    sget-boolean v1, Lcom/google/android/inputmethod/pinyin/DictionaryOperationsCompat;->clearInProgress:Z

    if-eqz v1, :cond_2

    .line 59
    invoke-interface {p0}, Lcom/google/android/inputmethod/pinyin/DictionaryOperationsCompat$ClearCallback;->onClearStarted()V
    :try_end_1
    .catchall {:try_start_1 .. :try_end_1} :catchall_0

    goto :goto_1

    .line 58
    :cond_2
    :goto_0
    nop

    .line 61
    :goto_1
    monitor-exit v0

    return-void

    .line 51
    :catchall_0
    move-exception p0

    :try_start_2
    monitor-exit v0
    :try_end_2
    .catchall {:try_start_2 .. :try_end_2} :catchall_0

    throw p0
.end method

.method public static setContactSuggestionsEnabled(Landroid/content/Context;Z)Z
    .locals 1

    .line 42
    if-eqz p1, :cond_0

    invoke-static {p0}, Lcom/google/android/inputmethod/pinyin/DictionaryOperationsCompat;->hasContactsPermission(Landroid/content/Context;)Z

    move-result v0

    if-nez v0, :cond_0

    const/4 p0, 0x0

    return p0

    .line 43
    :cond_0
    invoke-static {p0}, Lcom/google/android/inputmethod/pinyin/DictionaryOperationsCompat;->preferences(Landroid/content/Context;)Landroid/content/SharedPreferences;

    move-result-object p0

    invoke-interface {p0}, Landroid/content/SharedPreferences;->edit()Landroid/content/SharedPreferences$Editor;

    move-result-object p0

    const-string v0, "import_user_contacts"

    invoke-interface {p0, v0, p1}, Landroid/content/SharedPreferences$Editor;->putBoolean(Ljava/lang/String;Z)Landroid/content/SharedPreferences$Editor;

    move-result-object p0

    invoke-interface {p0}, Landroid/content/SharedPreferences$Editor;->apply()V

    .line 44
    const/4 p0, 0x1

    return p0
.end method

.method public static declared-synchronized startClear(Landroid/content/Context;Lcom/google/android/inputmethod/pinyin/DictionaryOperationsCompat$ClearCallback;)Z
    .locals 9

    const-class v0, Lcom/google/android/inputmethod/pinyin/DictionaryOperationsCompat;

    monitor-enter v0

    .line 69
    :try_start_0
    sget-boolean v1, Lcom/google/android/inputmethod/pinyin/DictionaryOperationsCompat;->clearInProgress:Z
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    const/4 v2, 0x0

    if-eqz v1, :cond_0

    monitor-exit v0

    return v2

    .line 70
    :cond_0
    nop

    .line 72
    const/4 v1, 0x0

    :try_start_1
    invoke-virtual {p0}, Landroid/content/Context;->getApplicationContext()Landroid/content/Context;

    move-result-object p0

    .line 73
    sput-object p0, Lcom/google/android/inputmethod/pinyin/DictionaryOperationsCompat;->clearContext:Landroid/content/Context;

    .line 76
    invoke-static {p0}, Lcom/google/android/inputmethod/pinyin/DictionaryOperationsCompat;->preferences(Landroid/content/Context;)Landroid/content/SharedPreferences;

    move-result-object v3

    invoke-interface {v3}, Landroid/content/SharedPreferences;->edit()Landroid/content/SharedPreferences$Editor;

    move-result-object v3

    const-string v4, "sync"

    invoke-interface {v3, v4, v2}, Landroid/content/SharedPreferences$Editor;->putBoolean(Ljava/lang/String;Z)Landroid/content/SharedPreferences$Editor;

    move-result-object v3

    invoke-interface {v3}, Landroid/content/SharedPreferences$Editor;->apply()V

    .line 77
    const-string v3, "bdz"

    invoke-static {v3}, Ljava/lang/Class;->forName(Ljava/lang/String;)Ljava/lang/Class;

    move-result-object v3

    .line 78
    const-string v4, "com.google.android.apps.inputmethod.libs.dataservice.preference.IDictionarySyncControllerDelegate"

    invoke-static {v4}, Ljava/lang/Class;->forName(Ljava/lang/String;)Ljava/lang/Class;

    move-result-object v4

    .line 81
    const/4 v5, 0x1

    new-array v6, v5, [Ljava/lang/Class;

    const-class v7, Landroid/content/Context;

    aput-object v7, v6, v2

    invoke-virtual {v3, v6}, Ljava/lang/Class;->getConstructor([Ljava/lang/Class;)Ljava/lang/reflect/Constructor;

    move-result-object v6

    new-array v7, v5, [Ljava/lang/Object;

    aput-object p0, v7, v2

    invoke-virtual {v6, v7}, Ljava/lang/reflect/Constructor;->newInstance([Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object p0
    :try_end_1
    .catch Ljava/lang/Exception; {:try_start_1 .. :try_end_1} :catch_1
    .catchall {:try_start_1 .. :try_end_1} :catchall_0

    .line 82
    nop

    .line 83
    nop

    .line 84
    :try_start_2
    invoke-virtual {v4}, Ljava/lang/Class;->getClassLoader()Ljava/lang/ClassLoader;

    move-result-object v6

    new-array v7, v5, [Ljava/lang/Class;

    aput-object v4, v7, v2

    new-instance v8, Lcom/google/android/inputmethod/pinyin/DictionaryOperationsCompat$1;

    invoke-direct {v8, v3, p0}, Lcom/google/android/inputmethod/pinyin/DictionaryOperationsCompat$1;-><init>(Ljava/lang/Class;Ljava/lang/Object;)V

    .line 83
    invoke-static {v6, v7, v8}, Ljava/lang/reflect/Proxy;->newProxyInstance(Ljava/lang/ClassLoader;[Ljava/lang/Class;Ljava/lang/reflect/InvocationHandler;)Ljava/lang/Object;

    move-result-object v6

    .line 105
    const-string v7, "onCreate"

    new-array v8, v5, [Ljava/lang/Class;

    aput-object v4, v8, v2

    invoke-virtual {v3, v7, v8}, Ljava/lang/Class;->getMethod(Ljava/lang/String;[Ljava/lang/Class;)Ljava/lang/reflect/Method;

    move-result-object v4

    new-array v7, v5, [Ljava/lang/Object;

    aput-object v6, v7, v2

    invoke-virtual {v4, p0, v7}, Ljava/lang/reflect/Method;->invoke(Ljava/lang/Object;[Ljava/lang/Object;)Ljava/lang/Object;

    .line 106
    sput-object p0, Lcom/google/android/inputmethod/pinyin/DictionaryOperationsCompat;->clearController:Ljava/lang/Object;

    .line 107
    sput-object p1, Lcom/google/android/inputmethod/pinyin/DictionaryOperationsCompat;->clearCallback:Lcom/google/android/inputmethod/pinyin/DictionaryOperationsCompat$ClearCallback;

    .line 108
    sput-object v1, Lcom/google/android/inputmethod/pinyin/DictionaryOperationsCompat;->pendingClearResult:Ljava/lang/Boolean;

    .line 109
    sput-boolean v5, Lcom/google/android/inputmethod/pinyin/DictionaryOperationsCompat;->clearInProgress:Z

    .line 110
    const-string p1, "startClearUserDict"

    new-array v4, v2, [Ljava/lang/Class;

    invoke-virtual {v3, p1, v4}, Ljava/lang/Class;->getMethod(Ljava/lang/String;[Ljava/lang/Class;)Ljava/lang/reflect/Method;

    move-result-object p1

    new-array v3, v2, [Ljava/lang/Object;

    invoke-virtual {p1, p0, v3}, Ljava/lang/reflect/Method;->invoke(Ljava/lang/Object;[Ljava/lang/Object;)Ljava/lang/Object;
    :try_end_2
    .catch Ljava/lang/Exception; {:try_start_2 .. :try_end_2} :catch_0
    .catchall {:try_start_2 .. :try_end_2} :catchall_0

    .line 111
    monitor-exit v0

    return v5

    .line 112
    :catch_0
    move-exception p1

    goto :goto_0

    :catch_1
    move-exception p0

    move-object p0, v1

    .line 113
    :goto_0
    if-eqz p0, :cond_1

    .line 115
    :try_start_3
    invoke-virtual {p0}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    move-result-object p1

    const-string v3, "onDestroy"

    new-array v4, v2, [Ljava/lang/Class;

    invoke-virtual {p1, v3, v4}, Ljava/lang/Class;->getMethod(Ljava/lang/String;[Ljava/lang/Class;)Ljava/lang/reflect/Method;

    move-result-object p1

    new-array v3, v2, [Ljava/lang/Object;

    invoke-virtual {p1, p0, v3}, Ljava/lang/reflect/Method;->invoke(Ljava/lang/Object;[Ljava/lang/Object;)Ljava/lang/Object;
    :try_end_3
    .catch Ljava/lang/Exception; {:try_start_3 .. :try_end_3} :catch_2
    .catchall {:try_start_3 .. :try_end_3} :catchall_0

    .line 118
    goto :goto_1

    .line 116
    :catch_2
    move-exception p0

    .line 120
    :cond_1
    :goto_1
    :try_start_4
    sput-object v1, Lcom/google/android/inputmethod/pinyin/DictionaryOperationsCompat;->clearController:Ljava/lang/Object;

    .line 121
    sput-object v1, Lcom/google/android/inputmethod/pinyin/DictionaryOperationsCompat;->clearCallback:Lcom/google/android/inputmethod/pinyin/DictionaryOperationsCompat$ClearCallback;

    .line 122
    sput-boolean v2, Lcom/google/android/inputmethod/pinyin/DictionaryOperationsCompat;->clearInProgress:Z
    :try_end_4
    .catchall {:try_start_4 .. :try_end_4} :catchall_0

    .line 123
    monitor-exit v0

    return v2

    .line 68
    :catchall_0
    move-exception p0

    :try_start_5
    monitor-exit v0
    :try_end_5
    .catchall {:try_start_5 .. :try_end_5} :catchall_0

    throw p0
.end method
