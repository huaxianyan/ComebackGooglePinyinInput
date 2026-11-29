.class final Lcom/google/android/inputmethod/pinyin/dictsafety/DictionarySafetyGuard$Claim;
.super Ljava/lang/Object;
.source "DictionarySafetyGuard.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lcom/google/android/inputmethod/pinyin/dictsafety/DictionarySafetyGuard;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x1a
    name = "Claim"
.end annotation


# instance fields
.field final id:J

.field final started:J


# direct methods
.method constructor <init>(J)V
    .locals 0

    .line 50
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 51
    iput-wide p1, p0, Lcom/google/android/inputmethod/pinyin/dictsafety/DictionarySafetyGuard$Claim;->started:J

    .line 52
    invoke-static {}, Lcom/google/android/inputmethod/pinyin/dictsafety/DictionarySafetyGuard;->access$000()Ljava/util/concurrent/atomic/AtomicLong;

    move-result-object p1

    invoke-virtual {p1}, Ljava/util/concurrent/atomic/AtomicLong;->incrementAndGet()J

    move-result-wide p1

    iput-wide p1, p0, Lcom/google/android/inputmethod/pinyin/dictsafety/DictionarySafetyGuard$Claim;->id:J

    .line 53
    return-void
.end method
