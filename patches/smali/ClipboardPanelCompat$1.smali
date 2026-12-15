.class Lcom/google/android/inputmethod/pinyin/ClipboardPanelCompat$1;
.super Ljava/lang/Object;
.source "ClipboardPanelCompat.java"

# interfaces
.implements Landroid/view/View$OnClickListener;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/google/android/inputmethod/pinyin/ClipboardPanelCompat;->refresh(Landroid/content/Context;)V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic val$entry:Lcom/google/android/inputmethod/pinyin/ClipboardHistoryCompat$Entry;


# direct methods
.method constructor <init>(Lcom/google/android/inputmethod/pinyin/ClipboardHistoryCompat$Entry;)V
    .locals 0
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()V"
        }
    .end annotation

    .line 120
    iput-object p1, p0, Lcom/google/android/inputmethod/pinyin/ClipboardPanelCompat$1;->val$entry:Lcom/google/android/inputmethod/pinyin/ClipboardHistoryCompat$Entry;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public onClick(Landroid/view/View;)V
    .locals 0

    .line 122
    iget-object p1, p0, Lcom/google/android/inputmethod/pinyin/ClipboardPanelCompat$1;->val$entry:Lcom/google/android/inputmethod/pinyin/ClipboardHistoryCompat$Entry;

    invoke-static {p1}, Lcom/google/android/inputmethod/pinyin/ClipboardPanelCompat;->access$000(Lcom/google/android/inputmethod/pinyin/ClipboardHistoryCompat$Entry;)V

    .line 123
    return-void
.end method
