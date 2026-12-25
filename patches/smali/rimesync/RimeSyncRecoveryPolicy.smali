.class public final Lcom/google/android/inputmethod/pinyin/rimesync/RimeSyncRecoveryPolicy;
.super Ljava/lang/Object;
.source "RimeSyncRecoveryPolicy.java"


# direct methods
.method private constructor <init>()V
    .locals 0

    .line 4
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method

.method public static canResetBaseline(IZ)Z
    .locals 1

    .line 7
    const/4 v0, 0x1

    if-eqz p0, :cond_1

    if-ne p0, v0, :cond_0

    if-eqz p1, :cond_0

    goto :goto_0

    :cond_0
    const/4 v0, 0x0

    :cond_1
    :goto_0
    return v0
.end method
