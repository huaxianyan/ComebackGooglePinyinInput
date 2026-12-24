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


# static fields
.field public static final MAX_BACKUP_BYTES:J = 0x4000000L


# direct methods
.method private constructor <init>()V
    .locals 0

    .line 23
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

    .line 67
    invoke-static {p0}, Lcom/google/android/inputmethod/pinyin/dictsafety/DictionaryBackupText;->parseWithCounts([B)Lcom/google/android/inputmethod/pinyin/dictsafety/DictionaryBackupText$Parsed;

    move-result-object p0

    iget-object p0, p0, Lcom/google/android/inputmethod/pinyin/dictsafety/DictionaryBackupText$Parsed;->entries:Ljava/util/List;

    return-object p0
.end method

.method public static parseWithCounts([B)Lcom/google/android/inputmethod/pinyin/dictsafety/DictionaryBackupText$Parsed;
    .locals 11

    .line 72
    new-instance v0, Ljava/util/ArrayList;

    invoke-direct {v0}, Ljava/util/ArrayList;-><init>()V

    .line 73
    nop

    .line 74
    const/4 v1, 0x0

    if-eqz p0, :cond_a

    array-length v2, p0

    if-nez v2, :cond_0

    goto/16 :goto_3

    .line 77
    :cond_0
    :try_start_0
    new-instance v2, Ljava/lang/String;

    const-string v3, "UTF-16LE"

    invoke-direct {v2, p0, v3}, Ljava/lang/String;-><init>([BLjava/lang/String;)V
    :try_end_0
    .catch Ljava/io/UnsupportedEncodingException; {:try_start_0 .. :try_end_0} :catch_1

    .line 80
    nop

    .line 81
    const-string p0, "\ufeff"

    invoke-virtual {v2, p0}, Ljava/lang/String;->startsWith(Ljava/lang/String;)Z

    move-result p0

    const/4 v3, 0x1

    if-eqz p0, :cond_1

    invoke-virtual {v2, v3}, Ljava/lang/String;->substring(I)Ljava/lang/String;

    move-result-object v2

    .line 82
    :cond_1
    new-instance p0, Ljava/util/HashSet;

    invoke-direct {p0}, Ljava/util/HashSet;-><init>()V

    .line 83
    const/4 v4, 0x0

    const/4 v5, 0x0

    .line 84
    :goto_0
    invoke-virtual {v2}, Ljava/lang/String;->length()I

    move-result v6

    if-ge v4, v6, :cond_9

    .line 85
    const/16 v6, 0xa

    invoke-virtual {v2, v6, v4}, Ljava/lang/String;->indexOf(II)I

    move-result v6

    .line 86
    if-gez v6, :cond_2

    invoke-virtual {v2}, Ljava/lang/String;->length()I

    move-result v6

    .line 87
    :cond_2
    invoke-virtual {v2, v4, v6}, Ljava/lang/String;->substring(II)Ljava/lang/String;

    move-result-object v4

    const-string v7, "\r"

    const-string v8, ""

    invoke-virtual {v4, v7, v8}, Ljava/lang/String;->replace(Ljava/lang/CharSequence;Ljava/lang/CharSequence;)Ljava/lang/String;

    move-result-object v4

    .line 88
    add-int/2addr v6, v3

    .line 89
    invoke-virtual {v4}, Ljava/lang/String;->isEmpty()Z

    move-result v7

    if-nez v7, :cond_8

    invoke-virtual {v4, v1}, Ljava/lang/String;->charAt(I)C

    move-result v7

    const/16 v8, 0x23

    if-ne v7, v8, :cond_3

    goto/16 :goto_2

    .line 90
    :cond_3
    const-string v7, "\t"

    invoke-virtual {v4, v7}, Ljava/lang/String;->split(Ljava/lang/String;)[Ljava/lang/String;

    move-result-object v4

    .line 91
    array-length v8, v4

    const/4 v9, 0x3

    if-ge v8, v9, :cond_4

    .line 92
    add-int/lit8 v5, v5, 0x1

    .line 93
    move v4, v6

    goto :goto_0

    .line 95
    :cond_4
    aget-object v8, v4, v1

    invoke-virtual {v8}, Ljava/lang/String;->trim()Ljava/lang/String;

    move-result-object v8

    .line 96
    const/4 v9, 0x2

    aget-object v9, v4, v9

    invoke-virtual {v9}, Ljava/lang/String;->trim()Ljava/lang/String;

    move-result-object v9

    .line 99
    :try_start_1
    aget-object v4, v4, v3

    invoke-virtual {v4}, Ljava/lang/String;->trim()Ljava/lang/String;

    move-result-object v4

    invoke-static {v4}, Ljava/lang/Integer;->parseInt(Ljava/lang/String;)I

    move-result v4
    :try_end_1
    .catch Ljava/lang/NumberFormatException; {:try_start_1 .. :try_end_1} :catch_0

    .line 103
    nop

    .line 104
    invoke-virtual {v8}, Ljava/lang/String;->isEmpty()Z

    move-result v10

    if-nez v10, :cond_7

    invoke-virtual {v9}, Ljava/lang/String;->isEmpty()Z

    move-result v10

    if-nez v10, :cond_7

    if-gtz v4, :cond_5

    goto :goto_1

    .line 108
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

    .line 109
    add-int/lit8 v5, v5, 0x1

    .line 110
    move v4, v6

    goto/16 :goto_0

    .line 112
    :cond_6
    new-instance v7, Lcom/google/android/inputmethod/pinyin/dictsafety/DictionaryBackupText$Entry;

    invoke-direct {v7, v8, v9, v4}, Lcom/google/android/inputmethod/pinyin/dictsafety/DictionaryBackupText$Entry;-><init>(Ljava/lang/String;Ljava/lang/String;I)V

    invoke-interface {v0, v7}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    .line 113
    goto :goto_2

    .line 105
    :cond_7
    :goto_1
    add-int/lit8 v5, v5, 0x1

    .line 106
    move v4, v6

    goto/16 :goto_0

    .line 100
    :catch_0
    move-exception v4

    .line 101
    add-int/lit8 v5, v5, 0x1

    .line 102
    move v4, v6

    goto/16 :goto_0

    .line 84
    :cond_8
    :goto_2
    move v4, v6

    goto/16 :goto_0

    .line 114
    :cond_9
    new-instance p0, Lcom/google/android/inputmethod/pinyin/dictsafety/DictionaryBackupText$Parsed;

    invoke-direct {p0, v0, v5}, Lcom/google/android/inputmethod/pinyin/dictsafety/DictionaryBackupText$Parsed;-><init>(Ljava/util/List;I)V

    return-object p0

    .line 78
    :catch_1
    move-exception p0

    .line 79
    new-instance p0, Lcom/google/android/inputmethod/pinyin/dictsafety/DictionaryBackupText$Parsed;

    invoke-direct {p0, v0, v1}, Lcom/google/android/inputmethod/pinyin/dictsafety/DictionaryBackupText$Parsed;-><init>(Ljava/util/List;I)V

    return-object p0

    .line 74
    :cond_a
    :goto_3
    new-instance p0, Lcom/google/android/inputmethod/pinyin/dictsafety/DictionaryBackupText$Parsed;

    invoke-direct {p0, v0, v1}, Lcom/google/android/inputmethod/pinyin/dictsafety/DictionaryBackupText$Parsed;-><init>(Ljava/util/List;I)V

    return-object p0
.end method

.method public static readLimited(Ljava/io/InputStream;)[B
    .locals 8
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    .line 50
    if-eqz p0, :cond_2

    .line 51
    new-instance v0, Ljava/io/ByteArrayOutputStream;

    invoke-direct {v0}, Ljava/io/ByteArrayOutputStream;-><init>()V

    .line 52
    const/16 v1, 0x2000

    new-array v1, v1, [B

    .line 53
    const-wide/16 v2, 0x0

    .line 55
    :goto_0
    invoke-virtual {p0, v1}, Ljava/io/InputStream;->read([B)I

    move-result v4

    const/4 v5, -0x1

    if-eq v4, v5, :cond_1

    .line 56
    int-to-long v5, v4

    add-long/2addr v2, v5

    .line 57
    const-wide/32 v5, 0x4000000

    cmp-long v7, v2, v5

    if-gtz v7, :cond_0

    .line 60
    const/4 v5, 0x0

    invoke-virtual {v0, v1, v5, v4}, Ljava/io/ByteArrayOutputStream;->write([BII)V

    goto :goto_0

    .line 58
    :cond_0
    new-instance p0, Ljava/io/IOException;

    const-string v0, "backup exceeds 67108864 bytes"

    invoke-direct {p0, v0}, Ljava/io/IOException;-><init>(Ljava/lang/String;)V

    throw p0

    .line 62
    :cond_1
    invoke-virtual {v0}, Ljava/io/ByteArrayOutputStream;->toByteArray()[B

    move-result-object p0

    return-object p0

    .line 50
    :cond_2
    new-instance p0, Ljava/io/IOException;

    const-string v0, "backup cannot be opened"

    invoke-direct {p0, v0}, Ljava/io/IOException;-><init>(Ljava/lang/String;)V

    goto :goto_2

    :goto_1
    throw p0

    :goto_2
    goto :goto_1
.end method
