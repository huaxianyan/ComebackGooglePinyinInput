.class public final Lcom/google/android/inputmethod/pinyin/dictsafety/DictionaryBackupText;
.super Ljava/lang/Object;
.source "DictionaryBackupText.java"


# annotations
.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Lcom/google/android/inputmethod/pinyin/dictsafety/DictionaryBackupText$Parsed;,
        Lcom/google/android/inputmethod/pinyin/dictsafety/DictionaryBackupText$Entry;
    }
.end annotation


# direct methods
.method private constructor <init>()V
    .locals 0

    .line 19
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method

.method public static parse([B)Ljava/util/List;
    .locals 0
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "([B)",
            "Ljava/util/List<",
            "Lcom/google/android/inputmethod/pinyin/dictsafety/DictionaryBackupText$Entry;",
            ">;"
        }
    .end annotation

    .line 47
    invoke-static {p0}, Lcom/google/android/inputmethod/pinyin/dictsafety/DictionaryBackupText;->parseWithCounts([B)Lcom/google/android/inputmethod/pinyin/dictsafety/DictionaryBackupText$Parsed;

    move-result-object p0

    iget-object p0, p0, Lcom/google/android/inputmethod/pinyin/dictsafety/DictionaryBackupText$Parsed;->entries:Ljava/util/List;

    return-object p0
.end method

.method public static parseWithCounts([B)Lcom/google/android/inputmethod/pinyin/dictsafety/DictionaryBackupText$Parsed;
    .locals 11

    .line 52
    new-instance v0, Ljava/util/ArrayList;

    invoke-direct {v0}, Ljava/util/ArrayList;-><init>()V

    .line 53
    nop

    .line 54
    const/4 v1, 0x0

    if-eqz p0, :cond_a

    array-length v2, p0

    if-nez v2, :cond_0

    goto/16 :goto_3

    .line 57
    :cond_0
    :try_start_0
    new-instance v2, Ljava/lang/String;

    const-string v3, "UTF-16LE"

    invoke-direct {v2, p0, v3}, Ljava/lang/String;-><init>([BLjava/lang/String;)V
    :try_end_0
    .catch Ljava/io/UnsupportedEncodingException; {:try_start_0 .. :try_end_0} :catch_1

    .line 60
    nop

    .line 61
    const-string p0, "\ufeff"

    invoke-virtual {v2, p0}, Ljava/lang/String;->startsWith(Ljava/lang/String;)Z

    move-result p0

    const/4 v3, 0x1

    if-eqz p0, :cond_1

    invoke-virtual {v2, v3}, Ljava/lang/String;->substring(I)Ljava/lang/String;

    move-result-object v2

    .line 62
    :cond_1
    new-instance p0, Ljava/util/HashSet;

    invoke-direct {p0}, Ljava/util/HashSet;-><init>()V

    .line 63
    const/4 v4, 0x0

    const/4 v5, 0x0

    .line 64
    :goto_0
    invoke-virtual {v2}, Ljava/lang/String;->length()I

    move-result v6

    if-ge v4, v6, :cond_9

    .line 65
    const/16 v6, 0xa

    invoke-virtual {v2, v6, v4}, Ljava/lang/String;->indexOf(II)I

    move-result v6

    .line 66
    if-gez v6, :cond_2

    invoke-virtual {v2}, Ljava/lang/String;->length()I

    move-result v6

    .line 67
    :cond_2
    invoke-virtual {v2, v4, v6}, Ljava/lang/String;->substring(II)Ljava/lang/String;

    move-result-object v4

    const-string v7, "\r"

    const-string v8, ""

    invoke-virtual {v4, v7, v8}, Ljava/lang/String;->replace(Ljava/lang/CharSequence;Ljava/lang/CharSequence;)Ljava/lang/String;

    move-result-object v4

    .line 68
    add-int/2addr v6, v3

    .line 69
    invoke-virtual {v4}, Ljava/lang/String;->isEmpty()Z

    move-result v7

    if-nez v7, :cond_8

    invoke-virtual {v4, v1}, Ljava/lang/String;->charAt(I)C

    move-result v7

    const/16 v8, 0x23

    if-ne v7, v8, :cond_3

    goto/16 :goto_2

    .line 70
    :cond_3
    const-string v7, "\t"

    invoke-virtual {v4, v7}, Ljava/lang/String;->split(Ljava/lang/String;)[Ljava/lang/String;

    move-result-object v4

    .line 71
    array-length v8, v4

    const/4 v9, 0x3

    if-ge v8, v9, :cond_4

    .line 72
    add-int/lit8 v5, v5, 0x1

    .line 73
    move v4, v6

    goto :goto_0

    .line 75
    :cond_4
    aget-object v8, v4, v1

    invoke-virtual {v8}, Ljava/lang/String;->trim()Ljava/lang/String;

    move-result-object v8

    .line 76
    const/4 v9, 0x2

    aget-object v9, v4, v9

    invoke-virtual {v9}, Ljava/lang/String;->trim()Ljava/lang/String;

    move-result-object v9

    .line 79
    :try_start_1
    aget-object v4, v4, v3

    invoke-virtual {v4}, Ljava/lang/String;->trim()Ljava/lang/String;

    move-result-object v4

    invoke-static {v4}, Ljava/lang/Integer;->parseInt(Ljava/lang/String;)I

    move-result v4
    :try_end_1
    .catch Ljava/lang/NumberFormatException; {:try_start_1 .. :try_end_1} :catch_0

    .line 83
    nop

    .line 84
    invoke-virtual {v8}, Ljava/lang/String;->isEmpty()Z

    move-result v10

    if-nez v10, :cond_7

    invoke-virtual {v9}, Ljava/lang/String;->isEmpty()Z

    move-result v10

    if-nez v10, :cond_7

    if-gtz v4, :cond_5

    goto :goto_1

    .line 88
    :cond_5
    new-instance v10, Ljava/lang/StringBuilder;

    invoke-direct {v10}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v10, v8}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v10

    invoke-virtual {v10, v7}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v7

    invoke-virtual {v7, v9}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v7

    invoke-virtual {v7}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v7

    invoke-interface {p0, v7}, Ljava/util/Set;->add(Ljava/lang/Object;)Z

    move-result v7

    if-nez v7, :cond_6

    .line 89
    add-int/lit8 v5, v5, 0x1

    .line 90
    move v4, v6

    goto/16 :goto_0

    .line 92
    :cond_6
    new-instance v7, Lcom/google/android/inputmethod/pinyin/dictsafety/DictionaryBackupText$Entry;

    invoke-direct {v7, v8, v9, v4}, Lcom/google/android/inputmethod/pinyin/dictsafety/DictionaryBackupText$Entry;-><init>(Ljava/lang/String;Ljava/lang/String;I)V

    invoke-interface {v0, v7}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    .line 93
    goto :goto_2

    .line 85
    :cond_7
    :goto_1
    add-int/lit8 v5, v5, 0x1

    .line 86
    move v4, v6

    goto/16 :goto_0

    .line 80
    :catch_0
    move-exception v4

    .line 81
    add-int/lit8 v5, v5, 0x1

    .line 82
    move v4, v6

    goto/16 :goto_0

    .line 64
    :cond_8
    :goto_2
    move v4, v6

    goto/16 :goto_0

    .line 94
    :cond_9
    new-instance p0, Lcom/google/android/inputmethod/pinyin/dictsafety/DictionaryBackupText$Parsed;

    invoke-direct {p0, v0, v5}, Lcom/google/android/inputmethod/pinyin/dictsafety/DictionaryBackupText$Parsed;-><init>(Ljava/util/List;I)V

    return-object p0

    .line 58
    :catch_1
    move-exception p0

    .line 59
    new-instance p0, Lcom/google/android/inputmethod/pinyin/dictsafety/DictionaryBackupText$Parsed;

    invoke-direct {p0, v0, v1}, Lcom/google/android/inputmethod/pinyin/dictsafety/DictionaryBackupText$Parsed;-><init>(Ljava/util/List;I)V

    return-object p0

    .line 54
    :cond_a
    :goto_3
    new-instance p0, Lcom/google/android/inputmethod/pinyin/dictsafety/DictionaryBackupText$Parsed;

    invoke-direct {p0, v0, v1}, Lcom/google/android/inputmethod/pinyin/dictsafety/DictionaryBackupText$Parsed;-><init>(Ljava/util/List;I)V

    return-object p0
.end method
