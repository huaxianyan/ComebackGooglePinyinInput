.class final Lcom/google/android/inputmethod/pinyin/dictsafety/DictionaryFileSnapshot;
.super Ljava/lang/Object;
.source "DictionaryFileSnapshot.java"


# static fields
.field private static final KEEP:I = 0x3

.field private static final PREFIX:Ljava/lang/String; = "file-"

.field private static final SUFFIX:Ljava/lang/String; = ".gz"


# instance fields
.field private final context:Landroid/content/Context;

.field private final kind:Lcom/google/android/inputmethod/pinyin/dictsafety/DictionarySafetyKind;


# direct methods
.method constructor <init>(Landroid/content/Context;Lcom/google/android/inputmethod/pinyin/dictsafety/DictionarySafetyKind;)V
    .locals 0

    .line 36
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 37
    iput-object p1, p0, Lcom/google/android/inputmethod/pinyin/dictsafety/DictionaryFileSnapshot;->context:Landroid/content/Context;

    .line 38
    iput-object p2, p0, Lcom/google/android/inputmethod/pinyin/dictsafety/DictionaryFileSnapshot;->kind:Lcom/google/android/inputmethod/pinyin/dictsafety/DictionarySafetyKind;

    .line 39
    return-void
.end method

.method private static closeQuietly(Ljava/io/Closeable;)V
    .locals 0

    .line 218
    if-nez p0, :cond_0

    return-void

    .line 220
    :cond_0
    :try_start_0
    invoke-interface {p0}, Ljava/io/Closeable;->close()V
    :try_end_0
    .catch Ljava/io/IOException; {:try_start_0 .. :try_end_0} :catch_0

    .line 223
    goto :goto_0

    .line 221
    :catch_0
    move-exception p0

    .line 224
    :goto_0
    return-void
.end method

.method private directory()Ljava/io/File;
    .locals 3

    .line 42
    new-instance v0, Ljava/io/File;

    iget-object v1, p0, Lcom/google/android/inputmethod/pinyin/dictsafety/DictionaryFileSnapshot;->context:Landroid/content/Context;

    invoke-virtual {v1}, Landroid/content/Context;->getFilesDir()Ljava/io/File;

    move-result-object v1

    iget-object v2, p0, Lcom/google/android/inputmethod/pinyin/dictsafety/DictionaryFileSnapshot;->kind:Lcom/google/android/inputmethod/pinyin/dictsafety/DictionarySafetyKind;

    iget-object v2, v2, Lcom/google/android/inputmethod/pinyin/dictsafety/DictionarySafetyKind;->directoryName:Ljava/lang/String;

    invoke-direct {v0, v1, v2}, Ljava/io/File;-><init>(Ljava/io/File;Ljava/lang/String;)V

    .line 43
    invoke-virtual {v0}, Ljava/io/File;->isDirectory()Z

    move-result v1

    if-nez v1, :cond_0

    invoke-virtual {v0}, Ljava/io/File;->mkdirs()Z

    move-result v1

    if-nez v1, :cond_0

    const/4 v0, 0x0

    return-object v0

    .line 44
    :cond_0
    return-object v0
.end method

.method private load(Ljava/io/File;)[B
    .locals 5

    .line 202
    nop

    .line 204
    const/4 v0, 0x0

    :try_start_0
    new-instance v1, Ljava/util/zip/GZIPInputStream;

    new-instance v2, Ljava/io/FileInputStream;

    invoke-direct {v2, p1}, Ljava/io/FileInputStream;-><init>(Ljava/io/File;)V

    invoke-direct {v1, v2}, Ljava/util/zip/GZIPInputStream;-><init>(Ljava/io/InputStream;)V
    :try_end_0
    .catch Ljava/io/IOException; {:try_start_0 .. :try_end_0} :catch_1
    .catchall {:try_start_0 .. :try_end_0} :catchall_1

    .line 205
    :try_start_1
    new-instance p1, Ljava/io/ByteArrayOutputStream;

    invoke-direct {p1}, Ljava/io/ByteArrayOutputStream;-><init>()V

    .line 206
    const/16 v2, 0x2000

    new-array v2, v2, [B

    .line 208
    :goto_0
    invoke-virtual {v1, v2}, Ljava/io/InputStream;->read([B)I

    move-result v3

    const/4 v4, -0x1

    if-eq v3, v4, :cond_0

    const/4 v4, 0x0

    invoke-virtual {p1, v2, v4, v3}, Ljava/io/ByteArrayOutputStream;->write([BII)V

    goto :goto_0

    .line 209
    :cond_0
    invoke-virtual {p1}, Ljava/io/ByteArrayOutputStream;->toByteArray()[B

    move-result-object p1
    :try_end_1
    .catch Ljava/io/IOException; {:try_start_1 .. :try_end_1} :catch_0
    .catchall {:try_start_1 .. :try_end_1} :catchall_0

    .line 213
    invoke-static {v1}, Lcom/google/android/inputmethod/pinyin/dictsafety/DictionaryFileSnapshot;->closeQuietly(Ljava/io/Closeable;)V

    .line 209
    return-object p1

    .line 213
    :catchall_0
    move-exception p1

    move-object v0, v1

    goto :goto_1

    .line 210
    :catch_0
    move-exception p1

    goto :goto_2

    .line 213
    :catchall_1
    move-exception p1

    :goto_1
    invoke-static {v0}, Lcom/google/android/inputmethod/pinyin/dictsafety/DictionaryFileSnapshot;->closeQuietly(Ljava/io/Closeable;)V

    .line 214
    throw p1

    .line 210
    :catch_1
    move-exception p1

    move-object v1, v0

    .line 211
    :goto_2
    nop

    .line 213
    invoke-static {v1}, Lcom/google/android/inputmethod/pinyin/dictsafety/DictionaryFileSnapshot;->closeQuietly(Ljava/io/Closeable;)V

    .line 211
    return-object v0
.end method

.method private prune()V
    .locals 4

    .line 194
    invoke-direct {p0}, Lcom/google/android/inputmethod/pinyin/dictsafety/DictionaryFileSnapshot;->snapshots()Ljava/util/List;

    move-result-object v0

    .line 195
    const/4 v1, 0x3

    :goto_0
    invoke-interface {v0}, Ljava/util/List;->size()I

    move-result v2

    if-ge v1, v2, :cond_1

    .line 196
    iget-object v2, p0, Lcom/google/android/inputmethod/pinyin/dictsafety/DictionaryFileSnapshot;->context:Landroid/content/Context;

    iget-object v3, p0, Lcom/google/android/inputmethod/pinyin/dictsafety/DictionaryFileSnapshot;->kind:Lcom/google/android/inputmethod/pinyin/dictsafety/DictionarySafetyKind;

    invoke-static {v2, v3}, Lcom/google/android/inputmethod/pinyin/dictsafety/DictionarySafetyGuard;->paused(Landroid/content/Context;Lcom/google/android/inputmethod/pinyin/dictsafety/DictionarySafetyKind;)Z

    move-result v2

    if-eqz v2, :cond_0

    return-void

    .line 197
    :cond_0
    invoke-interface {v0, v1}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Ljava/io/File;

    invoke-virtual {v2}, Ljava/io/File;->delete()Z

    .line 195
    add-int/lit8 v1, v1, 0x1

    goto :goto_0

    .line 199
    :cond_1
    return-void
.end method

.method private sizeOf(Ljava/io/File;)J
    .locals 5

    .line 164
    invoke-virtual {p1}, Ljava/io/File;->getName()Ljava/lang/String;

    move-result-object p1

    .line 165
    const-string v0, "file-"

    invoke-virtual {v0}, Ljava/lang/String;->length()I

    move-result v1

    const/16 v2, 0x2d

    invoke-virtual {p1, v2, v1}, Ljava/lang/String;->indexOf(II)I

    move-result v1

    .line 166
    invoke-virtual {v0}, Ljava/lang/String;->length()I

    move-result v2

    const-wide/16 v3, 0x0

    if-gt v1, v2, :cond_0

    return-wide v3

    .line 168
    :cond_0
    :try_start_0
    invoke-virtual {v0}, Ljava/lang/String;->length()I

    move-result v0

    invoke-virtual {p1, v0, v1}, Ljava/lang/String;->substring(II)Ljava/lang/String;

    move-result-object p1

    invoke-static {p1}, Ljava/lang/Long;->parseLong(Ljava/lang/String;)J

    move-result-wide v0
    :try_end_0
    .catch Ljava/lang/NumberFormatException; {:try_start_0 .. :try_end_0} :catch_0

    return-wide v0

    .line 169
    :catch_0
    move-exception p1

    .line 170
    return-wide v3
.end method

.method private snapshots()Ljava/util/List;
    .locals 7
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()",
            "Ljava/util/List<",
            "Ljava/io/File;",
            ">;"
        }
    .end annotation

    .line 175
    invoke-direct {p0}, Lcom/google/android/inputmethod/pinyin/dictsafety/DictionaryFileSnapshot;->directory()Ljava/io/File;

    move-result-object v0

    .line 176
    if-nez v0, :cond_0

    invoke-static {}, Ljava/util/Collections;->emptyList()Ljava/util/List;

    move-result-object v0

    return-object v0

    .line 177
    :cond_0
    invoke-virtual {v0}, Ljava/io/File;->listFiles()[Ljava/io/File;

    move-result-object v0

    .line 178
    if-nez v0, :cond_1

    invoke-static {}, Ljava/util/Collections;->emptyList()Ljava/util/List;

    move-result-object v0

    return-object v0

    .line 179
    :cond_1
    new-instance v1, Ljava/util/ArrayList;

    invoke-direct {v1}, Ljava/util/ArrayList;-><init>()V

    .line 180
    array-length v2, v0

    const/4 v3, 0x0

    :goto_0
    if-ge v3, v2, :cond_3

    aget-object v4, v0, v3

    .line 181
    invoke-virtual {v4}, Ljava/io/File;->getName()Ljava/lang/String;

    move-result-object v5

    const-string v6, "file-"

    invoke-virtual {v5, v6}, Ljava/lang/String;->startsWith(Ljava/lang/String;)Z

    move-result v5

    if-eqz v5, :cond_2

    invoke-virtual {v4}, Ljava/io/File;->getName()Ljava/lang/String;

    move-result-object v5

    const-string v6, ".gz"

    invoke-virtual {v5, v6}, Ljava/lang/String;->endsWith(Ljava/lang/String;)Z

    move-result v5

    if-eqz v5, :cond_2

    .line 182
    invoke-interface {v1, v4}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    .line 180
    :cond_2
    add-int/lit8 v3, v3, 0x1

    goto :goto_0

    .line 185
    :cond_3
    new-instance v0, Lcom/google/android/inputmethod/pinyin/dictsafety/DictionaryFileSnapshot$1;

    invoke-direct {v0, p0}, Lcom/google/android/inputmethod/pinyin/dictsafety/DictionaryFileSnapshot$1;-><init>(Lcom/google/android/inputmethod/pinyin/dictsafety/DictionaryFileSnapshot;)V

    invoke-static {v1, v0}, Ljava/util/Collections;->sort(Ljava/util/List;Ljava/util/Comparator;)V

    .line 190
    return-object v1
.end method


# virtual methods
.method forget()V
    .locals 2

    .line 160
    invoke-direct {p0}, Lcom/google/android/inputmethod/pinyin/dictsafety/DictionaryFileSnapshot;->snapshots()Ljava/util/List;

    move-result-object v0

    invoke-interface {v0}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object v0

    :goto_0
    invoke-interface {v0}, Ljava/util/Iterator;->hasNext()Z

    move-result v1

    if-eqz v1, :cond_0

    invoke-interface {v0}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Ljava/io/File;

    invoke-virtual {v1}, Ljava/io/File;->delete()Z

    goto :goto_0

    .line 161
    :cond_0
    return-void
.end method

.method keep([B)Z
    .locals 7

    .line 85
    const/4 v0, 0x0

    if-eqz p1, :cond_4

    array-length v1, p1

    if-nez v1, :cond_0

    goto/16 :goto_2

    .line 86
    :cond_0
    invoke-direct {p0}, Lcom/google/android/inputmethod/pinyin/dictsafety/DictionaryFileSnapshot;->directory()Ljava/io/File;

    move-result-object v1

    .line 87
    if-nez v1, :cond_1

    return v0

    .line 88
    :cond_1
    invoke-direct {p0}, Lcom/google/android/inputmethod/pinyin/dictsafety/DictionaryFileSnapshot;->snapshots()Ljava/util/List;

    move-result-object v2

    .line 89
    invoke-interface {v2}, Ljava/util/List;->isEmpty()Z

    move-result v3

    const/4 v4, 0x1

    if-nez v3, :cond_2

    .line 90
    invoke-interface {v2, v0}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Ljava/io/File;

    invoke-direct {p0, v2}, Lcom/google/android/inputmethod/pinyin/dictsafety/DictionaryFileSnapshot;->load(Ljava/io/File;)[B

    move-result-object v2

    .line 91
    if-eqz v2, :cond_2

    invoke-static {v2, p1}, Ljava/util/Arrays;->equals([B[B)Z

    move-result v2

    if-eqz v2, :cond_2

    return v4

    .line 93
    :cond_2
    iget-object v2, p0, Lcom/google/android/inputmethod/pinyin/dictsafety/DictionaryFileSnapshot;->context:Landroid/content/Context;

    iget-object v3, p0, Lcom/google/android/inputmethod/pinyin/dictsafety/DictionaryFileSnapshot;->kind:Lcom/google/android/inputmethod/pinyin/dictsafety/DictionarySafetyKind;

    invoke-static {v2, v3}, Lcom/google/android/inputmethod/pinyin/dictsafety/DictionarySafetyGuard;->paused(Landroid/content/Context;Lcom/google/android/inputmethod/pinyin/dictsafety/DictionarySafetyKind;)Z

    move-result v2

    if-eqz v2, :cond_3

    return v0

    .line 94
    :cond_3
    new-instance v2, Ljava/io/File;

    new-instance v3, Ljava/lang/StringBuilder;

    invoke-direct {v3}, Ljava/lang/StringBuilder;-><init>()V

    const-string v5, "file-"

    invoke-virtual {v3, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v3

    array-length v5, p1

    invoke-virtual {v3, v5}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v3

    const-string v5, "-"

    invoke-virtual {v3, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v3

    .line 95
    invoke-static {}, Ljava/lang/System;->currentTimeMillis()J

    move-result-wide v5

    invoke-virtual {v3, v5, v6}, Ljava/lang/StringBuilder;->append(J)Ljava/lang/StringBuilder;

    move-result-object v3

    const-string v5, ".gz"

    invoke-virtual {v3, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v3

    invoke-virtual {v3}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v3

    invoke-direct {v2, v1, v3}, Ljava/io/File;-><init>(Ljava/io/File;Ljava/lang/String;)V

    .line 96
    nop

    .line 97
    nop

    .line 99
    const/4 v1, 0x0

    :try_start_0
    new-instance v3, Ljava/io/FileOutputStream;

    invoke-direct {v3, v2}, Ljava/io/FileOutputStream;-><init>(Ljava/io/File;)V
    :try_end_0
    .catch Ljava/io/IOException; {:try_start_0 .. :try_end_0} :catch_2
    .catchall {:try_start_0 .. :try_end_0} :catchall_1

    .line 100
    :try_start_1
    new-instance v5, Ljava/util/zip/GZIPOutputStream;

    invoke-direct {v5, v3}, Ljava/util/zip/GZIPOutputStream;-><init>(Ljava/io/OutputStream;)V
    :try_end_1
    .catch Ljava/io/IOException; {:try_start_1 .. :try_end_1} :catch_1
    .catchall {:try_start_1 .. :try_end_1} :catchall_2

    .line 101
    :try_start_2
    invoke-virtual {v5, p1}, Ljava/util/zip/GZIPOutputStream;->write([B)V

    .line 102
    invoke-virtual {v5}, Ljava/util/zip/GZIPOutputStream;->finish()V
    :try_end_2
    .catch Ljava/io/IOException; {:try_start_2 .. :try_end_2} :catch_0
    .catchall {:try_start_2 .. :try_end_2} :catchall_0

    .line 107
    invoke-static {v5}, Lcom/google/android/inputmethod/pinyin/dictsafety/DictionaryFileSnapshot;->closeQuietly(Ljava/io/Closeable;)V

    .line 108
    invoke-static {v3}, Lcom/google/android/inputmethod/pinyin/dictsafety/DictionaryFileSnapshot;->closeQuietly(Ljava/io/Closeable;)V

    .line 109
    nop

    .line 110
    invoke-direct {p0}, Lcom/google/android/inputmethod/pinyin/dictsafety/DictionaryFileSnapshot;->prune()V

    .line 111
    return v4

    .line 107
    :catchall_0
    move-exception p1

    move-object v1, v5

    goto :goto_1

    .line 103
    :catch_0
    move-exception p1

    move-object v1, v5

    goto :goto_0

    :catch_1
    move-exception p1

    goto :goto_0

    .line 107
    :catchall_1
    move-exception p1

    move-object v3, v1

    goto :goto_1

    .line 103
    :catch_2
    move-exception p1

    move-object v3, v1

    .line 104
    :goto_0
    :try_start_3
    invoke-virtual {v2}, Ljava/io/File;->delete()Z
    :try_end_3
    .catchall {:try_start_3 .. :try_end_3} :catchall_2

    .line 105
    nop

    .line 107
    invoke-static {v1}, Lcom/google/android/inputmethod/pinyin/dictsafety/DictionaryFileSnapshot;->closeQuietly(Ljava/io/Closeable;)V

    .line 108
    invoke-static {v3}, Lcom/google/android/inputmethod/pinyin/dictsafety/DictionaryFileSnapshot;->closeQuietly(Ljava/io/Closeable;)V

    .line 105
    return v0

    .line 107
    :catchall_2
    move-exception p1

    :goto_1
    invoke-static {v1}, Lcom/google/android/inputmethod/pinyin/dictsafety/DictionaryFileSnapshot;->closeQuietly(Ljava/io/Closeable;)V

    .line 108
    invoke-static {v3}, Lcom/google/android/inputmethod/pinyin/dictsafety/DictionaryFileSnapshot;->closeQuietly(Ljava/io/Closeable;)V

    .line 109
    throw p1

    .line 85
    :cond_4
    :goto_2
    return v0
.end method

.method newestAtLeast(J)[B
    .locals 5

    .line 116
    invoke-direct {p0}, Lcom/google/android/inputmethod/pinyin/dictsafety/DictionaryFileSnapshot;->snapshots()Ljava/util/List;

    move-result-object v0

    invoke-interface {v0}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object v0

    :goto_0
    invoke-interface {v0}, Ljava/util/Iterator;->hasNext()Z

    move-result v1

    if-eqz v1, :cond_2

    invoke-interface {v0}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Ljava/io/File;

    .line 117
    invoke-direct {p0, v1}, Lcom/google/android/inputmethod/pinyin/dictsafety/DictionaryFileSnapshot;->sizeOf(Ljava/io/File;)J

    move-result-wide v2

    .line 118
    cmp-long v4, v2, p1

    if-gez v4, :cond_0

    goto :goto_0

    .line 119
    :cond_0
    invoke-direct {p0, v1}, Lcom/google/android/inputmethod/pinyin/dictsafety/DictionaryFileSnapshot;->load(Ljava/io/File;)[B

    move-result-object v1

    .line 120
    if-eqz v1, :cond_1

    return-object v1

    .line 121
    :cond_1
    goto :goto_0

    .line 122
    :cond_2
    const/4 p1, 0x0

    return-object p1
.end method

.method read()[B
    .locals 1

    .line 56
    :try_start_0
    invoke-virtual {p0}, Lcom/google/android/inputmethod/pinyin/dictsafety/DictionaryFileSnapshot;->readOrThrow()[B

    move-result-object v0
    :try_end_0
    .catch Ljava/io/IOException; {:try_start_0 .. :try_end_0} :catch_0

    return-object v0

    .line 57
    :catch_0
    move-exception v0

    .line 58
    const/4 v0, 0x0

    return-object v0
.end method

.method readOrThrow()[B
    .locals 5
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    .line 68
    new-instance v0, Ljava/io/File;

    iget-object v1, p0, Lcom/google/android/inputmethod/pinyin/dictsafety/DictionaryFileSnapshot;->context:Landroid/content/Context;

    invoke-virtual {v1}, Landroid/content/Context;->getFilesDir()Ljava/io/File;

    move-result-object v1

    iget-object v2, p0, Lcom/google/android/inputmethod/pinyin/dictsafety/DictionaryFileSnapshot;->kind:Lcom/google/android/inputmethod/pinyin/dictsafety/DictionarySafetyKind;

    iget-object v2, v2, Lcom/google/android/inputmethod/pinyin/dictsafety/DictionarySafetyKind;->fileName:Ljava/lang/String;

    invoke-direct {v0, v1, v2}, Ljava/io/File;-><init>(Ljava/io/File;Ljava/lang/String;)V

    .line 69
    invoke-virtual {v0}, Ljava/io/File;->isFile()Z

    move-result v1

    const/4 v2, 0x0

    if-nez v1, :cond_0

    return-object v2

    .line 70
    :cond_0
    nop

    .line 72
    :try_start_0
    new-instance v1, Ljava/io/FileInputStream;

    invoke-direct {v1, v0}, Ljava/io/FileInputStream;-><init>(Ljava/io/File;)V
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_1

    .line 73
    :try_start_1
    new-instance v2, Ljava/io/ByteArrayOutputStream;

    invoke-virtual {v0}, Ljava/io/File;->length()J

    move-result-wide v3

    long-to-int v0, v3

    invoke-direct {v2, v0}, Ljava/io/ByteArrayOutputStream;-><init>(I)V

    .line 74
    const/16 v0, 0x2000

    new-array v0, v0, [B

    .line 76
    :goto_0
    invoke-virtual {v1, v0}, Ljava/io/InputStream;->read([B)I

    move-result v3

    const/4 v4, -0x1

    if-eq v3, v4, :cond_1

    const/4 v4, 0x0

    invoke-virtual {v2, v0, v4, v3}, Ljava/io/ByteArrayOutputStream;->write([BII)V

    goto :goto_0

    .line 77
    :cond_1
    invoke-virtual {v2}, Ljava/io/ByteArrayOutputStream;->toByteArray()[B

    move-result-object v0
    :try_end_1
    .catchall {:try_start_1 .. :try_end_1} :catchall_0

    .line 79
    invoke-static {v1}, Lcom/google/android/inputmethod/pinyin/dictsafety/DictionaryFileSnapshot;->closeQuietly(Ljava/io/Closeable;)V

    .line 77
    return-object v0

    .line 79
    :catchall_0
    move-exception v0

    move-object v2, v1

    goto :goto_1

    :catchall_1
    move-exception v0

    :goto_1
    invoke-static {v2}, Lcom/google/android/inputmethod/pinyin/dictsafety/DictionaryFileSnapshot;->closeQuietly(Ljava/io/Closeable;)V

    .line 80
    goto :goto_3

    :goto_2
    throw v0

    :goto_3
    goto :goto_2
.end method

.method restore([B[B)Z
    .locals 10

    .line 132
    const/4 v0, 0x0

    if-eqz p1, :cond_a

    array-length v1, p1

    if-nez v1, :cond_0

    goto/16 :goto_4

    .line 133
    :cond_0
    new-instance v1, Ljava/io/File;

    iget-object v2, p0, Lcom/google/android/inputmethod/pinyin/dictsafety/DictionaryFileSnapshot;->context:Landroid/content/Context;

    invoke-virtual {v2}, Landroid/content/Context;->getFilesDir()Ljava/io/File;

    move-result-object v2

    iget-object v3, p0, Lcom/google/android/inputmethod/pinyin/dictsafety/DictionaryFileSnapshot;->kind:Lcom/google/android/inputmethod/pinyin/dictsafety/DictionarySafetyKind;

    iget-object v3, v3, Lcom/google/android/inputmethod/pinyin/dictsafety/DictionarySafetyKind;->fileName:Ljava/lang/String;

    invoke-direct {v1, v2, v3}, Ljava/io/File;-><init>(Ljava/io/File;Ljava/lang/String;)V

    .line 134
    new-instance v2, Ljava/io/File;

    new-instance v3, Ljava/lang/StringBuilder;

    invoke-direct {v3}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v1}, Ljava/io/File;->getPath()Ljava/lang/String;

    move-result-object v4

    invoke-virtual {v3, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v3

    const-string v4, ".restore"

    invoke-virtual {v3, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v3

    invoke-virtual {v3}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v3

    invoke-direct {v2, v3}, Ljava/io/File;-><init>(Ljava/lang/String;)V

    .line 135
    nop

    .line 137
    const/4 v3, 0x0

    :try_start_0
    new-instance v4, Ljava/io/FileOutputStream;

    invoke-direct {v4, v2}, Ljava/io/FileOutputStream;-><init>(Ljava/io/File;)V
    :try_end_0
    .catch Ljava/io/IOException; {:try_start_0 .. :try_end_0} :catch_1
    .catchall {:try_start_0 .. :try_end_0} :catchall_2

    .line 138
    :try_start_1
    invoke-virtual {v4, p1}, Ljava/io/FileOutputStream;->write([B)V

    .line 139
    invoke-virtual {v4}, Ljava/io/FileOutputStream;->getFD()Ljava/io/FileDescriptor;

    move-result-object p1

    invoke-virtual {p1}, Ljava/io/FileDescriptor;->sync()V

    .line 140
    invoke-virtual {v4}, Ljava/io/FileOutputStream;->close()V
    :try_end_1
    .catch Ljava/io/IOException; {:try_start_1 .. :try_end_1} :catch_0
    .catchall {:try_start_1 .. :try_end_1} :catchall_1

    .line 141
    nop

    .line 142
    :try_start_2
    sget-object p1, Lcom/google/android/apps/inputmethod/libs/hmm/SaveDictionaryTask;->sSaveLock:Ljava/lang/Object;

    monitor-enter p1
    :try_end_2
    .catch Ljava/io/IOException; {:try_start_2 .. :try_end_2} :catch_1
    .catchall {:try_start_2 .. :try_end_2} :catchall_2

    .line 143
    :try_start_3
    iget-object v4, p0, Lcom/google/android/inputmethod/pinyin/dictsafety/DictionaryFileSnapshot;->context:Landroid/content/Context;

    iget-object v5, p0, Lcom/google/android/inputmethod/pinyin/dictsafety/DictionaryFileSnapshot;->kind:Lcom/google/android/inputmethod/pinyin/dictsafety/DictionarySafetyKind;

    invoke-static {v4, v5}, Lcom/google/android/inputmethod/pinyin/dictsafety/DictionarySafetyGuard;->paused(Landroid/content/Context;Lcom/google/android/inputmethod/pinyin/dictsafety/DictionarySafetyKind;)Z

    move-result v4

    if-eqz v4, :cond_2

    monitor-exit p1
    :try_end_3
    .catchall {:try_start_3 .. :try_end_3} :catchall_0

    .line 151
    invoke-static {v3}, Lcom/google/android/inputmethod/pinyin/dictsafety/DictionaryFileSnapshot;->closeQuietly(Ljava/io/Closeable;)V

    .line 152
    invoke-virtual {v2}, Ljava/io/File;->exists()Z

    move-result p1

    if-eqz p1, :cond_1

    .line 153
    invoke-virtual {v2}, Ljava/io/File;->delete()Z

    .line 143
    :cond_1
    return v0

    .line 144
    :cond_2
    const/4 v4, 0x1

    if-nez p2, :cond_5

    :try_start_4
    invoke-virtual {v1}, Ljava/io/File;->exists()Z

    move-result p2

    if-nez p2, :cond_3

    invoke-virtual {v2, v1}, Ljava/io/File;->renameTo(Ljava/io/File;)Z

    move-result p2

    if-eqz p2, :cond_3

    goto :goto_0

    :cond_3
    const/4 v4, 0x0

    :goto_0
    monitor-exit p1
    :try_end_4
    .catchall {:try_start_4 .. :try_end_4} :catchall_0

    .line 151
    invoke-static {v3}, Lcom/google/android/inputmethod/pinyin/dictsafety/DictionaryFileSnapshot;->closeQuietly(Ljava/io/Closeable;)V

    .line 152
    invoke-virtual {v2}, Ljava/io/File;->exists()Z

    move-result p1

    if-eqz p1, :cond_4

    .line 153
    invoke-virtual {v2}, Ljava/io/File;->delete()Z

    .line 144
    :cond_4
    return v4

    .line 145
    :cond_5
    :try_start_5
    invoke-virtual {v1}, Ljava/io/File;->isFile()Z

    move-result v5

    if-eqz v5, :cond_6

    invoke-virtual {v1}, Ljava/io/File;->length()J

    move-result-wide v5

    array-length v7, p2

    int-to-long v7, v7

    cmp-long v9, v5, v7

    if-nez v9, :cond_6

    .line 146
    invoke-virtual {p0}, Lcom/google/android/inputmethod/pinyin/dictsafety/DictionaryFileSnapshot;->readOrThrow()[B

    move-result-object v5

    invoke-static {p2, v5}, Ljava/util/Arrays;->equals([B[B)Z

    move-result p2

    if-eqz p2, :cond_6

    invoke-virtual {v2, v1}, Ljava/io/File;->renameTo(Ljava/io/File;)Z

    move-result p2

    if-eqz p2, :cond_6

    goto :goto_1

    :cond_6
    const/4 v4, 0x0

    :goto_1
    monitor-exit p1
    :try_end_5
    .catchall {:try_start_5 .. :try_end_5} :catchall_0

    .line 151
    invoke-static {v3}, Lcom/google/android/inputmethod/pinyin/dictsafety/DictionaryFileSnapshot;->closeQuietly(Ljava/io/Closeable;)V

    .line 152
    invoke-virtual {v2}, Ljava/io/File;->exists()Z

    move-result p1

    if-eqz p1, :cond_7

    .line 153
    invoke-virtual {v2}, Ljava/io/File;->delete()Z

    .line 145
    :cond_7
    return v4

    .line 147
    :catchall_0
    move-exception p2

    :try_start_6
    monitor-exit p1
    :try_end_6
    .catchall {:try_start_6 .. :try_end_6} :catchall_0

    :try_start_7
    throw p2
    :try_end_7
    .catch Ljava/io/IOException; {:try_start_7 .. :try_end_7} :catch_1
    .catchall {:try_start_7 .. :try_end_7} :catchall_2

    .line 151
    :catchall_1
    move-exception p1

    move-object v3, v4

    goto :goto_2

    .line 148
    :catch_0
    move-exception p1

    move-object v3, v4

    goto :goto_3

    .line 151
    :catchall_2
    move-exception p1

    :goto_2
    invoke-static {v3}, Lcom/google/android/inputmethod/pinyin/dictsafety/DictionaryFileSnapshot;->closeQuietly(Ljava/io/Closeable;)V

    .line 152
    invoke-virtual {v2}, Ljava/io/File;->exists()Z

    move-result p2

    if-eqz p2, :cond_8

    .line 153
    invoke-virtual {v2}, Ljava/io/File;->delete()Z

    .line 155
    :cond_8
    throw p1

    .line 148
    :catch_1
    move-exception p1

    .line 149
    :goto_3
    nop

    .line 151
    invoke-static {v3}, Lcom/google/android/inputmethod/pinyin/dictsafety/DictionaryFileSnapshot;->closeQuietly(Ljava/io/Closeable;)V

    .line 152
    invoke-virtual {v2}, Ljava/io/File;->exists()Z

    move-result p1

    if-eqz p1, :cond_9

    .line 153
    invoke-virtual {v2}, Ljava/io/File;->delete()Z

    .line 149
    :cond_9
    return v0

    .line 132
    :cond_a
    :goto_4
    return v0
.end method
