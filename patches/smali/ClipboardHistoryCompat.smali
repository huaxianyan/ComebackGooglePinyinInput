.class public final Lcom/google/android/inputmethod/pinyin/ClipboardHistoryCompat;
.super Ljava/lang/Object;
.source "ClipboardHistoryCompat.java"


# annotations
.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Lcom/google/android/inputmethod/pinyin/ClipboardHistoryCompat$Entry;
    }
.end annotation


# static fields
.field private static final DEFAULT_CAPACITY:I = 0x32

.field private static final DEFAULT_RETENTION_MS:J = 0x36ee80L

.field private static final KEY_CAPACITY:Ljava/lang/String; = "capacity"

.field private static final KEY_ENABLED:Ljava/lang/String; = "enabled"

.field private static final KEY_ENTRIES:Ljava/lang/String; = "entries"

.field private static final KEY_RETENTION:Ljava/lang/String; = "retention_ms"

.field private static final MAX_CAPACITY:I = 0x1f4

.field private static final PREFERENCES:Ljava/lang/String; = "clipboard_history_preferences"

.field private static final TAG:Ljava/lang/String; = "ClipboardHistory"

.field private static volatile current:Lcom/google/android/inputmethod/pinyin/ClipboardHistoryCompat;


# instance fields
.field private capacity:I

.field private final clipboardManager:Landroid/content/ClipboardManager;

.field private final context:Landroid/content/Context;

.field private enabled:Z

.field private final entries:Ljava/util/List;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/List<",
            "Lcom/google/android/inputmethod/pinyin/ClipboardHistoryCompat$Entry;",
            ">;"
        }
    .end annotation
.end field

.field private final listener:Landroid/content/ClipboardManager$OnPrimaryClipChangedListener;

.field private listening:Z

.field private final preferenceListener:Landroid/content/SharedPreferences$OnSharedPreferenceChangeListener;

.field private final preferences:Landroid/content/SharedPreferences;


# direct methods
.method private constructor <init>(Landroid/content/Context;)V
    .locals 2

    .line 100
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 42
    new-instance v0, Ljava/util/ArrayList;

    invoke-direct {v0}, Ljava/util/ArrayList;-><init>()V

    iput-object v0, p0, Lcom/google/android/inputmethod/pinyin/ClipboardHistoryCompat;->entries:Ljava/util/List;

    .line 46
    new-instance v0, Lcom/google/android/inputmethod/pinyin/ClipboardHistoryCompat$1;

    invoke-direct {v0, p0}, Lcom/google/android/inputmethod/pinyin/ClipboardHistoryCompat$1;-><init>(Lcom/google/android/inputmethod/pinyin/ClipboardHistoryCompat;)V

    iput-object v0, p0, Lcom/google/android/inputmethod/pinyin/ClipboardHistoryCompat;->listener:Landroid/content/ClipboardManager$OnPrimaryClipChangedListener;

    .line 70
    new-instance v0, Lcom/google/android/inputmethod/pinyin/ClipboardHistoryCompat$2;

    invoke-direct {v0, p0}, Lcom/google/android/inputmethod/pinyin/ClipboardHistoryCompat$2;-><init>(Lcom/google/android/inputmethod/pinyin/ClipboardHistoryCompat;)V

    iput-object v0, p0, Lcom/google/android/inputmethod/pinyin/ClipboardHistoryCompat;->preferenceListener:Landroid/content/SharedPreferences$OnSharedPreferenceChangeListener;

    .line 101
    invoke-virtual {p1}, Landroid/content/Context;->getApplicationContext()Landroid/content/Context;

    move-result-object v0

    iput-object v0, p0, Lcom/google/android/inputmethod/pinyin/ClipboardHistoryCompat;->context:Landroid/content/Context;

    .line 102
    nop

    .line 103
    const-string v0, "clipboard"

    invoke-virtual {p1, v0}, Landroid/content/Context;->getSystemService(Ljava/lang/String;)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Landroid/content/ClipboardManager;

    iput-object v0, p0, Lcom/google/android/inputmethod/pinyin/ClipboardHistoryCompat;->clipboardManager:Landroid/content/ClipboardManager;

    .line 104
    const-string v0, "clipboard_history_preferences"

    const/4 v1, 0x0

    invoke-virtual {p1, v0, v1}, Landroid/content/Context;->getSharedPreferences(Ljava/lang/String;I)Landroid/content/SharedPreferences;

    move-result-object p1

    iput-object p1, p0, Lcom/google/android/inputmethod/pinyin/ClipboardHistoryCompat;->preferences:Landroid/content/SharedPreferences;

    .line 105
    iget-object p1, p0, Lcom/google/android/inputmethod/pinyin/ClipboardHistoryCompat;->preferences:Landroid/content/SharedPreferences;

    const-string v0, "enabled"

    const/4 v1, 0x1

    invoke-interface {p1, v0, v1}, Landroid/content/SharedPreferences;->getBoolean(Ljava/lang/String;Z)Z

    move-result p1

    iput-boolean p1, p0, Lcom/google/android/inputmethod/pinyin/ClipboardHistoryCompat;->enabled:Z

    .line 106
    iget-object p1, p0, Lcom/google/android/inputmethod/pinyin/ClipboardHistoryCompat;->preferences:Landroid/content/SharedPreferences;

    .line 107
    const-string v0, "capacity"

    const/16 v1, 0x32

    invoke-interface {p1, v0, v1}, Landroid/content/SharedPreferences;->getInt(Ljava/lang/String;I)I

    move-result p1

    .line 106
    invoke-static {p1}, Lcom/google/android/inputmethod/pinyin/ClipboardHistoryCompat;->normalizeCapacity(I)I

    move-result p1

    iput p1, p0, Lcom/google/android/inputmethod/pinyin/ClipboardHistoryCompat;->capacity:I

    .line 108
    iget-object p1, p0, Lcom/google/android/inputmethod/pinyin/ClipboardHistoryCompat;->preferences:Landroid/content/SharedPreferences;

    iget-object v0, p0, Lcom/google/android/inputmethod/pinyin/ClipboardHistoryCompat;->preferenceListener:Landroid/content/SharedPreferences$OnSharedPreferenceChangeListener;

    invoke-interface {p1, v0}, Landroid/content/SharedPreferences;->registerOnSharedPreferenceChangeListener(Landroid/content/SharedPreferences$OnSharedPreferenceChangeListener;)V

    .line 109
    invoke-direct {p0}, Lcom/google/android/inputmethod/pinyin/ClipboardHistoryCompat;->load()V

    .line 110
    return-void
.end method

.method static synthetic access$000(Lcom/google/android/inputmethod/pinyin/ClipboardHistoryCompat;)V
    .locals 0

    .line 23
    invoke-direct {p0}, Lcom/google/android/inputmethod/pinyin/ClipboardHistoryCompat;->capture()V

    return-void
.end method

.method static synthetic access$102(Lcom/google/android/inputmethod/pinyin/ClipboardHistoryCompat;Z)Z
    .locals 0

    .line 23
    iput-boolean p1, p0, Lcom/google/android/inputmethod/pinyin/ClipboardHistoryCompat;->enabled:Z

    return p1
.end method

.method static synthetic access$200(Lcom/google/android/inputmethod/pinyin/ClipboardHistoryCompat;)V
    .locals 0

    .line 23
    invoke-direct {p0}, Lcom/google/android/inputmethod/pinyin/ClipboardHistoryCompat;->syncListener()V

    return-void
.end method

.method static synthetic access$302(Lcom/google/android/inputmethod/pinyin/ClipboardHistoryCompat;I)I
    .locals 0

    .line 23
    iput p1, p0, Lcom/google/android/inputmethod/pinyin/ClipboardHistoryCompat;->capacity:I

    return p1
.end method

.method static synthetic access$400(I)I
    .locals 0

    .line 23
    invoke-static {p0}, Lcom/google/android/inputmethod/pinyin/ClipboardHistoryCompat;->normalizeCapacity(I)I

    move-result p0

    return p0
.end method

.method static synthetic access$500(Lcom/google/android/inputmethod/pinyin/ClipboardHistoryCompat;J)V
    .locals 0

    .line 23
    invoke-direct {p0, p1, p2}, Lcom/google/android/inputmethod/pinyin/ClipboardHistoryCompat;->prune(J)V

    return-void
.end method

.method static synthetic access$600(Lcom/google/android/inputmethod/pinyin/ClipboardHistoryCompat;)V
    .locals 0

    .line 23
    invoke-direct {p0}, Lcom/google/android/inputmethod/pinyin/ClipboardHistoryCompat;->save()V

    return-void
.end method

.method static synthetic access$700(Lcom/google/android/inputmethod/pinyin/ClipboardHistoryCompat;)Ljava/util/List;
    .locals 0

    .line 23
    iget-object p0, p0, Lcom/google/android/inputmethod/pinyin/ClipboardHistoryCompat;->entries:Ljava/util/List;

    return-object p0
.end method

.method private capture()V
    .locals 11

    .line 189
    iget-boolean v0, p0, Lcom/google/android/inputmethod/pinyin/ClipboardHistoryCompat;->enabled:Z

    if-eqz v0, :cond_8

    iget-object v0, p0, Lcom/google/android/inputmethod/pinyin/ClipboardHistoryCompat;->clipboardManager:Landroid/content/ClipboardManager;

    if-eqz v0, :cond_8

    iget-object v0, p0, Lcom/google/android/inputmethod/pinyin/ClipboardHistoryCompat;->clipboardManager:Landroid/content/ClipboardManager;

    invoke-virtual {v0}, Landroid/content/ClipboardManager;->hasPrimaryClip()Z

    move-result v0

    if-nez v0, :cond_0

    goto/16 :goto_2

    .line 190
    :cond_0
    iget-object v0, p0, Lcom/google/android/inputmethod/pinyin/ClipboardHistoryCompat;->clipboardManager:Landroid/content/ClipboardManager;

    invoke-virtual {v0}, Landroid/content/ClipboardManager;->getPrimaryClip()Landroid/content/ClipData;

    move-result-object v0

    .line 191
    if-eqz v0, :cond_7

    invoke-virtual {v0}, Landroid/content/ClipData;->getItemCount()I

    move-result v1

    if-nez v1, :cond_1

    goto/16 :goto_1

    .line 192
    :cond_1
    const/4 v1, 0x0

    invoke-virtual {v0, v1}, Landroid/content/ClipData;->getItemAt(I)Landroid/content/ClipData$Item;

    move-result-object v2

    invoke-virtual {v2}, Landroid/content/ClipData$Item;->getText()Ljava/lang/CharSequence;

    move-result-object v2

    .line 193
    if-nez v2, :cond_2

    return-void

    .line 194
    :cond_2
    invoke-interface {v2}, Ljava/lang/CharSequence;->toString()Ljava/lang/String;

    move-result-object v6

    .line 195
    invoke-virtual {v6}, Ljava/lang/String;->isEmpty()Z

    move-result v2

    if-eqz v2, :cond_3

    return-void

    .line 196
    :cond_3
    invoke-virtual {v0}, Landroid/content/ClipData;->getDescription()Landroid/content/ClipDescription;

    move-result-object v0

    invoke-static {v0}, Lcom/google/android/inputmethod/pinyin/SensitiveClipboardCompat;->isSourceSensitive(Landroid/content/ClipDescription;)Z

    move-result v10

    .line 197
    if-eqz v10, :cond_4

    .line 200
    const-string v0, "ClipboardHistory"

    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    const-string v2, "capture skip sensitive length="

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v6}, Ljava/lang/String;->length()I

    move-result v2

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-static {v0, v1}, Landroid/util/Log;->i(Ljava/lang/String;Ljava/lang/String;)I

    .line 201
    return-void

    .line 203
    :cond_4
    invoke-static {}, Ljava/lang/System;->currentTimeMillis()J

    move-result-wide v4

    .line 204
    monitor-enter p0

    .line 205
    const/4 v0, 0x0

    :goto_0
    :try_start_0
    iget-object v2, p0, Lcom/google/android/inputmethod/pinyin/ClipboardHistoryCompat;->entries:Ljava/util/List;

    invoke-interface {v2}, Ljava/util/List;->size()I

    move-result v2

    if-ge v0, v2, :cond_6

    .line 206
    iget-object v2, p0, Lcom/google/android/inputmethod/pinyin/ClipboardHistoryCompat;->entries:Ljava/util/List;

    invoke-interface {v2, v0}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Lcom/google/android/inputmethod/pinyin/ClipboardHistoryCompat$Entry;

    .line 207
    iget-object v3, v2, Lcom/google/android/inputmethod/pinyin/ClipboardHistoryCompat$Entry;->text:Ljava/lang/String;

    invoke-virtual {v3, v6}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v3

    if-eqz v3, :cond_5

    .line 208
    iget-object v3, p0, Lcom/google/android/inputmethod/pinyin/ClipboardHistoryCompat;->entries:Ljava/util/List;

    invoke-interface {v3, v0}, Ljava/util/List;->remove(I)Ljava/lang/Object;

    .line 209
    iget-object v0, p0, Lcom/google/android/inputmethod/pinyin/ClipboardHistoryCompat;->entries:Ljava/util/List;

    new-instance v3, Lcom/google/android/inputmethod/pinyin/ClipboardHistoryCompat$Entry;

    iget-boolean v9, v2, Lcom/google/android/inputmethod/pinyin/ClipboardHistoryCompat$Entry;->pinned:Z

    move-wide v7, v4

    invoke-direct/range {v3 .. v10}, Lcom/google/android/inputmethod/pinyin/ClipboardHistoryCompat$Entry;-><init>(JLjava/lang/String;JZZ)V

    invoke-interface {v0, v1, v3}, Ljava/util/List;->add(ILjava/lang/Object;)V

    .line 210
    invoke-direct {p0}, Lcom/google/android/inputmethod/pinyin/ClipboardHistoryCompat;->save()V

    .line 211
    const-string v0, "ClipboardHistory"

    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    const-string v2, "capture dedupe length="

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v6}, Ljava/lang/String;->length()I

    move-result v2

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v1

    const-string v2, " total="

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    iget-object v2, p0, Lcom/google/android/inputmethod/pinyin/ClipboardHistoryCompat;->entries:Ljava/util/List;

    .line 212
    invoke-interface {v2}, Ljava/util/List;->size()I

    move-result v2

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    .line 211
    invoke-static {v0, v1}, Landroid/util/Log;->i(Ljava/lang/String;Ljava/lang/String;)I

    .line 213
    monitor-exit p0

    return-void

    .line 205
    :cond_5
    add-int/lit8 v0, v0, 0x1

    goto :goto_0

    .line 216
    :cond_6
    iget-object v0, p0, Lcom/google/android/inputmethod/pinyin/ClipboardHistoryCompat;->entries:Ljava/util/List;

    new-instance v3, Lcom/google/android/inputmethod/pinyin/ClipboardHistoryCompat$Entry;

    const/4 v9, 0x0

    move-wide v7, v4

    invoke-direct/range {v3 .. v10}, Lcom/google/android/inputmethod/pinyin/ClipboardHistoryCompat$Entry;-><init>(JLjava/lang/String;JZZ)V

    invoke-interface {v0, v1, v3}, Ljava/util/List;->add(ILjava/lang/Object;)V

    .line 217
    invoke-direct {p0, v4, v5}, Lcom/google/android/inputmethod/pinyin/ClipboardHistoryCompat;->prune(J)V

    .line 218
    invoke-direct {p0}, Lcom/google/android/inputmethod/pinyin/ClipboardHistoryCompat;->save()V

    .line 219
    const-string v0, "ClipboardHistory"

    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    const-string v2, "capture length="

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v6}, Ljava/lang/String;->length()I

    move-result v2

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v1

    const-string v2, " sensitive="

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1, v10}, Ljava/lang/StringBuilder;->append(Z)Ljava/lang/StringBuilder;

    move-result-object v1

    const-string v2, " total="

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    iget-object v2, p0, Lcom/google/android/inputmethod/pinyin/ClipboardHistoryCompat;->entries:Ljava/util/List;

    .line 220
    invoke-interface {v2}, Ljava/util/List;->size()I

    move-result v2

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    .line 219
    invoke-static {v0, v1}, Landroid/util/Log;->i(Ljava/lang/String;Ljava/lang/String;)I

    .line 221
    monitor-exit p0

    .line 222
    return-void

    .line 221
    :catchall_0
    move-exception v0

    monitor-exit p0
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    throw v0

    .line 191
    :cond_7
    :goto_1
    return-void

    .line 189
    :cond_8
    :goto_2
    return-void
.end method

.method public static clear()V
    .locals 2

    .line 180
    sget-object v0, Lcom/google/android/inputmethod/pinyin/ClipboardHistoryCompat;->current:Lcom/google/android/inputmethod/pinyin/ClipboardHistoryCompat;

    .line 181
    if-nez v0, :cond_0

    return-void

    .line 182
    :cond_0
    monitor-enter v0

    .line 183
    :try_start_0
    iget-object v1, v0, Lcom/google/android/inputmethod/pinyin/ClipboardHistoryCompat;->entries:Ljava/util/List;

    invoke-interface {v1}, Ljava/util/List;->clear()V

    .line 184
    invoke-direct {v0}, Lcom/google/android/inputmethod/pinyin/ClipboardHistoryCompat;->save()V

    .line 185
    monitor-exit v0

    .line 186
    return-void

    .line 185
    :catchall_0
    move-exception v1

    monitor-exit v0
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    throw v1
.end method

.method public static delete(J)V
    .locals 5

    .line 166
    sget-object v0, Lcom/google/android/inputmethod/pinyin/ClipboardHistoryCompat;->current:Lcom/google/android/inputmethod/pinyin/ClipboardHistoryCompat;

    .line 167
    if-nez v0, :cond_0

    return-void

    .line 168
    :cond_0
    monitor-enter v0

    .line 169
    const/4 v1, 0x0

    :goto_0
    :try_start_0
    iget-object v2, v0, Lcom/google/android/inputmethod/pinyin/ClipboardHistoryCompat;->entries:Ljava/util/List;

    invoke-interface {v2}, Ljava/util/List;->size()I

    move-result v2

    if-ge v1, v2, :cond_2

    .line 170
    iget-object v2, v0, Lcom/google/android/inputmethod/pinyin/ClipboardHistoryCompat;->entries:Ljava/util/List;

    invoke-interface {v2, v1}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Lcom/google/android/inputmethod/pinyin/ClipboardHistoryCompat$Entry;

    iget-wide v2, v2, Lcom/google/android/inputmethod/pinyin/ClipboardHistoryCompat$Entry;->id:J

    cmp-long v4, v2, p0

    if-nez v4, :cond_1

    .line 171
    iget-object p0, v0, Lcom/google/android/inputmethod/pinyin/ClipboardHistoryCompat;->entries:Ljava/util/List;

    invoke-interface {p0, v1}, Ljava/util/List;->remove(I)Ljava/lang/Object;

    .line 172
    invoke-direct {v0}, Lcom/google/android/inputmethod/pinyin/ClipboardHistoryCompat;->save()V

    .line 173
    monitor-exit v0

    return-void

    .line 169
    :cond_1
    add-int/lit8 v1, v1, 0x1

    goto :goto_0

    .line 176
    :cond_2
    monitor-exit v0

    .line 177
    return-void

    .line 176
    :catchall_0
    move-exception p0

    monitor-exit v0
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    goto :goto_2

    :goto_1
    throw p0

    :goto_2
    goto :goto_1
.end method

.method public static install(Landroid/content/Context;)V
    .locals 3

    .line 130
    if-nez p0, :cond_0

    return-void

    .line 131
    :cond_0
    const-class v0, Lcom/google/android/inputmethod/pinyin/ClipboardHistoryCompat;

    monitor-enter v0

    .line 132
    :try_start_0
    sget-object v1, Lcom/google/android/inputmethod/pinyin/ClipboardHistoryCompat;->current:Lcom/google/android/inputmethod/pinyin/ClipboardHistoryCompat;

    if-eqz v1, :cond_1

    monitor-exit v0

    return-void

    .line 133
    :cond_1
    new-instance v1, Lcom/google/android/inputmethod/pinyin/ClipboardHistoryCompat;

    invoke-direct {v1, p0}, Lcom/google/android/inputmethod/pinyin/ClipboardHistoryCompat;-><init>(Landroid/content/Context;)V

    sput-object v1, Lcom/google/android/inputmethod/pinyin/ClipboardHistoryCompat;->current:Lcom/google/android/inputmethod/pinyin/ClipboardHistoryCompat;

    .line 134
    sget-object p0, Lcom/google/android/inputmethod/pinyin/ClipboardHistoryCompat;->current:Lcom/google/android/inputmethod/pinyin/ClipboardHistoryCompat;

    invoke-direct {p0}, Lcom/google/android/inputmethod/pinyin/ClipboardHistoryCompat;->syncListener()V

    .line 135
    sget-object p0, Lcom/google/android/inputmethod/pinyin/ClipboardHistoryCompat;->current:Lcom/google/android/inputmethod/pinyin/ClipboardHistoryCompat;

    invoke-static {}, Ljava/lang/System;->currentTimeMillis()J

    move-result-wide v1

    invoke-direct {p0, v1, v2}, Lcom/google/android/inputmethod/pinyin/ClipboardHistoryCompat;->prune(J)V

    .line 136
    const-string p0, "ClipboardHistory"

    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    const-string v2, "installed entries="

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    sget-object v2, Lcom/google/android/inputmethod/pinyin/ClipboardHistoryCompat;->current:Lcom/google/android/inputmethod/pinyin/ClipboardHistoryCompat;

    iget-object v2, v2, Lcom/google/android/inputmethod/pinyin/ClipboardHistoryCompat;->entries:Ljava/util/List;

    invoke-interface {v2}, Ljava/util/List;->size()I

    move-result v2

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v1

    const-string v2, " enabled="

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    sget-object v2, Lcom/google/android/inputmethod/pinyin/ClipboardHistoryCompat;->current:Lcom/google/android/inputmethod/pinyin/ClipboardHistoryCompat;

    iget-boolean v2, v2, Lcom/google/android/inputmethod/pinyin/ClipboardHistoryCompat;->enabled:Z

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Z)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-static {p0, v1}, Landroid/util/Log;->i(Ljava/lang/String;Ljava/lang/String;)I

    .line 138
    monitor-exit v0

    .line 139
    return-void

    .line 138
    :catchall_0
    move-exception p0

    monitor-exit v0
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    throw p0
.end method

.method private load()V
    .locals 12

    .line 249
    iget-object v0, p0, Lcom/google/android/inputmethod/pinyin/ClipboardHistoryCompat;->preferences:Landroid/content/SharedPreferences;

    const-string v1, "entries"

    const-string v2, ""

    invoke-interface {v0, v1, v2}, Landroid/content/SharedPreferences;->getString(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    .line 250
    invoke-virtual {v0}, Ljava/lang/String;->isEmpty()Z

    move-result v1

    if-eqz v1, :cond_0

    return-void

    .line 252
    :cond_0
    :try_start_0
    new-instance v1, Lorg/json/JSONArray;

    invoke-direct {v1, v0}, Lorg/json/JSONArray;-><init>(Ljava/lang/String;)V

    .line 253
    const/4 v0, 0x0

    :goto_0
    invoke-virtual {v1}, Lorg/json/JSONArray;->length()I

    move-result v2

    if-ge v0, v2, :cond_1

    .line 254
    invoke-virtual {v1, v0}, Lorg/json/JSONArray;->getJSONObject(I)Lorg/json/JSONObject;

    move-result-object v2

    .line 255
    iget-object v3, p0, Lcom/google/android/inputmethod/pinyin/ClipboardHistoryCompat;->entries:Ljava/util/List;

    new-instance v4, Lcom/google/android/inputmethod/pinyin/ClipboardHistoryCompat$Entry;

    const-string v5, "id"

    .line 256
    invoke-virtual {v2, v5}, Lorg/json/JSONObject;->optLong(Ljava/lang/String;)J

    move-result-wide v5

    const-string v7, "text"

    .line 257
    invoke-virtual {v2, v7}, Lorg/json/JSONObject;->optString(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v7

    const-string v8, "time"

    .line 258
    invoke-virtual {v2, v8}, Lorg/json/JSONObject;->optLong(Ljava/lang/String;)J

    move-result-wide v8

    const-string v10, "pinned"

    .line 259
    invoke-virtual {v2, v10}, Lorg/json/JSONObject;->optBoolean(Ljava/lang/String;)Z

    move-result v10

    const-string v11, "sensitive"

    .line 260
    invoke-virtual {v2, v11}, Lorg/json/JSONObject;->optBoolean(Ljava/lang/String;)Z

    move-result v11

    invoke-direct/range {v4 .. v11}, Lcom/google/android/inputmethod/pinyin/ClipboardHistoryCompat$Entry;-><init>(JLjava/lang/String;JZZ)V

    .line 255
    invoke-interface {v3, v4}, Ljava/util/List;->add(Ljava/lang/Object;)Z
    :try_end_0
    .catch Ljava/lang/Exception; {:try_start_0 .. :try_end_0} :catch_0

    .line 253
    add-int/lit8 v0, v0, 0x1

    goto :goto_0

    .line 264
    :cond_1
    goto :goto_1

    .line 262
    :catch_0
    move-exception v0

    .line 263
    iget-object v0, p0, Lcom/google/android/inputmethod/pinyin/ClipboardHistoryCompat;->entries:Ljava/util/List;

    invoke-interface {v0}, Ljava/util/List;->clear()V

    .line 265
    :goto_1
    return-void
.end method

.method private static normalizeCapacity(I)I
    .locals 1

    .line 113
    if-lez p0, :cond_1

    const/16 v0, 0x1f4

    if-le p0, v0, :cond_0

    goto :goto_0

    .line 114
    :cond_0
    return p0

    .line 113
    :cond_1
    :goto_0
    const/16 p0, 0x32

    return p0
.end method

.method private prune(J)V
    .locals 8

    .line 225
    iget-object v0, p0, Lcom/google/android/inputmethod/pinyin/ClipboardHistoryCompat;->preferences:Landroid/content/SharedPreferences;

    const-string v1, "retention_ms"

    const-wide/32 v2, 0x36ee80

    invoke-interface {v0, v1, v2, v3}, Landroid/content/SharedPreferences;->getLong(Ljava/lang/String;J)J

    move-result-wide v0

    .line 226
    nop

    .line 227
    const-wide/16 v2, 0x0

    const/4 v4, 0x1

    const/4 v5, 0x0

    cmp-long v6, v0, v2

    if-lez v6, :cond_1

    .line 228
    iget-object v2, p0, Lcom/google/android/inputmethod/pinyin/ClipboardHistoryCompat;->entries:Ljava/util/List;

    invoke-interface {v2}, Ljava/util/List;->size()I

    move-result v2

    sub-int/2addr v2, v4

    :goto_0
    if-ltz v2, :cond_1

    .line 229
    iget-object v3, p0, Lcom/google/android/inputmethod/pinyin/ClipboardHistoryCompat;->entries:Ljava/util/List;

    invoke-interface {v3, v2}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object v3

    check-cast v3, Lcom/google/android/inputmethod/pinyin/ClipboardHistoryCompat$Entry;

    .line 230
    iget-boolean v6, v3, Lcom/google/android/inputmethod/pinyin/ClipboardHistoryCompat$Entry;->pinned:Z

    if-nez v6, :cond_0

    iget-wide v6, v3, Lcom/google/android/inputmethod/pinyin/ClipboardHistoryCompat$Entry;->time:J

    sub-long v6, p1, v6

    cmp-long v3, v6, v0

    if-lez v3, :cond_0

    .line 231
    iget-object v3, p0, Lcom/google/android/inputmethod/pinyin/ClipboardHistoryCompat;->entries:Ljava/util/List;

    invoke-interface {v3, v2}, Ljava/util/List;->remove(I)Ljava/lang/Object;

    .line 232
    const/4 v5, 0x1

    .line 228
    :cond_0
    add-int/lit8 v2, v2, -0x1

    goto :goto_0

    .line 236
    :cond_1
    iget-object p1, p0, Lcom/google/android/inputmethod/pinyin/ClipboardHistoryCompat;->entries:Ljava/util/List;

    invoke-interface {p1}, Ljava/util/List;->size()I

    move-result p1

    iget p2, p0, Lcom/google/android/inputmethod/pinyin/ClipboardHistoryCompat;->capacity:I

    if-le p1, p2, :cond_3

    .line 237
    iget-object p1, p0, Lcom/google/android/inputmethod/pinyin/ClipboardHistoryCompat;->entries:Ljava/util/List;

    invoke-interface {p1}, Ljava/util/List;->size()I

    move-result p1

    sub-int/2addr p1, v4

    :goto_1
    if-ltz p1, :cond_3

    iget-object p2, p0, Lcom/google/android/inputmethod/pinyin/ClipboardHistoryCompat;->entries:Ljava/util/List;

    invoke-interface {p2}, Ljava/util/List;->size()I

    move-result p2

    iget v0, p0, Lcom/google/android/inputmethod/pinyin/ClipboardHistoryCompat;->capacity:I

    if-le p2, v0, :cond_3

    .line 239
    iget-object p2, p0, Lcom/google/android/inputmethod/pinyin/ClipboardHistoryCompat;->entries:Ljava/util/List;

    invoke-interface {p2, p1}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object p2

    check-cast p2, Lcom/google/android/inputmethod/pinyin/ClipboardHistoryCompat$Entry;

    iget-boolean p2, p2, Lcom/google/android/inputmethod/pinyin/ClipboardHistoryCompat$Entry;->pinned:Z

    if-nez p2, :cond_2

    .line 240
    iget-object p2, p0, Lcom/google/android/inputmethod/pinyin/ClipboardHistoryCompat;->entries:Ljava/util/List;

    invoke-interface {p2, p1}, Ljava/util/List;->remove(I)Ljava/lang/Object;

    .line 241
    const/4 v5, 0x1

    .line 238
    :cond_2
    add-int/lit8 p1, p1, -0x1

    goto :goto_1

    .line 245
    :cond_3
    if-eqz v5, :cond_4

    invoke-direct {p0}, Lcom/google/android/inputmethod/pinyin/ClipboardHistoryCompat;->save()V

    .line 246
    :cond_4
    return-void
.end method

.method private save()V
    .locals 7

    .line 269
    :try_start_0
    new-instance v0, Lorg/json/JSONArray;

    invoke-direct {v0}, Lorg/json/JSONArray;-><init>()V

    .line 270
    iget-object v1, p0, Lcom/google/android/inputmethod/pinyin/ClipboardHistoryCompat;->entries:Ljava/util/List;

    invoke-interface {v1}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object v1

    :goto_0
    invoke-interface {v1}, Ljava/util/Iterator;->hasNext()Z

    move-result v2

    if-eqz v2, :cond_0

    invoke-interface {v1}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Lcom/google/android/inputmethod/pinyin/ClipboardHistoryCompat$Entry;

    .line 271
    new-instance v3, Lorg/json/JSONObject;

    invoke-direct {v3}, Lorg/json/JSONObject;-><init>()V

    .line 272
    const-string v4, "id"

    iget-wide v5, v2, Lcom/google/android/inputmethod/pinyin/ClipboardHistoryCompat$Entry;->id:J

    invoke-virtual {v3, v4, v5, v6}, Lorg/json/JSONObject;->put(Ljava/lang/String;J)Lorg/json/JSONObject;

    .line 273
    const-string v4, "text"

    iget-object v5, v2, Lcom/google/android/inputmethod/pinyin/ClipboardHistoryCompat$Entry;->text:Ljava/lang/String;

    invoke-virtual {v3, v4, v5}, Lorg/json/JSONObject;->put(Ljava/lang/String;Ljava/lang/Object;)Lorg/json/JSONObject;

    .line 274
    const-string v4, "time"

    iget-wide v5, v2, Lcom/google/android/inputmethod/pinyin/ClipboardHistoryCompat$Entry;->time:J

    invoke-virtual {v3, v4, v5, v6}, Lorg/json/JSONObject;->put(Ljava/lang/String;J)Lorg/json/JSONObject;

    .line 275
    const-string v4, "pinned"

    iget-boolean v5, v2, Lcom/google/android/inputmethod/pinyin/ClipboardHistoryCompat$Entry;->pinned:Z

    invoke-virtual {v3, v4, v5}, Lorg/json/JSONObject;->put(Ljava/lang/String;Z)Lorg/json/JSONObject;

    .line 276
    const-string v4, "sensitive"

    iget-boolean v2, v2, Lcom/google/android/inputmethod/pinyin/ClipboardHistoryCompat$Entry;->sensitive:Z

    invoke-virtual {v3, v4, v2}, Lorg/json/JSONObject;->put(Ljava/lang/String;Z)Lorg/json/JSONObject;

    .line 277
    invoke-virtual {v0, v3}, Lorg/json/JSONArray;->put(Ljava/lang/Object;)Lorg/json/JSONArray;

    .line 278
    goto :goto_0

    .line 279
    :cond_0
    iget-object v1, p0, Lcom/google/android/inputmethod/pinyin/ClipboardHistoryCompat;->preferences:Landroid/content/SharedPreferences;

    invoke-interface {v1}, Landroid/content/SharedPreferences;->edit()Landroid/content/SharedPreferences$Editor;

    move-result-object v1

    const-string v2, "entries"

    invoke-virtual {v0}, Lorg/json/JSONArray;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-interface {v1, v2, v0}, Landroid/content/SharedPreferences$Editor;->putString(Ljava/lang/String;Ljava/lang/String;)Landroid/content/SharedPreferences$Editor;

    move-result-object v0

    invoke-interface {v0}, Landroid/content/SharedPreferences$Editor;->apply()V
    :try_end_0
    .catch Ljava/lang/Exception; {:try_start_0 .. :try_end_0} :catch_0

    .line 282
    goto :goto_1

    .line 280
    :catch_0
    move-exception v0

    .line 283
    :goto_1
    return-void
.end method

.method public static snapshot()Ljava/util/List;
    .locals 3
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()",
            "Ljava/util/List<",
            "Lcom/google/android/inputmethod/pinyin/ClipboardHistoryCompat$Entry;",
            ">;"
        }
    .end annotation

    .line 142
    sget-object v0, Lcom/google/android/inputmethod/pinyin/ClipboardHistoryCompat;->current:Lcom/google/android/inputmethod/pinyin/ClipboardHistoryCompat;

    .line 143
    if-nez v0, :cond_0

    new-instance v0, Ljava/util/ArrayList;

    invoke-direct {v0}, Ljava/util/ArrayList;-><init>()V

    return-object v0

    .line 144
    :cond_0
    monitor-enter v0

    .line 145
    :try_start_0
    invoke-static {}, Ljava/lang/System;->currentTimeMillis()J

    move-result-wide v1

    invoke-direct {v0, v1, v2}, Lcom/google/android/inputmethod/pinyin/ClipboardHistoryCompat;->prune(J)V

    .line 146
    new-instance v1, Ljava/util/ArrayList;

    iget-object v2, v0, Lcom/google/android/inputmethod/pinyin/ClipboardHistoryCompat;->entries:Ljava/util/List;

    invoke-direct {v1, v2}, Ljava/util/ArrayList;-><init>(Ljava/util/Collection;)V

    monitor-exit v0

    return-object v1

    .line 147
    :catchall_0
    move-exception v1

    monitor-exit v0
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    throw v1
.end method

.method private syncListener()V
    .locals 2

    .line 118
    iget-object v0, p0, Lcom/google/android/inputmethod/pinyin/ClipboardHistoryCompat;->clipboardManager:Landroid/content/ClipboardManager;

    if-nez v0, :cond_0

    return-void

    .line 119
    :cond_0
    iget-boolean v0, p0, Lcom/google/android/inputmethod/pinyin/ClipboardHistoryCompat;->enabled:Z

    if-eqz v0, :cond_1

    iget-boolean v0, p0, Lcom/google/android/inputmethod/pinyin/ClipboardHistoryCompat;->listening:Z

    if-nez v0, :cond_1

    .line 120
    iget-object v0, p0, Lcom/google/android/inputmethod/pinyin/ClipboardHistoryCompat;->clipboardManager:Landroid/content/ClipboardManager;

    iget-object v1, p0, Lcom/google/android/inputmethod/pinyin/ClipboardHistoryCompat;->listener:Landroid/content/ClipboardManager$OnPrimaryClipChangedListener;

    invoke-virtual {v0, v1}, Landroid/content/ClipboardManager;->addPrimaryClipChangedListener(Landroid/content/ClipboardManager$OnPrimaryClipChangedListener;)V

    .line 121
    const/4 v0, 0x1

    iput-boolean v0, p0, Lcom/google/android/inputmethod/pinyin/ClipboardHistoryCompat;->listening:Z

    goto :goto_0

    .line 122
    :cond_1
    iget-boolean v0, p0, Lcom/google/android/inputmethod/pinyin/ClipboardHistoryCompat;->enabled:Z

    if-nez v0, :cond_2

    iget-boolean v0, p0, Lcom/google/android/inputmethod/pinyin/ClipboardHistoryCompat;->listening:Z

    if-eqz v0, :cond_2

    .line 123
    iget-object v0, p0, Lcom/google/android/inputmethod/pinyin/ClipboardHistoryCompat;->clipboardManager:Landroid/content/ClipboardManager;

    iget-object v1, p0, Lcom/google/android/inputmethod/pinyin/ClipboardHistoryCompat;->listener:Landroid/content/ClipboardManager$OnPrimaryClipChangedListener;

    invoke-virtual {v0, v1}, Landroid/content/ClipboardManager;->removePrimaryClipChangedListener(Landroid/content/ClipboardManager$OnPrimaryClipChangedListener;)V

    .line 124
    const/4 v0, 0x0

    iput-boolean v0, p0, Lcom/google/android/inputmethod/pinyin/ClipboardHistoryCompat;->listening:Z

    .line 126
    :cond_2
    :goto_0
    return-void
.end method

.method public static togglePin(J)V
    .locals 12

    .line 151
    sget-object v1, Lcom/google/android/inputmethod/pinyin/ClipboardHistoryCompat;->current:Lcom/google/android/inputmethod/pinyin/ClipboardHistoryCompat;

    .line 152
    if-nez v1, :cond_0

    return-void

    .line 153
    :cond_0
    monitor-enter v1

    .line 154
    const/4 v0, 0x0

    const/4 v2, 0x0

    :goto_0
    :try_start_0
    iget-object v3, v1, Lcom/google/android/inputmethod/pinyin/ClipboardHistoryCompat;->entries:Ljava/util/List;

    invoke-interface {v3}, Ljava/util/List;->size()I

    move-result v3

    if-ge v2, v3, :cond_3

    .line 155
    iget-object v3, v1, Lcom/google/android/inputmethod/pinyin/ClipboardHistoryCompat;->entries:Ljava/util/List;

    invoke-interface {v3, v2}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object v3

    check-cast v3, Lcom/google/android/inputmethod/pinyin/ClipboardHistoryCompat$Entry;

    .line 156
    iget-wide v4, v3, Lcom/google/android/inputmethod/pinyin/ClipboardHistoryCompat$Entry;->id:J

    cmp-long v6, v4, p0

    if-eqz v6, :cond_1

    .line 154
    add-int/lit8 v2, v2, 0x1

    goto :goto_0

    .line 157
    :cond_1
    iget-object p0, v1, Lcom/google/android/inputmethod/pinyin/ClipboardHistoryCompat;->entries:Ljava/util/List;

    new-instance v4, Lcom/google/android/inputmethod/pinyin/ClipboardHistoryCompat$Entry;

    iget-wide v5, v3, Lcom/google/android/inputmethod/pinyin/ClipboardHistoryCompat$Entry;->id:J

    iget-object v7, v3, Lcom/google/android/inputmethod/pinyin/ClipboardHistoryCompat$Entry;->text:Ljava/lang/String;

    iget-wide v8, v3, Lcom/google/android/inputmethod/pinyin/ClipboardHistoryCompat$Entry;->time:J

    iget-boolean p1, v3, Lcom/google/android/inputmethod/pinyin/ClipboardHistoryCompat$Entry;->pinned:Z

    if-nez p1, :cond_2

    const/4 v0, 0x1

    const/4 v10, 0x1

    goto :goto_1

    :cond_2
    const/4 v10, 0x0

    :goto_1
    iget-boolean v11, v3, Lcom/google/android/inputmethod/pinyin/ClipboardHistoryCompat$Entry;->sensitive:Z

    invoke-direct/range {v4 .. v11}, Lcom/google/android/inputmethod/pinyin/ClipboardHistoryCompat$Entry;-><init>(JLjava/lang/String;JZZ)V

    invoke-interface {p0, v2, v4}, Ljava/util/List;->set(ILjava/lang/Object;)Ljava/lang/Object;

    .line 159
    invoke-direct {v1}, Lcom/google/android/inputmethod/pinyin/ClipboardHistoryCompat;->save()V

    .line 160
    monitor-exit v1

    return-void

    .line 162
    :cond_3
    monitor-exit v1

    .line 163
    return-void

    .line 162
    :catchall_0
    move-exception v0

    move-object p0, v0

    monitor-exit v1
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    goto :goto_3

    :goto_2
    throw p0

    :goto_3
    goto :goto_2
.end method
