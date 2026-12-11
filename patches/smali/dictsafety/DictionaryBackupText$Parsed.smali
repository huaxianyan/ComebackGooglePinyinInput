.class public final Lcom/google/android/inputmethod/pinyin/dictsafety/DictionaryBackupText$Parsed;
.super Ljava/lang/Object;
.source "DictionaryBackupText.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lcom/google/android/inputmethod/pinyin/dictsafety/DictionaryBackupText;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x19
    name = "Parsed"
.end annotation


# instance fields
.field public final entries:Ljava/util/List;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/List<",
            "Lcom/google/android/inputmethod/pinyin/dictsafety/DictionaryBackupText$Entry;",
            ">;"
        }
    .end annotation
.end field

.field public final skippedCount:I


# direct methods
.method constructor <init>(Ljava/util/List;I)V
    .locals 0
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/util/List<",
            "Lcom/google/android/inputmethod/pinyin/dictsafety/DictionaryBackupText$Entry;",
            ">;I)V"
        }
    .end annotation

    .line 39
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 40
    iput-object p1, p0, Lcom/google/android/inputmethod/pinyin/dictsafety/DictionaryBackupText$Parsed;->entries:Ljava/util/List;

    .line 41
    iput p2, p0, Lcom/google/android/inputmethod/pinyin/dictsafety/DictionaryBackupText$Parsed;->skippedCount:I

    .line 42
    return-void
.end method
