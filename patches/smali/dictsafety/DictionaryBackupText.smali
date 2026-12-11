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

    .line 20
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

    .line 48
    invoke-static {p0}, Lcom/google/android/inputmethod/pinyin/dictsafety/DictionaryBackupText;->parseWithCounts([B)Lcom/google/android/inputmethod/pinyin/dictsafety/DictionaryBackupText$Parsed;

    move-result-object p0

    iget-object p0, p0, Lcom/google/android/inputmethod/pinyin/dictsafety/DictionaryBackupText$Parsed;->entries:Ljava/util/List;

    return-object p0
.end method

.method public static parseWithCounts([B)Lcom/google/android/inputmethod/pinyin/dictsafety/DictionaryBackupText$Parsed;
    .locals 12

    .line 53
    new-instance v0, Ljava/util/ArrayList;

    invoke-direct {v0}, Ljava/util/ArrayList;-><init>()V

    .line 54
    nop

    .line 55
    const/4 v1, 0x0

    if-eqz p0, :cond_a

    array-length v2, p0

    if-nez v2, :cond_0

    goto/16 :goto_3

    .line 58
    :cond_0
    :try_start_0
    new-instance v2, Ljava/lang/String;

    const-string v3, "UTF-16LE"

    invoke-direct {v2, p0, v3}, Ljava/lang/String;-><init>([BLjava/lang/String;)V
    :try_end_0
    .catch Ljava/io/UnsupportedEncodingException; {:try_start_0 .. :try_end_0} :catch_1

    .line 61
    nop

    .line 62
    const-string p0, "\ufeff"

    invoke-virtual {v2, p0}, Ljava/lang/String;->startsWith(Ljava/lang/String;)Z

    move-result p0

    const/4 v3, 0x1

    if-eqz p0, :cond_1

    invoke-virtual {v2, v3}, Ljava/lang/String;->substring(I)Ljava/lang/String;

    move-result-object v2

    .line 63
    :cond_1
    new-instance p0, Ljava/util/HashSet;

    invoke-direct {p0}, Ljava/util/HashSet;-><init>()V

    .line 64
    const/4 v4, 0x0

    const/4 v5, 0x0

    .line 65
    :goto_0
    invoke-virtual {v2}, Ljava/lang/String;->length()I

    move-result v6

    if-ge v4, v6, :cond_9

    .line 66
    const/16 v6, 0xa

    invoke-virtual {v2, v6, v4}, Ljava/lang/String;->indexOf(II)I

    move-result v6

    .line 67
    if-gez v6, :cond_2

    invoke-virtual {v2}, Ljava/lang/String;->length()I

    move-result v6

    .line 68
    :cond_2
    invoke-virtual {v2, v4, v6}, Ljava/lang/String;->substring(II)Ljava/lang/String;

    move-result-object v4

    const-string v7, "\r"

    const-string v8, ""

    invoke-virtual {v4, v7, v8}, Ljava/lang/String;->replace(Ljava/lang/CharSequence;Ljava/lang/CharSequence;)Ljava/lang/String;

    move-result-object v4

    .line 69
    add-int/2addr v6, v3

    .line 70
    invoke-virtual {v4}, Ljava/lang/String;->isEmpty()Z

    move-result v7

    if-nez v7, :cond_8

    invoke-virtual {v4, v1}, Ljava/lang/String;->charAt(I)C

    move-result v7

    const/16 v8, 0x23

    if-ne v7, v8, :cond_3

    goto/16 :goto_2

    .line 71
    :cond_3
    const-string v7, "\t"

    invoke-virtual {v4, v7}, Ljava/lang/String;->split(Ljava/lang/String;)[Ljava/lang/String;

    move-result-object v4

    .line 72
    array-length v8, v4

    const/4 v9, 0x3

    if-ge v8, v9, :cond_4

    .line 73
    add-int/lit8 v5, v5, 0x1

    .line 74
    move v4, v6

    goto :goto_0

    .line 76
    :cond_4
    aget-object v8, v4, v1

    invoke-virtual {v8}, Ljava/lang/String;->trim()Ljava/lang/String;

    move-result-object v8

    .line 77
    const/4 v9, 0x2

    aget-object v10, v4, v9

    invoke-virtual {v10}, Ljava/lang/String;->trim()Ljava/lang/String;

    move-result-object v10

    .line 80
    :try_start_1
    aget-object v4, v4, v3

    invoke-virtual {v4}, Ljava/lang/String;->trim()Ljava/lang/String;

    move-result-object v4

    invoke-static {v4}, Ljava/lang/Integer;->parseInt(Ljava/lang/String;)I

    move-result v4
    :try_end_1
    .catch Ljava/lang/NumberFormatException; {:try_start_1 .. :try_end_1} :catch_0

    .line 84
    nop

    .line 85
    invoke-virtual {v8}, Ljava/lang/String;->length()I

    move-result v11

    invoke-virtual {v8, v1, v11}, Ljava/lang/String;->codePointCount(II)I

    move-result v11

    if-lt v11, v9, :cond_7

    invoke-virtual {v10}, Ljava/lang/String;->isEmpty()Z

    move-result v9

    if-nez v9, :cond_7

    if-gtz v4, :cond_5

    goto :goto_1

    .line 89
    :cond_5
    new-instance v9, Ljava/lang/StringBuilder;

    invoke-direct {v9}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v9, v8}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v9

    invoke-virtual {v9, v7}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v7

    invoke-virtual {v7, v10}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v7

    invoke-virtual {v7}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v7

    invoke-interface {p0, v7}, Ljava/util/Set;->add(Ljava/lang/Object;)Z

    move-result v7

    if-nez v7, :cond_6

    .line 90
    add-int/lit8 v5, v5, 0x1

    .line 91
    move v4, v6

    goto/16 :goto_0

    .line 93
    :cond_6
    new-instance v7, Lcom/google/android/inputmethod/pinyin/dictsafety/DictionaryBackupText$Entry;

    invoke-direct {v7, v8, v10, v4}, Lcom/google/android/inputmethod/pinyin/dictsafety/DictionaryBackupText$Entry;-><init>(Ljava/lang/String;Ljava/lang/String;I)V

    invoke-interface {v0, v7}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    .line 94
    goto :goto_2

    .line 86
    :cond_7
    :goto_1
    add-int/lit8 v5, v5, 0x1

    .line 87
    move v4, v6

    goto/16 :goto_0

    .line 81
    :catch_0
    move-exception v4

    .line 82
    add-int/lit8 v5, v5, 0x1

    .line 83
    move v4, v6

    goto/16 :goto_0

    .line 65
    :cond_8
    :goto_2
    move v4, v6

    goto/16 :goto_0

    .line 95
    :cond_9
    new-instance p0, Lcom/google/android/inputmethod/pinyin/dictsafety/DictionaryBackupText$Parsed;

    invoke-direct {p0, v0, v5}, Lcom/google/android/inputmethod/pinyin/dictsafety/DictionaryBackupText$Parsed;-><init>(Ljava/util/List;I)V

    return-object p0

    .line 59
    :catch_1
    move-exception p0

    .line 60
    new-instance p0, Lcom/google/android/inputmethod/pinyin/dictsafety/DictionaryBackupText$Parsed;

    invoke-direct {p0, v0, v1}, Lcom/google/android/inputmethod/pinyin/dictsafety/DictionaryBackupText$Parsed;-><init>(Ljava/util/List;I)V

    return-object p0

    .line 55
    :cond_a
    :goto_3
    new-instance p0, Lcom/google/android/inputmethod/pinyin/dictsafety/DictionaryBackupText$Parsed;

    invoke-direct {p0, v0, v1}, Lcom/google/android/inputmethod/pinyin/dictsafety/DictionaryBackupText$Parsed;-><init>(Ljava/util/List;I)V

    return-object p0
.end method
