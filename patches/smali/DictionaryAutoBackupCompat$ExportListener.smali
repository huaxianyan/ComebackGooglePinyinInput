.class final Lcom/google/android/inputmethod/pinyin/DictionaryAutoBackupCompat$ExportListener;
.super Ljava/lang/Object;
.source "DictionaryAutoBackupCompat.java"

# interfaces
.implements Lcom/google/android/apps/inputmethod/libs/framework/core/TaskListener;


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lcom/google/android/inputmethod/pinyin/DictionaryAutoBackupCompat;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x1a
    name = "ExportListener"
.end annotation


# instance fields
.field private final context:Landroid/content/Context;

.field private final event:Ljava/lang/String;

.field private final finalName:Ljava/lang/String;

.field private final force:Z

.field private final partial:Landroid/net/Uri;

.field private final pendingAtStart:Z

.field private taskError:I

.field private final tree:Landroid/net/Uri;


# direct methods
.method constructor <init>(Landroid/content/Context;Landroid/net/Uri;Landroid/net/Uri;Ljava/lang/String;ZLjava/lang/String;)V
    .locals 1

    .line 300
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 301
    invoke-virtual {p1}, Landroid/content/Context;->getApplicationContext()Landroid/content/Context;

    move-result-object v0

    iput-object v0, p0, Lcom/google/android/inputmethod/pinyin/DictionaryAutoBackupCompat$ExportListener;->context:Landroid/content/Context;

    .line 302
    iput-object p2, p0, Lcom/google/android/inputmethod/pinyin/DictionaryAutoBackupCompat$ExportListener;->tree:Landroid/net/Uri;

    .line 303
    iput-object p3, p0, Lcom/google/android/inputmethod/pinyin/DictionaryAutoBackupCompat$ExportListener;->partial:Landroid/net/Uri;

    .line 304
    iput-object p4, p0, Lcom/google/android/inputmethod/pinyin/DictionaryAutoBackupCompat$ExportListener;->finalName:Ljava/lang/String;

    .line 305
    iput-boolean p5, p0, Lcom/google/android/inputmethod/pinyin/DictionaryAutoBackupCompat$ExportListener;->force:Z

    .line 306
    iput-object p6, p0, Lcom/google/android/inputmethod/pinyin/DictionaryAutoBackupCompat$ExportListener;->event:Ljava/lang/String;

    .line 307
    invoke-static {p1}, Lcom/google/android/inputmethod/pinyin/dictsafety/DictionaryCompactionGuard;->isPending(Landroid/content/Context;)Z

    move-result p1

    iput-boolean p1, p0, Lcom/google/android/inputmethod/pinyin/DictionaryAutoBackupCompat$ExportListener;->pendingAtStart:Z

    .line 308
    return-void
.end method

.method static synthetic access$1000(Lcom/google/android/inputmethod/pinyin/DictionaryAutoBackupCompat$ExportListener;)Landroid/net/Uri;
    .locals 0

    .line 289
    iget-object p0, p0, Lcom/google/android/inputmethod/pinyin/DictionaryAutoBackupCompat$ExportListener;->tree:Landroid/net/Uri;

    return-object p0
.end method

.method static synthetic access$1100(Lcom/google/android/inputmethod/pinyin/DictionaryAutoBackupCompat$ExportListener;)Ljava/lang/String;
    .locals 0

    .line 289
    iget-object p0, p0, Lcom/google/android/inputmethod/pinyin/DictionaryAutoBackupCompat$ExportListener;->finalName:Ljava/lang/String;

    return-object p0
.end method

.method static synthetic access$1200(Lcom/google/android/inputmethod/pinyin/DictionaryAutoBackupCompat$ExportListener;)Ljava/lang/String;
    .locals 0

    .line 289
    iget-object p0, p0, Lcom/google/android/inputmethod/pinyin/DictionaryAutoBackupCompat$ExportListener;->event:Ljava/lang/String;

    return-object p0
.end method

.method static synthetic access$1300(Lcom/google/android/inputmethod/pinyin/DictionaryAutoBackupCompat$ExportListener;)Z
    .locals 0

    .line 289
    iget-boolean p0, p0, Lcom/google/android/inputmethod/pinyin/DictionaryAutoBackupCompat$ExportListener;->pendingAtStart:Z

    return p0
.end method

.method static synthetic access$400(Lcom/google/android/inputmethod/pinyin/DictionaryAutoBackupCompat$ExportListener;)I
    .locals 0

    .line 289
    iget p0, p0, Lcom/google/android/inputmethod/pinyin/DictionaryAutoBackupCompat$ExportListener;->taskError:I

    return p0
.end method

.method static synthetic access$500(Lcom/google/android/inputmethod/pinyin/DictionaryAutoBackupCompat$ExportListener;)Landroid/content/Context;
    .locals 0

    .line 289
    iget-object p0, p0, Lcom/google/android/inputmethod/pinyin/DictionaryAutoBackupCompat$ExportListener;->context:Landroid/content/Context;

    return-object p0
.end method

.method static synthetic access$600(Lcom/google/android/inputmethod/pinyin/DictionaryAutoBackupCompat$ExportListener;)Landroid/net/Uri;
    .locals 0

    .line 289
    iget-object p0, p0, Lcom/google/android/inputmethod/pinyin/DictionaryAutoBackupCompat$ExportListener;->partial:Landroid/net/Uri;

    return-object p0
.end method

.method static synthetic access$800(Lcom/google/android/inputmethod/pinyin/DictionaryAutoBackupCompat$ExportListener;)Z
    .locals 0

    .line 289
    iget-boolean p0, p0, Lcom/google/android/inputmethod/pinyin/DictionaryAutoBackupCompat$ExportListener;->force:Z

    return p0
.end method


# virtual methods
.method public onTaskError(I)V
    .locals 0

    .line 312
    iput p1, p0, Lcom/google/android/inputmethod/pinyin/DictionaryAutoBackupCompat$ExportListener;->taskError:I

    return-void
.end method

.method public onTaskFinished(ZLjava/lang/Object;)V
    .locals 1

    .line 315
    invoke-static {}, Lcom/google/android/inputmethod/pinyin/DictionaryAutoBackupCompat;->access$1500()Ljava/util/concurrent/ExecutorService;

    move-result-object p2

    new-instance v0, Lcom/google/android/inputmethod/pinyin/DictionaryAutoBackupCompat$ExportListener$1;

    invoke-direct {v0, p0, p1}, Lcom/google/android/inputmethod/pinyin/DictionaryAutoBackupCompat$ExportListener$1;-><init>(Lcom/google/android/inputmethod/pinyin/DictionaryAutoBackupCompat$ExportListener;Z)V

    invoke-interface {p2, v0}, Ljava/util/concurrent/ExecutorService;->execute(Ljava/lang/Runnable;)V

    .line 327
    return-void
.end method

.method public onTaskProgress(I)V
    .locals 0

    .line 311
    return-void
.end method

.method public onTaskStart()V
    .locals 0

    .line 310
    return-void
.end method
