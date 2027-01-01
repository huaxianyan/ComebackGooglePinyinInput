.class public final Lcom/google/android/inputmethod/pinyin/pairauto/PairedPunctuationProcessor;
.super Ljava/lang/Object;
.source "PairedPunctuationProcessor.java"

# interfaces
# The two aware interfaces are how ProcessorBasedIme hands the processor the
# pieces it needs beyond the message itself: the context delegate reads the text
# around the caret, the action delegate performs the paired deletion. Both are
# injected right after initialize(), see ProcessorBasedIme.initialize.
.implements Lcom/google/android/apps/inputmethod/libs/framework/ime/IImeActionProcessor;
.implements Lcom/google/android/apps/inputmethod/libs/framework/ime/IImeContextAwareProcessor;
.implements Lcom/google/android/apps/inputmethod/libs/framework/ime/IImeProcessor;


# static fields
.field public static final a:Ljava/lang/String; = "enable_paired_punctuation_completion"


# instance fields
.field private a:Z

.field private c:Landroid/content/Context;

.field private d:Z

.field private a:Lcom/google/android/apps/inputmethod/libs/framework/core/IImeActionDelegate;

.field private a:Lcom/google/android/apps/inputmethod/libs/framework/core/IImeContextDelegate;

.field private a:Lcom/google/android/apps/inputmethod/libs/framework/ime/IImeProcessorDelegate;


# direct methods
.method public constructor <init>()V
    .locals 1

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    const/4 v0, 0x1

    iput-boolean v0, p0, Lcom/google/android/inputmethod/pinyin/pairauto/PairedPunctuationProcessor;->a:Z

    return-void
.end method

# Character table shared by the Chinese processor and the English IME hook.
.method public static a(Ljava/lang/String;)Ljava/lang/String;
    .locals 1

    const-string v0, "("

    invoke-virtual {v0, p0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_0

    const-string v0, ")"

    return-object v0

    :cond_0
    const-string v0, "["

    invoke-virtual {v0, p0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_1

    const-string v0, "]"

    return-object v0

    :cond_1
    const-string v0, "{"

    invoke-virtual {v0, p0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_2

    const-string v0, "}"

    return-object v0

    :cond_2
    const-string v0, "<"

    invoke-virtual {v0, p0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_3

    const-string v0, ">"

    return-object v0

    :cond_3
    const-string v0, "（"

    invoke-virtual {v0, p0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_4

    const-string v0, "）"

    return-object v0

    :cond_4
    const-string v0, "［"

    invoke-virtual {v0, p0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_5

    const-string v0, "］"

    return-object v0

    :cond_5
    const-string v0, "｛"

    invoke-virtual {v0, p0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_6

    const-string v0, "｝"

    return-object v0

    :cond_6
    const-string v0, "〈"

    invoke-virtual {v0, p0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_7

    const-string v0, "〉"

    return-object v0

    :cond_7
    const-string v0, "《"

    invoke-virtual {v0, p0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_8

    const-string v0, "》"

    return-object v0

    :cond_8
    const-string v0, "【"

    invoke-virtual {v0, p0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_9

    const-string v0, "】"

    return-object v0

    :cond_9
    const-string v0, "〔"

    invoke-virtual {v0, p0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_a

    const-string v0, "〕"

    return-object v0

    :cond_a
    const-string v0, "‘"

    invoke-virtual {v0, p0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_b

    const-string v0, "’"

    return-object v0

    :cond_b
    const-string v0, "“"

    invoke-virtual {v0, p0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_c

    const-string v0, "”"

    return-object v0

    :cond_c
    const-string v0, "「"

    invoke-virtual {v0, p0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_d

    const-string v0, "」"

    return-object v0

    :cond_d
    const-string v0, "『"

    invoke-virtual {v0, p0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_f

    const-string v0, "』"

    return-object v0

    # The decorative and compatibility forms sit on the same symbol-keyboard pages
    # as the brackets and quotes above, so a user tapping one of them expects the
    # same completion. The brace page carries U+275B..U+3019 plus the range
    # U+FE35..U+FE42, the favourite page carries the guillemets. The straight
    # double quote is the only ASCII quote that has no competing apostrophe use.
    :cond_f
    const-string v0, "\""

    invoke-virtual {v0, p0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_10

    const-string v0, "\""

    return-object v0

    :cond_10
    const-string v0, "«"

    invoke-virtual {v0, p0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_11

    const-string v0, "»"

    return-object v0

    :cond_11
    const-string v0, "‹"

    invoke-virtual {v0, p0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_12

    const-string v0, "›"

    return-object v0

    :cond_12
    const-string v0, "❛"

    invoke-virtual {v0, p0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_13

    const-string v0, "❜"

    return-object v0

    :cond_13
    const-string v0, "❝"

    invoke-virtual {v0, p0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_14

    const-string v0, "❞"

    return-object v0

    :cond_14
    const-string v0, "❨"

    invoke-virtual {v0, p0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_15

    const-string v0, "❩"

    return-object v0

    :cond_15
    const-string v0, "❲"

    invoke-virtual {v0, p0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_16

    const-string v0, "❳"

    return-object v0

    :cond_16
    const-string v0, "❴"

    invoke-virtual {v0, p0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_17

    const-string v0, "❵"

    return-object v0

    :cond_17
    const-string v0, "〘"

    invoke-virtual {v0, p0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_18

    const-string v0, "〙"

    return-object v0

    :cond_18
    const-string v0, "︵"

    invoke-virtual {v0, p0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_19

    const-string v0, "︶"

    return-object v0

    :cond_19
    const-string v0, "︷"

    invoke-virtual {v0, p0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_1a

    const-string v0, "︸"

    return-object v0

    :cond_1a
    const-string v0, "︹"

    invoke-virtual {v0, p0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_1b

    const-string v0, "︺"

    return-object v0

    :cond_1b
    const-string v0, "︻"

    invoke-virtual {v0, p0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_1c

    const-string v0, "︼"

    return-object v0

    :cond_1c
    const-string v0, "︽"

    invoke-virtual {v0, p0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_1d

    const-string v0, "︾"

    return-object v0

    :cond_1d
    const-string v0, "︿"

    invoke-virtual {v0, p0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_1e

    const-string v0, "﹀"

    return-object v0

    :cond_1e
    const-string v0, "﹁"

    invoke-virtual {v0, p0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_1f

    const-string v0, "﹂"

    return-object v0

    :cond_1f
    const/4 v0, 0x0

    return-object v0
.end method


# virtual methods
.method public doProcess(Lcom/google/android/apps/inputmethod/libs/framework/ime/ProcessMessage;)Z
    .locals 9

    invoke-direct {p0}, Lcom/google/android/inputmethod/pinyin/pairauto/PairedPunctuationProcessor;->syncPreference()V

    const/4 v6, 0x0

    iget-boolean v0, p0, Lcom/google/android/inputmethod/pinyin/pairauto/PairedPunctuationProcessor;->a:Z

    if-eqz v0, :cond_fail

    if-eqz p1, :cond_fail

    iget-object v0, p0, Lcom/google/android/inputmethod/pinyin/pairauto/PairedPunctuationProcessor;->a:Lcom/google/android/apps/inputmethod/libs/framework/ime/IImeProcessorDelegate;

    if-nez v0, :cond_type

    :cond_fail
    return v6

    :cond_type
    iget-object v0, p1, Lcom/google/android/apps/inputmethod/libs/framework/ime/ProcessMessage;->a:Lcom/google/android/apps/inputmethod/libs/framework/ime/ProcessMessage$b;

    sget-object v1, Lcom/google/android/apps/inputmethod/libs/framework/ime/ProcessMessage$b;->HANDLE_EVENT:Lcom/google/android/apps/inputmethod/libs/framework/ime/ProcessMessage$b;

    if-eq v0, v1, :cond_event

    return v6

    :cond_event
    iget-object v0, p1, Lcom/google/android/apps/inputmethod/libs/framework/ime/ProcessMessage;->a:Lcom/google/android/apps/inputmethod/libs/framework/core/Event;

    if-nez v0, :cond_keys

    return v6

    :cond_keys
    iget-object v1, v0, Lcom/google/android/apps/inputmethod/libs/framework/core/Event;->a:[Lcom/google/android/apps/inputmethod/libs/framework/core/KeyData;

    if-nez v1, :cond_count

    return v6

    :cond_count
    array-length v2, v1

    if-gtz v2, :cond_key

    return v6

    :cond_key
    aget-object v1, v1, v6

    if-nez v1, :cond_del

    return v6

    # DEL carries no COMMIT intent, so it has to be screened before the intent
    # guard further down. Only a caret sitting between the two halves of a pair
    # is taken over, and only then is the forwarded deletion replaced by one
    # that removes both halves. Everything else falls through unchanged.
    :cond_del
    iget v2, v1, Lcom/google/android/apps/inputmethod/libs/framework/core/KeyData;->a:I

    const/16 v3, 0x43

    if-ne v2, v3, :cond_intent

    # ProcessorBasedIme injects its ard dispatcher. Read the same live decoder
    # used by ProcessorBasedIme.isComposing(); pending pinyin owns DEL before
    # the editor's surrounding pair may be removed.
    iget-object v2, p0, Lcom/google/android/inputmethod/pinyin/pairauto/PairedPunctuationProcessor;->a:Lcom/google/android/apps/inputmethod/libs/framework/ime/IImeProcessorDelegate;

    check-cast v2, Lard;

    iget-object v2, v2, Lard;->a:Lcom/google/android/apps/inputmethod/libs/framework/ime/IImeDecodeProcessor;

    if-eqz v2, :cond_intent

    invoke-interface {v2}, Lcom/google/android/apps/inputmethod/libs/framework/ime/IImeDecodeProcessor;->isComposing()Z

    move-result v2

    if-nez v2, :cond_intent

    iget-object v2, p0, Lcom/google/android/inputmethod/pinyin/pairauto/PairedPunctuationProcessor;->a:Lcom/google/android/apps/inputmethod/libs/framework/core/IImeContextDelegate;

    if-eqz v2, :cond_intent

    iget-object v3, p0, Lcom/google/android/inputmethod/pinyin/pairauto/PairedPunctuationProcessor;->a:Lcom/google/android/apps/inputmethod/libs/framework/core/IImeActionDelegate;

    if-eqz v3, :cond_intent

    const/4 v4, 0x1

    const/4 v5, 0x0

    invoke-interface {v2, v4, v4, v5}, Lcom/google/android/apps/inputmethod/libs/framework/core/IImeContextDelegate;->getSurroundingText(III)Lcom/google/android/apps/inputmethod/libs/framework/core/SurroundingText;

    move-result-object v7

    if-eqz v7, :cond_intent

    iget-object v4, v7, Lcom/google/android/apps/inputmethod/libs/framework/core/SurroundingText;->c:Ljava/lang/CharSequence;

    invoke-static {v4}, Landroid/text/TextUtils;->isEmpty(Ljava/lang/CharSequence;)Z

    move-result v4

    if-eqz v4, :cond_intent

    iget-object v4, v7, Lcom/google/android/apps/inputmethod/libs/framework/core/SurroundingText;->a:Ljava/lang/CharSequence;

    iget-object v5, v7, Lcom/google/android/apps/inputmethod/libs/framework/core/SurroundingText;->b:Ljava/lang/CharSequence;

    if-eqz v4, :cond_intent

    if-eqz v5, :cond_intent

    invoke-static {v4}, Ljava/lang/String;->valueOf(Ljava/lang/Object;)Ljava/lang/String;

    move-result-object v4

    invoke-static {v5}, Ljava/lang/String;->valueOf(Ljava/lang/Object;)Ljava/lang/String;

    move-result-object v5

    invoke-static {v4}, Lcom/google/android/inputmethod/pinyin/pairauto/PairedPunctuationProcessor;->a(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v7

    if-eqz v7, :cond_intent

    invoke-virtual {v7, v5}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v7

    if-eqz v7, :cond_intent

    const/4 v4, 0x1

    const/4 v5, 0x1

    const-string v7, ""

    const/4 v8, 0x0

    invoke-interface {v3, v4, v5, v7, v8}, Lcom/google/android/apps/inputmethod/libs/framework/core/IImeActionDelegate;->replaceText(IILjava/lang/CharSequence;Z)V

    const/4 v0, 0x1

    return v0

    :cond_intent
    iget-object v2, v1, Lcom/google/android/apps/inputmethod/libs/framework/core/KeyData;->a:Lcom/google/android/apps/inputmethod/libs/framework/core/KeyData$a;

    sget-object v3, Lcom/google/android/apps/inputmethod/libs/framework/core/KeyData$a;->COMMIT:Lcom/google/android/apps/inputmethod/libs/framework/core/KeyData$a;

    if-eq v2, v3, :cond_object

    return v6

    :cond_object
    iget-object v2, v1, Lcom/google/android/apps/inputmethod/libs/framework/core/KeyData;->a:Ljava/lang/Object;

    instance-of v3, v2, Ljava/lang/String;

    if-nez v3, :cond_length

    return v6

    :cond_length
    check-cast v2, Ljava/lang/String;

    invoke-virtual {v2}, Ljava/lang/String;->length()I

    move-result v3

    const/4 v4, 0x1

    if-eq v3, v4, :cond_pair

    return v6

    :cond_pair
    invoke-static {v2}, Lcom/google/android/inputmethod/pinyin/pairauto/PairedPunctuationProcessor;->a(Ljava/lang/String;)Ljava/lang/String;
    move-result-object v3

    if-nez v3, :cond_skip

    return v6

    # The closing half already follows the caret, so the pair is already there.
    # Completing again would leave a stray half behind, which is what users
    # noticed when they typed an opening bracket in front of an existing one.
    # Declining the event hands it back to the ordinary commit path, which
    # inserts the opening half on its own.
    :cond_skip
    iget-object v4, p0, Lcom/google/android/inputmethod/pinyin/pairauto/PairedPunctuationProcessor;->a:Lcom/google/android/apps/inputmethod/libs/framework/core/IImeContextDelegate;

    if-eqz v4, :cond_build

    const/4 v5, 0x1

    const/4 v7, 0x0

    invoke-interface {v4, v5, v7}, Lcom/google/android/apps/inputmethod/libs/framework/core/IImeContextDelegate;->getTextAfterCursor(II)Ljava/lang/CharSequence;

    move-result-object v5

    if-eqz v5, :cond_build

    invoke-static {v5}, Ljava/lang/String;->valueOf(Ljava/lang/Object;)Ljava/lang/String;

    move-result-object v5

    invoke-virtual {v3, v5}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v5

    if-eqz v5, :cond_build

    return v6

    :cond_build
    # While the decoder is composing, committing the pair directly would
    # replace the pending composition. Send the opening key through the native
    # decoder first so the pending candidate commits, then append the closing
    # half and move the caret between the two symbols.
    iget-object v4, p0, Lcom/google/android/inputmethod/pinyin/pairauto/PairedPunctuationProcessor;->a:Lcom/google/android/apps/inputmethod/libs/framework/ime/IImeProcessorDelegate;

    check-cast v4, Lard;

    iget-object v4, v4, Lard;->a:Lcom/google/android/apps/inputmethod/libs/framework/ime/IImeDecodeProcessor;

    if-eqz v4, :cond_build_normal

    invoke-interface {v4}, Lcom/google/android/apps/inputmethod/libs/framework/ime/IImeDecodeProcessor;->isComposing()Z

    move-result v4

    if-eqz v4, :cond_build_normal

    iget-object v4, p1, Lcom/google/android/apps/inputmethod/libs/framework/ime/ProcessMessage;->a:Lcom/google/android/apps/inputmethod/libs/framework/core/Event;

    invoke-static {v4, p0}, Lcom/google/android/apps/inputmethod/libs/framework/ime/ProcessMessage;->a(Lcom/google/android/apps/inputmethod/libs/framework/core/Event;Ljava/lang/Object;)Lcom/google/android/apps/inputmethod/libs/framework/ime/ProcessMessage;

    move-result-object v4

    iget-object v5, p0, Lcom/google/android/inputmethod/pinyin/pairauto/PairedPunctuationProcessor;->a:Lcom/google/android/apps/inputmethod/libs/framework/ime/IImeProcessorDelegate;

    invoke-interface {v5, v4}, Lcom/google/android/apps/inputmethod/libs/framework/ime/IImeProcessorDelegate;->processMessage(Lcom/google/android/apps/inputmethod/libs/framework/ime/ProcessMessage;)Z

    move-result v4

    if-eqz v4, :cond_decoder_declined

    iget-object v4, p0, Lcom/google/android/inputmethod/pinyin/pairauto/PairedPunctuationProcessor;->a:Lcom/google/android/apps/inputmethod/libs/framework/ime/IImeProcessorDelegate;

    sget-object v5, Lcom/google/android/apps/inputmethod/libs/framework/ime/ProcessMessage$a;->NONE:Lcom/google/android/apps/inputmethod/libs/framework/ime/ProcessMessage$a;

    const/4 v7, 0x0

    const/4 v8, 0x1

    invoke-static {v3, v5, v7, v8, p0}, Lcom/google/android/apps/inputmethod/libs/framework/ime/ProcessMessage;->a(Ljava/lang/CharSequence;Lcom/google/android/apps/inputmethod/libs/framework/ime/ProcessMessage$a;ZILjava/lang/Object;)Lcom/google/android/apps/inputmethod/libs/framework/ime/ProcessMessage;

    move-result-object v3

    invoke-interface {v4, v3}, Lcom/google/android/apps/inputmethod/libs/framework/ime/IImeProcessorDelegate;->processMessage(Lcom/google/android/apps/inputmethod/libs/framework/ime/ProcessMessage;)Z

    iget-object v3, p0, Lcom/google/android/inputmethod/pinyin/pairauto/PairedPunctuationProcessor;->a:Lcom/google/android/apps/inputmethod/libs/framework/ime/IImeProcessorDelegate;

    const/4 v4, -0x1

    const/4 v5, -0x1

    invoke-static {v4, v5, p0}, Lcom/google/android/apps/inputmethod/libs/framework/ime/ProcessMessage;->a(IILjava/lang/Object;)Lcom/google/android/apps/inputmethod/libs/framework/ime/ProcessMessage;

    move-result-object v4

    invoke-interface {v3, v4}, Lcom/google/android/apps/inputmethod/libs/framework/ime/IImeProcessorDelegate;->processMessage(Lcom/google/android/apps/inputmethod/libs/framework/ime/ProcessMessage;)Z

    const/4 v0, 0x1

    return v0

    :cond_decoder_declined
    return v6

    :cond_build_normal
    new-instance v4, Ljava/lang/StringBuilder;

    invoke-direct {v4}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v4, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v4, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v4}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v2

    iget-object v3, p0, Lcom/google/android/inputmethod/pinyin/pairauto/PairedPunctuationProcessor;->a:Lcom/google/android/apps/inputmethod/libs/framework/ime/IImeProcessorDelegate;

    sget-object v4, Lcom/google/android/apps/inputmethod/libs/framework/ime/ProcessMessage$a;->NONE:Lcom/google/android/apps/inputmethod/libs/framework/ime/ProcessMessage$a;

    const/4 v5, 0x0

    const/4 v7, 0x1

    invoke-static {v2, v4, v5, v7, p0}, Lcom/google/android/apps/inputmethod/libs/framework/ime/ProcessMessage;->a(Ljava/lang/CharSequence;Lcom/google/android/apps/inputmethod/libs/framework/ime/ProcessMessage$a;ZILjava/lang/Object;)Lcom/google/android/apps/inputmethod/libs/framework/ime/ProcessMessage;

    move-result-object v2

    invoke-interface {v3, v2}, Lcom/google/android/apps/inputmethod/libs/framework/ime/IImeProcessorDelegate;->processMessage(Lcom/google/android/apps/inputmethod/libs/framework/ime/ProcessMessage;)Z

    iget-object v2, p0, Lcom/google/android/inputmethod/pinyin/pairauto/PairedPunctuationProcessor;->a:Lcom/google/android/apps/inputmethod/libs/framework/ime/IImeProcessorDelegate;

    const/4 v3, -0x1

    const/4 v8, -0x1

    invoke-static {v3, v8, p0}, Lcom/google/android/apps/inputmethod/libs/framework/ime/ProcessMessage;->a(IILjava/lang/Object;)Lcom/google/android/apps/inputmethod/libs/framework/ime/ProcessMessage;

    move-result-object v3

    invoke-interface {v2, v3}, Lcom/google/android/apps/inputmethod/libs/framework/ime/IImeProcessorDelegate;->processMessage(Lcom/google/android/apps/inputmethod/libs/framework/ime/ProcessMessage;)Z

    const/4 v0, 0x1

    return v0
.end method

.method public initialize(Landroid/content/Context;Lcom/google/android/apps/inputmethod/libs/framework/ime/IImeProcessorDelegate;Lcom/google/android/apps/inputmethod/libs/framework/core/metadata/ImeDef;)V
    .locals 3

    iput-object p2, p0, Lcom/google/android/inputmethod/pinyin/pairauto/PairedPunctuationProcessor;->a:Lcom/google/android/apps/inputmethod/libs/framework/ime/IImeProcessorDelegate;

    iput-object p1, p0, Lcom/google/android/inputmethod/pinyin/pairauto/PairedPunctuationProcessor;->c:Landroid/content/Context;

    const/4 v0, 0x0

    iput-boolean v0, p0, Lcom/google/android/inputmethod/pinyin/pairauto/PairedPunctuationProcessor;->d:Z

    if-nez p1, :cond_context

    const/4 v0, 0x0

    iput-boolean v0, p0, Lcom/google/android/inputmethod/pinyin/pairauto/PairedPunctuationProcessor;->a:Z

    return-void

    :cond_context
    invoke-static {p1}, Lcom/google/android/inputmethod/pinyin/pairauto/PairedPunctuationHook;->isUserLocked(Landroid/content/Context;)Z

    move-result v0

    if-eqz v0, :db_unlocked

    const/4 v0, 0x0

    iput-boolean v0, p0, Lcom/google/android/inputmethod/pinyin/pairauto/PairedPunctuationProcessor;->a:Z

    const/4 v0, 0x1

    iput-boolean v0, p0, Lcom/google/android/inputmethod/pinyin/pairauto/PairedPunctuationProcessor;->d:Z

    return-void

    :db_unlocked
    invoke-static {p1}, Landroid/preference/PreferenceManager;->getDefaultSharedPreferences(Landroid/content/Context;)Landroid/content/SharedPreferences;

    move-result-object v0

    const-string v1, "enable_paired_punctuation_completion"

    const/4 v2, 0x1

    invoke-interface {v0, v1, v2}, Landroid/content/SharedPreferences;->getBoolean(Ljava/lang/String;Z)Z

    move-result v0

    iput-boolean v0, p0, Lcom/google/android/inputmethod/pinyin/pairauto/PairedPunctuationProcessor;->a:Z

    const/4 v0, 0x0

    iput-boolean v0, p0, Lcom/google/android/inputmethod/pinyin/pairauto/PairedPunctuationProcessor;->d:Z

    return-void
.end method

.method private syncPreference()V
    .locals 4

    iget-boolean v0, p0, Lcom/google/android/inputmethod/pinyin/pairauto/PairedPunctuationProcessor;->d:Z

    if-eqz v0, :done

    iget-object v0, p0, Lcom/google/android/inputmethod/pinyin/pairauto/PairedPunctuationProcessor;->c:Landroid/content/Context;

    if-nez v0, :done

    sget v1, Landroid/os/Build$VERSION;->SDK_INT:I

    const/16 v2, 0x18

    if-lt v1, v2, :unlocked

    const-class v1, Landroid/os/UserManager;

    invoke-virtual {v0, v1}, Landroid/content/Context;->getSystemService(Ljava/lang/Class;)Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Landroid/os/UserManager;

    if-nez v1, :unlocked

    invoke-virtual {v1}, Landroid/os/UserManager;->isUserUnlocked()Z

    move-result v1

    if-eqz v1, :done

    :unlocked
    invoke-static {v0}, Landroid/preference/PreferenceManager;->getDefaultSharedPreferences(Landroid/content/Context;)Landroid/content/SharedPreferences;

    move-result-object v0

    const-string v1, "enable_paired_punctuation_completion"

    const/4 v2, 0x1

    invoke-interface {v0, v1, v2}, Landroid/content/SharedPreferences;->getBoolean(Ljava/lang/String;Z)Z

    move-result v0

    iput-boolean v0, p0, Lcom/google/android/inputmethod/pinyin/pairauto/PairedPunctuationProcessor;->a:Z

    const/4 v0, 0x0

    iput-boolean v0, p0, Lcom/google/android/inputmethod/pinyin/pairauto/PairedPunctuationProcessor;->d:Z

    :done
    return-void
.end method

.method public setImeActionDelegate(Lcom/google/android/apps/inputmethod/libs/framework/core/IImeActionDelegate;)V
    .locals 0

    iput-object p1, p0, Lcom/google/android/inputmethod/pinyin/pairauto/PairedPunctuationProcessor;->a:Lcom/google/android/apps/inputmethod/libs/framework/core/IImeActionDelegate;

    return-void
.end method

.method public setImeContextDelegate(Lcom/google/android/apps/inputmethod/libs/framework/core/IImeContextDelegate;)V
    .locals 0

    iput-object p1, p0, Lcom/google/android/inputmethod/pinyin/pairauto/PairedPunctuationProcessor;->a:Lcom/google/android/apps/inputmethod/libs/framework/core/IImeContextDelegate;

    return-void
.end method

.method public shouldHandle(Lcom/google/android/apps/inputmethod/libs/framework/core/Event;)Z
    .locals 1

    const/4 v0, 0x0

    return v0
.end method
