.class public final Lcom/google/android/inputmethod/pinyin/TPlusKeyMapping;
.super Ljava/lang/Object;
.source "TPlusKeyMapping.java"


# static fields
.field private static final LETTER_GROUPS:[Ljava/lang/String;


# direct methods
.method static constructor <clinit>()V
    .locals 3

    .line 7
    const/16 v0, 0x8

    new-array v0, v0, [Ljava/lang/String;

    const-string v1, "abc"

    const/4 v2, 0x0

    aput-object v1, v0, v2

    const-string v1, "def"

    const/4 v2, 0x1

    aput-object v1, v0, v2

    const-string v1, "ghi"

    const/4 v2, 0x2

    aput-object v1, v0, v2

    const-string v1, "jkl"

    const/4 v2, 0x3

    aput-object v1, v0, v2

    const-string v1, "mno"

    const/4 v2, 0x4

    aput-object v1, v0, v2

    const-string v1, "pqrs"

    const/4 v2, 0x5

    aput-object v1, v0, v2

    const-string v1, "tuv"

    const/4 v2, 0x6

    aput-object v1, v0, v2

    const-string v1, "wxyz"

    const/4 v2, 0x7

    aput-object v1, v0, v2

    sput-object v0, Lcom/google/android/inputmethod/pinyin/TPlusKeyMapping;->LETTER_GROUPS:[Ljava/lang/String;

    return-void
.end method

.method private constructor <init>()V
    .locals 0

    .line 11
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 12
    return-void
.end method

.method public static containsKey(Ljava/lang/Object;)Z
    .locals 0

    .line 31
    invoke-static {p0}, Lcom/google/android/inputmethod/pinyin/TPlusKeyMapping;->getLetters(Ljava/lang/Object;)Ljava/lang/String;

    move-result-object p0

    if-eqz p0, :cond_0

    const/4 p0, 0x1

    goto :goto_0

    :cond_0
    const/4 p0, 0x0

    :goto_0
    return p0
.end method

.method private static getLetters(Ljava/lang/Object;)Ljava/lang/String;
    .locals 11

    .line 15
    instance-of v0, p0, Ljava/lang/String;

    const/4 v1, 0x0

    if-nez v0, :cond_0

    return-object v1

    .line 16
    :cond_0
    check-cast p0, Ljava/lang/String;

    .line 17
    invoke-virtual {p0}, Ljava/lang/String;->length()I

    move-result v0

    .line 18
    if-eqz v0, :cond_8

    const/4 v2, 0x2

    if-le v0, v2, :cond_1

    goto :goto_4

    .line 19
    :cond_1
    const/4 v2, 0x0

    invoke-virtual {p0, v2}, Ljava/lang/String;->charAt(I)C

    move-result v3

    const/16 v4, 0x5a

    const/16 v5, 0x41

    const/4 v6, 0x1

    if-lt v3, v5, :cond_2

    invoke-virtual {p0, v2}, Ljava/lang/String;->charAt(I)C

    move-result v3

    if-gt v3, v4, :cond_2

    const/4 v3, 0x1

    goto :goto_0

    :cond_2
    const/4 v3, 0x0

    .line 20
    :goto_0
    const/4 v7, 0x0

    :goto_1
    if-ge v7, v0, :cond_7

    .line 21
    invoke-virtual {p0, v7}, Ljava/lang/String;->charAt(I)C

    move-result v8

    .line 22
    if-lt v8, v5, :cond_3

    if-gt v8, v4, :cond_3

    const/4 v9, 0x1

    goto :goto_2

    :cond_3
    const/4 v9, 0x0

    .line 23
    :goto_2
    const/16 v10, 0x61

    if-lt v8, v10, :cond_4

    const/16 v10, 0x7a

    if-gt v8, v10, :cond_4

    const/4 v8, 0x1

    goto :goto_3

    :cond_4
    const/4 v8, 0x0

    .line 24
    :goto_3
    if-nez v9, :cond_5

    if-nez v8, :cond_5

    return-object v1

    .line 25
    :cond_5
    if-eq v9, v3, :cond_6

    return-object v1

    .line 20
    :cond_6
    add-int/lit8 v7, v7, 0x1

    goto :goto_1

    .line 27
    :cond_7
    return-object p0

    .line 18
    :cond_8
    :goto_4
    return-object v1
.end method

.method public static mapKeyData(Ljava/lang/Object;)[Lcom/google/android/apps/inputmethod/libs/framework/core/KeyData;
    .locals 9

    .line 35
    invoke-static {p0}, Lcom/google/android/inputmethod/pinyin/TPlusKeyMapping;->getLetters(Ljava/lang/Object;)Ljava/lang/String;

    move-result-object p0

    .line 36
    if-nez p0, :cond_0

    const/4 p0, 0x0

    return-object p0

    .line 37
    :cond_0
    const/4 v0, 0x0

    invoke-virtual {p0, v0}, Ljava/lang/String;->charAt(I)C

    move-result v1

    const/16 v2, 0x5a

    const/16 v3, 0x41

    if-lt v1, v3, :cond_1

    invoke-virtual {p0, v0}, Ljava/lang/String;->charAt(I)C

    move-result v1

    if-gt v1, v2, :cond_1

    const/4 v1, 0x1

    goto :goto_0

    :cond_1
    const/4 v1, 0x0

    .line 38
    :goto_0
    if-eqz v1, :cond_2

    .line 39
    sget-object v1, Lcom/google/android/apps/inputmethod/libs/hmm/T9KeyMapping;->KEY_DATA_2_9_UPPER_CASE:[[Lcom/google/android/apps/inputmethod/libs/framework/core/KeyData;

    goto :goto_1

    .line 40
    :cond_2
    sget-object v1, Lcom/google/android/apps/inputmethod/libs/hmm/T9KeyMapping;->KEY_DATA_2_9:[[Lcom/google/android/apps/inputmethod/libs/framework/core/KeyData;

    .line 41
    :goto_1
    invoke-virtual {p0}, Ljava/lang/String;->length()I

    move-result v4

    new-array v4, v4, [Lcom/google/android/apps/inputmethod/libs/framework/core/KeyData;

    .line 42
    const/4 v5, 0x0

    :goto_2
    invoke-virtual {p0}, Ljava/lang/String;->length()I

    move-result v6

    if-ge v5, v6, :cond_6

    .line 43
    invoke-virtual {p0, v5}, Ljava/lang/String;->charAt(I)C

    move-result v6

    .line 44
    if-lt v6, v3, :cond_3

    if-gt v6, v2, :cond_3

    add-int/lit8 v6, v6, 0x20

    int-to-char v6, v6

    .line 45
    :cond_3
    const/4 v7, 0x0

    :goto_3
    sget-object v8, Lcom/google/android/inputmethod/pinyin/TPlusKeyMapping;->LETTER_GROUPS:[Ljava/lang/String;

    array-length v8, v8

    if-ge v7, v8, :cond_5

    .line 46
    sget-object v8, Lcom/google/android/inputmethod/pinyin/TPlusKeyMapping;->LETTER_GROUPS:[Ljava/lang/String;

    aget-object v8, v8, v7

    invoke-virtual {v8, v6}, Ljava/lang/String;->indexOf(I)I

    move-result v8

    .line 47
    if-ltz v8, :cond_4

    .line 48
    aget-object v6, v1, v7

    aget-object v6, v6, v8

    aput-object v6, v4, v5

    .line 49
    goto :goto_4

    .line 45
    :cond_4
    add-int/lit8 v7, v7, 0x1

    goto :goto_3

    .line 42
    :cond_5
    :goto_4
    add-int/lit8 v5, v5, 0x1

    goto :goto_2

    .line 53
    :cond_6
    return-object v4
.end method

.method public static mapScores(Ljava/lang/Object;)[F
    .locals 0

    .line 57
    invoke-static {p0}, Lcom/google/android/inputmethod/pinyin/TPlusKeyMapping;->getLetters(Ljava/lang/Object;)Ljava/lang/String;

    move-result-object p0

    .line 58
    if-nez p0, :cond_0

    const/4 p0, 0x0

    return-object p0

    .line 59
    :cond_0
    invoke-virtual {p0}, Ljava/lang/String;->length()I

    move-result p0

    new-array p0, p0, [F

    return-object p0
.end method
