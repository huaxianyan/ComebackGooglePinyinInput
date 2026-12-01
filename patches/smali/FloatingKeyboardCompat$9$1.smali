.class Lcom/google/android/inputmethod/pinyin/FloatingKeyboardCompat$9$1;
.super Ljava/lang/Object;
.source "FloatingKeyboardCompat.java"

# interfaces
.implements Landroid/view/ViewTreeObserver$OnPreDrawListener;


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lcom/google/android/inputmethod/pinyin/FloatingKeyboardCompat$9;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic this$0:Lcom/google/android/inputmethod/pinyin/FloatingKeyboardCompat$9;


# direct methods
.method constructor <init>(Lcom/google/android/inputmethod/pinyin/FloatingKeyboardCompat$9;)V
    .locals 0

    .line 1708
    iput-object p1, p0, Lcom/google/android/inputmethod/pinyin/FloatingKeyboardCompat$9$1;->this$0:Lcom/google/android/inputmethod/pinyin/FloatingKeyboardCompat$9;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public onPreDraw()Z
    .locals 5

    .line 1711
    invoke-static {}, Lcom/google/android/inputmethod/pinyin/FloatingKeyboardCompat;->access$2300()I

    move-result v0

    if-nez v0, :cond_0

    .line 1712
    iget-object v0, p0, Lcom/google/android/inputmethod/pinyin/FloatingKeyboardCompat$9$1;->this$0:Lcom/google/android/inputmethod/pinyin/FloatingKeyboardCompat$9;

    iget-object v0, v0, Lcom/google/android/inputmethod/pinyin/FloatingKeyboardCompat$9;->val$fresh:Landroid/view/View;

    invoke-virtual {v0}, Landroid/view/View;->getResources()Landroid/content/res/Resources;

    move-result-object v0

    iget-object v1, p0, Lcom/google/android/inputmethod/pinyin/FloatingKeyboardCompat$9$1;->this$0:Lcom/google/android/inputmethod/pinyin/FloatingKeyboardCompat$9;

    iget-object v1, v1, Lcom/google/android/inputmethod/pinyin/FloatingKeyboardCompat$9;->val$fresh:Landroid/view/View;

    .line 1714
    invoke-virtual {v1}, Landroid/view/View;->getContext()Landroid/content/Context;

    move-result-object v1

    invoke-virtual {v1}, Landroid/content/Context;->getPackageName()Ljava/lang/String;

    move-result-object v1

    .line 1712
    const-string v2, "keyboard_area"

    const-string v3, "id"

    invoke-virtual {v0, v2, v3, v1}, Landroid/content/res/Resources;->getIdentifier(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)I

    move-result v0

    invoke-static {v0}, Lcom/google/android/inputmethod/pinyin/FloatingKeyboardCompat;->access$2302(I)I

    .line 1716
    :cond_0
    iget-object v0, p0, Lcom/google/android/inputmethod/pinyin/FloatingKeyboardCompat$9$1;->this$0:Lcom/google/android/inputmethod/pinyin/FloatingKeyboardCompat$9;

    iget-object v0, v0, Lcom/google/android/inputmethod/pinyin/FloatingKeyboardCompat$9;->val$fresh:Landroid/view/View;

    invoke-static {}, Lcom/google/android/inputmethod/pinyin/FloatingKeyboardCompat;->access$2300()I

    move-result v1

    invoke-virtual {v0, v1}, Landroid/view/View;->findViewById(I)Landroid/view/View;

    move-result-object v0

    .line 1717
    const/4 v1, 0x0

    const/4 v2, 0x1

    if-eqz v0, :cond_2

    invoke-virtual {v0}, Landroid/view/View;->getTop()I

    move-result v0

    if-lez v0, :cond_1

    goto :goto_0

    :cond_1
    const/4 v0, 0x0

    goto :goto_1

    :cond_2
    :goto_0
    const/4 v0, 0x1

    .line 1718
    :goto_1
    iget-object v3, p0, Lcom/google/android/inputmethod/pinyin/FloatingKeyboardCompat$9$1;->this$0:Lcom/google/android/inputmethod/pinyin/FloatingKeyboardCompat$9;

    invoke-static {v3}, Lcom/google/android/inputmethod/pinyin/FloatingKeyboardCompat$9;->access$2408(Lcom/google/android/inputmethod/pinyin/FloatingKeyboardCompat$9;)I

    .line 1719
    if-nez v0, :cond_3

    iget-object v3, p0, Lcom/google/android/inputmethod/pinyin/FloatingKeyboardCompat$9$1;->this$0:Lcom/google/android/inputmethod/pinyin/FloatingKeyboardCompat$9;

    invoke-static {v3}, Lcom/google/android/inputmethod/pinyin/FloatingKeyboardCompat$9;->access$2400(Lcom/google/android/inputmethod/pinyin/FloatingKeyboardCompat$9;)I

    move-result v3

    const/4 v4, 0x6

    if-le v3, v4, :cond_3

    const/4 v0, 0x1

    .line 1720
    :cond_3
    if-eqz v0, :cond_4

    .line 1721
    iget-object v0, p0, Lcom/google/android/inputmethod/pinyin/FloatingKeyboardCompat$9$1;->this$0:Lcom/google/android/inputmethod/pinyin/FloatingKeyboardCompat$9;

    iget-object v0, v0, Lcom/google/android/inputmethod/pinyin/FloatingKeyboardCompat$9;->val$fresh:Landroid/view/View;

    invoke-virtual {v0}, Landroid/view/View;->getViewTreeObserver()Landroid/view/ViewTreeObserver;

    move-result-object v0

    invoke-virtual {v0, p0}, Landroid/view/ViewTreeObserver;->removeOnPreDrawListener(Landroid/view/ViewTreeObserver$OnPreDrawListener;)V

    .line 1722
    return v2

    .line 1724
    :cond_4
    return v1
.end method
