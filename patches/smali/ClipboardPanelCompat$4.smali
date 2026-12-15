.class Lcom/google/android/inputmethod/pinyin/ClipboardPanelCompat$4;
.super Ljava/lang/Object;
.source "ClipboardPanelCompat.java"

# interfaces
.implements Landroid/view/View$OnClickListener;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/google/android/inputmethod/pinyin/ClipboardPanelCompat;->buildActions(Landroid/content/Context;Lcom/google/android/inputmethod/pinyin/ClipboardHistoryCompat$Entry;)Landroid/view/View;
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

    .line 191
    iput-object p1, p0, Lcom/google/android/inputmethod/pinyin/ClipboardPanelCompat$4;->val$entry:Lcom/google/android/inputmethod/pinyin/ClipboardHistoryCompat$Entry;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public onClick(Landroid/view/View;)V
    .locals 2

    .line 193
    const-wide/16 v0, 0x0

    invoke-static {v0, v1}, Lcom/google/android/inputmethod/pinyin/ClipboardPanelCompat;->access$102(J)J

    .line 194
    iget-object v0, p0, Lcom/google/android/inputmethod/pinyin/ClipboardPanelCompat$4;->val$entry:Lcom/google/android/inputmethod/pinyin/ClipboardHistoryCompat$Entry;

    iget-wide v0, v0, Lcom/google/android/inputmethod/pinyin/ClipboardHistoryCompat$Entry;->id:J

    invoke-static {v0, v1}, Lcom/google/android/inputmethod/pinyin/ClipboardHistoryCompat;->togglePin(J)V

    .line 195
    invoke-virtual {p1}, Landroid/view/View;->getContext()Landroid/content/Context;

    move-result-object p1

    invoke-static {p1}, Lcom/google/android/inputmethod/pinyin/ClipboardPanelCompat;->access$200(Landroid/content/Context;)V

    .line 196
    return-void
.end method
