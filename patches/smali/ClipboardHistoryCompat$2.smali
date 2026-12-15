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

    .line 71
    iput-object p1, p0, Lcom/google/android/inputmethod/pinyin/ClipboardHistoryCompat$2;->this$0:Lcom/google/android/inputmethod/pinyin/ClipboardHistoryCompat;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public onSharedPreferenceChanged(Landroid/content/SharedPreferences;Ljava/lang/String;)V
    .locals 3

    .line 74
    const-string v0, "enabled"

    invoke-virtual {v0, p2}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_0

    .line 75
    iget-object v0, p0, Lcom/google/android/inputmethod/pinyin/ClipboardHistoryCompat$2;->this$0:Lcom/google/android/inputmethod/pinyin/ClipboardHistoryCompat;

    monitor-enter v0

    .line 76
    :try_start_0
    iget-object p2, p0, Lcom/google/android/inputmethod/pinyin/ClipboardHistoryCompat$2;->this$0:Lcom/google/android/inputmethod/pinyin/ClipboardHistoryCompat;

    const-string v1, "enabled"

    const/4 v2, 0x1

    invoke-interface {p1, v1, v2}, Landroid/content/SharedPreferences;->getBoolean(Ljava/lang/String;Z)Z

    move-result p1

    invoke-static {p2, p1}, Lcom/google/android/inputmethod/pinyin/ClipboardHistoryCompat;->access$102(Lcom/google/android/inputmethod/pinyin/ClipboardHistoryCompat;Z)Z

    .line 77
    iget-object p1, p0, Lcom/google/android/inputmethod/pinyin/ClipboardHistoryCompat$2;->this$0:Lcom/google/android/inputmethod/pinyin/ClipboardHistoryCompat;

    invoke-static {p1}, Lcom/google/android/inputmethod/pinyin/ClipboardHistoryCompat;->access$200(Lcom/google/android/inputmethod/pinyin/ClipboardHistoryCompat;)V

    .line 78
    monitor-exit v0

    .line 79
    return-void

    .line 78
    :catchall_0
    move-exception p1

    monitor-exit v0
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    throw p1

    .line 81
    :cond_0
    const-string v0, "capacity"

    invoke-virtual {v0, p2}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_1

    .line 82
    iget-object v0, p0, Lcom/google/android/inputmethod/pinyin/ClipboardHistoryCompat$2;->this$0:Lcom/google/android/inputmethod/pinyin/ClipboardHistoryCompat;

    monitor-enter v0

    .line 83
    :try_start_1
    iget-object p2, p0, Lcom/google/android/inputmethod/pinyin/ClipboardHistoryCompat$2;->this$0:Lcom/google/android/inputmethod/pinyin/ClipboardHistoryCompat;

    const-string v1, "capacity"

    .line 84
    const/16 v2, 0x32

    invoke-interface {p1, v1, v2}, Landroid/content/SharedPreferences;->getInt(Ljava/lang/String;I)I

    move-result p1

    .line 83
    invoke-static {p1}, Lcom/google/android/inputmethod/pinyin/ClipboardHistoryCompat;->access$400(I)I

    move-result p1

    invoke-static {p2, p1}, Lcom/google/android/inputmethod/pinyin/ClipboardHistoryCompat;->access$302(Lcom/google/android/inputmethod/pinyin/ClipboardHistoryCompat;I)I

    .line 85
    iget-object p1, p0, Lcom/google/android/inputmethod/pinyin/ClipboardHistoryCompat$2;->this$0:Lcom/google/android/inputmethod/pinyin/ClipboardHistoryCompat;

    invoke-static {}, Ljava/lang/System;->currentTimeMillis()J

    move-result-wide v1

    invoke-static {p1, v1, v2}, Lcom/google/android/inputmethod/pinyin/ClipboardHistoryCompat;->access$500(Lcom/google/android/inputmethod/pinyin/ClipboardHistoryCompat;J)Z

    .line 86
    monitor-exit v0

    .line 87
    return-void

    .line 86
    :catchall_1
    move-exception p1

    monitor-exit v0
    :try_end_1
    .catchall {:try_start_1 .. :try_end_1} :catchall_1

    throw p1

    .line 89
    :cond_1
    const-string v0, "retention_ms"

    invoke-virtual {v0, p2}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_2

    .line 90
    iget-object v0, p0, Lcom/google/android/inputmethod/pinyin/ClipboardHistoryCompat$2;->this$0:Lcom/google/android/inputmethod/pinyin/ClipboardHistoryCompat;

    monitor-enter v0

    .line 91
    :try_start_2
    iget-object p1, p0, Lcom/google/android/inputmethod/pinyin/ClipboardHistoryCompat$2;->this$0:Lcom/google/android/inputmethod/pinyin/ClipboardHistoryCompat;

    invoke-static {}, Ljava/lang/System;->currentTimeMillis()J

    move-result-wide v1

    invoke-static {p1, v1, v2}, Lcom/google/android/inputmethod/pinyin/ClipboardHistoryCompat;->access$500(Lcom/google/android/inputmethod/pinyin/ClipboardHistoryCompat;J)Z

    .line 92
    monitor-exit v0

    .line 93
    return-void

    .line 92
    :catchall_2
    move-exception p1

    monitor-exit v0
    :try_end_2
    .catchall {:try_start_2 .. :try_end_2} :catchall_2

    throw p1

    .line 95
    :cond_2
    const-string v0, "entries"

    invoke-virtual {v0, p2}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result p2

    if-nez p2, :cond_3

    return-void

    .line 96
    :cond_3
    const-string p2, "entries"

    const-string v0, ""

    invoke-interface {p1, p2, v0}, Landroid/content/SharedPreferences;->getString(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object p1

    .line 97
    if-eqz p1, :cond_4

    invoke-virtual {p1}, Ljava/lang/String;->isEmpty()Z

    move-result p2

    if-nez p2, :cond_4

    const-string p2, "[]"

    invoke-virtual {p2, p1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result p1

    if-eqz p1, :cond_5

    .line 98
    :cond_4
    iget-object p1, p0, Lcom/google/android/inputmethod/pinyin/ClipboardHistoryCompat$2;->this$0:Lcom/google/android/inputmethod/pinyin/ClipboardHistoryCompat;

    monitor-enter p1

    .line 99
    :try_start_3
    iget-object p2, p0, Lcom/google/android/inputmethod/pinyin/ClipboardHistoryCompat$2;->this$0:Lcom/google/android/inputmethod/pinyin/ClipboardHistoryCompat;

    invoke-static {p2}, Lcom/google/android/inputmethod/pinyin/ClipboardHistoryCompat;->access$600(Lcom/google/android/inputmethod/pinyin/ClipboardHistoryCompat;)Ljava/util/List;

    move-result-object p2

    invoke-interface {p2}, Ljava/util/List;->clear()V

    .line 100
    monitor-exit p1

    .line 102
    :cond_5
    return-void

    .line 100
    :catchall_3
    move-exception p2

    monitor-exit p1
    :try_end_3
    .catchall {:try_start_3 .. :try_end_3} :catchall_3

    throw p2
.end method
