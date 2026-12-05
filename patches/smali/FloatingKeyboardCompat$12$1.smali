.class Lcom/google/android/inputmethod/pinyin/FloatingKeyboardCompat$12$1;
.super Ljava/lang/Object;
.source "FloatingKeyboardCompat.java"

# interfaces
.implements Landroid/view/ViewTreeObserver$OnPreDrawListener;


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lcom/google/android/inputmethod/pinyin/FloatingKeyboardCompat$12;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic this$0:Lcom/google/android/inputmethod/pinyin/FloatingKeyboardCompat$12;


# direct methods
.method constructor <init>(Lcom/google/android/inputmethod/pinyin/FloatingKeyboardCompat$12;)V
    .locals 0

    .line 2020
    iput-object p1, p0, Lcom/google/android/inputmethod/pinyin/FloatingKeyboardCompat$12$1;->this$0:Lcom/google/android/inputmethod/pinyin/FloatingKeyboardCompat$12;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public onPreDraw()Z
    .locals 6

    .line 2023
    invoke-static {}, Lcom/google/android/inputmethod/pinyin/FloatingKeyboardCompat;->access$2900()Landroid/widget/ImageView;

    move-result-object v0

    const/4 v1, 0x1

    if-nez v0, :cond_0

    return v1

    .line 2024
    :cond_0
    invoke-static {}, Lcom/google/android/inputmethod/pinyin/FloatingKeyboardCompat;->access$1600()I

    move-result v0

    if-nez v0, :cond_1

    .line 2025
    iget-object v0, p0, Lcom/google/android/inputmethod/pinyin/FloatingKeyboardCompat$12$1;->this$0:Lcom/google/android/inputmethod/pinyin/FloatingKeyboardCompat$12;

    iget-object v0, v0, Lcom/google/android/inputmethod/pinyin/FloatingKeyboardCompat$12;->val$fresh:Landroid/view/View;

    invoke-virtual {v0}, Landroid/view/View;->getResources()Landroid/content/res/Resources;

    move-result-object v0

    iget-object v2, p0, Lcom/google/android/inputmethod/pinyin/FloatingKeyboardCompat$12$1;->this$0:Lcom/google/android/inputmethod/pinyin/FloatingKeyboardCompat$12;

    iget-object v2, v2, Lcom/google/android/inputmethod/pinyin/FloatingKeyboardCompat$12;->val$fresh:Landroid/view/View;

    .line 2027
    invoke-virtual {v2}, Landroid/view/View;->getContext()Landroid/content/Context;

    move-result-object v2

    invoke-virtual {v2}, Landroid/content/Context;->getPackageName()Ljava/lang/String;

    move-result-object v2

    .line 2025
    const-string v3, "keyboard_area"

    const-string v4, "id"

    invoke-virtual {v0, v3, v4, v2}, Landroid/content/res/Resources;->getIdentifier(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)I

    move-result v0

    invoke-static {v0}, Lcom/google/android/inputmethod/pinyin/FloatingKeyboardCompat;->access$1602(I)I

    .line 2029
    :cond_1
    iget-object v0, p0, Lcom/google/android/inputmethod/pinyin/FloatingKeyboardCompat$12$1;->this$0:Lcom/google/android/inputmethod/pinyin/FloatingKeyboardCompat$12;

    iget-object v0, v0, Lcom/google/android/inputmethod/pinyin/FloatingKeyboardCompat$12;->val$fresh:Landroid/view/View;

    invoke-static {}, Lcom/google/android/inputmethod/pinyin/FloatingKeyboardCompat;->access$1600()I

    move-result v2

    invoke-virtual {v0, v2}, Landroid/view/View;->findViewById(I)Landroid/view/View;

    move-result-object v0

    .line 2030
    if-eqz v0, :cond_2

    invoke-virtual {v0}, Landroid/view/View;->getTop()I

    move-result v0

    if-lez v0, :cond_2

    const/4 v0, 0x1

    goto :goto_0

    :cond_2
    const/4 v0, 0x0

    .line 2031
    :goto_0
    invoke-static {}, Lcom/google/android/inputmethod/pinyin/FloatingKeyboardCompat;->access$3108()I

    .line 2032
    invoke-static {}, Landroid/os/SystemClock;->uptimeMillis()J

    move-result-wide v2

    .line 2033
    invoke-static {}, Lcom/google/android/inputmethod/pinyin/FloatingKeyboardCompat;->access$3200()J

    move-result-wide v4

    sub-long/2addr v2, v4

    .line 2034
    if-nez v0, :cond_3

    invoke-static {}, Lcom/google/android/inputmethod/pinyin/FloatingKeyboardCompat;->access$3100()I

    move-result v0

    const/16 v4, 0xc

    if-ge v0, v4, :cond_3

    const-wide/16 v4, 0x2bc

    cmp-long v0, v2, v4

    if-lez v0, :cond_4

    .line 2035
    :cond_3
    invoke-static {}, Lcom/google/android/inputmethod/pinyin/FloatingKeyboardCompat;->access$3000()V

    .line 2037
    :cond_4
    return v1
.end method
