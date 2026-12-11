.class public final Lcom/google/android/inputmethod/pinyin/dictsafety/DictionarySafetyPolicy;
.super Ljava/lang/Object;
.source "DictionarySafetyPolicy.java"


# direct methods
.method private constructor <init>()V
    .locals 0

    .line 15
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method

.method public static acceptsSnapshot(II)Z
    .locals 1

    .line 60
    if-gtz p0, :cond_0

    const/4 p0, 0x0

    return p0

    .line 61
    :cond_0
    const/4 v0, 0x1

    if-gtz p1, :cond_1

    return v0

    .line 62
    :cond_1
    invoke-static {p0, p1}, Lcom/google/android/inputmethod/pinyin/dictsafety/DictionarySafetyPolicy;->isCollapsed(II)Z

    move-result p0

    xor-int/2addr p0, v0

    return p0
.end method

.method public static canRepairWith(II)Z
    .locals 0

    .line 67
    invoke-static {p0, p1}, Lcom/google/android/inputmethod/pinyin/dictsafety/DictionarySafetyPolicy;->acceptsSnapshot(II)Z

    move-result p0

    return p0
.end method

.method public static isCollapsed(II)Z
    .locals 5

    .line 48
    const/4 v0, 0x0

    if-gez p0, :cond_0

    return v0

    .line 49
    :cond_0
    if-gtz p1, :cond_1

    return v0

    .line 50
    :cond_1
    int-to-long v1, p0

    const-wide/16 v3, 0x2

    mul-long v1, v1, v3

    int-to-long p0, p1

    cmp-long v3, v1, p0

    if-gez v3, :cond_2

    const/4 v0, 0x1

    :cond_2
    return v0
.end method

.method public static isFileCollapsed(JJ)Z
    .locals 3

    .line 24
    const-wide/16 v0, 0x0

    cmp-long v2, p2, v0

    if-lez v2, :cond_0

    const-wide/16 v0, 0x2

    mul-long p0, p0, v0

    cmp-long v0, p0, p2

    if-gez v0, :cond_0

    const/4 p0, 0x1

    goto :goto_0

    :cond_0
    const/4 p0, 0x0

    :goto_0
    return p0
.end method

.method public static nextKnownCount(II)I
    .locals 1

    .line 55
    const/4 v0, 0x0

    invoke-static {p1, v0}, Ljava/lang/Math;->max(II)I

    move-result p1

    invoke-static {p0, p1}, Ljava/lang/Math;->max(II)I

    move-result p0

    return p0
.end method

.method public static wordsLikelyStillOnDisk(JJII)Ljava/lang/Boolean;
    .locals 4

    .line 36
    const/4 v0, 0x0

    const-wide/16 v1, 0x0

    cmp-long v3, p0, v1

    if-lez v3, :cond_4

    cmp-long v3, p2, v1

    if-gtz v3, :cond_0

    goto :goto_1

    .line 37
    :cond_0
    if-gtz p4, :cond_1

    .line 40
    sget-object p0, Ljava/lang/Boolean;->TRUE:Ljava/lang/Boolean;

    return-object p0

    .line 42
    :cond_1
    if-gtz p5, :cond_2

    return-object v0

    .line 43
    :cond_2
    int-to-long v0, p4

    mul-long p0, p0, v0

    int-to-long p4, p5

    div-long/2addr p0, p4

    .line 44
    const-wide/16 p4, 0x2

    mul-long p0, p0, p4

    cmp-long p4, p2, p0

    if-lez p4, :cond_3

    const/4 p0, 0x1

    goto :goto_0

    :cond_3
    const/4 p0, 0x0

    :goto_0
    invoke-static {p0}, Ljava/lang/Boolean;->valueOf(Z)Ljava/lang/Boolean;

    move-result-object p0

    return-object p0

    .line 36
    :cond_4
    :goto_1
    return-object v0
.end method
