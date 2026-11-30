.class Lcom/google/android/inputmethod/pinyin/FloatingKeyboardCompat$9;
.super Ljava/lang/Object;
.source "FloatingKeyboardCompat.java"

# interfaces
.implements Landroid/view/ViewTreeObserver$OnPreDrawListener;


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lcom/google/android/inputmethod/pinyin/FloatingKeyboardCompat;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# direct methods
.method constructor <init>()V
    .locals 0

    .line 1622
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public onPreDraw()Z
    .locals 8

    .line 1625
    invoke-static {}, Lcom/google/android/inputmethod/pinyin/FloatingKeyboardCompat;->access$2300()Ljava/lang/ref/WeakReference;

    move-result-object v0

    const/4 v1, 0x0

    if-nez v0, :cond_0

    move-object v0, v1

    goto :goto_0

    :cond_0
    invoke-static {}, Lcom/google/android/inputmethod/pinyin/FloatingKeyboardCompat;->access$2300()Ljava/lang/ref/WeakReference;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/ref/WeakReference;->get()Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Landroid/inputmethodservice/InputMethodService;

    .line 1626
    :goto_0
    if-nez v0, :cond_1

    move-object v2, v1

    goto :goto_1

    :cond_1
    invoke-static {v0}, Lcom/google/android/inputmethod/pinyin/FloatingKeyboardCompat;->access$2400(Landroid/inputmethodservice/InputMethodService;)Landroid/view/Window;

    move-result-object v2

    .line 1627
    :goto_1
    if-nez v2, :cond_2

    move-object v2, v1

    goto :goto_2

    :cond_2
    invoke-virtual {v2}, Landroid/view/Window;->getDecorView()Landroid/view/View;

    move-result-object v2

    .line 1628
    :goto_2
    if-nez v2, :cond_3

    goto :goto_3

    :cond_3
    invoke-static {v2}, Lcom/google/android/inputmethod/pinyin/FloatingKeyboardCompat;->access$1000(Landroid/view/View;)Landroid/view/View;

    move-result-object v1

    .line 1629
    :goto_3
    const/4 v3, 0x1

    if-eqz v1, :cond_8

    invoke-static {}, Lcom/google/android/inputmethod/pinyin/FloatingKeyboardCompat;->access$2504()I

    move-result v4

    const/16 v5, 0x8

    if-le v4, v5, :cond_4

    goto :goto_5

    .line 1633
    :cond_4
    invoke-virtual {v1}, Landroid/view/View;->getWidth()I

    move-result v4

    const/4 v5, 0x0

    if-lez v4, :cond_7

    invoke-virtual {v1}, Landroid/view/View;->getHeight()I

    move-result v4

    if-gtz v4, :cond_5

    goto :goto_4

    .line 1642
    :cond_5
    invoke-virtual {v2}, Landroid/view/View;->isLayoutRequested()Z

    move-result v4

    .line 1643
    invoke-static {v2, v1}, Lcom/google/android/inputmethod/pinyin/FloatingKeyboardCompat;->access$2700(Landroid/view/View;Landroid/view/View;)Ljava/lang/String;

    move-result-object v6

    .line 1644
    new-instance v7, Landroid/inputmethodservice/InputMethodService$Insets;

    invoke-direct {v7}, Landroid/inputmethodservice/InputMethodService$Insets;-><init>()V

    invoke-static {v0, v7}, Lcom/google/android/inputmethod/pinyin/FloatingKeyboardCompat;->applyInsets(Landroid/inputmethodservice/InputMethodService;Landroid/inputmethodservice/InputMethodService$Insets;)V

    .line 1645
    if-nez v4, :cond_6

    invoke-static {v2, v1}, Lcom/google/android/inputmethod/pinyin/FloatingKeyboardCompat;->access$2700(Landroid/view/View;Landroid/view/View;)Ljava/lang/String;

    move-result-object v0

    invoke-virtual {v0, v6}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_6

    .line 1646
    invoke-static {}, Lcom/google/android/inputmethod/pinyin/FloatingKeyboardCompat;->access$2600()V

    .line 1647
    return v3

    .line 1650
    :cond_6
    invoke-virtual {v2}, Landroid/view/View;->requestLayout()V

    .line 1651
    return v5

    .line 1636
    :cond_7
    :goto_4
    invoke-virtual {v2}, Landroid/view/View;->requestLayout()V

    .line 1637
    return v5

    .line 1630
    :cond_8
    :goto_5
    invoke-static {}, Lcom/google/android/inputmethod/pinyin/FloatingKeyboardCompat;->access$2600()V

    .line 1631
    return v3
.end method
