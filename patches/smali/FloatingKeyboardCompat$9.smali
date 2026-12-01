.class Lcom/google/android/inputmethod/pinyin/FloatingKeyboardCompat$9;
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
.field private final guard:Landroid/view/ViewTreeObserver$OnPreDrawListener;

.field private held:I

.field private previous:Ljava/lang/String;

.field final synthetic val$attachedAt:J

.field final synthetic val$fresh:Landroid/view/View;


# direct methods
.method constructor <init>(Landroid/view/View;J)V
    .locals 0
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()V"
        }
    .end annotation

    .line 1705
    iput-object p1, p0, Lcom/google/android/inputmethod/pinyin/FloatingKeyboardCompat$9;->val$fresh:Landroid/view/View;

    iput-wide p2, p0, Lcom/google/android/inputmethod/pinyin/FloatingKeyboardCompat$9;->val$attachedAt:J

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 1709
    new-instance p1, Lcom/google/android/inputmethod/pinyin/FloatingKeyboardCompat$9$1;

    invoke-direct {p1, p0}, Lcom/google/android/inputmethod/pinyin/FloatingKeyboardCompat$9$1;-><init>(Lcom/google/android/inputmethod/pinyin/FloatingKeyboardCompat$9;)V

    iput-object p1, p0, Lcom/google/android/inputmethod/pinyin/FloatingKeyboardCompat$9;->guard:Landroid/view/ViewTreeObserver$OnPreDrawListener;

    return-void
.end method

.method static synthetic access$2500(Lcom/google/android/inputmethod/pinyin/FloatingKeyboardCompat$9;)Ljava/lang/String;
    .locals 0

    .line 1705
    iget-object p0, p0, Lcom/google/android/inputmethod/pinyin/FloatingKeyboardCompat$9;->previous:Ljava/lang/String;

    return-object p0
.end method

.method static synthetic access$2502(Lcom/google/android/inputmethod/pinyin/FloatingKeyboardCompat$9;Ljava/lang/String;)Ljava/lang/String;
    .locals 0

    .line 1705
    iput-object p1, p0, Lcom/google/android/inputmethod/pinyin/FloatingKeyboardCompat$9;->previous:Ljava/lang/String;

    return-object p1
.end method

.method static synthetic access$2600(Lcom/google/android/inputmethod/pinyin/FloatingKeyboardCompat$9;)I
    .locals 0

    .line 1705
    iget p0, p0, Lcom/google/android/inputmethod/pinyin/FloatingKeyboardCompat$9;->held:I

    return p0
.end method

.method static synthetic access$2608(Lcom/google/android/inputmethod/pinyin/FloatingKeyboardCompat$9;)I
    .locals 2

    .line 1705
    iget v0, p0, Lcom/google/android/inputmethod/pinyin/FloatingKeyboardCompat$9;->held:I

    add-int/lit8 v1, v0, 0x1

    iput v1, p0, Lcom/google/android/inputmethod/pinyin/FloatingKeyboardCompat$9;->held:I

    return v0
.end method


# virtual methods
.method public onViewAttachedToWindow(Landroid/view/View;)V
    .locals 1

    .line 1741
    invoke-virtual {p1}, Landroid/view/View;->getViewTreeObserver()Landroid/view/ViewTreeObserver;

    move-result-object p1

    iget-object v0, p0, Lcom/google/android/inputmethod/pinyin/FloatingKeyboardCompat$9;->guard:Landroid/view/ViewTreeObserver$OnPreDrawListener;

    invoke-virtual {p1, v0}, Landroid/view/ViewTreeObserver;->addOnPreDrawListener(Landroid/view/ViewTreeObserver$OnPreDrawListener;)V

    .line 1742
    return-void
.end method

.method public onViewDetachedFromWindow(Landroid/view/View;)V
    .locals 1

    .line 1746
    invoke-virtual {p1}, Landroid/view/View;->getViewTreeObserver()Landroid/view/ViewTreeObserver;

    move-result-object p1

    iget-object v0, p0, Lcom/google/android/inputmethod/pinyin/FloatingKeyboardCompat$9;->guard:Landroid/view/ViewTreeObserver$OnPreDrawListener;

    invoke-virtual {p1, v0}, Landroid/view/ViewTreeObserver;->removeOnPreDrawListener(Landroid/view/ViewTreeObserver$OnPreDrawListener;)V

    .line 1747
    return-void
.end method
