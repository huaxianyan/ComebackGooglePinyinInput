.class Lcom/google/android/inputmethod/pinyin/ClipboardPanelCompat$15;
.super Ljava/lang/Object;
.source "ClipboardPanelCompat.java"

# interfaces
.implements Landroid/view/View$OnClickListener;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/google/android/inputmethod/pinyin/ClipboardPanelCompat;->buildCard(Landroid/content/Context;Lcom/google/android/inputmethod/pinyin/ClipboardHistoryCompat$Entry;)Landroid/view/View;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic val$entry:Lcom/google/android/inputmethod/pinyin/ClipboardHistoryCompat$Entry;


# direct methods
.method constructor <init>(Lcom/google/android/inputmethod/pinyin/ClipboardHistoryCompat$Entry;)V
    .locals 0
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()V"
        }
    .end annotation

    .line 1033
    iput-object p1, p0, Lcom/google/android/inputmethod/pinyin/ClipboardPanelCompat$15;->val$entry:Lcom/google/android/inputmethod/pinyin/ClipboardHistoryCompat$Entry;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public onClick(Landroid/view/View;)V
    .locals 5

    .line 1035
    invoke-static {}, Lcom/google/android/inputmethod/pinyin/ClipboardPanelCompat;->access$600()Z

    move-result v0

    if-eqz v0, :cond_1

    .line 1036
    invoke-static {}, Lcom/google/android/inputmethod/pinyin/ClipboardPanelCompat;->access$500()Ljava/util/Set;

    move-result-object v0

    iget-object v1, p0, Lcom/google/android/inputmethod/pinyin/ClipboardPanelCompat$15;->val$entry:Lcom/google/android/inputmethod/pinyin/ClipboardHistoryCompat$Entry;

    iget-wide v1, v1, Lcom/google/android/inputmethod/pinyin/ClipboardHistoryCompat$Entry;->id:J

    invoke-static {v1, v2}, Ljava/lang/Long;->valueOf(J)Ljava/lang/Long;

    move-result-object v1

    invoke-interface {v0, v1}, Ljava/util/Set;->remove(Ljava/lang/Object;)Z

    move-result v0

    if-nez v0, :cond_0

    invoke-static {}, Lcom/google/android/inputmethod/pinyin/ClipboardPanelCompat;->access$500()Ljava/util/Set;

    move-result-object v0

    iget-object v1, p0, Lcom/google/android/inputmethod/pinyin/ClipboardPanelCompat$15;->val$entry:Lcom/google/android/inputmethod/pinyin/ClipboardHistoryCompat$Entry;

    iget-wide v1, v1, Lcom/google/android/inputmethod/pinyin/ClipboardHistoryCompat$Entry;->id:J

    invoke-static {v1, v2}, Ljava/lang/Long;->valueOf(J)Ljava/lang/Long;

    move-result-object v1

    invoke-interface {v0, v1}, Ljava/util/Set;->add(Ljava/lang/Object;)Z

    .line 1037
    :cond_0
    invoke-virtual {p1}, Landroid/view/View;->getContext()Landroid/content/Context;

    move-result-object p1

    invoke-static {p1}, Lcom/google/android/inputmethod/pinyin/ClipboardPanelCompat;->access$700(Landroid/content/Context;)V

    .line 1038
    return-void

    .line 1040
    :cond_1
    invoke-static {}, Lcom/google/android/inputmethod/pinyin/ClipboardPanelCompat;->access$800()J

    move-result-wide v0

    const-wide/16 v2, 0x0

    cmp-long v4, v0, v2

    if-eqz v4, :cond_2

    .line 1041
    invoke-static {v2, v3}, Lcom/google/android/inputmethod/pinyin/ClipboardPanelCompat;->access$802(J)J

    .line 1042
    invoke-virtual {p1}, Landroid/view/View;->getContext()Landroid/content/Context;

    move-result-object p1

    invoke-static {p1}, Lcom/google/android/inputmethod/pinyin/ClipboardPanelCompat;->access$700(Landroid/content/Context;)V

    .line 1043
    return-void

    .line 1045
    :cond_2
    iget-object p1, p0, Lcom/google/android/inputmethod/pinyin/ClipboardPanelCompat$15;->val$entry:Lcom/google/android/inputmethod/pinyin/ClipboardHistoryCompat$Entry;

    invoke-static {p1}, Lcom/google/android/inputmethod/pinyin/ClipboardPanelCompat;->access$1700(Lcom/google/android/inputmethod/pinyin/ClipboardHistoryCompat$Entry;)V

    .line 1046
    return-void
.end method
