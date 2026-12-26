.class Lcom/google/android/inputmethod/pinyin/ClipboardPanelCompat$13;
.super Ljava/lang/Object;
.source "ClipboardPanelCompat.java"

# interfaces
.implements Landroid/view/View$OnClickListener;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/google/android/inputmethod/pinyin/ClipboardPanelCompat;->showClearConfirm(Landroid/content/Context;)V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# direct methods
.method constructor <init>()V
    .locals 0

    .line 839
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public onClick(Landroid/view/View;)V
    .locals 2

    .line 841
    const/4 v0, 0x0

    invoke-static {v0}, Lcom/google/android/inputmethod/pinyin/ClipboardPanelCompat;->access$1502(Z)Z

    .line 842
    invoke-static {}, Lcom/google/android/inputmethod/pinyin/ClipboardHistoryCompat;->clear()V

    .line 843
    invoke-static {}, Lcom/google/android/inputmethod/pinyin/ClipboardPanelCompat;->access$500()Ljava/util/Set;

    move-result-object v1

    invoke-interface {v1}, Ljava/util/Set;->clear()V

    .line 844
    invoke-static {v0}, Lcom/google/android/inputmethod/pinyin/ClipboardPanelCompat;->access$602(Z)Z

    .line 845
    invoke-virtual {p1}, Landroid/view/View;->getContext()Landroid/content/Context;

    move-result-object p1

    invoke-static {p1}, Lcom/google/android/inputmethod/pinyin/ClipboardPanelCompat;->access$700(Landroid/content/Context;)V

    .line 846
    return-void
.end method
