.class final Lcom/google/android/inputmethod/pinyin/headerplatform/InlineAutofillRemoteContent;
.super Ljava/lang/Object;
.source "InlineAutofillRemoteContent.java"

# interfaces
.implements Lcom/google/android/inputmethod/pinyin/headerplatform/HeaderRenderedContent;
.implements Landroid/view/View$OnLayoutChangeListener;
.implements Ljava/lang/Runnable;


# static fields
.field private static final NEXT_DESCRIPTION_RES_ID:I = 0x7f1101ff

.field private static final PREVIOUS_DESCRIPTION_RES_ID:I = 0x7f110200

.field private static final RAIL_WIDTH_RES_ID:I = 0x7f0d0206


# instance fields
.field private final candidateSlot:Lcom/google/android/inputmethod/pinyin/headerplatform/HeaderVisualSlot;

.field private currentIndex:I

.field private final leadingInset:I

.field private final nextSlot:Lcom/google/android/inputmethod/pinyin/headerplatform/HeaderActionSlot;

.field private final previousSlot:Lcom/google/android/inputmethod/pinyin/headerplatform/HeaderActionSlot;

.field private final railWidth:I

.field private released:Z

.field private final root:Landroid/widget/FrameLayout;

.field private final trailingInset:I

.field private final views:Ljava/util/ArrayList;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/ArrayList<",
            "Landroid/view/View;",
            ">;"
        }
    .end annotation
.end field


# direct methods
.method constructor <init>(Landroid/content/Context;Lcom/google/android/inputmethod/pinyin/headerplatform/InlineAutofillRemotePayload;Lcom/google/android/inputmethod/pinyin/headerplatform/HeaderChromeFactory;)V
    .locals 4

    .line 39
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 30
    new-instance v0, Ljava/util/ArrayList;

    invoke-direct {v0}, Ljava/util/ArrayList;-><init>()V

    iput-object v0, p0, Lcom/google/android/inputmethod/pinyin/headerplatform/InlineAutofillRemoteContent;->views:Ljava/util/ArrayList;

    .line 40
    if-eqz p3, :cond_1

    .line 41
    new-instance v0, Landroid/widget/FrameLayout;

    invoke-direct {v0, p1}, Landroid/widget/FrameLayout;-><init>(Landroid/content/Context;)V

    iput-object v0, p0, Lcom/google/android/inputmethod/pinyin/headerplatform/InlineAutofillRemoteContent;->root:Landroid/widget/FrameLayout;

    .line 42
    iget-object v0, p0, Lcom/google/android/inputmethod/pinyin/headerplatform/InlineAutofillRemoteContent;->root:Landroid/widget/FrameLayout;

    const/4 v1, 0x1

    invoke-virtual {v0, v1}, Landroid/widget/FrameLayout;->setClipChildren(Z)V

    .line 43
    iget-object v0, p0, Lcom/google/android/inputmethod/pinyin/headerplatform/InlineAutofillRemoteContent;->root:Landroid/widget/FrameLayout;

    invoke-virtual {v0, v1}, Landroid/widget/FrameLayout;->setClipToPadding(Z)V

    .line 44
    iget-object v0, p0, Lcom/google/android/inputmethod/pinyin/headerplatform/InlineAutofillRemoteContent;->root:Landroid/widget/FrameLayout;

    const/4 v1, 0x0

    invoke-virtual {v0, v1}, Landroid/widget/FrameLayout;->setSaveEnabled(Z)V

    .line 45
    invoke-virtual {p1}, Landroid/content/Context;->getResources()Landroid/content/res/Resources;

    move-result-object v0

    const v2, 0x7f0d0206

    invoke-virtual {v0, v2}, Landroid/content/res/Resources;->getDimensionPixelSize(I)I

    move-result v0

    .line 48
    invoke-interface {p3}, Lcom/google/android/inputmethod/pinyin/headerplatform/HeaderChromeFactory;->createCandidateChromeSlot()Lcom/google/android/inputmethod/pinyin/headerplatform/HeaderVisualSlot;

    move-result-object v2

    iput-object v2, p0, Lcom/google/android/inputmethod/pinyin/headerplatform/InlineAutofillRemoteContent;->candidateSlot:Lcom/google/android/inputmethod/pinyin/headerplatform/HeaderVisualSlot;

    .line 51
    iget-object v2, p0, Lcom/google/android/inputmethod/pinyin/headerplatform/InlineAutofillRemoteContent;->candidateSlot:Lcom/google/android/inputmethod/pinyin/headerplatform/HeaderVisualSlot;

    invoke-virtual {v2}, Lcom/google/android/inputmethod/pinyin/headerplatform/HeaderVisualSlot;->getSeparator()Landroid/view/View;

    move-result-object v2

    const/16 v3, 0x8

    invoke-virtual {v2, v3}, Landroid/view/View;->setVisibility(I)V

    .line 52
    sget-object v2, Lcom/google/android/inputmethod/pinyin/headerplatform/HeaderActionKind;->PREVIOUS:Lcom/google/android/inputmethod/pinyin/headerplatform/HeaderActionKind;

    invoke-interface {p3, v2}, Lcom/google/android/inputmethod/pinyin/headerplatform/HeaderChromeFactory;->createActionChromeSlot(Lcom/google/android/inputmethod/pinyin/headerplatform/HeaderActionKind;)Lcom/google/android/inputmethod/pinyin/headerplatform/HeaderActionSlot;

    move-result-object v2

    iput-object v2, p0, Lcom/google/android/inputmethod/pinyin/headerplatform/InlineAutofillRemoteContent;->previousSlot:Lcom/google/android/inputmethod/pinyin/headerplatform/HeaderActionSlot;

    .line 53
    sget-object v2, Lcom/google/android/inputmethod/pinyin/headerplatform/HeaderActionKind;->NEXT:Lcom/google/android/inputmethod/pinyin/headerplatform/HeaderActionKind;

    invoke-interface {p3, v2}, Lcom/google/android/inputmethod/pinyin/headerplatform/HeaderChromeFactory;->createActionChromeSlot(Lcom/google/android/inputmethod/pinyin/headerplatform/HeaderActionKind;)Lcom/google/android/inputmethod/pinyin/headerplatform/HeaderActionSlot;

    move-result-object p3

    iput-object p3, p0, Lcom/google/android/inputmethod/pinyin/headerplatform/InlineAutofillRemoteContent;->nextSlot:Lcom/google/android/inputmethod/pinyin/headerplatform/HeaderActionSlot;

    .line 54
    iget-object p3, p0, Lcom/google/android/inputmethod/pinyin/headerplatform/InlineAutofillRemoteContent;->nextSlot:Lcom/google/android/inputmethod/pinyin/headerplatform/HeaderActionSlot;

    invoke-virtual {p3}, Lcom/google/android/inputmethod/pinyin/headerplatform/HeaderActionSlot;->getRailWidth()I

    move-result p3

    if-lez p3, :cond_0

    .line 55
    iget-object p3, p0, Lcom/google/android/inputmethod/pinyin/headerplatform/InlineAutofillRemoteContent;->nextSlot:Lcom/google/android/inputmethod/pinyin/headerplatform/HeaderActionSlot;

    invoke-virtual {p3}, Lcom/google/android/inputmethod/pinyin/headerplatform/HeaderActionSlot;->getRailWidth()I

    move-result v0

    goto :goto_0

    :cond_0
    nop

    :goto_0
    iput v0, p0, Lcom/google/android/inputmethod/pinyin/headerplatform/InlineAutofillRemoteContent;->railWidth:I

    .line 56
    iget-object p3, p0, Lcom/google/android/inputmethod/pinyin/headerplatform/InlineAutofillRemoteContent;->previousSlot:Lcom/google/android/inputmethod/pinyin/headerplatform/HeaderActionSlot;

    invoke-virtual {p3}, Lcom/google/android/inputmethod/pinyin/headerplatform/HeaderActionSlot;->getLeadingInset()I

    move-result p3

    iput p3, p0, Lcom/google/android/inputmethod/pinyin/headerplatform/InlineAutofillRemoteContent;->leadingInset:I

    .line 57
    iget-object p3, p0, Lcom/google/android/inputmethod/pinyin/headerplatform/InlineAutofillRemoteContent;->nextSlot:Lcom/google/android/inputmethod/pinyin/headerplatform/HeaderActionSlot;

    invoke-virtual {p3}, Lcom/google/android/inputmethod/pinyin/headerplatform/HeaderActionSlot;->getTrailingInset()I

    move-result p3

    iput p3, p0, Lcom/google/android/inputmethod/pinyin/headerplatform/InlineAutofillRemoteContent;->trailingInset:I

    .line 58
    iget-object p3, p0, Lcom/google/android/inputmethod/pinyin/headerplatform/InlineAutofillRemoteContent;->root:Landroid/widget/FrameLayout;

    iget-object v0, p0, Lcom/google/android/inputmethod/pinyin/headerplatform/InlineAutofillRemoteContent;->candidateSlot:Lcom/google/android/inputmethod/pinyin/headerplatform/HeaderVisualSlot;

    invoke-virtual {v0}, Lcom/google/android/inputmethod/pinyin/headerplatform/HeaderVisualSlot;->getRoot()Landroid/view/View;

    move-result-object v0

    invoke-virtual {p2}, Lcom/google/android/inputmethod/pinyin/headerplatform/InlineAutofillRemotePayload;->getViews()Ljava/util/List;

    move-result-object v2

    invoke-direct {p0, p1, v2}, Lcom/google/android/inputmethod/pinyin/headerplatform/InlineAutofillRemoteContent;->contentParams(Landroid/content/Context;Ljava/util/List;)Landroid/widget/FrameLayout$LayoutParams;

    move-result-object v2

    invoke-virtual {p3, v0, v2}, Landroid/widget/FrameLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    .line 59
    iget-object p3, p0, Lcom/google/android/inputmethod/pinyin/headerplatform/InlineAutofillRemoteContent;->root:Landroid/widget/FrameLayout;

    iget-object v0, p0, Lcom/google/android/inputmethod/pinyin/headerplatform/InlineAutofillRemoteContent;->previousSlot:Lcom/google/android/inputmethod/pinyin/headerplatform/HeaderActionSlot;

    invoke-virtual {v0}, Lcom/google/android/inputmethod/pinyin/headerplatform/HeaderActionSlot;->getRoot()Landroid/view/View;

    move-result-object v0

    const v2, 0x800003

    iget v3, p0, Lcom/google/android/inputmethod/pinyin/headerplatform/InlineAutofillRemoteContent;->leadingInset:I

    invoke-direct {p0, v2, v3}, Lcom/google/android/inputmethod/pinyin/headerplatform/InlineAutofillRemoteContent;->railParams(II)Landroid/widget/FrameLayout$LayoutParams;

    move-result-object v2

    invoke-virtual {p3, v0, v2}, Landroid/widget/FrameLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    .line 60
    iget-object p3, p0, Lcom/google/android/inputmethod/pinyin/headerplatform/InlineAutofillRemoteContent;->root:Landroid/widget/FrameLayout;

    iget-object v0, p0, Lcom/google/android/inputmethod/pinyin/headerplatform/InlineAutofillRemoteContent;->nextSlot:Lcom/google/android/inputmethod/pinyin/headerplatform/HeaderActionSlot;

    invoke-virtual {v0}, Lcom/google/android/inputmethod/pinyin/headerplatform/HeaderActionSlot;->getRoot()Landroid/view/View;

    move-result-object v0

    const v2, 0x800005

    iget v3, p0, Lcom/google/android/inputmethod/pinyin/headerplatform/InlineAutofillRemoteContent;->trailingInset:I

    invoke-direct {p0, v2, v3}, Lcom/google/android/inputmethod/pinyin/headerplatform/InlineAutofillRemoteContent;->railParams(II)Landroid/widget/FrameLayout$LayoutParams;

    move-result-object v2

    invoke-virtual {p3, v0, v2}, Landroid/widget/FrameLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    .line 61
    iget-object p3, p0, Lcom/google/android/inputmethod/pinyin/headerplatform/InlineAutofillRemoteContent;->previousSlot:Lcom/google/android/inputmethod/pinyin/headerplatform/HeaderActionSlot;

    invoke-virtual {p3}, Lcom/google/android/inputmethod/pinyin/headerplatform/HeaderActionSlot;->getRoot()Landroid/view/View;

    move-result-object p3

    .line 62
    const v0, 0x7f110200

    invoke-virtual {p1, v0}, Landroid/content/Context;->getText(I)Ljava/lang/CharSequence;

    move-result-object v0

    .line 61
    invoke-virtual {p3, v0}, Landroid/view/View;->setContentDescription(Ljava/lang/CharSequence;)V

    .line 63
    iget-object p3, p0, Lcom/google/android/inputmethod/pinyin/headerplatform/InlineAutofillRemoteContent;->nextSlot:Lcom/google/android/inputmethod/pinyin/headerplatform/HeaderActionSlot;

    invoke-virtual {p3}, Lcom/google/android/inputmethod/pinyin/headerplatform/HeaderActionSlot;->getRoot()Landroid/view/View;

    move-result-object p3

    const v0, 0x7f1101ff

    invoke-virtual {p1, v0}, Landroid/content/Context;->getText(I)Ljava/lang/CharSequence;

    move-result-object p1

    invoke-virtual {p3, p1}, Landroid/view/View;->setContentDescription(Ljava/lang/CharSequence;)V

    .line 64
    iget-object p1, p0, Lcom/google/android/inputmethod/pinyin/headerplatform/InlineAutofillRemoteContent;->previousSlot:Lcom/google/android/inputmethod/pinyin/headerplatform/HeaderActionSlot;

    invoke-virtual {p1}, Lcom/google/android/inputmethod/pinyin/headerplatform/HeaderActionSlot;->getRoot()Landroid/view/View;

    move-result-object p1

    new-instance p3, Lcom/google/android/inputmethod/pinyin/headerplatform/InlineAutofillRemoteContent$1;

    invoke-direct {p3, p0}, Lcom/google/android/inputmethod/pinyin/headerplatform/InlineAutofillRemoteContent$1;-><init>(Lcom/google/android/inputmethod/pinyin/headerplatform/InlineAutofillRemoteContent;)V

    invoke-virtual {p1, p3}, Landroid/view/View;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    .line 70
    iget-object p1, p0, Lcom/google/android/inputmethod/pinyin/headerplatform/InlineAutofillRemoteContent;->nextSlot:Lcom/google/android/inputmethod/pinyin/headerplatform/HeaderActionSlot;

    invoke-virtual {p1}, Lcom/google/android/inputmethod/pinyin/headerplatform/HeaderActionSlot;->getRoot()Landroid/view/View;

    move-result-object p1

    new-instance p3, Lcom/google/android/inputmethod/pinyin/headerplatform/InlineAutofillRemoteContent$2;

    invoke-direct {p3, p0}, Lcom/google/android/inputmethod/pinyin/headerplatform/InlineAutofillRemoteContent$2;-><init>(Lcom/google/android/inputmethod/pinyin/headerplatform/InlineAutofillRemoteContent;)V

    invoke-virtual {p1, p3}, Landroid/view/View;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    .line 76
    invoke-virtual {p2}, Lcom/google/android/inputmethod/pinyin/headerplatform/InlineAutofillRemotePayload;->getViews()Ljava/util/List;

    move-result-object p1

    invoke-direct {p0, p1}, Lcom/google/android/inputmethod/pinyin/headerplatform/InlineAutofillRemoteContent;->mount(Ljava/util/List;)V

    .line 77
    iget-object p1, p0, Lcom/google/android/inputmethod/pinyin/headerplatform/InlineAutofillRemoteContent;->root:Landroid/widget/FrameLayout;

    invoke-virtual {p1, p0}, Landroid/widget/FrameLayout;->addOnLayoutChangeListener(Landroid/view/View$OnLayoutChangeListener;)V

    .line 78
    invoke-direct {p0, v1}, Lcom/google/android/inputmethod/pinyin/headerplatform/InlineAutofillRemoteContent;->showIndex(I)V

    .line 79
    return-void

    .line 40
    :cond_1
    new-instance p1, Ljava/lang/IllegalArgumentException;

    const-string p2, "chrome factory is missing"

    invoke-direct {p1, p2}, Ljava/lang/IllegalArgumentException;-><init>(Ljava/lang/String;)V

    throw p1
.end method

.method static synthetic access$000(Lcom/google/android/inputmethod/pinyin/headerplatform/InlineAutofillRemoteContent;)I
    .locals 0

    .line 20
    iget p0, p0, Lcom/google/android/inputmethod/pinyin/headerplatform/InlineAutofillRemoteContent;->currentIndex:I

    return p0
.end method

.method static synthetic access$100(Lcom/google/android/inputmethod/pinyin/headerplatform/InlineAutofillRemoteContent;I)V
    .locals 0

    .line 20
    invoke-direct {p0, p1}, Lcom/google/android/inputmethod/pinyin/headerplatform/InlineAutofillRemoteContent;->showIndex(I)V

    return-void
.end method

.method static synthetic access$200(Lcom/google/android/inputmethod/pinyin/headerplatform/InlineAutofillRemoteContent;Landroid/view/View;)V
    .locals 0

    .line 20
    invoke-direct {p0, p1}, Lcom/google/android/inputmethod/pinyin/headerplatform/InlineAutofillRemoteContent;->onRemoteSuggestionClick(Landroid/view/View;)V

    return-void
.end method

.method private contentParams(Landroid/content/Context;Ljava/util/List;)Landroid/widget/FrameLayout$LayoutParams;
    .locals 1
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Landroid/content/Context;",
            "Ljava/util/List<",
            "Landroid/view/View;",
            ">;)",
            "Landroid/widget/FrameLayout$LayoutParams;"
        }
    .end annotation

    .line 205
    new-instance p1, Landroid/widget/FrameLayout$LayoutParams;

    const/4 p2, -0x1

    const/16 v0, 0x11

    invoke-direct {p1, p2, p2, v0}, Landroid/widget/FrameLayout$LayoutParams;-><init>(III)V

    return-object p1
.end method

.method private currentCardScale()F
    .locals 3

    .line 175
    new-instance v0, Landroid/graphics/Rect;

    invoke-direct {v0}, Landroid/graphics/Rect;-><init>()V

    .line 176
    iget-object v1, p0, Lcom/google/android/inputmethod/pinyin/headerplatform/InlineAutofillRemoteContent;->previousSlot:Lcom/google/android/inputmethod/pinyin/headerplatform/HeaderActionSlot;

    invoke-virtual {v1}, Lcom/google/android/inputmethod/pinyin/headerplatform/HeaderActionSlot;->getRoot()Landroid/view/View;

    move-result-object v1

    .line 177
    if-eqz v1, :cond_0

    invoke-virtual {v1}, Landroid/view/View;->getWidth()I

    move-result v2

    if-lez v2, :cond_0

    invoke-virtual {v1, v0}, Landroid/view/View;->getGlobalVisibleRect(Landroid/graphics/Rect;)Z

    move-result v2

    if-eqz v2, :cond_0

    .line 178
    invoke-virtual {v0}, Landroid/graphics/Rect;->width()I

    move-result v2

    if-lez v2, :cond_0

    .line 179
    invoke-virtual {v0}, Landroid/graphics/Rect;->width()I

    move-result v0

    int-to-float v0, v0

    invoke-virtual {v1}, Landroid/view/View;->getWidth()I

    move-result v1

    int-to-float v1, v1

    div-float/2addr v0, v1

    return v0

    .line 181
    :cond_0
    iget-object v0, p0, Lcom/google/android/inputmethod/pinyin/headerplatform/InlineAutofillRemoteContent;->root:Landroid/widget/FrameLayout;

    invoke-virtual {v0}, Landroid/widget/FrameLayout;->getContext()Landroid/content/Context;

    move-result-object v0

    invoke-static {v0}, Lcom/google/android/inputmethod/pinyin/FloatingKeyboardCompat;->currentCardScale(Landroid/content/Context;)F

    move-result v0

    return v0
.end method

.method private mount(Ljava/util/List;)V
    .locals 6
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/util/List<",
            "Landroid/view/View;",
            ">;)V"
        }
    .end annotation

    .line 111
    iget-object v0, p0, Lcom/google/android/inputmethod/pinyin/headerplatform/InlineAutofillRemoteContent;->candidateSlot:Lcom/google/android/inputmethod/pinyin/headerplatform/HeaderVisualSlot;

    invoke-virtual {v0}, Lcom/google/android/inputmethod/pinyin/headerplatform/HeaderVisualSlot;->getContentHost()Landroid/widget/FrameLayout;

    move-result-object v0

    .line 112
    invoke-interface {p1}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object p1

    :goto_0
    invoke-interface {p1}, Ljava/util/Iterator;->hasNext()Z

    move-result v1

    if-eqz v1, :cond_3

    invoke-interface {p1}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Landroid/view/View;

    .line 113
    invoke-virtual {v1}, Landroid/view/View;->getParent()Landroid/view/ViewParent;

    move-result-object v2

    .line 114
    instance-of v3, v2, Landroid/view/ViewGroup;

    if-eqz v3, :cond_0

    check-cast v2, Landroid/view/ViewGroup;

    invoke-virtual {v2, v1}, Landroid/view/ViewGroup;->removeView(Landroid/view/View;)V

    .line 115
    :cond_0
    invoke-virtual {v1}, Landroid/view/View;->getLayoutParams()Landroid/view/ViewGroup$LayoutParams;

    move-result-object v2

    .line 116
    const/4 v3, -0x1

    if-eqz v2, :cond_1

    iget v4, v2, Landroid/view/ViewGroup$LayoutParams;->width:I

    if-lez v4, :cond_1

    .line 117
    iget v4, v2, Landroid/view/ViewGroup$LayoutParams;->width:I

    goto :goto_1

    :cond_1
    const/4 v4, -0x1

    .line 118
    :goto_1
    if-eqz v2, :cond_2

    iget v5, v2, Landroid/view/ViewGroup$LayoutParams;->height:I

    if-lez v5, :cond_2

    .line 119
    iget v3, v2, Landroid/view/ViewGroup$LayoutParams;->height:I

    goto :goto_2

    :cond_2
    nop

    .line 120
    :goto_2
    new-instance v2, Landroid/widget/FrameLayout$LayoutParams;

    const/16 v5, 0x11

    invoke-direct {v2, v4, v3, v5}, Landroid/widget/FrameLayout$LayoutParams;-><init>(III)V

    .line 122
    invoke-virtual {v0, v1, v2}, Landroid/widget/FrameLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    .line 123
    iget-object v2, p0, Lcom/google/android/inputmethod/pinyin/headerplatform/InlineAutofillRemoteContent;->views:Ljava/util/ArrayList;

    invoke-virtual {v2, v1}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    .line 127
    new-instance v2, Lcom/google/android/inputmethod/pinyin/headerplatform/InlineAutofillRemoteContent$3;

    invoke-direct {v2, p0}, Lcom/google/android/inputmethod/pinyin/headerplatform/InlineAutofillRemoteContent$3;-><init>(Lcom/google/android/inputmethod/pinyin/headerplatform/InlineAutofillRemoteContent;)V

    invoke-virtual {v1, v2}, Landroid/view/View;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    .line 132
    goto :goto_0

    .line 133
    :cond_3
    return-void
.end method

.method private onRemoteSuggestionClick(Landroid/view/View;)V
    .locals 2

    .line 136
    iget-boolean v0, p0, Lcom/google/android/inputmethod/pinyin/headerplatform/InlineAutofillRemoteContent;->released:Z

    if-nez v0, :cond_1

    iget-object v0, p0, Lcom/google/android/inputmethod/pinyin/headerplatform/InlineAutofillRemoteContent;->root:Landroid/widget/FrameLayout;

    invoke-virtual {v0}, Landroid/widget/FrameLayout;->getVisibility()I

    move-result v0

    if-nez v0, :cond_1

    iget v0, p0, Lcom/google/android/inputmethod/pinyin/headerplatform/InlineAutofillRemoteContent;->currentIndex:I

    if-ltz v0, :cond_1

    iget v0, p0, Lcom/google/android/inputmethod/pinyin/headerplatform/InlineAutofillRemoteContent;->currentIndex:I

    iget-object v1, p0, Lcom/google/android/inputmethod/pinyin/headerplatform/InlineAutofillRemoteContent;->views:Ljava/util/ArrayList;

    .line 137
    invoke-virtual {v1}, Ljava/util/ArrayList;->size()I

    move-result v1

    if-ge v0, v1, :cond_1

    iget-object v0, p0, Lcom/google/android/inputmethod/pinyin/headerplatform/InlineAutofillRemoteContent;->views:Ljava/util/ArrayList;

    iget v1, p0, Lcom/google/android/inputmethod/pinyin/headerplatform/InlineAutofillRemoteContent;->currentIndex:I

    .line 138
    invoke-virtual {v0, v1}, Ljava/util/ArrayList;->get(I)Ljava/lang/Object;

    move-result-object v0

    if-ne v0, p1, :cond_1

    invoke-virtual {p1}, Landroid/view/View;->isEnabled()Z

    move-result v0

    if-eqz v0, :cond_1

    .line 139
    invoke-virtual {p1}, Landroid/view/View;->getVisibility()I

    move-result v0

    if-eqz v0, :cond_0

    goto :goto_0

    .line 140
    :cond_0
    invoke-static {p1}, Lcom/google/android/inputmethod/pinyin/InlineAutofillFeedbackCompat;->perform(Landroid/view/View;)V

    .line 141
    return-void

    .line 139
    :cond_1
    :goto_0
    return-void
.end method

.method private railParams(II)Landroid/widget/FrameLayout$LayoutParams;
    .locals 3

    .line 210
    new-instance v0, Landroid/widget/FrameLayout$LayoutParams;

    iget v1, p0, Lcom/google/android/inputmethod/pinyin/headerplatform/InlineAutofillRemoteContent;->railWidth:I

    const/4 v2, -0x1

    invoke-direct {v0, v1, v2, p1}, Landroid/widget/FrameLayout$LayoutParams;-><init>(III)V

    .line 212
    const v1, 0x800003

    if-ne p1, v1, :cond_0

    iput p2, v0, Landroid/widget/FrameLayout$LayoutParams;->leftMargin:I

    goto :goto_0

    .line 213
    :cond_0
    iput p2, v0, Landroid/widget/FrameLayout$LayoutParams;->rightMargin:I

    .line 214
    :goto_0
    return-object v0
.end method

.method private showIndex(I)V
    .locals 5

    .line 144
    iget-boolean v0, p0, Lcom/google/android/inputmethod/pinyin/headerplatform/InlineAutofillRemoteContent;->released:Z

    if-nez v0, :cond_7

    if-ltz p1, :cond_7

    iget-object v0, p0, Lcom/google/android/inputmethod/pinyin/headerplatform/InlineAutofillRemoteContent;->views:Ljava/util/ArrayList;

    invoke-virtual {v0}, Ljava/util/ArrayList;->size()I

    move-result v0

    if-lt p1, v0, :cond_0

    goto :goto_5

    .line 145
    :cond_0
    iput p1, p0, Lcom/google/android/inputmethod/pinyin/headerplatform/InlineAutofillRemoteContent;->currentIndex:I

    .line 146
    const/4 p1, 0x0

    const/4 v0, 0x0

    :goto_0
    iget-object v1, p0, Lcom/google/android/inputmethod/pinyin/headerplatform/InlineAutofillRemoteContent;->views:Ljava/util/ArrayList;

    invoke-virtual {v1}, Ljava/util/ArrayList;->size()I

    move-result v1

    const/4 v2, 0x1

    if-ge v0, v1, :cond_4

    .line 147
    iget-object v1, p0, Lcom/google/android/inputmethod/pinyin/headerplatform/InlineAutofillRemoteContent;->views:Ljava/util/ArrayList;

    invoke-virtual {v1, v0}, Ljava/util/ArrayList;->get(I)Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Landroid/view/View;

    .line 148
    iget v3, p0, Lcom/google/android/inputmethod/pinyin/headerplatform/InlineAutofillRemoteContent;->currentIndex:I

    if-ne v0, v3, :cond_1

    goto :goto_1

    :cond_1
    const/4 v2, 0x0

    .line 149
    :goto_1
    const/4 v3, 0x0

    invoke-virtual {v1, v3}, Landroid/view/View;->setTranslationX(F)V

    .line 150
    const/4 v3, 0x4

    if-eqz v2, :cond_2

    const/4 v4, 0x0

    goto :goto_2

    :cond_2
    const/4 v4, 0x4

    :goto_2
    invoke-virtual {v1, v4}, Landroid/view/View;->setVisibility(I)V

    .line 151
    invoke-virtual {v1, v2}, Landroid/view/View;->setEnabled(Z)V

    .line 152
    if-eqz v2, :cond_3

    .line 153
    const/4 v3, 0x0

    goto :goto_3

    .line 154
    :cond_3
    nop

    .line 152
    :goto_3
    invoke-virtual {v1, v3}, Landroid/view/View;->setImportantForAccessibility(I)V

    .line 146
    add-int/lit8 v0, v0, 0x1

    goto :goto_0

    .line 159
    :cond_4
    iget-object v0, p0, Lcom/google/android/inputmethod/pinyin/headerplatform/InlineAutofillRemoteContent;->previousSlot:Lcom/google/android/inputmethod/pinyin/headerplatform/HeaderActionSlot;

    invoke-virtual {v0}, Lcom/google/android/inputmethod/pinyin/headerplatform/HeaderActionSlot;->getRoot()Landroid/view/View;

    move-result-object v0

    invoke-virtual {v0, p1}, Landroid/view/View;->setVisibility(I)V

    .line 160
    iget-object v0, p0, Lcom/google/android/inputmethod/pinyin/headerplatform/InlineAutofillRemoteContent;->nextSlot:Lcom/google/android/inputmethod/pinyin/headerplatform/HeaderActionSlot;

    invoke-virtual {v0}, Lcom/google/android/inputmethod/pinyin/headerplatform/HeaderActionSlot;->getRoot()Landroid/view/View;

    move-result-object v0

    invoke-virtual {v0, p1}, Landroid/view/View;->setVisibility(I)V

    .line 161
    iget-object v0, p0, Lcom/google/android/inputmethod/pinyin/headerplatform/InlineAutofillRemoteContent;->previousSlot:Lcom/google/android/inputmethod/pinyin/headerplatform/HeaderActionSlot;

    iget v1, p0, Lcom/google/android/inputmethod/pinyin/headerplatform/InlineAutofillRemoteContent;->currentIndex:I

    if-lez v1, :cond_5

    const/4 v1, 0x1

    goto :goto_4

    :cond_5
    const/4 v1, 0x0

    :goto_4
    invoke-virtual {v0, v1}, Lcom/google/android/inputmethod/pinyin/headerplatform/HeaderActionSlot;->setEnabled(Z)V

    .line 162
    iget-object v0, p0, Lcom/google/android/inputmethod/pinyin/headerplatform/InlineAutofillRemoteContent;->nextSlot:Lcom/google/android/inputmethod/pinyin/headerplatform/HeaderActionSlot;

    iget v1, p0, Lcom/google/android/inputmethod/pinyin/headerplatform/InlineAutofillRemoteContent;->currentIndex:I

    add-int/2addr v1, v2

    iget-object v3, p0, Lcom/google/android/inputmethod/pinyin/headerplatform/InlineAutofillRemoteContent;->views:Ljava/util/ArrayList;

    invoke-virtual {v3}, Ljava/util/ArrayList;->size()I

    move-result v3

    if-ge v1, v3, :cond_6

    const/4 p1, 0x1

    :cond_6
    invoke-virtual {v0, p1}, Lcom/google/android/inputmethod/pinyin/headerplatform/HeaderActionSlot;->setEnabled(Z)V

    .line 163
    iget-object p1, p0, Lcom/google/android/inputmethod/pinyin/headerplatform/InlineAutofillRemoteContent;->root:Landroid/widget/FrameLayout;

    invoke-virtual {p1, p0}, Landroid/widget/FrameLayout;->post(Ljava/lang/Runnable;)Z

    .line 164
    return-void

    .line 144
    :cond_7
    :goto_5
    return-void
.end method

.method private updateSurfaceScale()V
    .locals 5

    .line 187
    iget-boolean v0, p0, Lcom/google/android/inputmethod/pinyin/headerplatform/InlineAutofillRemoteContent;->released:Z

    if-nez v0, :cond_6

    iget-object v0, p0, Lcom/google/android/inputmethod/pinyin/headerplatform/InlineAutofillRemoteContent;->views:Ljava/util/ArrayList;

    invoke-virtual {v0}, Ljava/util/ArrayList;->isEmpty()Z

    move-result v0

    if-eqz v0, :cond_0

    goto :goto_2

    .line 188
    :cond_0
    invoke-direct {p0}, Lcom/google/android/inputmethod/pinyin/headerplatform/InlineAutofillRemoteContent;->currentCardScale()F

    move-result v0

    .line 189
    const/4 v1, 0x0

    cmpg-float v2, v0, v1

    if-gtz v2, :cond_1

    return-void

    .line 190
    :cond_1
    const/4 v2, 0x0

    :goto_0
    iget-object v3, p0, Lcom/google/android/inputmethod/pinyin/headerplatform/InlineAutofillRemoteContent;->views:Ljava/util/ArrayList;

    invoke-virtual {v3}, Ljava/util/ArrayList;->size()I

    move-result v3

    if-ge v2, v3, :cond_5

    .line 191
    iget-object v3, p0, Lcom/google/android/inputmethod/pinyin/headerplatform/InlineAutofillRemoteContent;->views:Ljava/util/ArrayList;

    invoke-virtual {v3, v2}, Ljava/util/ArrayList;->get(I)Ljava/lang/Object;

    move-result-object v3

    check-cast v3, Landroid/view/View;

    .line 192
    invoke-virtual {v3}, Landroid/view/View;->getPivotX()F

    move-result v4

    cmpl-float v4, v4, v1

    if-eqz v4, :cond_2

    invoke-virtual {v3, v1}, Landroid/view/View;->setPivotX(F)V

    .line 193
    :cond_2
    invoke-virtual {v3}, Landroid/view/View;->getPivotY()F

    move-result v4

    cmpl-float v4, v4, v1

    if-eqz v4, :cond_3

    invoke-virtual {v3, v1}, Landroid/view/View;->setPivotY(F)V

    .line 194
    :cond_3
    invoke-virtual {v3}, Landroid/view/View;->getScaleX()F

    move-result v4

    cmpl-float v4, v4, v0

    if-nez v4, :cond_4

    goto :goto_1

    .line 195
    :cond_4
    invoke-virtual {v3, v0}, Landroid/view/View;->setScaleX(F)V

    .line 196
    invoke-virtual {v3, v0}, Landroid/view/View;->setScaleY(F)V

    .line 190
    :goto_1
    add-int/lit8 v2, v2, 0x1

    goto :goto_0

    .line 198
    :cond_5
    return-void

    .line 187
    :cond_6
    :goto_2
    return-void
.end method


# virtual methods
.method public getView()Landroid/view/View;
    .locals 1

    .line 81
    iget-object v0, p0, Lcom/google/android/inputmethod/pinyin/headerplatform/InlineAutofillRemoteContent;->root:Landroid/widget/FrameLayout;

    return-object v0
.end method

.method public onLayoutChange(Landroid/view/View;IIIIIIII)V
    .locals 0

    .line 105
    invoke-direct {p0}, Lcom/google/android/inputmethod/pinyin/headerplatform/InlineAutofillRemoteContent;->updateSurfaceScale()V

    .line 106
    return-void
.end method

.method public release()V
    .locals 4

    .line 85
    iget-boolean v0, p0, Lcom/google/android/inputmethod/pinyin/headerplatform/InlineAutofillRemoteContent;->released:Z

    if-eqz v0, :cond_0

    return-void

    .line 86
    :cond_0
    const/4 v0, 0x1

    iput-boolean v0, p0, Lcom/google/android/inputmethod/pinyin/headerplatform/InlineAutofillRemoteContent;->released:Z

    .line 87
    iget-object v1, p0, Lcom/google/android/inputmethod/pinyin/headerplatform/InlineAutofillRemoteContent;->root:Landroid/widget/FrameLayout;

    invoke-virtual {v1, p0}, Landroid/widget/FrameLayout;->removeCallbacks(Ljava/lang/Runnable;)Z

    .line 88
    iget-object v1, p0, Lcom/google/android/inputmethod/pinyin/headerplatform/InlineAutofillRemoteContent;->root:Landroid/widget/FrameLayout;

    invoke-virtual {v1, p0}, Landroid/widget/FrameLayout;->removeOnLayoutChangeListener(Landroid/view/View$OnLayoutChangeListener;)V

    .line 89
    iget-object v1, p0, Lcom/google/android/inputmethod/pinyin/headerplatform/InlineAutofillRemoteContent;->views:Ljava/util/ArrayList;

    invoke-virtual {v1}, Ljava/util/ArrayList;->iterator()Ljava/util/Iterator;

    move-result-object v1

    :goto_0
    invoke-interface {v1}, Ljava/util/Iterator;->hasNext()Z

    move-result v2

    if-eqz v2, :cond_1

    invoke-interface {v1}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Landroid/view/View;

    .line 90
    const/4 v3, 0x0

    invoke-virtual {v2, v3}, Landroid/view/View;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    .line 91
    const/4 v3, 0x0

    invoke-virtual {v2, v3}, Landroid/view/View;->setTranslationX(F)V

    .line 92
    invoke-virtual {v2, v0}, Landroid/view/View;->setEnabled(Z)V

    .line 93
    const/4 v3, 0x0

    invoke-virtual {v2, v3}, Landroid/view/View;->setImportantForAccessibility(I)V

    .line 94
    goto :goto_0

    .line 95
    :cond_1
    iget-object v0, p0, Lcom/google/android/inputmethod/pinyin/headerplatform/InlineAutofillRemoteContent;->candidateSlot:Lcom/google/android/inputmethod/pinyin/headerplatform/HeaderVisualSlot;

    invoke-virtual {v0}, Lcom/google/android/inputmethod/pinyin/headerplatform/HeaderVisualSlot;->clear()V

    .line 96
    iget-object v0, p0, Lcom/google/android/inputmethod/pinyin/headerplatform/InlineAutofillRemoteContent;->previousSlot:Lcom/google/android/inputmethod/pinyin/headerplatform/HeaderActionSlot;

    invoke-virtual {v0}, Lcom/google/android/inputmethod/pinyin/headerplatform/HeaderActionSlot;->clear()V

    .line 97
    iget-object v0, p0, Lcom/google/android/inputmethod/pinyin/headerplatform/InlineAutofillRemoteContent;->nextSlot:Lcom/google/android/inputmethod/pinyin/headerplatform/HeaderActionSlot;

    invoke-virtual {v0}, Lcom/google/android/inputmethod/pinyin/headerplatform/HeaderActionSlot;->clear()V

    .line 98
    iget-object v0, p0, Lcom/google/android/inputmethod/pinyin/headerplatform/InlineAutofillRemoteContent;->views:Ljava/util/ArrayList;

    invoke-virtual {v0}, Ljava/util/ArrayList;->clear()V

    .line 99
    iget-object v0, p0, Lcom/google/android/inputmethod/pinyin/headerplatform/InlineAutofillRemoteContent;->root:Landroid/widget/FrameLayout;

    invoke-virtual {v0}, Landroid/widget/FrameLayout;->removeAllViews()V

    .line 100
    return-void
.end method

.method public run()V
    .locals 0

    .line 108
    invoke-direct {p0}, Lcom/google/android/inputmethod/pinyin/headerplatform/InlineAutofillRemoteContent;->updateSurfaceScale()V

    return-void
.end method
