.class Lcom/google/android/inputmethod/pinyin/ClipboardPanelCompat$10;
.super Ljava/lang/Object;
.source "ClipboardPanelCompat.java"

# interfaces
.implements Ljava/lang/Runnable;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/google/android/inputmethod/pinyin/ClipboardPanelCompat;->alignHeaderTrailing(Landroid/view/View;Landroid/view/View;)V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic val$bar:Landroid/widget/FrameLayout;

.field final synthetic val$close:Landroid/view/View;

.field final synthetic val$trash:Landroid/view/View;


# direct methods
.method constructor <init>(Landroid/widget/FrameLayout;Landroid/view/View;Landroid/view/View;)V
    .locals 0
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()V"
        }
    .end annotation

    .line 510
    iput-object p1, p0, Lcom/google/android/inputmethod/pinyin/ClipboardPanelCompat$10;->val$bar:Landroid/widget/FrameLayout;

    iput-object p2, p0, Lcom/google/android/inputmethod/pinyin/ClipboardPanelCompat$10;->val$close:Landroid/view/View;

    iput-object p3, p0, Lcom/google/android/inputmethod/pinyin/ClipboardPanelCompat$10;->val$trash:Landroid/view/View;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public run()V
    .locals 6

    .line 512
    invoke-static {}, Lcom/google/android/inputmethod/pinyin/ClipboardPanelCompat;->access$900()Landroid/widget/FrameLayout;

    move-result-object v0

    iget-object v1, p0, Lcom/google/android/inputmethod/pinyin/ClipboardPanelCompat$10;->val$bar:Landroid/widget/FrameLayout;

    if-ne v0, v1, :cond_5

    iget-object v0, p0, Lcom/google/android/inputmethod/pinyin/ClipboardPanelCompat$10;->val$close:Landroid/view/View;

    invoke-virtual {v0}, Landroid/view/View;->getParent()Landroid/view/ViewParent;

    move-result-object v0

    iget-object v1, p0, Lcom/google/android/inputmethod/pinyin/ClipboardPanelCompat$10;->val$bar:Landroid/widget/FrameLayout;

    if-eq v0, v1, :cond_0

    goto/16 :goto_1

    .line 513
    :cond_0
    iget-object v0, p0, Lcom/google/android/inputmethod/pinyin/ClipboardPanelCompat$10;->val$close:Landroid/view/View;

    invoke-virtual {v0}, Landroid/view/View;->getContext()Landroid/content/Context;

    move-result-object v0

    .line 514
    iget-object v1, p0, Lcom/google/android/inputmethod/pinyin/ClipboardPanelCompat$10;->val$close:Landroid/view/View;

    .line 515
    invoke-virtual {v1}, Landroid/view/View;->getLayoutParams()Landroid/view/ViewGroup$LayoutParams;

    move-result-object v1

    check-cast v1, Landroid/widget/FrameLayout$LayoutParams;

    .line 516
    iget-object v2, p0, Lcom/google/android/inputmethod/pinyin/ClipboardPanelCompat$10;->val$trash:Landroid/view/View;

    if-eqz v2, :cond_1

    iget-object v2, p0, Lcom/google/android/inputmethod/pinyin/ClipboardPanelCompat$10;->val$trash:Landroid/view/View;

    invoke-virtual {v2}, Landroid/view/View;->getParent()Landroid/view/ViewParent;

    move-result-object v2

    iget-object v3, p0, Lcom/google/android/inputmethod/pinyin/ClipboardPanelCompat$10;->val$bar:Landroid/widget/FrameLayout;

    if-ne v2, v3, :cond_1

    .line 517
    iget-object v2, p0, Lcom/google/android/inputmethod/pinyin/ClipboardPanelCompat$10;->val$trash:Landroid/view/View;

    invoke-virtual {v2}, Landroid/view/View;->getLayoutParams()Landroid/view/ViewGroup$LayoutParams;

    move-result-object v2

    check-cast v2, Landroid/widget/FrameLayout$LayoutParams;

    goto :goto_0

    :cond_1
    const/4 v2, 0x0

    .line 518
    :goto_0
    iget-object v3, p0, Lcom/google/android/inputmethod/pinyin/ClipboardPanelCompat$10;->val$bar:Landroid/widget/FrameLayout;

    invoke-static {v3}, Lcom/google/android/inputmethod/pinyin/ClipboardPanelCompat;->access$1000(Landroid/view/View;)Landroid/view/View;

    move-result-object v3

    .line 519
    if-nez v3, :cond_3

    .line 520
    const v3, 0x800015

    iput v3, v1, Landroid/widget/FrameLayout$LayoutParams;->gravity:I

    .line 521
    const/high16 v4, 0x40c00000    # 6.0f

    invoke-static {v0, v4}, Lcom/google/android/inputmethod/pinyin/ClipboardPanelCompat;->access$1100(Landroid/content/Context;F)I

    move-result v4

    iput v4, v1, Landroid/widget/FrameLayout$LayoutParams;->rightMargin:I

    .line 522
    iget-object v4, p0, Lcom/google/android/inputmethod/pinyin/ClipboardPanelCompat$10;->val$close:Landroid/view/View;

    invoke-virtual {v4, v1}, Landroid/view/View;->setLayoutParams(Landroid/view/ViewGroup$LayoutParams;)V

    .line 523
    if-eqz v2, :cond_2

    .line 524
    iput v3, v2, Landroid/widget/FrameLayout$LayoutParams;->gravity:I

    .line 525
    const/high16 v1, 0x42480000    # 50.0f

    invoke-static {v0, v1}, Lcom/google/android/inputmethod/pinyin/ClipboardPanelCompat;->access$1100(Landroid/content/Context;F)I

    move-result v0

    iput v0, v2, Landroid/widget/FrameLayout$LayoutParams;->rightMargin:I

    .line 526
    iget-object v0, p0, Lcom/google/android/inputmethod/pinyin/ClipboardPanelCompat$10;->val$trash:Landroid/view/View;

    invoke-virtual {v0, v2}, Landroid/view/View;->setLayoutParams(Landroid/view/ViewGroup$LayoutParams;)V

    .line 528
    :cond_2
    return-void

    .line 530
    :cond_3
    iget-object v4, p0, Lcom/google/android/inputmethod/pinyin/ClipboardPanelCompat$10;->val$bar:Landroid/widget/FrameLayout;

    iget-object v5, p0, Lcom/google/android/inputmethod/pinyin/ClipboardPanelCompat$10;->val$close:Landroid/view/View;

    invoke-static {v4, v5, v3}, Lcom/google/android/inputmethod/pinyin/ClipboardDismissAlign;->align(Landroid/view/View;Landroid/view/View;Landroid/view/View;)V

    .line 531
    const/16 v3, 0x13

    iput v3, v1, Landroid/widget/FrameLayout$LayoutParams;->gravity:I

    .line 532
    iget-object v4, p0, Lcom/google/android/inputmethod/pinyin/ClipboardPanelCompat$10;->val$close:Landroid/view/View;

    invoke-virtual {v4, v1}, Landroid/view/View;->setLayoutParams(Landroid/view/ViewGroup$LayoutParams;)V

    .line 533
    if-eqz v2, :cond_4

    .line 534
    iput v3, v2, Landroid/widget/FrameLayout$LayoutParams;->gravity:I

    .line 535
    iget v1, v1, Landroid/widget/FrameLayout$LayoutParams;->leftMargin:I

    const/high16 v3, 0x42300000    # 44.0f

    invoke-static {v0, v3}, Lcom/google/android/inputmethod/pinyin/ClipboardPanelCompat;->access$1100(Landroid/content/Context;F)I

    move-result v0

    sub-int/2addr v1, v0

    iput v1, v2, Landroid/widget/FrameLayout$LayoutParams;->leftMargin:I

    .line 536
    iget-object v0, p0, Lcom/google/android/inputmethod/pinyin/ClipboardPanelCompat$10;->val$trash:Landroid/view/View;

    invoke-virtual {v0, v2}, Landroid/view/View;->setLayoutParams(Landroid/view/ViewGroup$LayoutParams;)V

    .line 538
    :cond_4
    return-void

    .line 512
    :cond_5
    :goto_1
    return-void
.end method
