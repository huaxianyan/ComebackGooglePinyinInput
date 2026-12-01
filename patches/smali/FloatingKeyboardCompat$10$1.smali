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

    .line 1816
    iput-object p1, p0, Lcom/google/android/inputmethod/pinyin/FloatingKeyboardCompat$10$1;->this$0:Lcom/google/android/inputmethod/pinyin/FloatingKeyboardCompat$10;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public onPreDraw()Z
    .locals 8

    .line 1819
    invoke-static {}, Lcom/google/android/inputmethod/pinyin/FloatingKeyboardCompat;->access$2400()I

    move-result v0

    if-nez v0, :cond_0

    .line 1820
    iget-object v0, p0, Lcom/google/android/inputmethod/pinyin/FloatingKeyboardCompat$10$1;->this$0:Lcom/google/android/inputmethod/pinyin/FloatingKeyboardCompat$10;

    iget-object v0, v0, Lcom/google/android/inputmethod/pinyin/FloatingKeyboardCompat$10;->val$fresh:Landroid/view/View;

    invoke-virtual {v0}, Landroid/view/View;->getResources()Landroid/content/res/Resources;

    move-result-object v0

    iget-object v1, p0, Lcom/google/android/inputmethod/pinyin/FloatingKeyboardCompat$10$1;->this$0:Lcom/google/android/inputmethod/pinyin/FloatingKeyboardCompat$10;

    iget-object v1, v1, Lcom/google/android/inputmethod/pinyin/FloatingKeyboardCompat$10;->val$fresh:Landroid/view/View;

    .line 1822
    invoke-virtual {v1}, Landroid/view/View;->getContext()Landroid/content/Context;

    move-result-object v1

    invoke-virtual {v1}, Landroid/content/Context;->getPackageName()Ljava/lang/String;

    move-result-object v1

    .line 1820
    const-string v2, "keyboard_area"

    const-string v3, "id"

    invoke-virtual {v0, v2, v3, v1}, Landroid/content/res/Resources;->getIdentifier(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)I

    move-result v0

    invoke-static {v0}, Lcom/google/android/inputmethod/pinyin/FloatingKeyboardCompat;->access$2402(I)I

    .line 1824
    :cond_0
    iget-object v0, p0, Lcom/google/android/inputmethod/pinyin/FloatingKeyboardCompat$10$1;->this$0:Lcom/google/android/inputmethod/pinyin/FloatingKeyboardCompat$10;

    iget-object v0, v0, Lcom/google/android/inputmethod/pinyin/FloatingKeyboardCompat$10;->val$fresh:Landroid/view/View;

    invoke-static {}, Lcom/google/android/inputmethod/pinyin/FloatingKeyboardCompat;->access$2400()I

    move-result v1

    invoke-virtual {v0, v1}, Landroid/view/View;->findViewById(I)Landroid/view/View;

    move-result-object v0

    .line 1825
    invoke-static {v0}, Lcom/google/android/inputmethod/pinyin/FloatingKeyboardCompat;->access$2500(Landroid/view/View;)Ljava/lang/String;

    move-result-object v0

    .line 1826
    invoke-static {}, Landroid/os/SystemClock;->uptimeMillis()J

    move-result-wide v1

    .line 1827
    iget-object v3, p0, Lcom/google/android/inputmethod/pinyin/FloatingKeyboardCompat$10$1;->this$0:Lcom/google/android/inputmethod/pinyin/FloatingKeyboardCompat$10;

    invoke-static {v3}, Lcom/google/android/inputmethod/pinyin/FloatingKeyboardCompat$10;->access$2600(Lcom/google/android/inputmethod/pinyin/FloatingKeyboardCompat$10;)J

    move-result-wide v3

    const-wide/16 v5, 0x0

    cmp-long v7, v3, v5

    if-nez v7, :cond_1

    iget-object v3, p0, Lcom/google/android/inputmethod/pinyin/FloatingKeyboardCompat$10$1;->this$0:Lcom/google/android/inputmethod/pinyin/FloatingKeyboardCompat$10;

    invoke-static {v3, v1, v2}, Lcom/google/android/inputmethod/pinyin/FloatingKeyboardCompat$10;->access$2602(Lcom/google/android/inputmethod/pinyin/FloatingKeyboardCompat$10;J)J

    .line 1828
    :cond_1
    invoke-static {}, Lcom/google/android/inputmethod/pinyin/FloatingKeyboardCompat;->access$2700()J

    move-result-wide v1

    iget-object v3, p0, Lcom/google/android/inputmethod/pinyin/FloatingKeyboardCompat$10$1;->this$0:Lcom/google/android/inputmethod/pinyin/FloatingKeyboardCompat$10;

    invoke-static {v3}, Lcom/google/android/inputmethod/pinyin/FloatingKeyboardCompat$10;->access$2600(Lcom/google/android/inputmethod/pinyin/FloatingKeyboardCompat$10;)J

    move-result-wide v3

    const/4 v5, 0x1

    const/4 v6, 0x0

    cmp-long v7, v1, v3

    if-lez v7, :cond_2

    const/4 v1, 0x1

    goto :goto_0

    :cond_2
    const/4 v1, 0x0

    .line 1829
    :goto_0
    iget-object v2, p0, Lcom/google/android/inputmethod/pinyin/FloatingKeyboardCompat$10$1;->this$0:Lcom/google/android/inputmethod/pinyin/FloatingKeyboardCompat$10;

    invoke-static {v2}, Lcom/google/android/inputmethod/pinyin/FloatingKeyboardCompat$10;->access$2800(Lcom/google/android/inputmethod/pinyin/FloatingKeyboardCompat$10;)Z

    move-result v2

    if-nez v2, :cond_5

    .line 1832
    if-eqz v1, :cond_3

    iget-object v1, p0, Lcom/google/android/inputmethod/pinyin/FloatingKeyboardCompat$10$1;->this$0:Lcom/google/android/inputmethod/pinyin/FloatingKeyboardCompat$10;

    invoke-static {v1}, Lcom/google/android/inputmethod/pinyin/FloatingKeyboardCompat$10;->access$2900(Lcom/google/android/inputmethod/pinyin/FloatingKeyboardCompat$10;)Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v0, v1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v1

    if-eqz v1, :cond_3

    .line 1833
    iget-object v1, p0, Lcom/google/android/inputmethod/pinyin/FloatingKeyboardCompat$10$1;->this$0:Lcom/google/android/inputmethod/pinyin/FloatingKeyboardCompat$10;

    invoke-static {v1, v5}, Lcom/google/android/inputmethod/pinyin/FloatingKeyboardCompat$10;->access$2802(Lcom/google/android/inputmethod/pinyin/FloatingKeyboardCompat$10;Z)Z

    .line 1834
    iget-object v1, p0, Lcom/google/android/inputmethod/pinyin/FloatingKeyboardCompat$10$1;->this$0:Lcom/google/android/inputmethod/pinyin/FloatingKeyboardCompat$10;

    invoke-static {v1, v0}, Lcom/google/android/inputmethod/pinyin/FloatingKeyboardCompat$10;->access$3002(Lcom/google/android/inputmethod/pinyin/FloatingKeyboardCompat$10;Ljava/lang/String;)Ljava/lang/String;

    .line 1835
    iget-object v0, p0, Lcom/google/android/inputmethod/pinyin/FloatingKeyboardCompat$10$1;->this$0:Lcom/google/android/inputmethod/pinyin/FloatingKeyboardCompat$10;

    invoke-static {v0, v6}, Lcom/google/android/inputmethod/pinyin/FloatingKeyboardCompat$10;->access$3102(Lcom/google/android/inputmethod/pinyin/FloatingKeyboardCompat$10;I)I

    .line 1836
    return v5

    .line 1838
    :cond_3
    iget-object v1, p0, Lcom/google/android/inputmethod/pinyin/FloatingKeyboardCompat$10$1;->this$0:Lcom/google/android/inputmethod/pinyin/FloatingKeyboardCompat$10;

    invoke-static {v1, v0}, Lcom/google/android/inputmethod/pinyin/FloatingKeyboardCompat$10;->access$2902(Lcom/google/android/inputmethod/pinyin/FloatingKeyboardCompat$10;Ljava/lang/String;)Ljava/lang/String;

    .line 1839
    iget-object v1, p0, Lcom/google/android/inputmethod/pinyin/FloatingKeyboardCompat$10$1;->this$0:Lcom/google/android/inputmethod/pinyin/FloatingKeyboardCompat$10;

    invoke-static {v1}, Lcom/google/android/inputmethod/pinyin/FloatingKeyboardCompat$10;->access$3108(Lcom/google/android/inputmethod/pinyin/FloatingKeyboardCompat$10;)I

    .line 1840
    iget-object v1, p0, Lcom/google/android/inputmethod/pinyin/FloatingKeyboardCompat$10$1;->this$0:Lcom/google/android/inputmethod/pinyin/FloatingKeyboardCompat$10;

    invoke-static {v1}, Lcom/google/android/inputmethod/pinyin/FloatingKeyboardCompat$10;->access$3100(Lcom/google/android/inputmethod/pinyin/FloatingKeyboardCompat$10;)I

    move-result v1

    const/16 v2, 0xc

    if-le v1, v2, :cond_4

    .line 1841
    iget-object v1, p0, Lcom/google/android/inputmethod/pinyin/FloatingKeyboardCompat$10$1;->this$0:Lcom/google/android/inputmethod/pinyin/FloatingKeyboardCompat$10;

    invoke-static {v1, v5}, Lcom/google/android/inputmethod/pinyin/FloatingKeyboardCompat$10;->access$2802(Lcom/google/android/inputmethod/pinyin/FloatingKeyboardCompat$10;Z)Z

    .line 1842
    iget-object v1, p0, Lcom/google/android/inputmethod/pinyin/FloatingKeyboardCompat$10$1;->this$0:Lcom/google/android/inputmethod/pinyin/FloatingKeyboardCompat$10;

    invoke-static {v1, v0}, Lcom/google/android/inputmethod/pinyin/FloatingKeyboardCompat$10;->access$3002(Lcom/google/android/inputmethod/pinyin/FloatingKeyboardCompat$10;Ljava/lang/String;)Ljava/lang/String;

    .line 1843
    iget-object v0, p0, Lcom/google/android/inputmethod/pinyin/FloatingKeyboardCompat$10$1;->this$0:Lcom/google/android/inputmethod/pinyin/FloatingKeyboardCompat$10;

    invoke-static {v0, v6}, Lcom/google/android/inputmethod/pinyin/FloatingKeyboardCompat$10;->access$3102(Lcom/google/android/inputmethod/pinyin/FloatingKeyboardCompat$10;I)I

    .line 1844
    return v5

    .line 1846
    :cond_4
    return v6

    .line 1848
    :cond_5
    iget-object v2, p0, Lcom/google/android/inputmethod/pinyin/FloatingKeyboardCompat$10$1;->this$0:Lcom/google/android/inputmethod/pinyin/FloatingKeyboardCompat$10;

    invoke-static {v2}, Lcom/google/android/inputmethod/pinyin/FloatingKeyboardCompat$10;->access$3000(Lcom/google/android/inputmethod/pinyin/FloatingKeyboardCompat$10;)Ljava/lang/String;

    move-result-object v2

    invoke-virtual {v0, v2}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v2

    if-eqz v2, :cond_6

    .line 1849
    iget-object v0, p0, Lcom/google/android/inputmethod/pinyin/FloatingKeyboardCompat$10$1;->this$0:Lcom/google/android/inputmethod/pinyin/FloatingKeyboardCompat$10;

    invoke-static {v0, v6}, Lcom/google/android/inputmethod/pinyin/FloatingKeyboardCompat$10;->access$3102(Lcom/google/android/inputmethod/pinyin/FloatingKeyboardCompat$10;I)I

    .line 1850
    return v5

    .line 1853
    :cond_6
    if-eqz v1, :cond_7

    iget-object v1, p0, Lcom/google/android/inputmethod/pinyin/FloatingKeyboardCompat$10$1;->this$0:Lcom/google/android/inputmethod/pinyin/FloatingKeyboardCompat$10;

    invoke-static {v1}, Lcom/google/android/inputmethod/pinyin/FloatingKeyboardCompat$10;->access$2900(Lcom/google/android/inputmethod/pinyin/FloatingKeyboardCompat$10;)Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v0, v1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v1

    if-eqz v1, :cond_7

    const/4 v1, 0x1

    goto :goto_1

    :cond_7
    const/4 v1, 0x0

    .line 1854
    :goto_1
    iget-object v2, p0, Lcom/google/android/inputmethod/pinyin/FloatingKeyboardCompat$10$1;->this$0:Lcom/google/android/inputmethod/pinyin/FloatingKeyboardCompat$10;

    invoke-static {v2, v0}, Lcom/google/android/inputmethod/pinyin/FloatingKeyboardCompat$10;->access$2902(Lcom/google/android/inputmethod/pinyin/FloatingKeyboardCompat$10;Ljava/lang/String;)Ljava/lang/String;

    .line 1855
    iget-object v2, p0, Lcom/google/android/inputmethod/pinyin/FloatingKeyboardCompat$10$1;->this$0:Lcom/google/android/inputmethod/pinyin/FloatingKeyboardCompat$10;

    invoke-static {v2}, Lcom/google/android/inputmethod/pinyin/FloatingKeyboardCompat$10;->access$3108(Lcom/google/android/inputmethod/pinyin/FloatingKeyboardCompat$10;)I

    .line 1856
    if-nez v1, :cond_9

    iget-object v1, p0, Lcom/google/android/inputmethod/pinyin/FloatingKeyboardCompat$10$1;->this$0:Lcom/google/android/inputmethod/pinyin/FloatingKeyboardCompat$10;

    invoke-static {v1}, Lcom/google/android/inputmethod/pinyin/FloatingKeyboardCompat$10;->access$3100(Lcom/google/android/inputmethod/pinyin/FloatingKeyboardCompat$10;)I

    move-result v1

    const/4 v2, 0x3

    if-le v1, v2, :cond_8

    goto :goto_2

    .line 1861
    :cond_8
    return v6

    .line 1857
    :cond_9
    :goto_2
    iget-object v1, p0, Lcom/google/android/inputmethod/pinyin/FloatingKeyboardCompat$10$1;->this$0:Lcom/google/android/inputmethod/pinyin/FloatingKeyboardCompat$10;

    invoke-static {v1, v0}, Lcom/google/android/inputmethod/pinyin/FloatingKeyboardCompat$10;->access$3002(Lcom/google/android/inputmethod/pinyin/FloatingKeyboardCompat$10;Ljava/lang/String;)Ljava/lang/String;

    .line 1858
    iget-object v0, p0, Lcom/google/android/inputmethod/pinyin/FloatingKeyboardCompat$10$1;->this$0:Lcom/google/android/inputmethod/pinyin/FloatingKeyboardCompat$10;

    invoke-static {v0, v6}, Lcom/google/android/inputmethod/pinyin/FloatingKeyboardCompat$10;->access$3102(Lcom/google/android/inputmethod/pinyin/FloatingKeyboardCompat$10;I)I

    .line 1859
    return v5
.end method
