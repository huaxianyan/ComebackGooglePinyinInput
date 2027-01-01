.class public final Lcom/google/android/inputmethod/pinyin/pairauto/PairedPunctuationHook;
.super Ljava/lang/Object;
.source "PairedPunctuationHook.java"


# Shared completion step for the IMEs that do not run the processor chain.
#
# The Chinese keyboards push every soft-key event through
# PairedPunctuationProcessor, so the replacement of the opening symbol happens
# inside the processor framework. The English keyboards cannot do that:
# EnglishIme extends LatinIme, which extends AbstractIme, and only
# ProcessorBasedIme reads the "<processors>" element of an IME definition, so an
# <include href="@xml/processors_*" /> entry under an English <ime> would be
# silently ignored.
#
# Those IMEs therefore call this helper from their own handle() entry point,
# before the stock implementation sees the event. Both paths read the same
# preference and the same character table, so a single switch turns the
# completion on or off for Chinese and English at once.
#
# The context does not come from AbstractIme.mContext. On-device logging shows
# that field is still null when handle() runs, while mImeDelegate is live and the
# stock keyboard types normally. The Chinese processors never relied on the
# field either: ProcessorBasedIme passes the argument it receives in
# initialize() straight through. The English IME subclasses do the same here,
# which is why a(Context) below stores the context that initialize() handed
# them.
#
# Guard polarity follows PairedPunctuationProcessor: every check jumps to the
# common exit when the expected condition does NOT hold.
#
# Not every event carries a key: the framework dispatches a soft-key event when
# the keyboard becomes ready, and that one has no intent at all. A missing value
# is a plain decline, so the guards test the values and never call a method on
# them.
#
# Returns true when the event was consumed. The caller must then report the
# event as handled and must not forward it to the stock implementation.

.field public static a:Landroid/content/Context;


.method public static isUserLocked(Landroid/content/Context;)Z
    .locals 3

    if-eqz p0, :db_unlocked

    sget v0, Landroid/os/Build$VERSION;->SDK_INT:I

    const/16 v1, 0x18

    if-lt v0, v1, :db_unlocked

    const-class v0, Landroid/os/UserManager;

    invoke-virtual {p0, v0}, Landroid/content/Context;->getSystemService(Ljava/lang/Class;)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Landroid/os/UserManager;

    if-eqz v0, :db_unlocked

    invoke-virtual {v0}, Landroid/os/UserManager;->isUserUnlocked()Z

    move-result v0

    if-eqz v0, :db_locked

    :db_unlocked
    const/4 v0, 0x0

    return v0

    :db_locked
    const/4 v0, 0x1

    return v0
.end method


# Stores the context the IME received from the framework. Called from the
# initialize() override of every English IME that uses this hook.
.method public static a(Landroid/content/Context;)V
    .locals 0

    sput-object p0, Lcom/google/android/inputmethod/pinyin/pairauto/PairedPunctuationHook;->a:Landroid/content/Context;

    return-void
.end method


# Second entry point, for symbols that reach the editor as a chosen text
# candidate instead of as a key event. The English 9-key symbol page commits its
# candidates through IIme.selectTextCandidate(), which never passes through
# handle(), so the caller there asks this helper whether the candidate text is an
# opening pair. Returns the closing symbol, or null when the switch is off or the
# text is not in the table. The context comes from the field initialize() filled
# in, for the same reason the handle() path uses it.
.method public static a(Ljava/lang/CharSequence;)Ljava/lang/String;
    .locals 3

    sget-object v0, Lcom/google/android/inputmethod/pinyin/pairauto/PairedPunctuationHook;->a:Landroid/content/Context;

    if-eqz v0, :no

    invoke-static {v0}, Lcom/google/android/inputmethod/pinyin/pairauto/PairedPunctuationHook;->isUserLocked(Landroid/content/Context;)Z

    move-result v1

    if-eqz v1, :db_not_locked

    const/4 v0, 0x0

    return-object v0

    :db_not_locked
    invoke-static {v0}, Landroid/preference/PreferenceManager;->getDefaultSharedPreferences(Landroid/content/Context;)Landroid/content/SharedPreferences;

    move-result-object v0

    const-string v1, "enable_paired_punctuation_completion"

    const/4 v2, 0x1

    invoke-interface {v0, v1, v2}, Landroid/content/SharedPreferences;->getBoolean(Ljava/lang/String;Z)Z

    move-result v0

    if-eqz v0, :no

    if-eqz p0, :no

    invoke-static {p0}, Ljava/lang/String;->valueOf(Ljava/lang/Object;)Ljava/lang/String;

    move-result-object v0

    invoke-static {v0}, Lcom/google/android/inputmethod/pinyin/pairauto/PairedPunctuationProcessor;->a(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    return-object v0

    :no
    const/4 v0, 0x0

    return-object v0
.end method


.method public static a(Landroid/content/Context;Lcom/google/android/apps/inputmethod/libs/framework/core/IImeDelegate;Lcom/google/android/apps/inputmethod/libs/framework/core/Event;)Z
    .locals 8

    const/4 v0, 0x0

    # Prefer the context captured in initialize(); keep the argument, which is
    # AbstractIme.mContext and therefore null on this path, as the fallback.
    sget-object v1, Lcom/google/android/inputmethod/pinyin/pairauto/PairedPunctuationHook;->a:Landroid/content/Context;

    if-eqz v1, :context_ready

    move-object p0, v1

    :context_ready
    if-eqz p0, :done

    invoke-static {p0}, Lcom/google/android/inputmethod/pinyin/pairauto/PairedPunctuationHook;->isUserLocked(Landroid/content/Context;)Z

    move-result v2

    if-eqz v2, :db_not_locked

    return v0

    :db_not_locked
    if-eqz p1, :done

    if-eqz p2, :done

    invoke-static {p0}, Landroid/preference/PreferenceManager;->getDefaultSharedPreferences(Landroid/content/Context;)Landroid/content/SharedPreferences;

    move-result-object v1

    const-string v2, "enable_paired_punctuation_completion"

    const/4 v3, 0x1

    invoke-interface {v1, v2, v3}, Landroid/content/SharedPreferences;->getBoolean(Ljava/lang/String;Z)Z

    move-result v1

    if-eqz v1, :done

    iget-object v1, p2, Lcom/google/android/apps/inputmethod/libs/framework/core/Event;->a:[Lcom/google/android/apps/inputmethod/libs/framework/core/KeyData;

    if-eqz v1, :done

    array-length v2, v1

    if-lez v2, :done

    const/4 v2, 0x0

    aget-object v1, v1, v2

    if-eqz v1, :done

    # DEL carries no intent, so it is screened before the COMMIT guard below.
    # Only a caret sitting between the two halves of a pair is taken over, and
    # only then is the forwarded deletion replaced by one that removes both
    # halves. Everything else falls through unchanged.
    iget v2, v1, Lcom/google/android/apps/inputmethod/libs/framework/core/KeyData;->a:I

    const/16 v3, 0x43

    if-ne v2, v3, :cond_intent

    const/4 v2, 0x1

    const/4 v3, 0x0

    invoke-interface {p1, v2, v2, v3}, Lcom/google/android/apps/inputmethod/libs/framework/core/IImeDelegate;->getSurroundingText(III)Lcom/google/android/apps/inputmethod/libs/framework/core/SurroundingText;

    move-result-object v4

    if-eqz v4, :cond_intent

    iget-object v2, v4, Lcom/google/android/apps/inputmethod/libs/framework/core/SurroundingText;->c:Ljava/lang/CharSequence;

    invoke-static {v2}, Landroid/text/TextUtils;->isEmpty(Ljava/lang/CharSequence;)Z

    move-result v2

    if-eqz v2, :cond_intent

    iget-object v2, v4, Lcom/google/android/apps/inputmethod/libs/framework/core/SurroundingText;->a:Ljava/lang/CharSequence;

    iget-object v3, v4, Lcom/google/android/apps/inputmethod/libs/framework/core/SurroundingText;->b:Ljava/lang/CharSequence;

    if-eqz v2, :cond_intent

    if-eqz v3, :cond_intent

    invoke-static {v2}, Ljava/lang/String;->valueOf(Ljava/lang/Object;)Ljava/lang/String;

    move-result-object v2

    invoke-static {v3}, Ljava/lang/String;->valueOf(Ljava/lang/Object;)Ljava/lang/String;

    move-result-object v3

    invoke-static {v2}, Lcom/google/android/inputmethod/pinyin/pairauto/PairedPunctuationProcessor;->a(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v4

    if-eqz v4, :cond_intent

    invoke-virtual {v4, v3}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v4

    if-eqz v4, :cond_intent

    const/4 v2, 0x1

    const/4 v3, 0x1

    const-string v4, ""

    const/4 v5, 0x0

    invoke-interface {p1, v2, v3, v4, v5}, Lcom/google/android/apps/inputmethod/libs/framework/core/IImeDelegate;->replaceText(IILjava/lang/CharSequence;Z)V

    const/4 v0, 0x1

    return v0

    :cond_intent
    iget-object v2, v1, Lcom/google/android/apps/inputmethod/libs/framework/core/KeyData;->a:Lcom/google/android/apps/inputmethod/libs/framework/core/KeyData$a;

    sget-object v3, Lcom/google/android/apps/inputmethod/libs/framework/core/KeyData$a;->COMMIT:Lcom/google/android/apps/inputmethod/libs/framework/core/KeyData$a;

    if-ne v2, v3, :done

    iget-object v2, v1, Lcom/google/android/apps/inputmethod/libs/framework/core/KeyData;->a:Ljava/lang/Object;

    instance-of v3, v2, Ljava/lang/String;

    if-eqz v3, :done

    check-cast v2, Ljava/lang/String;

    invoke-virtual {v2}, Ljava/lang/String;->length()I

    move-result v3

    const/4 v4, 0x1

    if-ne v3, v4, :done

    invoke-static {v2}, Lcom/google/android/inputmethod/pinyin/pairauto/PairedPunctuationProcessor;->a(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v3

    if-eqz v3, :done

    # The closing half already follows the caret, so the pair is already there.
    # Completing again would leave a stray half behind. Declining hands the
    # event back to the stock path, which inserts the opening half alone.
    # v5 and v6 are free here, and v2 must stay the opening half for the
    # builder below.
    const/4 v5, 0x1

    const/4 v6, 0x0

    invoke-interface {p1, v5, v6}, Lcom/google/android/apps/inputmethod/libs/framework/core/IImeDelegate;->getTextAfterCursor(II)Ljava/lang/CharSequence;

    move-result-object v5

    if-eqz v5, :cond_build

    invoke-static {v5}, Ljava/lang/String;->valueOf(Ljava/lang/Object;)Ljava/lang/String;

    move-result-object v5

    invoke-virtual {v3, v5}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v5

    if-nez v5, :done

    :cond_build
    new-instance v4, Ljava/lang/StringBuilder;

    invoke-direct {v4}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v4, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v4, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v4}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v2

    invoke-interface {p1}, Lcom/google/android/apps/inputmethod/libs/framework/core/IImeDelegate;->finishComposingText()V

    const/4 v3, 0x0

    const/4 v4, 0x1

    invoke-interface {p1, v2, v3, v4}, Lcom/google/android/apps/inputmethod/libs/framework/core/IImeDelegate;->commitText(Ljava/lang/CharSequence;ZI)V

    const/4 v2, -0x1

    const/4 v3, -0x1

    invoke-interface {p1, v2, v3}, Lcom/google/android/apps/inputmethod/libs/framework/core/IImeDelegate;->offsetSelection(II)V

    const/4 v0, 0x1

    :done
    return v0
.end method
