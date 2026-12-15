.class Lcom/google/android/inputmethod/pinyin/ClipboardHistoryCompat$2;
.super Ljava/lang/Object;
.source "ClipboardHistoryCompat.java"

# interfaces
.implements Landroid/content/SharedPreferences$OnSharedPreferenceChangeListener;


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lcom/google/android/inputmethod/pinyin/ClipboardHistoryCompat;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic this$0:Lcom/google/android/inputmethod/pinyin/ClipboardHistoryCompat;


# direct methods
.method constructor <init>(Lcom/google/android/inputmethod/pinyin/ClipboardHistoryCompat;)V
    .locals 0

    .line 67
    iput-object p1, p0, Lcom/google/android/inputmethod/pinyin/ClipboardHistoryCompat$2;->this$0:Lcom/google/android/inputmethod/pinyin/ClipboardHistoryCompat;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public onSharedPreferenceChanged(Landroid/content/SharedPreferences;Ljava/lang/String;)V
    .locals 3

    .line 70
    const-string v0, "enabled"

    invoke-virtual {v0, p2}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_0

    .line 71
    iget-object v0, p0, Lcom/google/android/inputmethod/pinyin/ClipboardHistoryCompat$2;->this$0:Lcom/google/android/inputmethod/pinyin/ClipboardHistoryCompat;

    monitor-enter v0

    .line 72
    :try_start_0
    iget-object p2, p0, Lcom/google/android/inputmethod/pinyin/ClipboardHistoryCompat$2;->this$0:Lcom/google/android/inputmethod/pinyin/ClipboardHistoryCompat;

    const-string v1, "enabled"

    const/4 v2, 0x1

    invoke-interface {p1, v1, v2}, Landroid/content/SharedPreferences;->getBoolean(Ljava/lang/String;Z)Z

    move-result p1

    invoke-static {p2, p1}, Lcom/google/android/inputmethod/pinyin/ClipboardHistoryCompat;->access$102(Lcom/google/android/inputmethod/pinyin/ClipboardHistoryCompat;Z)Z

    .line 73
    iget-object p1, p0, Lcom/google/android/inputmethod/pinyin/ClipboardHistoryCompat$2;->this$0:Lcom/google/android/inputmethod/pinyin/ClipboardHistoryCompat;

    invoke-static {p1}, Lcom/google/android/inputmethod/pinyin/ClipboardHistoryCompat;->access$200(Lcom/google/android/inputmethod/pinyin/ClipboardHistoryCompat;)V

    .line 74
    monitor-exit v0

    .line 75
    return-void

    .line 74
    :catchall_0
    move-exception p1

    monitor-exit v0
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    throw p1

    .line 77
    :cond_0
    const-string v0, "entries"

    invoke-virtual {v0, p2}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result p2

    if-nez p2, :cond_1

    return-void

    .line 78
    :cond_1
    const-string p2, "entries"

    const-string v0, ""

    invoke-interface {p1, p2, v0}, Landroid/content/SharedPreferences;->getString(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object p1

    .line 79
    if-eqz p1, :cond_2

    invoke-virtual {p1}, Ljava/lang/String;->isEmpty()Z

    move-result p2

    if-nez p2, :cond_2

    const-string p2, "[]"

    invoke-virtual {p2, p1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result p1

    if-eqz p1, :cond_3

    .line 80
    :cond_2
    iget-object p1, p0, Lcom/google/android/inputmethod/pinyin/ClipboardHistoryCompat$2;->this$0:Lcom/google/android/inputmethod/pinyin/ClipboardHistoryCompat;

    monitor-enter p1

    .line 81
    :try_start_1
    iget-object p2, p0, Lcom/google/android/inputmethod/pinyin/ClipboardHistoryCompat$2;->this$0:Lcom/google/android/inputmethod/pinyin/ClipboardHistoryCompat;

    invoke-static {p2}, Lcom/google/android/inputmethod/pinyin/ClipboardHistoryCompat;->access$300(Lcom/google/android/inputmethod/pinyin/ClipboardHistoryCompat;)Ljava/util/List;

    move-result-object p2

    invoke-interface {p2}, Ljava/util/List;->clear()V

    .line 82
    monitor-exit p1

    .line 84
    :cond_3
    return-void

    .line 82
    :catchall_1
    move-exception p2

    monitor-exit p1
    :try_end_1
    .catchall {:try_start_1 .. :try_end_1} :catchall_1

    throw p2
.end method
