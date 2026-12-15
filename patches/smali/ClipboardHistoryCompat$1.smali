.class Lcom/google/android/inputmethod/pinyin/ClipboardHistoryCompat$1;
.super Ljava/lang/Object;
.source "ClipboardHistoryCompat.java"

# interfaces
.implements Landroid/content/ClipboardManager$OnPrimaryClipChangedListener;


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lcom/google/android/inputmethod/pinyin/ClipboardHistoryCompat;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic this$0:Lcom/google/android/inputmethod/pinyin/ClipboardHistoryCompat;


# direct methods
.method constructor <init>(Lcom/google/android/inputmethod/pinyin/ClipboardHistoryCompat;)V
    .locals 0

    .line 47
    iput-object p1, p0, Lcom/google/android/inputmethod/pinyin/ClipboardHistoryCompat$1;->this$0:Lcom/google/android/inputmethod/pinyin/ClipboardHistoryCompat;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public onPrimaryClipChanged()V
    .locals 1

    .line 49
    iget-object v0, p0, Lcom/google/android/inputmethod/pinyin/ClipboardHistoryCompat$1;->this$0:Lcom/google/android/inputmethod/pinyin/ClipboardHistoryCompat;

    invoke-static {v0}, Lcom/google/android/inputmethod/pinyin/ClipboardHistoryCompat;->access$000(Lcom/google/android/inputmethod/pinyin/ClipboardHistoryCompat;)V

    .line 50
    return-void
.end method
