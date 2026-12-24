.class Lcom/google/android/inputmethod/pinyin/LocalBackupImportActivity$9;
.super Ljava/lang/Object;
.source "LocalBackupImportActivity.java"

# interfaces
.implements Ljava/lang/Runnable;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/google/android/inputmethod/pinyin/LocalBackupImportActivity;->startNativeImport(Landroid/content/Context;Landroid/net/Uri;)Z
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic val$app:Landroid/content/Context;

.field final synthetic val$uri:Landroid/net/Uri;


# direct methods
.method constructor <init>(Landroid/content/Context;Landroid/net/Uri;)V
    .locals 0
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()V"
        }
    .end annotation

    .line 89
    iput-object p1, p0, Lcom/google/android/inputmethod/pinyin/LocalBackupImportActivity$9;->val$app:Landroid/content/Context;

    iput-object p2, p0, Lcom/google/android/inputmethod/pinyin/LocalBackupImportActivity$9;->val$uri:Landroid/net/Uri;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public run()V
    .locals 11

    .line 95
    const-string v0, "a"

    const-string v1, "dictionary is not fully readable"

    const-string v2, "PinyinImport"

    :try_start_0
    iget-object v3, p0, Lcom/google/android/inputmethod/pinyin/LocalBackupImportActivity$9;->val$app:Landroid/content/Context;

    sget-object v4, Lcom/google/android/inputmethod/pinyin/dictsafety/DictionarySafetyKind;->CHINESE:Lcom/google/android/inputmethod/pinyin/dictsafety/DictionarySafetyKind;

    invoke-static {v3, v4}, Lcom/google/android/inputmethod/pinyin/dictsafety/DictionarySafetyGuard;->looksCollapsed(Landroid/content/Context;Lcom/google/android/inputmethod/pinyin/dictsafety/DictionarySafetyKind;)Z

    move-result v3

    if-nez v3, :cond_1

    iget-object v3, p0, Lcom/google/android/inputmethod/pinyin/LocalBackupImportActivity$9;->val$app:Landroid/content/Context;

    sget-object v4, Lcom/google/android/inputmethod/pinyin/dictsafety/DictionarySafetyKind;->ENGLISH_USER:Lcom/google/android/inputmethod/pinyin/dictsafety/DictionarySafetyKind;

    .line 96
    invoke-static {v3, v4}, Lcom/google/android/inputmethod/pinyin/dictsafety/DictionarySafetyGuard;->looksCollapsed(Landroid/content/Context;Lcom/google/android/inputmethod/pinyin/dictsafety/DictionarySafetyKind;)Z

    move-result v3

    if-nez v3, :cond_1

    .line 100
    iget-object v3, p0, Lcom/google/android/inputmethod/pinyin/LocalBackupImportActivity$9;->val$app:Landroid/content/Context;

    iget-object v4, p0, Lcom/google/android/inputmethod/pinyin/LocalBackupImportActivity$9;->val$uri:Landroid/net/Uri;

    invoke-static {v3, v4}, Lcom/google/android/inputmethod/pinyin/LocalBackupImportActivity;->access$100(Landroid/content/Context;Landroid/net/Uri;)[B

    move-result-object v3

    .line 101
    const-string v4, "bdt"

    invoke-static {v4}, Ljava/lang/Class;->forName(Ljava/lang/String;)Ljava/lang/Class;

    move-result-object v4

    const/4 v5, 0x1

    new-array v6, v5, [Ljava/lang/Class;

    const-class v7, Landroid/content/Context;

    const/4 v8, 0x0

    aput-object v7, v6, v8

    .line 102
    invoke-virtual {v4, v0, v6}, Ljava/lang/Class;->getMethod(Ljava/lang/String;[Ljava/lang/Class;)Ljava/lang/reflect/Method;

    move-result-object v4

    iget-object v6, p0, Lcom/google/android/inputmethod/pinyin/LocalBackupImportActivity$9;->val$app:Landroid/content/Context;

    new-array v7, v5, [Ljava/lang/Object;

    aput-object v6, v7, v8

    const/4 v6, 0x0

    invoke-virtual {v4, v6, v7}, Ljava/lang/reflect/Method;->invoke(Ljava/lang/Object;[Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v4
    :try_end_0
    .catch Ljava/lang/IllegalStateException; {:try_start_0 .. :try_end_0} :catch_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_1

    .line 103
    nop

    .line 106
    :try_start_1
    const-string v7, "agb"

    invoke-static {v7}, Ljava/lang/Class;->forName(Ljava/lang/String;)Ljava/lang/Class;

    move-result-object v7

    new-array v9, v5, [Ljava/lang/Class;

    const-class v10, Landroid/content/Context;

    aput-object v10, v9, v8

    .line 107
    invoke-virtual {v7, v0, v9}, Ljava/lang/Class;->getMethod(Ljava/lang/String;[Ljava/lang/Class;)Ljava/lang/reflect/Method;

    move-result-object v0

    iget-object v7, p0, Lcom/google/android/inputmethod/pinyin/LocalBackupImportActivity$9;->val$app:Landroid/content/Context;

    new-array v5, v5, [Ljava/lang/Object;

    aput-object v7, v5, v8

    invoke-virtual {v0, v6, v5}, Ljava/lang/reflect/Method;->invoke(Ljava/lang/Object;[Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v6
    :try_end_1
    .catchall {:try_start_1 .. :try_end_1} :catchall_0

    .line 110
    goto :goto_0

    .line 108
    :catchall_0
    move-exception v0

    .line 109
    :try_start_2
    const-string v5, "no English dictionary factory"

    invoke-static {v2, v5, v0}, Landroid/util/Log;->w(Ljava/lang/String;Ljava/lang/String;Ljava/lang/Throwable;)I

    .line 111
    :goto_0
    iget-object v0, p0, Lcom/google/android/inputmethod/pinyin/LocalBackupImportActivity$9;->val$app:Landroid/content/Context;

    check-cast v4, Lcom/google/android/apps/inputmethod/libs/hmm/AbstractHmmEngineFactory;

    check-cast v6, Lcom/google/android/apps/inputmethod/libs/hmm/AbstractHmmEngineFactory;

    invoke-static {v0, v4, v6, v3}, Lcom/google/android/inputmethod/pinyin/rimesync/GoogleNativeDictionaryBridge;->importBackup(Landroid/content/Context;Lcom/google/android/apps/inputmethod/libs/hmm/AbstractHmmEngineFactory;Lcom/google/android/apps/inputmethod/libs/hmm/AbstractHmmEngineFactory;[B)Lcom/google/android/inputmethod/pinyin/rimesync/GoogleNativeDictionaryBridge$ImportResult;

    move-result-object v0

    .line 114
    new-instance v3, Ljava/lang/StringBuilder;

    invoke-direct {v3}, Ljava/lang/StringBuilder;-><init>()V

    const-string v4, "imported "

    invoke-virtual {v3, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v3

    iget v4, v0, Lcom/google/android/inputmethod/pinyin/rimesync/GoogleNativeDictionaryBridge$ImportResult;->importedCount:I

    invoke-virtual {v3, v4}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v3

    const-string v4, " entries, "

    invoke-virtual {v3, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v3

    iget v4, v0, Lcom/google/android/inputmethod/pinyin/rimesync/GoogleNativeDictionaryBridge$ImportResult;->unsupportedCount:I

    invoke-virtual {v3, v4}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v3

    const-string v4, " rows not restorable"

    invoke-virtual {v3, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v3

    invoke-virtual {v3}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v3

    invoke-static {v2, v3}, Landroid/util/Log;->i(Ljava/lang/String;Ljava/lang/String;)I

    .line 116
    iget v3, v0, Lcom/google/android/inputmethod/pinyin/rimesync/GoogleNativeDictionaryBridge$ImportResult;->importedCount:I

    if-lez v3, :cond_0

    .line 117
    new-instance v3, Ljava/lang/StringBuilder;

    invoke-direct {v3}, Ljava/lang/StringBuilder;-><init>()V

    const-string v4, "\u5df2\u5bfc\u5165 "

    invoke-virtual {v3, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v3

    iget v0, v0, Lcom/google/android/inputmethod/pinyin/rimesync/GoogleNativeDictionaryBridge$ImportResult;->importedCount:I

    invoke-virtual {v3, v0}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v0

    const-string v3, " \u6761\u8bcd\u6761"

    invoke-virtual {v0, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    goto :goto_1

    .line 118
    :cond_0
    const-string v0, "\u5907\u4efd\u91cc\u6ca1\u6709\u53ef\u5bfc\u5165\u7684\u8bcd\u6761"

    .line 128
    :goto_1
    goto :goto_2

    .line 98
    :cond_1
    new-instance v0, Ljava/lang/IllegalStateException;

    invoke-direct {v0, v1}, Ljava/lang/IllegalStateException;-><init>(Ljava/lang/String;)V

    throw v0
    :try_end_2
    .catch Ljava/lang/IllegalStateException; {:try_start_2 .. :try_end_2} :catch_0
    .catchall {:try_start_2 .. :try_end_2} :catchall_1

    .line 123
    :catchall_1
    move-exception v0

    .line 126
    const-string v1, "backup import failed"

    invoke-static {v2, v1, v0}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;Ljava/lang/Throwable;)I

    .line 127
    const-string v0, "\u5bfc\u5165\u672a\u5b8c\u6210\uff0c\u8bf7\u68c0\u67e5\u5907\u4efd\u6587\u4ef6\u540e\u91cd\u8bd5"

    goto :goto_2

    .line 119
    :catch_0
    move-exception v0

    .line 120
    invoke-static {v2, v1, v0}, Landroid/util/Log;->w(Ljava/lang/String;Ljava/lang/String;Ljava/lang/Throwable;)I

    .line 122
    nop

    .line 128
    const-string v0, "\u8bcd\u5e93\u6587\u4ef6\u5f02\u5e38\uff0c\u8bf7\u5148\u5728\u8bcd\u5178\u72b6\u6001\u9875\u68c0\u67e5\u540e\u518d\u5bfc\u5165"

    .line 130
    :goto_2
    :try_start_3
    iget-object v1, p0, Lcom/google/android/inputmethod/pinyin/LocalBackupImportActivity$9;->val$app:Landroid/content/Context;

    invoke-static {v1}, Lcom/google/android/inputmethod/pinyin/dictsafety/DictionarySafetyGuard;->request(Landroid/content/Context;)V
    :try_end_3
    .catchall {:try_start_3 .. :try_end_3} :catchall_2

    .line 133
    goto :goto_3

    .line 131
    :catchall_2
    move-exception v1

    .line 134
    :goto_3
    nop

    .line 135
    new-instance v1, Landroid/os/Handler;

    invoke-static {}, Landroid/os/Looper;->getMainLooper()Landroid/os/Looper;

    move-result-object v2

    invoke-direct {v1, v2}, Landroid/os/Handler;-><init>(Landroid/os/Looper;)V

    new-instance v2, Lcom/google/android/inputmethod/pinyin/LocalBackupImportActivity$9$1;

    invoke-direct {v2, p0, v0}, Lcom/google/android/inputmethod/pinyin/LocalBackupImportActivity$9$1;-><init>(Lcom/google/android/inputmethod/pinyin/LocalBackupImportActivity$9;Ljava/lang/String;)V

    invoke-virtual {v1, v2}, Landroid/os/Handler;->post(Ljava/lang/Runnable;)Z

    .line 140
    return-void
.end method
