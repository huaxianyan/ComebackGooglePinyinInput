.class final Lcom/google/android/inputmethod/pinyin/AccessPointsOrder$Entry;
.super Ljava/lang/Object;
.source "AccessPointsOrder.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lcom/google/android/inputmethod/pinyin/AccessPointsOrder;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x1a
    name = "Entry"
.end annotation


# instance fields
.field enabled:Z

.field final id:Ljava/lang/String;

.field pinned:Z


# direct methods
.method constructor <init>(Ljava/lang/String;Z)V
    .locals 1

    .line 70
    const/4 v0, 0x0

    invoke-direct {p0, p1, p2, v0}, Lcom/google/android/inputmethod/pinyin/AccessPointsOrder$Entry;-><init>(Ljava/lang/String;ZZ)V

    .line 71
    return-void
.end method

.method constructor <init>(Ljava/lang/String;ZZ)V
    .locals 0

    .line 73
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 74
    iput-object p1, p0, Lcom/google/android/inputmethod/pinyin/AccessPointsOrder$Entry;->id:Ljava/lang/String;

    .line 75
    iput-boolean p2, p0, Lcom/google/android/inputmethod/pinyin/AccessPointsOrder$Entry;->enabled:Z

    .line 76
    iput-boolean p3, p0, Lcom/google/android/inputmethod/pinyin/AccessPointsOrder$Entry;->pinned:Z

    .line 77
    return-void
.end method
