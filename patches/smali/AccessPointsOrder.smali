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

.field private static final DEFAULT_PINNED:[Ljava/lang/String;

.field private static final KNOWN_IDS:[Ljava/lang/String;

.field private static final LEGACY_PINNED_ID:Ljava/lang/String; = "access_point_simplified_traditional"

.field private static final LEGACY_TOGGLE_KEY:Ljava/lang/String; = "show_simplified_traditional_header_toggle"

.field private static final MAX_ENABLED:I = 0x4

.field private static final MAX_PINNED:I = 0x2

.field private static final PINNED_KEY:Ljava/lang/String; = "pinned"

.field private static final PREFERENCES:Ljava/lang/String; = "floating_keyboard_preferences"

.field private static final SHORTCUTS_KEY:Ljava/lang/String; = "shortcuts"

.field private static volatile availableEntries:Ljava/util/Map;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/Map<",
            "Ljava/lang/String;",
            "Ljava/lang/Object;",
            ">;"
        }
    .end annotation
.end field

.field private static volatile availablePublished:Z

.field private static volatile pinnedSnapshot:Ljava/util/List;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/List<",
            "Ljava/lang/String;",
            ">;"
        }
    .end annotation
.end field

.field private static volatile registeredEntries:Ljava/util/Map;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/Map<",
            "Ljava/lang/String;",
            "Ljava/lang/Object;",
            ">;"
        }
    .end annotation
.end field


# direct methods
.method static constructor <clinit>()V
    .locals 10

    .line 33
    const/4 v0, 0x4

    new-array v1, v0, [Ljava/lang/String;

    const/4 v2, 0x0

    const-string v3, "access_point_theme_setting"

    aput-object v3, v1, v2

    const/4 v4, 0x1

    const-string v5, "access_point_one_handed"

    aput-object v5, v1, v4

    const/4 v6, 0x2

    const-string v7, "access_point_textediting"

    aput-object v7, v1, v6

    const/4 v8, 0x3

    const-string v9, "access_point_settings"

    aput-object v9, v1, v8

    sput-object v1, Lcom/google/android/inputmethod/pinyin/AccessPointsOrder;->DEFAULT_ENABLED:[Ljava/lang/String;

    .line 41
    const/4 v1, 0x7

    new-array v1, v1, [Ljava/lang/String;

    aput-object v3, v1, v2

    aput-object v5, v1, v4

    const-string v3, "access_point_floating"

    aput-object v3, v1, v6

    const-string v3, "access_point_clipboard"

    aput-object v3, v1, v8

    aput-object v7, v1, v0

    const/4 v0, 0x5

    aput-object v9, v1, v0

    const/4 v0, 0x6

    const-string v3, "access_point_simplified_traditional"

    aput-object v3, v1, v0

    sput-object v1, Lcom/google/android/inputmethod/pinyin/AccessPointsOrder;->KNOWN_IDS:[Ljava/lang/String;

    .line 51
    new-array v0, v4, [Ljava/lang/String;

    aput-object v3, v0, v2

    sput-object v0, Lcom/google/android/inputmethod/pinyin/AccessPointsOrder;->DEFAULT_PINNED:[Ljava/lang/String;

    .line 55
    invoke-static {}, Ljava/util/Collections;->emptyList()Ljava/util/List;

    move-result-object v0

    sput-object v0, Lcom/google/android/inputmethod/pinyin/AccessPointsOrder;->pinnedSnapshot:Ljava/util/List;

    .line 56
    invoke-static {}, Ljava/util/Collections;->emptyMap()Ljava/util/Map;

    move-result-object v0

    sput-object v0, Lcom/google/android/inputmethod/pinyin/AccessPointsOrder;->availableEntries:Ljava/util/Map;

    .line 57
    invoke-static {}, Ljava/util/Collections;->emptyMap()Ljava/util/Map;

    move-result-object v0

    sput-object v0, Lcom/google/android/inputmethod/pinyin/AccessPointsOrder;->registeredEntries:Ljava/util/Map;

    return-void
.end method

.method private constructor <init>()V
    .locals 0

    .line 60
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 61
    return-void
.end method

.method public static apply(Landroid/content/Context;Ljava/util/List;)V
    .locals 11

    .line 92
    const-string v0, "AccessPointsOrder"

    if-eqz p0, :cond_12

    if-nez p1, :cond_0

    goto/16 :goto_c

    .line 94
    :cond_0
    :try_start_0
    new-instance v1, Ljava/util/HashMap;

    invoke-direct {v1}, Ljava/util/HashMap;-><init>()V

    .line 95
    invoke-interface {p1}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object v2

    :goto_0
    invoke-interface {v2}, Ljava/util/Iterator;->hasNext()Z

    move-result v3

    if-eqz v3, :cond_2

    invoke-interface {v2}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v3

    .line 96
    invoke-static {v3}, Lcom/google/android/inputmethod/pinyin/AccessPointsOrder;->idOf(Ljava/lang/Object;)Ljava/lang/String;

    move-result-object v4

    .line 97
    if-eqz v4, :cond_1

    invoke-interface {v1, v4, v3}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 98
    :cond_1
    goto :goto_0

    .line 99
    :cond_2
    invoke-static {v1}, Ljava/util/Collections;->unmodifiableMap(Ljava/util/Map;)Ljava/util/Map;

    move-result-object v1

    sput-object v1, Lcom/google/android/inputmethod/pinyin/AccessPointsOrder;->availableEntries:Ljava/util/Map;

    .line 100
    const/4 v1, 0x1

    sput-boolean v1, Lcom/google/android/inputmethod/pinyin/AccessPointsOrder;->availablePublished:Z

    .line 101
    invoke-static {}, Lcom/google/android/inputmethod/pinyin/SimplifiedTraditionalToggleKeyView;->hasActiveHeader()Z

    move-result v2

    if-nez v2, :cond_4

    .line 102
    invoke-interface {p1}, Ljava/util/List;->size()I

    move-result v2

    sub-int/2addr v2, v1

    :goto_1
    if-ltz v2, :cond_4

    .line 103
    const-string v3, "access_point_simplified_traditional"

    invoke-interface {p1, v2}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object v4

    invoke-static {v4}, Lcom/google/android/inputmethod/pinyin/AccessPointsOrder;->idOf(Ljava/lang/Object;)Ljava/lang/String;

    move-result-object v4

    invoke-virtual {v3, v4}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v3

    if-eqz v3, :cond_3

    invoke-interface {p1, v2}, Ljava/util/List;->remove(I)Ljava/lang/Object;

    .line 102
    :cond_3
    add-int/lit8 v2, v2, -0x1

    goto :goto_1

    .line 107
    :cond_4
    invoke-static {p0}, Lcom/google/android/inputmethod/pinyin/AccessPointsOrder;->normalize(Landroid/content/Context;)Ljava/util/List;

    move-result-object p0

    .line 108
    invoke-static {p0}, Lcom/google/android/inputmethod/pinyin/AccessPointsOrder;->publishPinned(Ljava/util/List;)V

    .line 109
    invoke-interface {p1}, Ljava/util/List;->isEmpty()Z

    move-result v2

    if-eqz v2, :cond_5

    .line 110
    invoke-static {}, Lcom/google/android/inputmethod/pinyin/SimplifiedTraditionalToggleKeyView;->refreshAllPins()V

    .line 111
    return-void

    .line 114
    :cond_5
    new-instance v2, Ljava/util/ArrayList;

    invoke-direct {v2}, Ljava/util/ArrayList;-><init>()V

    .line 115
    new-instance v3, Ljava/util/HashSet;

    invoke-direct {v3}, Ljava/util/HashSet;-><init>()V

    .line 116
    invoke-interface {p0}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object p0

    :goto_2
    invoke-interface {p0}, Ljava/util/Iterator;->hasNext()Z

    move-result v4

    if-eqz v4, :cond_7

    invoke-interface {p0}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v4

    check-cast v4, Lcom/google/android/inputmethod/pinyin/AccessPointsOrder$Entry;

    .line 117
    iget-boolean v5, v4, Lcom/google/android/inputmethod/pinyin/AccessPointsOrder$Entry;->enabled:Z

    if-eqz v5, :cond_6

    .line 118
    iget-object v4, v4, Lcom/google/android/inputmethod/pinyin/AccessPointsOrder$Entry;->id:Ljava/lang/String;

    invoke-interface {v2, v4}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    goto :goto_3

    .line 120
    :cond_6
    iget-object v4, v4, Lcom/google/android/inputmethod/pinyin/AccessPointsOrder$Entry;->id:Ljava/lang/String;

    invoke-interface {v3, v4}, Ljava/util/Set;->add(Ljava/lang/Object;)Z

    .line 122
    :goto_3
    goto :goto_2

    .line 123
    :cond_7
    invoke-interface {v2}, Ljava/util/List;->isEmpty()Z

    move-result p0

    if-eqz p0, :cond_8

    .line 124
    const-string p0, "every shortcut is off, leaving the bar alone"

    invoke-static {v0, p0}, Landroid/util/Log;->i(Ljava/lang/String;Ljava/lang/String;)I

    .line 125
    invoke-static {}, Lcom/google/android/inputmethod/pinyin/SimplifiedTraditionalToggleKeyView;->refreshAllPins()V

    .line 126
    return-void

    .line 129
    :cond_8
    invoke-interface {p1}, Ljava/util/List;->size()I

    move-result p0

    .line 130
    new-array v4, p0, [Ljava/lang/String;

    .line 131
    const/4 v5, 0x0

    const/4 v6, 0x0

    :goto_4
    if-ge v6, p0, :cond_9

    invoke-interface {p1, v6}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object v7

    invoke-static {v7}, Lcom/google/android/inputmethod/pinyin/AccessPointsOrder;->idOf(Ljava/lang/Object;)Ljava/lang/String;

    move-result-object v7

    aput-object v7, v4, v6

    add-int/lit8 v6, v6, 0x1

    goto :goto_4

    .line 133
    :cond_9
    new-array v6, p0, [Z

    .line 134
    new-instance v7, Ljava/util/ArrayList;

    invoke-direct {v7}, Ljava/util/ArrayList;-><init>()V

    .line 135
    invoke-interface {v2}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object v2

    :goto_5
    invoke-interface {v2}, Ljava/util/Iterator;->hasNext()Z

    move-result v8

    if-eqz v8, :cond_d

    invoke-interface {v2}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v8

    check-cast v8, Ljava/lang/String;

    .line 136
    const/4 v9, 0x0

    :goto_6
    if-ge v9, p0, :cond_c

    .line 137
    aget-boolean v10, v6, v9

    if-nez v10, :cond_b

    aget-object v10, v4, v9

    invoke-virtual {v8, v10}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v10

    if-nez v10, :cond_a

    goto :goto_7

    .line 138
    :cond_a
    invoke-interface {p1, v9}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object v10

    invoke-interface {v7, v10}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    .line 139
    aput-boolean v1, v6, v9

    .line 136
    :cond_b
    :goto_7
    add-int/lit8 v9, v9, 0x1

    goto :goto_6

    .line 141
    :cond_c
    goto :goto_5

    .line 142
    :cond_d
    nop

    :goto_8
    if-ge v5, p0, :cond_10

    .line 143
    aget-boolean v2, v6, v5

    if-nez v2, :cond_f

    aget-object v2, v4, v5

    invoke-interface {v3, v2}, Ljava/util/Set;->contains(Ljava/lang/Object;)Z

    move-result v2

    if-eqz v2, :cond_e

    goto :goto_9

    .line 144
    :cond_e
    invoke-interface {p1, v5}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object v2

    invoke-interface {v7, v2}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    .line 142
    :cond_f
    :goto_9
    add-int/lit8 v5, v5, 0x1

    goto :goto_8

    .line 147
    :cond_10
    invoke-interface {p1}, Ljava/util/List;->clear()V

    .line 148
    invoke-interface {p1, v7}, Ljava/util/List;->addAll(Ljava/util/Collection;)Z

    .line 149
    :goto_a
    invoke-interface {p1}, Ljava/util/List;->size()I

    move-result p0

    const/4 v2, 0x4

    if-le p0, v2, :cond_11

    invoke-interface {p1}, Ljava/util/List;->size()I

    move-result p0

    sub-int/2addr p0, v1

    invoke-interface {p1, p0}, Ljava/util/List;->remove(I)Ljava/lang/Object;

    goto :goto_a

    .line 150
    :cond_11
    invoke-static {}, Lcom/google/android/inputmethod/pinyin/SimplifiedTraditionalToggleKeyView;->refreshAllPins()V
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    .line 153
    goto :goto_b

    .line 151
    :catchall_0
    move-exception p0

    .line 152
    new-instance p1, Ljava/lang/StringBuilder;

    invoke-direct {p1}, Ljava/lang/StringBuilder;-><init>()V

    const-string v1, "layout skipped: "

    invoke-virtual {p1, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p1

    invoke-virtual {p1, p0}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    move-result-object p0

    invoke-virtual {p0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p0

    invoke-static {v0, p0}, Landroid/util/Log;->i(Ljava/lang/String;Ljava/lang/String;)I

    .line 154
    :goto_b
    return-void

    .line 92
    :cond_12
    :goto_c
    return-void
.end method

.method public static currentEntry(Ljava/lang/String;)Ljava/lang/Object;
    .locals 2

    .line 177
    if-nez p0, :cond_0

    const/4 p0, 0x0

    return-object p0

    .line 178
    :cond_0
    sget-object v0, Lcom/google/android/inputmethod/pinyin/AccessPointsOrder;->availableEntries:Ljava/util/Map;

    invoke-interface {v0, p0}, Ljava/util/Map;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v0

    .line 179
    if-nez v0, :cond_1

    sget-boolean v1, Lcom/google/android/inputmethod/pinyin/AccessPointsOrder;->availablePublished:Z

    if-nez v1, :cond_1

    sget-object v0, Lcom/google/android/inputmethod/pinyin/AccessPointsOrder;->registeredEntries:Ljava/util/Map;

    invoke-interface {v0, p0}, Ljava/util/Map;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v0

    .line 180
    :cond_1
    return-object v0
.end method

.method public static currentPinnedIds()Ljava/util/List;
    .locals 1
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()",
            "Ljava/util/List<",
            "Ljava/lang/String;",
            ">;"
        }
    .end annotation

    .line 158
    sget-object v0, Lcom/google/android/inputmethod/pinyin/AccessPointsOrder;->pinnedSnapshot:Ljava/util/List;

    return-object v0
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

    .line 325
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    .line 326
    invoke-interface {p0}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object p0

    :goto_0
    invoke-interface {p0}, Ljava/util/Iterator;->hasNext()Z

    move-result v1

    if-eqz v1, :cond_2

    invoke-interface {p0}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Lcom/google/android/inputmethod/pinyin/AccessPointsOrder$Entry;

    .line 327
    invoke-virtual {v0}, Ljava/lang/StringBuilder;->length()I

    move-result v2

    if-lez v2, :cond_0

    const/16 v2, 0x7c

    invoke-virtual {v0, v2}, Ljava/lang/StringBuilder;->append(C)Ljava/lang/StringBuilder;

    .line 328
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

    .line 329
    goto :goto_0

    .line 330
    :cond_2
    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p0

    return-object p0
.end method

.method private static encodePinned(Ljava/util/List;)Ljava/lang/String;
    .locals 3
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/util/List<",
            "Lcom/google/android/inputmethod/pinyin/AccessPointsOrder$Entry;",
            ">;)",
            "Ljava/lang/String;"
        }
    .end annotation

    .line 334
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    .line 335
    invoke-interface {p0}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object p0

    :goto_0
    invoke-interface {p0}, Ljava/util/Iterator;->hasNext()Z

    move-result v1

    if-eqz v1, :cond_2

    invoke-interface {p0}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Lcom/google/android/inputmethod/pinyin/AccessPointsOrder$Entry;

    .line 336
    iget-boolean v2, v1, Lcom/google/android/inputmethod/pinyin/AccessPointsOrder$Entry;->pinned:Z

    if-nez v2, :cond_0

    goto :goto_0

    .line 337
    :cond_0
    invoke-virtual {v0}, Ljava/lang/StringBuilder;->length()I

    move-result v2

    if-lez v2, :cond_1

    const/16 v2, 0x7c

    invoke-virtual {v0, v2}, Ljava/lang/StringBuilder;->append(C)Ljava/lang/StringBuilder;

    .line 338
    :cond_1
    iget-object v1, v1, Lcom/google/android/inputmethod/pinyin/AccessPointsOrder$Entry;->id:Ljava/lang/String;

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 339
    goto :goto_0

    .line 340
    :cond_2
    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p0

    return-object p0
.end method

.method private static idOf(Ljava/lang/Object;)Ljava/lang/String;
    .locals 7

    .line 207
    const/4 v0, 0x0

    if-nez p0, :cond_0

    return-object v0

    .line 211
    :cond_0
    :try_start_0
    invoke-virtual {p0}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    move-result-object v1

    invoke-virtual {v1}, Ljava/lang/Class;->getFields()[Ljava/lang/reflect/Field;

    move-result-object v1

    array-length v2, v1

    const/4 v3, 0x0

    :goto_0
    if-ge v3, v2, :cond_4

    aget-object v4, v1, v3

    .line 212
    const-string v5, "a"

    invoke-virtual {v4}, Ljava/lang/reflect/Field;->getName()Ljava/lang/String;

    move-result-object v6

    invoke-virtual {v5, v6}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v5

    if-nez v5, :cond_1

    goto :goto_1

    .line 213
    :cond_1
    invoke-virtual {v4}, Ljava/lang/reflect/Field;->getType()Ljava/lang/Class;

    move-result-object v5

    const-class v6, Ljava/lang/String;

    if-eq v5, v6, :cond_2

    .line 211
    :goto_1
    add-int/lit8 v3, v3, 0x1

    goto :goto_0

    .line 214
    :cond_2
    invoke-virtual {v4, p0}, Ljava/lang/reflect/Field;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object p0

    .line 215
    instance-of v1, p0, Ljava/lang/String;

    if-eqz v1, :cond_3

    check-cast p0, Ljava/lang/String;
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    move-object v0, p0

    :cond_3
    return-object v0

    .line 217
    :cond_4
    return-object v0

    .line 218
    :catchall_0
    move-exception p0

    .line 219
    return-object v0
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

    .line 358
    const/4 v0, 0x0

    :goto_0
    invoke-interface {p0}, Ljava/util/List;->size()I

    move-result v1

    if-ge v0, v1, :cond_1

    .line 359
    invoke-interface {p0, v0}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Lcom/google/android/inputmethod/pinyin/AccessPointsOrder$Entry;

    iget-object v1, v1, Lcom/google/android/inputmethod/pinyin/AccessPointsOrder$Entry;->id:Ljava/lang/String;

    invoke-virtual {v1, p1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v1

    if-eqz v1, :cond_0

    return v0

    .line 358
    :cond_0
    add-int/lit8 v0, v0, 0x1

    goto :goto_0

    .line 361
    :cond_1
    const/4 p0, -0x1

    return p0
.end method

.method private static isDefaultOn(Ljava/lang/String;)Z
    .locals 5

    .line 344
    sget-object v0, Lcom/google/android/inputmethod/pinyin/AccessPointsOrder;->DEFAULT_ENABLED:[Ljava/lang/String;

    array-length v1, v0

    const/4 v2, 0x0

    const/4 v3, 0x0

    :goto_0
    if-ge v3, v1, :cond_1

    aget-object v4, v0, v3

    .line 345
    invoke-virtual {v4, p0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v4

    if-eqz v4, :cond_0

    const/4 p0, 0x1

    return p0

    .line 344
    :cond_0
    add-int/lit8 v3, v3, 0x1

    goto :goto_0

    .line 347
    :cond_1
    return v2
.end method

.method private static isDefaultPinned(Ljava/lang/String;)Z
    .locals 5

    .line 351
    sget-object v0, Lcom/google/android/inputmethod/pinyin/AccessPointsOrder;->DEFAULT_PINNED:[Ljava/lang/String;

    array-length v1, v0

    const/4 v2, 0x0

    const/4 v3, 0x0

    :goto_0
    if-ge v3, v1, :cond_1

    aget-object v4, v0, v3

    .line 352
    invoke-virtual {v4, p0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v4

    if-eqz v4, :cond_0

    const/4 p0, 0x1

    return p0

    .line 351
    :cond_0
    add-int/lit8 v3, v3, 0x1

    goto :goto_0

    .line 354
    :cond_1
    return v2
.end method

.method private static normalize(Landroid/content/Context;)Ljava/util/List;
    .locals 14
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

    .line 240
    invoke-static {p0}, Lcom/google/android/inputmethod/pinyin/AccessPointsOrder;->readShortcuts(Landroid/content/Context;)Ljava/lang/String;

    move-result-object v0

    .line 241
    invoke-static {p0}, Lcom/google/android/inputmethod/pinyin/AccessPointsOrder;->readPinned(Landroid/content/Context;)Ljava/lang/String;

    move-result-object v1

    .line 242
    const/4 v2, 0x1

    if-nez v1, :cond_0

    invoke-static {p0}, Lcom/google/android/inputmethod/pinyin/AccessPointsOrder;->readLegacyToggle(Landroid/content/Context;)Z

    move-result v3

    goto :goto_0

    :cond_0
    const/4 v3, 0x1

    .line 243
    :goto_0
    if-nez v1, :cond_1

    const/4 v4, 0x0

    goto :goto_1

    :cond_1
    invoke-static {v1}, Lcom/google/android/inputmethod/pinyin/AccessPointsOrder;->parsePinned(Ljava/lang/String;)Ljava/util/Set;

    move-result-object v4

    .line 244
    :goto_1
    new-instance v5, Ljava/util/ArrayList;

    invoke-direct {v5}, Ljava/util/ArrayList;-><init>()V

    .line 248
    invoke-static {v0}, Lcom/google/android/inputmethod/pinyin/AccessPointsOrder;->parse(Ljava/lang/String;)Ljava/util/List;

    move-result-object v6

    invoke-interface {v6}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object v6

    :goto_2
    invoke-interface {v6}, Ljava/util/Iterator;->hasNext()Z

    move-result v7

    const/4 v8, 0x0

    if-eqz v7, :cond_5

    invoke-interface {v6}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v7

    check-cast v7, Lcom/google/android/inputmethod/pinyin/AccessPointsOrder$Entry;

    .line 249
    iget-object v9, v7, Lcom/google/android/inputmethod/pinyin/AccessPointsOrder$Entry;->id:Ljava/lang/String;

    invoke-static {v5, v9}, Lcom/google/android/inputmethod/pinyin/AccessPointsOrder;->indexOf(Ljava/util/List;Ljava/lang/String;)I

    move-result v9

    if-ltz v9, :cond_2

    goto :goto_2

    .line 250
    :cond_2
    if-eqz v4, :cond_3

    .line 251
    iget-object v8, v7, Lcom/google/android/inputmethod/pinyin/AccessPointsOrder$Entry;->id:Ljava/lang/String;

    invoke-interface {v4, v8}, Ljava/util/Set;->contains(Ljava/lang/Object;)Z

    move-result v8

    goto :goto_3

    .line 252
    :cond_3
    iget-object v9, v7, Lcom/google/android/inputmethod/pinyin/AccessPointsOrder$Entry;->id:Ljava/lang/String;

    invoke-static {v9}, Lcom/google/android/inputmethod/pinyin/AccessPointsOrder;->isDefaultPinned(Ljava/lang/String;)Z

    move-result v9

    if-eqz v9, :cond_4

    if-eqz v3, :cond_4

    const/4 v8, 0x1

    .line 253
    :cond_4
    :goto_3
    new-instance v9, Lcom/google/android/inputmethod/pinyin/AccessPointsOrder$Entry;

    iget-object v10, v7, Lcom/google/android/inputmethod/pinyin/AccessPointsOrder$Entry;->id:Ljava/lang/String;

    iget-boolean v7, v7, Lcom/google/android/inputmethod/pinyin/AccessPointsOrder$Entry;->enabled:Z

    invoke-direct {v9, v10, v7, v8}, Lcom/google/android/inputmethod/pinyin/AccessPointsOrder$Entry;-><init>(Ljava/lang/String;ZZ)V

    invoke-interface {v5, v9}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    .line 254
    goto :goto_2

    .line 255
    :cond_5
    sget-object v6, Lcom/google/android/inputmethod/pinyin/AccessPointsOrder;->KNOWN_IDS:[Ljava/lang/String;

    array-length v7, v6

    const/4 v9, 0x0

    :goto_4
    if-ge v9, v7, :cond_8

    aget-object v10, v6, v9

    .line 256
    invoke-static {v5, v10}, Lcom/google/android/inputmethod/pinyin/AccessPointsOrder;->indexOf(Ljava/util/List;Ljava/lang/String;)I

    move-result v11

    if-ltz v11, :cond_6

    goto :goto_6

    .line 257
    :cond_6
    if-nez v4, :cond_7

    .line 258
    invoke-static {v10}, Lcom/google/android/inputmethod/pinyin/AccessPointsOrder;->isDefaultPinned(Ljava/lang/String;)Z

    move-result v11

    if-eqz v11, :cond_7

    if-eqz v3, :cond_7

    const/4 v11, 0x1

    goto :goto_5

    :cond_7
    const/4 v11, 0x0

    .line 260
    :goto_5
    new-instance v12, Lcom/google/android/inputmethod/pinyin/AccessPointsOrder$Entry;

    invoke-static {v10}, Lcom/google/android/inputmethod/pinyin/AccessPointsOrder;->isDefaultOn(Ljava/lang/String;)Z

    move-result v13

    invoke-direct {v12, v10, v13, v11}, Lcom/google/android/inputmethod/pinyin/AccessPointsOrder$Entry;-><init>(Ljava/lang/String;ZZ)V

    invoke-interface {v5, v12}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    .line 255
    :goto_6
    add-int/lit8 v9, v9, 0x1

    goto :goto_4

    .line 263
    :cond_8
    nop

    .line 264
    invoke-interface {v5}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object v3

    const/4 v4, 0x0

    :goto_7
    invoke-interface {v3}, Ljava/util/Iterator;->hasNext()Z

    move-result v6

    if-eqz v6, :cond_b

    invoke-interface {v3}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v6

    check-cast v6, Lcom/google/android/inputmethod/pinyin/AccessPointsOrder$Entry;

    .line 265
    iget-boolean v7, v6, Lcom/google/android/inputmethod/pinyin/AccessPointsOrder$Entry;->pinned:Z

    if-nez v7, :cond_9

    goto :goto_7

    .line 266
    :cond_9
    const/4 v7, 0x2

    if-ge v4, v7, :cond_a

    .line 267
    add-int/lit8 v4, v4, 0x1

    goto :goto_8

    .line 269
    :cond_a
    iput-boolean v8, v6, Lcom/google/android/inputmethod/pinyin/AccessPointsOrder$Entry;->pinned:Z

    .line 271
    :goto_8
    goto :goto_7

    .line 272
    :cond_b
    invoke-interface {v5}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object v3

    :goto_9
    invoke-interface {v3}, Ljava/util/Iterator;->hasNext()Z

    move-result v4

    if-eqz v4, :cond_d

    invoke-interface {v3}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v4

    check-cast v4, Lcom/google/android/inputmethod/pinyin/AccessPointsOrder$Entry;

    .line 273
    iget-boolean v6, v4, Lcom/google/android/inputmethod/pinyin/AccessPointsOrder$Entry;->pinned:Z

    if-eqz v6, :cond_c

    iput-boolean v8, v4, Lcom/google/android/inputmethod/pinyin/AccessPointsOrder$Entry;->enabled:Z

    .line 274
    :cond_c
    goto :goto_9

    .line 277
    :cond_d
    nop

    .line 278
    invoke-interface {v5}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object v3

    const/4 v4, 0x0

    :goto_a
    invoke-interface {v3}, Ljava/util/Iterator;->hasNext()Z

    move-result v6

    if-eqz v6, :cond_10

    invoke-interface {v3}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v6

    check-cast v6, Lcom/google/android/inputmethod/pinyin/AccessPointsOrder$Entry;

    .line 279
    iget-boolean v7, v6, Lcom/google/android/inputmethod/pinyin/AccessPointsOrder$Entry;->enabled:Z

    if-nez v7, :cond_e

    goto :goto_a

    .line 280
    :cond_e
    const/4 v7, 0x4

    if-ge v4, v7, :cond_f

    .line 281
    add-int/lit8 v4, v4, 0x1

    goto :goto_b

    .line 283
    :cond_f
    iput-boolean v8, v6, Lcom/google/android/inputmethod/pinyin/AccessPointsOrder$Entry;->enabled:Z

    .line 285
    :goto_b
    goto :goto_a

    .line 286
    :cond_10
    if-nez v4, :cond_12

    .line 287
    invoke-interface {v5}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object v3

    :goto_c
    invoke-interface {v3}, Ljava/util/Iterator;->hasNext()Z

    move-result v4

    if-eqz v4, :cond_12

    invoke-interface {v3}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v4

    check-cast v4, Lcom/google/android/inputmethod/pinyin/AccessPointsOrder$Entry;

    .line 288
    iget-boolean v6, v4, Lcom/google/android/inputmethod/pinyin/AccessPointsOrder$Entry;->pinned:Z

    if-eqz v6, :cond_11

    goto :goto_c

    .line 289
    :cond_11
    iput-boolean v2, v4, Lcom/google/android/inputmethod/pinyin/AccessPointsOrder$Entry;->enabled:Z

    .line 290
    nop

    .line 294
    :cond_12
    invoke-static {v5}, Lcom/google/android/inputmethod/pinyin/AccessPointsOrder;->encode(Ljava/util/List;)Ljava/lang/String;

    move-result-object v2

    .line 295
    invoke-static {v5}, Lcom/google/android/inputmethod/pinyin/AccessPointsOrder;->encodePinned(Ljava/util/List;)Ljava/lang/String;

    move-result-object v3

    .line 296
    invoke-virtual {v2, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-nez v0, :cond_13

    invoke-static {p0, v2}, Lcom/google/android/inputmethod/pinyin/AccessPointsOrder;->writeShortcuts(Landroid/content/Context;Ljava/lang/String;)V

    .line 297
    :cond_13
    invoke-virtual {v3, v1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-nez v0, :cond_14

    invoke-static {p0, v3}, Lcom/google/android/inputmethod/pinyin/AccessPointsOrder;->writePinned(Landroid/content/Context;Ljava/lang/String;)V

    .line 298
    :cond_14
    return-object v5
.end method

.method public static normalizeNow(Landroid/content/Context;)V
    .locals 2

    .line 225
    if-nez p0, :cond_0

    return-void

    .line 227
    :cond_0
    :try_start_0
    invoke-static {p0}, Lcom/google/android/inputmethod/pinyin/AccessPointsOrder;->normalize(Landroid/content/Context;)Ljava/util/List;

    move-result-object p0

    invoke-static {p0}, Lcom/google/android/inputmethod/pinyin/AccessPointsOrder;->publishPinned(Ljava/util/List;)V
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    .line 230
    goto :goto_0

    .line 228
    :catchall_0
    move-exception p0

    .line 229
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

    .line 231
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

    .line 303
    new-instance v0, Ljava/util/ArrayList;

    invoke-direct {v0}, Ljava/util/ArrayList;-><init>()V

    .line 304
    if-eqz p0, :cond_4

    invoke-virtual {p0}, Ljava/lang/String;->isEmpty()Z

    move-result v1

    if-eqz v1, :cond_0

    goto :goto_2

    .line 305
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

    .line 306
    const-string v5, ":"

    invoke-virtual {v4, v5}, Ljava/lang/String;->split(Ljava/lang/String;)[Ljava/lang/String;

    move-result-object v4

    .line 307
    array-length v5, v4

    const/4 v6, 0x2

    if-eq v5, v6, :cond_1

    goto :goto_1

    .line 308
    :cond_1
    aget-object v5, v4, v2

    .line 309
    invoke-virtual {v5}, Ljava/lang/String;->isEmpty()Z

    move-result v6

    if-eqz v6, :cond_2

    goto :goto_1

    .line 310
    :cond_2
    new-instance v6, Lcom/google/android/inputmethod/pinyin/AccessPointsOrder$Entry;

    const-string v7, "1"

    const/4 v8, 0x1

    aget-object v4, v4, v8

    invoke-virtual {v7, v4}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v4

    invoke-direct {v6, v5, v4}, Lcom/google/android/inputmethod/pinyin/AccessPointsOrder$Entry;-><init>(Ljava/lang/String;Z)V

    invoke-interface {v0, v6}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    .line 305
    :goto_1
    add-int/lit8 v3, v3, 0x1

    goto :goto_0

    .line 312
    :cond_3
    return-object v0

    .line 304
    :cond_4
    :goto_2
    return-object v0
.end method

.method private static parsePinned(Ljava/lang/String;)Ljava/util/Set;
    .locals 5
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/lang/String;",
            ")",
            "Ljava/util/Set<",
            "Ljava/lang/String;",
            ">;"
        }
    .end annotation

    .line 316
    new-instance v0, Ljava/util/HashSet;

    invoke-direct {v0}, Ljava/util/HashSet;-><init>()V

    .line 317
    if-eqz p0, :cond_3

    invoke-virtual {p0}, Ljava/lang/String;->isEmpty()Z

    move-result v1

    if-eqz v1, :cond_0

    goto :goto_1

    .line 318
    :cond_0
    const-string v1, "\\|"

    invoke-virtual {p0, v1}, Ljava/lang/String;->split(Ljava/lang/String;)[Ljava/lang/String;

    move-result-object p0

    array-length v1, p0

    const/4 v2, 0x0

    :goto_0
    if-ge v2, v1, :cond_2

    aget-object v3, p0, v2

    .line 319
    invoke-virtual {v3}, Ljava/lang/String;->isEmpty()Z

    move-result v4

    if-nez v4, :cond_1

    invoke-interface {v0, v3}, Ljava/util/Set;->add(Ljava/lang/Object;)Z

    .line 318
    :cond_1
    add-int/lit8 v2, v2, 0x1

    goto :goto_0

    .line 321
    :cond_2
    return-object v0

    .line 317
    :cond_3
    :goto_1
    return-object v0
.end method

.method private static publishPinned(Ljava/util/List;)V
    .locals 3
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/util/List<",
            "Lcom/google/android/inputmethod/pinyin/AccessPointsOrder$Entry;",
            ">;)V"
        }
    .end annotation

    .line 195
    new-instance v0, Ljava/util/ArrayList;

    invoke-direct {v0}, Ljava/util/ArrayList;-><init>()V

    .line 196
    invoke-interface {p0}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object p0

    :goto_0
    invoke-interface {p0}, Ljava/util/Iterator;->hasNext()Z

    move-result v1

    if-eqz v1, :cond_1

    invoke-interface {p0}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Lcom/google/android/inputmethod/pinyin/AccessPointsOrder$Entry;

    .line 197
    iget-boolean v2, v1, Lcom/google/android/inputmethod/pinyin/AccessPointsOrder$Entry;->pinned:Z

    if-eqz v2, :cond_0

    iget-object v1, v1, Lcom/google/android/inputmethod/pinyin/AccessPointsOrder$Entry;->id:Ljava/lang/String;

    invoke-interface {v0, v1}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    .line 198
    :cond_0
    goto :goto_0

    .line 199
    :cond_1
    invoke-static {v0}, Ljava/util/Collections;->unmodifiableList(Ljava/util/List;)Ljava/util/List;

    move-result-object p0

    sput-object p0, Lcom/google/android/inputmethod/pinyin/AccessPointsOrder;->pinnedSnapshot:Ljava/util/List;

    .line 200
    return-void
.end method

.method static readLegacyToggle(Landroid/content/Context;)Z
    .locals 3

    .line 408
    const/4 v0, 0x1

    :try_start_0
    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    .line 409
    invoke-virtual {p0}, Landroid/content/Context;->getPackageName()Ljava/lang/String;

    move-result-object v2

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    const-string v2, "_preferences"

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    .line 408
    const/4 v2, 0x0

    invoke-virtual {p0, v1, v2}, Landroid/content/Context;->getSharedPreferences(Ljava/lang/String;I)Landroid/content/SharedPreferences;

    move-result-object p0

    const-string v1, "show_simplified_traditional_header_toggle"

    .line 411
    invoke-interface {p0, v1, v0}, Landroid/content/SharedPreferences;->getBoolean(Ljava/lang/String;Z)Z

    move-result p0
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    .line 408
    return p0

    .line 412
    :catchall_0
    move-exception p0

    .line 413
    return v0
.end method

.method private static readPinned(Landroid/content/Context;)Ljava/lang/String;
    .locals 3

    .line 398
    const/4 v0, 0x0

    :try_start_0
    const-string v1, "floating_keyboard_preferences"

    const/4 v2, 0x0

    invoke-virtual {p0, v1, v2}, Landroid/content/Context;->getSharedPreferences(Ljava/lang/String;I)Landroid/content/SharedPreferences;

    move-result-object p0

    const-string v1, "pinned"

    .line 399
    invoke-interface {p0, v1, v0}, Landroid/content/SharedPreferences;->getString(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object p0
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    .line 398
    return-object p0

    .line 400
    :catchall_0
    move-exception p0

    .line 401
    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    const-string v2, "pinned preferences unreadable: "

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1, p0}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    move-result-object p0

    invoke-virtual {p0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p0

    const-string v1, "AccessPointsOrder"

    invoke-static {v1, p0}, Landroid/util/Log;->i(Ljava/lang/String;Ljava/lang/String;)I

    .line 402
    return-object v0
.end method

.method private static readShortcuts(Landroid/content/Context;)Ljava/lang/String;
    .locals 3

    .line 388
    const/4 v0, 0x0

    :try_start_0
    const-string v1, "floating_keyboard_preferences"

    const/4 v2, 0x0

    invoke-virtual {p0, v1, v2}, Landroid/content/Context;->getSharedPreferences(Ljava/lang/String;I)Landroid/content/SharedPreferences;

    move-result-object p0

    const-string v1, "shortcuts"

    .line 389
    invoke-interface {p0, v1, v0}, Landroid/content/SharedPreferences;->getString(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object p0
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    .line 388
    return-object p0

    .line 390
    :catchall_0
    move-exception p0

    .line 391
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

    .line 392
    return-object v0
.end method

.method public static refreshHeaderPins(Landroid/content/Context;)V
    .locals 2

    .line 185
    if-nez p0, :cond_0

    return-void

    .line 187
    :cond_0
    :try_start_0
    invoke-static {p0}, Lcom/google/android/inputmethod/pinyin/AccessPointsOrder;->normalize(Landroid/content/Context;)Ljava/util/List;

    move-result-object p0

    invoke-static {p0}, Lcom/google/android/inputmethod/pinyin/AccessPointsOrder;->publishPinned(Ljava/util/List;)V
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    .line 190
    goto :goto_0

    .line 188
    :catchall_0
    move-exception p0

    .line 189
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    const-string v1, "pinned refresh failed: "

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0, p0}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    move-result-object p0

    invoke-virtual {p0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p0

    const-string v0, "AccessPointsOrder"

    invoke-static {v0, p0}, Landroid/util/Log;->i(Ljava/lang/String;Ljava/lang/String;)I

    .line 191
    :goto_0
    invoke-static {}, Lcom/google/android/inputmethod/pinyin/SimplifiedTraditionalToggleKeyView;->refreshAllPins()V

    .line 192
    return-void
.end method

.method public static registerEntry(Ljava/lang/Object;)V
    .locals 3

    .line 163
    if-nez p0, :cond_0

    return-void

    .line 165
    :cond_0
    :try_start_0
    invoke-static {p0}, Lcom/google/android/inputmethod/pinyin/AccessPointsOrder;->idOf(Ljava/lang/Object;)Ljava/lang/String;

    move-result-object v0

    .line 166
    if-nez v0, :cond_1

    return-void

    .line 167
    :cond_1
    new-instance v1, Ljava/util/HashMap;

    sget-object v2, Lcom/google/android/inputmethod/pinyin/AccessPointsOrder;->registeredEntries:Ljava/util/Map;

    invoke-direct {v1, v2}, Ljava/util/HashMap;-><init>(Ljava/util/Map;)V

    .line 168
    invoke-interface {v1, v0, p0}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 169
    invoke-static {v1}, Ljava/util/Collections;->unmodifiableMap(Ljava/util/Map;)Ljava/util/Map;

    move-result-object p0

    sput-object p0, Lcom/google/android/inputmethod/pinyin/AccessPointsOrder;->registeredEntries:Ljava/util/Map;
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    .line 172
    goto :goto_0

    .line 170
    :catchall_0
    move-exception p0

    .line 171
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    const-string v1, "entry registration skipped: "

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0, p0}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    move-result-object p0

    invoke-virtual {p0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p0

    const-string v0, "AccessPointsOrder"

    invoke-static {v0, p0}, Landroid/util/Log;->i(Ljava/lang/String;Ljava/lang/String;)I

    .line 173
    :goto_0
    return-void
.end method

.method private static writePinned(Landroid/content/Context;Ljava/lang/String;)V
    .locals 2

    .line 377
    :try_start_0
    const-string v0, "floating_keyboard_preferences"

    const/4 v1, 0x0

    invoke-virtual {p0, v0, v1}, Landroid/content/Context;->getSharedPreferences(Ljava/lang/String;I)Landroid/content/SharedPreferences;

    move-result-object p0

    .line 378
    invoke-interface {p0}, Landroid/content/SharedPreferences;->edit()Landroid/content/SharedPreferences$Editor;

    move-result-object p0

    const-string v0, "pinned"

    .line 379
    invoke-interface {p0, v0, p1}, Landroid/content/SharedPreferences$Editor;->putString(Ljava/lang/String;Ljava/lang/String;)Landroid/content/SharedPreferences$Editor;

    move-result-object p0

    .line 380
    invoke-interface {p0}, Landroid/content/SharedPreferences$Editor;->apply()V
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    .line 383
    goto :goto_0

    .line 381
    :catchall_0
    move-exception p0

    .line 382
    new-instance p1, Ljava/lang/StringBuilder;

    invoke-direct {p1}, Ljava/lang/StringBuilder;-><init>()V

    const-string v0, "pinned preferences unwritable: "

    invoke-virtual {p1, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p1

    invoke-virtual {p1, p0}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    move-result-object p0

    invoke-virtual {p0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p0

    const-string p1, "AccessPointsOrder"

    invoke-static {p1, p0}, Landroid/util/Log;->i(Ljava/lang/String;Ljava/lang/String;)I

    .line 384
    :goto_0
    return-void
.end method

.method private static writeShortcuts(Landroid/content/Context;Ljava/lang/String;)V
    .locals 2

    .line 366
    :try_start_0
    const-string v0, "floating_keyboard_preferences"

    const/4 v1, 0x0

    invoke-virtual {p0, v0, v1}, Landroid/content/Context;->getSharedPreferences(Ljava/lang/String;I)Landroid/content/SharedPreferences;

    move-result-object p0

    .line 367
    invoke-interface {p0}, Landroid/content/SharedPreferences;->edit()Landroid/content/SharedPreferences$Editor;

    move-result-object p0

    const-string v0, "shortcuts"

    .line 368
    invoke-interface {p0, v0, p1}, Landroid/content/SharedPreferences$Editor;->putString(Ljava/lang/String;Ljava/lang/String;)Landroid/content/SharedPreferences$Editor;

    move-result-object p0

    .line 369
    invoke-interface {p0}, Landroid/content/SharedPreferences$Editor;->apply()V
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    .line 372
    goto :goto_0

    .line 370
    :catchall_0
    move-exception p0

    .line 371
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

    .line 373
    :goto_0
    return-void
.end method
