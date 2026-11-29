.class public final Lcom/google/android/inputmethod/pinyin/headerplatform/HeaderAudit;
.super Ljava/lang/Object;
.source "HeaderAudit.java"


# static fields
.field private static final TAG:Ljava/lang/String; = "HeaderPlatformAudit"

.field private static volatile flags:I


# direct methods
.method static constructor <clinit>()V
    .locals 1

    .line 19
    const/4 v0, -0x1

    sput v0, Lcom/google/android/inputmethod/pinyin/headerplatform/HeaderAudit;->flags:I

    return-void
.end method

.method private constructor <init>()V
    .locals 0

    .line 21
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 22
    return-void
.end method

.method public static log(Ljava/lang/String;)V
    .locals 1

    .line 35
    sget v0, Lcom/google/android/inputmethod/pinyin/headerplatform/HeaderAudit;->flags:I

    .line 36
    if-gez v0, :cond_0

    return-void

    .line 37
    :cond_0
    and-int/lit8 v0, v0, 0x2

    if-nez v0, :cond_1

    return-void

    .line 38
    :cond_1
    const-string v0, "HeaderPlatformAudit"

    invoke-static {v0, p0}, Landroid/util/Log;->i(Ljava/lang/String;Ljava/lang/String;)I

    .line 39
    return-void
.end method

.method public static remember(Landroid/content/Context;)V
    .locals 1

    .line 26
    if-eqz p0, :cond_1

    sget v0, Lcom/google/android/inputmethod/pinyin/headerplatform/HeaderAudit;->flags:I

    if-ltz v0, :cond_0

    goto :goto_1

    .line 28
    :cond_0
    :try_start_0
    invoke-virtual {p0}, Landroid/content/Context;->getApplicationContext()Landroid/content/Context;

    move-result-object p0

    invoke-virtual {p0}, Landroid/content/Context;->getApplicationInfo()Landroid/content/pm/ApplicationInfo;

    move-result-object p0

    iget p0, p0, Landroid/content/pm/ApplicationInfo;->flags:I

    sput p0, Lcom/google/android/inputmethod/pinyin/headerplatform/HeaderAudit;->flags:I
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    .line 31
    goto :goto_0

    .line 29
    :catchall_0
    move-exception p0

    .line 30
    const/4 p0, 0x0

    sput p0, Lcom/google/android/inputmethod/pinyin/headerplatform/HeaderAudit;->flags:I

    .line 32
    :goto_0
    return-void

    .line 26
    :cond_1
    :goto_1
    return-void
.end method
