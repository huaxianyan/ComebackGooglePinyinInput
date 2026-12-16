.class Lcom/google/android/inputmethod/pinyin/ClipboardPanelCompat$4;
.super Ljava/lang/Object;
.source "ClipboardPanelCompat.java"

# interfaces
.implements Ljava/lang/Runnable;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/google/android/inputmethod/pinyin/ClipboardPanelCompat;->refresh(Landroid/content/Context;)V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic val$anchor:Landroid/view/View;

.field final synthetic val$entry:Lcom/google/android/inputmethod/pinyin/ClipboardHistoryCompat$Entry;

.field final synthetic val$themed:Landroid/content/Context;


# direct methods
.method constructor <init>(Landroid/content/Context;Landroid/view/View;Lcom/google/android/inputmethod/pinyin/ClipboardHistoryCompat$Entry;)V
    .locals 0
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()V"
        }
    .end annotation

    .line 423
    iput-object p1, p0, Lcom/google/android/inputmethod/pinyin/ClipboardPanelCompat$4;->val$themed:Landroid/content/Context;

    iput-object p2, p0, Lcom/google/android/inputmethod/pinyin/ClipboardPanelCompat$4;->val$anchor:Landroid/view/View;

    iput-object p3, p0, Lcom/google/android/inputmethod/pinyin/ClipboardPanelCompat$4;->val$entry:Lcom/google/android/inputmethod/pinyin/ClipboardHistoryCompat$Entry;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public run()V
    .locals 3

    .line 425
    invoke-static {}, Lcom/google/android/inputmethod/pinyin/ClipboardPanelCompat;->isShowing()Z

    move-result v0

    if-eqz v0, :cond_0

    iget-object v0, p0, Lcom/google/android/inputmethod/pinyin/ClipboardPanelCompat$4;->val$themed:Landroid/content/Context;

    iget-object v1, p0, Lcom/google/android/inputmethod/pinyin/ClipboardPanelCompat$4;->val$anchor:Landroid/view/View;

    iget-object v2, p0, Lcom/google/android/inputmethod/pinyin/ClipboardPanelCompat$4;->val$entry:Lcom/google/android/inputmethod/pinyin/ClipboardHistoryCompat$Entry;

    invoke-static {v0, v1, v2}, Lcom/google/android/inputmethod/pinyin/ClipboardPanelCompat;->access$200(Landroid/content/Context;Landroid/view/View;Lcom/google/android/inputmethod/pinyin/ClipboardHistoryCompat$Entry;)V

    .line 426
    :cond_0
    return-void
.end method
