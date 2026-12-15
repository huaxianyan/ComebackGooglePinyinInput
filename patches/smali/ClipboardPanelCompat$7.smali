.class Lcom/google/android/inputmethod/pinyin/ClipboardPanelCompat$7;
.super Ljava/lang/Object;
.source "ClipboardPanelCompat.java"

# interfaces
.implements Landroid/view/View$OnClickListener;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/google/android/inputmethod/pinyin/ClipboardPanelCompat;->rebuildHeader(Landroid/content/Context;)V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# direct methods
.method constructor <init>()V
    .locals 0

    .line 350
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public onClick(Landroid/view/View;)V
    .locals 2

    .line 352
    const/4 v0, 0x1

    invoke-static {v0}, Lcom/google/android/inputmethod/pinyin/ClipboardPanelCompat;->access$402(Z)Z

    .line 353
    invoke-static {}, Lcom/google/android/inputmethod/pinyin/ClipboardPanelCompat;->access$300()Ljava/util/Set;

    move-result-object v0

    invoke-interface {v0}, Ljava/util/Set;->clear()V

    .line 354
    const-wide/16 v0, 0x0

    invoke-static {v0, v1}, Lcom/google/android/inputmethod/pinyin/ClipboardPanelCompat;->access$602(J)J

    .line 355
    invoke-virtual {p1}, Landroid/view/View;->getContext()Landroid/content/Context;

    move-result-object p1

    invoke-static {p1}, Lcom/google/android/inputmethod/pinyin/ClipboardPanelCompat;->access$500(Landroid/content/Context;)V

    .line 356
    return-void
.end method
