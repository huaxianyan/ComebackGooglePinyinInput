.class public Lcom/google/android/inputmethod/pinyin/TPlusDecodeProcessor;
.super Lcom/google/android/apps/inputmethod/pinyin/ime/hmm/HmmPinyinT9DecodeProcessor;
.source "TPlusDecodeProcessor.java"


# direct methods
.method public constructor <init>()V
    .locals 0

    invoke-direct {p0}, Lcom/google/android/apps/inputmethod/pinyin/ime/hmm/HmmPinyinT9DecodeProcessor;-><init>()V

    return-void
.end method


# virtual methods
.method protected onHandleEvent(Lcom/google/android/apps/inputmethod/libs/framework/core/Event;)Z
    .locals 5

    const/4 v4, 0x0

    iget-object v0, p1, Lcom/google/android/apps/inputmethod/libs/framework/core/Event;->a:[Lcom/google/android/apps/inputmethod/libs/framework/core/KeyData;

    aget-object v2, v0, v4

    iget v0, v2, Lcom/google/android/apps/inputmethod/libs/framework/core/KeyData;->a:I

    const/16 v1, 0x1d

    if-lt v0, v1, :cond_t9

    const/16 v1, 0x36

    if-gt v0, v1, :cond_t9

    invoke-static {v2}, Lace;->b(Lcom/google/android/apps/inputmethod/libs/framework/core/KeyData;)Z

    move-result v0

    if-eqz v0, :cond_t9

    iget-object v0, v2, Lcom/google/android/apps/inputmethod/libs/framework/core/KeyData;->a:Ljava/lang/Object;

    invoke-static {v0}, Lcom/google/android/inputmethod/pinyin/TPlusKeyMapping;->containsKey(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_t9

    invoke-static {}, Lcom/google/android/apps/inputmethod/libs/framework/core/Event;->b()Lcom/google/android/apps/inputmethod/libs/framework/core/Event;

    move-result-object v0

    invoke-virtual {v0}, Lcom/google/android/apps/inputmethod/libs/framework/core/Event;->a()Lcom/google/android/apps/inputmethod/libs/framework/core/Event;

    move-result-object v1

    iget-object v0, v2, Lcom/google/android/apps/inputmethod/libs/framework/core/KeyData;->a:Ljava/lang/Object;

    invoke-static {v0}, Lcom/google/android/inputmethod/pinyin/TPlusKeyMapping;->mapKeyData(Ljava/lang/Object;)[Lcom/google/android/apps/inputmethod/libs/framework/core/KeyData;

    move-result-object v3

    iget-object v0, v2, Lcom/google/android/apps/inputmethod/libs/framework/core/KeyData;->a:Ljava/lang/Object;

    invoke-static {v0}, Lcom/google/android/inputmethod/pinyin/TPlusKeyMapping;->mapScores(Ljava/lang/Object;)[F

    move-result-object v2

    invoke-virtual {v1}, Lcom/google/android/apps/inputmethod/libs/framework/core/Event;->b()V

    invoke-static {v3}, Lcom/google/android/apps/inputmethod/libs/framework/core/Event;->a([Lcom/google/android/apps/inputmethod/libs/framework/core/KeyData;)[Lcom/google/android/apps/inputmethod/libs/framework/core/KeyData;

    move-result-object v0

    iput-object v0, v1, Lcom/google/android/apps/inputmethod/libs/framework/core/Event;->a:[Lcom/google/android/apps/inputmethod/libs/framework/core/KeyData;

    invoke-static {v2}, Lcom/google/android/apps/inputmethod/libs/framework/core/Event;->a([F)[F

    move-result-object v0

    iput-object v0, v1, Lcom/google/android/apps/inputmethod/libs/framework/core/Event;->a:[F

    invoke-virtual {v1}, Lcom/google/android/apps/inputmethod/libs/framework/core/Event;->a()V

    iget v0, p1, Lcom/google/android/apps/inputmethod/libs/framework/core/Event;->a:I

    iput v0, v1, Lcom/google/android/apps/inputmethod/libs/framework/core/Event;->a:I

    iget-wide v2, p1, Lcom/google/android/apps/inputmethod/libs/framework/core/Event;->a:J

    iput-wide v2, v1, Lcom/google/android/apps/inputmethod/libs/framework/core/Event;->a:J

    invoke-super {p0, v1}, Lcom/google/android/apps/inputmethod/pinyin/ime/hmm/HmmPinyinT9DecodeProcessor;->onHandleEvent(Lcom/google/android/apps/inputmethod/libs/framework/core/Event;)Z

    move-result v0

    invoke-virtual {v1}, Lcom/google/android/apps/inputmethod/libs/framework/core/Event;->recycle()V

    return v0

    :cond_t9
    invoke-super {p0, p1}, Lcom/google/android/apps/inputmethod/pinyin/ime/hmm/HmmPinyinT9DecodeProcessor;->onHandleEvent(Lcom/google/android/apps/inputmethod/libs/framework/core/Event;)Z

    move-result v0

    return v0
.end method
