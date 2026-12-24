.class public final Lcom/google/android/inputmethod/pinyin/dictsafety/DictionaryCompactionGuard$Recorded;
.super Ljava/lang/Object;
.source "DictionaryCompactionGuard.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lcom/google/android/inputmethod/pinyin/dictsafety/DictionaryCompactionGuard;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x19
    name = "Recorded"
.end annotation


# instance fields
.field final id:Ljava/lang/String;

.field final previousBackup:Ljava/lang/String;

.field final previousSync:Ljava/lang/String;


# direct methods
.method constructor <init>(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)V
    .locals 0

    .line 21
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 22
    iput-object p1, p0, Lcom/google/android/inputmethod/pinyin/dictsafety/DictionaryCompactionGuard$Recorded;->id:Ljava/lang/String;

    .line 23
    iput-object p2, p0, Lcom/google/android/inputmethod/pinyin/dictsafety/DictionaryCompactionGuard$Recorded;->previousSync:Ljava/lang/String;

    .line 24
    iput-object p3, p0, Lcom/google/android/inputmethod/pinyin/dictsafety/DictionaryCompactionGuard$Recorded;->previousBackup:Ljava/lang/String;

    .line 25
    return-void
.end method
