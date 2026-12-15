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

    .line 618
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public onClick(Landroid/view/View;)V
    .locals 2

    .line 620
    const/4 v0, 0x0

    invoke-static {v0}, Lcom/google/android/inputmethod/pinyin/ClipboardPanelCompat;->access$1202(Z)Z

    .line 621
    invoke-static {}, Lcom/google/android/inputmethod/pinyin/ClipboardHistoryCompat;->clear()V

    .line 622
    invoke-static {}, Lcom/google/android/inputmethod/pinyin/ClipboardPanelCompat;->access$500()Ljava/util/Set;

    move-result-object v1

    invoke-interface {v1}, Ljava/util/Set;->clear()V

    .line 623
    invoke-static {v0}, Lcom/google/android/inputmethod/pinyin/ClipboardPanelCompat;->access$602(Z)Z

    .line 624
    invoke-virtual {p1}, Landroid/view/View;->getContext()Landroid/content/Context;

    move-result-object p1

    invoke-static {p1}, Lcom/google/android/inputmethod/pinyin/ClipboardPanelCompat;->access$700(Landroid/content/Context;)V

    .line 625
    return-void
.end method
