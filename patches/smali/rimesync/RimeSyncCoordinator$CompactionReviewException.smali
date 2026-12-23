.class final Lcom/google/android/inputmethod/pinyin/rimesync/RimeSyncCoordinator$CompactionReviewException;
.super Ljava/io/IOException;
.source "RimeSyncCoordinator.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lcom/google/android/inputmethod/pinyin/rimesync/RimeSyncCoordinator;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x18
    name = "CompactionReviewException"
.end annotation


# instance fields
.field final preview:Lcom/google/android/inputmethod/pinyin/rimesync/RimeSyncCoordinator$Preview;


# direct methods
.method constructor <init>(Lcom/google/android/inputmethod/pinyin/rimesync/RimeSyncCoordinator$Preview;)V
    .locals 0

    .line 166
    invoke-direct {p0}, Ljava/io/IOException;-><init>()V

    .line 167
    iput-object p1, p0, Lcom/google/android/inputmethod/pinyin/rimesync/RimeSyncCoordinator$CompactionReviewException;->preview:Lcom/google/android/inputmethod/pinyin/rimesync/RimeSyncCoordinator$Preview;

    .line 168
    return-void
.end method
