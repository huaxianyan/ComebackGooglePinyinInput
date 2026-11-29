.class public final Lcom/google/android/inputmethod/pinyin/AccessPointsOrder;
.super Ljava/lang/Object;
.source "AccessPointsOrder.java"


# annotations
.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Lcom/google/android/inputmethod/pinyin/AccessPointsOrder$Entry;
    }
.end annotation


# static fields
.field private static final DEFAULT_ENABLED:[Ljava/lang/String;

.field private static final KNOWN_IDS:[Ljava/lang/String;

.field private static final MAX_ENABLED:I = 0x4

.field private static final PREFERENCES:Ljava/lang/String; = "floating_keyboard_preferences"

.field private static final SHORTCUTS_KEY:Ljava/lang/String; = "shortcuts"


# direct methods
.method static constructor <clinit>()V
    .locals 8

    .line 39
    const/4 v0, 0x3

    new-array v1, v0, [Ljava/lang/String;

    const/4 v2, 0x0

    const-string v3, "access_point_one_handed"

    aput-object v3, v1, v2

    const/4 v4, 0x1

    const-string v5, "access_point_settings"

    aput-object v5, v1, v4

    const/4 v6, 0x2

    const-string v7, "access_point_theme_setting"

    aput-object v7, v1, v6

    sput-object v1, Lcom/google/android/inputmethod/pinyin/AccessPointsOrder;->DEFAULT_ENABLED:[Ljava/lang/String;

    .line 46
    const/4 v1, 0x5

    new-array v1, v1, [Ljava/lang/String;

    aput-object v7, v1, v2

    aput-object v3, v1, v4

    aput-object v5, v1, v6

    const-string v2, "access_point_textediting"

    aput-object v2, v1, v0

    const-string v0, "access_point_floating"

    const/4 v2, 0x4

    aput-object v0, v1, v2

    sput-object v1, Lcom/google/android/inputmethod/pinyin/AccessPointsOrder;->KNOWN_IDS:[Ljava/lang/String;

    return-void
.end method

.method private constructor <init>()V
    .locals 0

    .line 54
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 55
    return-void
.end method

.method public static apply(Landroid/content/Context;Ljava/util/List;)V
    .locals 1

    .line 75
    if-nez p1, :cond_0

    return-void

    .line 77
    :cond_0
    :goto_0
    :try_start_0
    invoke-interface {p1}, Ljava/util/List;->size()I

    move-result p0

    const/4 v0, 0x4

    if-le p0, v0, :cond_1

    .line 78
    invoke-interface {p1}, Ljava/util/List;->size()I

    move-result p0

    add-int/lit8 p0, p0, -0x1

    invoke-interface {p1, p0}, Ljava/util/List;->remove(I)Ljava/lang/Object;
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    goto :goto_0

    .line 82
    :cond_1
    goto :goto_1

    .line 80
    :catchall_0
    move-exception p0

    .line 81
    new-instance p1, Ljava/lang/StringBuilder;

    invoke-direct {p1}, Ljava/lang/StringBuilder;-><init>()V

    const-string v0, "trim skipped: "

    invoke-virtual {p1, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p1

    invoke-virtual {p1, p0}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    move-result-object p0

    invoke-virtual {p0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p0

    const-string p1, "AccessPointsOrder"

    invoke-static {p1, p0}, Landroid/util/Log;->i(Ljava/lang/String;Ljava/lang/String;)I

    .line 83
    :goto_1
    return-void
.end method

.method private static encode(Ljava/util/List;)Ljava/lang/String;
    .locals 4
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/util/List<",
            "Lcom/google/android/inputmethod/pinyin/AccessPointsOrder$Entry;",
            ">;)",
            "Ljava/lang/String;"
        }
    .end annotation

    .line 145
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    .line 146
    invoke-interface {p0}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object p0

    :goto_0
    invoke-interface {p0}, Ljava/util/Iterator;->hasNext()Z

    move-result v1

    if-eqz v1, :cond_2

    invoke-interface {p0}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Lcom/google/android/inputmethod/pinyin/AccessPointsOrder$Entry;

    .line 147
    invoke-virtual {v0}, Ljava/lang/StringBuilder;->length()I

    move-result v2

    if-lez v2, :cond_0

    const/16 v2, 0x7c

    invoke-virtual {v0, v2}, Ljava/lang/StringBuilder;->append(C)Ljava/lang/StringBuilder;

    .line 148
    :cond_0
    iget-object v2, v1, Lcom/google/android/inputmethod/pinyin/AccessPointsOrder$Entry;->id:Ljava/lang/String;

    invoke-virtual {v0, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v2

    const/16 v3, 0x3a

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(C)Ljava/lang/StringBuilder;

    move-result-object v2

    iget-boolean v1, v1, Lcom/google/android/inputmethod/pinyin/AccessPointsOrder$Entry;->enabled:Z

    if-eqz v1, :cond_1

    const/16 v1, 0x31

    goto :goto_1

    :cond_1
    const/16 v1, 0x30

    :goto_1
    invoke-virtual {v2, v1}, Ljava/lang/StringBuilder;->append(C)Ljava/lang/StringBuilder;

    .line 149
    goto :goto_0

    .line 150
    :cond_2
    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p0

    return-object p0
.end method

.method private static indexOf(Ljava/util/List;Ljava/lang/String;)I
    .locals 2
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/util/List<",
            "Lcom/google/android/inputmethod/pinyin/AccessPointsOrder$Entry;",
            ">;",
            "Ljava/lang/String;",
            ")I"
        }
    .end annotation

    .line 168
    const/4 v0, 0x0

    :goto_0
    invoke-interface {p0}, Ljava/util/List;->size()I

    move-result v1

    if-ge v0, v1, :cond_1

    .line 169
    invoke-interface {p0, v0}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Lcom/google/android/inputmethod/pinyin/AccessPointsOrder$Entry;

    iget-object v1, v1, Lcom/google/android/inputmethod/pinyin/AccessPointsOrder$Entry;->id:Ljava/lang/String;

    invoke-virtual {v1, p1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v1

    if-eqz v1, :cond_0

    return v0

    .line 168
    :cond_0
    add-int/lit8 v0, v0, 0x1

    goto :goto_0

    .line 171
    :cond_1
    const/4 p0, -0x1

    return p0
.end method

.method private static isDefaultOn(Ljava/lang/String;)Z
    .locals 5

    .line 161
    sget-object v0, Lcom/google/android/inputmethod/pinyin/AccessPointsOrder;->DEFAULT_ENABLED:[Ljava/lang/String;

    array-length v1, v0

    const/4 v2, 0x0

    const/4 v3, 0x0

    :goto_0
    if-ge v3, v1, :cond_1

    aget-object v4, v0, v3

    .line 162
    invoke-virtual {v4, p0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v4

    if-eqz v4, :cond_0

    const/4 p0, 0x1

    return p0

    .line 161
    :cond_0
    add-int/lit8 v3, v3, 0x1

    goto :goto_0

    .line 164
    :cond_1
    return v2
.end method

.method private static isKnown(Ljava/lang/String;)Z
    .locals 5

    .line 154
    sget-object v0, Lcom/google/android/inputmethod/pinyin/AccessPointsOrder;->KNOWN_IDS:[Ljava/lang/String;

    array-length v1, v0

    const/4 v2, 0x0

    const/4 v3, 0x0

    :goto_0
    if-ge v3, v1, :cond_1

    aget-object v4, v0, v3

    .line 155
    invoke-virtual {v4, p0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v4

    if-eqz v4, :cond_0

    const/4 p0, 0x1

    return p0

    .line 154
    :cond_0
    add-int/lit8 v3, v3, 0x1

    goto :goto_0

    .line 157
    :cond_1
    return v2
.end method

.method private static normalize(Landroid/content/Context;)Ljava/util/List;
    .locals 9
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Landroid/content/Context;",
            ")",
            "Ljava/util/List<",
            "Lcom/google/android/inputmethod/pinyin/AccessPointsOrder$Entry;",
            ">;"
        }
    .end annotation

    .line 103
    invoke-static {p0}, Lcom/google/android/inputmethod/pinyin/AccessPointsOrder;->readShortcuts(Landroid/content/Context;)Ljava/lang/String;

    move-result-object v0

    .line 104
    new-instance v1, Ljava/util/ArrayList;

    invoke-direct {v1}, Ljava/util/ArrayList;-><init>()V

    .line 106
    invoke-static {v0}, Lcom/google/android/inputmethod/pinyin/AccessPointsOrder;->parse(Ljava/lang/String;)Ljava/util/List;

    move-result-object v2

    invoke-interface {v2}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object v2

    :cond_0
    :goto_0
    invoke-interface {v2}, Ljava/util/Iterator;->hasNext()Z

    move-result v3

    if-eqz v3, :cond_2

    invoke-interface {v2}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v3

    check-cast v3, Lcom/google/android/inputmethod/pinyin/AccessPointsOrder$Entry;

    .line 107
    iget-object v4, v3, Lcom/google/android/inputmethod/pinyin/AccessPointsOrder$Entry;->id:Ljava/lang/String;

    invoke-static {v4}, Lcom/google/android/inputmethod/pinyin/AccessPointsOrder;->isKnown(Ljava/lang/String;)Z

    move-result v4

    if-eqz v4, :cond_0

    iget-object v4, v3, Lcom/google/android/inputmethod/pinyin/AccessPointsOrder$Entry;->id:Ljava/lang/String;

    invoke-static {v1, v4}, Lcom/google/android/inputmethod/pinyin/AccessPointsOrder;->indexOf(Ljava/util/List;Ljava/lang/String;)I

    move-result v4

    if-ltz v4, :cond_1

    goto :goto_0

    .line 108
    :cond_1
    invoke-interface {v1, v3}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    .line 109
    goto :goto_0

    .line 110
    :cond_2
    sget-object v2, Lcom/google/android/inputmethod/pinyin/AccessPointsOrder;->KNOWN_IDS:[Ljava/lang/String;

    array-length v3, v2

    const/4 v4, 0x0

    const/4 v5, 0x0

    :goto_1
    if-ge v5, v3, :cond_4

    aget-object v6, v2, v5

    .line 111
    invoke-static {v1, v6}, Lcom/google/android/inputmethod/pinyin/AccessPointsOrder;->indexOf(Ljava/util/List;Ljava/lang/String;)I

    move-result v7

    if-gez v7, :cond_3

    new-instance v7, Lcom/google/android/inputmethod/pinyin/AccessPointsOrder$Entry;

    invoke-static {v6}, Lcom/google/android/inputmethod/pinyin/AccessPointsOrder;->isDefaultOn(Ljava/lang/String;)Z

    move-result v8

    invoke-direct {v7, v6, v8}, Lcom/google/android/inputmethod/pinyin/AccessPointsOrder$Entry;-><init>(Ljava/lang/String;Z)V

    invoke-interface {v1, v7}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    .line 110
    :cond_3
    add-int/lit8 v5, v5, 0x1

    goto :goto_1

    .line 115
    :cond_4
    nop

    .line 116
    invoke-interface {v1}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object v2

    const/4 v3, 0x0

    :goto_2
    invoke-interface {v2}, Ljava/util/Iterator;->hasNext()Z

    move-result v5

    if-eqz v5, :cond_7

    invoke-interface {v2}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v5

    check-cast v5, Lcom/google/android/inputmethod/pinyin/AccessPointsOrder$Entry;

    .line 117
    iget-boolean v6, v5, Lcom/google/android/inputmethod/pinyin/AccessPointsOrder$Entry;->enabled:Z

    if-nez v6, :cond_5

    goto :goto_2

    .line 118
    :cond_5
    const/4 v6, 0x4

    if-ge v3, v6, :cond_6

    .line 119
    add-int/lit8 v3, v3, 0x1

    goto :goto_3

    .line 121
    :cond_6
    iput-boolean v4, v5, Lcom/google/android/inputmethod/pinyin/AccessPointsOrder$Entry;->enabled:Z

    .line 123
    :goto_3
    goto :goto_2

    .line 125
    :cond_7
    invoke-static {v1}, Lcom/google/android/inputmethod/pinyin/AccessPointsOrder;->encode(Ljava/util/List;)Ljava/lang/String;

    move-result-object v2

    .line 126
    invoke-virtual {v2, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-nez v0, :cond_8

    invoke-static {p0, v2}, Lcom/google/android/inputmethod/pinyin/AccessPointsOrder;->writeShortcuts(Landroid/content/Context;Ljava/lang/String;)V

    .line 127
    :cond_8
    return-object v1
.end method

.method public static normalizeNow(Landroid/content/Context;)V
    .locals 2

    .line 87
    if-nez p0, :cond_0

    return-void

    .line 89
    :cond_0
    :try_start_0
    invoke-static {p0}, Lcom/google/android/inputmethod/pinyin/AccessPointsOrder;->normalize(Landroid/content/Context;)Ljava/util/List;
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    .line 92
    goto :goto_0

    .line 90
    :catchall_0
    move-exception p0

    .line 91
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    const-string v1, "start-up normalization failed: "

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0, p0}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    move-result-object p0

    invoke-virtual {p0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p0

    const-string v0, "AccessPointsOrder"

    invoke-static {v0, p0}, Landroid/util/Log;->i(Ljava/lang/String;Ljava/lang/String;)I

    .line 93
    :goto_0
    return-void
.end method

.method private static parse(Ljava/lang/String;)Ljava/util/List;
    .locals 9
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/lang/String;",
            ")",
            "Ljava/util/List<",
            "Lcom/google/android/inputmethod/pinyin/AccessPointsOrder$Entry;",
            ">;"
        }
    .end annotation

    .line 132
    new-instance v0, Ljava/util/ArrayList;

    invoke-direct {v0}, Ljava/util/ArrayList;-><init>()V

    .line 133
    if-eqz p0, :cond_4

    invoke-virtual {p0}, Ljava/lang/String;->isEmpty()Z

    move-result v1

    if-eqz v1, :cond_0

    goto :goto_2

    .line 134
    :cond_0
    const-string v1, "\\|"

    invoke-virtual {p0, v1}, Ljava/lang/String;->split(Ljava/lang/String;)[Ljava/lang/String;

    move-result-object p0

    array-length v1, p0

    const/4 v2, 0x0

    const/4 v3, 0x0

    :goto_0
    if-ge v3, v1, :cond_3

    aget-object v4, p0, v3

    .line 135
    const-string v5, ":"

    invoke-virtual {v4, v5}, Ljava/lang/String;->split(Ljava/lang/String;)[Ljava/lang/String;

    move-result-object v4

    .line 136
    array-length v5, v4

    const/4 v6, 0x2

    if-eq v5, v6, :cond_1

    goto :goto_1

    .line 137
    :cond_1
    aget-object v5, v4, v2

    .line 138
    invoke-virtual {v5}, Ljava/lang/String;->isEmpty()Z

    move-result v6

    if-eqz v6, :cond_2

    goto :goto_1

    .line 139
    :cond_2
    new-instance v6, Lcom/google/android/inputmethod/pinyin/AccessPointsOrder$Entry;

    const-string v7, "1"

    const/4 v8, 0x1

    aget-object v4, v4, v8

    invoke-virtual {v7, v4}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v4

    invoke-direct {v6, v5, v4}, Lcom/google/android/inputmethod/pinyin/AccessPointsOrder$Entry;-><init>(Ljava/lang/String;Z)V

    invoke-interface {v0, v6}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    .line 134
    :goto_1
    add-int/lit8 v3, v3, 0x1

    goto :goto_0

    .line 141
    :cond_3
    return-object v0

    .line 133
    :cond_4
    :goto_2
    return-object v0
.end method

.method private static readShortcuts(Landroid/content/Context;)Ljava/lang/String;
    .locals 3

    .line 187
    const/4 v0, 0x0

    :try_start_0
    const-string v1, "floating_keyboard_preferences"

    const/4 v2, 0x0

    invoke-virtual {p0, v1, v2}, Landroid/content/Context;->getSharedPreferences(Ljava/lang/String;I)Landroid/content/SharedPreferences;

    move-result-object p0

    const-string v1, "shortcuts"

    .line 188
    invoke-interface {p0, v1, v0}, Landroid/content/SharedPreferences;->getString(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object p0
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    .line 187
    return-object p0

    .line 189
    :catchall_0
    move-exception p0

    .line 190
    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    const-string v2, "shortcut preferences unreadable: "

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1, p0}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    move-result-object p0

    invoke-virtual {p0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p0

    const-string v1, "AccessPointsOrder"

    invoke-static {v1, p0}, Landroid/util/Log;->i(Ljava/lang/String;Ljava/lang/String;)I

    .line 191
    return-object v0
.end method

.method private static writeShortcuts(Landroid/content/Context;Ljava/lang/String;)V
    .locals 2

    .line 176
    :try_start_0
    const-string v0, "floating_keyboard_preferences"

    const/4 v1, 0x0

    invoke-virtual {p0, v0, v1}, Landroid/content/Context;->getSharedPreferences(Ljava/lang/String;I)Landroid/content/SharedPreferences;

    move-result-object p0

    .line 177
    invoke-interface {p0}, Landroid/content/SharedPreferences;->edit()Landroid/content/SharedPreferences$Editor;

    move-result-object p0

    const-string v0, "shortcuts"

    .line 178
    invoke-interface {p0, v0, p1}, Landroid/content/SharedPreferences$Editor;->putString(Ljava/lang/String;Ljava/lang/String;)Landroid/content/SharedPreferences$Editor;

    move-result-object p0

    .line 179
    invoke-interface {p0}, Landroid/content/SharedPreferences$Editor;->apply()V
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    .line 182
    goto :goto_0

    .line 180
    :catchall_0
    move-exception p0

    .line 181
    new-instance p1, Ljava/lang/StringBuilder;

    invoke-direct {p1}, Ljava/lang/StringBuilder;-><init>()V

    const-string v0, "shortcut preferences unwritable: "

    invoke-virtual {p1, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p1

    invoke-virtual {p1, p0}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    move-result-object p0

    invoke-virtual {p0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p0

    const-string p1, "AccessPointsOrder"

    invoke-static {p1, p0}, Landroid/util/Log;->i(Ljava/lang/String;Ljava/lang/String;)I

    .line 183
    :goto_0
    return-void
.end method
