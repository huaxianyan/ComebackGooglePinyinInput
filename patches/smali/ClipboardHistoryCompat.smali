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

.field private static final PREFERENCES:Ljava/lang/String; = "clipboard_history_preferences"

.field private static final TAG:Ljava/lang/String; = "ClipboardHistory"

.field private static volatile current:Lcom/google/android/inputmethod/pinyin/ClipboardHistoryCompat;


# instance fields
.field private volatile capacity:I

.field private final clipboardManager:Landroid/content/ClipboardManager;

.field private final context:Landroid/content/Context;

.field private volatile enabled:Z

.field private final entries:Ljava/util/List;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/List<",
            "Lcom/google/android/inputmethod/pinyin/ClipboardHistoryCompat$Entry;",
            ">;"
        }
    .end annotation
.end field

.field private lastId:J

.field private final listener:Landroid/content/ClipboardManager$OnPrimaryClipChangedListener;

.field private listening:Z

.field private final preferenceListener:Landroid/content/SharedPreferences$OnSharedPreferenceChangeListener;

.field private final preferences:Landroid/content/SharedPreferences;


# direct methods
.method private constructor <init>(Landroid/content/Context;)V
    .locals 2

    .line 105
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 41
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

    .line 106
    invoke-virtual {p1}, Landroid/content/Context;->getApplicationContext()Landroid/content/Context;

    move-result-object v0

    iput-object v0, p0, Lcom/google/android/inputmethod/pinyin/ClipboardHistoryCompat;->context:Landroid/content/Context;

    .line 107
    nop

    .line 108
    const-string v0, "clipboard"

    invoke-virtual {p1, v0}, Landroid/content/Context;->getSystemService(Ljava/lang/String;)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Landroid/content/ClipboardManager;

    iput-object v0, p0, Lcom/google/android/inputmethod/pinyin/ClipboardHistoryCompat;->clipboardManager:Landroid/content/ClipboardManager;

    .line 109
    const-string v0, "clipboard_history_preferences"

    const/4 v1, 0x0

    invoke-virtual {p1, v0, v1}, Landroid/content/Context;->getSharedPreferences(Ljava/lang/String;I)Landroid/content/SharedPreferences;

    move-result-object p1

    iput-object p1, p0, Lcom/google/android/inputmethod/pinyin/ClipboardHistoryCompat;->preferences:Landroid/content/SharedPreferences;

    .line 110
    iget-object p1, p0, Lcom/google/android/inputmethod/pinyin/ClipboardHistoryCompat;->preferences:Landroid/content/SharedPreferences;

    const-string v0, "enabled"

    const/4 v1, 0x1

    invoke-interface {p1, v0, v1}, Landroid/content/SharedPreferences;->getBoolean(Ljava/lang/String;Z)Z

    move-result p1

    iput-boolean p1, p0, Lcom/google/android/inputmethod/pinyin/ClipboardHistoryCompat;->enabled:Z

    .line 111
    iget-object p1, p0, Lcom/google/android/inputmethod/pinyin/ClipboardHistoryCompat;->preferences:Landroid/content/SharedPreferences;

    .line 112
    const-string v0, "capacity"

    const/16 v1, 0x32

    invoke-interface {p1, v0, v1}, Landroid/content/SharedPreferences;->getInt(Ljava/lang/String;I)I

    move-result p1

    .line 111
    invoke-static {p1}, Lcom/google/android/inputmethod/pinyin/ClipboardHistoryCompat;->normalizeCapacity(I)I

    move-result p1

    iput p1, p0, Lcom/google/android/inputmethod/pinyin/ClipboardHistoryCompat;->capacity:I

    .line 113
    iget-object p1, p0, Lcom/google/android/inputmethod/pinyin/ClipboardHistoryCompat;->preferences:Landroid/content/SharedPreferences;

    iget-object v0, p0, Lcom/google/android/inputmethod/pinyin/ClipboardHistoryCompat;->preferenceListener:Landroid/content/SharedPreferences$OnSharedPreferenceChangeListener;

    invoke-interface {p1, v0}, Landroid/content/SharedPreferences;->registerOnSharedPreferenceChangeListener(Landroid/content/SharedPreferences$OnSharedPreferenceChangeListener;)V

    .line 114
    invoke-direct {p0}, Lcom/google/android/inputmethod/pinyin/ClipboardHistoryCompat;->load()V

    .line 115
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

.method static synthetic access$500(Lcom/google/android/inputmethod/pinyin/ClipboardHistoryCompat;J)Z
    .locals 0

    .line 23
    invoke-direct {p0, p1, p2}, Lcom/google/android/inputmethod/pinyin/ClipboardHistoryCompat;->prune(J)Z

    move-result p0

    return p0
.end method

.method static synthetic access$600(Lcom/google/android/inputmethod/pinyin/ClipboardHistoryCompat;)Ljava/util/List;
    .locals 0

    .line 23
    iget-object p0, p0, Lcom/google/android/inputmethod/pinyin/ClipboardHistoryCompat;->entries:Ljava/util/List;

    return-object p0
.end method

.method private capture()V
    .locals 11

    .line 195
    iget-boolean v0, p0, Lcom/google/android/inputmethod/pinyin/ClipboardHistoryCompat;->enabled:Z

    if-eqz v0, :cond_a

    iget-object v0, p0, Lcom/google/android/inputmethod/pinyin/ClipboardHistoryCompat;->clipboardManager:Landroid/content/ClipboardManager;

    if-eqz v0, :cond_a

    iget-object v0, p0, Lcom/google/android/inputmethod/pinyin/ClipboardHistoryCompat;->clipboardManager:Landroid/content/ClipboardManager;

    invoke-virtual {v0}, Landroid/content/ClipboardManager;->hasPrimaryClip()Z

    move-result v0

    if-nez v0, :cond_0

    goto/16 :goto_2

    .line 196
    :cond_0
    iget-object v0, p0, Lcom/google/android/inputmethod/pinyin/ClipboardHistoryCompat;->clipboardManager:Landroid/content/ClipboardManager;

    invoke-virtual {v0}, Landroid/content/ClipboardManager;->getPrimaryClip()Landroid/content/ClipData;

    move-result-object v0

    .line 197
    if-eqz v0, :cond_9

    invoke-virtual {v0}, Landroid/content/ClipData;->getItemCount()I

    move-result v1

    if-nez v1, :cond_1

    goto/16 :goto_1

    .line 198
    :cond_1
    const/4 v1, 0x0

    invoke-virtual {v0, v1}, Landroid/content/ClipData;->getItemAt(I)Landroid/content/ClipData$Item;

    move-result-object v2

    invoke-virtual {v2}, Landroid/content/ClipData$Item;->getText()Ljava/lang/CharSequence;

    move-result-object v2

    .line 199
    if-nez v2, :cond_2

    return-void

    .line 200
    :cond_2
    invoke-interface {v2}, Ljava/lang/CharSequence;->toString()Ljava/lang/String;

    move-result-object v6

    .line 201
    invoke-virtual {v6}, Ljava/lang/String;->isEmpty()Z

    move-result v2

    if-eqz v2, :cond_3

    return-void

    .line 202
    :cond_3
    invoke-virtual {v0}, Landroid/content/ClipData;->getDescription()Landroid/content/ClipDescription;

    move-result-object v0

    invoke-static {v0}, Lcom/google/android/inputmethod/pinyin/SensitiveClipboardCompat;->isSourceSensitive(Landroid/content/ClipDescription;)Z

    move-result v10

    .line 203
    if-eqz v10, :cond_4

    .line 206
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

    .line 207
    return-void

    .line 209
    :cond_4
    invoke-static {}, Ljava/lang/System;->currentTimeMillis()J

    move-result-wide v7

    .line 210
    monitor-enter p0

    .line 211
    const/4 v0, 0x0

    :goto_0
    :try_start_0
    iget-object v2, p0, Lcom/google/android/inputmethod/pinyin/ClipboardHistoryCompat;->entries:Ljava/util/List;

    invoke-interface {v2}, Ljava/util/List;->size()I

    move-result v2

    if-ge v0, v2, :cond_7

    .line 212
    iget-object v2, p0, Lcom/google/android/inputmethod/pinyin/ClipboardHistoryCompat;->entries:Ljava/util/List;

    invoke-interface {v2, v0}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Lcom/google/android/inputmethod/pinyin/ClipboardHistoryCompat$Entry;

    .line 213
    iget-object v3, v2, Lcom/google/android/inputmethod/pinyin/ClipboardHistoryCompat$Entry;->text:Ljava/lang/String;

    invoke-virtual {v3, v6}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v3

    if-eqz v3, :cond_6

    .line 214
    iget-object v3, p0, Lcom/google/android/inputmethod/pinyin/ClipboardHistoryCompat;->entries:Ljava/util/List;

    invoke-interface {v3, v0}, Ljava/util/List;->remove(I)Ljava/lang/Object;

    .line 215
    iget-object v0, p0, Lcom/google/android/inputmethod/pinyin/ClipboardHistoryCompat;->entries:Ljava/util/List;

    new-instance v3, Lcom/google/android/inputmethod/pinyin/ClipboardHistoryCompat$Entry;

    iget-wide v4, v2, Lcom/google/android/inputmethod/pinyin/ClipboardHistoryCompat$Entry;->id:J

    iget-boolean v9, v2, Lcom/google/android/inputmethod/pinyin/ClipboardHistoryCompat$Entry;->pinned:Z

    invoke-direct/range {v3 .. v10}, Lcom/google/android/inputmethod/pinyin/ClipboardHistoryCompat$Entry;-><init>(JLjava/lang/String;JZZ)V

    invoke-interface {v0, v1, v3}, Ljava/util/List;->add(ILjava/lang/Object;)V

    .line 216
    invoke-direct {p0, v7, v8}, Lcom/google/android/inputmethod/pinyin/ClipboardHistoryCompat;->prune(J)Z

    move-result v0

    if-nez v0, :cond_5

    invoke-direct {p0}, Lcom/google/android/inputmethod/pinyin/ClipboardHistoryCompat;->save()V

    .line 217
    :cond_5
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

    .line 218
    invoke-interface {v2}, Ljava/util/List;->size()I

    move-result v2

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    .line 217
    invoke-static {v0, v1}, Landroid/util/Log;->i(Ljava/lang/String;Ljava/lang/String;)I

    .line 219
    monitor-exit p0

    return-void

    .line 211
    :cond_6
    add-int/lit8 v0, v0, 0x1

    goto :goto_0

    .line 222
    :cond_7
    iget-object v0, p0, Lcom/google/android/inputmethod/pinyin/ClipboardHistoryCompat;->entries:Ljava/util/List;

    new-instance v3, Lcom/google/android/inputmethod/pinyin/ClipboardHistoryCompat$Entry;

    invoke-direct {p0, v7, v8}, Lcom/google/android/inputmethod/pinyin/ClipboardHistoryCompat;->nextId(J)J

    move-result-wide v4

    const/4 v9, 0x0

    invoke-direct/range {v3 .. v10}, Lcom/google/android/inputmethod/pinyin/ClipboardHistoryCompat$Entry;-><init>(JLjava/lang/String;JZZ)V

    invoke-interface {v0, v1, v3}, Ljava/util/List;->add(ILjava/lang/Object;)V

    .line 223
    invoke-direct {p0, v7, v8}, Lcom/google/android/inputmethod/pinyin/ClipboardHistoryCompat;->prune(J)Z

    move-result v0

    if-nez v0, :cond_8

    invoke-direct {p0}, Lcom/google/android/inputmethod/pinyin/ClipboardHistoryCompat;->save()V

    .line 224
    :cond_8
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

    .line 225
    invoke-interface {v2}, Ljava/util/List;->size()I

    move-result v2

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    .line 224
    invoke-static {v0, v1}, Landroid/util/Log;->i(Ljava/lang/String;Ljava/lang/String;)I

    .line 226
    monitor-exit p0

    .line 227
    return-void

    .line 226
    :catchall_0
    move-exception v0

    monitor-exit p0
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    throw v0

    .line 197
    :cond_9
    :goto_1
    return-void

    .line 195
    :cond_a
    :goto_2
    return-void
.end method

.method public static clear()V
    .locals 2

    .line 186
    sget-object v0, Lcom/google/android/inputmethod/pinyin/ClipboardHistoryCompat;->current:Lcom/google/android/inputmethod/pinyin/ClipboardHistoryCompat;

    .line 187
    if-nez v0, :cond_0

    return-void

    .line 188
    :cond_0
    monitor-enter v0

    .line 189
    :try_start_0
    iget-object v1, v0, Lcom/google/android/inputmethod/pinyin/ClipboardHistoryCompat;->entries:Ljava/util/List;

    invoke-interface {v1}, Ljava/util/List;->clear()V

    .line 190
    invoke-direct {v0}, Lcom/google/android/inputmethod/pinyin/ClipboardHistoryCompat;->save()V

    .line 191
    monitor-exit v0

    .line 192
    return-void

    .line 191
    :catchall_0
    move-exception v1

    monitor-exit v0
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    throw v1
.end method

.method public static delete(J)V
    .locals 5

    .line 172
    sget-object v0, Lcom/google/android/inputmethod/pinyin/ClipboardHistoryCompat;->current:Lcom/google/android/inputmethod/pinyin/ClipboardHistoryCompat;

    .line 173
    if-nez v0, :cond_0

    return-void

    .line 174
    :cond_0
    monitor-enter v0

    .line 175
    const/4 v1, 0x0

    :goto_0
    :try_start_0
    iget-object v2, v0, Lcom/google/android/inputmethod/pinyin/ClipboardHistoryCompat;->entries:Ljava/util/List;

    invoke-interface {v2}, Ljava/util/List;->size()I

    move-result v2

    if-ge v1, v2, :cond_2

    .line 176
    iget-object v2, v0, Lcom/google/android/inputmethod/pinyin/ClipboardHistoryCompat;->entries:Ljava/util/List;

    invoke-interface {v2, v1}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Lcom/google/android/inputmethod/pinyin/ClipboardHistoryCompat$Entry;

    iget-wide v2, v2, Lcom/google/android/inputmethod/pinyin/ClipboardHistoryCompat$Entry;->id:J

    cmp-long v4, v2, p0

    if-nez v4, :cond_1

    .line 177
    iget-object p0, v0, Lcom/google/android/inputmethod/pinyin/ClipboardHistoryCompat;->entries:Ljava/util/List;

    invoke-interface {p0, v1}, Ljava/util/List;->remove(I)Ljava/lang/Object;

    .line 178
    invoke-direct {v0}, Lcom/google/android/inputmethod/pinyin/ClipboardHistoryCompat;->save()V

    .line 179
    monitor-exit v0

    return-void

    .line 175
    :cond_1
    add-int/lit8 v1, v1, 0x1

    goto :goto_0

    .line 182
    :cond_2
    monitor-exit v0

    .line 183
    return-void

    .line 182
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
    .locals 4

    .line 135
    if-nez p0, :cond_0

    return-void

    .line 136
    :cond_0
    const-class v0, Lcom/google/android/inputmethod/pinyin/ClipboardHistoryCompat;

    monitor-enter v0

    .line 137
    :try_start_0
    sget-object v1, Lcom/google/android/inputmethod/pinyin/ClipboardHistoryCompat;->current:Lcom/google/android/inputmethod/pinyin/ClipboardHistoryCompat;

    if-eqz v1, :cond_1

    monitor-exit v0

    return-void

    .line 138
    :cond_1
    new-instance v1, Lcom/google/android/inputmethod/pinyin/ClipboardHistoryCompat;

    invoke-direct {v1, p0}, Lcom/google/android/inputmethod/pinyin/ClipboardHistoryCompat;-><init>(Landroid/content/Context;)V

    .line 139
    invoke-direct {v1}, Lcom/google/android/inputmethod/pinyin/ClipboardHistoryCompat;->syncListener()V

    .line 140
    invoke-static {}, Ljava/lang/System;->currentTimeMillis()J

    move-result-wide v2

    invoke-direct {v1, v2, v3}, Lcom/google/android/inputmethod/pinyin/ClipboardHistoryCompat;->prune(J)Z

    .line 141
    sput-object v1, Lcom/google/android/inputmethod/pinyin/ClipboardHistoryCompat;->current:Lcom/google/android/inputmethod/pinyin/ClipboardHistoryCompat;

    .line 142
    const-string p0, "ClipboardHistory"

    new-instance v2, Ljava/lang/StringBuilder;

    invoke-direct {v2}, Ljava/lang/StringBuilder;-><init>()V

    const-string v3, "installed entries="

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v2

    iget-object v3, v1, Lcom/google/android/inputmethod/pinyin/ClipboardHistoryCompat;->entries:Ljava/util/List;

    invoke-interface {v3}, Ljava/util/List;->size()I

    move-result v3

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v2

    const-string v3, " enabled="

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v2

    iget-boolean v1, v1, Lcom/google/android/inputmethod/pinyin/ClipboardHistoryCompat;->enabled:Z

    invoke-virtual {v2, v1}, Ljava/lang/StringBuilder;->append(Z)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-static {p0, v1}, Landroid/util/Log;->i(Ljava/lang/String;Ljava/lang/String;)I

    .line 144
    monitor-exit v0

    .line 145
    return-void

    .line 144
    :catchall_0
    move-exception p0

    monitor-exit v0
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    throw p0
.end method

.method private load()V
    .locals 12

    .line 260
    iget-object v0, p0, Lcom/google/android/inputmethod/pinyin/ClipboardHistoryCompat;->preferences:Landroid/content/SharedPreferences;

    const-string v1, "entries"

    const-string v2, ""

    invoke-interface {v0, v1, v2}, Landroid/content/SharedPreferences;->getString(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    .line 261
    invoke-virtual {v0}, Ljava/lang/String;->isEmpty()Z

    move-result v1

    if-eqz v1, :cond_0

    return-void

    .line 263
    :cond_0
    :try_start_0
    new-instance v1, Lorg/json/JSONArray;

    invoke-direct {v1, v0}, Lorg/json/JSONArray;-><init>(Ljava/lang/String;)V

    .line 264
    const/4 v0, 0x0

    :goto_0
    invoke-virtual {v1}, Lorg/json/JSONArray;->length()I

    move-result v2

    if-ge v0, v2, :cond_4

    .line 265
    invoke-virtual {v1, v0}, Lorg/json/JSONArray;->optJSONObject(I)Lorg/json/JSONObject;

    move-result-object v2

    .line 266
    if-nez v2, :cond_1

    goto :goto_1

    .line 267
    :cond_1
    const-string v3, "text"

    invoke-virtual {v2, v3}, Lorg/json/JSONObject;->optString(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v7

    .line 268
    invoke-virtual {v7}, Ljava/lang/String;->isEmpty()Z

    move-result v3

    if-nez v3, :cond_3

    const-string v3, "null"

    invoke-virtual {v3, v7}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v3

    if-eqz v3, :cond_2

    goto :goto_1

    .line 269
    :cond_2
    const-string v3, "id"

    invoke-virtual {v2, v3}, Lorg/json/JSONObject;->optLong(Ljava/lang/String;)J

    move-result-wide v5

    .line 270
    iget-object v3, p0, Lcom/google/android/inputmethod/pinyin/ClipboardHistoryCompat;->entries:Ljava/util/List;

    new-instance v4, Lcom/google/android/inputmethod/pinyin/ClipboardHistoryCompat$Entry;

    const-string v8, "time"

    .line 273
    invoke-virtual {v2, v8}, Lorg/json/JSONObject;->optLong(Ljava/lang/String;)J

    move-result-wide v8

    const-string v10, "pinned"

    .line 274
    invoke-virtual {v2, v10}, Lorg/json/JSONObject;->optBoolean(Ljava/lang/String;)Z

    move-result v10

    const-string v11, "sensitive"

    .line 275
    invoke-virtual {v2, v11}, Lorg/json/JSONObject;->optBoolean(Ljava/lang/String;)Z

    move-result v11

    invoke-direct/range {v4 .. v11}, Lcom/google/android/inputmethod/pinyin/ClipboardHistoryCompat$Entry;-><init>(JLjava/lang/String;JZZ)V

    .line 270
    invoke-interface {v3, v4}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    .line 276
    iget-wide v2, p0, Lcom/google/android/inputmethod/pinyin/ClipboardHistoryCompat;->lastId:J

    cmp-long v4, v5, v2

    if-lez v4, :cond_3

    iput-wide v5, p0, Lcom/google/android/inputmethod/pinyin/ClipboardHistoryCompat;->lastId:J
    :try_end_0
    .catch Ljava/lang/Exception; {:try_start_0 .. :try_end_0} :catch_0

    .line 264
    :cond_3
    :goto_1
    add-int/lit8 v0, v0, 0x1

    goto :goto_0

    .line 280
    :cond_4
    goto :goto_2

    .line 278
    :catch_0
    move-exception v0

    .line 279
    iget-object v0, p0, Lcom/google/android/inputmethod/pinyin/ClipboardHistoryCompat;->entries:Ljava/util/List;

    invoke-interface {v0}, Ljava/util/List;->clear()V

    .line 281
    :goto_2
    return-void
.end method

.method private nextId(J)J
    .locals 4

    .line 230
    iget-wide v0, p0, Lcom/google/android/inputmethod/pinyin/ClipboardHistoryCompat;->lastId:J

    const-wide/16 v2, 0x1

    add-long/2addr v0, v2

    invoke-static {p1, p2, v0, v1}, Ljava/lang/Math;->max(JJ)J

    move-result-wide p1

    iput-wide p1, p0, Lcom/google/android/inputmethod/pinyin/ClipboardHistoryCompat;->lastId:J

    .line 231
    iget-wide p1, p0, Lcom/google/android/inputmethod/pinyin/ClipboardHistoryCompat;->lastId:J

    return-wide p1
.end method

.method private static normalizeCapacity(I)I
    .locals 2

    .line 118
    const/16 v0, 0x14

    if-eq p0, v0, :cond_1

    const/16 v0, 0x32

    if-eq p0, v0, :cond_1

    const/16 v1, 0x64

    if-eq p0, v1, :cond_1

    const/16 v1, 0xc8

    if-ne p0, v1, :cond_0

    goto :goto_0

    .line 119
    :cond_0
    return v0

    .line 118
    :cond_1
    :goto_0
    return p0
.end method

.method private prune(J)Z
    .locals 8

    .line 235
    iget-object v0, p0, Lcom/google/android/inputmethod/pinyin/ClipboardHistoryCompat;->preferences:Landroid/content/SharedPreferences;

    const-string v1, "retention_ms"

    const-wide/32 v2, 0x36ee80

    invoke-interface {v0, v1, v2, v3}, Landroid/content/SharedPreferences;->getLong(Ljava/lang/String;J)J

    move-result-wide v0

    .line 236
    nop

    .line 237
    const-wide/16 v2, 0x0

    const/4 v4, 0x1

    const/4 v5, 0x0

    cmp-long v6, v0, v2

    if-lez v6, :cond_1

    .line 238
    iget-object v2, p0, Lcom/google/android/inputmethod/pinyin/ClipboardHistoryCompat;->entries:Ljava/util/List;

    invoke-interface {v2}, Ljava/util/List;->size()I

    move-result v2

    sub-int/2addr v2, v4

    :goto_0
    if-ltz v2, :cond_1

    .line 239
    iget-object v3, p0, Lcom/google/android/inputmethod/pinyin/ClipboardHistoryCompat;->entries:Ljava/util/List;

    invoke-interface {v3, v2}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object v3

    check-cast v3, Lcom/google/android/inputmethod/pinyin/ClipboardHistoryCompat$Entry;

    .line 240
    iget-boolean v6, v3, Lcom/google/android/inputmethod/pinyin/ClipboardHistoryCompat$Entry;->pinned:Z

    if-nez v6, :cond_0

    iget-wide v6, v3, Lcom/google/android/inputmethod/pinyin/ClipboardHistoryCompat$Entry;->time:J

    sub-long v6, p1, v6

    cmp-long v3, v6, v0

    if-lez v3, :cond_0

    .line 241
    iget-object v3, p0, Lcom/google/android/inputmethod/pinyin/ClipboardHistoryCompat;->entries:Ljava/util/List;

    invoke-interface {v3, v2}, Ljava/util/List;->remove(I)Ljava/lang/Object;

    .line 242
    const/4 v5, 0x1

    .line 238
    :cond_0
    add-int/lit8 v2, v2, -0x1

    goto :goto_0

    .line 246
    :cond_1
    iget-object p1, p0, Lcom/google/android/inputmethod/pinyin/ClipboardHistoryCompat;->entries:Ljava/util/List;

    invoke-interface {p1}, Ljava/util/List;->size()I

    move-result p1

    iget p2, p0, Lcom/google/android/inputmethod/pinyin/ClipboardHistoryCompat;->capacity:I

    if-le p1, p2, :cond_3

    .line 247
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

    .line 249
    iget-object p2, p0, Lcom/google/android/inputmethod/pinyin/ClipboardHistoryCompat;->entries:Ljava/util/List;

    invoke-interface {p2, p1}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object p2

    check-cast p2, Lcom/google/android/inputmethod/pinyin/ClipboardHistoryCompat$Entry;

    iget-boolean p2, p2, Lcom/google/android/inputmethod/pinyin/ClipboardHistoryCompat$Entry;->pinned:Z

    if-nez p2, :cond_2

    .line 250
    iget-object p2, p0, Lcom/google/android/inputmethod/pinyin/ClipboardHistoryCompat;->entries:Ljava/util/List;

    invoke-interface {p2, p1}, Ljava/util/List;->remove(I)Ljava/lang/Object;

    .line 251
    const/4 v5, 0x1

    .line 248
    :cond_2
    add-int/lit8 p1, p1, -0x1

    goto :goto_1

    .line 255
    :cond_3
    if-eqz v5, :cond_4

    invoke-direct {p0}, Lcom/google/android/inputmethod/pinyin/ClipboardHistoryCompat;->save()V

    .line 256
    :cond_4
    return v5
.end method

.method private save()V
    .locals 7

    .line 285
    :try_start_0
    new-instance v0, Lorg/json/JSONArray;

    invoke-direct {v0}, Lorg/json/JSONArray;-><init>()V

    .line 286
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

    .line 287
    new-instance v3, Lorg/json/JSONObject;

    invoke-direct {v3}, Lorg/json/JSONObject;-><init>()V

    .line 288
    const-string v4, "id"

    iget-wide v5, v2, Lcom/google/android/inputmethod/pinyin/ClipboardHistoryCompat$Entry;->id:J

    invoke-virtual {v3, v4, v5, v6}, Lorg/json/JSONObject;->put(Ljava/lang/String;J)Lorg/json/JSONObject;

    .line 289
    const-string v4, "text"

    iget-object v5, v2, Lcom/google/android/inputmethod/pinyin/ClipboardHistoryCompat$Entry;->text:Ljava/lang/String;

    invoke-virtual {v3, v4, v5}, Lorg/json/JSONObject;->put(Ljava/lang/String;Ljava/lang/Object;)Lorg/json/JSONObject;

    .line 290
    const-string v4, "time"

    iget-wide v5, v2, Lcom/google/android/inputmethod/pinyin/ClipboardHistoryCompat$Entry;->time:J

    invoke-virtual {v3, v4, v5, v6}, Lorg/json/JSONObject;->put(Ljava/lang/String;J)Lorg/json/JSONObject;

    .line 291
    const-string v4, "pinned"

    iget-boolean v5, v2, Lcom/google/android/inputmethod/pinyin/ClipboardHistoryCompat$Entry;->pinned:Z

    invoke-virtual {v3, v4, v5}, Lorg/json/JSONObject;->put(Ljava/lang/String;Z)Lorg/json/JSONObject;

    .line 292
    const-string v4, "sensitive"

    iget-boolean v2, v2, Lcom/google/android/inputmethod/pinyin/ClipboardHistoryCompat$Entry;->sensitive:Z

    invoke-virtual {v3, v4, v2}, Lorg/json/JSONObject;->put(Ljava/lang/String;Z)Lorg/json/JSONObject;

    .line 293
    invoke-virtual {v0, v3}, Lorg/json/JSONArray;->put(Ljava/lang/Object;)Lorg/json/JSONArray;

    .line 294
    goto :goto_0

    .line 295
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

    .line 298
    goto :goto_1

    .line 296
    :catch_0
    move-exception v0

    .line 299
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

    .line 148
    sget-object v0, Lcom/google/android/inputmethod/pinyin/ClipboardHistoryCompat;->current:Lcom/google/android/inputmethod/pinyin/ClipboardHistoryCompat;

    .line 149
    if-nez v0, :cond_0

    new-instance v0, Ljava/util/ArrayList;

    invoke-direct {v0}, Ljava/util/ArrayList;-><init>()V

    return-object v0

    .line 150
    :cond_0
    monitor-enter v0

    .line 151
    :try_start_0
    invoke-static {}, Ljava/lang/System;->currentTimeMillis()J

    move-result-wide v1

    invoke-direct {v0, v1, v2}, Lcom/google/android/inputmethod/pinyin/ClipboardHistoryCompat;->prune(J)Z

    .line 152
    new-instance v1, Ljava/util/ArrayList;

    iget-object v2, v0, Lcom/google/android/inputmethod/pinyin/ClipboardHistoryCompat;->entries:Ljava/util/List;

    invoke-direct {v1, v2}, Ljava/util/ArrayList;-><init>(Ljava/util/Collection;)V

    monitor-exit v0

    return-object v1

    .line 153
    :catchall_0
    move-exception v1

    monitor-exit v0
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    throw v1
.end method

.method private syncListener()V
    .locals 2

    .line 123
    iget-object v0, p0, Lcom/google/android/inputmethod/pinyin/ClipboardHistoryCompat;->clipboardManager:Landroid/content/ClipboardManager;

    if-nez v0, :cond_0

    return-void

    .line 124
    :cond_0
    iget-boolean v0, p0, Lcom/google/android/inputmethod/pinyin/ClipboardHistoryCompat;->enabled:Z

    if-eqz v0, :cond_1

    iget-boolean v0, p0, Lcom/google/android/inputmethod/pinyin/ClipboardHistoryCompat;->listening:Z

    if-nez v0, :cond_1

    .line 125
    iget-object v0, p0, Lcom/google/android/inputmethod/pinyin/ClipboardHistoryCompat;->clipboardManager:Landroid/content/ClipboardManager;

    iget-object v1, p0, Lcom/google/android/inputmethod/pinyin/ClipboardHistoryCompat;->listener:Landroid/content/ClipboardManager$OnPrimaryClipChangedListener;

    invoke-virtual {v0, v1}, Landroid/content/ClipboardManager;->addPrimaryClipChangedListener(Landroid/content/ClipboardManager$OnPrimaryClipChangedListener;)V

    .line 126
    const/4 v0, 0x1

    iput-boolean v0, p0, Lcom/google/android/inputmethod/pinyin/ClipboardHistoryCompat;->listening:Z

    goto :goto_0

    .line 127
    :cond_1
    iget-boolean v0, p0, Lcom/google/android/inputmethod/pinyin/ClipboardHistoryCompat;->enabled:Z

    if-nez v0, :cond_2

    iget-boolean v0, p0, Lcom/google/android/inputmethod/pinyin/ClipboardHistoryCompat;->listening:Z

    if-eqz v0, :cond_2

    .line 128
    iget-object v0, p0, Lcom/google/android/inputmethod/pinyin/ClipboardHistoryCompat;->clipboardManager:Landroid/content/ClipboardManager;

    iget-object v1, p0, Lcom/google/android/inputmethod/pinyin/ClipboardHistoryCompat;->listener:Landroid/content/ClipboardManager$OnPrimaryClipChangedListener;

    invoke-virtual {v0, v1}, Landroid/content/ClipboardManager;->removePrimaryClipChangedListener(Landroid/content/ClipboardManager$OnPrimaryClipChangedListener;)V

    .line 129
    const/4 v0, 0x0

    iput-boolean v0, p0, Lcom/google/android/inputmethod/pinyin/ClipboardHistoryCompat;->listening:Z

    .line 131
    :cond_2
    :goto_0
    return-void
.end method

.method public static togglePin(J)V
    .locals 12

    .line 157
    sget-object v1, Lcom/google/android/inputmethod/pinyin/ClipboardHistoryCompat;->current:Lcom/google/android/inputmethod/pinyin/ClipboardHistoryCompat;

    .line 158
    if-nez v1, :cond_0

    return-void

    .line 159
    :cond_0
    monitor-enter v1

    .line 160
    const/4 v0, 0x0

    const/4 v2, 0x0

    :goto_0
    :try_start_0
    iget-object v3, v1, Lcom/google/android/inputmethod/pinyin/ClipboardHistoryCompat;->entries:Ljava/util/List;

    invoke-interface {v3}, Ljava/util/List;->size()I

    move-result v3

    if-ge v2, v3, :cond_4

    .line 161
    iget-object v3, v1, Lcom/google/android/inputmethod/pinyin/ClipboardHistoryCompat;->entries:Ljava/util/List;

    invoke-interface {v3, v2}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object v3

    check-cast v3, Lcom/google/android/inputmethod/pinyin/ClipboardHistoryCompat$Entry;

    .line 162
    iget-wide v4, v3, Lcom/google/android/inputmethod/pinyin/ClipboardHistoryCompat$Entry;->id:J

    cmp-long v6, v4, p0

    if-eqz v6, :cond_1

    .line 160
    add-int/lit8 v2, v2, 0x1

    goto :goto_0

    .line 163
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

    .line 165
    invoke-static {}, Ljava/lang/System;->currentTimeMillis()J

    move-result-wide p0

    invoke-direct {v1, p0, p1}, Lcom/google/android/inputmethod/pinyin/ClipboardHistoryCompat;->prune(J)Z

    move-result p0

    if-nez p0, :cond_3

    invoke-direct {v1}, Lcom/google/android/inputmethod/pinyin/ClipboardHistoryCompat;->save()V

    .line 166
    :cond_3
    monitor-exit v1

    return-void

    .line 168
    :cond_4
    monitor-exit v1

    .line 169
    return-void

    .line 168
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
