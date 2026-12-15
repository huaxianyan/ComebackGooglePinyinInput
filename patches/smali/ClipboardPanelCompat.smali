.class public final Lcom/google/android/inputmethod/pinyin/ClipboardPanelCompat;
.super Ljava/lang/Object;
.source "ClipboardPanelCompat.java"


# static fields
.field private static final TAG:Ljava/lang/String; = "ClipboardPanel"

.field private static areaLayoutListener:Landroid/view/View$OnLayoutChangeListener;

.field private static cachedTextColor:I

.field private static colorContext:Landroid/content/Context;

.field private static confirmingClear:Z

.field private static deleteMode:Z

.field private static emptyView:Landroid/view/View;

.field private static header:Landroid/widget/FrameLayout;

.field private static hiddenAutofillHost:Landroid/view/View;

.field private static hiddenAutofillVisibility:I

.field private static host:Landroid/view/View;

.field private static listContainer:Landroid/widget/LinearLayout;

.field private static listScroll:Landroid/widget/ScrollView;

.field private static masked:Z

.field private static menuEntryId:J

.field private static overlay:Landroid/widget/FrameLayout;

.field private static panel:Landroid/view/View;

.field private static panelWidth:I

.field private static pendingMenuAnchor:Landroid/view/View;

.field private static pendingMenuEntry:Lcom/google/android/inputmethod/pinyin/ClipboardHistoryCompat$Entry;

.field private static final revealed:Ljava/util/Set;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/Set<",
            "Ljava/lang/Long;",
            ">;"
        }
    .end annotation
.end field

.field private static final selected:Ljava/util/Set;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/Set<",
            "Ljava/lang/Long;",
            ">;"
        }
    .end annotation
.end field

.field private static service:Landroid/inputmethodservice/InputMethodService;

.field private static surfaceColor:I

.field private static trackedArea:Landroid/view/View;

.field private static triggerInstalled:Z


# direct methods
.method static constructor <clinit>()V
    .locals 1

    .line 66
    new-instance v0, Ljava/util/HashSet;

    invoke-direct {v0}, Ljava/util/HashSet;-><init>()V

    sput-object v0, Lcom/google/android/inputmethod/pinyin/ClipboardPanelCompat;->selected:Ljava/util/Set;

    .line 67
    new-instance v0, Ljava/util/HashSet;

    invoke-direct {v0}, Ljava/util/HashSet;-><init>()V

    sput-object v0, Lcom/google/android/inputmethod/pinyin/ClipboardPanelCompat;->revealed:Ljava/util/Set;

    .line 70
    const v0, -0xe0e0e1

    sput v0, Lcom/google/android/inputmethod/pinyin/ClipboardPanelCompat;->surfaceColor:I

    return-void
.end method

.method private constructor <init>()V
    .locals 0

    .line 80
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 81
    return-void
.end method

.method static synthetic access$000()V
    .locals 0

    .line 51
    invoke-static {}, Lcom/google/android/inputmethod/pinyin/ClipboardPanelCompat;->applyContentBounds()V

    return-void
.end method

.method static synthetic access$100()Landroid/widget/ScrollView;
    .locals 1

    .line 51
    sget-object v0, Lcom/google/android/inputmethod/pinyin/ClipboardPanelCompat;->listScroll:Landroid/widget/ScrollView;

    return-object v0
.end method

.method static synthetic access$1000(Landroid/view/View;)Landroid/view/View;
    .locals 0

    .line 51
    invoke-static {p0}, Lcom/google/android/inputmethod/pinyin/ClipboardPanelCompat;->findRightColumnReference(Landroid/view/View;)Landroid/view/View;

    move-result-object p0

    return-object p0
.end method

.method static synthetic access$1100(Landroid/content/Context;F)I
    .locals 0

    .line 51
    invoke-static {p0, p1}, Lcom/google/android/inputmethod/pinyin/ClipboardPanelCompat;->dp(Landroid/content/Context;F)I

    move-result p0

    return p0
.end method

.method static synthetic access$1202(Z)Z
    .locals 0

    .line 51
    sput-boolean p0, Lcom/google/android/inputmethod/pinyin/ClipboardPanelCompat;->confirmingClear:Z

    return p0
.end method

.method static synthetic access$1300()Ljava/util/Set;
    .locals 1

    .line 51
    sget-object v0, Lcom/google/android/inputmethod/pinyin/ClipboardPanelCompat;->revealed:Ljava/util/Set;

    return-object v0
.end method

.method static synthetic access$1400(Lcom/google/android/inputmethod/pinyin/ClipboardHistoryCompat$Entry;)V
    .locals 0

    .line 51
    invoke-static {p0}, Lcom/google/android/inputmethod/pinyin/ClipboardPanelCompat;->commit(Lcom/google/android/inputmethod/pinyin/ClipboardHistoryCompat$Entry;)V

    return-void
.end method

.method static synthetic access$200(Landroid/content/Context;Landroid/view/View;Lcom/google/android/inputmethod/pinyin/ClipboardHistoryCompat$Entry;)V
    .locals 0

    .line 51
    invoke-static {p0, p1, p2}, Lcom/google/android/inputmethod/pinyin/ClipboardPanelCompat;->showMenu(Landroid/content/Context;Landroid/view/View;Lcom/google/android/inputmethod/pinyin/ClipboardHistoryCompat$Entry;)V

    return-void
.end method

.method static synthetic access$300(Landroid/content/Context;)V
    .locals 0

    .line 51
    invoke-static {p0}, Lcom/google/android/inputmethod/pinyin/ClipboardPanelCompat;->exitDeleteMode(Landroid/content/Context;)V

    return-void
.end method

.method static synthetic access$400(Landroid/content/Context;)V
    .locals 0

    .line 51
    invoke-static {p0}, Lcom/google/android/inputmethod/pinyin/ClipboardPanelCompat;->showClearConfirm(Landroid/content/Context;)V

    return-void
.end method

.method static synthetic access$500()Ljava/util/Set;
    .locals 1

    .line 51
    sget-object v0, Lcom/google/android/inputmethod/pinyin/ClipboardPanelCompat;->selected:Ljava/util/Set;

    return-object v0
.end method

.method static synthetic access$600()Z
    .locals 1

    .line 51
    sget-boolean v0, Lcom/google/android/inputmethod/pinyin/ClipboardPanelCompat;->deleteMode:Z

    return v0
.end method

.method static synthetic access$602(Z)Z
    .locals 0

    .line 51
    sput-boolean p0, Lcom/google/android/inputmethod/pinyin/ClipboardPanelCompat;->deleteMode:Z

    return p0
.end method

.method static synthetic access$700(Landroid/content/Context;)V
    .locals 0

    .line 51
    invoke-static {p0}, Lcom/google/android/inputmethod/pinyin/ClipboardPanelCompat;->refresh(Landroid/content/Context;)V

    return-void
.end method

.method static synthetic access$800()J
    .locals 2

    .line 51
    sget-wide v0, Lcom/google/android/inputmethod/pinyin/ClipboardPanelCompat;->menuEntryId:J

    return-wide v0
.end method

.method static synthetic access$802(J)J
    .locals 0

    .line 51
    sput-wide p0, Lcom/google/android/inputmethod/pinyin/ClipboardPanelCompat;->menuEntryId:J

    return-wide p0
.end method

.method static synthetic access$900()Landroid/widget/FrameLayout;
    .locals 1

    .line 51
    sget-object v0, Lcom/google/android/inputmethod/pinyin/ClipboardPanelCompat;->header:Landroid/widget/FrameLayout;

    return-object v0
.end method

.method private static addSection(Landroid/content/Context;Ljava/lang/String;Ljava/util/List;Z)V
    .locals 10
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Landroid/content/Context;",
            "Ljava/lang/String;",
            "Ljava/util/List<",
            "Lcom/google/android/inputmethod/pinyin/ClipboardHistoryCompat$Entry;",
            ">;Z)V"
        }
    .end annotation

    .line 658
    invoke-interface {p2}, Ljava/util/List;->isEmpty()Z

    move-result v0

    if-eqz v0, :cond_0

    return-void

    .line 659
    :cond_0
    new-instance v0, Landroid/widget/TextView;

    invoke-direct {v0, p0}, Landroid/widget/TextView;-><init>(Landroid/content/Context;)V

    .line 660
    invoke-virtual {v0, p1}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    .line 661
    const/high16 p1, 0x41400000    # 12.0f

    const/4 v1, 0x2

    invoke-virtual {v0, v1, p1}, Landroid/widget/TextView;->setTextSize(IF)V

    .line 662
    const-string p1, "sans-serif-medium"

    const/4 v2, 0x0

    invoke-static {p1, v2}, Landroid/graphics/Typeface;->create(Ljava/lang/String;I)Landroid/graphics/Typeface;

    move-result-object p1

    invoke-virtual {v0, p1}, Landroid/widget/TextView;->setTypeface(Landroid/graphics/Typeface;)V

    .line 663
    const p1, 0x3ca3d70a    # 0.02f

    invoke-virtual {v0, p1}, Landroid/widget/TextView;->setLetterSpacing(F)V

    .line 664
    invoke-static {p0}, Lcom/google/android/inputmethod/pinyin/ClipboardPanelCompat;->secondaryColor(Landroid/content/Context;)I

    move-result p1

    invoke-virtual {v0, p1}, Landroid/widget/TextView;->setTextColor(I)V

    .line 665
    new-instance p1, Landroid/widget/LinearLayout$LayoutParams;

    const/4 v3, -0x1

    const/4 v4, -0x2

    invoke-direct {p1, v3, v4}, Landroid/widget/LinearLayout$LayoutParams;-><init>(II)V

    .line 667
    const/high16 v5, 0x41000000    # 8.0f

    if-eqz p3, :cond_1

    const/4 p3, 0x0

    goto :goto_0

    :cond_1
    invoke-static {p0, v5}, Lcom/google/android/inputmethod/pinyin/ClipboardPanelCompat;->dp(Landroid/content/Context;F)I

    move-result p3

    :goto_0
    iput p3, p1, Landroid/widget/LinearLayout$LayoutParams;->topMargin:I

    .line 668
    const/high16 p3, 0x40c00000    # 6.0f

    invoke-static {p0, p3}, Lcom/google/android/inputmethod/pinyin/ClipboardPanelCompat;->dp(Landroid/content/Context;F)I

    move-result p3

    iput p3, p1, Landroid/widget/LinearLayout$LayoutParams;->bottomMargin:I

    .line 669
    sget-object p3, Lcom/google/android/inputmethod/pinyin/ClipboardPanelCompat;->listContainer:Landroid/widget/LinearLayout;

    invoke-virtual {p3, v0, p1}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    .line 671
    invoke-static {p0, v5}, Lcom/google/android/inputmethod/pinyin/ClipboardPanelCompat;->dp(Landroid/content/Context;F)I

    move-result p1

    .line 672
    sget p3, Lcom/google/android/inputmethod/pinyin/ClipboardPanelCompat;->panelWidth:I

    const/high16 v0, 0x42000000    # 32.0f

    invoke-static {p0, v0}, Lcom/google/android/inputmethod/pinyin/ClipboardPanelCompat;->dp(Landroid/content/Context;F)I

    move-result v0

    sub-int/2addr p3, v0

    sub-int/2addr p3, p1

    div-int/2addr p3, v1

    .line 673
    const/4 v0, 0x0

    :goto_1
    invoke-interface {p2}, Ljava/util/List;->size()I

    move-result v1

    if-ge v0, v1, :cond_4

    .line 674
    new-instance v1, Landroid/widget/LinearLayout;

    invoke-direct {v1, p0}, Landroid/widget/LinearLayout;-><init>(Landroid/content/Context;)V

    .line 675
    invoke-virtual {v1, v2}, Landroid/widget/LinearLayout;->setOrientation(I)V

    .line 676
    invoke-interface {p2, v0}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object v5

    check-cast v5, Lcom/google/android/inputmethod/pinyin/ClipboardHistoryCompat$Entry;

    invoke-static {p0, v5}, Lcom/google/android/inputmethod/pinyin/ClipboardPanelCompat;->buildCard(Landroid/content/Context;Lcom/google/android/inputmethod/pinyin/ClipboardHistoryCompat$Entry;)Landroid/view/View;

    move-result-object v5

    .line 677
    new-instance v6, Landroid/widget/LinearLayout$LayoutParams;

    const/high16 v7, 0x3f800000    # 1.0f

    invoke-direct {v6, v2, v4, v7}, Landroid/widget/LinearLayout$LayoutParams;-><init>(IIF)V

    invoke-virtual {v1, v5, v6}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    .line 679
    nop

    .line 680
    add-int/lit8 v6, v0, 0x1

    invoke-interface {p2}, Ljava/util/List;->size()I

    move-result v8

    if-ge v6, v8, :cond_2

    .line 681
    invoke-interface {p2, v6}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object v6

    check-cast v6, Lcom/google/android/inputmethod/pinyin/ClipboardHistoryCompat$Entry;

    invoke-static {p0, v6}, Lcom/google/android/inputmethod/pinyin/ClipboardPanelCompat;->buildCard(Landroid/content/Context;Lcom/google/android/inputmethod/pinyin/ClipboardHistoryCompat$Entry;)Landroid/view/View;

    move-result-object v6

    goto :goto_2

    .line 680
    :cond_2
    const/4 v6, 0x0

    .line 683
    :goto_2
    new-instance v8, Landroid/view/View;

    invoke-direct {v8, p0}, Landroid/view/View;-><init>(Landroid/content/Context;)V

    .line 684
    new-instance v9, Landroid/widget/LinearLayout$LayoutParams;

    invoke-direct {v9, p1, v3}, Landroid/widget/LinearLayout$LayoutParams;-><init>(II)V

    invoke-virtual {v1, v8, v9}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    .line 686
    if-eqz v6, :cond_3

    .line 687
    new-instance v8, Landroid/widget/LinearLayout$LayoutParams;

    invoke-direct {v8, v2, v4, v7}, Landroid/widget/LinearLayout$LayoutParams;-><init>(IIF)V

    invoke-virtual {v1, v6, v8}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    .line 689
    invoke-static {v5, v6, p3}, Lcom/google/android/inputmethod/pinyin/ClipboardPanelCompat;->equalizeRow(Landroid/view/View;Landroid/view/View;I)V

    goto :goto_3

    .line 691
    :cond_3
    new-instance v5, Landroid/view/View;

    invoke-direct {v5, p0}, Landroid/view/View;-><init>(Landroid/content/Context;)V

    new-instance v6, Landroid/widget/LinearLayout$LayoutParams;

    invoke-direct {v6, v2, v2, v7}, Landroid/widget/LinearLayout$LayoutParams;-><init>(IIF)V

    invoke-virtual {v1, v5, v6}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    .line 693
    :goto_3
    new-instance v5, Landroid/widget/LinearLayout$LayoutParams;

    invoke-direct {v5, v3, v4}, Landroid/widget/LinearLayout$LayoutParams;-><init>(II)V

    .line 695
    iput p1, v5, Landroid/widget/LinearLayout$LayoutParams;->bottomMargin:I

    .line 696
    sget-object v6, Lcom/google/android/inputmethod/pinyin/ClipboardPanelCompat;->listContainer:Landroid/widget/LinearLayout;

    invoke-virtual {v6, v1, v5}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    .line 673
    add-int/lit8 v0, v0, 0x2

    goto :goto_1

    .line 698
    :cond_4
    return-void
.end method

.method private static alignHeaderTrailing(Landroid/view/View;Landroid/view/View;)V
    .locals 2

    .line 487
    sget-object v0, Lcom/google/android/inputmethod/pinyin/ClipboardPanelCompat;->header:Landroid/widget/FrameLayout;

    .line 488
    if-nez v0, :cond_0

    return-void

    .line 489
    :cond_0
    new-instance v1, Lcom/google/android/inputmethod/pinyin/ClipboardPanelCompat$10;

    invoke-direct {v1, v0, p0, p1}, Lcom/google/android/inputmethod/pinyin/ClipboardPanelCompat$10;-><init>(Landroid/widget/FrameLayout;Landroid/view/View;Landroid/view/View;)V

    invoke-virtual {v0, v1}, Landroid/widget/FrameLayout;->post(Ljava/lang/Runnable;)Z

    .line 519
    return-void
.end method

.method private static applyContentBounds()V
    .locals 10

    .line 281
    sget-object v0, Lcom/google/android/inputmethod/pinyin/ClipboardPanelCompat;->panel:Landroid/view/View;

    if-eqz v0, :cond_e

    sget-object v0, Lcom/google/android/inputmethod/pinyin/ClipboardPanelCompat;->host:Landroid/view/View;

    if-eqz v0, :cond_e

    sget-object v0, Lcom/google/android/inputmethod/pinyin/ClipboardPanelCompat;->panel:Landroid/view/View;

    invoke-virtual {v0}, Landroid/view/View;->getParent()Landroid/view/ViewParent;

    move-result-object v0

    sget-object v1, Lcom/google/android/inputmethod/pinyin/ClipboardPanelCompat;->host:Landroid/view/View;

    if-eq v0, v1, :cond_0

    goto/16 :goto_7

    .line 282
    :cond_0
    sget-object v0, Lcom/google/android/inputmethod/pinyin/ClipboardPanelCompat;->host:Landroid/view/View;

    invoke-static {v0}, Lcom/google/android/inputmethod/pinyin/ClipboardPanelCompat;->findKeyboardHolder(Landroid/view/View;)Landroid/view/View;

    move-result-object v0

    .line 283
    const/4 v1, 0x1

    const/4 v2, 0x0

    if-eqz v0, :cond_1

    invoke-virtual {v0}, Landroid/view/View;->getVisibility()I

    move-result v3

    if-nez v3, :cond_1

    .line 284
    invoke-virtual {v0}, Landroid/view/View;->getWidth()I

    move-result v3

    if-lez v3, :cond_1

    sget-object v3, Lcom/google/android/inputmethod/pinyin/ClipboardPanelCompat;->host:Landroid/view/View;

    invoke-virtual {v3}, Landroid/view/View;->getScaleX()F

    move-result v3

    const/high16 v4, 0x3f800000    # 1.0f

    cmpl-float v3, v3, v4

    if-nez v3, :cond_1

    sget-object v3, Lcom/google/android/inputmethod/pinyin/ClipboardPanelCompat;->host:Landroid/view/View;

    invoke-virtual {v3}, Landroid/view/View;->getScaleY()F

    move-result v3

    cmpl-float v3, v3, v4

    if-nez v3, :cond_1

    const/4 v3, 0x1

    goto :goto_0

    :cond_1
    const/4 v3, 0x0

    .line 285
    :goto_0
    if-eqz v3, :cond_2

    invoke-virtual {v0}, Landroid/view/View;->getLeft()I

    move-result v4

    goto :goto_1

    :cond_2
    const/4 v4, 0x0

    .line 286
    :goto_1
    if-eqz v3, :cond_3

    invoke-virtual {v0}, Landroid/view/View;->getTop()I

    move-result v5

    goto :goto_2

    :cond_3
    const/4 v5, 0x0

    .line 287
    :goto_2
    const/4 v6, -0x1

    if-eqz v3, :cond_4

    invoke-virtual {v0}, Landroid/view/View;->getWidth()I

    move-result v7

    goto :goto_3

    :cond_4
    const/4 v7, -0x1

    .line 288
    :goto_3
    if-eqz v3, :cond_5

    invoke-virtual {v0}, Landroid/view/View;->getHeight()I

    move-result v6

    .line 289
    :cond_5
    sget-object v8, Lcom/google/android/inputmethod/pinyin/ClipboardPanelCompat;->panel:Landroid/view/View;

    invoke-virtual {v8}, Landroid/view/View;->getLayoutParams()Landroid/view/ViewGroup$LayoutParams;

    move-result-object v8

    instance-of v8, v8, Landroid/widget/FrameLayout$LayoutParams;

    if-nez v8, :cond_6

    return-void

    .line 290
    :cond_6
    sget-object v8, Lcom/google/android/inputmethod/pinyin/ClipboardPanelCompat;->panel:Landroid/view/View;

    invoke-virtual {v8}, Landroid/view/View;->getLayoutParams()Landroid/view/ViewGroup$LayoutParams;

    move-result-object v8

    check-cast v8, Landroid/widget/FrameLayout$LayoutParams;

    .line 291
    if-eqz v3, :cond_7

    goto :goto_4

    :cond_7
    sget-object v0, Lcom/google/android/inputmethod/pinyin/ClipboardPanelCompat;->host:Landroid/view/View;

    :goto_4
    invoke-virtual {v0}, Landroid/view/View;->getWidth()I

    move-result v0

    .line 292
    if-lez v0, :cond_8

    sget v3, Lcom/google/android/inputmethod/pinyin/ClipboardPanelCompat;->panelWidth:I

    if-eq v0, v3, :cond_8

    const/4 v3, 0x1

    goto :goto_5

    :cond_8
    const/4 v3, 0x0

    .line 293
    :goto_5
    iget v9, v8, Landroid/widget/FrameLayout$LayoutParams;->leftMargin:I

    if-ne v9, v4, :cond_a

    iget v9, v8, Landroid/widget/FrameLayout$LayoutParams;->topMargin:I

    if-ne v9, v5, :cond_a

    iget v9, v8, Landroid/widget/FrameLayout$LayoutParams;->width:I

    if-ne v9, v7, :cond_a

    iget v8, v8, Landroid/widget/FrameLayout$LayoutParams;->height:I

    if-eq v8, v6, :cond_9

    goto :goto_6

    :cond_9
    const/4 v1, 0x0

    .line 295
    :cond_a
    :goto_6
    if-nez v1, :cond_b

    if-nez v3, :cond_b

    return-void

    .line 296
    :cond_b
    if-eqz v1, :cond_c

    .line 297
    new-instance v1, Landroid/widget/FrameLayout$LayoutParams;

    invoke-direct {v1, v7, v6}, Landroid/widget/FrameLayout$LayoutParams;-><init>(II)V

    .line 298
    iput v4, v1, Landroid/widget/FrameLayout$LayoutParams;->leftMargin:I

    .line 299
    iput v5, v1, Landroid/widget/FrameLayout$LayoutParams;->topMargin:I

    .line 300
    sget-object v2, Lcom/google/android/inputmethod/pinyin/ClipboardPanelCompat;->panel:Landroid/view/View;

    invoke-virtual {v2, v1}, Landroid/view/View;->setLayoutParams(Landroid/view/ViewGroup$LayoutParams;)V

    .line 302
    :cond_c
    if-eqz v3, :cond_d

    .line 303
    sput v0, Lcom/google/android/inputmethod/pinyin/ClipboardPanelCompat;->panelWidth:I

    .line 304
    sget-object v0, Lcom/google/android/inputmethod/pinyin/ClipboardPanelCompat;->panel:Landroid/view/View;

    invoke-virtual {v0}, Landroid/view/View;->getContext()Landroid/content/Context;

    move-result-object v0

    invoke-static {v0}, Lcom/google/android/inputmethod/pinyin/ClipboardPanelCompat;->refresh(Landroid/content/Context;)V

    .line 306
    :cond_d
    return-void

    .line 281
    :cond_e
    :goto_7
    return-void
.end method

.method public static bind(Landroid/content/Context;)V
    .locals 1

    .line 85
    instance-of v0, p0, Landroid/inputmethodservice/InputMethodService;

    if-eqz v0, :cond_0

    move-object v0, p0

    check-cast v0, Landroid/inputmethodservice/InputMethodService;

    sput-object v0, Lcom/google/android/inputmethod/pinyin/ClipboardPanelCompat;->service:Landroid/inputmethodservice/InputMethodService;

    .line 86
    :cond_0
    invoke-static {p0}, Lcom/google/android/inputmethod/pinyin/ClipboardPanelCompat;->installDebugTrigger(Landroid/content/Context;)V

    .line 87
    return-void
.end method

.method private static blend(IIF)I
    .locals 4

    .line 1100
    const/high16 v0, 0x3f800000    # 1.0f

    sub-float/2addr v0, p2

    .line 1101
    shr-int/lit8 v1, p0, 0x10

    and-int/lit16 v1, v1, 0xff

    int-to-float v1, v1

    mul-float v1, v1, v0

    shr-int/lit8 v2, p1, 0x10

    and-int/lit16 v2, v2, 0xff

    int-to-float v2, v2

    mul-float v2, v2, p2

    add-float/2addr v1, v2

    invoke-static {v1}, Ljava/lang/Math;->round(F)I

    move-result v1

    .line 1102
    shr-int/lit8 v2, p0, 0x8

    and-int/lit16 v2, v2, 0xff

    int-to-float v2, v2

    mul-float v2, v2, v0

    shr-int/lit8 v3, p1, 0x8

    and-int/lit16 v3, v3, 0xff

    int-to-float v3, v3

    mul-float v3, v3, p2

    add-float/2addr v2, v3

    invoke-static {v2}, Ljava/lang/Math;->round(F)I

    move-result v2

    .line 1103
    and-int/lit16 p0, p0, 0xff

    int-to-float p0, p0

    mul-float p0, p0, v0

    and-int/lit16 p1, p1, 0xff

    int-to-float p1, p1

    mul-float p1, p1, p2

    add-float/2addr p0, p1

    invoke-static {p0}, Ljava/lang/Math;->round(F)I

    move-result p0

    .line 1104
    const/high16 p1, -0x1000000

    shl-int/lit8 p2, v1, 0x10

    or-int/2addr p1, p2

    shl-int/lit8 p2, v2, 0x8

    or-int/2addr p1, p2

    or-int/2addr p0, p1

    return p0
.end method

.method private static buildCard(Landroid/content/Context;Lcom/google/android/inputmethod/pinyin/ClipboardHistoryCompat$Entry;)Landroid/view/View;
    .locals 14

    .line 716
    sget-boolean v0, Lcom/google/android/inputmethod/pinyin/ClipboardPanelCompat;->deleteMode:Z

    const/4 v1, 0x1

    const/4 v2, 0x0

    if-eqz v0, :cond_0

    sget-object v0, Lcom/google/android/inputmethod/pinyin/ClipboardPanelCompat;->selected:Ljava/util/Set;

    iget-wide v3, p1, Lcom/google/android/inputmethod/pinyin/ClipboardHistoryCompat$Entry;->id:J

    invoke-static {v3, v4}, Ljava/lang/Long;->valueOf(J)Ljava/lang/Long;

    move-result-object v3

    invoke-interface {v0, v3}, Ljava/util/Set;->contains(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_0

    const/4 v0, 0x1

    goto :goto_0

    :cond_0
    const/4 v0, 0x0

    .line 717
    :goto_0
    if-nez v0, :cond_2

    sget-boolean v3, Lcom/google/android/inputmethod/pinyin/ClipboardPanelCompat;->deleteMode:Z

    if-nez v3, :cond_1

    iget-wide v3, p1, Lcom/google/android/inputmethod/pinyin/ClipboardHistoryCompat$Entry;->id:J

    sget-wide v5, Lcom/google/android/inputmethod/pinyin/ClipboardPanelCompat;->menuEntryId:J

    cmp-long v7, v3, v5

    if-nez v7, :cond_1

    goto :goto_1

    :cond_1
    const/4 v3, 0x0

    goto :goto_2

    :cond_2
    :goto_1
    const/4 v3, 0x1

    .line 718
    :goto_2
    new-instance v4, Landroid/widget/FrameLayout;

    invoke-direct {v4, p0}, Landroid/widget/FrameLayout;-><init>(Landroid/content/Context;)V

    .line 719
    new-instance v5, Landroid/graphics/drawable/GradientDrawable;

    invoke-direct {v5}, Landroid/graphics/drawable/GradientDrawable;-><init>()V

    .line 720
    const/high16 v6, 0x41400000    # 12.0f

    invoke-static {p0, v6}, Lcom/google/android/inputmethod/pinyin/ClipboardPanelCompat;->dp(Landroid/content/Context;F)I

    move-result v7

    int-to-float v7, v7

    invoke-virtual {v5, v7}, Landroid/graphics/drawable/GradientDrawable;->setCornerRadius(F)V

    .line 721
    if-eqz v3, :cond_3

    invoke-static {p0}, Lcom/google/android/inputmethod/pinyin/ClipboardPanelCompat;->cardSelectedColor(Landroid/content/Context;)I

    move-result v7

    goto :goto_3

    :cond_3
    invoke-static {p0}, Lcom/google/android/inputmethod/pinyin/ClipboardPanelCompat;->cardColor(Landroid/content/Context;)I

    move-result v7

    :goto_3
    invoke-virtual {v5, v7}, Landroid/graphics/drawable/GradientDrawable;->setColor(I)V

    .line 722
    if-eqz v3, :cond_4

    const/high16 v3, 0x40000000    # 2.0f

    invoke-static {p0, v3}, Lcom/google/android/inputmethod/pinyin/ClipboardPanelCompat;->dp(Landroid/content/Context;F)I

    move-result v3

    invoke-static {p0}, Lcom/google/android/inputmethod/pinyin/ClipboardPanelCompat;->textColor(Landroid/content/Context;)I

    move-result v7

    invoke-virtual {v5, v3, v7}, Landroid/graphics/drawable/GradientDrawable;->setStroke(II)V

    .line 723
    :cond_4
    new-instance v3, Landroid/graphics/drawable/GradientDrawable;

    invoke-direct {v3}, Landroid/graphics/drawable/GradientDrawable;-><init>()V

    .line 724
    invoke-static {p0, v6}, Lcom/google/android/inputmethod/pinyin/ClipboardPanelCompat;->dp(Landroid/content/Context;F)I

    move-result v7

    int-to-float v7, v7

    invoke-virtual {v3, v7}, Landroid/graphics/drawable/GradientDrawable;->setCornerRadius(F)V

    .line 725
    const/4 v7, -0x1

    invoke-virtual {v3, v7}, Landroid/graphics/drawable/GradientDrawable;->setColor(I)V

    .line 726
    new-instance v8, Landroid/graphics/drawable/RippleDrawable;

    .line 727
    invoke-static {p0}, Lcom/google/android/inputmethod/pinyin/ClipboardPanelCompat;->textColor(Landroid/content/Context;)I

    move-result v9

    const v10, 0x3df5c28f    # 0.12f

    invoke-static {v9, v10}, Lcom/google/android/inputmethod/pinyin/ClipboardPanelCompat;->withAlpha(IF)I

    move-result v9

    invoke-static {v9}, Landroid/content/res/ColorStateList;->valueOf(I)Landroid/content/res/ColorStateList;

    move-result-object v9

    invoke-direct {v8, v9, v5, v3}, Landroid/graphics/drawable/RippleDrawable;-><init>(Landroid/content/res/ColorStateList;Landroid/graphics/drawable/Drawable;Landroid/graphics/drawable/Drawable;)V

    .line 726
    invoke-virtual {v4, v8}, Landroid/widget/FrameLayout;->setBackground(Landroid/graphics/drawable/Drawable;)V

    .line 729
    sget-boolean v3, Lcom/google/android/inputmethod/pinyin/ClipboardPanelCompat;->masked:Z

    if-nez v3, :cond_6

    iget-boolean v3, p1, Lcom/google/android/inputmethod/pinyin/ClipboardHistoryCompat$Entry;->sensitive:Z

    if-eqz v3, :cond_5

    goto :goto_4

    :cond_5
    const/4 v3, 0x0

    goto :goto_5

    :cond_6
    :goto_4
    const/4 v3, 0x1

    .line 730
    :goto_5
    if-eqz v3, :cond_7

    sget-object v5, Lcom/google/android/inputmethod/pinyin/ClipboardPanelCompat;->revealed:Ljava/util/Set;

    iget-wide v8, p1, Lcom/google/android/inputmethod/pinyin/ClipboardHistoryCompat$Entry;->id:J

    invoke-static {v8, v9}, Ljava/lang/Long;->valueOf(J)Ljava/lang/Long;

    move-result-object v8

    invoke-interface {v5, v8}, Ljava/util/Set;->contains(Ljava/lang/Object;)Z

    move-result v5

    if-eqz v5, :cond_7

    const/4 v5, 0x1

    goto :goto_6

    :cond_7
    const/4 v5, 0x0

    .line 731
    :goto_6
    if-eqz v3, :cond_8

    sget-boolean v8, Lcom/google/android/inputmethod/pinyin/ClipboardPanelCompat;->deleteMode:Z

    if-nez v8, :cond_8

    const/4 v8, 0x1

    goto :goto_7

    :cond_8
    const/4 v8, 0x0

    .line 732
    :goto_7
    new-instance v9, Landroid/widget/TextView;

    invoke-direct {v9, p0}, Landroid/widget/TextView;-><init>(Landroid/content/Context;)V

    .line 733
    if-eqz v3, :cond_9

    if-nez v5, :cond_9

    .line 734
    iget-object v10, p1, Lcom/google/android/inputmethod/pinyin/ClipboardHistoryCompat$Entry;->text:Ljava/lang/String;

    invoke-static {v10}, Lcom/google/android/inputmethod/pinyin/SensitiveClipboardCompat;->mask(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v10

    goto :goto_8

    :cond_9
    iget-object v10, p1, Lcom/google/android/inputmethod/pinyin/ClipboardHistoryCompat$Entry;->text:Ljava/lang/String;

    .line 733
    :goto_8
    invoke-virtual {v9, v10}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    .line 735
    const/4 v10, 0x2

    invoke-virtual {v9, v10}, Landroid/widget/TextView;->setMaxLines(I)V

    .line 736
    sget-object v11, Landroid/text/TextUtils$TruncateAt;->END:Landroid/text/TextUtils$TruncateAt;

    invoke-virtual {v9, v11}, Landroid/widget/TextView;->setEllipsize(Landroid/text/TextUtils$TruncateAt;)V

    .line 737
    const/high16 v11, 0x41600000    # 14.0f

    invoke-virtual {v9, v10, v11}, Landroid/widget/TextView;->setTextSize(IF)V

    .line 738
    invoke-static {p0}, Lcom/google/android/inputmethod/pinyin/ClipboardPanelCompat;->textColor(Landroid/content/Context;)I

    move-result v10

    invoke-virtual {v9, v10}, Landroid/widget/TextView;->setTextColor(I)V

    .line 739
    sget-boolean v10, Lcom/google/android/inputmethod/pinyin/ClipboardPanelCompat;->deleteMode:Z

    const/16 v11, 0x24

    if-eqz v10, :cond_a

    const/16 v10, 0x24

    goto :goto_9

    :cond_a
    iget-boolean v10, p1, Lcom/google/android/inputmethod/pinyin/ClipboardHistoryCompat$Entry;->pinned:Z

    if-eqz v10, :cond_b

    const/16 v10, 0x16

    goto :goto_9

    :cond_b
    const/4 v10, 0x0

    .line 740
    :goto_9
    if-eqz v8, :cond_d

    iget-boolean v8, p1, Lcom/google/android/inputmethod/pinyin/ClipboardHistoryCompat$Entry;->pinned:Z

    if-eqz v8, :cond_c

    const/16 v8, 0x3c

    const/16 v10, 0x3c

    goto :goto_a

    :cond_c
    const/16 v8, 0x28

    const/16 v10, 0x28

    .line 741
    :cond_d
    :goto_a
    invoke-static {p0, v6}, Lcom/google/android/inputmethod/pinyin/ClipboardPanelCompat;->dp(Landroid/content/Context;F)I

    move-result v8

    const/high16 v12, 0x41200000    # 10.0f

    invoke-static {p0, v12}, Lcom/google/android/inputmethod/pinyin/ClipboardPanelCompat;->dp(Landroid/content/Context;F)I

    move-result v13

    add-int/lit8 v10, v10, 0xc

    int-to-float v10, v10

    invoke-static {p0, v10}, Lcom/google/android/inputmethod/pinyin/ClipboardPanelCompat;->dp(Landroid/content/Context;F)I

    move-result v10

    invoke-static {p0, v12}, Lcom/google/android/inputmethod/pinyin/ClipboardPanelCompat;->dp(Landroid/content/Context;F)I

    move-result v12

    invoke-virtual {v9, v8, v13, v10, v12}, Landroid/widget/TextView;->setPadding(IIII)V

    .line 742
    const/high16 v8, 0x42500000    # 52.0f

    invoke-static {p0, v8}, Lcom/google/android/inputmethod/pinyin/ClipboardPanelCompat;->dp(Landroid/content/Context;F)I

    move-result v8

    invoke-virtual {v9, v8}, Landroid/widget/TextView;->setMinHeight(I)V

    .line 743
    const/16 v8, 0x10

    invoke-virtual {v9, v8}, Landroid/widget/TextView;->setGravity(I)V

    .line 744
    new-instance v10, Landroid/widget/FrameLayout$LayoutParams;

    const/4 v12, -0x2

    invoke-direct {v10, v7, v12}, Landroid/widget/FrameLayout$LayoutParams;-><init>(II)V

    invoke-virtual {v4, v9, v10}, Landroid/widget/FrameLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    .line 746
    if-eqz v3, :cond_e

    if-nez v5, :cond_e

    const-string v7, "\u7c98\u8d34\u654f\u611f\u526a\u8d34\u677f\u5185\u5bb9"

    invoke-virtual {v4, v7}, Landroid/widget/FrameLayout;->setContentDescription(Ljava/lang/CharSequence;)V

    .line 748
    :cond_e
    sget-boolean v7, Lcom/google/android/inputmethod/pinyin/ClipboardPanelCompat;->deleteMode:Z

    const v9, 0x800035

    const/high16 v10, 0x41000000    # 8.0f

    if-eqz v7, :cond_11

    .line 749
    new-instance v3, Landroid/widget/FrameLayout;

    invoke-direct {v3, p0}, Landroid/widget/FrameLayout;-><init>(Landroid/content/Context;)V

    .line 750
    new-instance v5, Landroid/graphics/drawable/GradientDrawable;

    invoke-direct {v5}, Landroid/graphics/drawable/GradientDrawable;-><init>()V

    .line 751
    invoke-virtual {v5, v1}, Landroid/graphics/drawable/GradientDrawable;->setShape(I)V

    .line 752
    if-eqz v0, :cond_f

    .line 753
    invoke-static {p0}, Lcom/google/android/inputmethod/pinyin/ClipboardPanelCompat;->textColor(Landroid/content/Context;)I

    move-result v1

    invoke-virtual {v5, v1}, Landroid/graphics/drawable/GradientDrawable;->setColor(I)V

    goto :goto_b

    .line 755
    :cond_f
    invoke-virtual {v5, v2}, Landroid/graphics/drawable/GradientDrawable;->setColor(I)V

    .line 756
    const/high16 v1, 0x3fc00000    # 1.5f

    invoke-static {p0, v1}, Lcom/google/android/inputmethod/pinyin/ClipboardPanelCompat;->dp(Landroid/content/Context;F)I

    move-result v1

    invoke-static {p0}, Lcom/google/android/inputmethod/pinyin/ClipboardPanelCompat;->secondaryColor(Landroid/content/Context;)I

    move-result v2

    invoke-virtual {v5, v1, v2}, Landroid/graphics/drawable/GradientDrawable;->setStroke(II)V

    .line 758
    :goto_b
    invoke-virtual {v3, v5}, Landroid/widget/FrameLayout;->setBackground(Landroid/graphics/drawable/Drawable;)V

    .line 759
    if-eqz v0, :cond_10

    .line 760
    const-string v0, "ic_clipboard_panel_check"

    sget v1, Lcom/google/android/inputmethod/pinyin/ClipboardPanelCompat;->surfaceColor:I

    invoke-static {p0, v0, v1}, Lcom/google/android/inputmethod/pinyin/ClipboardPanelCompat;->iconView(Landroid/content/Context;Ljava/lang/String;I)Landroid/widget/ImageView;

    move-result-object v0

    .line 761
    new-instance v1, Landroid/widget/FrameLayout$LayoutParams;

    .line 762
    invoke-static {p0, v6}, Lcom/google/android/inputmethod/pinyin/ClipboardPanelCompat;->dp(Landroid/content/Context;F)I

    move-result v2

    invoke-static {p0, v6}, Lcom/google/android/inputmethod/pinyin/ClipboardPanelCompat;->dp(Landroid/content/Context;F)I

    move-result v5

    const/16 v6, 0x11

    invoke-direct {v1, v2, v5, v6}, Landroid/widget/FrameLayout$LayoutParams;-><init>(III)V

    .line 763
    invoke-virtual {v3, v0, v1}, Landroid/widget/FrameLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    .line 765
    :cond_10
    new-instance v0, Landroid/widget/FrameLayout$LayoutParams;

    .line 766
    const/high16 v1, 0x41900000    # 18.0f

    invoke-static {p0, v1}, Lcom/google/android/inputmethod/pinyin/ClipboardPanelCompat;->dp(Landroid/content/Context;F)I

    move-result v2

    invoke-static {p0, v1}, Lcom/google/android/inputmethod/pinyin/ClipboardPanelCompat;->dp(Landroid/content/Context;F)I

    move-result v1

    invoke-direct {v0, v2, v1, v9}, Landroid/widget/FrameLayout$LayoutParams;-><init>(III)V

    .line 767
    invoke-static {p0, v10}, Lcom/google/android/inputmethod/pinyin/ClipboardPanelCompat;->dp(Landroid/content/Context;F)I

    move-result v1

    iput v1, v0, Landroid/widget/FrameLayout$LayoutParams;->topMargin:I

    .line 768
    invoke-static {p0, v10}, Lcom/google/android/inputmethod/pinyin/ClipboardPanelCompat;->dp(Landroid/content/Context;F)I

    move-result p0

    iput p0, v0, Landroid/widget/FrameLayout$LayoutParams;->rightMargin:I

    .line 769
    invoke-virtual {v4, v3, v0}, Landroid/widget/FrameLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    .line 770
    goto/16 :goto_f

    :cond_11
    const-string v0, "ic_clipboard_panel_pin"

    const/high16 v1, 0x41800000    # 16.0f

    if-eqz v3, :cond_15

    .line 771
    new-instance v3, Landroid/widget/LinearLayout;

    invoke-direct {v3, p0}, Landroid/widget/LinearLayout;-><init>(Landroid/content/Context;)V

    .line 772
    invoke-virtual {v3, v2}, Landroid/widget/LinearLayout;->setOrientation(I)V

    .line 773
    invoke-virtual {v3, v8}, Landroid/widget/LinearLayout;->setGravity(I)V

    .line 774
    iget-boolean v2, p1, Lcom/google/android/inputmethod/pinyin/ClipboardHistoryCompat$Entry;->pinned:Z

    const/high16 v6, 0x40800000    # 4.0f

    if-eqz v2, :cond_12

    .line 775
    invoke-static {p0}, Lcom/google/android/inputmethod/pinyin/ClipboardPanelCompat;->secondaryColor(Landroid/content/Context;)I

    move-result v2

    invoke-static {p0, v0, v2}, Lcom/google/android/inputmethod/pinyin/ClipboardPanelCompat;->iconView(Landroid/content/Context;Ljava/lang/String;I)Landroid/widget/ImageView;

    move-result-object v0

    .line 776
    new-instance v2, Landroid/widget/LinearLayout$LayoutParams;

    .line 777
    invoke-static {p0, v1}, Lcom/google/android/inputmethod/pinyin/ClipboardPanelCompat;->dp(Landroid/content/Context;F)I

    move-result v7

    invoke-static {p0, v1}, Lcom/google/android/inputmethod/pinyin/ClipboardPanelCompat;->dp(Landroid/content/Context;F)I

    move-result v1

    invoke-direct {v2, v7, v1}, Landroid/widget/LinearLayout$LayoutParams;-><init>(II)V

    .line 778
    invoke-static {p0, v6}, Lcom/google/android/inputmethod/pinyin/ClipboardPanelCompat;->dp(Landroid/content/Context;F)I

    move-result v1

    invoke-virtual {v2, v1}, Landroid/widget/LinearLayout$LayoutParams;->setMarginEnd(I)V

    .line 779
    invoke-virtual {v3, v0, v2}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    .line 781
    :cond_12
    nop

    .line 782
    if-eqz v5, :cond_13

    const-string v0, "ic_clipboard_panel_eye_off"

    goto :goto_c

    :cond_13
    const-string v0, "ic_clipboard_panel_eye"

    .line 783
    :goto_c
    invoke-static {p0}, Lcom/google/android/inputmethod/pinyin/ClipboardPanelCompat;->secondaryColor(Landroid/content/Context;)I

    move-result v1

    .line 781
    const/16 v2, 0x8

    invoke-static {p0, v0, v1, v11, v2}, Lcom/google/android/inputmethod/pinyin/ClipboardPanelCompat;->iconButton(Landroid/content/Context;Ljava/lang/String;III)Landroid/widget/ImageButton;

    move-result-object v0

    .line 784
    if-eqz v5, :cond_14

    const-string v1, "\u9690\u85cf\u660e\u6587"

    goto :goto_d

    :cond_14
    const-string v1, "\u663e\u793a\u660e\u6587"

    :goto_d
    invoke-virtual {v0, v1}, Landroid/widget/ImageButton;->setContentDescription(Ljava/lang/CharSequence;)V

    .line 785
    new-instance v1, Lcom/google/android/inputmethod/pinyin/ClipboardPanelCompat$14;

    invoke-direct {v1, p1}, Lcom/google/android/inputmethod/pinyin/ClipboardPanelCompat$14;-><init>(Lcom/google/android/inputmethod/pinyin/ClipboardHistoryCompat$Entry;)V

    invoke-virtual {v0, v1}, Landroid/widget/ImageButton;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    .line 791
    new-instance v1, Landroid/widget/LinearLayout$LayoutParams;

    const/high16 v2, 0x42100000    # 36.0f

    invoke-static {p0, v2}, Lcom/google/android/inputmethod/pinyin/ClipboardPanelCompat;->dp(Landroid/content/Context;F)I

    move-result v5

    invoke-static {p0, v2}, Lcom/google/android/inputmethod/pinyin/ClipboardPanelCompat;->dp(Landroid/content/Context;F)I

    move-result v2

    invoke-direct {v1, v5, v2}, Landroid/widget/LinearLayout$LayoutParams;-><init>(II)V

    invoke-virtual {v3, v0, v1}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    .line 792
    new-instance v0, Landroid/widget/FrameLayout$LayoutParams;

    const v1, 0x800015

    invoke-direct {v0, v12, v12, v1}, Landroid/widget/FrameLayout$LayoutParams;-><init>(III)V

    .line 795
    invoke-static {p0, v6}, Lcom/google/android/inputmethod/pinyin/ClipboardPanelCompat;->dp(Landroid/content/Context;F)I

    move-result p0

    iput p0, v0, Landroid/widget/FrameLayout$LayoutParams;->rightMargin:I

    .line 796
    invoke-virtual {v4, v3, v0}, Landroid/widget/FrameLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    goto :goto_e

    .line 797
    :cond_15
    iget-boolean v2, p1, Lcom/google/android/inputmethod/pinyin/ClipboardHistoryCompat$Entry;->pinned:Z

    if-eqz v2, :cond_16

    .line 798
    invoke-static {p0}, Lcom/google/android/inputmethod/pinyin/ClipboardPanelCompat;->secondaryColor(Landroid/content/Context;)I

    move-result v2

    invoke-static {p0, v0, v2}, Lcom/google/android/inputmethod/pinyin/ClipboardPanelCompat;->iconView(Landroid/content/Context;Ljava/lang/String;I)Landroid/widget/ImageView;

    move-result-object v0

    .line 799
    new-instance v2, Landroid/widget/FrameLayout$LayoutParams;

    .line 800
    invoke-static {p0, v1}, Lcom/google/android/inputmethod/pinyin/ClipboardPanelCompat;->dp(Landroid/content/Context;F)I

    move-result v3

    invoke-static {p0, v1}, Lcom/google/android/inputmethod/pinyin/ClipboardPanelCompat;->dp(Landroid/content/Context;F)I

    move-result v1

    invoke-direct {v2, v3, v1, v9}, Landroid/widget/FrameLayout$LayoutParams;-><init>(III)V

    .line 801
    invoke-static {p0, v10}, Lcom/google/android/inputmethod/pinyin/ClipboardPanelCompat;->dp(Landroid/content/Context;F)I

    move-result v1

    iput v1, v2, Landroid/widget/FrameLayout$LayoutParams;->topMargin:I

    .line 802
    invoke-static {p0, v10}, Lcom/google/android/inputmethod/pinyin/ClipboardPanelCompat;->dp(Landroid/content/Context;F)I

    move-result p0

    iput p0, v2, Landroid/widget/FrameLayout$LayoutParams;->rightMargin:I

    .line 803
    invoke-virtual {v4, v0, v2}, Landroid/widget/FrameLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    goto :goto_f

    .line 797
    :cond_16
    :goto_e
    nop

    .line 806
    :goto_f
    new-instance p0, Lcom/google/android/inputmethod/pinyin/ClipboardPanelCompat$15;

    invoke-direct {p0, p1}, Lcom/google/android/inputmethod/pinyin/ClipboardPanelCompat$15;-><init>(Lcom/google/android/inputmethod/pinyin/ClipboardHistoryCompat$Entry;)V

    invoke-virtual {v4, p0}, Landroid/widget/FrameLayout;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    .line 821
    sget-boolean p0, Lcom/google/android/inputmethod/pinyin/ClipboardPanelCompat;->deleteMode:Z

    if-nez p0, :cond_17

    .line 822
    new-instance p0, Lcom/google/android/inputmethod/pinyin/ClipboardPanelCompat$16;

    invoke-direct {p0, p1}, Lcom/google/android/inputmethod/pinyin/ClipboardPanelCompat$16;-><init>(Lcom/google/android/inputmethod/pinyin/ClipboardHistoryCompat$Entry;)V

    invoke-virtual {v4, p0}, Landroid/widget/FrameLayout;->setOnLongClickListener(Landroid/view/View$OnLongClickListener;)V

    .line 830
    :cond_17
    iget-wide v0, p1, Lcom/google/android/inputmethod/pinyin/ClipboardHistoryCompat$Entry;->id:J

    sget-wide v2, Lcom/google/android/inputmethod/pinyin/ClipboardPanelCompat;->menuEntryId:J

    cmp-long p0, v0, v2

    if-nez p0, :cond_18

    sget-boolean p0, Lcom/google/android/inputmethod/pinyin/ClipboardPanelCompat;->deleteMode:Z

    if-nez p0, :cond_18

    .line 831
    sput-object v4, Lcom/google/android/inputmethod/pinyin/ClipboardPanelCompat;->pendingMenuAnchor:Landroid/view/View;

    .line 832
    sput-object p1, Lcom/google/android/inputmethod/pinyin/ClipboardPanelCompat;->pendingMenuEntry:Lcom/google/android/inputmethod/pinyin/ClipboardHistoryCompat$Entry;

    .line 834
    :cond_18
    return-object v4
.end method

.method private static buildEmpty(Landroid/content/Context;)Landroid/view/View;
    .locals 7

    .line 985
    new-instance v0, Landroid/widget/LinearLayout;

    invoke-direct {v0, p0}, Landroid/widget/LinearLayout;-><init>(Landroid/content/Context;)V

    .line 986
    const/4 v1, 0x1

    invoke-virtual {v0, v1}, Landroid/widget/LinearLayout;->setOrientation(I)V

    .line 987
    const/16 v2, 0x11

    invoke-virtual {v0, v2}, Landroid/widget/LinearLayout;->setGravity(I)V

    .line 989
    new-instance v3, Landroid/widget/FrameLayout;

    invoke-direct {v3, p0}, Landroid/widget/FrameLayout;-><init>(Landroid/content/Context;)V

    .line 990
    new-instance v4, Landroid/graphics/drawable/GradientDrawable;

    invoke-direct {v4}, Landroid/graphics/drawable/GradientDrawable;-><init>()V

    .line 991
    invoke-virtual {v4, v1}, Landroid/graphics/drawable/GradientDrawable;->setShape(I)V

    .line 992
    invoke-static {p0}, Lcom/google/android/inputmethod/pinyin/ClipboardPanelCompat;->cardColor(Landroid/content/Context;)I

    move-result v1

    invoke-virtual {v4, v1}, Landroid/graphics/drawable/GradientDrawable;->setColor(I)V

    .line 993
    invoke-virtual {v3, v4}, Landroid/widget/FrameLayout;->setBackground(Landroid/graphics/drawable/Drawable;)V

    .line 994
    const-string v1, "ic_access_point_clipboard"

    invoke-static {p0}, Lcom/google/android/inputmethod/pinyin/ClipboardPanelCompat;->secondaryColor(Landroid/content/Context;)I

    move-result v4

    invoke-static {p0, v1, v4}, Lcom/google/android/inputmethod/pinyin/ClipboardPanelCompat;->iconView(Landroid/content/Context;Ljava/lang/String;I)Landroid/widget/ImageView;

    move-result-object v1

    .line 995
    new-instance v4, Landroid/widget/FrameLayout$LayoutParams;

    .line 996
    const/high16 v5, 0x41d00000    # 26.0f

    invoke-static {p0, v5}, Lcom/google/android/inputmethod/pinyin/ClipboardPanelCompat;->dp(Landroid/content/Context;F)I

    move-result v6

    invoke-static {p0, v5}, Lcom/google/android/inputmethod/pinyin/ClipboardPanelCompat;->dp(Landroid/content/Context;F)I

    move-result v5

    invoke-direct {v4, v6, v5, v2}, Landroid/widget/FrameLayout$LayoutParams;-><init>(III)V

    .line 995
    invoke-virtual {v3, v1, v4}, Landroid/widget/FrameLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    .line 997
    new-instance v1, Landroid/widget/LinearLayout$LayoutParams;

    const/high16 v2, 0x42600000    # 56.0f

    invoke-static {p0, v2}, Lcom/google/android/inputmethod/pinyin/ClipboardPanelCompat;->dp(Landroid/content/Context;F)I

    move-result v4

    invoke-static {p0, v2}, Lcom/google/android/inputmethod/pinyin/ClipboardPanelCompat;->dp(Landroid/content/Context;F)I

    move-result v2

    invoke-direct {v1, v4, v2}, Landroid/widget/LinearLayout$LayoutParams;-><init>(II)V

    invoke-virtual {v0, v3, v1}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    .line 999
    new-instance v1, Landroid/widget/TextView;

    invoke-direct {v1, p0}, Landroid/widget/TextView;-><init>(Landroid/content/Context;)V

    .line 1000
    const-string v2, "\u590d\u5236\u7684\u6587\u5b57\u4f1a\u663e\u793a\u5728\u8fd9\u91cc"

    invoke-virtual {v1, v2}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    .line 1001
    const/4 v2, 0x2

    const/high16 v3, 0x41500000    # 13.0f

    invoke-virtual {v1, v2, v3}, Landroid/widget/TextView;->setTextSize(IF)V

    .line 1002
    invoke-static {p0}, Lcom/google/android/inputmethod/pinyin/ClipboardPanelCompat;->secondaryColor(Landroid/content/Context;)I

    move-result v2

    invoke-virtual {v1, v2}, Landroid/widget/TextView;->setTextColor(I)V

    .line 1003
    new-instance v2, Landroid/widget/LinearLayout$LayoutParams;

    const/4 v3, -0x2

    invoke-direct {v2, v3, v3}, Landroid/widget/LinearLayout$LayoutParams;-><init>(II)V

    .line 1005
    const/high16 v3, 0x41400000    # 12.0f

    invoke-static {p0, v3}, Lcom/google/android/inputmethod/pinyin/ClipboardPanelCompat;->dp(Landroid/content/Context;F)I

    move-result p0

    iput p0, v2, Landroid/widget/LinearLayout$LayoutParams;->topMargin:I

    .line 1006
    invoke-virtual {v0, v1, v2}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    .line 1007
    return-object v0
.end method

.method private static buildPanel(Landroid/content/Context;Landroid/view/View;)Landroid/view/View;
    .locals 10

    .line 922
    new-instance v0, Landroid/widget/FrameLayout;

    invoke-direct {v0, p0}, Landroid/widget/FrameLayout;-><init>(Landroid/content/Context;)V

    .line 923
    const/4 v1, 0x1

    invoke-virtual {v0, v1}, Landroid/widget/FrameLayout;->setClickable(Z)V

    .line 924
    invoke-virtual {p1}, Landroid/view/View;->getBackground()Landroid/graphics/drawable/Drawable;

    move-result-object p1

    .line 925
    const v2, -0xe0e0e1

    if-eqz p1, :cond_0

    invoke-virtual {p1}, Landroid/graphics/drawable/Drawable;->getConstantState()Landroid/graphics/drawable/Drawable$ConstantState;

    move-result-object v3

    if-eqz v3, :cond_0

    .line 926
    invoke-virtual {p1}, Landroid/graphics/drawable/Drawable;->getConstantState()Landroid/graphics/drawable/Drawable$ConstantState;

    move-result-object p1

    .line 927
    invoke-virtual {p0}, Landroid/content/Context;->getResources()Landroid/content/res/Resources;

    move-result-object v3

    invoke-virtual {p1, v3}, Landroid/graphics/drawable/Drawable$ConstantState;->newDrawable(Landroid/content/res/Resources;)Landroid/graphics/drawable/Drawable;

    move-result-object p1

    invoke-virtual {p1}, Landroid/graphics/drawable/Drawable;->mutate()Landroid/graphics/drawable/Drawable;

    move-result-object p1

    .line 926
    invoke-virtual {v0, p1}, Landroid/widget/FrameLayout;->setBackground(Landroid/graphics/drawable/Drawable;)V

    goto :goto_0

    .line 929
    :cond_0
    const-string p1, "BgKeyboardArea"

    invoke-static {p0, p1}, Lcom/google/android/inputmethod/pinyin/ClipboardPanelCompat;->themeDrawable(Landroid/content/Context;Ljava/lang/String;)Landroid/graphics/drawable/Drawable;

    move-result-object p1

    .line 930
    if-eqz p1, :cond_1

    .line 931
    invoke-virtual {v0, p1}, Landroid/widget/FrameLayout;->setBackground(Landroid/graphics/drawable/Drawable;)V

    goto :goto_0

    .line 933
    :cond_1
    invoke-virtual {v0, v2}, Landroid/widget/FrameLayout;->setBackgroundColor(I)V

    .line 936
    :goto_0
    invoke-virtual {v0}, Landroid/widget/FrameLayout;->getBackground()Landroid/graphics/drawable/Drawable;

    move-result-object p1

    invoke-static {p1, v2}, Lcom/google/android/inputmethod/pinyin/ClipboardPanelCompat;->sampleSurface(Landroid/graphics/drawable/Drawable;I)I

    move-result p1

    sput p1, Lcom/google/android/inputmethod/pinyin/ClipboardPanelCompat;->surfaceColor:I

    .line 937
    new-instance p1, Lcom/google/android/inputmethod/pinyin/ClipboardPanelCompat$20;

    invoke-direct {p1}, Lcom/google/android/inputmethod/pinyin/ClipboardPanelCompat$20;-><init>()V

    invoke-virtual {v0, p1}, Landroid/widget/FrameLayout;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    .line 946
    new-instance p1, Landroid/widget/LinearLayout;

    invoke-direct {p1, p0}, Landroid/widget/LinearLayout;-><init>(Landroid/content/Context;)V

    .line 947
    invoke-virtual {p1, v1}, Landroid/widget/LinearLayout;->setOrientation(I)V

    .line 948
    new-instance v2, Landroid/widget/FrameLayout;

    invoke-direct {v2, p0}, Landroid/widget/FrameLayout;-><init>(Landroid/content/Context;)V

    sput-object v2, Lcom/google/android/inputmethod/pinyin/ClipboardPanelCompat;->header:Landroid/widget/FrameLayout;

    .line 949
    sget-object v2, Lcom/google/android/inputmethod/pinyin/ClipboardPanelCompat;->header:Landroid/widget/FrameLayout;

    new-instance v3, Landroid/widget/LinearLayout$LayoutParams;

    .line 950
    const/high16 v4, 0x42400000    # 48.0f

    invoke-static {p0, v4}, Lcom/google/android/inputmethod/pinyin/ClipboardPanelCompat;->dp(Landroid/content/Context;F)I

    move-result v4

    const/4 v5, -0x1

    invoke-direct {v3, v5, v4}, Landroid/widget/LinearLayout$LayoutParams;-><init>(II)V

    .line 949
    invoke-virtual {p1, v2, v3}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    .line 952
    new-instance v2, Landroid/view/View;

    invoke-direct {v2, p0}, Landroid/view/View;-><init>(Landroid/content/Context;)V

    .line 953
    invoke-static {p0}, Lcom/google/android/inputmethod/pinyin/ClipboardPanelCompat;->dividerColor(Landroid/content/Context;)I

    move-result v3

    invoke-virtual {v2, v3}, Landroid/view/View;->setBackgroundColor(I)V

    .line 954
    new-instance v3, Landroid/widget/LinearLayout$LayoutParams;

    .line 955
    const/high16 v4, 0x3f800000    # 1.0f

    invoke-static {p0, v4}, Lcom/google/android/inputmethod/pinyin/ClipboardPanelCompat;->dp(Landroid/content/Context;F)I

    move-result v6

    invoke-static {v1, v6}, Ljava/lang/Math;->max(II)I

    move-result v6

    invoke-direct {v3, v5, v6}, Landroid/widget/LinearLayout$LayoutParams;-><init>(II)V

    .line 956
    const/high16 v6, 0x41800000    # 16.0f

    invoke-static {p0, v6}, Lcom/google/android/inputmethod/pinyin/ClipboardPanelCompat;->dp(Landroid/content/Context;F)I

    move-result v7

    iput v7, v3, Landroid/widget/LinearLayout$LayoutParams;->leftMargin:I

    .line 957
    invoke-static {p0, v6}, Lcom/google/android/inputmethod/pinyin/ClipboardPanelCompat;->dp(Landroid/content/Context;F)I

    move-result v7

    iput v7, v3, Landroid/widget/LinearLayout$LayoutParams;->rightMargin:I

    .line 958
    invoke-virtual {p1, v2, v3}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    .line 960
    new-instance v2, Landroid/widget/ScrollView;

    invoke-direct {v2, p0}, Landroid/widget/ScrollView;-><init>(Landroid/content/Context;)V

    .line 961
    invoke-virtual {v2, v1}, Landroid/widget/ScrollView;->setVerticalScrollBarEnabled(Z)V

    .line 962
    const/4 v3, 0x0

    invoke-virtual {v2, v3}, Landroid/widget/ScrollView;->setScrollbarFadingEnabled(Z)V

    .line 963
    sput-object v2, Lcom/google/android/inputmethod/pinyin/ClipboardPanelCompat;->listScroll:Landroid/widget/ScrollView;

    .line 964
    new-instance v7, Landroid/widget/LinearLayout;

    invoke-direct {v7, p0}, Landroid/widget/LinearLayout;-><init>(Landroid/content/Context;)V

    sput-object v7, Lcom/google/android/inputmethod/pinyin/ClipboardPanelCompat;->listContainer:Landroid/widget/LinearLayout;

    .line 965
    sget-object v7, Lcom/google/android/inputmethod/pinyin/ClipboardPanelCompat;->listContainer:Landroid/widget/LinearLayout;

    invoke-virtual {v7, v1}, Landroid/widget/LinearLayout;->setOrientation(I)V

    .line 966
    sget-object v1, Lcom/google/android/inputmethod/pinyin/ClipboardPanelCompat;->listContainer:Landroid/widget/LinearLayout;

    invoke-static {p0, v6}, Lcom/google/android/inputmethod/pinyin/ClipboardPanelCompat;->dp(Landroid/content/Context;F)I

    move-result v7

    const/high16 v8, 0x41000000    # 8.0f

    invoke-static {p0, v8}, Lcom/google/android/inputmethod/pinyin/ClipboardPanelCompat;->dp(Landroid/content/Context;F)I

    move-result v8

    invoke-static {p0, v6}, Lcom/google/android/inputmethod/pinyin/ClipboardPanelCompat;->dp(Landroid/content/Context;F)I

    move-result v6

    const/high16 v9, 0x41400000    # 12.0f

    invoke-static {p0, v9}, Lcom/google/android/inputmethod/pinyin/ClipboardPanelCompat;->dp(Landroid/content/Context;F)I

    move-result v9

    invoke-virtual {v1, v7, v8, v6, v9}, Landroid/widget/LinearLayout;->setPadding(IIII)V

    .line 967
    sget-object v1, Lcom/google/android/inputmethod/pinyin/ClipboardPanelCompat;->listContainer:Landroid/widget/LinearLayout;

    new-instance v6, Landroid/widget/FrameLayout$LayoutParams;

    const/4 v7, -0x2

    invoke-direct {v6, v5, v7}, Landroid/widget/FrameLayout$LayoutParams;-><init>(II)V

    invoke-virtual {v2, v1, v6}, Landroid/widget/ScrollView;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    .line 969
    new-instance v1, Landroid/widget/LinearLayout$LayoutParams;

    invoke-direct {v1, v5, v3, v4}, Landroid/widget/LinearLayout$LayoutParams;-><init>(IIF)V

    invoke-virtual {p1, v2, v1}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    .line 972
    invoke-static {p0}, Lcom/google/android/inputmethod/pinyin/ClipboardPanelCompat;->buildEmpty(Landroid/content/Context;)Landroid/view/View;

    move-result-object v1

    sput-object v1, Lcom/google/android/inputmethod/pinyin/ClipboardPanelCompat;->emptyView:Landroid/view/View;

    .line 973
    sget-object v1, Lcom/google/android/inputmethod/pinyin/ClipboardPanelCompat;->emptyView:Landroid/view/View;

    new-instance v2, Landroid/widget/LinearLayout$LayoutParams;

    invoke-direct {v2, v5, v3, v4}, Landroid/widget/LinearLayout$LayoutParams;-><init>(IIF)V

    invoke-virtual {p1, v1, v2}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    .line 976
    new-instance v1, Landroid/widget/FrameLayout$LayoutParams;

    invoke-direct {v1, v5, v5}, Landroid/widget/FrameLayout$LayoutParams;-><init>(II)V

    invoke-virtual {v0, p1, v1}, Landroid/widget/FrameLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    .line 978
    new-instance p1, Landroid/widget/FrameLayout;

    invoke-direct {p1, p0}, Landroid/widget/FrameLayout;-><init>(Landroid/content/Context;)V

    sput-object p1, Lcom/google/android/inputmethod/pinyin/ClipboardPanelCompat;->overlay:Landroid/widget/FrameLayout;

    .line 979
    sget-object p0, Lcom/google/android/inputmethod/pinyin/ClipboardPanelCompat;->overlay:Landroid/widget/FrameLayout;

    new-instance p1, Landroid/widget/FrameLayout$LayoutParams;

    invoke-direct {p1, v5, v5}, Landroid/widget/FrameLayout$LayoutParams;-><init>(II)V

    invoke-virtual {v0, p0, p1}, Landroid/widget/FrameLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    .line 981
    return-object v0
.end method

.method private static buildSections(Landroid/content/Context;Ljava/util/List;)V
    .locals 4
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Landroid/content/Context;",
            "Ljava/util/List<",
            "Lcom/google/android/inputmethod/pinyin/ClipboardHistoryCompat$Entry;",
            ">;)V"
        }
    .end annotation

    .line 646
    new-instance v0, Ljava/util/ArrayList;

    invoke-direct {v0}, Ljava/util/ArrayList;-><init>()V

    .line 647
    new-instance v1, Ljava/util/ArrayList;

    invoke-direct {v1}, Ljava/util/ArrayList;-><init>()V

    .line 648
    invoke-interface {p1}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object p1

    :goto_0
    invoke-interface {p1}, Ljava/util/Iterator;->hasNext()Z

    move-result v2

    if-eqz v2, :cond_1

    invoke-interface {p1}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Lcom/google/android/inputmethod/pinyin/ClipboardHistoryCompat$Entry;

    .line 649
    iget-boolean v3, v2, Lcom/google/android/inputmethod/pinyin/ClipboardHistoryCompat$Entry;->pinned:Z

    if-eqz v3, :cond_0

    invoke-interface {v0, v2}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    goto :goto_1

    .line 650
    :cond_0
    invoke-interface {v1, v2}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    .line 651
    :goto_1
    goto :goto_0

    .line 652
    :cond_1
    const-string p1, "\u5df2\u56fa\u5b9a"

    const/4 v2, 0x1

    invoke-static {p0, p1, v0, v2}, Lcom/google/android/inputmethod/pinyin/ClipboardPanelCompat;->addSection(Landroid/content/Context;Ljava/lang/String;Ljava/util/List;Z)V

    .line 653
    const-string p1, "\u6700\u8fd1"

    const/4 v0, 0x0

    invoke-static {p0, p1, v1, v0}, Lcom/google/android/inputmethod/pinyin/ClipboardPanelCompat;->addSection(Landroid/content/Context;Ljava/lang/String;Ljava/util/List;Z)V

    .line 654
    return-void
.end method

.method private static candidateTextColor(Landroid/content/Context;)Ljava/lang/Integer;
    .locals 5

    .line 1063
    invoke-virtual {p0}, Landroid/content/Context;->getResources()Landroid/content/res/Resources;

    move-result-object v0

    .line 1064
    invoke-virtual {p0}, Landroid/content/Context;->getPackageName()Ljava/lang/String;

    move-result-object v1

    .line 1063
    const-string v2, "softkey_candidate"

    const-string v3, "layout"

    invoke-virtual {v0, v2, v3, v1}, Landroid/content/res/Resources;->getIdentifier(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)I

    move-result v0

    .line 1065
    invoke-virtual {p0}, Landroid/content/Context;->getResources()Landroid/content/res/Resources;

    move-result-object v1

    .line 1066
    invoke-virtual {p0}, Landroid/content/Context;->getPackageName()Ljava/lang/String;

    move-result-object v2

    .line 1065
    const-string v3, "label"

    const-string v4, "id"

    invoke-virtual {v1, v3, v4, v2}, Landroid/content/res/Resources;->getIdentifier(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)I

    move-result v1

    .line 1067
    const/4 v2, 0x0

    if-eqz v0, :cond_2

    if-nez v1, :cond_0

    goto :goto_0

    .line 1069
    :cond_0
    :try_start_0
    invoke-static {p0}, Landroid/view/LayoutInflater;->from(Landroid/content/Context;)Landroid/view/LayoutInflater;

    move-result-object p0

    const/4 v3, 0x0

    invoke-virtual {p0, v0, v2, v3}, Landroid/view/LayoutInflater;->inflate(ILandroid/view/ViewGroup;Z)Landroid/view/View;

    move-result-object p0

    .line 1070
    invoke-virtual {p0, v1}, Landroid/view/View;->findViewById(I)Landroid/view/View;

    move-result-object p0

    .line 1071
    instance-of v0, p0, Landroid/widget/TextView;

    if-eqz v0, :cond_1

    check-cast p0, Landroid/widget/TextView;

    invoke-virtual {p0}, Landroid/widget/TextView;->getCurrentTextColor()I

    move-result p0

    invoke-static {p0}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object p0
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    return-object p0

    .line 1074
    :cond_1
    nop

    .line 1075
    return-object v2

    .line 1072
    :catchall_0
    move-exception p0

    .line 1073
    return-object v2

    .line 1067
    :cond_2
    :goto_0
    return-object v2
.end method

.method private static cardColor(Landroid/content/Context;)I
    .locals 1

    .line 1087
    invoke-static {p0}, Lcom/google/android/inputmethod/pinyin/ClipboardPanelCompat;->textColor(Landroid/content/Context;)I

    move-result p0

    const v0, 0x3dcccccd    # 0.1f

    invoke-static {p0, v0}, Lcom/google/android/inputmethod/pinyin/ClipboardPanelCompat;->withAlpha(IF)I

    move-result p0

    return p0
.end method

.method private static cardSelectedColor(Landroid/content/Context;)I
    .locals 1

    .line 1091
    invoke-static {p0}, Lcom/google/android/inputmethod/pinyin/ClipboardPanelCompat;->textColor(Landroid/content/Context;)I

    move-result p0

    const v0, 0x3e4ccccd    # 0.2f

    invoke-static {p0, v0}, Lcom/google/android/inputmethod/pinyin/ClipboardPanelCompat;->withAlpha(IF)I

    move-result p0

    return p0
.end method

.method private static commit(Lcom/google/android/inputmethod/pinyin/ClipboardHistoryCompat$Entry;)V
    .locals 3

    .line 838
    sget-object v0, Lcom/google/android/inputmethod/pinyin/ClipboardPanelCompat;->service:Landroid/inputmethodservice/InputMethodService;

    if-nez v0, :cond_0

    return-void

    .line 839
    :cond_0
    sget-object v0, Lcom/google/android/inputmethod/pinyin/ClipboardPanelCompat;->service:Landroid/inputmethodservice/InputMethodService;

    invoke-virtual {v0}, Landroid/inputmethodservice/InputMethodService;->getCurrentInputConnection()Landroid/view/inputmethod/InputConnection;

    move-result-object v0

    .line 840
    if-nez v0, :cond_1

    return-void

    .line 841
    :cond_1
    iget-object v1, p0, Lcom/google/android/inputmethod/pinyin/ClipboardHistoryCompat$Entry;->text:Ljava/lang/String;

    const/4 v2, 0x1

    invoke-interface {v0, v1, v2}, Landroid/view/inputmethod/InputConnection;->commitText(Ljava/lang/CharSequence;I)Z

    .line 842
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    const-string v1, "commit length="

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    iget-object p0, p0, Lcom/google/android/inputmethod/pinyin/ClipboardHistoryCompat$Entry;->text:Ljava/lang/String;

    invoke-virtual {p0}, Ljava/lang/String;->length()I

    move-result p0

    invoke-virtual {v0, p0}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object p0

    invoke-virtual {p0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p0

    const-string v0, "ClipboardPanel"

    invoke-static {v0, p0}, Landroid/util/Log;->i(Ljava/lang/String;Ljava/lang/String;)I

    .line 843
    invoke-static {}, Lcom/google/android/inputmethod/pinyin/ClipboardPanelCompat;->hide()Z

    .line 844
    return-void
.end method

.method private static dividerColor(Landroid/content/Context;)I
    .locals 1

    .line 1083
    invoke-static {p0}, Lcom/google/android/inputmethod/pinyin/ClipboardPanelCompat;->textColor(Landroid/content/Context;)I

    move-result p0

    const v0, 0x3df5c28f    # 0.12f

    invoke-static {p0, v0}, Lcom/google/android/inputmethod/pinyin/ClipboardPanelCompat;->withAlpha(IF)I

    move-result p0

    return p0
.end method

.method private static dp(Landroid/content/Context;F)I
    .locals 0

    .line 1142
    invoke-virtual {p0}, Landroid/content/Context;->getResources()Landroid/content/res/Resources;

    move-result-object p0

    invoke-virtual {p0}, Landroid/content/res/Resources;->getDisplayMetrics()Landroid/util/DisplayMetrics;

    move-result-object p0

    iget p0, p0, Landroid/util/DisplayMetrics;->density:F

    mul-float p1, p1, p0

    const/high16 p0, 0x3f000000    # 0.5f

    add-float/2addr p1, p0

    float-to-int p0, p1

    return p0
.end method

.method private static equalizeRow(Landroid/view/View;Landroid/view/View;I)V
    .locals 1

    .line 703
    nop

    .line 704
    const/4 v0, 0x1

    :try_start_0
    invoke-static {v0, p2}, Ljava/lang/Math;->max(II)I

    move-result p2

    .line 703
    const/high16 v0, 0x40000000    # 2.0f

    invoke-static {p2, v0}, Landroid/view/View$MeasureSpec;->makeMeasureSpec(II)I

    move-result p2

    .line 705
    const/4 v0, 0x0

    invoke-static {v0, v0}, Landroid/view/View$MeasureSpec;->makeMeasureSpec(II)I

    move-result v0

    .line 706
    invoke-virtual {p0, p2, v0}, Landroid/view/View;->measure(II)V

    .line 707
    invoke-virtual {p1, p2, v0}, Landroid/view/View;->measure(II)V

    .line 708
    invoke-virtual {p0}, Landroid/view/View;->getMeasuredHeight()I

    move-result p2

    invoke-virtual {p1}, Landroid/view/View;->getMeasuredHeight()I

    move-result v0

    invoke-static {p2, v0}, Ljava/lang/Math;->max(II)I

    move-result p2

    .line 709
    invoke-virtual {p0, p2}, Landroid/view/View;->setMinimumHeight(I)V

    .line 710
    invoke-virtual {p1, p2}, Landroid/view/View;->setMinimumHeight(I)V
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    .line 712
    goto :goto_0

    .line 711
    :catchall_0
    move-exception p0

    .line 713
    :goto_0
    return-void
.end method

.method private static exitDeleteMode(Landroid/content/Context;)V
    .locals 1

    .line 640
    const/4 v0, 0x0

    sput-boolean v0, Lcom/google/android/inputmethod/pinyin/ClipboardPanelCompat;->deleteMode:Z

    .line 641
    sget-object v0, Lcom/google/android/inputmethod/pinyin/ClipboardPanelCompat;->selected:Ljava/util/Set;

    invoke-interface {v0}, Ljava/util/Set;->clear()V

    .line 642
    invoke-static {p0}, Lcom/google/android/inputmethod/pinyin/ClipboardPanelCompat;->refresh(Landroid/content/Context;)V

    .line 643
    return-void
.end method

.method private static findAutofillHost(Landroid/view/View;)Landroid/view/View;
    .locals 5

    .line 309
    instance-of v0, p0, Landroid/view/ViewGroup;

    const/4 v1, 0x0

    if-nez v0, :cond_0

    return-object v1

    .line 310
    :cond_0
    check-cast p0, Landroid/view/ViewGroup;

    .line 311
    const/4 v0, 0x0

    :goto_0
    invoke-virtual {p0}, Landroid/view/ViewGroup;->getChildCount()I

    move-result v2

    if-ge v0, v2, :cond_3

    .line 312
    invoke-virtual {p0, v0}, Landroid/view/ViewGroup;->getChildAt(I)Landroid/view/View;

    move-result-object v2

    .line 314
    invoke-virtual {v2}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    move-result-object v3

    invoke-virtual {v3}, Ljava/lang/Class;->getName()Ljava/lang/String;

    move-result-object v3

    const-string v4, "headerplatform.HeaderPlatformHostView"

    invoke-virtual {v3, v4}, Ljava/lang/String;->endsWith(Ljava/lang/String;)Z

    move-result v3

    if-eqz v3, :cond_1

    .line 315
    return-object v2

    .line 317
    :cond_1
    invoke-static {v2}, Lcom/google/android/inputmethod/pinyin/ClipboardPanelCompat;->findAutofillHost(Landroid/view/View;)Landroid/view/View;

    move-result-object v2

    .line 318
    if-eqz v2, :cond_2

    return-object v2

    .line 311
    :cond_2
    add-int/lit8 v0, v0, 0x1

    goto :goto_0

    .line 320
    :cond_3
    return-object v1
.end method

.method private static findKeyboardArea(Landroid/view/View;)Landroid/view/View;
    .locals 4

    .line 1146
    invoke-virtual {p0}, Landroid/view/View;->getResources()Landroid/content/res/Resources;

    move-result-object v0

    .line 1147
    invoke-virtual {p0}, Landroid/view/View;->getContext()Landroid/content/Context;

    move-result-object v1

    invoke-virtual {v1}, Landroid/content/Context;->getPackageName()Ljava/lang/String;

    move-result-object v1

    .line 1146
    const-string v2, "keyboard_area"

    const-string v3, "id"

    invoke-virtual {v0, v2, v3, v1}, Landroid/content/res/Resources;->getIdentifier(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)I

    move-result v0

    .line 1148
    if-nez v0, :cond_0

    const/4 p0, 0x0

    goto :goto_0

    :cond_0
    invoke-virtual {p0, v0}, Landroid/view/View;->findViewById(I)Landroid/view/View;

    move-result-object p0

    :goto_0
    return-object p0
.end method

.method private static findKeyboardHolder(Landroid/view/View;)Landroid/view/View;
    .locals 5

    .line 265
    instance-of v0, p0, Landroid/view/ViewGroup;

    const/4 v1, 0x0

    if-nez v0, :cond_0

    return-object v1

    .line 266
    :cond_0
    invoke-virtual {p0}, Landroid/view/View;->getResources()Landroid/content/res/Resources;

    move-result-object v0

    .line 267
    invoke-virtual {p0}, Landroid/view/View;->getContext()Landroid/content/Context;

    move-result-object v2

    invoke-virtual {v2}, Landroid/content/Context;->getPackageName()Ljava/lang/String;

    move-result-object v2

    .line 266
    const-string v3, "keyboard_holder"

    const-string v4, "id"

    invoke-virtual {v0, v3, v4, v2}, Landroid/content/res/Resources;->getIdentifier(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)I

    move-result v0

    .line 268
    if-eqz v0, :cond_1

    .line 269
    invoke-virtual {p0, v0}, Landroid/view/View;->findViewById(I)Landroid/view/View;

    move-result-object v0

    .line 270
    if-eqz v0, :cond_1

    invoke-virtual {v0}, Landroid/view/View;->getParent()Landroid/view/ViewParent;

    move-result-object v2

    if-ne v2, p0, :cond_1

    return-object v0

    .line 272
    :cond_1
    check-cast p0, Landroid/view/ViewGroup;

    .line 273
    const/4 v0, 0x0

    :goto_0
    invoke-virtual {p0}, Landroid/view/ViewGroup;->getChildCount()I

    move-result v2

    if-ge v0, v2, :cond_3

    .line 274
    invoke-virtual {p0, v0}, Landroid/view/ViewGroup;->getChildAt(I)Landroid/view/View;

    move-result-object v2

    .line 275
    invoke-virtual {v2}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    move-result-object v3

    invoke-virtual {v3}, Ljava/lang/Class;->getName()Ljava/lang/String;

    move-result-object v3

    const-string v4, "KeyboardHolder"

    invoke-virtual {v3, v4}, Ljava/lang/String;->endsWith(Ljava/lang/String;)Z

    move-result v3

    if-eqz v3, :cond_2

    return-object v2

    .line 273
    :cond_2
    add-int/lit8 v0, v0, 0x1

    goto :goto_0

    .line 277
    :cond_3
    return-object v1
.end method

.method private static findRightColumnReference(Landroid/view/View;)Landroid/view/View;
    .locals 7

    .line 523
    invoke-virtual {p0}, Landroid/view/View;->getRootView()Landroid/view/View;

    move-result-object v0

    .line 524
    if-nez v0, :cond_0

    goto :goto_0

    :cond_0
    move-object p0, v0

    .line 525
    :goto_0
    const/4 v0, 0x4

    new-array v1, v0, [Ljava/lang/String;

    const-string v2, "softkey_hide_keyboard"

    const/4 v3, 0x0

    aput-object v2, v1, v3

    const-string v2, "key_pos_del"

    const/4 v4, 0x1

    aput-object v2, v1, v4

    const-string v2, "key_pos_move_cursor"

    const/4 v4, 0x2

    aput-object v2, v1, v4

    const-string v2, "key_pos_header_voice"

    const/4 v4, 0x3

    aput-object v2, v1, v4

    .line 528
    invoke-virtual {p0}, Landroid/view/View;->getResources()Landroid/content/res/Resources;

    move-result-object v2

    .line 529
    invoke-virtual {p0}, Landroid/view/View;->getContext()Landroid/content/Context;

    move-result-object v4

    invoke-virtual {v4}, Landroid/content/Context;->getPackageName()Ljava/lang/String;

    move-result-object v4

    .line 530
    nop

    :goto_1
    if-ge v3, v0, :cond_3

    aget-object v5, v1, v3

    .line 531
    const-string v6, "id"

    invoke-virtual {v2, v5, v6, v4}, Landroid/content/res/Resources;->getIdentifier(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)I

    move-result v5

    .line 532
    if-nez v5, :cond_1

    goto :goto_2

    .line 533
    :cond_1
    invoke-virtual {p0, v5}, Landroid/view/View;->findViewById(I)Landroid/view/View;

    move-result-object v5

    .line 534
    if-eqz v5, :cond_2

    invoke-virtual {v5}, Landroid/view/View;->isShown()Z

    move-result v6

    if-eqz v6, :cond_2

    invoke-virtual {v5}, Landroid/view/View;->getWidth()I

    move-result v6

    if-lez v6, :cond_2

    .line 535
    return-object v5

    .line 530
    :cond_2
    :goto_2
    add-int/lit8 v3, v3, 0x1

    goto :goto_1

    .line 538
    :cond_3
    const/4 p0, 0x0

    return-object p0
.end method

.method public static handleBack()Z
    .locals 6

    .line 207
    invoke-static {}, Lcom/google/android/inputmethod/pinyin/ClipboardPanelCompat;->isShowing()Z

    move-result v0

    const/4 v1, 0x0

    if-nez v0, :cond_0

    return v1

    .line 208
    :cond_0
    sget-boolean v0, Lcom/google/android/inputmethod/pinyin/ClipboardPanelCompat;->confirmingClear:Z

    const/4 v2, 0x1

    if-eqz v0, :cond_1

    .line 209
    sput-boolean v1, Lcom/google/android/inputmethod/pinyin/ClipboardPanelCompat;->confirmingClear:Z

    .line 210
    sget-object v0, Lcom/google/android/inputmethod/pinyin/ClipboardPanelCompat;->panel:Landroid/view/View;

    invoke-virtual {v0}, Landroid/view/View;->getContext()Landroid/content/Context;

    move-result-object v0

    invoke-static {v0}, Lcom/google/android/inputmethod/pinyin/ClipboardPanelCompat;->refresh(Landroid/content/Context;)V

    .line 211
    return v2

    .line 213
    :cond_1
    sget-boolean v0, Lcom/google/android/inputmethod/pinyin/ClipboardPanelCompat;->deleteMode:Z

    if-eqz v0, :cond_2

    .line 214
    sget-object v0, Lcom/google/android/inputmethod/pinyin/ClipboardPanelCompat;->panel:Landroid/view/View;

    invoke-virtual {v0}, Landroid/view/View;->getContext()Landroid/content/Context;

    move-result-object v0

    invoke-static {v0}, Lcom/google/android/inputmethod/pinyin/ClipboardPanelCompat;->exitDeleteMode(Landroid/content/Context;)V

    .line 215
    return v2

    .line 217
    :cond_2
    sget-wide v0, Lcom/google/android/inputmethod/pinyin/ClipboardPanelCompat;->menuEntryId:J

    const-wide/16 v3, 0x0

    cmp-long v5, v0, v3

    if-eqz v5, :cond_3

    .line 218
    sput-wide v3, Lcom/google/android/inputmethod/pinyin/ClipboardPanelCompat;->menuEntryId:J

    .line 219
    sget-object v0, Lcom/google/android/inputmethod/pinyin/ClipboardPanelCompat;->panel:Landroid/view/View;

    invoke-virtual {v0}, Landroid/view/View;->getContext()Landroid/content/Context;

    move-result-object v0

    invoke-static {v0}, Lcom/google/android/inputmethod/pinyin/ClipboardPanelCompat;->refresh(Landroid/content/Context;)V

    .line 220
    return v2

    .line 222
    :cond_3
    invoke-static {}, Lcom/google/android/inputmethod/pinyin/ClipboardPanelCompat;->hide()Z

    .line 223
    return v2
.end method

.method private static headerText(Landroid/content/Context;Ljava/lang/String;I)Landroid/widget/TextView;
    .locals 3

    .line 553
    new-instance v0, Landroid/widget/TextView;

    invoke-direct {v0, p0}, Landroid/widget/TextView;-><init>(Landroid/content/Context;)V

    .line 554
    invoke-virtual {v0, p1}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    .line 555
    const/4 p1, 0x2

    const/high16 v1, 0x41600000    # 14.0f

    invoke-virtual {v0, p1, v1}, Landroid/widget/TextView;->setTextSize(IF)V

    .line 556
    const-string p1, "sans-serif-medium"

    const/4 v1, 0x0

    invoke-static {p1, v1}, Landroid/graphics/Typeface;->create(Ljava/lang/String;I)Landroid/graphics/Typeface;

    move-result-object p1

    invoke-virtual {v0, p1}, Landroid/widget/TextView;->setTypeface(Landroid/graphics/Typeface;)V

    .line 557
    invoke-virtual {v0, p2}, Landroid/widget/TextView;->setTextColor(I)V

    .line 558
    const/high16 p1, 0x41400000    # 12.0f

    invoke-static {p0, p1}, Lcom/google/android/inputmethod/pinyin/ClipboardPanelCompat;->dp(Landroid/content/Context;F)I

    move-result p2

    const/high16 v1, 0x41000000    # 8.0f

    invoke-static {p0, v1}, Lcom/google/android/inputmethod/pinyin/ClipboardPanelCompat;->dp(Landroid/content/Context;F)I

    move-result v2

    invoke-static {p0, p1}, Lcom/google/android/inputmethod/pinyin/ClipboardPanelCompat;->dp(Landroid/content/Context;F)I

    move-result p1

    invoke-static {p0, v1}, Lcom/google/android/inputmethod/pinyin/ClipboardPanelCompat;->dp(Landroid/content/Context;F)I

    move-result p0

    invoke-virtual {v0, p2, v2, p1, p0}, Landroid/widget/TextView;->setPadding(IIII)V

    .line 559
    return-object v0
.end method

.method private static headerTitle(Landroid/content/Context;Ljava/lang/String;)Landroid/widget/TextView;
    .locals 2

    .line 542
    new-instance v0, Landroid/widget/TextView;

    invoke-direct {v0, p0}, Landroid/widget/TextView;-><init>(Landroid/content/Context;)V

    .line 543
    invoke-virtual {v0, p1}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    .line 544
    const/4 p1, 0x2

    const/high16 v1, 0x41800000    # 16.0f

    invoke-virtual {v0, p1, v1}, Landroid/widget/TextView;->setTextSize(IF)V

    .line 545
    const-string p1, "sans-serif-medium"

    const/4 v1, 0x0

    invoke-static {p1, v1}, Landroid/graphics/Typeface;->create(Ljava/lang/String;I)Landroid/graphics/Typeface;

    move-result-object p1

    invoke-virtual {v0, p1}, Landroid/widget/TextView;->setTypeface(Landroid/graphics/Typeface;)V

    .line 546
    invoke-static {p0}, Lcom/google/android/inputmethod/pinyin/ClipboardPanelCompat;->textColor(Landroid/content/Context;)I

    move-result p1

    invoke-virtual {v0, p1}, Landroid/widget/TextView;->setTextColor(I)V

    .line 547
    invoke-virtual {v0, v1}, Landroid/widget/TextView;->setIncludeFontPadding(Z)V

    .line 548
    const/high16 p1, 0x3f400000    # 0.75f

    invoke-static {p0, p1}, Lcom/google/android/inputmethod/pinyin/ClipboardPanelCompat;->dp(Landroid/content/Context;F)I

    move-result p0

    neg-int p0, p0

    int-to-float p0, p0

    invoke-virtual {v0, p0}, Landroid/widget/TextView;->setTranslationY(F)V

    .line 549
    return-object v0
.end method

.method public static hide()Z
    .locals 1

    .line 194
    invoke-static {}, Lcom/google/android/inputmethod/pinyin/ClipboardPanelCompat;->isShowing()Z

    move-result v0

    if-nez v0, :cond_0

    .line 195
    invoke-static {}, Lcom/google/android/inputmethod/pinyin/ClipboardPanelCompat;->removePanel()V

    .line 196
    const/4 v0, 0x0

    return v0

    .line 198
    :cond_0
    invoke-static {}, Lcom/google/android/inputmethod/pinyin/ClipboardPanelCompat;->removePanel()V

    .line 199
    const/4 v0, 0x1

    return v0
.end method

.method private static iconButton(Landroid/content/Context;Ljava/lang/String;III)Landroid/widget/ImageButton;
    .locals 1

    .line 1020
    new-instance p3, Landroid/widget/ImageButton;

    invoke-direct {p3, p0}, Landroid/widget/ImageButton;-><init>(Landroid/content/Context;)V

    .line 1021
    invoke-static {p0, p1}, Lcom/google/android/inputmethod/pinyin/ClipboardPanelCompat;->iconRes(Landroid/content/Context;Ljava/lang/String;)I

    move-result p1

    invoke-virtual {p3, p1}, Landroid/widget/ImageButton;->setImageResource(I)V

    .line 1022
    invoke-static {p2}, Landroid/content/res/ColorStateList;->valueOf(I)Landroid/content/res/ColorStateList;

    move-result-object p1

    invoke-virtual {p3, p1}, Landroid/widget/ImageButton;->setImageTintList(Landroid/content/res/ColorStateList;)V

    .line 1023
    sget-object p1, Landroid/widget/ImageView$ScaleType;->FIT_CENTER:Landroid/widget/ImageView$ScaleType;

    invoke-virtual {p3, p1}, Landroid/widget/ImageButton;->setScaleType(Landroid/widget/ImageView$ScaleType;)V

    .line 1024
    int-to-float p1, p4

    invoke-static {p0, p1}, Lcom/google/android/inputmethod/pinyin/ClipboardPanelCompat;->dp(Landroid/content/Context;F)I

    move-result p2

    invoke-static {p0, p1}, Lcom/google/android/inputmethod/pinyin/ClipboardPanelCompat;->dp(Landroid/content/Context;F)I

    move-result p4

    .line 1025
    invoke-static {p0, p1}, Lcom/google/android/inputmethod/pinyin/ClipboardPanelCompat;->dp(Landroid/content/Context;F)I

    move-result v0

    invoke-static {p0, p1}, Lcom/google/android/inputmethod/pinyin/ClipboardPanelCompat;->dp(Landroid/content/Context;F)I

    move-result p1

    .line 1024
    invoke-virtual {p3, p2, p4, v0, p1}, Landroid/widget/ImageButton;->setPadding(IIII)V

    .line 1026
    new-instance p1, Landroid/util/TypedValue;

    invoke-direct {p1}, Landroid/util/TypedValue;-><init>()V

    .line 1027
    invoke-virtual {p0}, Landroid/content/Context;->getTheme()Landroid/content/res/Resources$Theme;

    move-result-object p0

    const p2, 0x101045c

    const/4 p4, 0x1

    invoke-virtual {p0, p2, p1, p4}, Landroid/content/res/Resources$Theme;->resolveAttribute(ILandroid/util/TypedValue;Z)Z

    move-result p0

    if-eqz p0, :cond_0

    iget p0, p1, Landroid/util/TypedValue;->resourceId:I

    if-eqz p0, :cond_0

    .line 1030
    iget p0, p1, Landroid/util/TypedValue;->resourceId:I

    invoke-virtual {p3, p0}, Landroid/widget/ImageButton;->setBackgroundResource(I)V

    goto :goto_0

    .line 1032
    :cond_0
    const/4 p0, 0x0

    invoke-virtual {p3, p0}, Landroid/widget/ImageButton;->setBackgroundColor(I)V

    .line 1034
    :goto_0
    return-object p3
.end method

.method private static iconRes(Landroid/content/Context;Ljava/lang/String;)I
    .locals 2

    .line 1038
    invoke-virtual {p0}, Landroid/content/Context;->getResources()Landroid/content/res/Resources;

    move-result-object v0

    const-string v1, "drawable"

    invoke-virtual {p0}, Landroid/content/Context;->getPackageName()Ljava/lang/String;

    move-result-object p0

    invoke-virtual {v0, p1, v1, p0}, Landroid/content/res/Resources;->getIdentifier(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)I

    move-result p0

    return p0
.end method

.method private static iconView(Landroid/content/Context;Ljava/lang/String;I)Landroid/widget/ImageView;
    .locals 1

    .line 1011
    new-instance v0, Landroid/widget/ImageView;

    invoke-direct {v0, p0}, Landroid/widget/ImageView;-><init>(Landroid/content/Context;)V

    .line 1012
    invoke-static {p0, p1}, Lcom/google/android/inputmethod/pinyin/ClipboardPanelCompat;->iconRes(Landroid/content/Context;Ljava/lang/String;)I

    move-result p0

    invoke-virtual {v0, p0}, Landroid/widget/ImageView;->setImageResource(I)V

    .line 1013
    invoke-static {p2}, Landroid/content/res/ColorStateList;->valueOf(I)Landroid/content/res/ColorStateList;

    move-result-object p0

    invoke-virtual {v0, p0}, Landroid/widget/ImageView;->setImageTintList(Landroid/content/res/ColorStateList;)V

    .line 1014
    sget-object p0, Landroid/widget/ImageView$ScaleType;->FIT_CENTER:Landroid/widget/ImageView$ScaleType;

    invoke-virtual {v0, p0}, Landroid/widget/ImageView;->setScaleType(Landroid/widget/ImageView$ScaleType;)V

    .line 1015
    return-object v0
.end method

.method private static installDebugTrigger(Landroid/content/Context;)V
    .locals 5

    .line 91
    sget-boolean v0, Lcom/google/android/inputmethod/pinyin/ClipboardPanelCompat;->triggerInstalled:Z

    if-nez v0, :cond_3

    if-nez p0, :cond_0

    goto :goto_0

    .line 92
    :cond_0
    invoke-virtual {p0}, Landroid/content/Context;->getApplicationInfo()Landroid/content/pm/ApplicationInfo;

    move-result-object v0

    iget v0, v0, Landroid/content/pm/ApplicationInfo;->flags:I

    const/4 v1, 0x2

    and-int/2addr v0, v1

    if-nez v0, :cond_1

    return-void

    .line 93
    :cond_1
    new-instance v0, Lcom/google/android/inputmethod/pinyin/ClipboardPanelCompat$1;

    invoke-direct {v0}, Lcom/google/android/inputmethod/pinyin/ClipboardPanelCompat$1;-><init>()V

    .line 98
    new-instance v2, Landroid/content/IntentFilter;

    const-string v3, "com.google.android.inputmethod.pinyin.DEBUG_CLIPBOARD"

    invoke-direct {v2, v3}, Landroid/content/IntentFilter;-><init>(Ljava/lang/String;)V

    .line 100
    sget v3, Landroid/os/Build$VERSION;->SDK_INT:I

    const/16 v4, 0x21

    if-ge v3, v4, :cond_2

    return-void

    .line 101
    :cond_2
    invoke-virtual {p0}, Landroid/content/Context;->getApplicationContext()Landroid/content/Context;

    move-result-object p0

    .line 102
    invoke-virtual {p0, v0, v2, v1}, Landroid/content/Context;->registerReceiver(Landroid/content/BroadcastReceiver;Landroid/content/IntentFilter;I)Landroid/content/Intent;

    .line 103
    const/4 p0, 0x1

    sput-boolean p0, Lcom/google/android/inputmethod/pinyin/ClipboardPanelCompat;->triggerInstalled:Z

    .line 104
    const-string p0, "ClipboardPanel"

    const-string v0, "debug trigger installed"

    invoke-static {p0, v0}, Landroid/util/Log;->i(Ljava/lang/String;Ljava/lang/String;)I

    .line 105
    return-void

    .line 91
    :cond_3
    :goto_0
    return-void
.end method

.method public static isShowing()Z
    .locals 2

    .line 116
    sget-object v0, Lcom/google/android/inputmethod/pinyin/ClipboardPanelCompat;->panel:Landroid/view/View;

    if-eqz v0, :cond_0

    sget-object v0, Lcom/google/android/inputmethod/pinyin/ClipboardPanelCompat;->host:Landroid/view/View;

    if-eqz v0, :cond_0

    sget-object v0, Lcom/google/android/inputmethod/pinyin/ClipboardPanelCompat;->panel:Landroid/view/View;

    invoke-virtual {v0}, Landroid/view/View;->getParent()Landroid/view/ViewParent;

    move-result-object v0

    sget-object v1, Lcom/google/android/inputmethod/pinyin/ClipboardPanelCompat;->host:Landroid/view/View;

    if-ne v0, v1, :cond_0

    sget-object v0, Lcom/google/android/inputmethod/pinyin/ClipboardPanelCompat;->panel:Landroid/view/View;

    .line 117
    invoke-virtual {v0}, Landroid/view/View;->getVisibility()I

    move-result v0

    if-nez v0, :cond_0

    sget-object v0, Lcom/google/android/inputmethod/pinyin/ClipboardPanelCompat;->panel:Landroid/view/View;

    invoke-virtual {v0}, Landroid/view/View;->isAttachedToWindow()Z

    move-result v0

    if-eqz v0, :cond_0

    sget-object v0, Lcom/google/android/inputmethod/pinyin/ClipboardPanelCompat;->host:Landroid/view/View;

    .line 118
    invoke-virtual {v0}, Landroid/view/View;->isAttachedToWindow()Z

    move-result v0

    if-eqz v0, :cond_0

    const/4 v0, 0x1

    goto :goto_0

    :cond_0
    const/4 v0, 0x0

    .line 116
    :goto_0
    return v0
.end method

.method public static onEditorChanged(Landroid/view/inputmethod/EditorInfo;)V
    .locals 1

    .line 122
    sget-object v0, Lcom/google/android/inputmethod/pinyin/ClipboardPanelCompat;->service:Landroid/inputmethodservice/InputMethodService;

    if-nez v0, :cond_0

    return-void

    .line 123
    :cond_0
    invoke-static {}, Lcom/google/android/inputmethod/pinyin/ClipboardPanelCompat;->isShowing()Z

    move-result v0

    if-eqz v0, :cond_1

    .line 124
    invoke-static {}, Lcom/google/android/inputmethod/pinyin/ClipboardPanelCompat;->hide()Z

    .line 125
    return-void

    .line 127
    :cond_1
    invoke-static {p0}, Lcom/google/android/inputmethod/pinyin/SensitiveClipboardCompat;->isPasswordEditor(Landroid/view/inputmethod/EditorInfo;)Z

    move-result p0

    .line 128
    sget-boolean v0, Lcom/google/android/inputmethod/pinyin/ClipboardPanelCompat;->masked:Z

    if-eq p0, v0, :cond_2

    .line 129
    sput-boolean p0, Lcom/google/android/inputmethod/pinyin/ClipboardPanelCompat;->masked:Z

    .line 130
    sget-object p0, Lcom/google/android/inputmethod/pinyin/ClipboardPanelCompat;->revealed:Ljava/util/Set;

    invoke-interface {p0}, Ljava/util/Set;->clear()V

    .line 132
    :cond_2
    return-void
.end method

.method private static rebuildHeader(Landroid/content/Context;)V
    .locals 9

    .line 397
    sget-object v0, Lcom/google/android/inputmethod/pinyin/ClipboardPanelCompat;->header:Landroid/widget/FrameLayout;

    invoke-virtual {v0}, Landroid/widget/FrameLayout;->removeAllViews()V

    .line 398
    new-instance v0, Landroid/widget/LinearLayout;

    invoke-direct {v0, p0}, Landroid/widget/LinearLayout;-><init>(Landroid/content/Context;)V

    .line 399
    const/4 v1, 0x0

    invoke-virtual {v0, v1}, Landroid/widget/LinearLayout;->setOrientation(I)V

    .line 400
    const/16 v2, 0x10

    invoke-virtual {v0, v2}, Landroid/widget/LinearLayout;->setGravity(I)V

    .line 401
    new-instance v3, Landroid/widget/FrameLayout$LayoutParams;

    const/4 v4, -0x2

    invoke-direct {v3, v4, v4}, Landroid/widget/FrameLayout$LayoutParams;-><init>(II)V

    .line 403
    const v5, 0x800013

    iput v5, v3, Landroid/widget/FrameLayout$LayoutParams;->gravity:I

    .line 404
    sget-boolean v5, Lcom/google/android/inputmethod/pinyin/ClipboardPanelCompat;->deleteMode:Z

    if-eqz v5, :cond_0

    const/high16 v5, 0x40000000    # 2.0f

    goto :goto_0

    :cond_0
    const/high16 v5, 0x41400000    # 12.0f

    :goto_0
    invoke-static {p0, v5}, Lcom/google/android/inputmethod/pinyin/ClipboardPanelCompat;->dp(Landroid/content/Context;F)I

    move-result v5

    iput v5, v3, Landroid/widget/FrameLayout$LayoutParams;->leftMargin:I

    .line 405
    sget-object v5, Lcom/google/android/inputmethod/pinyin/ClipboardPanelCompat;->header:Landroid/widget/FrameLayout;

    invoke-virtual {v5, v0, v3}, Landroid/widget/FrameLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    .line 407
    sget-boolean v3, Lcom/google/android/inputmethod/pinyin/ClipboardPanelCompat;->deleteMode:Z

    const/16 v5, 0xa

    const/16 v6, 0x28

    const/high16 v7, 0x42200000    # 40.0f

    if-eqz v3, :cond_2

    .line 408
    nop

    .line 409
    invoke-static {p0}, Lcom/google/android/inputmethod/pinyin/ClipboardPanelCompat;->textColor(Landroid/content/Context;)I

    move-result v3

    .line 408
    const-string v8, "ic_clipboard_panel_back"

    invoke-static {p0, v8, v3, v6, v5}, Lcom/google/android/inputmethod/pinyin/ClipboardPanelCompat;->iconButton(Landroid/content/Context;Ljava/lang/String;III)Landroid/widget/ImageButton;

    move-result-object v3

    .line 410
    new-instance v5, Lcom/google/android/inputmethod/pinyin/ClipboardPanelCompat$5;

    invoke-direct {v5}, Lcom/google/android/inputmethod/pinyin/ClipboardPanelCompat$5;-><init>()V

    invoke-virtual {v3, v5}, Landroid/widget/ImageButton;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    .line 415
    new-instance v5, Landroid/widget/LinearLayout$LayoutParams;

    invoke-static {p0, v7}, Lcom/google/android/inputmethod/pinyin/ClipboardPanelCompat;->dp(Landroid/content/Context;F)I

    move-result v6

    invoke-static {p0, v7}, Lcom/google/android/inputmethod/pinyin/ClipboardPanelCompat;->dp(Landroid/content/Context;F)I

    move-result v7

    invoke-direct {v5, v6, v7}, Landroid/widget/LinearLayout$LayoutParams;-><init>(II)V

    invoke-virtual {v0, v3, v5}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    .line 416
    new-instance v3, Ljava/lang/StringBuilder;

    invoke-direct {v3}, Ljava/lang/StringBuilder;-><init>()V

    const-string v5, "\u5df2\u9009 "

    invoke-virtual {v3, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v3

    sget-object v5, Lcom/google/android/inputmethod/pinyin/ClipboardPanelCompat;->selected:Ljava/util/Set;

    invoke-interface {v5}, Ljava/util/Set;->size()I

    move-result v5

    invoke-virtual {v3, v5}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v3

    const-string v5, " \u9879"

    invoke-virtual {v3, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v3

    invoke-virtual {v3}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v3

    invoke-static {p0, v3}, Lcom/google/android/inputmethod/pinyin/ClipboardPanelCompat;->headerTitle(Landroid/content/Context;Ljava/lang/String;)Landroid/widget/TextView;

    move-result-object v3

    invoke-virtual {v0, v3}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V

    .line 418
    new-instance v0, Landroid/widget/LinearLayout;

    invoke-direct {v0, p0}, Landroid/widget/LinearLayout;-><init>(Landroid/content/Context;)V

    .line 419
    invoke-virtual {v0, v1}, Landroid/widget/LinearLayout;->setOrientation(I)V

    .line 420
    invoke-virtual {v0, v2}, Landroid/widget/LinearLayout;->setGravity(I)V

    .line 422
    const-string v1, "\u5168\u90e8\u6e05\u7a7a"

    invoke-static {p0}, Lcom/google/android/inputmethod/pinyin/ClipboardPanelCompat;->secondaryColor(Landroid/content/Context;)I

    move-result v2

    invoke-static {p0, v1, v2}, Lcom/google/android/inputmethod/pinyin/ClipboardPanelCompat;->headerText(Landroid/content/Context;Ljava/lang/String;I)Landroid/widget/TextView;

    move-result-object v1

    .line 423
    new-instance v2, Lcom/google/android/inputmethod/pinyin/ClipboardPanelCompat$6;

    invoke-direct {v2}, Lcom/google/android/inputmethod/pinyin/ClipboardPanelCompat$6;-><init>()V

    invoke-virtual {v1, v2}, Landroid/widget/TextView;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    .line 428
    invoke-virtual {v0, v1}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V

    .line 430
    const-string v1, "\u786e\u5b9a"

    invoke-static {p0}, Lcom/google/android/inputmethod/pinyin/ClipboardPanelCompat;->textColor(Landroid/content/Context;)I

    move-result v2

    invoke-static {p0, v1, v2}, Lcom/google/android/inputmethod/pinyin/ClipboardPanelCompat;->headerText(Landroid/content/Context;Ljava/lang/String;I)Landroid/widget/TextView;

    move-result-object v1

    .line 431
    sget-object v2, Lcom/google/android/inputmethod/pinyin/ClipboardPanelCompat;->selected:Ljava/util/Set;

    invoke-interface {v2}, Ljava/util/Set;->isEmpty()Z

    move-result v2

    xor-int/lit8 v2, v2, 0x1

    invoke-virtual {v1, v2}, Landroid/widget/TextView;->setEnabled(Z)V

    .line 432
    sget-object v2, Lcom/google/android/inputmethod/pinyin/ClipboardPanelCompat;->selected:Ljava/util/Set;

    invoke-interface {v2}, Ljava/util/Set;->isEmpty()Z

    move-result v2

    if-eqz v2, :cond_1

    const/high16 v2, 0x3f000000    # 0.5f

    goto :goto_1

    :cond_1
    const/high16 v2, 0x3f800000    # 1.0f

    :goto_1
    invoke-virtual {v1, v2}, Landroid/widget/TextView;->setAlpha(F)V

    .line 433
    new-instance v2, Lcom/google/android/inputmethod/pinyin/ClipboardPanelCompat$7;

    invoke-direct {v2}, Lcom/google/android/inputmethod/pinyin/ClipboardPanelCompat$7;-><init>()V

    invoke-virtual {v1, v2}, Landroid/widget/TextView;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    .line 442
    invoke-virtual {v0, v1}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V

    .line 444
    new-instance v1, Landroid/widget/FrameLayout$LayoutParams;

    invoke-direct {v1, v4, v4}, Landroid/widget/FrameLayout$LayoutParams;-><init>(II)V

    .line 446
    const v2, 0x800015

    iput v2, v1, Landroid/widget/FrameLayout$LayoutParams;->gravity:I

    .line 447
    const/high16 v2, 0x40c00000    # 6.0f

    invoke-static {p0, v2}, Lcom/google/android/inputmethod/pinyin/ClipboardPanelCompat;->dp(Landroid/content/Context;F)I

    move-result p0

    iput p0, v1, Landroid/widget/FrameLayout$LayoutParams;->rightMargin:I

    .line 448
    sget-object p0, Lcom/google/android/inputmethod/pinyin/ClipboardPanelCompat;->header:Landroid/widget/FrameLayout;

    invoke-virtual {p0, v0, v1}, Landroid/widget/FrameLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    .line 449
    return-void

    .line 452
    :cond_2
    const-string v1, "ic_access_point_clipboard"

    invoke-static {p0}, Lcom/google/android/inputmethod/pinyin/ClipboardPanelCompat;->secondaryColor(Landroid/content/Context;)I

    move-result v2

    invoke-static {p0, v1, v2}, Lcom/google/android/inputmethod/pinyin/ClipboardPanelCompat;->iconView(Landroid/content/Context;Ljava/lang/String;I)Landroid/widget/ImageView;

    move-result-object v1

    .line 453
    new-instance v2, Landroid/widget/LinearLayout$LayoutParams;

    .line 454
    const/high16 v3, 0x41a00000    # 20.0f

    invoke-static {p0, v3}, Lcom/google/android/inputmethod/pinyin/ClipboardPanelCompat;->dp(Landroid/content/Context;F)I

    move-result v4

    invoke-static {p0, v3}, Lcom/google/android/inputmethod/pinyin/ClipboardPanelCompat;->dp(Landroid/content/Context;F)I

    move-result v3

    invoke-direct {v2, v4, v3}, Landroid/widget/LinearLayout$LayoutParams;-><init>(II)V

    .line 455
    const/high16 v3, 0x41200000    # 10.0f

    invoke-static {p0, v3}, Lcom/google/android/inputmethod/pinyin/ClipboardPanelCompat;->dp(Landroid/content/Context;F)I

    move-result v3

    invoke-virtual {v2, v3}, Landroid/widget/LinearLayout$LayoutParams;->setMarginEnd(I)V

    .line 456
    invoke-virtual {v0, v1, v2}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    .line 457
    const-string v1, "\u526a\u8d34\u677f"

    invoke-static {p0, v1}, Lcom/google/android/inputmethod/pinyin/ClipboardPanelCompat;->headerTitle(Landroid/content/Context;Ljava/lang/String;)Landroid/widget/TextView;

    move-result-object v1

    invoke-virtual {v0, v1}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V

    .line 459
    nop

    .line 460
    invoke-static {p0}, Lcom/google/android/inputmethod/pinyin/ClipboardPanelCompat;->secondaryColor(Landroid/content/Context;)I

    move-result v0

    .line 459
    const-string v1, "ic_clipboard_panel_trash"

    invoke-static {p0, v1, v0, v6, v5}, Lcom/google/android/inputmethod/pinyin/ClipboardPanelCompat;->iconButton(Landroid/content/Context;Ljava/lang/String;III)Landroid/widget/ImageButton;

    move-result-object v0

    .line 461
    new-instance v1, Lcom/google/android/inputmethod/pinyin/ClipboardPanelCompat$8;

    invoke-direct {v1}, Lcom/google/android/inputmethod/pinyin/ClipboardPanelCompat$8;-><init>()V

    invoke-virtual {v0, v1}, Landroid/widget/ImageButton;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    .line 469
    sget-object v1, Lcom/google/android/inputmethod/pinyin/ClipboardPanelCompat;->header:Landroid/widget/FrameLayout;

    new-instance v2, Landroid/widget/FrameLayout$LayoutParams;

    invoke-static {p0, v7}, Lcom/google/android/inputmethod/pinyin/ClipboardPanelCompat;->dp(Landroid/content/Context;F)I

    move-result v3

    invoke-static {p0, v7}, Lcom/google/android/inputmethod/pinyin/ClipboardPanelCompat;->dp(Landroid/content/Context;F)I

    move-result v4

    invoke-direct {v2, v3, v4}, Landroid/widget/FrameLayout$LayoutParams;-><init>(II)V

    invoke-virtual {v1, v0, v2}, Landroid/widget/FrameLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    .line 471
    nop

    .line 472
    invoke-static {p0}, Lcom/google/android/inputmethod/pinyin/ClipboardPanelCompat;->textColor(Landroid/content/Context;)I

    move-result v1

    .line 471
    const-string v2, "ic_clipboard_panel_close"

    invoke-static {p0, v2, v1, v6, v5}, Lcom/google/android/inputmethod/pinyin/ClipboardPanelCompat;->iconButton(Landroid/content/Context;Ljava/lang/String;III)Landroid/widget/ImageButton;

    move-result-object v1

    .line 473
    new-instance v2, Lcom/google/android/inputmethod/pinyin/ClipboardPanelCompat$9;

    invoke-direct {v2}, Lcom/google/android/inputmethod/pinyin/ClipboardPanelCompat$9;-><init>()V

    invoke-virtual {v1, v2}, Landroid/widget/ImageButton;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    .line 478
    sget-object v2, Lcom/google/android/inputmethod/pinyin/ClipboardPanelCompat;->header:Landroid/widget/FrameLayout;

    new-instance v3, Landroid/widget/FrameLayout$LayoutParams;

    invoke-static {p0, v7}, Lcom/google/android/inputmethod/pinyin/ClipboardPanelCompat;->dp(Landroid/content/Context;F)I

    move-result v4

    invoke-static {p0, v7}, Lcom/google/android/inputmethod/pinyin/ClipboardPanelCompat;->dp(Landroid/content/Context;F)I

    move-result p0

    invoke-direct {v3, v4, p0}, Landroid/widget/FrameLayout$LayoutParams;-><init>(II)V

    invoke-virtual {v2, v1, v3}, Landroid/widget/FrameLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    .line 479
    invoke-static {v1, v0}, Lcom/google/android/inputmethod/pinyin/ClipboardPanelCompat;->alignHeaderTrailing(Landroid/view/View;Landroid/view/View;)V

    .line 480
    return-void
.end method

.method private static refresh(Landroid/content/Context;)V
    .locals 8

    .line 341
    sget-object v0, Lcom/google/android/inputmethod/pinyin/ClipboardPanelCompat;->listContainer:Landroid/widget/LinearLayout;

    if-eqz v0, :cond_d

    sget-object v0, Lcom/google/android/inputmethod/pinyin/ClipboardPanelCompat;->header:Landroid/widget/FrameLayout;

    if-eqz v0, :cond_d

    sget-object v0, Lcom/google/android/inputmethod/pinyin/ClipboardPanelCompat;->emptyView:Landroid/view/View;

    if-nez v0, :cond_0

    goto/16 :goto_4

    .line 342
    :cond_0
    sget-object v0, Lcom/google/android/inputmethod/pinyin/ClipboardPanelCompat;->service:Landroid/inputmethodservice/InputMethodService;

    if-eqz v0, :cond_1

    .line 343
    sget-object v0, Lcom/google/android/inputmethod/pinyin/ClipboardPanelCompat;->service:Landroid/inputmethodservice/InputMethodService;

    .line 344
    invoke-virtual {v0}, Landroid/inputmethodservice/InputMethodService;->getCurrentInputEditorInfo()Landroid/view/inputmethod/EditorInfo;

    move-result-object v0

    .line 343
    invoke-static {v0}, Lcom/google/android/inputmethod/pinyin/SensitiveClipboardCompat;->isPasswordEditor(Landroid/view/inputmethod/EditorInfo;)Z

    move-result v0

    .line 345
    sget-boolean v1, Lcom/google/android/inputmethod/pinyin/ClipboardPanelCompat;->masked:Z

    if-eq v0, v1, :cond_1

    .line 346
    sput-boolean v0, Lcom/google/android/inputmethod/pinyin/ClipboardPanelCompat;->masked:Z

    .line 347
    sget-object v0, Lcom/google/android/inputmethod/pinyin/ClipboardPanelCompat;->revealed:Ljava/util/Set;

    invoke-interface {v0}, Ljava/util/Set;->clear()V

    .line 350
    :cond_1
    const/4 v0, 0x0

    sput-boolean v0, Lcom/google/android/inputmethod/pinyin/ClipboardPanelCompat;->confirmingClear:Z

    .line 351
    invoke-static {}, Lcom/google/android/inputmethod/pinyin/ClipboardHistoryCompat;->snapshot()Ljava/util/List;

    move-result-object v1

    .line 352
    new-instance v2, Ljava/util/HashSet;

    invoke-direct {v2}, Ljava/util/HashSet;-><init>()V

    .line 353
    invoke-interface {v1}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object v3

    :goto_0
    invoke-interface {v3}, Ljava/util/Iterator;->hasNext()Z

    move-result v4

    if-eqz v4, :cond_2

    invoke-interface {v3}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v4

    check-cast v4, Lcom/google/android/inputmethod/pinyin/ClipboardHistoryCompat$Entry;

    iget-wide v4, v4, Lcom/google/android/inputmethod/pinyin/ClipboardHistoryCompat$Entry;->id:J

    invoke-static {v4, v5}, Ljava/lang/Long;->valueOf(J)Ljava/lang/Long;

    move-result-object v4

    invoke-interface {v2, v4}, Ljava/util/Set;->add(Ljava/lang/Object;)Z

    goto :goto_0

    .line 354
    :cond_2
    sget-object v3, Lcom/google/android/inputmethod/pinyin/ClipboardPanelCompat;->selected:Ljava/util/Set;

    invoke-interface {v3, v2}, Ljava/util/Set;->retainAll(Ljava/util/Collection;)Z

    .line 355
    sget-object v3, Lcom/google/android/inputmethod/pinyin/ClipboardPanelCompat;->revealed:Ljava/util/Set;

    invoke-interface {v3, v2}, Ljava/util/Set;->retainAll(Ljava/util/Collection;)Z

    .line 356
    sget-wide v3, Lcom/google/android/inputmethod/pinyin/ClipboardPanelCompat;->menuEntryId:J

    const-wide/16 v5, 0x0

    cmp-long v7, v3, v5

    if-eqz v7, :cond_3

    sget-wide v3, Lcom/google/android/inputmethod/pinyin/ClipboardPanelCompat;->menuEntryId:J

    invoke-static {v3, v4}, Ljava/lang/Long;->valueOf(J)Ljava/lang/Long;

    move-result-object v3

    invoke-interface {v2, v3}, Ljava/util/Set;->contains(Ljava/lang/Object;)Z

    move-result v2

    if-nez v2, :cond_3

    .line 357
    sput-wide v5, Lcom/google/android/inputmethod/pinyin/ClipboardPanelCompat;->menuEntryId:J

    .line 359
    :cond_3
    invoke-interface {v1}, Ljava/util/List;->isEmpty()Z

    move-result v2

    .line 360
    if-eqz v2, :cond_4

    .line 361
    sput-boolean v0, Lcom/google/android/inputmethod/pinyin/ClipboardPanelCompat;->deleteMode:Z

    .line 362
    sget-object v3, Lcom/google/android/inputmethod/pinyin/ClipboardPanelCompat;->selected:Ljava/util/Set;

    invoke-interface {v3}, Ljava/util/Set;->clear()V

    .line 363
    sput-wide v5, Lcom/google/android/inputmethod/pinyin/ClipboardPanelCompat;->menuEntryId:J

    .line 365
    :cond_4
    sget-object v3, Lcom/google/android/inputmethod/pinyin/ClipboardPanelCompat;->listScroll:Landroid/widget/ScrollView;

    if-eqz v3, :cond_5

    sget-object v3, Lcom/google/android/inputmethod/pinyin/ClipboardPanelCompat;->listScroll:Landroid/widget/ScrollView;

    invoke-virtual {v3}, Landroid/widget/ScrollView;->getScrollY()I

    move-result v3

    goto :goto_1

    :cond_5
    const/4 v3, 0x0

    .line 366
    :goto_1
    invoke-static {p0}, Lcom/google/android/inputmethod/pinyin/ClipboardPanelCompat;->rebuildHeader(Landroid/content/Context;)V

    .line 367
    sget-object v4, Lcom/google/android/inputmethod/pinyin/ClipboardPanelCompat;->overlay:Landroid/widget/FrameLayout;

    if-eqz v4, :cond_6

    sget-object v4, Lcom/google/android/inputmethod/pinyin/ClipboardPanelCompat;->overlay:Landroid/widget/FrameLayout;

    invoke-virtual {v4}, Landroid/widget/FrameLayout;->removeAllViews()V

    .line 368
    :cond_6
    const/4 v4, 0x0

    sput-object v4, Lcom/google/android/inputmethod/pinyin/ClipboardPanelCompat;->pendingMenuAnchor:Landroid/view/View;

    .line 369
    sput-object v4, Lcom/google/android/inputmethod/pinyin/ClipboardPanelCompat;->pendingMenuEntry:Lcom/google/android/inputmethod/pinyin/ClipboardHistoryCompat$Entry;

    .line 370
    sget-object v5, Lcom/google/android/inputmethod/pinyin/ClipboardPanelCompat;->listContainer:Landroid/widget/LinearLayout;

    invoke-virtual {v5}, Landroid/widget/LinearLayout;->removeAllViews()V

    .line 371
    sget-object v5, Lcom/google/android/inputmethod/pinyin/ClipboardPanelCompat;->listScroll:Landroid/widget/ScrollView;

    const/16 v6, 0x8

    if-eqz v5, :cond_8

    sget-object v5, Lcom/google/android/inputmethod/pinyin/ClipboardPanelCompat;->listScroll:Landroid/widget/ScrollView;

    if-eqz v2, :cond_7

    const/16 v7, 0x8

    goto :goto_2

    :cond_7
    const/4 v7, 0x0

    :goto_2
    invoke-virtual {v5, v7}, Landroid/widget/ScrollView;->setVisibility(I)V

    .line 372
    :cond_8
    sget-object v5, Lcom/google/android/inputmethod/pinyin/ClipboardPanelCompat;->emptyView:Landroid/view/View;

    if-eqz v2, :cond_9

    goto :goto_3

    :cond_9
    const/16 v0, 0x8

    :goto_3
    invoke-virtual {v5, v0}, Landroid/view/View;->setVisibility(I)V

    .line 373
    if-eqz v2, :cond_a

    return-void

    .line 374
    :cond_a
    invoke-static {p0, v1}, Lcom/google/android/inputmethod/pinyin/ClipboardPanelCompat;->buildSections(Landroid/content/Context;Ljava/util/List;)V

    .line 375
    sget-object v0, Lcom/google/android/inputmethod/pinyin/ClipboardPanelCompat;->listScroll:Landroid/widget/ScrollView;

    if-eqz v0, :cond_b

    if-lez v3, :cond_b

    .line 376
    sget-object v0, Lcom/google/android/inputmethod/pinyin/ClipboardPanelCompat;->listScroll:Landroid/widget/ScrollView;

    new-instance v1, Lcom/google/android/inputmethod/pinyin/ClipboardPanelCompat$3;

    invoke-direct {v1, v3}, Lcom/google/android/inputmethod/pinyin/ClipboardPanelCompat$3;-><init>(I)V

    invoke-virtual {v0, v1}, Landroid/widget/ScrollView;->post(Ljava/lang/Runnable;)Z

    .line 382
    :cond_b
    sget-object v0, Lcom/google/android/inputmethod/pinyin/ClipboardPanelCompat;->pendingMenuAnchor:Landroid/view/View;

    .line 383
    sget-object v1, Lcom/google/android/inputmethod/pinyin/ClipboardPanelCompat;->pendingMenuEntry:Lcom/google/android/inputmethod/pinyin/ClipboardHistoryCompat$Entry;

    .line 384
    sput-object v4, Lcom/google/android/inputmethod/pinyin/ClipboardPanelCompat;->pendingMenuAnchor:Landroid/view/View;

    .line 385
    sput-object v4, Lcom/google/android/inputmethod/pinyin/ClipboardPanelCompat;->pendingMenuEntry:Lcom/google/android/inputmethod/pinyin/ClipboardHistoryCompat$Entry;

    .line 386
    if-eqz v0, :cond_c

    if-eqz v1, :cond_c

    sget-boolean v2, Lcom/google/android/inputmethod/pinyin/ClipboardPanelCompat;->deleteMode:Z

    if-nez v2, :cond_c

    .line 387
    nop

    .line 388
    new-instance v2, Lcom/google/android/inputmethod/pinyin/ClipboardPanelCompat$4;

    invoke-direct {v2, p0, v0, v1}, Lcom/google/android/inputmethod/pinyin/ClipboardPanelCompat$4;-><init>(Landroid/content/Context;Landroid/view/View;Lcom/google/android/inputmethod/pinyin/ClipboardHistoryCompat$Entry;)V

    invoke-virtual {v0, v2}, Landroid/view/View;->post(Ljava/lang/Runnable;)Z

    .line 394
    :cond_c
    return-void

    .line 341
    :cond_d
    :goto_4
    return-void
.end method

.method private static removePanel()V
    .locals 5

    .line 227
    sget-object v0, Lcom/google/android/inputmethod/pinyin/ClipboardPanelCompat;->trackedArea:Landroid/view/View;

    if-eqz v0, :cond_0

    sget-object v0, Lcom/google/android/inputmethod/pinyin/ClipboardPanelCompat;->areaLayoutListener:Landroid/view/View$OnLayoutChangeListener;

    if-eqz v0, :cond_0

    .line 228
    sget-object v0, Lcom/google/android/inputmethod/pinyin/ClipboardPanelCompat;->trackedArea:Landroid/view/View;

    sget-object v1, Lcom/google/android/inputmethod/pinyin/ClipboardPanelCompat;->areaLayoutListener:Landroid/view/View$OnLayoutChangeListener;

    invoke-virtual {v0, v1}, Landroid/view/View;->removeOnLayoutChangeListener(Landroid/view/View$OnLayoutChangeListener;)V

    .line 230
    :cond_0
    const/4 v0, 0x0

    sput-object v0, Lcom/google/android/inputmethod/pinyin/ClipboardPanelCompat;->trackedArea:Landroid/view/View;

    .line 231
    sget-object v1, Lcom/google/android/inputmethod/pinyin/ClipboardPanelCompat;->panel:Landroid/view/View;

    if-eqz v1, :cond_1

    sget-object v1, Lcom/google/android/inputmethod/pinyin/ClipboardPanelCompat;->host:Landroid/view/View;

    if-eqz v1, :cond_1

    sget-object v1, Lcom/google/android/inputmethod/pinyin/ClipboardPanelCompat;->panel:Landroid/view/View;

    invoke-virtual {v1}, Landroid/view/View;->getParent()Landroid/view/ViewParent;

    move-result-object v1

    sget-object v2, Lcom/google/android/inputmethod/pinyin/ClipboardPanelCompat;->host:Landroid/view/View;

    if-ne v1, v2, :cond_1

    .line 232
    sget-object v1, Lcom/google/android/inputmethod/pinyin/ClipboardPanelCompat;->host:Landroid/view/View;

    check-cast v1, Landroid/view/ViewGroup;

    sget-object v2, Lcom/google/android/inputmethod/pinyin/ClipboardPanelCompat;->panel:Landroid/view/View;

    invoke-virtual {v1, v2}, Landroid/view/ViewGroup;->removeView(Landroid/view/View;)V

    .line 234
    :cond_1
    sput-object v0, Lcom/google/android/inputmethod/pinyin/ClipboardPanelCompat;->panel:Landroid/view/View;

    .line 235
    sput-object v0, Lcom/google/android/inputmethod/pinyin/ClipboardPanelCompat;->host:Landroid/view/View;

    .line 236
    sput-object v0, Lcom/google/android/inputmethod/pinyin/ClipboardPanelCompat;->overlay:Landroid/widget/FrameLayout;

    .line 237
    sput-object v0, Lcom/google/android/inputmethod/pinyin/ClipboardPanelCompat;->header:Landroid/widget/FrameLayout;

    .line 238
    sput-object v0, Lcom/google/android/inputmethod/pinyin/ClipboardPanelCompat;->listContainer:Landroid/widget/LinearLayout;

    .line 239
    sput-object v0, Lcom/google/android/inputmethod/pinyin/ClipboardPanelCompat;->listScroll:Landroid/widget/ScrollView;

    .line 240
    sput-object v0, Lcom/google/android/inputmethod/pinyin/ClipboardPanelCompat;->emptyView:Landroid/view/View;

    .line 241
    const-wide/16 v1, 0x0

    sput-wide v1, Lcom/google/android/inputmethod/pinyin/ClipboardPanelCompat;->menuEntryId:J

    .line 242
    const/4 v1, 0x0

    sput-boolean v1, Lcom/google/android/inputmethod/pinyin/ClipboardPanelCompat;->deleteMode:Z

    .line 243
    sput-boolean v1, Lcom/google/android/inputmethod/pinyin/ClipboardPanelCompat;->confirmingClear:Z

    .line 244
    sget-object v2, Lcom/google/android/inputmethod/pinyin/ClipboardPanelCompat;->selected:Ljava/util/Set;

    invoke-interface {v2}, Ljava/util/Set;->clear()V

    .line 245
    sget-object v2, Lcom/google/android/inputmethod/pinyin/ClipboardPanelCompat;->revealed:Ljava/util/Set;

    invoke-interface {v2}, Ljava/util/Set;->clear()V

    .line 246
    sput-object v0, Lcom/google/android/inputmethod/pinyin/ClipboardPanelCompat;->pendingMenuAnchor:Landroid/view/View;

    .line 247
    sput-object v0, Lcom/google/android/inputmethod/pinyin/ClipboardPanelCompat;->pendingMenuEntry:Lcom/google/android/inputmethod/pinyin/ClipboardHistoryCompat$Entry;

    .line 248
    sget-object v2, Lcom/google/android/inputmethod/pinyin/ClipboardPanelCompat;->hiddenAutofillHost:Landroid/view/View;

    if-eqz v2, :cond_2

    .line 250
    :try_start_0
    sget-object v2, Lcom/google/android/inputmethod/pinyin/ClipboardPanelCompat;->hiddenAutofillHost:Landroid/view/View;

    sget v3, Lcom/google/android/inputmethod/pinyin/ClipboardPanelCompat;->hiddenAutofillVisibility:I

    invoke-virtual {v2, v3}, Landroid/view/View;->setVisibility(I)V
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    .line 253
    goto :goto_0

    .line 251
    :catchall_0
    move-exception v2

    .line 252
    const-string v3, "ClipboardPanel"

    const-string v4, "restore autofill host failed"

    invoke-static {v3, v4, v2}, Landroid/util/Log;->w(Ljava/lang/String;Ljava/lang/String;Ljava/lang/Throwable;)I

    .line 254
    :goto_0
    sput-object v0, Lcom/google/android/inputmethod/pinyin/ClipboardPanelCompat;->hiddenAutofillHost:Landroid/view/View;

    .line 256
    :cond_2
    sput-object v0, Lcom/google/android/inputmethod/pinyin/ClipboardPanelCompat;->colorContext:Landroid/content/Context;

    .line 257
    sput v1, Lcom/google/android/inputmethod/pinyin/ClipboardPanelCompat;->cachedTextColor:I

    .line 258
    return-void
.end method

.method private static sampleSurface(Landroid/graphics/drawable/Drawable;I)I
    .locals 4

    .line 1109
    :try_start_0
    instance-of v0, p0, Landroid/graphics/drawable/ColorDrawable;

    if-eqz v0, :cond_0

    .line 1110
    check-cast p0, Landroid/graphics/drawable/ColorDrawable;

    invoke-virtual {p0}, Landroid/graphics/drawable/ColorDrawable;->getColor()I

    move-result p0

    return p0

    .line 1112
    :cond_0
    if-eqz p0, :cond_1

    .line 1113
    sget-object v0, Landroid/graphics/Bitmap$Config;->ARGB_8888:Landroid/graphics/Bitmap$Config;

    const/4 v1, 0x4

    invoke-static {v1, v1, v0}, Landroid/graphics/Bitmap;->createBitmap(IILandroid/graphics/Bitmap$Config;)Landroid/graphics/Bitmap;

    move-result-object v0

    .line 1114
    new-instance v2, Landroid/graphics/Canvas;

    invoke-direct {v2, v0}, Landroid/graphics/Canvas;-><init>(Landroid/graphics/Bitmap;)V

    .line 1115
    const/4 v3, 0x0

    invoke-virtual {p0, v3, v3, v1, v1}, Landroid/graphics/drawable/Drawable;->setBounds(IIII)V

    .line 1116
    invoke-virtual {p0, v2}, Landroid/graphics/drawable/Drawable;->draw(Landroid/graphics/Canvas;)V

    .line 1117
    const/4 p0, 0x2

    invoke-virtual {v0, p0, p0}, Landroid/graphics/Bitmap;->getPixel(II)I

    move-result p0

    .line 1118
    invoke-virtual {v0}, Landroid/graphics/Bitmap;->recycle()V
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    .line 1119
    return p0

    .line 1122
    :cond_1
    goto :goto_0

    .line 1121
    :catchall_0
    move-exception p0

    .line 1123
    :goto_0
    return p1
.end method

.method private static secondaryColor(Landroid/content/Context;)I
    .locals 1

    .line 1079
    invoke-static {p0}, Lcom/google/android/inputmethod/pinyin/ClipboardPanelCompat;->textColor(Landroid/content/Context;)I

    move-result p0

    const v0, 0x3f333333    # 0.7f

    invoke-static {p0, v0}, Lcom/google/android/inputmethod/pinyin/ClipboardPanelCompat;->withAlpha(IF)I

    move-result p0

    return p0
.end method

.method public static show()Z
    .locals 9

    .line 135
    sget-object v0, Lcom/google/android/inputmethod/pinyin/ClipboardPanelCompat;->service:Landroid/inputmethodservice/InputMethodService;

    const/4 v1, 0x0

    if-nez v0, :cond_0

    return v1

    .line 136
    :cond_0
    sget-object v0, Lcom/google/android/inputmethod/pinyin/ClipboardPanelCompat;->service:Landroid/inputmethodservice/InputMethodService;

    invoke-virtual {v0}, Landroid/inputmethodservice/InputMethodService;->getWindow()Landroid/app/Dialog;

    move-result-object v0

    .line 137
    if-eqz v0, :cond_c

    invoke-virtual {v0}, Landroid/app/Dialog;->getWindow()Landroid/view/Window;

    move-result-object v2

    if-nez v2, :cond_1

    goto/16 :goto_4

    .line 138
    :cond_1
    invoke-virtual {v0}, Landroid/app/Dialog;->getWindow()Landroid/view/Window;

    move-result-object v0

    invoke-virtual {v0}, Landroid/view/Window;->getDecorView()Landroid/view/View;

    move-result-object v0

    .line 139
    if-nez v0, :cond_2

    return v1

    .line 140
    :cond_2
    invoke-static {v0}, Lcom/google/android/inputmethod/pinyin/ClipboardPanelCompat;->findKeyboardArea(Landroid/view/View;)Landroid/view/View;

    move-result-object v2

    .line 141
    if-eqz v2, :cond_b

    instance-of v3, v2, Landroid/view/ViewGroup;

    if-nez v3, :cond_3

    goto/16 :goto_3

    .line 142
    :cond_3
    sget-object v3, Lcom/google/android/inputmethod/pinyin/ClipboardPanelCompat;->service:Landroid/inputmethodservice/InputMethodService;

    invoke-virtual {v3}, Landroid/inputmethodservice/InputMethodService;->getCurrentInputConnection()Landroid/view/inputmethod/InputConnection;

    move-result-object v3

    .line 143
    sget-object v4, Lcom/google/android/inputmethod/pinyin/ClipboardPanelCompat;->service:Landroid/inputmethodservice/InputMethodService;

    invoke-virtual {v4}, Landroid/inputmethodservice/InputMethodService;->getCurrentInputEditorInfo()Landroid/view/inputmethod/EditorInfo;

    move-result-object v4

    invoke-static {v4}, Lcom/google/android/inputmethod/pinyin/SensitiveClipboardCompat;->isPasswordEditor(Landroid/view/inputmethod/EditorInfo;)Z

    move-result v4

    sput-boolean v4, Lcom/google/android/inputmethod/pinyin/ClipboardPanelCompat;->masked:Z

    .line 144
    if-nez v3, :cond_4

    sget-boolean v3, Lcom/google/android/inputmethod/pinyin/ClipboardPanelCompat;->masked:Z

    if-nez v3, :cond_4

    return v1

    .line 145
    :cond_4
    invoke-static {}, Lcom/google/android/inputmethod/pinyin/ClipboardPanelCompat;->removePanel()V

    .line 146
    sget-object v3, Lcom/google/android/inputmethod/pinyin/ClipboardPanelCompat;->service:Landroid/inputmethodservice/InputMethodService;

    invoke-static {v3}, Lcom/google/android/inputmethod/pinyin/ClipboardPanelCompat;->themedContext(Landroid/content/Context;)Landroid/content/Context;

    move-result-object v3

    .line 147
    invoke-static {v2}, Lcom/google/android/inputmethod/pinyin/ClipboardPanelCompat;->findKeyboardHolder(Landroid/view/View;)Landroid/view/View;

    move-result-object v4

    .line 148
    const/4 v5, 0x1

    if-eqz v4, :cond_5

    invoke-virtual {v4}, Landroid/view/View;->getVisibility()I

    move-result v6

    if-nez v6, :cond_5

    .line 149
    invoke-virtual {v4}, Landroid/view/View;->getWidth()I

    move-result v6

    if-lez v6, :cond_5

    invoke-virtual {v2}, Landroid/view/View;->getScaleX()F

    move-result v6

    const/high16 v7, 0x3f800000    # 1.0f

    cmpl-float v6, v6, v7

    if-nez v6, :cond_5

    invoke-virtual {v2}, Landroid/view/View;->getScaleY()F

    move-result v6

    cmpl-float v6, v6, v7

    if-nez v6, :cond_5

    const/4 v6, 0x1

    goto :goto_0

    :cond_5
    const/4 v6, 0x0

    .line 151
    :goto_0
    if-eqz v6, :cond_6

    .line 152
    new-instance v6, Landroid/widget/FrameLayout$LayoutParams;

    invoke-virtual {v4}, Landroid/view/View;->getWidth()I

    move-result v7

    invoke-virtual {v4}, Landroid/view/View;->getHeight()I

    move-result v8

    invoke-direct {v6, v7, v8}, Landroid/widget/FrameLayout$LayoutParams;-><init>(II)V

    .line 153
    invoke-virtual {v4}, Landroid/view/View;->getLeft()I

    move-result v7

    iput v7, v6, Landroid/widget/FrameLayout$LayoutParams;->leftMargin:I

    .line 154
    invoke-virtual {v4}, Landroid/view/View;->getTop()I

    move-result v7

    iput v7, v6, Landroid/widget/FrameLayout$LayoutParams;->topMargin:I

    .line 155
    invoke-virtual {v4}, Landroid/view/View;->getWidth()I

    move-result v4

    sput v4, Lcom/google/android/inputmethod/pinyin/ClipboardPanelCompat;->panelWidth:I

    goto :goto_2

    .line 157
    :cond_6
    new-instance v6, Landroid/widget/FrameLayout$LayoutParams;

    const/4 v4, -0x1

    invoke-direct {v6, v4, v4}, Landroid/widget/FrameLayout$LayoutParams;-><init>(II)V

    .line 159
    invoke-virtual {v2}, Landroid/view/View;->getWidth()I

    move-result v4

    if-lez v4, :cond_7

    invoke-virtual {v2}, Landroid/view/View;->getWidth()I

    move-result v4

    goto :goto_1

    .line 160
    :cond_7
    sget-object v4, Lcom/google/android/inputmethod/pinyin/ClipboardPanelCompat;->service:Landroid/inputmethodservice/InputMethodService;

    invoke-virtual {v4}, Landroid/inputmethodservice/InputMethodService;->getResources()Landroid/content/res/Resources;

    move-result-object v4

    invoke-virtual {v4}, Landroid/content/res/Resources;->getDisplayMetrics()Landroid/util/DisplayMetrics;

    move-result-object v4

    iget v4, v4, Landroid/util/DisplayMetrics;->widthPixels:I

    :goto_1
    sput v4, Lcom/google/android/inputmethod/pinyin/ClipboardPanelCompat;->panelWidth:I

    .line 162
    :goto_2
    invoke-static {v3, v2}, Lcom/google/android/inputmethod/pinyin/ClipboardPanelCompat;->buildPanel(Landroid/content/Context;Landroid/view/View;)Landroid/view/View;

    move-result-object v4

    .line 163
    move-object v7, v2

    check-cast v7, Landroid/view/ViewGroup;

    .line 164
    invoke-virtual {v7, v4, v6}, Landroid/view/ViewGroup;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    .line 165
    sput-object v2, Lcom/google/android/inputmethod/pinyin/ClipboardPanelCompat;->host:Landroid/view/View;

    .line 166
    sput-object v4, Lcom/google/android/inputmethod/pinyin/ClipboardPanelCompat;->panel:Landroid/view/View;

    .line 167
    sput-object v2, Lcom/google/android/inputmethod/pinyin/ClipboardPanelCompat;->trackedArea:Landroid/view/View;

    .line 168
    sget-object v4, Lcom/google/android/inputmethod/pinyin/ClipboardPanelCompat;->areaLayoutListener:Landroid/view/View$OnLayoutChangeListener;

    if-nez v4, :cond_8

    .line 169
    new-instance v4, Lcom/google/android/inputmethod/pinyin/ClipboardPanelCompat$2;

    invoke-direct {v4}, Lcom/google/android/inputmethod/pinyin/ClipboardPanelCompat$2;-><init>()V

    sput-object v4, Lcom/google/android/inputmethod/pinyin/ClipboardPanelCompat;->areaLayoutListener:Landroid/view/View$OnLayoutChangeListener;

    .line 176
    :cond_8
    sget-object v4, Lcom/google/android/inputmethod/pinyin/ClipboardPanelCompat;->areaLayoutListener:Landroid/view/View$OnLayoutChangeListener;

    invoke-virtual {v2, v4}, Landroid/view/View;->addOnLayoutChangeListener(Landroid/view/View$OnLayoutChangeListener;)V

    .line 179
    invoke-static {v0}, Lcom/google/android/inputmethod/pinyin/ClipboardPanelCompat;->findAutofillHost(Landroid/view/View;)Landroid/view/View;

    move-result-object v0

    sput-object v0, Lcom/google/android/inputmethod/pinyin/ClipboardPanelCompat;->hiddenAutofillHost:Landroid/view/View;

    .line 180
    sget-object v0, Lcom/google/android/inputmethod/pinyin/ClipboardPanelCompat;->hiddenAutofillHost:Landroid/view/View;

    if-eqz v0, :cond_9

    .line 181
    sget-object v0, Lcom/google/android/inputmethod/pinyin/ClipboardPanelCompat;->hiddenAutofillHost:Landroid/view/View;

    invoke-virtual {v0}, Landroid/view/View;->getVisibility()I

    move-result v0

    sput v0, Lcom/google/android/inputmethod/pinyin/ClipboardPanelCompat;->hiddenAutofillVisibility:I

    .line 182
    sget-object v0, Lcom/google/android/inputmethod/pinyin/ClipboardPanelCompat;->hiddenAutofillHost:Landroid/view/View;

    const/4 v2, 0x4

    invoke-virtual {v0, v2}, Landroid/view/View;->setVisibility(I)V

    .line 184
    :cond_9
    invoke-static {v3}, Lcom/google/android/inputmethod/pinyin/ClipboardPanelCompat;->refresh(Landroid/content/Context;)V

    .line 185
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    const-string v2, "show masked="

    invoke-virtual {v0, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    sget-boolean v2, Lcom/google/android/inputmethod/pinyin/ClipboardPanelCompat;->masked:Z

    invoke-virtual {v0, v2}, Ljava/lang/StringBuilder;->append(Z)Ljava/lang/StringBuilder;

    move-result-object v0

    const-string v2, " entries="

    invoke-virtual {v0, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    .line 186
    invoke-static {}, Lcom/google/android/inputmethod/pinyin/ClipboardHistoryCompat;->snapshot()Ljava/util/List;

    move-result-object v2

    invoke-interface {v2}, Ljava/util/List;->size()I

    move-result v2

    invoke-virtual {v0, v2}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v0

    const-string v2, " themed="

    invoke-virtual {v0, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    sget-object v2, Lcom/google/android/inputmethod/pinyin/ClipboardPanelCompat;->service:Landroid/inputmethodservice/InputMethodService;

    if-eq v3, v2, :cond_a

    const/4 v1, 0x1

    :cond_a
    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Z)Ljava/lang/StringBuilder;

    move-result-object v0

    const-string v1, " text="

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    .line 188
    invoke-static {v3}, Lcom/google/android/inputmethod/pinyin/ClipboardPanelCompat;->textColor(Landroid/content/Context;)I

    move-result v1

    invoke-static {v1}, Ljava/lang/Integer;->toHexString(I)Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    const-string v1, " surface="

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    sget v1, Lcom/google/android/inputmethod/pinyin/ClipboardPanelCompat;->surfaceColor:I

    .line 189
    invoke-static {v1}, Ljava/lang/Integer;->toHexString(I)Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    .line 185
    const-string v1, "ClipboardPanel"

    invoke-static {v1, v0}, Landroid/util/Log;->i(Ljava/lang/String;Ljava/lang/String;)I

    .line 190
    return v5

    .line 141
    :cond_b
    :goto_3
    return v1

    .line 137
    :cond_c
    :goto_4
    return v1
.end method

.method private static showClearConfirm(Landroid/content/Context;)V
    .locals 6

    .line 567
    sget-object v0, Lcom/google/android/inputmethod/pinyin/ClipboardPanelCompat;->overlay:Landroid/widget/FrameLayout;

    if-nez v0, :cond_0

    return-void

    .line 568
    :cond_0
    const/4 v0, 0x1

    sput-boolean v0, Lcom/google/android/inputmethod/pinyin/ClipboardPanelCompat;->confirmingClear:Z

    .line 569
    sget-object v1, Lcom/google/android/inputmethod/pinyin/ClipboardPanelCompat;->overlay:Landroid/widget/FrameLayout;

    invoke-virtual {v1}, Landroid/widget/FrameLayout;->removeAllViews()V

    .line 570
    new-instance v1, Landroid/view/View;

    invoke-direct {v1, p0}, Landroid/view/View;-><init>(Landroid/content/Context;)V

    .line 571
    const/high16 v2, 0x66000000

    invoke-virtual {v1, v2}, Landroid/view/View;->setBackgroundColor(I)V

    .line 572
    invoke-virtual {v1, v0}, Landroid/view/View;->setClickable(Z)V

    .line 573
    new-instance v2, Lcom/google/android/inputmethod/pinyin/ClipboardPanelCompat$11;

    invoke-direct {v2}, Lcom/google/android/inputmethod/pinyin/ClipboardPanelCompat$11;-><init>()V

    invoke-virtual {v1, v2}, Landroid/view/View;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    .line 579
    sget-object v2, Lcom/google/android/inputmethod/pinyin/ClipboardPanelCompat;->overlay:Landroid/widget/FrameLayout;

    new-instance v3, Landroid/widget/FrameLayout$LayoutParams;

    const/4 v4, -0x1

    invoke-direct {v3, v4, v4}, Landroid/widget/FrameLayout$LayoutParams;-><init>(II)V

    invoke-virtual {v2, v1, v3}, Landroid/widget/FrameLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    .line 582
    new-instance v1, Landroid/widget/LinearLayout;

    invoke-direct {v1, p0}, Landroid/widget/LinearLayout;-><init>(Landroid/content/Context;)V

    .line 583
    invoke-virtual {v1, v0}, Landroid/widget/LinearLayout;->setOrientation(I)V

    .line 584
    invoke-virtual {v1, v0}, Landroid/widget/LinearLayout;->setClickable(Z)V

    .line 585
    const/high16 v0, 0x41a00000    # 20.0f

    invoke-static {p0, v0}, Lcom/google/android/inputmethod/pinyin/ClipboardPanelCompat;->dp(Landroid/content/Context;F)I

    move-result v2

    const/high16 v3, 0x41900000    # 18.0f

    invoke-static {p0, v3}, Lcom/google/android/inputmethod/pinyin/ClipboardPanelCompat;->dp(Landroid/content/Context;F)I

    move-result v3

    invoke-static {p0, v0}, Lcom/google/android/inputmethod/pinyin/ClipboardPanelCompat;->dp(Landroid/content/Context;F)I

    move-result v0

    const/high16 v4, 0x41400000    # 12.0f

    invoke-static {p0, v4}, Lcom/google/android/inputmethod/pinyin/ClipboardPanelCompat;->dp(Landroid/content/Context;F)I

    move-result v4

    invoke-virtual {v1, v2, v3, v0, v4}, Landroid/widget/LinearLayout;->setPadding(IIII)V

    .line 586
    new-instance v0, Landroid/graphics/drawable/GradientDrawable;

    invoke-direct {v0}, Landroid/graphics/drawable/GradientDrawable;-><init>()V

    .line 587
    const/high16 v2, 0x41800000    # 16.0f

    invoke-static {p0, v2}, Lcom/google/android/inputmethod/pinyin/ClipboardPanelCompat;->dp(Landroid/content/Context;F)I

    move-result v3

    int-to-float v3, v3

    invoke-virtual {v0, v3}, Landroid/graphics/drawable/GradientDrawable;->setCornerRadius(F)V

    .line 588
    sget v3, Lcom/google/android/inputmethod/pinyin/ClipboardPanelCompat;->surfaceColor:I

    invoke-virtual {v0, v3}, Landroid/graphics/drawable/GradientDrawable;->setColor(I)V

    .line 589
    invoke-virtual {v1, v0}, Landroid/widget/LinearLayout;->setBackground(Landroid/graphics/drawable/Drawable;)V

    .line 590
    const/high16 v0, 0x40c00000    # 6.0f

    invoke-static {p0, v0}, Lcom/google/android/inputmethod/pinyin/ClipboardPanelCompat;->dp(Landroid/content/Context;F)I

    move-result v3

    int-to-float v3, v3

    invoke-virtual {v1, v3}, Landroid/widget/LinearLayout;->setElevation(F)V

    .line 592
    new-instance v3, Landroid/widget/TextView;

    invoke-direct {v3, p0}, Landroid/widget/TextView;-><init>(Landroid/content/Context;)V

    .line 593
    const-string v4, "\u6e05\u7a7a\u5168\u90e8\u5386\u53f2\u8bb0\u5f55\uff1f"

    invoke-virtual {v3, v4}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    .line 594
    const/4 v4, 0x2

    invoke-virtual {v3, v4, v2}, Landroid/widget/TextView;->setTextSize(IF)V

    .line 595
    const-string v2, "sans-serif-medium"

    const/4 v5, 0x0

    invoke-static {v2, v5}, Landroid/graphics/Typeface;->create(Ljava/lang/String;I)Landroid/graphics/Typeface;

    move-result-object v2

    invoke-virtual {v3, v2}, Landroid/widget/TextView;->setTypeface(Landroid/graphics/Typeface;)V

    .line 596
    invoke-static {p0}, Lcom/google/android/inputmethod/pinyin/ClipboardPanelCompat;->textColor(Landroid/content/Context;)I

    move-result v2

    invoke-virtual {v3, v2}, Landroid/widget/TextView;->setTextColor(I)V

    .line 597
    invoke-virtual {v1, v3}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V

    .line 599
    new-instance v2, Landroid/widget/TextView;

    invoke-direct {v2, p0}, Landroid/widget/TextView;-><init>(Landroid/content/Context;)V

    .line 600
    const-string v3, "\u5305\u62ec\u5df2\u56fa\u5b9a\u7684\u6761\u76ee\uff0c\u6e05\u7a7a\u540e\u65e0\u6cd5\u6062\u590d\u3002"

    invoke-virtual {v2, v3}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    .line 601
    const/high16 v3, 0x41600000    # 14.0f

    invoke-virtual {v2, v4, v3}, Landroid/widget/TextView;->setTextSize(IF)V

    .line 602
    invoke-static {p0}, Lcom/google/android/inputmethod/pinyin/ClipboardPanelCompat;->secondaryColor(Landroid/content/Context;)I

    move-result v3

    invoke-virtual {v2, v3}, Landroid/widget/TextView;->setTextColor(I)V

    .line 603
    invoke-static {p0, v0}, Lcom/google/android/inputmethod/pinyin/ClipboardPanelCompat;->dp(Landroid/content/Context;F)I

    move-result v0

    const/high16 v3, 0x41000000    # 8.0f

    invoke-static {p0, v3}, Lcom/google/android/inputmethod/pinyin/ClipboardPanelCompat;->dp(Landroid/content/Context;F)I

    move-result v3

    invoke-virtual {v2, v5, v0, v5, v3}, Landroid/widget/TextView;->setPadding(IIII)V

    .line 604
    invoke-virtual {v1, v2}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V

    .line 606
    new-instance v0, Landroid/widget/LinearLayout;

    invoke-direct {v0, p0}, Landroid/widget/LinearLayout;-><init>(Landroid/content/Context;)V

    .line 607
    invoke-virtual {v0, v5}, Landroid/widget/LinearLayout;->setOrientation(I)V

    .line 608
    const v2, 0x800015

    invoke-virtual {v0, v2}, Landroid/widget/LinearLayout;->setGravity(I)V

    .line 609
    const-string v2, "\u53d6\u6d88"

    invoke-static {p0}, Lcom/google/android/inputmethod/pinyin/ClipboardPanelCompat;->secondaryColor(Landroid/content/Context;)I

    move-result v3

    invoke-static {p0, v2, v3}, Lcom/google/android/inputmethod/pinyin/ClipboardPanelCompat;->headerText(Landroid/content/Context;Ljava/lang/String;I)Landroid/widget/TextView;

    move-result-object v2

    .line 610
    new-instance v3, Lcom/google/android/inputmethod/pinyin/ClipboardPanelCompat$12;

    invoke-direct {v3}, Lcom/google/android/inputmethod/pinyin/ClipboardPanelCompat$12;-><init>()V

    invoke-virtual {v2, v3}, Landroid/widget/TextView;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    .line 616
    invoke-virtual {v0, v2}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V

    .line 617
    const-string v2, "\u6e05\u7a7a"

    invoke-static {p0}, Lcom/google/android/inputmethod/pinyin/ClipboardPanelCompat;->textColor(Landroid/content/Context;)I

    move-result v3

    invoke-static {p0, v2, v3}, Lcom/google/android/inputmethod/pinyin/ClipboardPanelCompat;->headerText(Landroid/content/Context;Ljava/lang/String;I)Landroid/widget/TextView;

    move-result-object v2

    .line 618
    new-instance v3, Lcom/google/android/inputmethod/pinyin/ClipboardPanelCompat$13;

    invoke-direct {v3}, Lcom/google/android/inputmethod/pinyin/ClipboardPanelCompat$13;-><init>()V

    invoke-virtual {v2, v3}, Landroid/widget/TextView;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    .line 627
    invoke-virtual {v0, v2}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V

    .line 628
    invoke-virtual {v1, v0}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V

    .line 630
    new-instance v0, Landroid/widget/FrameLayout$LayoutParams;

    const/16 v2, 0x11

    const/4 v3, -0x2

    invoke-direct {v0, v3, v3, v2}, Landroid/widget/FrameLayout$LayoutParams;-><init>(III)V

    .line 633
    const/high16 v2, 0x42000000    # 32.0f

    invoke-static {p0, v2}, Lcom/google/android/inputmethod/pinyin/ClipboardPanelCompat;->dp(Landroid/content/Context;F)I

    move-result v3

    iput v3, v0, Landroid/widget/FrameLayout$LayoutParams;->leftMargin:I

    .line 634
    invoke-static {p0, v2}, Lcom/google/android/inputmethod/pinyin/ClipboardPanelCompat;->dp(Landroid/content/Context;F)I

    move-result p0

    iput p0, v0, Landroid/widget/FrameLayout$LayoutParams;->rightMargin:I

    .line 635
    sget-object p0, Lcom/google/android/inputmethod/pinyin/ClipboardPanelCompat;->overlay:Landroid/widget/FrameLayout;

    invoke-virtual {p0, v1, v0}, Landroid/widget/FrameLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    .line 636
    const-string p0, "ClipboardPanel"

    const-string v0, "clear confirm shown"

    invoke-static {p0, v0}, Landroid/util/Log;->i(Ljava/lang/String;Ljava/lang/String;)I

    .line 637
    return-void
.end method

.method private static showMenu(Landroid/content/Context;Landroid/view/View;Lcom/google/android/inputmethod/pinyin/ClipboardHistoryCompat$Entry;)V
    .locals 9

    .line 848
    sget-object v0, Lcom/google/android/inputmethod/pinyin/ClipboardPanelCompat;->overlay:Landroid/widget/FrameLayout;

    if-eqz v0, :cond_4

    if-nez p1, :cond_0

    goto/16 :goto_0

    .line 849
    :cond_0
    new-instance v0, Landroid/widget/LinearLayout;

    invoke-direct {v0, p0}, Landroid/widget/LinearLayout;-><init>(Landroid/content/Context;)V

    .line 850
    const/4 v1, 0x0

    invoke-virtual {v0, v1}, Landroid/widget/LinearLayout;->setOrientation(I)V

    .line 851
    const/16 v2, 0x10

    invoke-virtual {v0, v2}, Landroid/widget/LinearLayout;->setGravity(I)V

    .line 852
    new-instance v2, Landroid/graphics/drawable/GradientDrawable;

    invoke-direct {v2}, Landroid/graphics/drawable/GradientDrawable;-><init>()V

    .line 853
    const/high16 v3, 0x41a00000    # 20.0f

    invoke-static {p0, v3}, Lcom/google/android/inputmethod/pinyin/ClipboardPanelCompat;->dp(Landroid/content/Context;F)I

    move-result v3

    int-to-float v3, v3

    invoke-virtual {v2, v3}, Landroid/graphics/drawable/GradientDrawable;->setCornerRadius(F)V

    .line 854
    sget v3, Lcom/google/android/inputmethod/pinyin/ClipboardPanelCompat;->surfaceColor:I

    invoke-static {p0}, Lcom/google/android/inputmethod/pinyin/ClipboardPanelCompat;->textColor(Landroid/content/Context;)I

    move-result v4

    const v5, 0x3e0f5c29    # 0.14f

    invoke-static {v3, v4, v5}, Lcom/google/android/inputmethod/pinyin/ClipboardPanelCompat;->blend(IIF)I

    move-result v3

    invoke-virtual {v2, v3}, Landroid/graphics/drawable/GradientDrawable;->setColor(I)V

    .line 855
    invoke-virtual {v0, v2}, Landroid/widget/LinearLayout;->setBackground(Landroid/graphics/drawable/Drawable;)V

    .line 856
    const/high16 v2, 0x40000000    # 2.0f

    invoke-static {p0, v2}, Lcom/google/android/inputmethod/pinyin/ClipboardPanelCompat;->dp(Landroid/content/Context;F)I

    move-result v3

    invoke-static {p0, v2}, Lcom/google/android/inputmethod/pinyin/ClipboardPanelCompat;->dp(Landroid/content/Context;F)I

    move-result v4

    invoke-static {p0, v2}, Lcom/google/android/inputmethod/pinyin/ClipboardPanelCompat;->dp(Landroid/content/Context;F)I

    move-result v5

    invoke-static {p0, v2}, Lcom/google/android/inputmethod/pinyin/ClipboardPanelCompat;->dp(Landroid/content/Context;F)I

    move-result v2

    invoke-virtual {v0, v3, v4, v5, v2}, Landroid/widget/LinearLayout;->setPadding(IIII)V

    .line 857
    const/high16 v2, 0x40800000    # 4.0f

    invoke-static {p0, v2}, Lcom/google/android/inputmethod/pinyin/ClipboardPanelCompat;->dp(Landroid/content/Context;F)I

    move-result v2

    int-to-float v2, v2

    invoke-virtual {v0, v2}, Landroid/widget/LinearLayout;->setElevation(F)V

    .line 859
    nop

    .line 860
    invoke-static {p0}, Lcom/google/android/inputmethod/pinyin/ClipboardPanelCompat;->textColor(Landroid/content/Context;)I

    move-result v2

    .line 859
    const-string v3, "ic_clipboard_panel_pin"

    const/16 v4, 0x24

    const/16 v5, 0x8

    invoke-static {p0, v3, v2, v4, v5}, Lcom/google/android/inputmethod/pinyin/ClipboardPanelCompat;->iconButton(Landroid/content/Context;Ljava/lang/String;III)Landroid/widget/ImageButton;

    move-result-object v2

    .line 861
    new-instance v3, Lcom/google/android/inputmethod/pinyin/ClipboardPanelCompat$17;

    invoke-direct {v3, p2}, Lcom/google/android/inputmethod/pinyin/ClipboardPanelCompat$17;-><init>(Lcom/google/android/inputmethod/pinyin/ClipboardHistoryCompat$Entry;)V

    invoke-virtual {v2, v3}, Landroid/widget/ImageButton;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    .line 868
    new-instance v3, Landroid/widget/LinearLayout$LayoutParams;

    const/high16 v6, 0x42100000    # 36.0f

    invoke-static {p0, v6}, Lcom/google/android/inputmethod/pinyin/ClipboardPanelCompat;->dp(Landroid/content/Context;F)I

    move-result v7

    invoke-static {p0, v6}, Lcom/google/android/inputmethod/pinyin/ClipboardPanelCompat;->dp(Landroid/content/Context;F)I

    move-result v8

    invoke-direct {v3, v7, v8}, Landroid/widget/LinearLayout$LayoutParams;-><init>(II)V

    invoke-virtual {v0, v2, v3}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    .line 870
    nop

    .line 871
    invoke-static {p0}, Lcom/google/android/inputmethod/pinyin/ClipboardPanelCompat;->textColor(Landroid/content/Context;)I

    move-result v2

    .line 870
    const-string v3, "ic_clipboard_panel_trash"

    invoke-static {p0, v3, v2, v4, v5}, Lcom/google/android/inputmethod/pinyin/ClipboardPanelCompat;->iconButton(Landroid/content/Context;Ljava/lang/String;III)Landroid/widget/ImageButton;

    move-result-object v2

    .line 872
    new-instance v3, Lcom/google/android/inputmethod/pinyin/ClipboardPanelCompat$18;

    invoke-direct {v3, p2}, Lcom/google/android/inputmethod/pinyin/ClipboardPanelCompat$18;-><init>(Lcom/google/android/inputmethod/pinyin/ClipboardHistoryCompat$Entry;)V

    invoke-virtual {v2, v3}, Landroid/widget/ImageButton;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    .line 879
    new-instance p2, Landroid/widget/LinearLayout$LayoutParams;

    invoke-static {p0, v6}, Lcom/google/android/inputmethod/pinyin/ClipboardPanelCompat;->dp(Landroid/content/Context;F)I

    move-result v3

    invoke-static {p0, v6}, Lcom/google/android/inputmethod/pinyin/ClipboardPanelCompat;->dp(Landroid/content/Context;F)I

    move-result v7

    invoke-direct {p2, v3, v7}, Landroid/widget/LinearLayout$LayoutParams;-><init>(II)V

    invoke-virtual {v0, v2, p2}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    .line 881
    nop

    .line 882
    invoke-static {p0}, Lcom/google/android/inputmethod/pinyin/ClipboardPanelCompat;->textColor(Landroid/content/Context;)I

    move-result p2

    .line 881
    const-string v2, "ic_clipboard_panel_close"

    invoke-static {p0, v2, p2, v4, v5}, Lcom/google/android/inputmethod/pinyin/ClipboardPanelCompat;->iconButton(Landroid/content/Context;Ljava/lang/String;III)Landroid/widget/ImageButton;

    move-result-object p2

    .line 883
    new-instance v2, Lcom/google/android/inputmethod/pinyin/ClipboardPanelCompat$19;

    invoke-direct {v2}, Lcom/google/android/inputmethod/pinyin/ClipboardPanelCompat$19;-><init>()V

    invoke-virtual {p2, v2}, Landroid/widget/ImageButton;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    .line 889
    new-instance v2, Landroid/widget/LinearLayout$LayoutParams;

    invoke-static {p0, v6}, Lcom/google/android/inputmethod/pinyin/ClipboardPanelCompat;->dp(Landroid/content/Context;F)I

    move-result v3

    invoke-static {p0, v6}, Lcom/google/android/inputmethod/pinyin/ClipboardPanelCompat;->dp(Landroid/content/Context;F)I

    move-result v4

    invoke-direct {v2, v3, v4}, Landroid/widget/LinearLayout$LayoutParams;-><init>(II)V

    invoke-virtual {v0, p2, v2}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    .line 891
    const/4 p2, 0x2

    new-array v2, p2, [I

    .line 892
    new-array p2, p2, [I

    .line 893
    sget-object v3, Lcom/google/android/inputmethod/pinyin/ClipboardPanelCompat;->overlay:Landroid/widget/FrameLayout;

    invoke-virtual {v3, v2}, Landroid/widget/FrameLayout;->getLocationInWindow([I)V

    .line 894
    invoke-virtual {p1, p2}, Landroid/view/View;->getLocationInWindow([I)V

    .line 895
    invoke-static {v1, v1}, Landroid/view/View$MeasureSpec;->makeMeasureSpec(II)I

    move-result v3

    .line 896
    invoke-static {v1, v1}, Landroid/view/View$MeasureSpec;->makeMeasureSpec(II)I

    move-result v4

    .line 895
    invoke-virtual {v0, v3, v4}, Landroid/widget/LinearLayout;->measure(II)V

    .line 897
    sget-object v3, Lcom/google/android/inputmethod/pinyin/ClipboardPanelCompat;->overlay:Landroid/widget/FrameLayout;

    invoke-static {v3}, Lcom/google/android/inputmethod/pinyin/ClipboardDismissAlign;->accumulatedScaleX(Landroid/view/View;)F

    move-result v3

    .line 898
    sget-object v4, Lcom/google/android/inputmethod/pinyin/ClipboardPanelCompat;->overlay:Landroid/widget/FrameLayout;

    invoke-static {v4}, Lcom/google/android/inputmethod/pinyin/ClipboardDismissAlign;->accumulatedScaleY(Landroid/view/View;)F

    move-result v4

    .line 899
    aget v5, p2, v1

    aget v1, v2, v1

    sub-int/2addr v5, v1

    int-to-float v1, v5

    div-float/2addr v1, v3

    invoke-static {v1}, Ljava/lang/Math;->round(F)I

    move-result v1

    .line 900
    const/4 v3, 0x1

    aget p2, p2, v3

    aget v2, v2, v3

    sub-int/2addr p2, v2

    int-to-float p2, p2

    div-float/2addr p2, v4

    invoke-static {p2}, Ljava/lang/Math;->round(F)I

    move-result p2

    .line 901
    invoke-virtual {v0}, Landroid/widget/LinearLayout;->getMeasuredWidth()I

    move-result v2

    .line 902
    invoke-virtual {v0}, Landroid/widget/LinearLayout;->getMeasuredHeight()I

    move-result v3

    .line 903
    const/high16 v4, 0x40c00000    # 6.0f

    invoke-static {p0, v4}, Lcom/google/android/inputmethod/pinyin/ClipboardPanelCompat;->dp(Landroid/content/Context;F)I

    move-result v4

    .line 904
    const/high16 v5, 0x41000000    # 8.0f

    invoke-static {p0, v5}, Lcom/google/android/inputmethod/pinyin/ClipboardPanelCompat;->dp(Landroid/content/Context;F)I

    move-result p0

    .line 905
    nop

    .line 906
    invoke-virtual {p1}, Landroid/view/View;->getHeight()I

    move-result p1

    add-int/2addr p1, p2

    add-int/2addr p1, v4

    .line 907
    sget-object v5, Lcom/google/android/inputmethod/pinyin/ClipboardPanelCompat;->overlay:Landroid/widget/FrameLayout;

    invoke-virtual {v5}, Landroid/widget/FrameLayout;->getWidth()I

    move-result v5

    sub-int/2addr v5, v2

    sub-int/2addr v5, p0

    invoke-static {p0, v5}, Ljava/lang/Math;->max(II)I

    move-result v2

    .line 908
    if-le v1, v2, :cond_1

    move v1, v2

    .line 909
    :cond_1
    if-ge v1, p0, :cond_2

    move v1, p0

    .line 910
    :cond_2
    sget-object v2, Lcom/google/android/inputmethod/pinyin/ClipboardPanelCompat;->overlay:Landroid/widget/FrameLayout;

    invoke-virtual {v2}, Landroid/widget/FrameLayout;->getHeight()I

    move-result v2

    .line 911
    if-lez v2, :cond_3

    add-int v5, p1, v3

    add-int/2addr v5, p0

    if-le v5, v2, :cond_3

    .line 912
    sub-int/2addr p2, v4

    sub-int/2addr p2, v3

    invoke-static {p0, p2}, Ljava/lang/Math;->max(II)I

    move-result p1

    .line 914
    :cond_3
    new-instance p0, Landroid/widget/FrameLayout$LayoutParams;

    const/4 p2, -0x2

    invoke-direct {p0, p2, p2}, Landroid/widget/FrameLayout$LayoutParams;-><init>(II)V

    .line 916
    iput v1, p0, Landroid/widget/FrameLayout$LayoutParams;->leftMargin:I

    .line 917
    iput p1, p0, Landroid/widget/FrameLayout$LayoutParams;->topMargin:I

    .line 918
    sget-object p1, Lcom/google/android/inputmethod/pinyin/ClipboardPanelCompat;->overlay:Landroid/widget/FrameLayout;

    invoke-virtual {p1, v0, p0}, Landroid/widget/FrameLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    .line 919
    return-void

    .line 848
    :cond_4
    :goto_0
    return-void
.end method

.method private static spacer(Landroid/content/Context;)Landroid/view/View;
    .locals 1

    .line 563
    new-instance v0, Landroid/view/View;

    invoke-direct {v0, p0}, Landroid/view/View;-><init>(Landroid/content/Context;)V

    return-object v0
.end method

.method private static textColor(Landroid/content/Context;)I
    .locals 2

    .line 1042
    sget-object v0, Lcom/google/android/inputmethod/pinyin/ClipboardPanelCompat;->colorContext:Landroid/content/Context;

    if-ne p0, v0, :cond_0

    sget v0, Lcom/google/android/inputmethod/pinyin/ClipboardPanelCompat;->cachedTextColor:I

    if-eqz v0, :cond_0

    sget p0, Lcom/google/android/inputmethod/pinyin/ClipboardPanelCompat;->cachedTextColor:I

    return p0

    .line 1043
    :cond_0
    invoke-static {p0}, Lcom/google/android/inputmethod/pinyin/ClipboardPanelCompat;->candidateTextColor(Landroid/content/Context;)Ljava/lang/Integer;

    move-result-object v0

    .line 1045
    if-eqz v0, :cond_1

    .line 1046
    invoke-virtual {v0}, Ljava/lang/Integer;->intValue()I

    move-result v0

    goto :goto_1

    .line 1048
    :cond_1
    invoke-virtual {p0}, Landroid/content/Context;->getResources()Landroid/content/res/Resources;

    move-result-object v0

    invoke-virtual {v0}, Landroid/content/res/Resources;->getConfiguration()Landroid/content/res/Configuration;

    move-result-object v0

    iget v0, v0, Landroid/content/res/Configuration;->uiMode:I

    and-int/lit8 v0, v0, 0x30

    const/16 v1, 0x20

    if-ne v0, v1, :cond_2

    const/4 v0, 0x1

    goto :goto_0

    :cond_2
    const/4 v0, 0x0

    .line 1051
    :goto_0
    if-eqz v0, :cond_3

    const v0, -0x121213

    goto :goto_1

    :cond_3
    const v0, -0xe0e0e1

    .line 1053
    :goto_1
    sput-object p0, Lcom/google/android/inputmethod/pinyin/ClipboardPanelCompat;->colorContext:Landroid/content/Context;

    .line 1054
    sput v0, Lcom/google/android/inputmethod/pinyin/ClipboardPanelCompat;->cachedTextColor:I

    .line 1055
    return v0
.end method

.method private static themeDrawable(Landroid/content/Context;Ljava/lang/String;)Landroid/graphics/drawable/Drawable;
    .locals 4

    .line 1127
    invoke-virtual {p0}, Landroid/content/Context;->getResources()Landroid/content/res/Resources;

    move-result-object v0

    const-string v1, "attr"

    invoke-virtual {p0}, Landroid/content/Context;->getPackageName()Ljava/lang/String;

    move-result-object v2

    invoke-virtual {v0, p1, v1, v2}, Landroid/content/res/Resources;->getIdentifier(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)I

    move-result p1

    .line 1128
    const/4 v0, 0x0

    if-nez p1, :cond_0

    return-object v0

    .line 1129
    :cond_0
    new-instance v1, Landroid/util/TypedValue;

    invoke-direct {v1}, Landroid/util/TypedValue;-><init>()V

    .line 1130
    invoke-virtual {p0}, Landroid/content/Context;->getTheme()Landroid/content/res/Resources$Theme;

    move-result-object v2

    const/4 v3, 0x1

    invoke-virtual {v2, p1, v1, v3}, Landroid/content/res/Resources$Theme;->resolveAttribute(ILandroid/util/TypedValue;Z)Z

    move-result p1

    if-nez p1, :cond_1

    return-object v0

    .line 1131
    :cond_1
    iget p1, v1, Landroid/util/TypedValue;->resourceId:I

    if-eqz p1, :cond_2

    .line 1133
    :try_start_0
    invoke-virtual {p0}, Landroid/content/Context;->getResources()Landroid/content/res/Resources;

    move-result-object p1

    iget v1, v1, Landroid/util/TypedValue;->resourceId:I

    invoke-virtual {p0}, Landroid/content/Context;->getTheme()Landroid/content/res/Resources$Theme;

    move-result-object p0

    invoke-virtual {p1, v1, p0}, Landroid/content/res/Resources;->getDrawable(ILandroid/content/res/Resources$Theme;)Landroid/graphics/drawable/Drawable;

    move-result-object p0
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    return-object p0

    .line 1134
    :catchall_0
    move-exception p0

    .line 1135
    return-object v0

    .line 1138
    :cond_2
    return-object v0
.end method

.method private static themedContext(Landroid/content/Context;)Landroid/content/Context;
    .locals 3

    .line 328
    instance-of v0, p0, Lcom/google/android/inputmethod/pinyin/PinyinIME;

    if-eqz v0, :cond_0

    .line 329
    move-object v0, p0

    check-cast v0, Lcom/google/android/inputmethod/pinyin/PinyinIME;

    invoke-virtual {v0}, Lcom/google/android/inputmethod/pinyin/PinyinIME;->a()Lcom/google/android/apps/inputmethod/libs/framework/keyboard/IKeyboardTheme;

    move-result-object v0

    .line 330
    if-eqz v0, :cond_0

    .line 331
    new-instance v1, Landroid/view/ContextThemeWrapper;

    const/4 v2, 0x0

    invoke-direct {v1, p0, v2}, Landroid/view/ContextThemeWrapper;-><init>(Landroid/content/Context;I)V

    .line 332
    invoke-virtual {v1}, Landroid/view/ContextThemeWrapper;->getTheme()Landroid/content/res/Resources$Theme;

    move-result-object v2

    invoke-virtual {p0}, Landroid/content/Context;->getTheme()Landroid/content/res/Resources$Theme;

    move-result-object p0

    invoke-virtual {v2, p0}, Landroid/content/res/Resources$Theme;->setTo(Landroid/content/res/Resources$Theme;)V

    .line 333
    invoke-interface {v0, v1}, Lcom/google/android/apps/inputmethod/libs/framework/keyboard/IKeyboardTheme;->applyToContext(Landroid/content/Context;)V

    .line 334
    return-object v1

    .line 337
    :cond_0
    return-object p0
.end method

.method public static toggle()Z
    .locals 1

    .line 108
    invoke-static {}, Lcom/google/android/inputmethod/pinyin/ClipboardPanelCompat;->isShowing()Z

    move-result v0

    if-eqz v0, :cond_0

    .line 109
    invoke-static {}, Lcom/google/android/inputmethod/pinyin/ClipboardPanelCompat;->hide()Z

    .line 110
    const/4 v0, 0x1

    return v0

    .line 112
    :cond_0
    invoke-static {}, Lcom/google/android/inputmethod/pinyin/ClipboardPanelCompat;->show()Z

    move-result v0

    return v0
.end method

.method private static withAlpha(IF)I
    .locals 1

    .line 1095
    const/high16 v0, 0x437f0000    # 255.0f

    mul-float p1, p1, v0

    invoke-static {p1}, Ljava/lang/Math;->round(F)I

    move-result p1

    const/16 v0, 0xff

    invoke-static {v0, p1}, Ljava/lang/Math;->min(II)I

    move-result p1

    const/4 v0, 0x0

    invoke-static {v0, p1}, Ljava/lang/Math;->max(II)I

    move-result p1

    .line 1096
    shl-int/lit8 p1, p1, 0x18

    const v0, 0xffffff

    and-int/2addr p0, v0

    or-int/2addr p0, p1

    return p0
.end method
