.class Lcom/google/android/inputmethod/pinyin/FloatingKeyboardCompat$10;
.super Ljava/lang/Object;
.source "FloatingKeyboardCompat.java"

# interfaces
.implements Landroid/view/View$OnAttachStateChangeListener;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/google/android/inputmethod/pinyin/FloatingKeyboardCompat;->attachFirstFrameGuard(Landroid/view/View;)V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field private firstAttemptAt:J

.field private firstFrameDone:Z

.field private final guard:Landroid/view/ViewTreeObserver$OnPreDrawListener;

.field private held:I

.field private pending:Ljava/lang/String;

.field private shown:Ljava/lang/String;

.field final synthetic val$fresh:Landroid/view/View;


# direct methods
.method constructor <init>(Landroid/view/View;)V
    .locals 0
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()V"
        }
    .end annotation

    .line 1808
    iput-object p1, p0, Lcom/google/android/inputmethod/pinyin/FloatingKeyboardCompat$10;->val$fresh:Landroid/view/View;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 1815
    new-instance p1, Lcom/google/android/inputmethod/pinyin/FloatingKeyboardCompat$10$1;

    invoke-direct {p1, p0}, Lcom/google/android/inputmethod/pinyin/FloatingKeyboardCompat$10$1;-><init>(Lcom/google/android/inputmethod/pinyin/FloatingKeyboardCompat$10;)V

    iput-object p1, p0, Lcom/google/android/inputmethod/pinyin/FloatingKeyboardCompat$10;->guard:Landroid/view/ViewTreeObserver$OnPreDrawListener;

    return-void
.end method

.method static synthetic access$2600(Lcom/google/android/inputmethod/pinyin/FloatingKeyboardCompat$10;)J
    .locals 2

    .line 1808
    iget-wide v0, p0, Lcom/google/android/inputmethod/pinyin/FloatingKeyboardCompat$10;->firstAttemptAt:J

    return-wide v0
.end method

.method static synthetic access$2602(Lcom/google/android/inputmethod/pinyin/FloatingKeyboardCompat$10;J)J
    .locals 0

    .line 1808
    iput-wide p1, p0, Lcom/google/android/inputmethod/pinyin/FloatingKeyboardCompat$10;->firstAttemptAt:J

    return-wide p1
.end method

.method static synthetic access$2800(Lcom/google/android/inputmethod/pinyin/FloatingKeyboardCompat$10;)Z
    .locals 0

    .line 1808
    iget-boolean p0, p0, Lcom/google/android/inputmethod/pinyin/FloatingKeyboardCompat$10;->firstFrameDone:Z

    return p0
.end method

.method static synthetic access$2802(Lcom/google/android/inputmethod/pinyin/FloatingKeyboardCompat$10;Z)Z
    .locals 0

    .line 1808
    iput-boolean p1, p0, Lcom/google/android/inputmethod/pinyin/FloatingKeyboardCompat$10;->firstFrameDone:Z

    return p1
.end method

.method static synthetic access$2900(Lcom/google/android/inputmethod/pinyin/FloatingKeyboardCompat$10;)Ljava/lang/String;
    .locals 0

    .line 1808
    iget-object p0, p0, Lcom/google/android/inputmethod/pinyin/FloatingKeyboardCompat$10;->pending:Ljava/lang/String;

    return-object p0
.end method

.method static synthetic access$2902(Lcom/google/android/inputmethod/pinyin/FloatingKeyboardCompat$10;Ljava/lang/String;)Ljava/lang/String;
    .locals 0

    .line 1808
    iput-object p1, p0, Lcom/google/android/inputmethod/pinyin/FloatingKeyboardCompat$10;->pending:Ljava/lang/String;

    return-object p1
.end method

.method static synthetic access$3000(Lcom/google/android/inputmethod/pinyin/FloatingKeyboardCompat$10;)Ljava/lang/String;
    .locals 0

    .line 1808
    iget-object p0, p0, Lcom/google/android/inputmethod/pinyin/FloatingKeyboardCompat$10;->shown:Ljava/lang/String;

    return-object p0
.end method

.method static synthetic access$3002(Lcom/google/android/inputmethod/pinyin/FloatingKeyboardCompat$10;Ljava/lang/String;)Ljava/lang/String;
    .locals 0

    .line 1808
    iput-object p1, p0, Lcom/google/android/inputmethod/pinyin/FloatingKeyboardCompat$10;->shown:Ljava/lang/String;

    return-object p1
.end method

.method static synthetic access$3100(Lcom/google/android/inputmethod/pinyin/FloatingKeyboardCompat$10;)I
    .locals 0

    .line 1808
    iget p0, p0, Lcom/google/android/inputmethod/pinyin/FloatingKeyboardCompat$10;->held:I

    return p0
.end method

.method static synthetic access$3102(Lcom/google/android/inputmethod/pinyin/FloatingKeyboardCompat$10;I)I
    .locals 0

    .line 1808
    iput p1, p0, Lcom/google/android/inputmethod/pinyin/FloatingKeyboardCompat$10;->held:I

    return p1
.end method

.method static synthetic access$3108(Lcom/google/android/inputmethod/pinyin/FloatingKeyboardCompat$10;)I
    .locals 2

    .line 1808
    iget v0, p0, Lcom/google/android/inputmethod/pinyin/FloatingKeyboardCompat$10;->held:I

    add-int/lit8 v1, v0, 0x1

    iput v1, p0, Lcom/google/android/inputmethod/pinyin/FloatingKeyboardCompat$10;->held:I

    return v0
.end method


# virtual methods
.method public onViewAttachedToWindow(Landroid/view/View;)V
    .locals 1

    .line 1867
    invoke-virtual {p1}, Landroid/view/View;->getViewTreeObserver()Landroid/view/ViewTreeObserver;

    move-result-object p1

    iget-object v0, p0, Lcom/google/android/inputmethod/pinyin/FloatingKeyboardCompat$10;->guard:Landroid/view/ViewTreeObserver$OnPreDrawListener;

    invoke-virtual {p1, v0}, Landroid/view/ViewTreeObserver;->addOnPreDrawListener(Landroid/view/ViewTreeObserver$OnPreDrawListener;)V

    .line 1868
    return-void
.end method

.method public onViewDetachedFromWindow(Landroid/view/View;)V
    .locals 1

    .line 1872
    invoke-virtual {p1}, Landroid/view/View;->getViewTreeObserver()Landroid/view/ViewTreeObserver;

    move-result-object p1

    iget-object v0, p0, Lcom/google/android/inputmethod/pinyin/FloatingKeyboardCompat$10;->guard:Landroid/view/ViewTreeObserver$OnPreDrawListener;

    invoke-virtual {p1, v0}, Landroid/view/ViewTreeObserver;->removeOnPreDrawListener(Landroid/view/ViewTreeObserver$OnPreDrawListener;)V

    .line 1873
    return-void
.end method
