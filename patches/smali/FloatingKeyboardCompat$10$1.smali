.class Lcom/google/android/inputmethod/pinyin/FloatingKeyboardCompat$10$1;
.super Ljava/lang/Object;
.source "FloatingKeyboardCompat.java"

# interfaces
.implements Landroid/view/ViewTreeObserver$OnPreDrawListener;


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lcom/google/android/inputmethod/pinyin/FloatingKeyboardCompat$10;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic this$0:Lcom/google/android/inputmethod/pinyin/FloatingKeyboardCompat$10;


# direct methods
.method constructor <init>(Lcom/google/android/inputmethod/pinyin/FloatingKeyboardCompat$10;)V
    .locals 0

    .line 1792
    iput-object p1, p0, Lcom/google/android/inputmethod/pinyin/FloatingKeyboardCompat$10$1;->this$0:Lcom/google/android/inputmethod/pinyin/FloatingKeyboardCompat$10;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public onPreDraw()Z
    .locals 8

    .line 1795
    invoke-static {}, Lcom/google/android/inputmethod/pinyin/FloatingKeyboardCompat;->access$2400()I

    move-result v0

    if-nez v0, :cond_0

    .line 1796
    iget-object v0, p0, Lcom/google/android/inputmethod/pinyin/FloatingKeyboardCompat$10$1;->this$0:Lcom/google/android/inputmethod/pinyin/FloatingKeyboardCompat$10;

    iget-object v0, v0, Lcom/google/android/inputmethod/pinyin/FloatingKeyboardCompat$10;->val$fresh:Landroid/view/View;

    invoke-virtual {v0}, Landroid/view/View;->getResources()Landroid/content/res/Resources;

    move-result-object v0

    iget-object v1, p0, Lcom/google/android/inputmethod/pinyin/FloatingKeyboardCompat$10$1;->this$0:Lcom/google/android/inputmethod/pinyin/FloatingKeyboardCompat$10;

    iget-object v1, v1, Lcom/google/android/inputmethod/pinyin/FloatingKeyboardCompat$10;->val$fresh:Landroid/view/View;

    .line 1798
    invoke-virtual {v1}, Landroid/view/View;->getContext()Landroid/content/Context;

    move-result-object v1

    invoke-virtual {v1}, Landroid/content/Context;->getPackageName()Ljava/lang/String;

    move-result-object v1

    .line 1796
    const-string v2, "keyboard_area"

    const-string v3, "id"

    invoke-virtual {v0, v2, v3, v1}, Landroid/content/res/Resources;->getIdentifier(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)I

    move-result v0

    invoke-static {v0}, Lcom/google/android/inputmethod/pinyin/FloatingKeyboardCompat;->access$2402(I)I

    .line 1800
    :cond_0
    iget-object v0, p0, Lcom/google/android/inputmethod/pinyin/FloatingKeyboardCompat$10$1;->this$0:Lcom/google/android/inputmethod/pinyin/FloatingKeyboardCompat$10;

    iget-object v0, v0, Lcom/google/android/inputmethod/pinyin/FloatingKeyboardCompat$10;->val$fresh:Landroid/view/View;

    invoke-static {}, Lcom/google/android/inputmethod/pinyin/FloatingKeyboardCompat;->access$2400()I

    move-result v1

    invoke-virtual {v0, v1}, Landroid/view/View;->findViewById(I)Landroid/view/View;

    move-result-object v0

    .line 1801
    if-nez v0, :cond_1

    const-string v0, "none"

    goto :goto_0

    .line 1804
    :cond_1
    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    .line 1801
    invoke-virtual {v0}, Landroid/view/View;->getTop()I

    move-result v2

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v1

    const-string v2, "/"

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    .line 1802
    invoke-virtual {v0}, Landroid/view/View;->getBottom()I

    move-result v3

    invoke-virtual {v1, v3}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v0}, Landroid/view/View;->getHeight()I

    move-result v3

    invoke-virtual {v1, v3}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    .line 1803
    invoke-virtual {v0}, Landroid/view/View;->getPaddingBottom()I

    move-result v3

    invoke-virtual {v1, v3}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v0}, Landroid/view/View;->getScaleX()F

    move-result v3

    invoke-virtual {v1, v3}, Ljava/lang/StringBuilder;->append(F)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    .line 1804
    invoke-virtual {v0}, Landroid/view/View;->getTranslationY()F

    move-result v0

    invoke-virtual {v1, v0}, Ljava/lang/StringBuilder;->append(F)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    .line 1809
    :goto_0
    iget-object v1, p0, Lcom/google/android/inputmethod/pinyin/FloatingKeyboardCompat$10$1;->this$0:Lcom/google/android/inputmethod/pinyin/FloatingKeyboardCompat$10;

    invoke-static {v1}, Lcom/google/android/inputmethod/pinyin/FloatingKeyboardCompat$10;->access$2500(Lcom/google/android/inputmethod/pinyin/FloatingKeyboardCompat$10;)J

    move-result-wide v1

    const-wide/16 v3, 0x0

    cmp-long v5, v1, v3

    if-nez v5, :cond_2

    .line 1810
    iget-object v1, p0, Lcom/google/android/inputmethod/pinyin/FloatingKeyboardCompat$10$1;->this$0:Lcom/google/android/inputmethod/pinyin/FloatingKeyboardCompat$10;

    invoke-static {}, Landroid/os/SystemClock;->uptimeMillis()J

    move-result-wide v2

    invoke-static {v1, v2, v3}, Lcom/google/android/inputmethod/pinyin/FloatingKeyboardCompat$10;->access$2502(Lcom/google/android/inputmethod/pinyin/FloatingKeyboardCompat$10;J)J

    .line 1816
    :cond_2
    invoke-static {}, Lcom/google/android/inputmethod/pinyin/FloatingKeyboardCompat;->access$2600()J

    move-result-wide v1

    iget-object v3, p0, Lcom/google/android/inputmethod/pinyin/FloatingKeyboardCompat$10$1;->this$0:Lcom/google/android/inputmethod/pinyin/FloatingKeyboardCompat$10;

    invoke-static {v3}, Lcom/google/android/inputmethod/pinyin/FloatingKeyboardCompat$10;->access$2500(Lcom/google/android/inputmethod/pinyin/FloatingKeyboardCompat$10;)J

    move-result-wide v3

    const/4 v5, 0x1

    const/4 v6, 0x0

    cmp-long v7, v1, v3

    if-lez v7, :cond_3

    iget-object v1, p0, Lcom/google/android/inputmethod/pinyin/FloatingKeyboardCompat$10$1;->this$0:Lcom/google/android/inputmethod/pinyin/FloatingKeyboardCompat$10;

    .line 1817
    invoke-static {v1}, Lcom/google/android/inputmethod/pinyin/FloatingKeyboardCompat$10;->access$2700(Lcom/google/android/inputmethod/pinyin/FloatingKeyboardCompat$10;)Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v0, v1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v1

    if-eqz v1, :cond_3

    const/4 v1, 0x1

    goto :goto_1

    :cond_3
    const/4 v1, 0x0

    .line 1818
    :goto_1
    iget-object v2, p0, Lcom/google/android/inputmethod/pinyin/FloatingKeyboardCompat$10$1;->this$0:Lcom/google/android/inputmethod/pinyin/FloatingKeyboardCompat$10;

    invoke-static {v2, v0}, Lcom/google/android/inputmethod/pinyin/FloatingKeyboardCompat$10;->access$2702(Lcom/google/android/inputmethod/pinyin/FloatingKeyboardCompat$10;Ljava/lang/String;)Ljava/lang/String;

    .line 1819
    iget-object v0, p0, Lcom/google/android/inputmethod/pinyin/FloatingKeyboardCompat$10$1;->this$0:Lcom/google/android/inputmethod/pinyin/FloatingKeyboardCompat$10;

    invoke-static {v0}, Lcom/google/android/inputmethod/pinyin/FloatingKeyboardCompat$10;->access$2808(Lcom/google/android/inputmethod/pinyin/FloatingKeyboardCompat$10;)I

    .line 1820
    if-nez v1, :cond_5

    iget-object v0, p0, Lcom/google/android/inputmethod/pinyin/FloatingKeyboardCompat$10$1;->this$0:Lcom/google/android/inputmethod/pinyin/FloatingKeyboardCompat$10;

    invoke-static {v0}, Lcom/google/android/inputmethod/pinyin/FloatingKeyboardCompat$10;->access$2800(Lcom/google/android/inputmethod/pinyin/FloatingKeyboardCompat$10;)I

    move-result v0

    const/16 v1, 0xc

    if-le v0, v1, :cond_4

    goto :goto_2

    .line 1824
    :cond_4
    return v6

    .line 1821
    :cond_5
    :goto_2
    iget-object v0, p0, Lcom/google/android/inputmethod/pinyin/FloatingKeyboardCompat$10$1;->this$0:Lcom/google/android/inputmethod/pinyin/FloatingKeyboardCompat$10;

    iget-object v0, v0, Lcom/google/android/inputmethod/pinyin/FloatingKeyboardCompat$10;->val$fresh:Landroid/view/View;

    invoke-virtual {v0}, Landroid/view/View;->getViewTreeObserver()Landroid/view/ViewTreeObserver;

    move-result-object v0

    invoke-virtual {v0, p0}, Landroid/view/ViewTreeObserver;->removeOnPreDrawListener(Landroid/view/ViewTreeObserver$OnPreDrawListener;)V

    .line 1822
    return v5
.end method
