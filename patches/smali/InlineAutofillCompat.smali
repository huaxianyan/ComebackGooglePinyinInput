.class public final Lcom/google/android/inputmethod/pinyin/InlineAutofillCompat;
.super Ljava/lang/Object;
.source "InlineAutofillCompat.java"


# static fields
.field private static final API_R:I = 0x1e

.field private static final ATTR_COLOR_LABEL_CANDIDATE:I = 0x7f010066

.field private static final DIAGNOSTIC_TAG:Ljava/lang/String; = "HeaderPlatformAudit"

.field private static final HEADER_HEIGHT_RES_ID:I = 0x7f0d00a9

.field private static final ID_CANDIDATE_LABEL:I = 0x7f0f0183

.field private static final INFLATION_TIMEOUT_MS:J = 0x4b0L

.field private static final LAYOUT_SOFTKEY_CANDIDATE:I = 0x7f040171

.field private static final MAIN_HANDLER:Landroid/os/Handler;

.field private static final MAX_CHIP_WIDTH_DP:F = 240.0f

.field private static final MAX_SUGGESTION_COUNT:I = 0x6

.field private static final MIN_CHIP_WIDTH_DP:F = 48.0f

.field private static final PREFERENCE_KEY:Ljava/lang/String; = "enable_inline_autofill"

.field private static final PRESENTATION_SPEC_COUNT:I = 0x3

.field private static final RAIL_WIDTH_RES_ID:I = 0x7f0d0206

.field private static final REMOTE_CLIPPER:Lcom/google/android/inputmethod/pinyin/headerplatform/HeaderRemoteSurfaceClipper;

.field private static final TITLE_HEIGHT_RATIO:F = 0.34f

.field private static activeInputSession:Z

.field private static activeRequestCandidateTextColor:Ljava/lang/Integer;

.field private static completedInflations:[Z

.field private static generation:I

.field private static pendingCount:I

.field private static pendingHeaderToken:J

.field private static pendingModule:Ljava/lang/ref/WeakReference;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/lang/ref/WeakReference<",
            "Lcom/google/android/inputmethod/pinyin/headerplatform/InlineAutofillHeaderModule;",
            ">;"
        }
    .end annotation
.end field

.field private static pendingSessionToken:J

.field private static pendingViews:[Landroid/view/View;

.field private static published:Z

.field private static timeout:Ljava/lang/Runnable;


# direct methods
.method static constructor <clinit>()V
    .locals 2

    .line 65
    new-instance v0, Landroid/os/Handler;

    invoke-static {}, Landroid/os/Looper;->getMainLooper()Landroid/os/Looper;

    move-result-object v1

    invoke-direct {v0, v1}, Landroid/os/Handler;-><init>(Landroid/os/Looper;)V

    sput-object v0, Lcom/google/android/inputmethod/pinyin/InlineAutofillCompat;->MAIN_HANDLER:Landroid/os/Handler;

    .line 66
    new-instance v0, Lcom/google/android/inputmethod/pinyin/InlineAutofillCompat$1;

    invoke-direct {v0}, Lcom/google/android/inputmethod/pinyin/InlineAutofillCompat$1;-><init>()V

    sput-object v0, Lcom/google/android/inputmethod/pinyin/InlineAutofillCompat;->REMOTE_CLIPPER:Lcom/google/android/inputmethod/pinyin/headerplatform/HeaderRemoteSurfaceClipper;

    return-void
.end method

.method private constructor <init>()V
    .locals 0

    .line 85
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method

.method private static declared-synchronized acceptInflated(ILcom/google/android/inputmethod/pinyin/headerplatform/InlineAutofillHeaderModule;ILandroid/view/View;)V
    .locals 5

    const-class v0, Lcom/google/android/inputmethod/pinyin/InlineAutofillCompat;

    monitor-enter v0

    .line 305
    :try_start_0
    invoke-static {p0, p1}, Lcom/google/android/inputmethod/pinyin/InlineAutofillCompat;->isCurrentLocked(ILcom/google/android/inputmethod/pinyin/headerplatform/InlineAutofillHeaderModule;)Z

    move-result v1

    if-eqz v1, :cond_7

    sget-boolean v1, Lcom/google/android/inputmethod/pinyin/InlineAutofillCompat;->published:Z

    if-nez v1, :cond_7

    if-ltz p2, :cond_7

    sget-object v1, Lcom/google/android/inputmethod/pinyin/InlineAutofillCompat;->pendingViews:[Landroid/view/View;

    array-length v1, v1

    if-ge p2, v1, :cond_7

    sget-object v1, Lcom/google/android/inputmethod/pinyin/InlineAutofillCompat;->completedInflations:[Z

    aget-boolean v1, v1, p2

    if-eqz v1, :cond_0

    goto/16 :goto_5

    .line 309
    :cond_0
    sget-object v1, Lcom/google/android/inputmethod/pinyin/InlineAutofillCompat;->completedInflations:[Z

    const/4 v2, 0x1

    aput-boolean v2, v1, p2

    .line 310
    sget-object v1, Lcom/google/android/inputmethod/pinyin/InlineAutofillCompat;->pendingViews:[Landroid/view/View;

    aput-object p3, v1, p2

    .line 311
    if-nez p3, :cond_1

    const/4 v1, 0x0

    goto :goto_0

    :cond_1
    invoke-virtual {p3}, Landroid/view/View;->getLayoutParams()Landroid/view/ViewGroup$LayoutParams;

    move-result-object v1

    .line 312
    :goto_0
    new-instance v3, Ljava/lang/StringBuilder;

    invoke-direct {v3}, Ljava/lang/StringBuilder;-><init>()V

    const-string v4, "inline inflate callback index="

    invoke-virtual {v3, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v3

    invoke-virtual {v3, p2}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object p2

    const-string v3, " view="

    invoke-virtual {p2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p2

    if-eqz p3, :cond_2

    move v3, v2

    goto :goto_1

    :cond_2
    const/4 v3, 0x0

    :goto_1
    invoke-virtual {p2, v3}, Ljava/lang/StringBuilder;->append(Z)Ljava/lang/StringBuilder;

    move-result-object p2

    const-string v3, " size="

    invoke-virtual {p2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p2

    .line 314
    if-nez p3, :cond_3

    const-string v3, "none"

    goto :goto_2

    :cond_3
    new-instance v3, Ljava/lang/StringBuilder;

    invoke-direct {v3}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {p3}, Landroid/view/View;->getWidth()I

    move-result v4

    invoke-virtual {v3, v4}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v3

    const-string v4, "x"

    invoke-virtual {v3, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v3

    invoke-virtual {p3}, Landroid/view/View;->getHeight()I

    move-result v4

    invoke-virtual {v3, v4}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v3

    invoke-virtual {v3}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v3

    :goto_2
    invoke-virtual {p2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p2

    const-string v3, " measured="

    invoke-virtual {p2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p2

    .line 315
    if-nez p3, :cond_4

    const-string p3, "none"

    goto :goto_3

    .line 316
    :cond_4
    new-instance v3, Ljava/lang/StringBuilder;

    invoke-direct {v3}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {p3}, Landroid/view/View;->getMeasuredWidth()I

    move-result v4

    invoke-virtual {v3, v4}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v3

    const-string v4, "x"

    invoke-virtual {v3, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v3

    invoke-virtual {p3}, Landroid/view/View;->getMeasuredHeight()I

    move-result p3

    invoke-virtual {v3, p3}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object p3

    invoke-virtual {p3}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p3

    :goto_3
    invoke-virtual {p2, p3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p2

    const-string p3, " lp="

    invoke-virtual {p2, p3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p2

    .line 317
    if-nez v1, :cond_5

    const-string p3, "none"

    goto :goto_4

    :cond_5
    new-instance p3, Ljava/lang/StringBuilder;

    invoke-direct {p3}, Ljava/lang/StringBuilder;-><init>()V

    iget v3, v1, Landroid/view/ViewGroup$LayoutParams;->width:I

    invoke-virtual {p3, v3}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object p3

    const-string v3, "x"

    invoke-virtual {p3, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p3

    iget v1, v1, Landroid/view/ViewGroup$LayoutParams;->height:I

    invoke-virtual {p3, v1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object p3

    invoke-virtual {p3}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p3

    :goto_4
    invoke-virtual {p2, p3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p2

    invoke-virtual {p2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p2

    .line 312
    invoke-static {p2}, Lcom/google/android/inputmethod/pinyin/headerplatform/HeaderAudit;->log(Ljava/lang/String;)V

    .line 318
    sget p2, Lcom/google/android/inputmethod/pinyin/InlineAutofillCompat;->pendingCount:I

    sub-int/2addr p2, v2

    sput p2, Lcom/google/android/inputmethod/pinyin/InlineAutofillCompat;->pendingCount:I

    .line 319
    sget p2, Lcom/google/android/inputmethod/pinyin/InlineAutofillCompat;->pendingCount:I

    if-nez p2, :cond_6

    invoke-static {p0, p1}, Lcom/google/android/inputmethod/pinyin/InlineAutofillCompat;->publishLocked(ILcom/google/android/inputmethod/pinyin/headerplatform/InlineAutofillHeaderModule;)V
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    .line 320
    :cond_6
    monitor-exit v0

    return-void

    .line 307
    :cond_7
    :goto_5
    monitor-exit v0

    return-void

    .line 304
    :catchall_0
    move-exception p0

    :try_start_1
    monitor-exit v0
    :try_end_1
    .catchall {:try_start_1 .. :try_end_1} :catchall_0

    throw p0
.end method

.method static synthetic access$000(ILcom/google/android/inputmethod/pinyin/headerplatform/InlineAutofillHeaderModule;ILandroid/view/View;)V
    .locals 0

    .line 45
    invoke-static {p0, p1, p2, p3}, Lcom/google/android/inputmethod/pinyin/InlineAutofillCompat;->acceptInflated(ILcom/google/android/inputmethod/pinyin/headerplatform/InlineAutofillHeaderModule;ILandroid/view/View;)V

    return-void
.end method

.method static synthetic access$100(ILcom/google/android/inputmethod/pinyin/headerplatform/InlineAutofillHeaderModule;)V
    .locals 0

    .line 45
    invoke-static {p0, p1}, Lcom/google/android/inputmethod/pinyin/InlineAutofillCompat;->publishPartial(ILcom/google/android/inputmethod/pinyin/headerplatform/InlineAutofillHeaderModule;)V

    return-void
.end method

.method public static applyRemoteClip(Landroid/view/View;Landroid/graphics/Rect;)V
    .locals 0

    .line 394
    if-eqz p0, :cond_0

    .line 395
    invoke-virtual {p0, p1}, Landroid/view/View;->setClipBounds(Landroid/graphics/Rect;)V

    .line 397
    :cond_0
    return-void
.end method

.method private static cancelPendingLocked()V
    .locals 3

    .line 371
    sget-object v0, Lcom/google/android/inputmethod/pinyin/InlineAutofillCompat;->timeout:Ljava/lang/Runnable;

    const/4 v1, 0x0

    if-eqz v0, :cond_0

    .line 372
    sget-object v0, Lcom/google/android/inputmethod/pinyin/InlineAutofillCompat;->MAIN_HANDLER:Landroid/os/Handler;

    sget-object v2, Lcom/google/android/inputmethod/pinyin/InlineAutofillCompat;->timeout:Ljava/lang/Runnable;

    invoke-virtual {v0, v2}, Landroid/os/Handler;->removeCallbacks(Ljava/lang/Runnable;)V

    .line 373
    sput-object v1, Lcom/google/android/inputmethod/pinyin/InlineAutofillCompat;->timeout:Ljava/lang/Runnable;

    .line 375
    :cond_0
    const/4 v0, 0x0

    sput v0, Lcom/google/android/inputmethod/pinyin/InlineAutofillCompat;->pendingCount:I

    .line 376
    sput-object v1, Lcom/google/android/inputmethod/pinyin/InlineAutofillCompat;->pendingViews:[Landroid/view/View;

    .line 377
    sput-object v1, Lcom/google/android/inputmethod/pinyin/InlineAutofillCompat;->completedInflations:[Z

    .line 378
    sput-object v1, Lcom/google/android/inputmethod/pinyin/InlineAutofillCompat;->pendingModule:Ljava/lang/ref/WeakReference;

    .line 379
    const-wide/16 v1, 0x0

    sput-wide v1, Lcom/google/android/inputmethod/pinyin/InlineAutofillCompat;->pendingSessionToken:J

    .line 380
    sput-wide v1, Lcom/google/android/inputmethod/pinyin/InlineAutofillCompat;->pendingHeaderToken:J

    .line 381
    sput-boolean v0, Lcom/google/android/inputmethod/pinyin/InlineAutofillCompat;->published:Z

    .line 382
    return-void
.end method

.method public static declared-synchronized clear()V
    .locals 2

    const-class v0, Lcom/google/android/inputmethod/pinyin/InlineAutofillCompat;

    monitor-enter v0

    .line 434
    :try_start_0
    sget v1, Lcom/google/android/inputmethod/pinyin/InlineAutofillCompat;->generation:I

    add-int/lit8 v1, v1, 0x1

    sput v1, Lcom/google/android/inputmethod/pinyin/InlineAutofillCompat;->generation:I

    .line 435
    const/4 v1, 0x0

    sput-boolean v1, Lcom/google/android/inputmethod/pinyin/InlineAutofillCompat;->activeInputSession:Z

    .line 436
    const/4 v1, 0x0

    sput-object v1, Lcom/google/android/inputmethod/pinyin/InlineAutofillCompat;->activeRequestCandidateTextColor:Ljava/lang/Integer;

    .line 437
    invoke-static {}, Lcom/google/android/inputmethod/pinyin/InlineAutofillCompat;->cancelPendingLocked()V
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    .line 438
    monitor-exit v0

    return-void

    .line 433
    :catchall_0
    move-exception v1

    :try_start_1
    monitor-exit v0
    :try_end_1
    .catchall {:try_start_1 .. :try_end_1} :catchall_0

    throw v1
.end method

.method public static declared-synchronized createRequest(Landroid/content/Context;Landroid/os/Bundle;)Landroid/view/inputmethod/InlineSuggestionsRequest;
    .locals 12

    const-class p1, Lcom/google/android/inputmethod/pinyin/InlineAutofillCompat;

    monitor-enter p1

    .line 107
    :try_start_0
    invoke-static {p0}, Lcom/google/android/inputmethod/pinyin/headerplatform/HeaderAudit;->remember(Landroid/content/Context;)V

    .line 108
    const/4 v0, 0x0

    if-nez p0, :cond_0

    .line 109
    const-string p0, "inline request rejected api/context"

    invoke-static {p0}, Lcom/google/android/inputmethod/pinyin/headerplatform/HeaderAudit;->log(Ljava/lang/String;)V
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    .line 110
    monitor-exit p1

    return-object v0

    .line 112
    :cond_0
    :try_start_1
    invoke-static {p0}, Lcom/google/android/inputmethod/pinyin/InlineAutofillCompat;->isEnabled(Landroid/content/Context;)Z

    move-result v1
    :try_end_1
    .catchall {:try_start_1 .. :try_end_1} :catchall_0

    if-nez v1, :cond_1

    .line 115
    monitor-exit p1

    return-object v0

    .line 117
    :cond_1
    :try_start_2
    sget v1, Lcom/google/android/inputmethod/pinyin/InlineAutofillCompat;->generation:I

    const/4 v2, 0x1

    add-int/2addr v1, v2

    sput v1, Lcom/google/android/inputmethod/pinyin/InlineAutofillCompat;->generation:I

    .line 118
    sput-boolean v2, Lcom/google/android/inputmethod/pinyin/InlineAutofillCompat;->activeInputSession:Z

    .line 119
    invoke-static {}, Lcom/google/android/inputmethod/pinyin/InlineAutofillCompat;->cancelPendingLocked()V

    .line 120
    invoke-static {p0}, Lcom/google/android/inputmethod/pinyin/InlineAutofillCompat;->findModule(Landroid/content/Context;)Lcom/google/android/inputmethod/pinyin/headerplatform/InlineAutofillHeaderModule;

    move-result-object v1

    .line 121
    new-instance v3, Ljava/lang/StringBuilder;

    invoke-direct {v3}, Ljava/lang/StringBuilder;-><init>()V

    const-string v4, "inline request generation="

    invoke-virtual {v3, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v3

    sget v4, Lcom/google/android/inputmethod/pinyin/InlineAutofillCompat;->generation:I

    invoke-virtual {v3, v4}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v3

    const-string v4, " module="

    invoke-virtual {v3, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v3

    const/4 v4, 0x0

    if-eqz v1, :cond_2

    move v5, v2

    goto :goto_0

    :cond_2
    move v5, v4

    :goto_0
    invoke-virtual {v3, v5}, Ljava/lang/StringBuilder;->append(Z)Ljava/lang/StringBuilder;

    move-result-object v3

    const-string v5, " session="

    invoke-virtual {v3, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v3

    if-eqz v1, :cond_3

    .line 123
    invoke-virtual {v1}, Lcom/google/android/inputmethod/pinyin/headerplatform/InlineAutofillHeaderModule;->isSessionAvailable()Z

    move-result v5

    if-eqz v5, :cond_3

    move v5, v2

    goto :goto_1

    :cond_3
    move v5, v4

    :goto_1
    invoke-virtual {v3, v5}, Ljava/lang/StringBuilder;->append(Z)Ljava/lang/StringBuilder;

    move-result-object v3

    const-string v5, " header="

    invoke-virtual {v3, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v3

    if-eqz v1, :cond_4

    .line 124
    invoke-virtual {v1}, Lcom/google/android/inputmethod/pinyin/headerplatform/InlineAutofillHeaderModule;->getHeaderToken()J

    move-result-wide v5

    const-wide/16 v7, 0x0

    cmp-long v5, v5, v7

    if-lez v5, :cond_4

    move v5, v2

    goto :goto_2

    :cond_4
    move v5, v4

    :goto_2
    invoke-virtual {v3, v5}, Ljava/lang/StringBuilder;->append(Z)Ljava/lang/StringBuilder;

    move-result-object v3

    invoke-virtual {v3}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v3

    .line 121
    invoke-static {v3}, Lcom/google/android/inputmethod/pinyin/headerplatform/HeaderAudit;->log(Ljava/lang/String;)V

    .line 125
    if-eqz v1, :cond_5

    invoke-virtual {v1}, Lcom/google/android/inputmethod/pinyin/headerplatform/InlineAutofillHeaderModule;->clearRemoteViews()V

    .line 127
    :cond_5
    invoke-virtual {p0}, Landroid/content/Context;->getResources()Landroid/content/res/Resources;

    move-result-object v3

    .line 128
    invoke-virtual {v3}, Landroid/content/res/Resources;->getDisplayMetrics()Landroid/util/DisplayMetrics;

    move-result-object v5

    .line 133
    invoke-static {p0}, Lcom/google/android/inputmethod/pinyin/FloatingKeyboardCompat;->currentCardScale(Landroid/content/Context;)F

    move-result v6

    .line 134
    const v7, 0x7f0d00a9

    invoke-virtual {v3, v7}, Landroid/content/res/Resources;->getDimensionPixelSize(I)I

    move-result v7

    .line 135
    iget v8, v5, Landroid/util/DisplayMetrics;->density:F

    const/high16 v9, 0x42400000    # 48.0f

    mul-float/2addr v8, v9

    invoke-static {v8}, Ljava/lang/Math;->round(F)I

    move-result v8

    invoke-static {v2, v8}, Ljava/lang/Math;->max(II)I

    move-result v8

    .line 136
    iget v9, v5, Landroid/util/DisplayMetrics;->density:F

    const/high16 v10, 0x43700000    # 240.0f

    mul-float/2addr v9, v10

    .line 137
    invoke-static {v9}, Ljava/lang/Math;->round(F)I

    move-result v9

    .line 136
    invoke-static {v8, v9}, Ljava/lang/Math;->max(II)I

    move-result v9

    .line 138
    const v10, 0x7f0d0206

    invoke-virtual {v3, v10}, Landroid/content/res/Resources;->getDimensionPixelSize(I)I

    move-result v10

    .line 139
    iget v11, v5, Landroid/util/DisplayMetrics;->widthPixels:I

    if-lez v11, :cond_6

    iget v11, v5, Landroid/util/DisplayMetrics;->widthPixels:I

    goto :goto_3

    :cond_6
    move v11, v9

    .line 140
    :goto_3
    mul-int/lit8 v10, v10, 0x2

    sub-int v10, v11, v10

    invoke-static {v8, v10}, Ljava/lang/Math;->max(II)I

    move-result v10

    .line 141
    invoke-static {v9, v10}, Ljava/lang/Math;->min(II)I

    move-result v9

    invoke-static {v8, v9}, Ljava/lang/Math;->max(II)I

    move-result v9

    .line 143
    int-to-float v8, v8

    mul-float/2addr v8, v6

    invoke-static {v8}, Ljava/lang/Math;->round(F)I

    move-result v8

    invoke-static {v2, v8}, Ljava/lang/Math;->max(II)I

    move-result v8

    .line 144
    int-to-float v9, v9

    mul-float/2addr v9, v6

    invoke-static {v9}, Ljava/lang/Math;->round(F)I

    move-result v9

    invoke-static {v8, v9}, Ljava/lang/Math;->max(II)I

    move-result v9

    .line 145
    int-to-float v7, v7

    mul-float/2addr v7, v6

    invoke-static {v7}, Ljava/lang/Math;->round(F)I

    move-result v7

    invoke-static {v2, v7}, Ljava/lang/Math;->max(II)I

    move-result v2

    .line 146
    new-instance v7, Landroid/util/Size;

    invoke-direct {v7, v8, v2}, Landroid/util/Size;-><init>(II)V

    .line 147
    new-instance v10, Landroid/util/Size;

    invoke-direct {v10, v9, v2}, Landroid/util/Size;-><init>(II)V

    .line 151
    if-nez v1, :cond_7

    .line 152
    goto :goto_4

    :cond_7
    invoke-virtual {v1}, Lcom/google/android/inputmethod/pinyin/headerplatform/InlineAutofillHeaderModule;->getCurrentCandidateTextColor()Ljava/lang/Integer;

    move-result-object v0

    .line 153
    :goto_4
    if-nez v0, :cond_8

    .line 154
    const v0, 0x7f010066

    invoke-static {p0, v0}, Lcom/google/android/inputmethod/pinyin/InlineAutofillCompat;->resolveKeyboardThemeCandidateColor(Landroid/content/Context;I)Ljava/lang/Integer;

    move-result-object v0

    .line 157
    :cond_8
    sput-object v0, Lcom/google/android/inputmethod/pinyin/InlineAutofillCompat;->activeRequestCandidateTextColor:Ljava/lang/Integer;

    .line 158
    new-instance p0, Ljava/lang/StringBuilder;

    invoke-direct {p0}, Ljava/lang/StringBuilder;-><init>()V

    const-string v1, "inline request geometry orientation="

    invoke-virtual {p0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p0

    .line 159
    invoke-virtual {v3}, Landroid/content/res/Resources;->getConfiguration()Landroid/content/res/Configuration;

    move-result-object v1

    iget v1, v1, Landroid/content/res/Configuration;->orientation:I

    invoke-virtual {p0, v1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object p0

    const-string v1, " night="

    invoke-virtual {p0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p0

    .line 160
    invoke-virtual {v3}, Landroid/content/res/Resources;->getConfiguration()Landroid/content/res/Configuration;

    move-result-object v1

    iget v1, v1, Landroid/content/res/Configuration;->uiMode:I

    and-int/lit8 v1, v1, 0x30

    invoke-virtual {p0, v1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object p0

    const-string v1, " screen="

    invoke-virtual {p0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p0

    invoke-virtual {p0, v11}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object p0

    const-string v1, "x"

    invoke-virtual {p0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p0

    iget v1, v5, Landroid/util/DisplayMetrics;->heightPixels:I

    invoke-virtual {p0, v1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object p0

    const-string v1, " specMin="

    invoke-virtual {p0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p0

    invoke-virtual {p0, v8}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object p0

    const-string v1, "x"

    invoke-virtual {p0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p0

    invoke-virtual {p0, v2}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object p0

    const-string v1, " specMax="

    invoke-virtual {p0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p0

    invoke-virtual {p0, v9}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object p0

    const-string v1, "x"

    invoke-virtual {p0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p0

    invoke-virtual {p0, v2}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object p0

    const-string v1, " cardScale="

    invoke-virtual {p0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p0

    invoke-virtual {p0, v6}, Ljava/lang/StringBuilder;->append(F)Ljava/lang/StringBuilder;

    move-result-object p0

    invoke-virtual {p0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p0

    .line 158
    invoke-static {p0}, Lcom/google/android/inputmethod/pinyin/headerplatform/HeaderAudit;->log(Ljava/lang/String;)V

    .line 169
    new-instance p0, Landroidx/autofill/inline/common/ViewStyle$Builder;

    invoke-direct {p0}, Landroidx/autofill/inline/common/ViewStyle$Builder;-><init>()V

    .line 170
    invoke-virtual {p0, v4}, Landroidx/autofill/inline/common/ViewStyle$Builder;->setBackgroundColor(I)Landroidx/autofill/inline/common/ViewStyle$BaseBuilder;

    move-result-object p0

    check-cast p0, Landroidx/autofill/inline/common/ViewStyle$Builder;

    .line 171
    invoke-virtual {p0, v4, v4, v4, v4}, Landroidx/autofill/inline/common/ViewStyle$Builder;->setPadding(IIII)Landroidx/autofill/inline/common/ViewStyle$BaseBuilder;

    move-result-object p0

    check-cast p0, Landroidx/autofill/inline/common/ViewStyle$Builder;

    .line 172
    invoke-virtual {p0, v4, v4, v4, v4}, Landroidx/autofill/inline/common/ViewStyle$Builder;->setLayoutMargin(IIII)Landroidx/autofill/inline/common/ViewStyle$BaseBuilder;

    move-result-object p0

    check-cast p0, Landroidx/autofill/inline/common/ViewStyle$Builder;

    .line 173
    invoke-virtual {p0}, Landroidx/autofill/inline/common/ViewStyle$Builder;->build()Landroidx/autofill/inline/common/ViewStyle;

    move-result-object p0

    .line 178
    new-instance v1, Landroidx/autofill/inline/common/TextViewStyle$Builder;

    invoke-direct {v1}, Landroidx/autofill/inline/common/TextViewStyle$Builder;-><init>()V

    .line 179
    new-instance v3, Landroidx/autofill/inline/common/TextViewStyle$Builder;

    invoke-direct {v3}, Landroidx/autofill/inline/common/TextViewStyle$Builder;-><init>()V

    .line 180
    if-eqz v0, :cond_9

    .line 181
    invoke-virtual {v0}, Ljava/lang/Integer;->intValue()I

    move-result v0

    .line 182
    invoke-virtual {v1, v0}, Landroidx/autofill/inline/common/TextViewStyle$Builder;->setTextColor(I)Landroidx/autofill/inline/common/TextViewStyle$Builder;

    .line 183
    invoke-virtual {v3, v0}, Landroidx/autofill/inline/common/TextViewStyle$Builder;->setTextColor(I)Landroidx/autofill/inline/common/TextViewStyle$Builder;

    .line 185
    :cond_9
    const/high16 v0, 0x3f800000    # 1.0f

    cmpg-float v0, v6, v0

    if-gez v0, :cond_a

    .line 189
    int-to-float v0, v2

    const v2, 0x3eae147b    # 0.34f

    mul-float/2addr v0, v2

    iget v2, v5, Landroid/util/DisplayMetrics;->density:F

    div-float/2addr v0, v2

    .line 190
    invoke-virtual {v1, v0}, Landroidx/autofill/inline/common/TextViewStyle$Builder;->setTextSize(F)Landroidx/autofill/inline/common/TextViewStyle$Builder;

    .line 191
    invoke-virtual {v3, v0}, Landroidx/autofill/inline/common/TextViewStyle$Builder;->setTextSize(F)Landroidx/autofill/inline/common/TextViewStyle$Builder;

    .line 193
    :cond_a
    invoke-virtual {v1}, Landroidx/autofill/inline/common/TextViewStyle$Builder;->build()Landroidx/autofill/inline/common/TextViewStyle;

    move-result-object v0

    .line 194
    invoke-virtual {v3}, Landroidx/autofill/inline/common/TextViewStyle$Builder;->build()Landroidx/autofill/inline/common/TextViewStyle;

    move-result-object v1

    .line 195
    invoke-static {}, Landroidx/autofill/inline/UiVersions;->newStylesBuilder()Landroidx/autofill/inline/UiVersions$StylesBuilder;

    move-result-object v2

    .line 196
    invoke-static {}, Landroidx/autofill/inline/v1/InlineSuggestionUi;->newStyleBuilder()Landroidx/autofill/inline/v1/InlineSuggestionUi$Style$Builder;

    move-result-object v3

    .line 197
    invoke-virtual {v3, p0}, Landroidx/autofill/inline/v1/InlineSuggestionUi$Style$Builder;->setChipStyle(Landroidx/autofill/inline/common/ViewStyle;)Landroidx/autofill/inline/v1/InlineSuggestionUi$Style$Builder;

    move-result-object v3

    .line 198
    invoke-virtual {v3, p0}, Landroidx/autofill/inline/v1/InlineSuggestionUi$Style$Builder;->setSingleIconChipStyle(Landroidx/autofill/inline/common/ViewStyle;)Landroidx/autofill/inline/v1/InlineSuggestionUi$Style$Builder;

    move-result-object p0

    .line 199
    invoke-virtual {p0, v0}, Landroidx/autofill/inline/v1/InlineSuggestionUi$Style$Builder;->setTitleStyle(Landroidx/autofill/inline/common/TextViewStyle;)Landroidx/autofill/inline/v1/InlineSuggestionUi$Style$Builder;

    move-result-object p0

    .line 200
    invoke-virtual {p0, v1}, Landroidx/autofill/inline/v1/InlineSuggestionUi$Style$Builder;->setSubtitleStyle(Landroidx/autofill/inline/common/TextViewStyle;)Landroidx/autofill/inline/v1/InlineSuggestionUi$Style$Builder;

    move-result-object p0

    .line 201
    invoke-virtual {p0}, Landroidx/autofill/inline/v1/InlineSuggestionUi$Style$Builder;->build()Landroidx/autofill/inline/v1/InlineSuggestionUi$Style;

    move-result-object p0

    .line 196
    invoke-virtual {v2, p0}, Landroidx/autofill/inline/UiVersions$StylesBuilder;->addStyle(Landroidx/autofill/inline/UiVersions$Style;)Landroidx/autofill/inline/UiVersions$StylesBuilder;

    move-result-object p0

    .line 202
    invoke-virtual {p0}, Landroidx/autofill/inline/UiVersions$StylesBuilder;->build()Landroid/os/Bundle;

    move-result-object p0

    .line 203
    new-instance v0, Landroid/widget/inline/InlinePresentationSpec$Builder;

    invoke-direct {v0, v7, v10}, Landroid/widget/inline/InlinePresentationSpec$Builder;-><init>(Landroid/util/Size;Landroid/util/Size;)V

    .line 204
    invoke-virtual {v0, p0}, Landroid/widget/inline/InlinePresentationSpec$Builder;->setStyle(Landroid/os/Bundle;)Landroid/widget/inline/InlinePresentationSpec$Builder;

    move-result-object p0

    .line 205
    invoke-virtual {p0}, Landroid/widget/inline/InlinePresentationSpec$Builder;->build()Landroid/widget/inline/InlinePresentationSpec;

    move-result-object p0

    .line 206
    new-instance v0, Ljava/util/ArrayList;

    const/4 v1, 0x3

    invoke-direct {v0, v1}, Ljava/util/ArrayList;-><init>(I)V

    .line 208
    nop

    :goto_5
    if-ge v4, v1, :cond_b

    .line 209
    invoke-virtual {v0, p0}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    .line 208
    add-int/lit8 v4, v4, 0x1

    goto :goto_5

    .line 211
    :cond_b
    new-instance p0, Landroid/view/inputmethod/InlineSuggestionsRequest$Builder;

    invoke-direct {p0, v0}, Landroid/view/inputmethod/InlineSuggestionsRequest$Builder;-><init>(Ljava/util/List;)V

    .line 212
    const/4 v0, 0x6

    invoke-virtual {p0, v0}, Landroid/view/inputmethod/InlineSuggestionsRequest$Builder;->setMaxSuggestionCount(I)Landroid/view/inputmethod/InlineSuggestionsRequest$Builder;

    move-result-object p0

    .line 213
    invoke-virtual {p0}, Landroid/view/inputmethod/InlineSuggestionsRequest$Builder;->build()Landroid/view/inputmethod/InlineSuggestionsRequest;

    move-result-object p0
    :try_end_2
    .catchall {:try_start_2 .. :try_end_2} :catchall_0

    .line 211
    monitor-exit p1

    return-object p0

    .line 106
    :catchall_0
    move-exception p0

    :try_start_3
    monitor-exit p1
    :try_end_3
    .catchall {:try_start_3 .. :try_end_3} :catchall_0

    throw p0
.end method

.method private static findModule(Landroid/content/Context;)Lcom/google/android/inputmethod/pinyin/headerplatform/InlineAutofillHeaderModule;
    .locals 2

    .line 385
    invoke-static {p0}, Lcom/google/android/inputmethod/pinyin/headerplatform/HeaderPlatformOwners;->find(Landroid/content/Context;)Lcom/google/android/inputmethod/pinyin/headerplatform/HeaderPlatformOwner;

    move-result-object p0

    .line 386
    const/4 v0, 0x0

    if-nez p0, :cond_0

    return-object v0

    .line 387
    :cond_0
    invoke-interface {p0}, Lcom/google/android/inputmethod/pinyin/headerplatform/HeaderPlatformOwner;->getHeaderPlatformController()Lcom/google/android/inputmethod/pinyin/headerplatform/HeaderPlatformController;

    move-result-object p0

    const-string v1, "inline-autofill"

    invoke-virtual {p0, v1}, Lcom/google/android/inputmethod/pinyin/headerplatform/HeaderPlatformController;->getRegisteredModule(Ljava/lang/String;)Lcom/google/android/inputmethod/pinyin/headerplatform/HeaderModule;

    move-result-object p0

    .line 389
    instance-of v1, p0, Lcom/google/android/inputmethod/pinyin/headerplatform/InlineAutofillHeaderModule;

    if-eqz v1, :cond_1

    .line 390
    move-object v0, p0

    check-cast v0, Lcom/google/android/inputmethod/pinyin/headerplatform/InlineAutofillHeaderModule;

    goto :goto_0

    :cond_1
    nop

    .line 389
    :goto_0
    return-object v0
.end method

.method public static declared-synchronized handleResponse(Landroid/content/Context;Landroid/view/inputmethod/InlineSuggestionsResponse;)Z
    .locals 11

    const-class v0, Lcom/google/android/inputmethod/pinyin/InlineAutofillCompat;

    monitor-enter v0

    .line 218
    :try_start_0
    sget-boolean v1, Lcom/google/android/inputmethod/pinyin/InlineAutofillCompat;->activeInputSession:Z

    const/4 v2, 0x0

    if-eqz v1, :cond_b

    if-eqz p0, :cond_b

    if-nez p1, :cond_0

    goto/16 :goto_7

    .line 223
    :cond_0
    invoke-static {p0}, Lcom/google/android/inputmethod/pinyin/InlineAutofillCompat;->findModule(Landroid/content/Context;)Lcom/google/android/inputmethod/pinyin/headerplatform/InlineAutofillHeaderModule;

    move-result-object v1

    .line 224
    const/4 v3, 0x1

    if-eqz v1, :cond_9

    invoke-virtual {v1}, Lcom/google/android/inputmethod/pinyin/headerplatform/InlineAutofillHeaderModule;->isSessionAvailable()Z

    move-result v4

    if-nez v4, :cond_1

    goto/16 :goto_5

    .line 229
    :cond_1
    invoke-virtual {p1}, Landroid/view/inputmethod/InlineSuggestionsResponse;->getInlineSuggestions()Ljava/util/List;

    move-result-object p1

    .line 230
    if-nez p1, :cond_2

    move v4, v2

    goto :goto_0

    :cond_2
    invoke-interface {p1}, Ljava/util/List;->size()I

    move-result v4

    const/4 v5, 0x6

    invoke-static {v5, v4}, Ljava/lang/Math;->min(II)I

    move-result v4

    .line 231
    :goto_0
    if-nez v4, :cond_5

    .line 238
    new-instance p0, Ljava/lang/StringBuilder;

    invoke-direct {p0}, Ljava/lang/StringBuilder;-><init>()V

    const-string p1, "inline empty response pending="

    invoke-virtual {p0, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p0

    sget-object p1, Lcom/google/android/inputmethod/pinyin/InlineAutofillCompat;->pendingViews:[Landroid/view/View;

    if-eqz p1, :cond_3

    move p1, v3

    goto :goto_1

    :cond_3
    move p1, v2

    :goto_1
    invoke-virtual {p0, p1}, Ljava/lang/StringBuilder;->append(Z)Ljava/lang/StringBuilder;

    move-result-object p0

    const-string p1, " published="

    invoke-virtual {p0, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p0

    sget-boolean p1, Lcom/google/android/inputmethod/pinyin/InlineAutofillCompat;->published:Z

    invoke-virtual {p0, p1}, Ljava/lang/StringBuilder;->append(Z)Ljava/lang/StringBuilder;

    move-result-object p0

    invoke-virtual {p0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p0

    invoke-static {p0}, Lcom/google/android/inputmethod/pinyin/headerplatform/HeaderAudit;->log(Ljava/lang/String;)V

    .line 240
    sget-object p0, Lcom/google/android/inputmethod/pinyin/InlineAutofillCompat;->pendingViews:[Landroid/view/View;

    if-nez p0, :cond_4

    .line 241
    invoke-virtual {v1}, Lcom/google/android/inputmethod/pinyin/headerplatform/InlineAutofillHeaderModule;->clearRemoteViews()V

    .line 242
    sput-boolean v2, Lcom/google/android/inputmethod/pinyin/InlineAutofillCompat;->published:Z
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    .line 244
    :cond_4
    monitor-exit v0

    return v3

    .line 247
    :cond_5
    :try_start_1
    sget v5, Lcom/google/android/inputmethod/pinyin/InlineAutofillCompat;->generation:I

    add-int/2addr v5, v3

    sput v5, Lcom/google/android/inputmethod/pinyin/InlineAutofillCompat;->generation:I

    .line 248
    invoke-static {}, Lcom/google/android/inputmethod/pinyin/InlineAutofillCompat;->cancelPendingLocked()V

    .line 249
    invoke-virtual {v1}, Lcom/google/android/inputmethod/pinyin/headerplatform/InlineAutofillHeaderModule;->clearRemoteViews()V

    .line 250
    new-instance v5, Ljava/lang/StringBuilder;

    invoke-direct {v5}, Ljava/lang/StringBuilder;-><init>()V

    const-string v6, "inline response accepted count="

    invoke-virtual {v5, v6}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v5

    invoke-virtual {v5, v4}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v5

    const-string v6, " generation="

    invoke-virtual {v5, v6}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v5

    sget v6, Lcom/google/android/inputmethod/pinyin/InlineAutofillCompat;->generation:I

    invoke-virtual {v5, v6}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v5

    const-string v6, " header="

    invoke-virtual {v5, v6}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v5

    .line 251
    invoke-virtual {v1}, Lcom/google/android/inputmethod/pinyin/headerplatform/InlineAutofillHeaderModule;->getHeaderToken()J

    move-result-wide v6

    const-wide/16 v8, 0x0

    cmp-long v6, v6, v8

    if-lez v6, :cond_6

    move v6, v3

    goto :goto_2

    :cond_6
    move v6, v2

    :goto_2
    invoke-virtual {v5, v6}, Ljava/lang/StringBuilder;->append(Z)Ljava/lang/StringBuilder;

    move-result-object v5

    invoke-virtual {v5}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v5

    .line 250
    invoke-static {v5}, Lcom/google/android/inputmethod/pinyin/headerplatform/HeaderAudit;->log(Ljava/lang/String;)V

    .line 252
    sget v5, Lcom/google/android/inputmethod/pinyin/InlineAutofillCompat;->generation:I

    .line 253
    new-instance v6, Ljava/lang/ref/WeakReference;

    invoke-direct {v6, v1}, Ljava/lang/ref/WeakReference;-><init>(Ljava/lang/Object;)V

    .line 255
    sput v4, Lcom/google/android/inputmethod/pinyin/InlineAutofillCompat;->pendingCount:I

    .line 256
    new-array v7, v4, [Landroid/view/View;

    sput-object v7, Lcom/google/android/inputmethod/pinyin/InlineAutofillCompat;->pendingViews:[Landroid/view/View;

    .line 257
    new-array v7, v4, [Z

    sput-object v7, Lcom/google/android/inputmethod/pinyin/InlineAutofillCompat;->completedInflations:[Z

    .line 258
    sput-object v6, Lcom/google/android/inputmethod/pinyin/InlineAutofillCompat;->pendingModule:Ljava/lang/ref/WeakReference;

    .line 259
    invoke-virtual {v1}, Lcom/google/android/inputmethod/pinyin/headerplatform/InlineAutofillHeaderModule;->getSessionToken()J

    move-result-wide v7

    sput-wide v7, Lcom/google/android/inputmethod/pinyin/InlineAutofillCompat;->pendingSessionToken:J

    .line 260
    invoke-virtual {v1}, Lcom/google/android/inputmethod/pinyin/headerplatform/InlineAutofillHeaderModule;->getHeaderToken()J

    move-result-wide v7

    sput-wide v7, Lcom/google/android/inputmethod/pinyin/InlineAutofillCompat;->pendingHeaderToken:J

    .line 261
    sput-boolean v2, Lcom/google/android/inputmethod/pinyin/InlineAutofillCompat;->published:Z

    .line 262
    invoke-virtual {p0}, Landroid/content/Context;->getMainExecutor()Ljava/util/concurrent/Executor;

    move-result-object v1

    .line 268
    new-instance v7, Landroid/util/Size;

    const/4 v8, -0x2

    invoke-direct {v7, v8, v8}, Landroid/util/Size;-><init>(II)V
    :try_end_1
    .catchall {:try_start_1 .. :try_end_1} :catchall_0

    .line 271
    nop

    :goto_3
    if-ge v2, v4, :cond_7

    .line 272
    nop

    .line 274
    :try_start_2
    invoke-interface {p1, v2}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object v8

    check-cast v8, Landroid/view/inputmethod/InlineSuggestion;

    new-instance v9, Lcom/google/android/inputmethod/pinyin/InlineAutofillCompat$2;

    invoke-direct {v9, v5, v6, v2}, Lcom/google/android/inputmethod/pinyin/InlineAutofillCompat$2;-><init>(ILjava/lang/ref/WeakReference;I)V

    invoke-virtual {v8, p0, v7, v1, v9}, Landroid/view/inputmethod/InlineSuggestion;->inflate(Landroid/content/Context;Landroid/util/Size;Ljava/util/concurrent/Executor;Ljava/util/function/Consumer;)V
    :try_end_2
    .catch Ljava/lang/RuntimeException; {:try_start_2 .. :try_end_2} :catch_0
    .catchall {:try_start_2 .. :try_end_2} :catchall_0

    .line 288
    goto :goto_4

    .line 284
    :catch_0
    move-exception v8

    .line 285
    :try_start_3
    new-instance v9, Ljava/lang/StringBuilder;

    invoke-direct {v9}, Ljava/lang/StringBuilder;-><init>()V

    const-string v10, "inline inflate threw index="

    invoke-virtual {v9, v10}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v9

    invoke-virtual {v9, v2}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v9

    const-string v10, " type="

    invoke-virtual {v9, v10}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v9

    .line 286
    invoke-virtual {v8}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    move-result-object v8

    invoke-virtual {v8}, Ljava/lang/Class;->getSimpleName()Ljava/lang/String;

    move-result-object v8

    invoke-virtual {v9, v8}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v8

    invoke-virtual {v8}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v8

    .line 285
    invoke-static {v8}, Lcom/google/android/inputmethod/pinyin/headerplatform/HeaderAudit;->log(Ljava/lang/String;)V

    .line 287
    invoke-virtual {v6}, Ljava/lang/ref/WeakReference;->get()Ljava/lang/Object;

    move-result-object v8

    check-cast v8, Lcom/google/android/inputmethod/pinyin/headerplatform/InlineAutofillHeaderModule;

    const/4 v9, 0x0

    invoke-static {v5, v8, v2, v9}, Lcom/google/android/inputmethod/pinyin/InlineAutofillCompat;->acceptInflated(ILcom/google/android/inputmethod/pinyin/headerplatform/InlineAutofillHeaderModule;ILandroid/view/View;)V

    .line 271
    :goto_4
    add-int/lit8 v2, v2, 0x1

    goto :goto_3

    .line 291
    :cond_7
    sget-boolean p0, Lcom/google/android/inputmethod/pinyin/InlineAutofillCompat;->published:Z

    if-nez p0, :cond_8

    .line 292
    new-instance p0, Lcom/google/android/inputmethod/pinyin/InlineAutofillCompat$3;

    invoke-direct {p0, v5, v6}, Lcom/google/android/inputmethod/pinyin/InlineAutofillCompat$3;-><init>(ILjava/lang/ref/WeakReference;)V

    sput-object p0, Lcom/google/android/inputmethod/pinyin/InlineAutofillCompat;->timeout:Ljava/lang/Runnable;

    .line 298
    sget-object p0, Lcom/google/android/inputmethod/pinyin/InlineAutofillCompat;->MAIN_HANDLER:Landroid/os/Handler;

    sget-object p1, Lcom/google/android/inputmethod/pinyin/InlineAutofillCompat;->timeout:Ljava/lang/Runnable;

    const-wide/16 v1, 0x4b0

    invoke-virtual {p0, p1, v1, v2}, Landroid/os/Handler;->postDelayed(Ljava/lang/Runnable;J)Z
    :try_end_3
    .catchall {:try_start_3 .. :try_end_3} :catchall_0

    .line 300
    :cond_8
    monitor-exit v0

    return v3

    .line 225
    :cond_9
    :goto_5
    :try_start_4
    new-instance p0, Ljava/lang/StringBuilder;

    invoke-direct {p0}, Ljava/lang/StringBuilder;-><init>()V

    const-string p1, "inline response rejected module/session module="

    invoke-virtual {p0, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p0

    if-eqz v1, :cond_a

    goto :goto_6

    :cond_a
    move v3, v2

    :goto_6
    invoke-virtual {p0, v3}, Ljava/lang/StringBuilder;->append(Z)Ljava/lang/StringBuilder;

    move-result-object p0

    invoke-virtual {p0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p0

    invoke-static {p0}, Lcom/google/android/inputmethod/pinyin/headerplatform/HeaderAudit;->log(Ljava/lang/String;)V
    :try_end_4
    .catchall {:try_start_4 .. :try_end_4} :catchall_0

    .line 227
    monitor-exit v0

    return v2

    .line 219
    :cond_b
    :goto_7
    :try_start_5
    const-string p0, "inline response rejected active/context/response"

    invoke-static {p0}, Lcom/google/android/inputmethod/pinyin/headerplatform/HeaderAudit;->log(Ljava/lang/String;)V
    :try_end_5
    .catchall {:try_start_5 .. :try_end_5} :catchall_0

    .line 220
    monitor-exit v0

    return v2

    .line 217
    :catchall_0
    move-exception p0

    :try_start_6
    monitor-exit v0
    :try_end_6
    .catchall {:try_start_6 .. :try_end_6} :catchall_0

    throw p0
.end method

.method private static isCurrentLocked(ILcom/google/android/inputmethod/pinyin/headerplatform/InlineAutofillHeaderModule;)Z
    .locals 2

    .line 331
    sget v0, Lcom/google/android/inputmethod/pinyin/InlineAutofillCompat;->generation:I

    if-ne p0, v0, :cond_0

    sget-boolean p0, Lcom/google/android/inputmethod/pinyin/InlineAutofillCompat;->activeInputSession:Z

    if-eqz p0, :cond_0

    if-eqz p1, :cond_0

    sget-wide v0, Lcom/google/android/inputmethod/pinyin/InlineAutofillCompat;->pendingSessionToken:J

    .line 334
    invoke-virtual {p1, v0, v1}, Lcom/google/android/inputmethod/pinyin/headerplatform/InlineAutofillHeaderModule;->isSessionAvailableFor(J)Z

    move-result p0

    if-eqz p0, :cond_0

    sget-object p0, Lcom/google/android/inputmethod/pinyin/InlineAutofillCompat;->pendingModule:Ljava/lang/ref/WeakReference;

    if-eqz p0, :cond_0

    sget-object p0, Lcom/google/android/inputmethod/pinyin/InlineAutofillCompat;->pendingModule:Ljava/lang/ref/WeakReference;

    .line 336
    invoke-virtual {p0}, Ljava/lang/ref/WeakReference;->get()Ljava/lang/Object;

    move-result-object p0

    if-ne p0, p1, :cond_0

    sget-object p0, Lcom/google/android/inputmethod/pinyin/InlineAutofillCompat;->pendingViews:[Landroid/view/View;

    if-eqz p0, :cond_0

    const/4 p0, 0x1

    goto :goto_0

    :cond_0
    const/4 p0, 0x0

    .line 331
    :goto_0
    return p0
.end method

.method private static isEnabled(Landroid/content/Context;)Z
    .locals 3

    .line 96
    const/4 v0, 0x1

    :try_start_0
    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    .line 97
    invoke-virtual {p0}, Landroid/content/Context;->getPackageName()Ljava/lang/String;

    move-result-object v2

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    const-string v2, "_preferences"

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    .line 96
    const/4 v2, 0x0

    invoke-virtual {p0, v1, v2}, Landroid/content/Context;->getSharedPreferences(Ljava/lang/String;I)Landroid/content/SharedPreferences;

    move-result-object p0

    const-string v1, "enable_inline_autofill"

    .line 98
    invoke-interface {p0, v1, v0}, Landroid/content/SharedPreferences;->getBoolean(Ljava/lang/String;Z)Z

    move-result p0
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    .line 96
    return p0

    .line 99
    :catchall_0
    move-exception p0

    .line 101
    return v0
.end method

.method private static publishLocked(ILcom/google/android/inputmethod/pinyin/headerplatform/InlineAutofillHeaderModule;)V
    .locals 7

    .line 342
    invoke-static {p0, p1}, Lcom/google/android/inputmethod/pinyin/InlineAutofillCompat;->isCurrentLocked(ILcom/google/android/inputmethod/pinyin/headerplatform/InlineAutofillHeaderModule;)Z

    move-result p0

    if-eqz p0, :cond_6

    sget-boolean p0, Lcom/google/android/inputmethod/pinyin/InlineAutofillCompat;->published:Z

    if-eqz p0, :cond_0

    goto/16 :goto_3

    .line 346
    :cond_0
    const/4 p0, 0x1

    sput-boolean p0, Lcom/google/android/inputmethod/pinyin/InlineAutofillCompat;->published:Z

    .line 347
    sget-object v0, Lcom/google/android/inputmethod/pinyin/InlineAutofillCompat;->timeout:Ljava/lang/Runnable;

    const/4 v1, 0x0

    if-eqz v0, :cond_1

    .line 348
    sget-object v0, Lcom/google/android/inputmethod/pinyin/InlineAutofillCompat;->MAIN_HANDLER:Landroid/os/Handler;

    sget-object v2, Lcom/google/android/inputmethod/pinyin/InlineAutofillCompat;->timeout:Ljava/lang/Runnable;

    invoke-virtual {v0, v2}, Landroid/os/Handler;->removeCallbacks(Ljava/lang/Runnable;)V

    .line 349
    sput-object v1, Lcom/google/android/inputmethod/pinyin/InlineAutofillCompat;->timeout:Ljava/lang/Runnable;

    .line 351
    :cond_1
    new-instance v0, Ljava/util/ArrayList;

    sget-object v2, Lcom/google/android/inputmethod/pinyin/InlineAutofillCompat;->pendingViews:[Landroid/view/View;

    array-length v2, v2

    invoke-direct {v0, v2}, Ljava/util/ArrayList;-><init>(I)V

    .line 352
    sget-object v2, Lcom/google/android/inputmethod/pinyin/InlineAutofillCompat;->pendingViews:[Landroid/view/View;

    array-length v3, v2

    const/4 v4, 0x0

    move v5, v4

    :goto_0
    if-ge v5, v3, :cond_3

    aget-object v6, v2, v5

    if-eqz v6, :cond_2

    invoke-virtual {v0, v6}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    :cond_2
    add-int/lit8 v5, v5, 0x1

    goto :goto_0

    .line 353
    :cond_3
    sput-object v1, Lcom/google/android/inputmethod/pinyin/InlineAutofillCompat;->pendingViews:[Landroid/view/View;

    .line 354
    sput-object v1, Lcom/google/android/inputmethod/pinyin/InlineAutofillCompat;->completedInflations:[Z

    .line 355
    sput-object v1, Lcom/google/android/inputmethod/pinyin/InlineAutofillCompat;->pendingModule:Ljava/lang/ref/WeakReference;

    .line 356
    const-wide/16 v1, 0x0

    sput-wide v1, Lcom/google/android/inputmethod/pinyin/InlineAutofillCompat;->pendingSessionToken:J

    .line 357
    sput-wide v1, Lcom/google/android/inputmethod/pinyin/InlineAutofillCompat;->pendingHeaderToken:J

    .line 358
    sput v4, Lcom/google/android/inputmethod/pinyin/InlineAutofillCompat;->pendingCount:I

    .line 359
    invoke-virtual {v0}, Ljava/util/ArrayList;->isEmpty()Z

    move-result v3

    if-eqz v3, :cond_4

    .line 360
    const-string p0, "inline publish empty"

    invoke-static {p0}, Lcom/google/android/inputmethod/pinyin/headerplatform/HeaderAudit;->log(Ljava/lang/String;)V

    .line 361
    invoke-virtual {p1}, Lcom/google/android/inputmethod/pinyin/headerplatform/InlineAutofillHeaderModule;->clearRemoteViews()V

    goto :goto_2

    .line 363
    :cond_4
    sget-object v3, Lcom/google/android/inputmethod/pinyin/InlineAutofillCompat;->REMOTE_CLIPPER:Lcom/google/android/inputmethod/pinyin/headerplatform/HeaderRemoteSurfaceClipper;

    sget-object v5, Lcom/google/android/inputmethod/pinyin/InlineAutofillCompat;->activeRequestCandidateTextColor:Ljava/lang/Integer;

    invoke-virtual {p1, v0, v3, v5}, Lcom/google/android/inputmethod/pinyin/headerplatform/InlineAutofillHeaderModule;->setRemoteViews(Ljava/util/List;Lcom/google/android/inputmethod/pinyin/headerplatform/HeaderRemoteSurfaceClipper;Ljava/lang/Integer;)Z

    move-result v3

    .line 365
    new-instance v5, Ljava/lang/StringBuilder;

    invoke-direct {v5}, Ljava/lang/StringBuilder;-><init>()V

    const-string v6, "inline publish views="

    invoke-virtual {v5, v6}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v5

    invoke-virtual {v0}, Ljava/util/ArrayList;->size()I

    move-result v0

    invoke-virtual {v5, v0}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v0

    const-string v5, " accepted="

    invoke-virtual {v0, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0, v3}, Ljava/lang/StringBuilder;->append(Z)Ljava/lang/StringBuilder;

    move-result-object v0

    const-string v3, " header="

    invoke-virtual {v0, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    .line 366
    invoke-virtual {p1}, Lcom/google/android/inputmethod/pinyin/headerplatform/InlineAutofillHeaderModule;->getHeaderToken()J

    move-result-wide v5

    cmp-long p1, v5, v1

    if-lez p1, :cond_5

    goto :goto_1

    :cond_5
    move p0, v4

    :goto_1
    invoke-virtual {v0, p0}, Ljava/lang/StringBuilder;->append(Z)Ljava/lang/StringBuilder;

    move-result-object p0

    invoke-virtual {p0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p0

    .line 365
    invoke-static {p0}, Lcom/google/android/inputmethod/pinyin/headerplatform/HeaderAudit;->log(Ljava/lang/String;)V

    .line 368
    :goto_2
    return-void

    .line 343
    :cond_6
    :goto_3
    const-string p0, "inline publish skipped stale/published"

    invoke-static {p0}, Lcom/google/android/inputmethod/pinyin/headerplatform/HeaderAudit;->log(Ljava/lang/String;)V

    .line 344
    return-void
.end method

.method private static declared-synchronized publishPartial(ILcom/google/android/inputmethod/pinyin/headerplatform/InlineAutofillHeaderModule;)V
    .locals 2

    const-class v0, Lcom/google/android/inputmethod/pinyin/InlineAutofillCompat;

    monitor-enter v0

    .line 324
    :try_start_0
    invoke-static {p0, p1}, Lcom/google/android/inputmethod/pinyin/InlineAutofillCompat;->isCurrentLocked(ILcom/google/android/inputmethod/pinyin/headerplatform/InlineAutofillHeaderModule;)Z

    move-result v1

    if-eqz v1, :cond_0

    sget-boolean v1, Lcom/google/android/inputmethod/pinyin/InlineAutofillCompat;->published:Z

    if-nez v1, :cond_0

    .line 325
    invoke-static {p0, p1}, Lcom/google/android/inputmethod/pinyin/InlineAutofillCompat;->publishLocked(ILcom/google/android/inputmethod/pinyin/headerplatform/InlineAutofillHeaderModule;)V
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    .line 327
    :cond_0
    monitor-exit v0

    return-void

    .line 323
    :catchall_0
    move-exception p0

    :try_start_1
    monitor-exit v0
    :try_end_1
    .catchall {:try_start_1 .. :try_end_1} :catchall_0

    throw p0
.end method

.method private static resolveKeyboardThemeCandidateColor(Landroid/content/Context;I)Ljava/lang/Integer;
    .locals 5

    .line 401
    nop

    .line 402
    instance-of v0, p0, Lcom/google/android/inputmethod/pinyin/PinyinIME;

    const/4 v1, 0x0

    const/4 v2, 0x0

    if-eqz v0, :cond_1

    .line 407
    move-object v0, p0

    check-cast v0, Lcom/google/android/inputmethod/pinyin/PinyinIME;

    invoke-virtual {v0}, Lcom/google/android/inputmethod/pinyin/PinyinIME;->a()Lcom/google/android/apps/inputmethod/libs/framework/keyboard/IKeyboardTheme;

    move-result-object v0

    .line 408
    if-eqz v0, :cond_1

    .line 409
    new-instance v3, Landroid/view/ContextThemeWrapper;

    invoke-direct {v3, p0, v2}, Landroid/view/ContextThemeWrapper;-><init>(Landroid/content/Context;I)V

    .line 410
    invoke-virtual {v3}, Landroid/view/ContextThemeWrapper;->getTheme()Landroid/content/res/Resources$Theme;

    move-result-object v4

    invoke-virtual {p0}, Landroid/content/Context;->getTheme()Landroid/content/res/Resources$Theme;

    move-result-object p0

    invoke-virtual {v4, p0}, Landroid/content/res/Resources$Theme;->setTo(Landroid/content/res/Resources$Theme;)V

    .line 411
    invoke-interface {v0, v3}, Lcom/google/android/apps/inputmethod/libs/framework/keyboard/IKeyboardTheme;->applyToContext(Landroid/content/Context;)V

    .line 412
    nop

    .line 416
    invoke-static {v3}, Landroid/view/LayoutInflater;->from(Landroid/content/Context;)Landroid/view/LayoutInflater;

    move-result-object p0

    const v0, 0x7f040171

    invoke-virtual {p0, v0, v1, v2}, Landroid/view/LayoutInflater;->inflate(ILandroid/view/ViewGroup;Z)Landroid/view/View;

    move-result-object p0

    .line 418
    const v0, 0x7f0f0183

    invoke-virtual {p0, v0}, Landroid/view/View;->findViewById(I)Landroid/view/View;

    move-result-object p0

    .line 419
    instance-of v0, p0, Landroid/widget/TextView;

    if-eqz v0, :cond_0

    .line 420
    check-cast p0, Landroid/widget/TextView;

    invoke-virtual {p0}, Landroid/widget/TextView;->getCurrentTextColor()I

    move-result p0

    invoke-static {p0}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object p0

    return-object p0

    .line 419
    :cond_0
    move-object p0, v3

    .line 424
    :cond_1
    filled-new-array {p1}, [I

    move-result-object p1

    invoke-virtual {p0, p1}, Landroid/content/Context;->obtainStyledAttributes([I)Landroid/content/res/TypedArray;

    move-result-object p0

    .line 426
    :try_start_0
    invoke-virtual {p0, v2}, Landroid/content/res/TypedArray;->getColorStateList(I)Landroid/content/res/ColorStateList;

    move-result-object p1

    .line 427
    if-nez p1, :cond_2

    :goto_0
    goto :goto_1

    :cond_2
    invoke-virtual {p1}, Landroid/content/res/ColorStateList;->getDefaultColor()I

    move-result p1

    invoke-static {p1}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v1
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    goto :goto_0

    .line 429
    :goto_1
    invoke-virtual {p0}, Landroid/content/res/TypedArray;->recycle()V

    .line 427
    return-object v1

    .line 429
    :catchall_0
    move-exception p1

    invoke-virtual {p0}, Landroid/content/res/TypedArray;->recycle()V

    .line 430
    throw p1
.end method

.method public static declared-synchronized startInputSession()V
    .locals 3

    const-class v0, Lcom/google/android/inputmethod/pinyin/InlineAutofillCompat;

    monitor-enter v0

    .line 88
    :try_start_0
    sget v1, Lcom/google/android/inputmethod/pinyin/InlineAutofillCompat;->generation:I

    const/4 v2, 0x1

    add-int/2addr v1, v2

    sput v1, Lcom/google/android/inputmethod/pinyin/InlineAutofillCompat;->generation:I

    .line 89
    sput-boolean v2, Lcom/google/android/inputmethod/pinyin/InlineAutofillCompat;->activeInputSession:Z

    .line 90
    invoke-static {}, Lcom/google/android/inputmethod/pinyin/InlineAutofillCompat;->cancelPendingLocked()V

    .line 91
    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    const-string v2, "inline session started generation="

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    sget v2, Lcom/google/android/inputmethod/pinyin/InlineAutofillCompat;->generation:I

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-static {v1}, Lcom/google/android/inputmethod/pinyin/headerplatform/HeaderAudit;->log(Ljava/lang/String;)V
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    .line 92
    monitor-exit v0

    return-void

    .line 87
    :catchall_0
    move-exception v1

    :try_start_1
    monitor-exit v0
    :try_end_1
    .catchall {:try_start_1 .. :try_end_1} :catchall_0

    throw v1
.end method
