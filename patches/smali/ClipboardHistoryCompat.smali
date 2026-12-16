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

.field private static final MAX_TEXT_LENGTH:I = 0x1000

.field private static final MAX_TOTAL_TEXT_LENGTH:I = 0x10000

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

    .line 107
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 43
    new-instance v0, Ljava/util/ArrayList;

    invoke-direct {v0}, Ljava/util/ArrayList;-><init>()V

    iput-object v0, p0, Lcom/google/android/inputmethod/pinyin/ClipboardHistoryCompat;->entries:Ljava/util/List;

    .line 48
    new-instance v0, Lcom/google/android/inputmethod/pinyin/ClipboardHistoryCompat$1;

    invoke-direct {v0, p0}, Lcom/google/android/inputmethod/pinyin/ClipboardHistoryCompat$1;-><init>(Lcom/google/android/inputmethod/pinyin/ClipboardHistoryCompat;)V

    iput-object v0, p0, Lcom/google/android/inputmethod/pinyin/ClipboardHistoryCompat;->listener:Landroid/content/ClipboardManager$OnPrimaryClipChangedListener;

    .line 72
    new-instance v0, Lcom/google/android/inputmethod/pinyin/ClipboardHistoryCompat$2;

    invoke-direct {v0, p0}, Lcom/google/android/inputmethod/pinyin/ClipboardHistoryCompat$2;-><init>(Lcom/google/android/inputmethod/pinyin/ClipboardHistoryCompat;)V

    iput-object v0, p0, Lcom/google/android/inputmethod/pinyin/ClipboardHistoryCompat;->preferenceListener:Landroid/content/SharedPreferences$OnSharedPreferenceChangeListener;

    .line 108
    invoke-virtual {p1}, Landroid/content/Context;->getApplicationContext()Landroid/content/Context;

    move-result-object v0

    iput-object v0, p0, Lcom/google/android/inputmethod/pinyin/ClipboardHistoryCompat;->context:Landroid/content/Context;

    .line 109
    nop

    .line 110
    const-string v0, "clipboard"

    invoke-virtual {p1, v0}, Landroid/content/Context;->getSystemService(Ljava/lang/String;)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Landroid/content/ClipboardManager;

    iput-object v0, p0, Lcom/google/android/inputmethod/pinyin/ClipboardHistoryCompat;->clipboardManager:Landroid/content/ClipboardManager;

    .line 111
    const-string v0, "clipboard_history_preferences"

    const/4 v1, 0x0

    invoke-virtual {p1, v0, v1}, Landroid/content/Context;->getSharedPreferences(Ljava/lang/String;I)Landroid/content/SharedPreferences;

    move-result-object p1

    iput-object p1, p0, Lcom/google/android/inputmethod/pinyin/ClipboardHistoryCompat;->preferences:Landroid/content/SharedPreferences;

    .line 112
    iget-object p1, p0, Lcom/google/android/inputmethod/pinyin/ClipboardHistoryCompat;->preferences:Landroid/content/SharedPreferences;

    const-string v0, "enabled"

    const/4 v1, 0x1

    invoke-interface {p1, v0, v1}, Landroid/content/SharedPreferences;->getBoolean(Ljava/lang/String;Z)Z

    move-result p1

    iput-boolean p1, p0, Lcom/google/android/inputmethod/pinyin/ClipboardHistoryCompat;->enabled:Z

    .line 113
    iget-object p1, p0, Lcom/google/android/inputmethod/pinyin/ClipboardHistoryCompat;->preferences:Landroid/content/SharedPreferences;

    .line 114
    const-string v0, "capacity"

    const/16 v1, 0x32

    invoke-interface {p1, v0, v1}, Landroid/content/SharedPreferences;->getInt(Ljava/lang/String;I)I

    move-result p1

    .line 113
    invoke-static {p1}, Lcom/google/android/inputmethod/pinyin/ClipboardHistoryCompat;->normalizeCapacity(I)I

    move-result p1

    iput p1, p0, Lcom/google/android/inputmethod/pinyin/ClipboardHistoryCompat;->capacity:I

    .line 115
    iget-object p1, p0, Lcom/google/android/inputmethod/pinyin/ClipboardHistoryCompat;->preferences:Landroid/content/SharedPreferences;

    iget-object v0, p0, Lcom/google/android/inputmethod/pinyin/ClipboardHistoryCompat;->preferenceListener:Landroid/content/SharedPreferences$OnSharedPreferenceChangeListener;

    invoke-interface {p1, v0}, Landroid/content/SharedPreferences;->registerOnSharedPreferenceChangeListener(Landroid/content/SharedPreferences$OnSharedPreferenceChangeListener;)V

    .line 116
    invoke-direct {p0}, Lcom/google/android/inputmethod/pinyin/ClipboardHistoryCompat;->load()V

    .line 117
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

    .line 205
    iget-boolean v0, p0, Lcom/google/android/inputmethod/pinyin/ClipboardHistoryCompat;->enabled:Z

    if-eqz v0, :cond_b

    iget-object v0, p0, Lcom/google/android/inputmethod/pinyin/ClipboardHistoryCompat;->clipboardManager:Landroid/content/ClipboardManager;

    if-eqz v0, :cond_b

    iget-object v0, p0, Lcom/google/android/inputmethod/pinyin/ClipboardHistoryCompat;->clipboardManager:Landroid/content/ClipboardManager;

    invoke-virtual {v0}, Landroid/content/ClipboardManager;->hasPrimaryClip()Z

    move-result v0

    if-nez v0, :cond_0

    goto/16 :goto_2

    .line 206
    :cond_0
    iget-object v0, p0, Lcom/google/android/inputmethod/pinyin/ClipboardHistoryCompat;->clipboardManager:Landroid/content/ClipboardManager;

    invoke-virtual {v0}, Landroid/content/ClipboardManager;->getPrimaryClip()Landroid/content/ClipData;

    move-result-object v0

    .line 207
    if-eqz v0, :cond_a

    invoke-virtual {v0}, Landroid/content/ClipData;->getItemCount()I

    move-result v1

    if-nez v1, :cond_1

    goto/16 :goto_1

    .line 208
    :cond_1
    const/4 v1, 0x0

    invoke-virtual {v0, v1}, Landroid/content/ClipData;->getItemAt(I)Landroid/content/ClipData$Item;

    move-result-object v2

    invoke-virtual {v2}, Landroid/content/ClipData$Item;->getText()Ljava/lang/CharSequence;

    move-result-object v2

    .line 209
    if-nez v2, :cond_2

    return-void

    .line 210
    :cond_2
    invoke-interface {v2}, Ljava/lang/CharSequence;->toString()Ljava/lang/String;

    move-result-object v2

    .line 211
    invoke-virtual {v2}, Ljava/lang/String;->isEmpty()Z

    move-result v3

    if-eqz v3, :cond_3

    return-void

    .line 212
    :cond_3
    invoke-virtual {v0}, Landroid/content/ClipData;->getDescription()Landroid/content/ClipDescription;

    move-result-object v0

    invoke-static {v0}, Lcom/google/android/inputmethod/pinyin/SensitiveClipboardCompat;->isSourceSensitive(Landroid/content/ClipDescription;)Z

    move-result v10

    .line 213
    if-eqz v10, :cond_4

    .line 216
    const-string v0, "ClipboardHistory"

    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    const-string v3, "capture skip sensitive length="

    invoke-virtual {v1, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v2}, Ljava/lang/String;->length()I

    move-result v2

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-static {v0, v1}, Landroid/util/Log;->i(Ljava/lang/String;Ljava/lang/String;)I

    .line 217
    return-void

    .line 219
    :cond_4
    invoke-virtual {v2}, Ljava/lang/String;->length()I

    move-result v0

    const/16 v3, 0x1000

    if-le v0, v3, :cond_5

    invoke-virtual {v2, v1, v3}, Ljava/lang/String;->substring(II)Ljava/lang/String;

    move-result-object v2

    :cond_5
    move-object v6, v2

    .line 220
    invoke-static {}, Ljava/lang/System;->currentTimeMillis()J

    move-result-wide v7

    .line 221
    monitor-enter p0

    .line 222
    const/4 v0, 0x0

    :goto_0
    :try_start_0
    iget-object v2, p0, Lcom/google/android/inputmethod/pinyin/ClipboardHistoryCompat;->entries:Ljava/util/List;

    invoke-interface {v2}, Ljava/util/List;->size()I

    move-result v2

    if-ge v0, v2, :cond_8

    .line 223
    iget-object v2, p0, Lcom/google/android/inputmethod/pinyin/ClipboardHistoryCompat;->entries:Ljava/util/List;

    invoke-interface {v2, v0}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Lcom/google/android/inputmethod/pinyin/ClipboardHistoryCompat$Entry;

    .line 224
    iget-object v3, v2, Lcom/google/android/inputmethod/pinyin/ClipboardHistoryCompat$Entry;->text:Ljava/lang/String;

    invoke-virtual {v3, v6}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v3

    if-eqz v3, :cond_7

    .line 225
    iget-object v3, p0, Lcom/google/android/inputmethod/pinyin/ClipboardHistoryCompat;->entries:Ljava/util/List;

    invoke-interface {v3, v0}, Ljava/util/List;->remove(I)Ljava/lang/Object;

    .line 226
    iget-object v0, p0, Lcom/google/android/inputmethod/pinyin/ClipboardHistoryCompat;->entries:Ljava/util/List;

    new-instance v3, Lcom/google/android/inputmethod/pinyin/ClipboardHistoryCompat$Entry;

    iget-wide v4, v2, Lcom/google/android/inputmethod/pinyin/ClipboardHistoryCompat$Entry;->id:J

    iget-boolean v9, v2, Lcom/google/android/inputmethod/pinyin/ClipboardHistoryCompat$Entry;->pinned:Z

    invoke-direct/range {v3 .. v10}, Lcom/google/android/inputmethod/pinyin/ClipboardHistoryCompat$Entry;-><init>(JLjava/lang/String;JZZ)V

    invoke-interface {v0, v1, v3}, Ljava/util/List;->add(ILjava/lang/Object;)V

    .line 227
    invoke-direct {p0, v7, v8}, Lcom/google/android/inputmethod/pinyin/ClipboardHistoryCompat;->prune(J)Z

    move-result v0

    if-nez v0, :cond_6

    invoke-direct {p0}, Lcom/google/android/inputmethod/pinyin/ClipboardHistoryCompat;->save()V

    .line 228
    :cond_6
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

    .line 229
    invoke-interface {v2}, Ljava/util/List;->size()I

    move-result v2

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    .line 228
    invoke-static {v0, v1}, Landroid/util/Log;->i(Ljava/lang/String;Ljava/lang/String;)I

    .line 230
    monitor-exit p0

    return-void

    .line 222
    :cond_7
    add-int/lit8 v0, v0, 0x1

    goto :goto_0

    .line 233
    :cond_8
    iget-object v0, p0, Lcom/google/android/inputmethod/pinyin/ClipboardHistoryCompat;->entries:Ljava/util/List;

    new-instance v3, Lcom/google/android/inputmethod/pinyin/ClipboardHistoryCompat$Entry;

    invoke-direct {p0, v7, v8}, Lcom/google/android/inputmethod/pinyin/ClipboardHistoryCompat;->nextId(J)J

    move-result-wide v4

    const/4 v9, 0x0

    invoke-direct/range {v3 .. v10}, Lcom/google/android/inputmethod/pinyin/ClipboardHistoryCompat$Entry;-><init>(JLjava/lang/String;JZZ)V

    invoke-interface {v0, v1, v3}, Ljava/util/List;->add(ILjava/lang/Object;)V

    .line 234
    invoke-direct {p0, v7, v8}, Lcom/google/android/inputmethod/pinyin/ClipboardHistoryCompat;->prune(J)Z

    move-result v0

    if-nez v0, :cond_9

    invoke-direct {p0}, Lcom/google/android/inputmethod/pinyin/ClipboardHistoryCompat;->save()V

    .line 235
    :cond_9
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

    .line 236
    invoke-interface {v2}, Ljava/util/List;->size()I

    move-result v2

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    .line 235
    invoke-static {v0, v1}, Landroid/util/Log;->i(Ljava/lang/String;Ljava/lang/String;)I

    .line 237
    monitor-exit p0

    .line 238
    return-void

    .line 237
    :catchall_0
    move-exception v0

    monitor-exit p0
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    throw v0

    .line 207
    :cond_a
    :goto_1
    return-void

    .line 205
    :cond_b
    :goto_2
    return-void
.end method

.method public static clear()V
    .locals 2

    .line 196
    sget-object v0, Lcom/google/android/inputmethod/pinyin/ClipboardHistoryCompat;->current:Lcom/google/android/inputmethod/pinyin/ClipboardHistoryCompat;

    .line 197
    if-nez v0, :cond_0

    return-void

    .line 198
    :cond_0
    monitor-enter v0

    .line 199
    :try_start_0
    iget-object v1, v0, Lcom/google/android/inputmethod/pinyin/ClipboardHistoryCompat;->entries:Ljava/util/List;

    invoke-interface {v1}, Ljava/util/List;->clear()V

    .line 200
    invoke-direct {v0}, Lcom/google/android/inputmethod/pinyin/ClipboardHistoryCompat;->save()V

    .line 201
    monitor-exit v0

    .line 202
    return-void

    .line 201
    :catchall_0
    move-exception v1

    monitor-exit v0
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    throw v1
.end method

.method public static delete(J)V
    .locals 5

    .line 182
    sget-object v0, Lcom/google/android/inputmethod/pinyin/ClipboardHistoryCompat;->current:Lcom/google/android/inputmethod/pinyin/ClipboardHistoryCompat;

    .line 183
    if-nez v0, :cond_0

    return-void

    .line 184
    :cond_0
    monitor-enter v0

    .line 185
    const/4 v1, 0x0

    :goto_0
    :try_start_0
    iget-object v2, v0, Lcom/google/android/inputmethod/pinyin/ClipboardHistoryCompat;->entries:Ljava/util/List;

    invoke-interface {v2}, Ljava/util/List;->size()I

    move-result v2

    if-ge v1, v2, :cond_2

    .line 186
    iget-object v2, v0, Lcom/google/android/inputmethod/pinyin/ClipboardHistoryCompat;->entries:Ljava/util/List;

    invoke-interface {v2, v1}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Lcom/google/android/inputmethod/pinyin/ClipboardHistoryCompat$Entry;

    iget-wide v2, v2, Lcom/google/android/inputmethod/pinyin/ClipboardHistoryCompat$Entry;->id:J

    cmp-long v4, v2, p0

    if-nez v4, :cond_1

    .line 187
    iget-object p0, v0, Lcom/google/android/inputmethod/pinyin/ClipboardHistoryCompat;->entries:Ljava/util/List;

    invoke-interface {p0, v1}, Ljava/util/List;->remove(I)Ljava/lang/Object;

    .line 188
    invoke-direct {v0}, Lcom/google/android/inputmethod/pinyin/ClipboardHistoryCompat;->save()V

    .line 189
    monitor-exit v0

    return-void

    .line 185
    :cond_1
    add-int/lit8 v1, v1, 0x1

    goto :goto_0

    .line 192
    :cond_2
    monitor-exit v0

    .line 193
    return-void

    .line 192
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

    .line 145
    if-nez p0, :cond_0

    return-void

    .line 146
    :cond_0
    const-class v0, Lcom/google/android/inputmethod/pinyin/ClipboardHistoryCompat;

    monitor-enter v0

    .line 147
    :try_start_0
    sget-object v1, Lcom/google/android/inputmethod/pinyin/ClipboardHistoryCompat;->current:Lcom/google/android/inputmethod/pinyin/ClipboardHistoryCompat;

    if-eqz v1, :cond_1

    monitor-exit v0

    return-void

    .line 148
    :cond_1
    new-instance v1, Lcom/google/android/inputmethod/pinyin/ClipboardHistoryCompat;

    invoke-direct {v1, p0}, Lcom/google/android/inputmethod/pinyin/ClipboardHistoryCompat;-><init>(Landroid/content/Context;)V

    .line 149
    invoke-direct {v1}, Lcom/google/android/inputmethod/pinyin/ClipboardHistoryCompat;->syncListener()V

    .line 150
    invoke-static {}, Ljava/lang/System;->currentTimeMillis()J

    move-result-wide v2

    invoke-direct {v1, v2, v3}, Lcom/google/android/inputmethod/pinyin/ClipboardHistoryCompat;->prune(J)Z

    .line 151
    sput-object v1, Lcom/google/android/inputmethod/pinyin/ClipboardHistoryCompat;->current:Lcom/google/android/inputmethod/pinyin/ClipboardHistoryCompat;

    .line 152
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

    .line 154
    monitor-exit v0

    .line 155
    return-void

    .line 154
    :catchall_0
    move-exception p0

    monitor-exit v0
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    throw p0
.end method

.method private load()V
    .locals 12

    .line 292
    iget-object v0, p0, Lcom/google/android/inputmethod/pinyin/ClipboardHistoryCompat;->preferences:Landroid/content/SharedPreferences;

    const-string v1, "entries"

    const-string v2, ""

    invoke-interface {v0, v1, v2}, Landroid/content/SharedPreferences;->getString(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    .line 293
    invoke-virtual {v0}, Ljava/lang/String;->isEmpty()Z

    move-result v1

    if-eqz v1, :cond_0

    return-void

    .line 295
    :cond_0
    :try_start_0
    new-instance v1, Lorg/json/JSONArray;

    invoke-direct {v1, v0}, Lorg/json/JSONArray;-><init>(Ljava/lang/String;)V

    .line 296
    const/4 v0, 0x0

    :goto_0
    invoke-virtual {v1}, Lorg/json/JSONArray;->length()I

    move-result v2

    if-ge v0, v2, :cond_4

    .line 297
    invoke-virtual {v1, v0}, Lorg/json/JSONArray;->optJSONObject(I)Lorg/json/JSONObject;

    move-result-object v2

    .line 298
    if-nez v2, :cond_1

    goto :goto_1

    .line 299
    :cond_1
    const-string v3, "text"

    invoke-virtual {v2, v3}, Lorg/json/JSONObject;->optString(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v7

    .line 300
    invoke-virtual {v7}, Ljava/lang/String;->isEmpty()Z

    move-result v3

    if-nez v3, :cond_3

    const-string v3, "null"

    invoke-virtual {v3, v7}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v3

    if-eqz v3, :cond_2

    goto :goto_1

    .line 301
    :cond_2
    const-string v3, "id"

    invoke-virtual {v2, v3}, Lorg/json/JSONObject;->optLong(Ljava/lang/String;)J

    move-result-wide v5

    .line 302
    iget-object v3, p0, Lcom/google/android/inputmethod/pinyin/ClipboardHistoryCompat;->entries:Ljava/util/List;

    new-instance v4, Lcom/google/android/inputmethod/pinyin/ClipboardHistoryCompat$Entry;

    const-string v8, "time"

    .line 305
    invoke-virtual {v2, v8}, Lorg/json/JSONObject;->optLong(Ljava/lang/String;)J

    move-result-wide v8

    const-string v10, "pinned"

    .line 306
    invoke-virtual {v2, v10}, Lorg/json/JSONObject;->optBoolean(Ljava/lang/String;)Z

    move-result v10

    const-string v11, "sensitive"

    .line 307
    invoke-virtual {v2, v11}, Lorg/json/JSONObject;->optBoolean(Ljava/lang/String;)Z

    move-result v11

    invoke-direct/range {v4 .. v11}, Lcom/google/android/inputmethod/pinyin/ClipboardHistoryCompat$Entry;-><init>(JLjava/lang/String;JZZ)V

    .line 302
    invoke-interface {v3, v4}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    .line 308
    iget-wide v2, p0, Lcom/google/android/inputmethod/pinyin/ClipboardHistoryCompat;->lastId:J

    cmp-long v4, v5, v2

    if-lez v4, :cond_3

    iput-wide v5, p0, Lcom/google/android/inputmethod/pinyin/ClipboardHistoryCompat;->lastId:J
    :try_end_0
    .catch Ljava/lang/Exception; {:try_start_0 .. :try_end_0} :catch_0

    .line 296
    :cond_3
    :goto_1
    add-int/lit8 v0, v0, 0x1

    goto :goto_0

    .line 312
    :cond_4
    goto :goto_2

    .line 310
    :catch_0
    move-exception v0

    .line 311
    iget-object v0, p0, Lcom/google/android/inputmethod/pinyin/ClipboardHistoryCompat;->entries:Ljava/util/List;

    invoke-interface {v0}, Ljava/util/List;->clear()V

    .line 313
    :goto_2
    return-void
.end method

.method private nextId(J)J
    .locals 4

    .line 241
    iget-wide v0, p0, Lcom/google/android/inputmethod/pinyin/ClipboardHistoryCompat;->lastId:J

    const-wide/16 v2, 0x1

    add-long/2addr v0, v2

    invoke-static {p1, p2, v0, v1}, Ljava/lang/Math;->max(JJ)J

    move-result-wide p1

    iput-wide p1, p0, Lcom/google/android/inputmethod/pinyin/ClipboardHistoryCompat;->lastId:J

    .line 242
    iget-wide p1, p0, Lcom/google/android/inputmethod/pinyin/ClipboardHistoryCompat;->lastId:J

    return-wide p1
.end method

.method private static normalizeCapacity(I)I
    .locals 2

    .line 120
    const/16 v0, 0x14

    if-eq p0, v0, :cond_1

    const/16 v0, 0x32

    if-eq p0, v0, :cond_1

    const/16 v1, 0x64

    if-eq p0, v1, :cond_1

    const/16 v1, 0xc8

    if-ne p0, v1, :cond_0

    goto :goto_0

    .line 121
    :cond_0
    return v0

    .line 120
    :cond_1
    :goto_0
    return p0
.end method

.method private static normalizeRetention(J)J
    .locals 5

    .line 125
    const-wide/16 v0, 0x0

    cmp-long v2, p0, v0

    if-eqz v2, :cond_1

    const-wide/32 v0, 0x36ee80

    cmp-long v2, p0, v0

    if-eqz v2, :cond_1

    const-wide/32 v2, 0x1499700

    cmp-long v4, p0, v2

    if-eqz v4, :cond_1

    const-wide/32 v2, 0x5265c00

    cmp-long v4, p0, v2

    if-nez v4, :cond_0

    goto :goto_0

    .line 129
    :cond_0
    return-wide v0

    .line 127
    :cond_1
    :goto_0
    return-wide p0
.end method

.method private prune(J)Z
    .locals 18

    .line 246
    move-object/from16 v0, p0

    iget-object v1, v0, Lcom/google/android/inputmethod/pinyin/ClipboardHistoryCompat;->preferences:Landroid/content/SharedPreferences;

    .line 247
    const-string v2, "retention_ms"

    const-wide/32 v3, 0x36ee80

    invoke-interface {v1, v2, v3, v4}, Landroid/content/SharedPreferences;->getLong(Ljava/lang/String;J)J

    move-result-wide v1

    .line 246
    invoke-static {v1, v2}, Lcom/google/android/inputmethod/pinyin/ClipboardHistoryCompat;->normalizeRetention(J)J

    move-result-wide v1

    .line 248
    nop

    .line 249
    const/4 v3, 0x0

    const/4 v4, 0x0

    const/4 v5, 0x0

    :goto_0
    iget-object v6, v0, Lcom/google/android/inputmethod/pinyin/ClipboardHistoryCompat;->entries:Ljava/util/List;

    invoke-interface {v6}, Ljava/util/List;->size()I

    move-result v6

    const/4 v7, 0x1

    if-ge v4, v6, :cond_1

    .line 250
    iget-object v6, v0, Lcom/google/android/inputmethod/pinyin/ClipboardHistoryCompat;->entries:Ljava/util/List;

    invoke-interface {v6, v4}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object v6

    check-cast v6, Lcom/google/android/inputmethod/pinyin/ClipboardHistoryCompat$Entry;

    .line 251
    iget-object v8, v6, Lcom/google/android/inputmethod/pinyin/ClipboardHistoryCompat$Entry;->text:Ljava/lang/String;

    invoke-virtual {v8}, Ljava/lang/String;->length()I

    move-result v8

    const/16 v9, 0x1000

    if-le v8, v9, :cond_0

    .line 252
    iget-object v5, v0, Lcom/google/android/inputmethod/pinyin/ClipboardHistoryCompat;->entries:Ljava/util/List;

    new-instance v10, Lcom/google/android/inputmethod/pinyin/ClipboardHistoryCompat$Entry;

    iget-wide v11, v6, Lcom/google/android/inputmethod/pinyin/ClipboardHistoryCompat$Entry;->id:J

    iget-object v8, v6, Lcom/google/android/inputmethod/pinyin/ClipboardHistoryCompat$Entry;->text:Ljava/lang/String;

    .line 253
    invoke-virtual {v8, v3, v9}, Ljava/lang/String;->substring(II)Ljava/lang/String;

    move-result-object v13

    iget-wide v14, v6, Lcom/google/android/inputmethod/pinyin/ClipboardHistoryCompat$Entry;->time:J

    iget-boolean v8, v6, Lcom/google/android/inputmethod/pinyin/ClipboardHistoryCompat$Entry;->pinned:Z

    iget-boolean v6, v6, Lcom/google/android/inputmethod/pinyin/ClipboardHistoryCompat$Entry;->sensitive:Z

    move/from16 v17, v6

    move/from16 v16, v8

    invoke-direct/range {v10 .. v17}, Lcom/google/android/inputmethod/pinyin/ClipboardHistoryCompat$Entry;-><init>(JLjava/lang/String;JZZ)V

    .line 252
    invoke-interface {v5, v4, v10}, Ljava/util/List;->set(ILjava/lang/Object;)Ljava/lang/Object;

    .line 255
    const/4 v5, 0x1

    .line 249
    :cond_0
    add-int/lit8 v4, v4, 0x1

    goto :goto_0

    .line 258
    :cond_1
    const-wide/16 v3, 0x0

    cmp-long v6, v1, v3

    if-lez v6, :cond_3

    .line 259
    iget-object v6, v0, Lcom/google/android/inputmethod/pinyin/ClipboardHistoryCompat;->entries:Ljava/util/List;

    invoke-interface {v6}, Ljava/util/List;->size()I

    move-result v6

    sub-int/2addr v6, v7

    :goto_1
    if-ltz v6, :cond_3

    .line 260
    iget-object v8, v0, Lcom/google/android/inputmethod/pinyin/ClipboardHistoryCompat;->entries:Ljava/util/List;

    invoke-interface {v8, v6}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object v8

    check-cast v8, Lcom/google/android/inputmethod/pinyin/ClipboardHistoryCompat$Entry;

    .line 261
    iget-boolean v9, v8, Lcom/google/android/inputmethod/pinyin/ClipboardHistoryCompat$Entry;->pinned:Z

    if-nez v9, :cond_2

    iget-wide v8, v8, Lcom/google/android/inputmethod/pinyin/ClipboardHistoryCompat$Entry;->time:J

    sub-long v8, p1, v8

    cmp-long v10, v8, v1

    if-lez v10, :cond_2

    .line 262
    iget-object v5, v0, Lcom/google/android/inputmethod/pinyin/ClipboardHistoryCompat;->entries:Ljava/util/List;

    invoke-interface {v5, v6}, Ljava/util/List;->remove(I)Ljava/lang/Object;

    .line 263
    const/4 v5, 0x1

    .line 259
    :cond_2
    add-int/lit8 v6, v6, -0x1

    goto :goto_1

    .line 267
    :cond_3
    iget-object v1, v0, Lcom/google/android/inputmethod/pinyin/ClipboardHistoryCompat;->entries:Ljava/util/List;

    invoke-interface {v1}, Ljava/util/List;->size()I

    move-result v1

    iget v2, v0, Lcom/google/android/inputmethod/pinyin/ClipboardHistoryCompat;->capacity:I

    if-le v1, v2, :cond_5

    .line 268
    iget-object v1, v0, Lcom/google/android/inputmethod/pinyin/ClipboardHistoryCompat;->entries:Ljava/util/List;

    invoke-interface {v1}, Ljava/util/List;->size()I

    move-result v1

    sub-int/2addr v1, v7

    :goto_2
    if-ltz v1, :cond_5

    iget-object v2, v0, Lcom/google/android/inputmethod/pinyin/ClipboardHistoryCompat;->entries:Ljava/util/List;

    invoke-interface {v2}, Ljava/util/List;->size()I

    move-result v2

    iget v6, v0, Lcom/google/android/inputmethod/pinyin/ClipboardHistoryCompat;->capacity:I

    if-le v2, v6, :cond_5

    .line 270
    iget-object v2, v0, Lcom/google/android/inputmethod/pinyin/ClipboardHistoryCompat;->entries:Ljava/util/List;

    invoke-interface {v2, v1}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Lcom/google/android/inputmethod/pinyin/ClipboardHistoryCompat$Entry;

    iget-boolean v2, v2, Lcom/google/android/inputmethod/pinyin/ClipboardHistoryCompat$Entry;->pinned:Z

    if-nez v2, :cond_4

    .line 271
    iget-object v2, v0, Lcom/google/android/inputmethod/pinyin/ClipboardHistoryCompat;->entries:Ljava/util/List;

    invoke-interface {v2, v1}, Ljava/util/List;->remove(I)Ljava/lang/Object;

    .line 272
    const/4 v5, 0x1

    .line 269
    :cond_4
    add-int/lit8 v1, v1, -0x1

    goto :goto_2

    .line 276
    :cond_5
    nop

    .line 277
    iget-object v1, v0, Lcom/google/android/inputmethod/pinyin/ClipboardHistoryCompat;->entries:Ljava/util/List;

    invoke-interface {v1}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object v1

    :goto_3
    invoke-interface {v1}, Ljava/util/Iterator;->hasNext()Z

    move-result v2

    if-eqz v2, :cond_6

    invoke-interface {v1}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Lcom/google/android/inputmethod/pinyin/ClipboardHistoryCompat$Entry;

    iget-object v2, v2, Lcom/google/android/inputmethod/pinyin/ClipboardHistoryCompat$Entry;->text:Ljava/lang/String;

    invoke-virtual {v2}, Ljava/lang/String;->length()I

    move-result v2

    int-to-long v8, v2

    add-long/2addr v3, v8

    goto :goto_3

    .line 278
    :cond_6
    iget-object v1, v0, Lcom/google/android/inputmethod/pinyin/ClipboardHistoryCompat;->entries:Ljava/util/List;

    invoke-interface {v1}, Ljava/util/List;->size()I

    move-result v1

    sub-int/2addr v1, v7

    .line 279
    :goto_4
    if-ltz v1, :cond_8

    const-wide/32 v8, 0x10000

    cmp-long v2, v3, v8

    if-lez v2, :cond_8

    .line 280
    iget-object v2, v0, Lcom/google/android/inputmethod/pinyin/ClipboardHistoryCompat;->entries:Ljava/util/List;

    invoke-interface {v2, v1}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Lcom/google/android/inputmethod/pinyin/ClipboardHistoryCompat$Entry;

    .line 281
    iget-boolean v6, v2, Lcom/google/android/inputmethod/pinyin/ClipboardHistoryCompat$Entry;->pinned:Z

    if-nez v6, :cond_7

    .line 282
    iget-object v2, v2, Lcom/google/android/inputmethod/pinyin/ClipboardHistoryCompat$Entry;->text:Ljava/lang/String;

    invoke-virtual {v2}, Ljava/lang/String;->length()I

    move-result v2

    int-to-long v5, v2

    sub-long/2addr v3, v5

    .line 283
    iget-object v2, v0, Lcom/google/android/inputmethod/pinyin/ClipboardHistoryCompat;->entries:Ljava/util/List;

    invoke-interface {v2, v1}, Ljava/util/List;->remove(I)Ljava/lang/Object;

    .line 284
    const/4 v5, 0x1

    .line 279
    :cond_7
    add-int/lit8 v1, v1, -0x1

    goto :goto_4

    .line 287
    :cond_8
    if-eqz v5, :cond_9

    invoke-direct {v0}, Lcom/google/android/inputmethod/pinyin/ClipboardHistoryCompat;->save()V

    .line 288
    :cond_9
    return v5
.end method

.method private save()V
    .locals 7

    .line 317
    :try_start_0
    new-instance v0, Lorg/json/JSONArray;

    invoke-direct {v0}, Lorg/json/JSONArray;-><init>()V

    .line 318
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

    .line 319
    new-instance v3, Lorg/json/JSONObject;

    invoke-direct {v3}, Lorg/json/JSONObject;-><init>()V

    .line 320
    const-string v4, "id"

    iget-wide v5, v2, Lcom/google/android/inputmethod/pinyin/ClipboardHistoryCompat$Entry;->id:J

    invoke-virtual {v3, v4, v5, v6}, Lorg/json/JSONObject;->put(Ljava/lang/String;J)Lorg/json/JSONObject;

    .line 321
    const-string v4, "text"

    iget-object v5, v2, Lcom/google/android/inputmethod/pinyin/ClipboardHistoryCompat$Entry;->text:Ljava/lang/String;

    invoke-virtual {v3, v4, v5}, Lorg/json/JSONObject;->put(Ljava/lang/String;Ljava/lang/Object;)Lorg/json/JSONObject;

    .line 322
    const-string v4, "time"

    iget-wide v5, v2, Lcom/google/android/inputmethod/pinyin/ClipboardHistoryCompat$Entry;->time:J

    invoke-virtual {v3, v4, v5, v6}, Lorg/json/JSONObject;->put(Ljava/lang/String;J)Lorg/json/JSONObject;

    .line 323
    const-string v4, "pinned"

    iget-boolean v5, v2, Lcom/google/android/inputmethod/pinyin/ClipboardHistoryCompat$Entry;->pinned:Z

    invoke-virtual {v3, v4, v5}, Lorg/json/JSONObject;->put(Ljava/lang/String;Z)Lorg/json/JSONObject;

    .line 324
    const-string v4, "sensitive"

    iget-boolean v2, v2, Lcom/google/android/inputmethod/pinyin/ClipboardHistoryCompat$Entry;->sensitive:Z

    invoke-virtual {v3, v4, v2}, Lorg/json/JSONObject;->put(Ljava/lang/String;Z)Lorg/json/JSONObject;

    .line 325
    invoke-virtual {v0, v3}, Lorg/json/JSONArray;->put(Ljava/lang/Object;)Lorg/json/JSONArray;

    .line 326
    goto :goto_0

    .line 327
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

    .line 330
    goto :goto_1

    .line 328
    :catch_0
    move-exception v0

    .line 331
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

    .line 158
    sget-object v0, Lcom/google/android/inputmethod/pinyin/ClipboardHistoryCompat;->current:Lcom/google/android/inputmethod/pinyin/ClipboardHistoryCompat;

    .line 159
    if-nez v0, :cond_0

    new-instance v0, Ljava/util/ArrayList;

    invoke-direct {v0}, Ljava/util/ArrayList;-><init>()V

    return-object v0

    .line 160
    :cond_0
    monitor-enter v0

    .line 161
    :try_start_0
    invoke-static {}, Ljava/lang/System;->currentTimeMillis()J

    move-result-wide v1

    invoke-direct {v0, v1, v2}, Lcom/google/android/inputmethod/pinyin/ClipboardHistoryCompat;->prune(J)Z

    .line 162
    new-instance v1, Ljava/util/ArrayList;

    iget-object v2, v0, Lcom/google/android/inputmethod/pinyin/ClipboardHistoryCompat;->entries:Ljava/util/List;

    invoke-direct {v1, v2}, Ljava/util/ArrayList;-><init>(Ljava/util/Collection;)V

    monitor-exit v0

    return-object v1

    .line 163
    :catchall_0
    move-exception v1

    monitor-exit v0
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    throw v1
.end method

.method private syncListener()V
    .locals 2

    .line 133
    iget-object v0, p0, Lcom/google/android/inputmethod/pinyin/ClipboardHistoryCompat;->clipboardManager:Landroid/content/ClipboardManager;

    if-nez v0, :cond_0

    return-void

    .line 134
    :cond_0
    iget-boolean v0, p0, Lcom/google/android/inputmethod/pinyin/ClipboardHistoryCompat;->enabled:Z

    if-eqz v0, :cond_1

    iget-boolean v0, p0, Lcom/google/android/inputmethod/pinyin/ClipboardHistoryCompat;->listening:Z

    if-nez v0, :cond_1

    .line 135
    iget-object v0, p0, Lcom/google/android/inputmethod/pinyin/ClipboardHistoryCompat;->clipboardManager:Landroid/content/ClipboardManager;

    iget-object v1, p0, Lcom/google/android/inputmethod/pinyin/ClipboardHistoryCompat;->listener:Landroid/content/ClipboardManager$OnPrimaryClipChangedListener;

    invoke-virtual {v0, v1}, Landroid/content/ClipboardManager;->addPrimaryClipChangedListener(Landroid/content/ClipboardManager$OnPrimaryClipChangedListener;)V

    .line 136
    const/4 v0, 0x1

    iput-boolean v0, p0, Lcom/google/android/inputmethod/pinyin/ClipboardHistoryCompat;->listening:Z

    goto :goto_0

    .line 137
    :cond_1
    iget-boolean v0, p0, Lcom/google/android/inputmethod/pinyin/ClipboardHistoryCompat;->enabled:Z

    if-nez v0, :cond_2

    iget-boolean v0, p0, Lcom/google/android/inputmethod/pinyin/ClipboardHistoryCompat;->listening:Z

    if-eqz v0, :cond_2

    .line 138
    iget-object v0, p0, Lcom/google/android/inputmethod/pinyin/ClipboardHistoryCompat;->clipboardManager:Landroid/content/ClipboardManager;

    iget-object v1, p0, Lcom/google/android/inputmethod/pinyin/ClipboardHistoryCompat;->listener:Landroid/content/ClipboardManager$OnPrimaryClipChangedListener;

    invoke-virtual {v0, v1}, Landroid/content/ClipboardManager;->removePrimaryClipChangedListener(Landroid/content/ClipboardManager$OnPrimaryClipChangedListener;)V

    .line 139
    const/4 v0, 0x0

    iput-boolean v0, p0, Lcom/google/android/inputmethod/pinyin/ClipboardHistoryCompat;->listening:Z

    .line 141
    :cond_2
    :goto_0
    return-void
.end method

.method public static togglePin(J)V
    .locals 12

    .line 167
    sget-object v1, Lcom/google/android/inputmethod/pinyin/ClipboardHistoryCompat;->current:Lcom/google/android/inputmethod/pinyin/ClipboardHistoryCompat;

    .line 168
    if-nez v1, :cond_0

    return-void

    .line 169
    :cond_0
    monitor-enter v1

    .line 170
    const/4 v0, 0x0

    const/4 v2, 0x0

    :goto_0
    :try_start_0
    iget-object v3, v1, Lcom/google/android/inputmethod/pinyin/ClipboardHistoryCompat;->entries:Ljava/util/List;

    invoke-interface {v3}, Ljava/util/List;->size()I

    move-result v3

    if-ge v2, v3, :cond_4

    .line 171
    iget-object v3, v1, Lcom/google/android/inputmethod/pinyin/ClipboardHistoryCompat;->entries:Ljava/util/List;

    invoke-interface {v3, v2}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object v3

    check-cast v3, Lcom/google/android/inputmethod/pinyin/ClipboardHistoryCompat$Entry;

    .line 172
    iget-wide v4, v3, Lcom/google/android/inputmethod/pinyin/ClipboardHistoryCompat$Entry;->id:J

    cmp-long v6, v4, p0

    if-eqz v6, :cond_1

    .line 170
    add-int/lit8 v2, v2, 0x1

    goto :goto_0

    .line 173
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

    .line 175
    invoke-static {}, Ljava/lang/System;->currentTimeMillis()J

    move-result-wide p0

    invoke-direct {v1, p0, p1}, Lcom/google/android/inputmethod/pinyin/ClipboardHistoryCompat;->prune(J)Z

    move-result p0

    if-nez p0, :cond_3

    invoke-direct {v1}, Lcom/google/android/inputmethod/pinyin/ClipboardHistoryCompat;->save()V

    .line 176
    :cond_3
    monitor-exit v1

    return-void

    .line 178
    :cond_4
    monitor-exit v1

    .line 179
    return-void

    .line 178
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
