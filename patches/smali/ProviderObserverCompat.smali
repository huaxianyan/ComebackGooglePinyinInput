.class public final Lcom/google/android/inputmethod/pinyin/ProviderObserverCompat;
.super Ljava/lang/Object;
.source "ProviderObserverCompat.java"


# direct methods
.method private constructor <init>()V
    .locals 0

    .line 13
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method

.method public static register(Landroid/content/ContentResolver;Landroid/net/Uri;Landroid/database/ContentObserver;)Z
    .locals 1

    .line 17
    const/4 v0, 0x0

    :try_start_0
    invoke-virtual {p0, p1, v0, p2}, Landroid/content/ContentResolver;->registerContentObserver(Landroid/net/Uri;ZLandroid/database/ContentObserver;)V
    :try_end_0
    .catch Ljava/lang/SecurityException; {:try_start_0 .. :try_end_0} :catch_1
    .catch Ljava/lang/IllegalArgumentException; {:try_start_0 .. :try_end_0} :catch_0

    .line 18
    const/4 p0, 0x1

    return p0

    .line 19
    :catch_0
    move-exception p0

    goto :goto_0

    :catch_1
    move-exception p0

    .line 20
    :goto_0
    return v0
.end method

.method public static unregister(Landroid/content/ContentResolver;Landroid/database/ContentObserver;)V
    .locals 0

    .line 26
    :try_start_0
    invoke-virtual {p0, p1}, Landroid/content/ContentResolver;->unregisterContentObserver(Landroid/database/ContentObserver;)V
    :try_end_0
    .catch Ljava/lang/SecurityException; {:try_start_0 .. :try_end_0} :catch_0
    .catch Ljava/lang/IllegalArgumentException; {:try_start_0 .. :try_end_0} :catch_0

    .line 28
    goto :goto_0

    .line 27
    :catch_0
    move-exception p0

    .line 29
    :goto_0
    return-void
.end method
