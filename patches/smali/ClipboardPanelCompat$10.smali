.class Lcom/google/android/inputmethod/pinyin/ClipboardPanelCompat$10;
.super Ljava/lang/Object;
.source "ClipboardPanelCompat.java"

# interfaces
.implements Landroid/view/ViewTreeObserver$OnPreDrawListener;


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

.field final synthetic val$closeParams:Landroid/widget/FrameLayout$LayoutParams;

.field final synthetic val$context:Landroid/content/Context;

.field final synthetic val$trash:Landroid/view/View;

.field final synthetic val$trashParams:Landroid/widget/FrameLayout$LayoutParams;


# direct methods
.method constructor <init>(Landroid/widget/FrameLayout;Landroid/view/View;Landroid/widget/FrameLayout$LayoutParams;Landroid/widget/FrameLayout$LayoutParams;Landroid/view/View;Landroid/content/Context;)V
    .locals 0
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()V"
        }
    .end annotation

    .line 720
    iput-object p1, p0, Lcom/google/android/inputmethod/pinyin/ClipboardPanelCompat$10;->val$bar:Landroid/widget/FrameLayout;

    iput-object p2, p0, Lcom/google/android/inputmethod/pinyin/ClipboardPanelCompat$10;->val$close:Landroid/view/View;

    iput-object p3, p0, Lcom/google/android/inputmethod/pinyin/ClipboardPanelCompat$10;->val$closeParams:Landroid/widget/FrameLayout$LayoutParams;

    iput-object p4, p0, Lcom/google/android/inputmethod/pinyin/ClipboardPanelCompat$10;->val$trashParams:Landroid/widget/FrameLayout$LayoutParams;

    iput-object p5, p0, Lcom/google/android/inputmethod/pinyin/ClipboardPanelCompat$10;->val$trash:Landroid/view/View;

    iput-object p6, p0, Lcom/google/android/inputmethod/pinyin/ClipboardPanelCompat$10;->val$context:Landroid/content/Context;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public onPreDraw()Z
    .locals 4

    .line 722
    iget-object v0, p0, Lcom/google/android/inputmethod/pinyin/ClipboardPanelCompat$10;->val$bar:Landroid/widget/FrameLayout;

    invoke-virtual {v0}, Landroid/widget/FrameLayout;->getViewTreeObserver()Landroid/view/ViewTreeObserver;

    move-result-object v0

    .line 723
    invoke-virtual {v0}, Landroid/view/ViewTreeObserver;->isAlive()Z

    move-result v1

    if-eqz v1, :cond_0

    invoke-virtual {v0, p0}, Landroid/view/ViewTreeObserver;->removeOnPreDrawListener(Landroid/view/ViewTreeObserver$OnPreDrawListener;)V

    .line 724
    :cond_0
    invoke-static {}, Lcom/google/android/inputmethod/pinyin/ClipboardPanelCompat;->access$1200()Landroid/widget/FrameLayout;

    move-result-object v0

    iget-object v1, p0, Lcom/google/android/inputmethod/pinyin/ClipboardPanelCompat$10;->val$bar:Landroid/widget/FrameLayout;

    const/4 v2, 0x1

    if-ne v0, v1, :cond_4

    iget-object v0, p0, Lcom/google/android/inputmethod/pinyin/ClipboardPanelCompat$10;->val$close:Landroid/view/View;

    invoke-virtual {v0}, Landroid/view/View;->getParent()Landroid/view/ViewParent;

    move-result-object v0

    iget-object v1, p0, Lcom/google/android/inputmethod/pinyin/ClipboardPanelCompat$10;->val$bar:Landroid/widget/FrameLayout;

    if-eq v0, v1, :cond_1

    goto :goto_0

    .line 725
    :cond_1
    iget-object v0, p0, Lcom/google/android/inputmethod/pinyin/ClipboardPanelCompat$10;->val$bar:Landroid/widget/FrameLayout;

    invoke-static {v0}, Lcom/google/android/inputmethod/pinyin/ClipboardPanelCompat;->access$1300(Landroid/view/View;)Landroid/view/View;

    move-result-object v0

    .line 726
    if-nez v0, :cond_2

    return v2

    .line 727
    :cond_2
    iget-object v1, p0, Lcom/google/android/inputmethod/pinyin/ClipboardPanelCompat$10;->val$bar:Landroid/widget/FrameLayout;

    iget-object v2, p0, Lcom/google/android/inputmethod/pinyin/ClipboardPanelCompat$10;->val$close:Landroid/view/View;

    invoke-static {v1, v2, v0}, Lcom/google/android/inputmethod/pinyin/ClipboardDismissAlign;->align(Landroid/view/View;Landroid/view/View;Landroid/view/View;)V

    .line 728
    iget-object v0, p0, Lcom/google/android/inputmethod/pinyin/ClipboardPanelCompat$10;->val$closeParams:Landroid/widget/FrameLayout$LayoutParams;

    const/16 v1, 0x13

    iput v1, v0, Landroid/widget/FrameLayout$LayoutParams;->gravity:I

    .line 729
    iget-object v0, p0, Lcom/google/android/inputmethod/pinyin/ClipboardPanelCompat$10;->val$close:Landroid/view/View;

    iget-object v2, p0, Lcom/google/android/inputmethod/pinyin/ClipboardPanelCompat$10;->val$closeParams:Landroid/widget/FrameLayout$LayoutParams;

    invoke-virtual {v0, v2}, Landroid/view/View;->setLayoutParams(Landroid/view/ViewGroup$LayoutParams;)V

    .line 730
    iget-object v0, p0, Lcom/google/android/inputmethod/pinyin/ClipboardPanelCompat$10;->val$trashParams:Landroid/widget/FrameLayout$LayoutParams;

    if-eqz v0, :cond_3

    iget-object v0, p0, Lcom/google/android/inputmethod/pinyin/ClipboardPanelCompat$10;->val$trash:Landroid/view/View;

    if-eqz v0, :cond_3

    iget-object v0, p0, Lcom/google/android/inputmethod/pinyin/ClipboardPanelCompat$10;->val$trash:Landroid/view/View;

    invoke-virtual {v0}, Landroid/view/View;->getParent()Landroid/view/ViewParent;

    move-result-object v0

    iget-object v2, p0, Lcom/google/android/inputmethod/pinyin/ClipboardPanelCompat$10;->val$bar:Landroid/widget/FrameLayout;

    if-ne v0, v2, :cond_3

    .line 731
    iget-object v0, p0, Lcom/google/android/inputmethod/pinyin/ClipboardPanelCompat$10;->val$trashParams:Landroid/widget/FrameLayout$LayoutParams;

    iput v1, v0, Landroid/widget/FrameLayout$LayoutParams;->gravity:I

    .line 732
    iget-object v0, p0, Lcom/google/android/inputmethod/pinyin/ClipboardPanelCompat$10;->val$trashParams:Landroid/widget/FrameLayout$LayoutParams;

    iget-object v1, p0, Lcom/google/android/inputmethod/pinyin/ClipboardPanelCompat$10;->val$closeParams:Landroid/widget/FrameLayout$LayoutParams;

    iget v1, v1, Landroid/widget/FrameLayout$LayoutParams;->leftMargin:I

    iget-object v2, p0, Lcom/google/android/inputmethod/pinyin/ClipboardPanelCompat$10;->val$context:Landroid/content/Context;

    .line 733
    const/high16 v3, 0x42600000    # 56.0f

    invoke-static {v2, v3}, Lcom/google/android/inputmethod/pinyin/ClipboardPanelCompat;->access$1400(Landroid/content/Context;F)I

    move-result v2

    sub-int/2addr v1, v2

    iput v1, v0, Landroid/widget/FrameLayout$LayoutParams;->leftMargin:I

    .line 734
    iget-object v0, p0, Lcom/google/android/inputmethod/pinyin/ClipboardPanelCompat$10;->val$trash:Landroid/view/View;

    iget-object v1, p0, Lcom/google/android/inputmethod/pinyin/ClipboardPanelCompat$10;->val$trashParams:Landroid/widget/FrameLayout$LayoutParams;

    invoke-virtual {v0, v1}, Landroid/view/View;->setLayoutParams(Landroid/view/ViewGroup$LayoutParams;)V

    .line 736
    :cond_3
    const/4 v0, 0x0

    return v0

    .line 724
    :cond_4
    :goto_0
    return v2
.end method
