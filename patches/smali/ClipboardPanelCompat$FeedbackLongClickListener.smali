.class final Lcom/google/android/inputmethod/pinyin/ClipboardPanelCompat$FeedbackLongClickListener;
.super Ljava/lang/Object;
.source "ClipboardPanelCompat.java"

# interfaces
.implements Landroid/view/View$OnLongClickListener;


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lcom/google/android/inputmethod/pinyin/ClipboardPanelCompat;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x1a
    name = "FeedbackLongClickListener"
.end annotation


# instance fields
.field private final delegate:Landroid/view/View$OnLongClickListener;


# direct methods
.method private constructor <init>(Landroid/view/View$OnLongClickListener;)V
    .locals 0

    .line 565
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 566
    iput-object p1, p0, Lcom/google/android/inputmethod/pinyin/ClipboardPanelCompat$FeedbackLongClickListener;->delegate:Landroid/view/View$OnLongClickListener;

    .line 567
    return-void
.end method

.method synthetic constructor <init>(Landroid/view/View$OnLongClickListener;Lcom/google/android/inputmethod/pinyin/ClipboardPanelCompat$1;)V
    .locals 0

    .line 562
    invoke-direct {p0, p1}, Lcom/google/android/inputmethod/pinyin/ClipboardPanelCompat$FeedbackLongClickListener;-><init>(Landroid/view/View$OnLongClickListener;)V

    return-void
.end method


# virtual methods
.method public onLongClick(Landroid/view/View;)Z
    .locals 1

    .line 570
    invoke-static {p1}, Lcom/google/android/inputmethod/pinyin/ClipboardPanelCompat;->access$1100(Landroid/view/View;)V

    .line 571
    iget-object v0, p0, Lcom/google/android/inputmethod/pinyin/ClipboardPanelCompat$FeedbackLongClickListener;->delegate:Landroid/view/View$OnLongClickListener;

    invoke-interface {v0, p1}, Landroid/view/View$OnLongClickListener;->onLongClick(Landroid/view/View;)Z

    move-result p1

    return p1
.end method
