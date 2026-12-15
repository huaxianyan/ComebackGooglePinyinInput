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
.field private static final DEFAULT_RETENTION_MS:J = 0x36ee80L

.field private static final EXTRA_IS_SENSITIVE:Ljava/lang/String; = "android.content.extra.IS_SENSITIVE"

.field private static final KEY_ENTRIES:Ljava/lang/String; = "entries"

.field private static final KEY_RETENTION:Ljava/lang/String; = "retention_ms"

.field private static final MAX_ENTRIES:I = 0x32

.field private static final PREFERENCES:Ljava/lang/String; = "clipboard_history_preferences"

.field private static final TAG:Ljava/lang/String; = "ClipboardHistory"

.field private static current:Lcom/google/android/inputmethod/pinyin/ClipboardHistoryCompat;


# instance fields
.field private final clipboardManager:Landroid/content/ClipboardManager;

.field private final context:Landroid/content/Context;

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

.field private final preferenceListener:Landroid/content/SharedPreferences$OnSharedPreferenceChangeListener;

.field private final preferences:Landroid/content/SharedPreferences;


# direct methods
.method private constructor <init>(Landroid/content/Context;)V
    .locals 2

    .line 78
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 39
    new-instance v0, Ljava/util/ArrayList;

    invoke-direct {v0}, Ljava/util/ArrayList;-><init>()V

    iput-object v0, p0, Lcom/google/android/inputmethod/pinyin/ClipboardHistoryCompat;->entries:Ljava/util/List;

    .line 40
    new-instance v0, Lcom/google/android/inputmethod/pinyin/ClipboardHistoryCompat$1;

    invoke-direct {v0, p0}, Lcom/google/android/inputmethod/pinyin/ClipboardHistoryCompat$1;-><init>(Lcom/google/android/inputmethod/pinyin/ClipboardHistoryCompat;)V

    iput-object v0, p0, Lcom/google/android/inputmethod/pinyin/ClipboardHistoryCompat;->listener:Landroid/content/ClipboardManager$OnPrimaryClipChangedListener;

    .line 64
    new-instance v0, Lcom/google/android/inputmethod/pinyin/ClipboardHistoryCompat$2;

    invoke-direct {v0, p0}, Lcom/google/android/inputmethod/pinyin/ClipboardHistoryCompat$2;-><init>(Lcom/google/android/inputmethod/pinyin/ClipboardHistoryCompat;)V

    iput-object v0, p0, Lcom/google/android/inputmethod/pinyin/ClipboardHistoryCompat;->preferenceListener:Landroid/content/SharedPreferences$OnSharedPreferenceChangeListener;

    .line 79
    invoke-virtual {p1}, Landroid/content/Context;->getApplicationContext()Landroid/content/Context;

    move-result-object v0

    iput-object v0, p0, Lcom/google/android/inputmethod/pinyin/ClipboardHistoryCompat;->context:Landroid/content/Context;

    .line 80
    nop

    .line 81
    const-string v0, "clipboard"

    invoke-virtual {p1, v0}, Landroid/content/Context;->getSystemService(Ljava/lang/String;)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Landroid/content/ClipboardManager;

    iput-object v0, p0, Lcom/google/android/inputmethod/pinyin/ClipboardHistoryCompat;->clipboardManager:Landroid/content/ClipboardManager;

    .line 82
    const-string v0, "clipboard_history_preferences"

    const/4 v1, 0x0

    invoke-virtual {p1, v0, v1}, Landroid/content/Context;->getSharedPreferences(Ljava/lang/String;I)Landroid/content/SharedPreferences;

    move-result-object p1

    iput-object p1, p0, Lcom/google/android/inputmethod/pinyin/ClipboardHistoryCompat;->preferences:Landroid/content/SharedPreferences;

    .line 83
    iget-object p1, p0, Lcom/google/android/inputmethod/pinyin/ClipboardHistoryCompat;->preferences:Landroid/content/SharedPreferences;

    iget-object v0, p0, Lcom/google/android/inputmethod/pinyin/ClipboardHistoryCompat;->preferenceListener:Landroid/content/SharedPreferences$OnSharedPreferenceChangeListener;

    invoke-interface {p1, v0}, Landroid/content/SharedPreferences;->registerOnSharedPreferenceChangeListener(Landroid/content/SharedPreferences$OnSharedPreferenceChangeListener;)V

    .line 84
    invoke-direct {p0}, Lcom/google/android/inputmethod/pinyin/ClipboardHistoryCompat;->load()V

    .line 85
    return-void
.end method

.method static synthetic access$000(Lcom/google/android/inputmethod/pinyin/ClipboardHistoryCompat;)V
    .locals 0

    .line 23
    invoke-direct {p0}, Lcom/google/android/inputmethod/pinyin/ClipboardHistoryCompat;->capture()V

    return-void
.end method

.method static synthetic access$100(Lcom/google/android/inputmethod/pinyin/ClipboardHistoryCompat;)Ljava/util/List;
    .locals 0

    .line 23
    iget-object p0, p0, Lcom/google/android/inputmethod/pinyin/ClipboardHistoryCompat;->entries:Ljava/util/List;

    return-object p0
.end method

.method private capture()V
    .locals 11

    .line 148
    iget-object v0, p0, Lcom/google/android/inputmethod/pinyin/ClipboardHistoryCompat;->clipboardManager:Landroid/content/ClipboardManager;

    if-eqz v0, :cond_8

    iget-object v0, p0, Lcom/google/android/inputmethod/pinyin/ClipboardHistoryCompat;->clipboardManager:Landroid/content/ClipboardManager;

    invoke-virtual {v0}, Landroid/content/ClipboardManager;->hasPrimaryClip()Z

    move-result v0

    if-nez v0, :cond_0

    goto/16 :goto_2

    .line 149
    :cond_0
    iget-object v0, p0, Lcom/google/android/inputmethod/pinyin/ClipboardHistoryCompat;->clipboardManager:Landroid/content/ClipboardManager;

    invoke-virtual {v0}, Landroid/content/ClipboardManager;->getPrimaryClip()Landroid/content/ClipData;

    move-result-object v0

    .line 150
    if-eqz v0, :cond_7

    invoke-virtual {v0}, Landroid/content/ClipData;->getItemCount()I

    move-result v1

    if-nez v1, :cond_1

    goto/16 :goto_1

    .line 151
    :cond_1
    const/4 v1, 0x0

    invoke-virtual {v0, v1}, Landroid/content/ClipData;->getItemAt(I)Landroid/content/ClipData$Item;

    move-result-object v2

    invoke-virtual {v2}, Landroid/content/ClipData$Item;->getText()Ljava/lang/CharSequence;

    move-result-object v2

    .line 152
    if-nez v2, :cond_2

    return-void

    .line 153
    :cond_2
    invoke-interface {v2}, Ljava/lang/CharSequence;->toString()Ljava/lang/String;

    move-result-object v6

    .line 154
    invoke-virtual {v6}, Ljava/lang/String;->isEmpty()Z

    move-result v2

    if-eqz v2, :cond_3

    return-void

    .line 155
    :cond_3
    invoke-virtual {v0}, Landroid/content/ClipData;->getDescription()Landroid/content/ClipDescription;

    move-result-object v0

    invoke-static {v0}, Lcom/google/android/inputmethod/pinyin/ClipboardHistoryCompat;->isSensitive(Landroid/content/ClipDescription;)Z

    move-result v10

    .line 156
    if-eqz v10, :cond_4

    .line 159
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

    .line 160
    return-void

    .line 162
    :cond_4
    invoke-static {}, Ljava/lang/System;->currentTimeMillis()J

    move-result-wide v4

    .line 163
    monitor-enter p0

    .line 164
    const/4 v0, 0x0

    :goto_0
    :try_start_0
    iget-object v2, p0, Lcom/google/android/inputmethod/pinyin/ClipboardHistoryCompat;->entries:Ljava/util/List;

    invoke-interface {v2}, Ljava/util/List;->size()I

    move-result v2

    if-ge v0, v2, :cond_6

    .line 165
    iget-object v2, p0, Lcom/google/android/inputmethod/pinyin/ClipboardHistoryCompat;->entries:Ljava/util/List;

    invoke-interface {v2, v0}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Lcom/google/android/inputmethod/pinyin/ClipboardHistoryCompat$Entry;

    .line 166
    iget-object v3, v2, Lcom/google/android/inputmethod/pinyin/ClipboardHistoryCompat$Entry;->text:Ljava/lang/String;

    invoke-virtual {v3, v6}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v3

    if-eqz v3, :cond_5

    .line 167
    iget-object v3, p0, Lcom/google/android/inputmethod/pinyin/ClipboardHistoryCompat;->entries:Ljava/util/List;

    invoke-interface {v3, v0}, Ljava/util/List;->remove(I)Ljava/lang/Object;

    .line 168
    iget-object v0, p0, Lcom/google/android/inputmethod/pinyin/ClipboardHistoryCompat;->entries:Ljava/util/List;

    new-instance v3, Lcom/google/android/inputmethod/pinyin/ClipboardHistoryCompat$Entry;

    iget-boolean v9, v2, Lcom/google/android/inputmethod/pinyin/ClipboardHistoryCompat$Entry;->pinned:Z

    move-wide v7, v4

    invoke-direct/range {v3 .. v10}, Lcom/google/android/inputmethod/pinyin/ClipboardHistoryCompat$Entry;-><init>(JLjava/lang/String;JZZ)V

    invoke-interface {v0, v1, v3}, Ljava/util/List;->add(ILjava/lang/Object;)V

    .line 169
    invoke-direct {p0}, Lcom/google/android/inputmethod/pinyin/ClipboardHistoryCompat;->save()V

    .line 170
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

    .line 171
    invoke-interface {v2}, Ljava/util/List;->size()I

    move-result v2

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    .line 170
    invoke-static {v0, v1}, Landroid/util/Log;->i(Ljava/lang/String;Ljava/lang/String;)I

    .line 172
    monitor-exit p0

    return-void

    .line 164
    :cond_5
    add-int/lit8 v0, v0, 0x1

    goto :goto_0

    .line 175
    :cond_6
    iget-object v0, p0, Lcom/google/android/inputmethod/pinyin/ClipboardHistoryCompat;->entries:Ljava/util/List;

    new-instance v3, Lcom/google/android/inputmethod/pinyin/ClipboardHistoryCompat$Entry;

    const/4 v9, 0x0

    move-wide v7, v4

    invoke-direct/range {v3 .. v10}, Lcom/google/android/inputmethod/pinyin/ClipboardHistoryCompat$Entry;-><init>(JLjava/lang/String;JZZ)V

    invoke-interface {v0, v1, v3}, Ljava/util/List;->add(ILjava/lang/Object;)V

    .line 176
    invoke-direct {p0, v4, v5}, Lcom/google/android/inputmethod/pinyin/ClipboardHistoryCompat;->prune(J)V

    .line 177
    invoke-direct {p0}, Lcom/google/android/inputmethod/pinyin/ClipboardHistoryCompat;->save()V

    .line 178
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

    .line 179
    invoke-interface {v2}, Ljava/util/List;->size()I

    move-result v2

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    .line 178
    invoke-static {v0, v1}, Landroid/util/Log;->i(Ljava/lang/String;Ljava/lang/String;)I

    .line 180
    monitor-exit p0

    .line 181
    return-void

    .line 180
    :catchall_0
    move-exception v0

    monitor-exit p0
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    throw v0

    .line 150
    :cond_7
    :goto_1
    return-void

    .line 148
    :cond_8
    :goto_2
    return-void
.end method

.method public static clear()V
    .locals 2

    .line 139
    sget-object v0, Lcom/google/android/inputmethod/pinyin/ClipboardHistoryCompat;->current:Lcom/google/android/inputmethod/pinyin/ClipboardHistoryCompat;

    .line 140
    if-nez v0, :cond_0

    return-void

    .line 141
    :cond_0
    monitor-enter v0

    .line 142
    :try_start_0
    iget-object v1, v0, Lcom/google/android/inputmethod/pinyin/ClipboardHistoryCompat;->entries:Ljava/util/List;

    invoke-interface {v1}, Ljava/util/List;->clear()V

    .line 143
    invoke-direct {v0}, Lcom/google/android/inputmethod/pinyin/ClipboardHistoryCompat;->save()V

    .line 144
    monitor-exit v0

    .line 145
    return-void

    .line 144
    :catchall_0
    move-exception v1

    monitor-exit v0
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    throw v1
.end method

.method public static delete(J)V
    .locals 5

    .line 125
    sget-object v0, Lcom/google/android/inputmethod/pinyin/ClipboardHistoryCompat;->current:Lcom/google/android/inputmethod/pinyin/ClipboardHistoryCompat;

    .line 126
    if-nez v0, :cond_0

    return-void

    .line 127
    :cond_0
    monitor-enter v0

    .line 128
    const/4 v1, 0x0

    :goto_0
    :try_start_0
    iget-object v2, v0, Lcom/google/android/inputmethod/pinyin/ClipboardHistoryCompat;->entries:Ljava/util/List;

    invoke-interface {v2}, Ljava/util/List;->size()I

    move-result v2

    if-ge v1, v2, :cond_2

    .line 129
    iget-object v2, v0, Lcom/google/android/inputmethod/pinyin/ClipboardHistoryCompat;->entries:Ljava/util/List;

    invoke-interface {v2, v1}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Lcom/google/android/inputmethod/pinyin/ClipboardHistoryCompat$Entry;

    iget-wide v2, v2, Lcom/google/android/inputmethod/pinyin/ClipboardHistoryCompat$Entry;->id:J

    cmp-long v4, v2, p0

    if-nez v4, :cond_1

    .line 130
    iget-object p0, v0, Lcom/google/android/inputmethod/pinyin/ClipboardHistoryCompat;->entries:Ljava/util/List;

    invoke-interface {p0, v1}, Ljava/util/List;->remove(I)Ljava/lang/Object;

    .line 131
    invoke-direct {v0}, Lcom/google/android/inputmethod/pinyin/ClipboardHistoryCompat;->save()V

    .line 132
    monitor-exit v0

    return-void

    .line 128
    :cond_1
    add-int/lit8 v1, v1, 0x1

    goto :goto_0

    .line 135
    :cond_2
    monitor-exit v0

    .line 136
    return-void

    .line 135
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

    .line 89
    if-nez p0, :cond_0

    return-void

    .line 90
    :cond_0
    const-class v0, Lcom/google/android/inputmethod/pinyin/ClipboardHistoryCompat;

    monitor-enter v0

    .line 91
    :try_start_0
    sget-object v1, Lcom/google/android/inputmethod/pinyin/ClipboardHistoryCompat;->current:Lcom/google/android/inputmethod/pinyin/ClipboardHistoryCompat;

    if-eqz v1, :cond_1

    monitor-exit v0

    return-void

    .line 92
    :cond_1
    new-instance v1, Lcom/google/android/inputmethod/pinyin/ClipboardHistoryCompat;

    invoke-direct {v1, p0}, Lcom/google/android/inputmethod/pinyin/ClipboardHistoryCompat;-><init>(Landroid/content/Context;)V

    sput-object v1, Lcom/google/android/inputmethod/pinyin/ClipboardHistoryCompat;->current:Lcom/google/android/inputmethod/pinyin/ClipboardHistoryCompat;

    .line 93
    sget-object p0, Lcom/google/android/inputmethod/pinyin/ClipboardHistoryCompat;->current:Lcom/google/android/inputmethod/pinyin/ClipboardHistoryCompat;

    iget-object p0, p0, Lcom/google/android/inputmethod/pinyin/ClipboardHistoryCompat;->clipboardManager:Landroid/content/ClipboardManager;

    if-eqz p0, :cond_2

    .line 94
    sget-object p0, Lcom/google/android/inputmethod/pinyin/ClipboardHistoryCompat;->current:Lcom/google/android/inputmethod/pinyin/ClipboardHistoryCompat;

    iget-object p0, p0, Lcom/google/android/inputmethod/pinyin/ClipboardHistoryCompat;->clipboardManager:Landroid/content/ClipboardManager;

    sget-object v1, Lcom/google/android/inputmethod/pinyin/ClipboardHistoryCompat;->current:Lcom/google/android/inputmethod/pinyin/ClipboardHistoryCompat;

    iget-object v1, v1, Lcom/google/android/inputmethod/pinyin/ClipboardHistoryCompat;->listener:Landroid/content/ClipboardManager$OnPrimaryClipChangedListener;

    invoke-virtual {p0, v1}, Landroid/content/ClipboardManager;->addPrimaryClipChangedListener(Landroid/content/ClipboardManager$OnPrimaryClipChangedListener;)V

    .line 96
    :cond_2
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

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-static {p0, v1}, Landroid/util/Log;->i(Ljava/lang/String;Ljava/lang/String;)I

    .line 97
    monitor-exit v0

    .line 98
    return-void

    .line 97
    :catchall_0
    move-exception p0

    monitor-exit v0
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    throw p0
.end method

.method private static isSensitive(Landroid/content/ClipDescription;)Z
    .locals 2

    .line 184
    const/4 v0, 0x0

    if-nez p0, :cond_0

    return v0

    .line 185
    :cond_0
    invoke-virtual {p0}, Landroid/content/ClipDescription;->getExtras()Landroid/os/PersistableBundle;

    move-result-object p0

    .line 186
    if-eqz p0, :cond_1

    const-string v1, "android.content.extra.IS_SENSITIVE"

    invoke-virtual {p0, v1, v0}, Landroid/os/PersistableBundle;->getBoolean(Ljava/lang/String;Z)Z

    move-result p0

    if-eqz p0, :cond_1

    const/4 v0, 0x1

    :cond_1
    return v0
.end method

.method private load()V
    .locals 12

    .line 214
    iget-object v0, p0, Lcom/google/android/inputmethod/pinyin/ClipboardHistoryCompat;->preferences:Landroid/content/SharedPreferences;

    const-string v1, "entries"

    const-string v2, ""

    invoke-interface {v0, v1, v2}, Landroid/content/SharedPreferences;->getString(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    .line 215
    invoke-virtual {v0}, Ljava/lang/String;->isEmpty()Z

    move-result v1

    if-eqz v1, :cond_0

    return-void

    .line 217
    :cond_0
    :try_start_0
    new-instance v1, Lorg/json/JSONArray;

    invoke-direct {v1, v0}, Lorg/json/JSONArray;-><init>(Ljava/lang/String;)V

    .line 218
    const/4 v0, 0x0

    :goto_0
    invoke-virtual {v1}, Lorg/json/JSONArray;->length()I

    move-result v2

    if-ge v0, v2, :cond_1

    .line 219
    invoke-virtual {v1, v0}, Lorg/json/JSONArray;->getJSONObject(I)Lorg/json/JSONObject;

    move-result-object v2

    .line 220
    iget-object v3, p0, Lcom/google/android/inputmethod/pinyin/ClipboardHistoryCompat;->entries:Ljava/util/List;

    new-instance v4, Lcom/google/android/inputmethod/pinyin/ClipboardHistoryCompat$Entry;

    const-string v5, "id"

    .line 221
    invoke-virtual {v2, v5}, Lorg/json/JSONObject;->optLong(Ljava/lang/String;)J

    move-result-wide v5

    const-string v7, "text"

    .line 222
    invoke-virtual {v2, v7}, Lorg/json/JSONObject;->optString(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v7

    const-string v8, "time"

    .line 223
    invoke-virtual {v2, v8}, Lorg/json/JSONObject;->optLong(Ljava/lang/String;)J

    move-result-wide v8

    const-string v10, "pinned"

    .line 224
    invoke-virtual {v2, v10}, Lorg/json/JSONObject;->optBoolean(Ljava/lang/String;)Z

    move-result v10

    const-string v11, "sensitive"

    .line 225
    invoke-virtual {v2, v11}, Lorg/json/JSONObject;->optBoolean(Ljava/lang/String;)Z

    move-result v11

    invoke-direct/range {v4 .. v11}, Lcom/google/android/inputmethod/pinyin/ClipboardHistoryCompat$Entry;-><init>(JLjava/lang/String;JZZ)V

    .line 220
    invoke-interface {v3, v4}, Ljava/util/List;->add(Ljava/lang/Object;)Z
    :try_end_0
    .catch Ljava/lang/Exception; {:try_start_0 .. :try_end_0} :catch_0

    .line 218
    add-int/lit8 v0, v0, 0x1

    goto :goto_0

    .line 229
    :cond_1
    goto :goto_1

    .line 227
    :catch_0
    move-exception v0

    .line 228
    iget-object v0, p0, Lcom/google/android/inputmethod/pinyin/ClipboardHistoryCompat;->entries:Ljava/util/List;

    invoke-interface {v0}, Ljava/util/List;->clear()V

    .line 230
    :goto_1
    return-void
.end method

.method private prune(J)V
    .locals 8

    .line 190
    iget-object v0, p0, Lcom/google/android/inputmethod/pinyin/ClipboardHistoryCompat;->preferences:Landroid/content/SharedPreferences;

    const-string v1, "retention_ms"

    const-wide/32 v2, 0x36ee80

    invoke-interface {v0, v1, v2, v3}, Landroid/content/SharedPreferences;->getLong(Ljava/lang/String;J)J

    move-result-wide v0

    .line 191
    nop

    .line 192
    const-wide/16 v2, 0x0

    const/4 v4, 0x1

    const/4 v5, 0x0

    cmp-long v6, v0, v2

    if-lez v6, :cond_1

    .line 193
    iget-object v2, p0, Lcom/google/android/inputmethod/pinyin/ClipboardHistoryCompat;->entries:Ljava/util/List;

    invoke-interface {v2}, Ljava/util/List;->size()I

    move-result v2

    sub-int/2addr v2, v4

    :goto_0
    if-ltz v2, :cond_1

    .line 194
    iget-object v3, p0, Lcom/google/android/inputmethod/pinyin/ClipboardHistoryCompat;->entries:Ljava/util/List;

    invoke-interface {v3, v2}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object v3

    check-cast v3, Lcom/google/android/inputmethod/pinyin/ClipboardHistoryCompat$Entry;

    .line 195
    iget-boolean v6, v3, Lcom/google/android/inputmethod/pinyin/ClipboardHistoryCompat$Entry;->pinned:Z

    if-nez v6, :cond_0

    iget-wide v6, v3, Lcom/google/android/inputmethod/pinyin/ClipboardHistoryCompat$Entry;->time:J

    sub-long v6, p1, v6

    cmp-long v3, v6, v0

    if-lez v3, :cond_0

    .line 196
    iget-object v3, p0, Lcom/google/android/inputmethod/pinyin/ClipboardHistoryCompat;->entries:Ljava/util/List;

    invoke-interface {v3, v2}, Ljava/util/List;->remove(I)Ljava/lang/Object;

    .line 197
    const/4 v5, 0x1

    .line 193
    :cond_0
    add-int/lit8 v2, v2, -0x1

    goto :goto_0

    .line 201
    :cond_1
    iget-object p1, p0, Lcom/google/android/inputmethod/pinyin/ClipboardHistoryCompat;->entries:Ljava/util/List;

    invoke-interface {p1}, Ljava/util/List;->size()I

    move-result p1

    const/16 p2, 0x32

    if-le p1, p2, :cond_3

    .line 202
    iget-object p1, p0, Lcom/google/android/inputmethod/pinyin/ClipboardHistoryCompat;->entries:Ljava/util/List;

    invoke-interface {p1}, Ljava/util/List;->size()I

    move-result p1

    sub-int/2addr p1, v4

    :goto_1
    if-ltz p1, :cond_3

    iget-object v0, p0, Lcom/google/android/inputmethod/pinyin/ClipboardHistoryCompat;->entries:Ljava/util/List;

    invoke-interface {v0}, Ljava/util/List;->size()I

    move-result v0

    if-le v0, p2, :cond_3

    .line 204
    iget-object v0, p0, Lcom/google/android/inputmethod/pinyin/ClipboardHistoryCompat;->entries:Ljava/util/List;

    invoke-interface {v0, p1}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Lcom/google/android/inputmethod/pinyin/ClipboardHistoryCompat$Entry;

    iget-boolean v0, v0, Lcom/google/android/inputmethod/pinyin/ClipboardHistoryCompat$Entry;->pinned:Z

    if-nez v0, :cond_2

    .line 205
    iget-object v0, p0, Lcom/google/android/inputmethod/pinyin/ClipboardHistoryCompat;->entries:Ljava/util/List;

    invoke-interface {v0, p1}, Ljava/util/List;->remove(I)Ljava/lang/Object;

    .line 206
    const/4 v5, 0x1

    .line 203
    :cond_2
    add-int/lit8 p1, p1, -0x1

    goto :goto_1

    .line 210
    :cond_3
    if-eqz v5, :cond_4

    invoke-direct {p0}, Lcom/google/android/inputmethod/pinyin/ClipboardHistoryCompat;->save()V

    .line 211
    :cond_4
    return-void
.end method

.method private save()V
    .locals 7

    .line 234
    :try_start_0
    new-instance v0, Lorg/json/JSONArray;

    invoke-direct {v0}, Lorg/json/JSONArray;-><init>()V

    .line 235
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

    .line 236
    new-instance v3, Lorg/json/JSONObject;

    invoke-direct {v3}, Lorg/json/JSONObject;-><init>()V

    .line 237
    const-string v4, "id"

    iget-wide v5, v2, Lcom/google/android/inputmethod/pinyin/ClipboardHistoryCompat$Entry;->id:J

    invoke-virtual {v3, v4, v5, v6}, Lorg/json/JSONObject;->put(Ljava/lang/String;J)Lorg/json/JSONObject;

    .line 238
    const-string v4, "text"

    iget-object v5, v2, Lcom/google/android/inputmethod/pinyin/ClipboardHistoryCompat$Entry;->text:Ljava/lang/String;

    invoke-virtual {v3, v4, v5}, Lorg/json/JSONObject;->put(Ljava/lang/String;Ljava/lang/Object;)Lorg/json/JSONObject;

    .line 239
    const-string v4, "time"

    iget-wide v5, v2, Lcom/google/android/inputmethod/pinyin/ClipboardHistoryCompat$Entry;->time:J

    invoke-virtual {v3, v4, v5, v6}, Lorg/json/JSONObject;->put(Ljava/lang/String;J)Lorg/json/JSONObject;

    .line 240
    const-string v4, "pinned"

    iget-boolean v5, v2, Lcom/google/android/inputmethod/pinyin/ClipboardHistoryCompat$Entry;->pinned:Z

    invoke-virtual {v3, v4, v5}, Lorg/json/JSONObject;->put(Ljava/lang/String;Z)Lorg/json/JSONObject;

    .line 241
    const-string v4, "sensitive"

    iget-boolean v2, v2, Lcom/google/android/inputmethod/pinyin/ClipboardHistoryCompat$Entry;->sensitive:Z

    invoke-virtual {v3, v4, v2}, Lorg/json/JSONObject;->put(Ljava/lang/String;Z)Lorg/json/JSONObject;

    .line 242
    invoke-virtual {v0, v3}, Lorg/json/JSONArray;->put(Ljava/lang/Object;)Lorg/json/JSONArray;

    .line 243
    goto :goto_0

    .line 244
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

    .line 247
    goto :goto_1

    .line 245
    :catch_0
    move-exception v0

    .line 248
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

    .line 101
    sget-object v0, Lcom/google/android/inputmethod/pinyin/ClipboardHistoryCompat;->current:Lcom/google/android/inputmethod/pinyin/ClipboardHistoryCompat;

    .line 102
    if-nez v0, :cond_0

    new-instance v0, Ljava/util/ArrayList;

    invoke-direct {v0}, Ljava/util/ArrayList;-><init>()V

    return-object v0

    .line 103
    :cond_0
    monitor-enter v0

    .line 104
    :try_start_0
    invoke-static {}, Ljava/lang/System;->currentTimeMillis()J

    move-result-wide v1

    invoke-direct {v0, v1, v2}, Lcom/google/android/inputmethod/pinyin/ClipboardHistoryCompat;->prune(J)V

    .line 105
    new-instance v1, Ljava/util/ArrayList;

    iget-object v2, v0, Lcom/google/android/inputmethod/pinyin/ClipboardHistoryCompat;->entries:Ljava/util/List;

    invoke-direct {v1, v2}, Ljava/util/ArrayList;-><init>(Ljava/util/Collection;)V

    monitor-exit v0

    return-object v1

    .line 106
    :catchall_0
    move-exception v1

    monitor-exit v0
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    throw v1
.end method

.method public static togglePin(J)V
    .locals 12

    .line 110
    sget-object v1, Lcom/google/android/inputmethod/pinyin/ClipboardHistoryCompat;->current:Lcom/google/android/inputmethod/pinyin/ClipboardHistoryCompat;

    .line 111
    if-nez v1, :cond_0

    return-void

    .line 112
    :cond_0
    monitor-enter v1

    .line 113
    const/4 v0, 0x0

    const/4 v2, 0x0

    :goto_0
    :try_start_0
    iget-object v3, v1, Lcom/google/android/inputmethod/pinyin/ClipboardHistoryCompat;->entries:Ljava/util/List;

    invoke-interface {v3}, Ljava/util/List;->size()I

    move-result v3

    if-ge v2, v3, :cond_3

    .line 114
    iget-object v3, v1, Lcom/google/android/inputmethod/pinyin/ClipboardHistoryCompat;->entries:Ljava/util/List;

    invoke-interface {v3, v2}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object v3

    check-cast v3, Lcom/google/android/inputmethod/pinyin/ClipboardHistoryCompat$Entry;

    .line 115
    iget-wide v4, v3, Lcom/google/android/inputmethod/pinyin/ClipboardHistoryCompat$Entry;->id:J

    cmp-long v6, v4, p0

    if-eqz v6, :cond_1

    .line 113
    add-int/lit8 v2, v2, 0x1

    goto :goto_0

    .line 116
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

    .line 118
    invoke-direct {v1}, Lcom/google/android/inputmethod/pinyin/ClipboardHistoryCompat;->save()V

    .line 119
    monitor-exit v1

    return-void

    .line 121
    :cond_3
    monitor-exit v1

    .line 122
    return-void

    .line 121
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
