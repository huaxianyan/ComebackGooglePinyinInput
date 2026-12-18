.class final Lcom/google/android/inputmethod/pinyin/ClipboardPanelCompat$FeedbackClickListener;
.super Ljava/lang/Object;
.source "ClipboardPanelCompat.java"

# interfaces
.implements Landroid/view/View$OnClickListener;


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lcom/google/android/inputmethod/pinyin/ClipboardPanelCompat;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x1a
    name = "FeedbackClickListener"
.end annotation


# instance fields
.field private final delegate:Landroid/view/View$OnClickListener;


# direct methods
.method private constructor <init>(Landroid/view/View$OnClickListener;)V
    .locals 0

    .line 550
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 551
    iput-object p1, p0, Lcom/google/android/inputmethod/pinyin/ClipboardPanelCompat$FeedbackClickListener;->delegate:Landroid/view/View$OnClickListener;

    .line 552
    return-void
.end method

.method synthetic constructor <init>(Landroid/view/View$OnClickListener;Lcom/google/android/inputmethod/pinyin/ClipboardPanelCompat$1;)V
    .locals 0

    .line 547
    invoke-direct {p0, p1}, Lcom/google/android/inputmethod/pinyin/ClipboardPanelCompat$FeedbackClickListener;-><init>(Landroid/view/View$OnClickListener;)V

    return-void
.end method


# virtual methods
.method public onClick(Landroid/view/View;)V
    .locals 1

    .line 555
    invoke-static {p1}, Lcom/google/android/inputmethod/pinyin/ClipboardPanelCompat;->access$1100(Landroid/view/View;)V

    .line 556
    iget-object v0, p0, Lcom/google/android/inputmethod/pinyin/ClipboardPanelCompat$FeedbackClickListener;->delegate:Landroid/view/View$OnClickListener;

    invoke-interface {v0, p1}, Landroid/view/View$OnClickListener;->onClick(Landroid/view/View;)V

    .line 557
    return-void
.end method
