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

    .line 1900
    iput-object p1, p0, Lcom/google/android/inputmethod/pinyin/FloatingKeyboardCompat$10$1;->this$0:Lcom/google/android/inputmethod/pinyin/FloatingKeyboardCompat$10;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public onPreDraw()Z
    .locals 8

    .line 1903
    invoke-static {}, Lcom/google/android/inputmethod/pinyin/FloatingKeyboardCompat;->access$2400()I

    move-result v0

    if-nez v0, :cond_0

    .line 1904
    iget-object v0, p0, Lcom/google/android/inputmethod/pinyin/FloatingKeyboardCompat$10$1;->this$0:Lcom/google/android/inputmethod/pinyin/FloatingKeyboardCompat$10;

    iget-object v0, v0, Lcom/google/android/inputmethod/pinyin/FloatingKeyboardCompat$10;->val$fresh:Landroid/view/View;

    invoke-virtual {v0}, Landroid/view/View;->getResources()Landroid/content/res/Resources;

    move-result-object v0

    iget-object v1, p0, Lcom/google/android/inputmethod/pinyin/FloatingKeyboardCompat$10$1;->this$0:Lcom/google/android/inputmethod/pinyin/FloatingKeyboardCompat$10;

    iget-object v1, v1, Lcom/google/android/inputmethod/pinyin/FloatingKeyboardCompat$10;->val$fresh:Landroid/view/View;

    .line 1906
    invoke-virtual {v1}, Landroid/view/View;->getContext()Landroid/content/Context;

    move-result-object v1

    invoke-virtual {v1}, Landroid/content/Context;->getPackageName()Ljava/lang/String;

    move-result-object v1

    .line 1904
    const-string v2, "keyboard_area"

    const-string v3, "id"

    invoke-virtual {v0, v2, v3, v1}, Landroid/content/res/Resources;->getIdentifier(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)I

    move-result v0

    invoke-static {v0}, Lcom/google/android/inputmethod/pinyin/FloatingKeyboardCompat;->access$2402(I)I

    .line 1908
    :cond_0
    iget-object v0, p0, Lcom/google/android/inputmethod/pinyin/FloatingKeyboardCompat$10$1;->this$0:Lcom/google/android/inputmethod/pinyin/FloatingKeyboardCompat$10;

    iget-object v0, v0, Lcom/google/android/inputmethod/pinyin/FloatingKeyboardCompat$10;->val$fresh:Landroid/view/View;

    invoke-static {}, Lcom/google/android/inputmethod/pinyin/FloatingKeyboardCompat;->access$2400()I

    move-result v1

    invoke-virtual {v0, v1}, Landroid/view/View;->findViewById(I)Landroid/view/View;

    move-result-object v0

    .line 1909
    invoke-static {v0}, Lcom/google/android/inputmethod/pinyin/FloatingKeyboardCompat;->access$2500(Landroid/view/View;)Ljava/lang/String;

    move-result-object v1

    .line 1910
    iget-object v2, p0, Lcom/google/android/inputmethod/pinyin/FloatingKeyboardCompat$10$1;->this$0:Lcom/google/android/inputmethod/pinyin/FloatingKeyboardCompat$10;

    iget-object v2, v2, Lcom/google/android/inputmethod/pinyin/FloatingKeyboardCompat$10;->val$fresh:Landroid/view/View;

    invoke-virtual {v2}, Landroid/view/View;->getRootView()Landroid/view/View;

    move-result-object v2

    .line 1911
    invoke-static {v0, v2}, Lcom/google/android/inputmethod/pinyin/FloatingKeyboardCompat;->access$2600(Landroid/view/View;Landroid/view/View;)Ljava/lang/String;

    move-result-object v0

    .line 1912
    invoke-static {}, Lcom/google/android/inputmethod/pinyin/FloatingKeyboardCompat;->access$2700()Ljava/lang/String;

    move-result-object v2

    invoke-virtual {v0, v2}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v2

    if-nez v2, :cond_1

    .line 1913
    invoke-static {v0}, Lcom/google/android/inputmethod/pinyin/FloatingKeyboardCompat;->access$2702(Ljava/lang/String;)Ljava/lang/String;

    .line 1914
    new-instance v2, Ljava/lang/StringBuilder;

    invoke-direct {v2}, Ljava/lang/StringBuilder;-><init>()V

    const-string v3, "PRE "

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v2

    invoke-virtual {v2, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-static {v0}, Lcom/google/android/inputmethod/pinyin/FloatingKeyboardCompat;->access$2800(Ljava/lang/String;)V

    .line 1916
    :cond_1
    invoke-static {}, Landroid/os/SystemClock;->uptimeMillis()J

    move-result-wide v2

    .line 1917
    iget-object v0, p0, Lcom/google/android/inputmethod/pinyin/FloatingKeyboardCompat$10$1;->this$0:Lcom/google/android/inputmethod/pinyin/FloatingKeyboardCompat$10;

    invoke-static {v0}, Lcom/google/android/inputmethod/pinyin/FloatingKeyboardCompat$10;->access$2900(Lcom/google/android/inputmethod/pinyin/FloatingKeyboardCompat$10;)J

    move-result-wide v4

    const-wide/16 v6, 0x0

    cmp-long v0, v4, v6

    if-nez v0, :cond_2

    iget-object v0, p0, Lcom/google/android/inputmethod/pinyin/FloatingKeyboardCompat$10$1;->this$0:Lcom/google/android/inputmethod/pinyin/FloatingKeyboardCompat$10;

    invoke-static {v0, v2, v3}, Lcom/google/android/inputmethod/pinyin/FloatingKeyboardCompat$10;->access$2902(Lcom/google/android/inputmethod/pinyin/FloatingKeyboardCompat$10;J)J

    .line 1918
    :cond_2
    invoke-static {}, Lcom/google/android/inputmethod/pinyin/FloatingKeyboardCompat;->access$3000()J

    move-result-wide v2

    iget-object v0, p0, Lcom/google/android/inputmethod/pinyin/FloatingKeyboardCompat$10$1;->this$0:Lcom/google/android/inputmethod/pinyin/FloatingKeyboardCompat$10;

    invoke-static {v0}, Lcom/google/android/inputmethod/pinyin/FloatingKeyboardCompat$10;->access$2900(Lcom/google/android/inputmethod/pinyin/FloatingKeyboardCompat$10;)J

    move-result-wide v4

    const/4 v0, 0x1

    const/4 v6, 0x0

    cmp-long v7, v2, v4

    if-lez v7, :cond_3

    const/4 v2, 0x1

    goto :goto_0

    :cond_3
    const/4 v2, 0x0

    .line 1919
    :goto_0
    iget-object v3, p0, Lcom/google/android/inputmethod/pinyin/FloatingKeyboardCompat$10$1;->this$0:Lcom/google/android/inputmethod/pinyin/FloatingKeyboardCompat$10;

    invoke-static {v3}, Lcom/google/android/inputmethod/pinyin/FloatingKeyboardCompat$10;->access$3100(Lcom/google/android/inputmethod/pinyin/FloatingKeyboardCompat$10;)Z

    move-result v3

    if-nez v3, :cond_6

    .line 1922
    if-eqz v2, :cond_4

    iget-object v2, p0, Lcom/google/android/inputmethod/pinyin/FloatingKeyboardCompat$10$1;->this$0:Lcom/google/android/inputmethod/pinyin/FloatingKeyboardCompat$10;

    invoke-static {v2}, Lcom/google/android/inputmethod/pinyin/FloatingKeyboardCompat$10;->access$3200(Lcom/google/android/inputmethod/pinyin/FloatingKeyboardCompat$10;)Ljava/lang/String;

    move-result-object v2

    invoke-virtual {v1, v2}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v2

    if-eqz v2, :cond_4

    .line 1923
    iget-object v2, p0, Lcom/google/android/inputmethod/pinyin/FloatingKeyboardCompat$10$1;->this$0:Lcom/google/android/inputmethod/pinyin/FloatingKeyboardCompat$10;

    invoke-static {v2, v0}, Lcom/google/android/inputmethod/pinyin/FloatingKeyboardCompat$10;->access$3102(Lcom/google/android/inputmethod/pinyin/FloatingKeyboardCompat$10;Z)Z

    .line 1924
    iget-object v2, p0, Lcom/google/android/inputmethod/pinyin/FloatingKeyboardCompat$10$1;->this$0:Lcom/google/android/inputmethod/pinyin/FloatingKeyboardCompat$10;

    invoke-static {v2, v1}, Lcom/google/android/inputmethod/pinyin/FloatingKeyboardCompat$10;->access$3302(Lcom/google/android/inputmethod/pinyin/FloatingKeyboardCompat$10;Ljava/lang/String;)Ljava/lang/String;

    .line 1925
    iget-object v1, p0, Lcom/google/android/inputmethod/pinyin/FloatingKeyboardCompat$10$1;->this$0:Lcom/google/android/inputmethod/pinyin/FloatingKeyboardCompat$10;

    invoke-static {v1, v6}, Lcom/google/android/inputmethod/pinyin/FloatingKeyboardCompat$10;->access$3402(Lcom/google/android/inputmethod/pinyin/FloatingKeyboardCompat$10;I)I

    .line 1926
    return v0

    .line 1928
    :cond_4
    iget-object v2, p0, Lcom/google/android/inputmethod/pinyin/FloatingKeyboardCompat$10$1;->this$0:Lcom/google/android/inputmethod/pinyin/FloatingKeyboardCompat$10;

    invoke-static {v2, v1}, Lcom/google/android/inputmethod/pinyin/FloatingKeyboardCompat$10;->access$3202(Lcom/google/android/inputmethod/pinyin/FloatingKeyboardCompat$10;Ljava/lang/String;)Ljava/lang/String;

    .line 1929
    iget-object v2, p0, Lcom/google/android/inputmethod/pinyin/FloatingKeyboardCompat$10$1;->this$0:Lcom/google/android/inputmethod/pinyin/FloatingKeyboardCompat$10;

    invoke-static {v2}, Lcom/google/android/inputmethod/pinyin/FloatingKeyboardCompat$10;->access$3408(Lcom/google/android/inputmethod/pinyin/FloatingKeyboardCompat$10;)I

    .line 1930
    iget-object v2, p0, Lcom/google/android/inputmethod/pinyin/FloatingKeyboardCompat$10$1;->this$0:Lcom/google/android/inputmethod/pinyin/FloatingKeyboardCompat$10;

    invoke-static {v2}, Lcom/google/android/inputmethod/pinyin/FloatingKeyboardCompat$10;->access$3400(Lcom/google/android/inputmethod/pinyin/FloatingKeyboardCompat$10;)I

    move-result v2

    const/16 v3, 0xc

    if-le v2, v3, :cond_5

    .line 1931
    iget-object v2, p0, Lcom/google/android/inputmethod/pinyin/FloatingKeyboardCompat$10$1;->this$0:Lcom/google/android/inputmethod/pinyin/FloatingKeyboardCompat$10;

    invoke-static {v2, v0}, Lcom/google/android/inputmethod/pinyin/FloatingKeyboardCompat$10;->access$3102(Lcom/google/android/inputmethod/pinyin/FloatingKeyboardCompat$10;Z)Z

    .line 1932
    iget-object v2, p0, Lcom/google/android/inputmethod/pinyin/FloatingKeyboardCompat$10$1;->this$0:Lcom/google/android/inputmethod/pinyin/FloatingKeyboardCompat$10;

    invoke-static {v2, v1}, Lcom/google/android/inputmethod/pinyin/FloatingKeyboardCompat$10;->access$3302(Lcom/google/android/inputmethod/pinyin/FloatingKeyboardCompat$10;Ljava/lang/String;)Ljava/lang/String;

    .line 1933
    iget-object v1, p0, Lcom/google/android/inputmethod/pinyin/FloatingKeyboardCompat$10$1;->this$0:Lcom/google/android/inputmethod/pinyin/FloatingKeyboardCompat$10;

    invoke-static {v1, v6}, Lcom/google/android/inputmethod/pinyin/FloatingKeyboardCompat$10;->access$3402(Lcom/google/android/inputmethod/pinyin/FloatingKeyboardCompat$10;I)I

    .line 1934
    return v0

    .line 1936
    :cond_5
    return v6

    .line 1938
    :cond_6
    iget-object v3, p0, Lcom/google/android/inputmethod/pinyin/FloatingKeyboardCompat$10$1;->this$0:Lcom/google/android/inputmethod/pinyin/FloatingKeyboardCompat$10;

    invoke-static {v3}, Lcom/google/android/inputmethod/pinyin/FloatingKeyboardCompat$10;->access$3300(Lcom/google/android/inputmethod/pinyin/FloatingKeyboardCompat$10;)Ljava/lang/String;

    move-result-object v3

    invoke-virtual {v1, v3}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v3

    if-eqz v3, :cond_7

    .line 1939
    iget-object v1, p0, Lcom/google/android/inputmethod/pinyin/FloatingKeyboardCompat$10$1;->this$0:Lcom/google/android/inputmethod/pinyin/FloatingKeyboardCompat$10;

    invoke-static {v1, v6}, Lcom/google/android/inputmethod/pinyin/FloatingKeyboardCompat$10;->access$3402(Lcom/google/android/inputmethod/pinyin/FloatingKeyboardCompat$10;I)I

    .line 1940
    return v0

    .line 1943
    :cond_7
    if-eqz v2, :cond_8

    iget-object v2, p0, Lcom/google/android/inputmethod/pinyin/FloatingKeyboardCompat$10$1;->this$0:Lcom/google/android/inputmethod/pinyin/FloatingKeyboardCompat$10;

    invoke-static {v2}, Lcom/google/android/inputmethod/pinyin/FloatingKeyboardCompat$10;->access$3200(Lcom/google/android/inputmethod/pinyin/FloatingKeyboardCompat$10;)Ljava/lang/String;

    move-result-object v2

    invoke-virtual {v1, v2}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v2

    if-eqz v2, :cond_8

    const/4 v2, 0x1

    goto :goto_1

    :cond_8
    const/4 v2, 0x0

    .line 1944
    :goto_1
    iget-object v3, p0, Lcom/google/android/inputmethod/pinyin/FloatingKeyboardCompat$10$1;->this$0:Lcom/google/android/inputmethod/pinyin/FloatingKeyboardCompat$10;

    invoke-static {v3, v1}, Lcom/google/android/inputmethod/pinyin/FloatingKeyboardCompat$10;->access$3202(Lcom/google/android/inputmethod/pinyin/FloatingKeyboardCompat$10;Ljava/lang/String;)Ljava/lang/String;

    .line 1945
    iget-object v3, p0, Lcom/google/android/inputmethod/pinyin/FloatingKeyboardCompat$10$1;->this$0:Lcom/google/android/inputmethod/pinyin/FloatingKeyboardCompat$10;

    invoke-static {v3}, Lcom/google/android/inputmethod/pinyin/FloatingKeyboardCompat$10;->access$3408(Lcom/google/android/inputmethod/pinyin/FloatingKeyboardCompat$10;)I

    .line 1946
    if-nez v2, :cond_a

    iget-object v2, p0, Lcom/google/android/inputmethod/pinyin/FloatingKeyboardCompat$10$1;->this$0:Lcom/google/android/inputmethod/pinyin/FloatingKeyboardCompat$10;

    invoke-static {v2}, Lcom/google/android/inputmethod/pinyin/FloatingKeyboardCompat$10;->access$3400(Lcom/google/android/inputmethod/pinyin/FloatingKeyboardCompat$10;)I

    move-result v2

    const/4 v3, 0x3

    if-le v2, v3, :cond_9

    goto :goto_2

    .line 1951
    :cond_9
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    const-string v2, "HOLD "

    invoke-virtual {v0, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    iget-object v2, p0, Lcom/google/android/inputmethod/pinyin/FloatingKeyboardCompat$10$1;->this$0:Lcom/google/android/inputmethod/pinyin/FloatingKeyboardCompat$10;

    invoke-static {v2}, Lcom/google/android/inputmethod/pinyin/FloatingKeyboardCompat$10;->access$3400(Lcom/google/android/inputmethod/pinyin/FloatingKeyboardCompat$10;)I

    move-result v2

    invoke-virtual {v0, v2}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v0

    const-string v2, " "

    invoke-virtual {v0, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-static {v0}, Lcom/google/android/inputmethod/pinyin/FloatingKeyboardCompat;->access$2800(Ljava/lang/String;)V

    .line 1952
    return v6

    .line 1947
    :cond_a
    :goto_2
    iget-object v2, p0, Lcom/google/android/inputmethod/pinyin/FloatingKeyboardCompat$10$1;->this$0:Lcom/google/android/inputmethod/pinyin/FloatingKeyboardCompat$10;

    invoke-static {v2, v1}, Lcom/google/android/inputmethod/pinyin/FloatingKeyboardCompat$10;->access$3302(Lcom/google/android/inputmethod/pinyin/FloatingKeyboardCompat$10;Ljava/lang/String;)Ljava/lang/String;

    .line 1948
    iget-object v1, p0, Lcom/google/android/inputmethod/pinyin/FloatingKeyboardCompat$10$1;->this$0:Lcom/google/android/inputmethod/pinyin/FloatingKeyboardCompat$10;

    invoke-static {v1, v6}, Lcom/google/android/inputmethod/pinyin/FloatingKeyboardCompat$10;->access$3402(Lcom/google/android/inputmethod/pinyin/FloatingKeyboardCompat$10;I)I

    .line 1949
    return v0
.end method
