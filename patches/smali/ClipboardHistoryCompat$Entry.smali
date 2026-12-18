.class public final Lcom/google/android/inputmethod/pinyin/ClipboardHistoryCompat$Entry;
.super Ljava/lang/Object;
.source "ClipboardHistoryCompat.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lcom/google/android/inputmethod/pinyin/ClipboardHistoryCompat;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x19
    name = "Entry"
.end annotation


# instance fields
.field public final id:J

.field public final pinned:Z

.field public final sensitive:Z

.field public final text:Ljava/lang/String;

.field public final time:J


# direct methods
.method constructor <init>(JLjava/lang/String;JZZ)V
    .locals 0

    .line 68
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 69
    iput-wide p1, p0, Lcom/google/android/inputmethod/pinyin/ClipboardHistoryCompat$Entry;->id:J

    .line 70
    iput-object p3, p0, Lcom/google/android/inputmethod/pinyin/ClipboardHistoryCompat$Entry;->text:Ljava/lang/String;

    .line 71
    iput-wide p4, p0, Lcom/google/android/inputmethod/pinyin/ClipboardHistoryCompat$Entry;->time:J

    .line 72
    iput-boolean p6, p0, Lcom/google/android/inputmethod/pinyin/ClipboardHistoryCompat$Entry;->pinned:Z

    .line 73
    iput-boolean p7, p0, Lcom/google/android/inputmethod/pinyin/ClipboardHistoryCompat$Entry;->sensitive:Z

    .line 74
    return-void
.end method
