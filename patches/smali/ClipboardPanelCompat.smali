.class public final Lcom/google/android/inputmethod/pinyin/ClipboardPanelCompat;
.super Ljava/lang/Object;
.source "ClipboardPanelCompat.java"


# annotations
.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Lcom/google/android/inputmethod/pinyin/ClipboardPanelCompat$FeedbackClickListener;,
        Lcom/google/android/inputmethod/pinyin/ClipboardPanelCompat$FeedbackLongClickListener;
    }
.end annotation


# static fields
.field private static final HEADER_TRAILING_SPACING_DP:I = 0x38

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

.field private static serviceRef:Ljava/lang/ref/WeakReference;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/lang/ref/WeakReference<",
            "Landroid/inputmethodservice/InputMethodService;",
            ">;"
        }
    .end annotation
.end field

.field private static surfaceColor:I

.field private static trackedArea:Landroid/view/View;

.field private static triggerInstalled:Z


# direct methods
.method static constructor <clinit>()V
    .locals 1

    .line 74
    new-instance v0, Ljava/util/HashSet;

    invoke-direct {v0}, Ljava/util/HashSet;-><init>()V

    sput-object v0, Lcom/google/android/inputmethod/pinyin/ClipboardPanelCompat;->selected:Ljava/util/Set;

    .line 75
    new-instance v0, Ljava/util/HashSet;

    invoke-direct {v0}, Ljava/util/HashSet;-><init>()V

    sput-object v0, Lcom/google/android/inputmethod/pinyin/ClipboardPanelCompat;->revealed:Ljava/util/Set;

    .line 78
    const v0, -0xe0e0e1

    sput v0, Lcom/google/android/inputmethod/pinyin/ClipboardPanelCompat;->surfaceColor:I

    return-void
.end method

.method private constructor <init>()V
    .locals 0

    .line 88
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 89
    return-void
.end method

.method static synthetic access$000()V
    .locals 0

    .line 58
    invoke-static {}, Lcom/google/android/inputmethod/pinyin/ClipboardPanelCompat;->applyContentBounds()V

    return-void
.end method

.method static synthetic access$100()Landroid/widget/ScrollView;
    .locals 1

    .line 58
    sget-object v0, Lcom/google/android/inputmethod/pinyin/ClipboardPanelCompat;->listScroll:Landroid/widget/ScrollView;

    return-object v0
.end method

.method static synthetic access$1100(Landroid/view/View;)V
    .locals 0

    .line 58
    invoke-static {p0}, Lcom/google/android/inputmethod/pinyin/ClipboardPanelCompat;->playKeyFeedback(Landroid/view/View;)V

    return-void
.end method

.method static synthetic access$1200()Landroid/widget/FrameLayout;
    .locals 1

    .line 58
    sget-object v0, Lcom/google/android/inputmethod/pinyin/ClipboardPanelCompat;->header:Landroid/widget/FrameLayout;

    return-object v0
.end method

.method static synthetic access$1300(Landroid/view/View;)Landroid/view/View;
    .locals 0

    .line 58
    invoke-static {p0}, Lcom/google/android/inputmethod/pinyin/ClipboardPanelCompat;->findRightColumnReference(Landroid/view/View;)Landroid/view/View;

    move-result-object p0

    return-object p0
.end method

.method static synthetic access$1400(Landroid/content/Context;F)I
    .locals 0

    .line 58
    invoke-static {p0, p1}, Lcom/google/android/inputmethod/pinyin/ClipboardPanelCompat;->dp(Landroid/content/Context;F)I

    move-result p0

    return p0
.end method

.method static synthetic access$1502(Z)Z
    .locals 0

    .line 58
    sput-boolean p0, Lcom/google/android/inputmethod/pinyin/ClipboardPanelCompat;->confirmingClear:Z

    return p0
.end method

.method static synthetic access$1600()Ljava/util/Set;
    .locals 1

    .line 58
    sget-object v0, Lcom/google/android/inputmethod/pinyin/ClipboardPanelCompat;->revealed:Ljava/util/Set;

    return-object v0
.end method

.method static synthetic access$1700(Lcom/google/android/inputmethod/pinyin/ClipboardHistoryCompat$Entry;)V
    .locals 0

    .line 58
    invoke-static {p0}, Lcom/google/android/inputmethod/pinyin/ClipboardPanelCompat;->commit(Lcom/google/android/inputmethod/pinyin/ClipboardHistoryCompat$Entry;)V

    return-void
.end method

.method static synthetic access$200(Landroid/content/Context;Landroid/view/View;Lcom/google/android/inputmethod/pinyin/ClipboardHistoryCompat$Entry;)V
    .locals 0

    .line 58
    invoke-static {p0, p1, p2}, Lcom/google/android/inputmethod/pinyin/ClipboardPanelCompat;->showMenu(Landroid/content/Context;Landroid/view/View;Lcom/google/android/inputmethod/pinyin/ClipboardHistoryCompat$Entry;)V

    return-void
.end method

.method static synthetic access$300(Landroid/content/Context;)V
    .locals 0

    .line 58
    invoke-static {p0}, Lcom/google/android/inputmethod/pinyin/ClipboardPanelCompat;->exitDeleteMode(Landroid/content/Context;)V

    return-void
.end method

.method static synthetic access$400(Landroid/content/Context;)V
    .locals 0

    .line 58
    invoke-static {p0}, Lcom/google/android/inputmethod/pinyin/ClipboardPanelCompat;->showClearConfirm(Landroid/content/Context;)V

    return-void
.end method

.method static synthetic access$500()Ljava/util/Set;
    .locals 1

    .line 58
    sget-object v0, Lcom/google/android/inputmethod/pinyin/ClipboardPanelCompat;->selected:Ljava/util/Set;

    return-object v0
.end method

.method static synthetic access$600()Z
    .locals 1

    .line 58
    sget-boolean v0, Lcom/google/android/inputmethod/pinyin/ClipboardPanelCompat;->deleteMode:Z

    return v0
.end method

.method static synthetic access$602(Z)Z
    .locals 0

    .line 58
    sput-boolean p0, Lcom/google/android/inputmethod/pinyin/ClipboardPanelCompat;->deleteMode:Z

    return p0
.end method

.method static synthetic access$700(Landroid/content/Context;)V
    .locals 0

    .line 58
    invoke-static {p0}, Lcom/google/android/inputmethod/pinyin/ClipboardPanelCompat;->refresh(Landroid/content/Context;)V

    return-void
.end method

.method static synthetic access$800()J
    .locals 2

    .line 58
    sget-wide v0, Lcom/google/android/inputmethod/pinyin/ClipboardPanelCompat;->menuEntryId:J

    return-wide v0
.end method

.method static synthetic access$802(J)J
    .locals 0

    .line 58
    sput-wide p0, Lcom/google/android/inputmethod/pinyin/ClipboardPanelCompat;->menuEntryId:J

    return-wide p0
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

    .line 879
    invoke-interface {p2}, Ljava/util/List;->isEmpty()Z

    move-result v0

    if-eqz v0, :cond_0

    return-void

    .line 880
    :cond_0
    new-instance v0, Landroid/widget/TextView;

    invoke-direct {v0, p0}, Landroid/widget/TextView;-><init>(Landroid/content/Context;)V

    .line 881
    invoke-virtual {v0, p1}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    .line 882
    const/high16 p1, 0x41400000    # 12.0f

    const/4 v1, 0x2

    invoke-virtual {v0, v1, p1}, Landroid/widget/TextView;->setTextSize(IF)V

    .line 883
    const-string p1, "sans-serif-medium"

    const/4 v2, 0x0

    invoke-static {p1, v2}, Landroid/graphics/Typeface;->create(Ljava/lang/String;I)Landroid/graphics/Typeface;

    move-result-object p1

    invoke-virtual {v0, p1}, Landroid/widget/TextView;->setTypeface(Landroid/graphics/Typeface;)V

    .line 884
    const p1, 0x3ca3d70a    # 0.02f

    invoke-virtual {v0, p1}, Landroid/widget/TextView;->setLetterSpacing(F)V

    .line 885
    invoke-static {p0}, Lcom/google/android/inputmethod/pinyin/ClipboardPanelCompat;->secondaryColor(Landroid/content/Context;)I

    move-result p1

    invoke-virtual {v0, p1}, Landroid/widget/TextView;->setTextColor(I)V

    .line 886
    new-instance p1, Landroid/widget/LinearLayout$LayoutParams;

    const/4 v3, -0x1

    const/4 v4, -0x2

    invoke-direct {p1, v3, v4}, Landroid/widget/LinearLayout$LayoutParams;-><init>(II)V

    .line 888
    const/high16 v5, 0x41000000    # 8.0f

    if-eqz p3, :cond_1

    const/4 p3, 0x0

    goto :goto_0

    :cond_1
    invoke-static {p0, v5}, Lcom/google/android/inputmethod/pinyin/ClipboardPanelCompat;->dp(Landroid/content/Context;F)I

    move-result p3

    :goto_0
    iput p3, p1, Landroid/widget/LinearLayout$LayoutParams;->topMargin:I

    .line 889
    const/high16 p3, 0x40c00000    # 6.0f

    invoke-static {p0, p3}, Lcom/google/android/inputmethod/pinyin/ClipboardPanelCompat;->dp(Landroid/content/Context;F)I

    move-result p3

    iput p3, p1, Landroid/widget/LinearLayout$LayoutParams;->bottomMargin:I

    .line 890
    sget-object p3, Lcom/google/android/inputmethod/pinyin/ClipboardPanelCompat;->listContainer:Landroid/widget/LinearLayout;

    invoke-virtual {p3, v0, p1}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    .line 892
    invoke-static {p0, v5}, Lcom/google/android/inputmethod/pinyin/ClipboardPanelCompat;->dp(Landroid/content/Context;F)I

    move-result p1

    .line 893
    sget p3, Lcom/google/android/inputmethod/pinyin/ClipboardPanelCompat;->panelWidth:I

    const/high16 v0, 0x42000000    # 32.0f

    invoke-static {p0, v0}, Lcom/google/android/inputmethod/pinyin/ClipboardPanelCompat;->dp(Landroid/content/Context;F)I

    move-result v0

    sub-int/2addr p3, v0

    sub-int/2addr p3, p1

    div-int/2addr p3, v1

    .line 894
    const/4 v0, 0x0

    :goto_1
    invoke-interface {p2}, Ljava/util/List;->size()I

    move-result v1

    if-ge v0, v1, :cond_4

    .line 895
    new-instance v1, Landroid/widget/LinearLayout;

    invoke-direct {v1, p0}, Landroid/widget/LinearLayout;-><init>(Landroid/content/Context;)V

    .line 896
    invoke-virtual {v1, v2}, Landroid/widget/LinearLayout;->setOrientation(I)V

    .line 897
    invoke-interface {p2, v0}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object v5

    check-cast v5, Lcom/google/android/inputmethod/pinyin/ClipboardHistoryCompat$Entry;

    invoke-static {p0, v5}, Lcom/google/android/inputmethod/pinyin/ClipboardPanelCompat;->buildCard(Landroid/content/Context;Lcom/google/android/inputmethod/pinyin/ClipboardHistoryCompat$Entry;)Landroid/view/View;

    move-result-object v5

    .line 898
    new-instance v6, Landroid/widget/LinearLayout$LayoutParams;

    const/high16 v7, 0x3f800000    # 1.0f

    invoke-direct {v6, v2, v4, v7}, Landroid/widget/LinearLayout$LayoutParams;-><init>(IIF)V

    invoke-virtual {v1, v5, v6}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    .line 900
    nop

    .line 901
    add-int/lit8 v6, v0, 0x1

    invoke-interface {p2}, Ljava/util/List;->size()I

    move-result v8

    if-ge v6, v8, :cond_2

    .line 902
    invoke-interface {p2, v6}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object v6

    check-cast v6, Lcom/google/android/inputmethod/pinyin/ClipboardHistoryCompat$Entry;

    invoke-static {p0, v6}, Lcom/google/android/inputmethod/pinyin/ClipboardPanelCompat;->buildCard(Landroid/content/Context;Lcom/google/android/inputmethod/pinyin/ClipboardHistoryCompat$Entry;)Landroid/view/View;

    move-result-object v6

    goto :goto_2

    .line 901
    :cond_2
    const/4 v6, 0x0

    .line 904
    :goto_2
    new-instance v8, Landroid/view/View;

    invoke-direct {v8, p0}, Landroid/view/View;-><init>(Landroid/content/Context;)V

    .line 905
    new-instance v9, Landroid/widget/LinearLayout$LayoutParams;

    invoke-direct {v9, p1, v3}, Landroid/widget/LinearLayout$LayoutParams;-><init>(II)V

    invoke-virtual {v1, v8, v9}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    .line 907
    if-eqz v6, :cond_3

    .line 908
    new-instance v8, Landroid/widget/LinearLayout$LayoutParams;

    invoke-direct {v8, v2, v4, v7}, Landroid/widget/LinearLayout$LayoutParams;-><init>(IIF)V

    invoke-virtual {v1, v6, v8}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    .line 910
    invoke-static {v5, v6, p3}, Lcom/google/android/inputmethod/pinyin/ClipboardPanelCompat;->equalizeRow(Landroid/view/View;Landroid/view/View;I)V

    goto :goto_3

    .line 912
    :cond_3
    new-instance v5, Landroid/view/View;

    invoke-direct {v5, p0}, Landroid/view/View;-><init>(Landroid/content/Context;)V

    new-instance v6, Landroid/widget/LinearLayout$LayoutParams;

    invoke-direct {v6, v2, v2, v7}, Landroid/widget/LinearLayout$LayoutParams;-><init>(IIF)V

    invoke-virtual {v1, v5, v6}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    .line 914
    :goto_3
    new-instance v5, Landroid/widget/LinearLayout$LayoutParams;

    invoke-direct {v5, v3, v4}, Landroid/widget/LinearLayout$LayoutParams;-><init>(II)V

    .line 916
    iput p1, v5, Landroid/widget/LinearLayout$LayoutParams;->bottomMargin:I

    .line 917
    sget-object v6, Lcom/google/android/inputmethod/pinyin/ClipboardPanelCompat;->listContainer:Landroid/widget/LinearLayout;

    invoke-virtual {v6, v1, v5}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    .line 894
    add-int/lit8 v0, v0, 0x2

    goto :goto_1

    .line 919
    :cond_4
    return-void
.end method

.method private static alignHeaderTrailing(Landroid/view/View;Landroid/view/View;)V
    .locals 8

    .line 711
    sget-object v1, Lcom/google/android/inputmethod/pinyin/ClipboardPanelCompat;->header:Landroid/widget/FrameLayout;

    .line 712
    if-nez v1, :cond_0

    return-void

    .line 713
    :cond_0
    invoke-virtual {p0}, Landroid/view/View;->getContext()Landroid/content/Context;

    move-result-object v6

    .line 714
    nop

    .line 715
    invoke-virtual {p0}, Landroid/view/View;->getLayoutParams()Landroid/view/ViewGroup$LayoutParams;

    move-result-object v0

    move-object v3, v0

    check-cast v3, Landroid/widget/FrameLayout$LayoutParams;

    .line 717
    if-eqz p1, :cond_1

    invoke-virtual {p1}, Landroid/view/View;->getLayoutParams()Landroid/view/ViewGroup$LayoutParams;

    move-result-object v0

    check-cast v0, Landroid/widget/FrameLayout$LayoutParams;

    goto :goto_0

    :cond_1
    const/4 v0, 0x0

    :goto_0
    move-object v4, v0

    .line 719
    invoke-virtual {v1}, Landroid/widget/FrameLayout;->getViewTreeObserver()Landroid/view/ViewTreeObserver;

    move-result-object v7

    new-instance v0, Lcom/google/android/inputmethod/pinyin/ClipboardPanelCompat$10;

    move-object v2, p0

    move-object v5, p1

    invoke-direct/range {v0 .. v6}, Lcom/google/android/inputmethod/pinyin/ClipboardPanelCompat$10;-><init>(Landroid/widget/FrameLayout;Landroid/view/View;Landroid/widget/FrameLayout$LayoutParams;Landroid/widget/FrameLayout$LayoutParams;Landroid/view/View;Landroid/content/Context;)V

    invoke-virtual {v7, v0}, Landroid/view/ViewTreeObserver;->addOnPreDrawListener(Landroid/view/ViewTreeObserver$OnPreDrawListener;)V

    .line 738
    return-void
.end method

.method private static applyContentBounds()V
    .locals 10

    .line 310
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

    .line 311
    :cond_0
    sget-object v0, Lcom/google/android/inputmethod/pinyin/ClipboardPanelCompat;->host:Landroid/view/View;

    invoke-static {v0}, Lcom/google/android/inputmethod/pinyin/ClipboardPanelCompat;->findKeyboardHolder(Landroid/view/View;)Landroid/view/View;

    move-result-object v0

    .line 312
    const/4 v1, 0x1

    const/4 v2, 0x0

    if-eqz v0, :cond_1

    invoke-virtual {v0}, Landroid/view/View;->getVisibility()I

    move-result v3

    if-nez v3, :cond_1

    .line 313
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

    .line 314
    :goto_0
    if-eqz v3, :cond_2

    invoke-virtual {v0}, Landroid/view/View;->getLeft()I

    move-result v4

    goto :goto_1

    :cond_2
    const/4 v4, 0x0

    .line 315
    :goto_1
    if-eqz v3, :cond_3

    invoke-virtual {v0}, Landroid/view/View;->getTop()I

    move-result v5

    goto :goto_2

    :cond_3
    const/4 v5, 0x0

    .line 316
    :goto_2
    const/4 v6, -0x1

    if-eqz v3, :cond_4

    invoke-virtual {v0}, Landroid/view/View;->getWidth()I

    move-result v7

    goto :goto_3

    :cond_4
    const/4 v7, -0x1

    .line 317
    :goto_3
    if-eqz v3, :cond_5

    invoke-virtual {v0}, Landroid/view/View;->getHeight()I

    move-result v6

    .line 318
    :cond_5
    sget-object v8, Lcom/google/android/inputmethod/pinyin/ClipboardPanelCompat;->panel:Landroid/view/View;

    invoke-virtual {v8}, Landroid/view/View;->getLayoutParams()Landroid/view/ViewGroup$LayoutParams;

    move-result-object v8

    instance-of v8, v8, Landroid/widget/FrameLayout$LayoutParams;

    if-nez v8, :cond_6

    return-void

    .line 319
    :cond_6
    sget-object v8, Lcom/google/android/inputmethod/pinyin/ClipboardPanelCompat;->panel:Landroid/view/View;

    invoke-virtual {v8}, Landroid/view/View;->getLayoutParams()Landroid/view/ViewGroup$LayoutParams;

    move-result-object v8

    check-cast v8, Landroid/widget/FrameLayout$LayoutParams;

    .line 320
    if-eqz v3, :cond_7

    goto :goto_4

    :cond_7
    sget-object v0, Lcom/google/android/inputmethod/pinyin/ClipboardPanelCompat;->host:Landroid/view/View;

    :goto_4
    invoke-virtual {v0}, Landroid/view/View;->getWidth()I

    move-result v0

    .line 321
    if-lez v0, :cond_8

    sget v3, Lcom/google/android/inputmethod/pinyin/ClipboardPanelCompat;->panelWidth:I

    if-eq v0, v3, :cond_8

    const/4 v3, 0x1

    goto :goto_5

    :cond_8
    const/4 v3, 0x0

    .line 322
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

    .line 324
    :cond_a
    :goto_6
    if-nez v1, :cond_b

    if-nez v3, :cond_b

    return-void

    .line 325
    :cond_b
    if-eqz v1, :cond_c

    .line 326
    new-instance v1, Landroid/widget/FrameLayout$LayoutParams;

    invoke-direct {v1, v7, v6}, Landroid/widget/FrameLayout$LayoutParams;-><init>(II)V

    .line 327
    iput v4, v1, Landroid/widget/FrameLayout$LayoutParams;->leftMargin:I

    .line 328
    iput v5, v1, Landroid/widget/FrameLayout$LayoutParams;->topMargin:I

    .line 329
    sget-object v2, Lcom/google/android/inputmethod/pinyin/ClipboardPanelCompat;->panel:Landroid/view/View;

    invoke-virtual {v2, v1}, Landroid/view/View;->setLayoutParams(Landroid/view/ViewGroup$LayoutParams;)V

    .line 331
    :cond_c
    if-eqz v3, :cond_d

    .line 332
    sput v0, Lcom/google/android/inputmethod/pinyin/ClipboardPanelCompat;->panelWidth:I

    .line 333
    sget-object v0, Lcom/google/android/inputmethod/pinyin/ClipboardPanelCompat;->panel:Landroid/view/View;

    invoke-virtual {v0}, Landroid/view/View;->getContext()Landroid/content/Context;

    move-result-object v0

    invoke-static {v0}, Lcom/google/android/inputmethod/pinyin/ClipboardPanelCompat;->refresh(Landroid/content/Context;)V

    .line 335
    :cond_d
    return-void

    .line 310
    :cond_e
    :goto_7
    return-void
.end method

.method public static bind(Landroid/content/Context;)V
    .locals 2

    .line 93
    instance-of v0, p0, Landroid/inputmethodservice/InputMethodService;

    if-eqz v0, :cond_0

    .line 94
    new-instance v0, Ljava/lang/ref/WeakReference;

    move-object v1, p0

    check-cast v1, Landroid/inputmethodservice/InputMethodService;

    invoke-direct {v0, v1}, Ljava/lang/ref/WeakReference;-><init>(Ljava/lang/Object;)V

    sput-object v0, Lcom/google/android/inputmethod/pinyin/ClipboardPanelCompat;->serviceRef:Ljava/lang/ref/WeakReference;

    .line 96
    :cond_0
    invoke-static {p0}, Lcom/google/android/inputmethod/pinyin/ClipboardPanelCompat;->installDebugTrigger(Landroid/content/Context;)V

    .line 97
    return-void
.end method

.method private static bindClick(Landroid/view/View;Landroid/view/View$OnClickListener;)V
    .locals 2

    .line 538
    const/4 v0, 0x0

    invoke-virtual {p0, v0}, Landroid/view/View;->setSoundEffectsEnabled(Z)V

    .line 539
    invoke-virtual {p0, v0}, Landroid/view/View;->setHapticFeedbackEnabled(Z)V

    .line 540
    new-instance v0, Lcom/google/android/inputmethod/pinyin/ClipboardPanelCompat$FeedbackClickListener;

    const/4 v1, 0x0

    invoke-direct {v0, p1, v1}, Lcom/google/android/inputmethod/pinyin/ClipboardPanelCompat$FeedbackClickListener;-><init>(Landroid/view/View$OnClickListener;Lcom/google/android/inputmethod/pinyin/ClipboardPanelCompat$1;)V

    invoke-virtual {p0, v0}, Landroid/view/View;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    .line 541
    return-void
.end method

.method private static bindLongClick(Landroid/view/View;Landroid/view/View$OnLongClickListener;)V
    .locals 2

    .line 544
    const/4 v0, 0x0

    invoke-virtual {p0, v0}, Landroid/view/View;->setSoundEffectsEnabled(Z)V

    .line 545
    invoke-virtual {p0, v0}, Landroid/view/View;->setHapticFeedbackEnabled(Z)V

    .line 546
    new-instance v0, Lcom/google/android/inputmethod/pinyin/ClipboardPanelCompat$FeedbackLongClickListener;

    const/4 v1, 0x0

    invoke-direct {v0, p1, v1}, Lcom/google/android/inputmethod/pinyin/ClipboardPanelCompat$FeedbackLongClickListener;-><init>(Landroid/view/View$OnLongClickListener;Lcom/google/android/inputmethod/pinyin/ClipboardPanelCompat$1;)V

    invoke-virtual {p0, v0}, Landroid/view/View;->setOnLongClickListener(Landroid/view/View$OnLongClickListener;)V

    .line 547
    return-void
.end method

.method private static blend(IIF)I
    .locals 4

    .line 1325
    const/high16 v0, 0x3f800000    # 1.0f

    sub-float/2addr v0, p2

    .line 1326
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

    .line 1327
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

    .line 1328
    and-int/lit16 p0, p0, 0xff

    int-to-float p0, p0

    mul-float p0, p0, v0

    and-int/lit16 p1, p1, 0xff

    int-to-float p1, p1

    mul-float p1, p1, p2

    add-float/2addr p0, p1

    invoke-static {p0}, Ljava/lang/Math;->round(F)I

    move-result p0

    .line 1329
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

    .line 937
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

    .line 938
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

    .line 939
    :goto_2
    new-instance v4, Landroid/widget/FrameLayout;

    invoke-direct {v4, p0}, Landroid/widget/FrameLayout;-><init>(Landroid/content/Context;)V

    .line 940
    new-instance v5, Landroid/graphics/drawable/GradientDrawable;

    invoke-direct {v5}, Landroid/graphics/drawable/GradientDrawable;-><init>()V

    .line 941
    const/high16 v6, 0x41400000    # 12.0f

    invoke-static {p0, v6}, Lcom/google/android/inputmethod/pinyin/ClipboardPanelCompat;->dp(Landroid/content/Context;F)I

    move-result v7

    int-to-float v7, v7

    invoke-virtual {v5, v7}, Landroid/graphics/drawable/GradientDrawable;->setCornerRadius(F)V

    .line 942
    if-eqz v3, :cond_3

    invoke-static {p0}, Lcom/google/android/inputmethod/pinyin/ClipboardPanelCompat;->cardSelectedColor(Landroid/content/Context;)I

    move-result v7

    goto :goto_3

    :cond_3
    invoke-static {p0}, Lcom/google/android/inputmethod/pinyin/ClipboardPanelCompat;->cardColor(Landroid/content/Context;)I

    move-result v7

    :goto_3
    invoke-virtual {v5, v7}, Landroid/graphics/drawable/GradientDrawable;->setColor(I)V

    .line 943
    if-eqz v3, :cond_4

    const/high16 v3, 0x40000000    # 2.0f

    invoke-static {p0, v3}, Lcom/google/android/inputmethod/pinyin/ClipboardPanelCompat;->dp(Landroid/content/Context;F)I

    move-result v3

    invoke-static {p0}, Lcom/google/android/inputmethod/pinyin/ClipboardPanelCompat;->textColor(Landroid/content/Context;)I

    move-result v7

    invoke-virtual {v5, v3, v7}, Landroid/graphics/drawable/GradientDrawable;->setStroke(II)V

    .line 944
    :cond_4
    new-instance v3, Landroid/graphics/drawable/GradientDrawable;

    invoke-direct {v3}, Landroid/graphics/drawable/GradientDrawable;-><init>()V

    .line 945
    invoke-static {p0, v6}, Lcom/google/android/inputmethod/pinyin/ClipboardPanelCompat;->dp(Landroid/content/Context;F)I

    move-result v7

    int-to-float v7, v7

    invoke-virtual {v3, v7}, Landroid/graphics/drawable/GradientDrawable;->setCornerRadius(F)V

    .line 946
    const/4 v7, -0x1

    invoke-virtual {v3, v7}, Landroid/graphics/drawable/GradientDrawable;->setColor(I)V

    .line 947
    new-instance v8, Landroid/graphics/drawable/RippleDrawable;

    .line 948
    invoke-static {p0}, Lcom/google/android/inputmethod/pinyin/ClipboardPanelCompat;->textColor(Landroid/content/Context;)I

    move-result v9

    const v10, 0x3df5c28f    # 0.12f

    invoke-static {v9, v10}, Lcom/google/android/inputmethod/pinyin/ClipboardPanelCompat;->withAlpha(IF)I

    move-result v9

    invoke-static {v9}, Landroid/content/res/ColorStateList;->valueOf(I)Landroid/content/res/ColorStateList;

    move-result-object v9

    invoke-direct {v8, v9, v5, v3}, Landroid/graphics/drawable/RippleDrawable;-><init>(Landroid/content/res/ColorStateList;Landroid/graphics/drawable/Drawable;Landroid/graphics/drawable/Drawable;)V

    .line 947
    invoke-virtual {v4, v8}, Landroid/widget/FrameLayout;->setBackground(Landroid/graphics/drawable/Drawable;)V

    .line 950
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

    .line 951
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

    .line 952
    :goto_6
    if-eqz v3, :cond_8

    sget-boolean v8, Lcom/google/android/inputmethod/pinyin/ClipboardPanelCompat;->deleteMode:Z

    if-nez v8, :cond_8

    const/4 v8, 0x1

    goto :goto_7

    :cond_8
    const/4 v8, 0x0

    .line 953
    :goto_7
    new-instance v9, Landroid/widget/TextView;

    invoke-direct {v9, p0}, Landroid/widget/TextView;-><init>(Landroid/content/Context;)V

    .line 954
    if-eqz v3, :cond_9

    if-nez v5, :cond_9

    .line 955
    iget-object v10, p1, Lcom/google/android/inputmethod/pinyin/ClipboardHistoryCompat$Entry;->text:Ljava/lang/String;

    invoke-static {v10}, Lcom/google/android/inputmethod/pinyin/SensitiveClipboardCompat;->mask(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v10

    goto :goto_8

    :cond_9
    iget-object v10, p1, Lcom/google/android/inputmethod/pinyin/ClipboardHistoryCompat$Entry;->text:Ljava/lang/String;

    .line 954
    :goto_8
    invoke-virtual {v9, v10}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    .line 956
    const/4 v10, 0x2

    invoke-virtual {v9, v10}, Landroid/widget/TextView;->setMaxLines(I)V

    .line 957
    sget-object v11, Landroid/text/TextUtils$TruncateAt;->END:Landroid/text/TextUtils$TruncateAt;

    invoke-virtual {v9, v11}, Landroid/widget/TextView;->setEllipsize(Landroid/text/TextUtils$TruncateAt;)V

    .line 958
    const/high16 v11, 0x41600000    # 14.0f

    invoke-virtual {v9, v10, v11}, Landroid/widget/TextView;->setTextSize(IF)V

    .line 959
    invoke-static {p0}, Lcom/google/android/inputmethod/pinyin/ClipboardPanelCompat;->textColor(Landroid/content/Context;)I

    move-result v10

    invoke-virtual {v9, v10}, Landroid/widget/TextView;->setTextColor(I)V

    .line 960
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

    .line 961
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

    .line 962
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

    .line 963
    const/high16 v8, 0x42500000    # 52.0f

    invoke-static {p0, v8}, Lcom/google/android/inputmethod/pinyin/ClipboardPanelCompat;->dp(Landroid/content/Context;F)I

    move-result v8

    invoke-virtual {v9, v8}, Landroid/widget/TextView;->setMinHeight(I)V

    .line 964
    const/16 v8, 0x10

    invoke-virtual {v9, v8}, Landroid/widget/TextView;->setGravity(I)V

    .line 965
    new-instance v10, Landroid/widget/FrameLayout$LayoutParams;

    const/4 v12, -0x2

    invoke-direct {v10, v7, v12}, Landroid/widget/FrameLayout$LayoutParams;-><init>(II)V

    invoke-virtual {v4, v9, v10}, Landroid/widget/FrameLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    .line 967
    if-eqz v3, :cond_e

    if-nez v5, :cond_e

    .line 968
    const-string v7, "clipboard_panel_sensitive_content_desc"

    invoke-static {p0, v7}, Lcom/google/android/inputmethod/pinyin/ClipboardPanelCompat;->text(Landroid/content/Context;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v7

    invoke-virtual {v4, v7}, Landroid/widget/FrameLayout;->setContentDescription(Ljava/lang/CharSequence;)V

    .line 971
    :cond_e
    sget-boolean v7, Lcom/google/android/inputmethod/pinyin/ClipboardPanelCompat;->deleteMode:Z

    const v9, 0x800035

    const/high16 v10, 0x41000000    # 8.0f

    if-eqz v7, :cond_11

    .line 972
    new-instance v3, Landroid/widget/FrameLayout;

    invoke-direct {v3, p0}, Landroid/widget/FrameLayout;-><init>(Landroid/content/Context;)V

    .line 973
    new-instance v5, Landroid/graphics/drawable/GradientDrawable;

    invoke-direct {v5}, Landroid/graphics/drawable/GradientDrawable;-><init>()V

    .line 974
    invoke-virtual {v5, v1}, Landroid/graphics/drawable/GradientDrawable;->setShape(I)V

    .line 975
    if-eqz v0, :cond_f

    .line 976
    invoke-static {p0}, Lcom/google/android/inputmethod/pinyin/ClipboardPanelCompat;->textColor(Landroid/content/Context;)I

    move-result v1

    invoke-virtual {v5, v1}, Landroid/graphics/drawable/GradientDrawable;->setColor(I)V

    goto :goto_b

    .line 978
    :cond_f
    invoke-virtual {v5, v2}, Landroid/graphics/drawable/GradientDrawable;->setColor(I)V

    .line 979
    const/high16 v1, 0x3fc00000    # 1.5f

    invoke-static {p0, v1}, Lcom/google/android/inputmethod/pinyin/ClipboardPanelCompat;->dp(Landroid/content/Context;F)I

    move-result v1

    invoke-static {p0}, Lcom/google/android/inputmethod/pinyin/ClipboardPanelCompat;->secondaryColor(Landroid/content/Context;)I

    move-result v2

    invoke-virtual {v5, v1, v2}, Landroid/graphics/drawable/GradientDrawable;->setStroke(II)V

    .line 981
    :goto_b
    invoke-virtual {v3, v5}, Landroid/widget/FrameLayout;->setBackground(Landroid/graphics/drawable/Drawable;)V

    .line 982
    if-eqz v0, :cond_10

    .line 983
    const-string v0, "ic_clipboard_panel_check"

    sget v1, Lcom/google/android/inputmethod/pinyin/ClipboardPanelCompat;->surfaceColor:I

    invoke-static {p0, v0, v1}, Lcom/google/android/inputmethod/pinyin/ClipboardPanelCompat;->iconView(Landroid/content/Context;Ljava/lang/String;I)Landroid/widget/ImageView;

    move-result-object v0

    .line 984
    new-instance v1, Landroid/widget/FrameLayout$LayoutParams;

    .line 985
    invoke-static {p0, v6}, Lcom/google/android/inputmethod/pinyin/ClipboardPanelCompat;->dp(Landroid/content/Context;F)I

    move-result v2

    invoke-static {p0, v6}, Lcom/google/android/inputmethod/pinyin/ClipboardPanelCompat;->dp(Landroid/content/Context;F)I

    move-result v5

    const/16 v6, 0x11

    invoke-direct {v1, v2, v5, v6}, Landroid/widget/FrameLayout$LayoutParams;-><init>(III)V

    .line 986
    invoke-virtual {v3, v0, v1}, Landroid/widget/FrameLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    .line 988
    :cond_10
    new-instance v0, Landroid/widget/FrameLayout$LayoutParams;

    .line 989
    const/high16 v1, 0x41900000    # 18.0f

    invoke-static {p0, v1}, Lcom/google/android/inputmethod/pinyin/ClipboardPanelCompat;->dp(Landroid/content/Context;F)I

    move-result v2

    invoke-static {p0, v1}, Lcom/google/android/inputmethod/pinyin/ClipboardPanelCompat;->dp(Landroid/content/Context;F)I

    move-result v1

    invoke-direct {v0, v2, v1, v9}, Landroid/widget/FrameLayout$LayoutParams;-><init>(III)V

    .line 990
    invoke-static {p0, v10}, Lcom/google/android/inputmethod/pinyin/ClipboardPanelCompat;->dp(Landroid/content/Context;F)I

    move-result v1

    iput v1, v0, Landroid/widget/FrameLayout$LayoutParams;->topMargin:I

    .line 991
    invoke-static {p0, v10}, Lcom/google/android/inputmethod/pinyin/ClipboardPanelCompat;->dp(Landroid/content/Context;F)I

    move-result p0

    iput p0, v0, Landroid/widget/FrameLayout$LayoutParams;->rightMargin:I

    .line 992
    invoke-virtual {v4, v3, v0}, Landroid/widget/FrameLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    .line 993
    goto/16 :goto_f

    :cond_11
    const-string v0, "ic_clipboard_panel_pin"

    const/high16 v1, 0x41800000    # 16.0f

    if-eqz v3, :cond_15

    .line 994
    new-instance v3, Landroid/widget/LinearLayout;

    invoke-direct {v3, p0}, Landroid/widget/LinearLayout;-><init>(Landroid/content/Context;)V

    .line 995
    invoke-virtual {v3, v2}, Landroid/widget/LinearLayout;->setOrientation(I)V

    .line 996
    invoke-virtual {v3, v8}, Landroid/widget/LinearLayout;->setGravity(I)V

    .line 997
    iget-boolean v2, p1, Lcom/google/android/inputmethod/pinyin/ClipboardHistoryCompat$Entry;->pinned:Z

    const/high16 v6, 0x40800000    # 4.0f

    if-eqz v2, :cond_12

    .line 998
    invoke-static {p0}, Lcom/google/android/inputmethod/pinyin/ClipboardPanelCompat;->secondaryColor(Landroid/content/Context;)I

    move-result v2

    invoke-static {p0, v0, v2}, Lcom/google/android/inputmethod/pinyin/ClipboardPanelCompat;->iconView(Landroid/content/Context;Ljava/lang/String;I)Landroid/widget/ImageView;

    move-result-object v0

    .line 999
    new-instance v2, Landroid/widget/LinearLayout$LayoutParams;

    .line 1000
    invoke-static {p0, v1}, Lcom/google/android/inputmethod/pinyin/ClipboardPanelCompat;->dp(Landroid/content/Context;F)I

    move-result v7

    invoke-static {p0, v1}, Lcom/google/android/inputmethod/pinyin/ClipboardPanelCompat;->dp(Landroid/content/Context;F)I

    move-result v1

    invoke-direct {v2, v7, v1}, Landroid/widget/LinearLayout$LayoutParams;-><init>(II)V

    .line 1001
    invoke-static {p0, v6}, Lcom/google/android/inputmethod/pinyin/ClipboardPanelCompat;->dp(Landroid/content/Context;F)I

    move-result v1

    invoke-virtual {v2, v1}, Landroid/widget/LinearLayout$LayoutParams;->setMarginEnd(I)V

    .line 1002
    invoke-virtual {v3, v0, v2}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    .line 1004
    :cond_12
    nop

    .line 1005
    if-eqz v5, :cond_13

    const-string v0, "ic_clipboard_panel_eye_off"

    goto :goto_c

    :cond_13
    const-string v0, "ic_clipboard_panel_eye"

    .line 1006
    :goto_c
    invoke-static {p0}, Lcom/google/android/inputmethod/pinyin/ClipboardPanelCompat;->secondaryColor(Landroid/content/Context;)I

    move-result v1

    .line 1004
    const/16 v2, 0x8

    invoke-static {p0, v0, v1, v11, v2}, Lcom/google/android/inputmethod/pinyin/ClipboardPanelCompat;->iconButton(Landroid/content/Context;Ljava/lang/String;III)Landroid/widget/ImageButton;

    move-result-object v0

    .line 1007
    if-eqz v5, :cond_14

    .line 1008
    const-string v1, "clipboard_panel_hide_revealed"

    goto :goto_d

    :cond_14
    const-string v1, "clipboard_panel_show_revealed"

    .line 1007
    :goto_d
    invoke-static {p0, v1}, Lcom/google/android/inputmethod/pinyin/ClipboardPanelCompat;->text(Landroid/content/Context;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v0, v1}, Landroid/widget/ImageButton;->setContentDescription(Ljava/lang/CharSequence;)V

    .line 1009
    new-instance v1, Lcom/google/android/inputmethod/pinyin/ClipboardPanelCompat$14;

    invoke-direct {v1, p1}, Lcom/google/android/inputmethod/pinyin/ClipboardPanelCompat$14;-><init>(Lcom/google/android/inputmethod/pinyin/ClipboardHistoryCompat$Entry;)V

    invoke-static {v0, v1}, Lcom/google/android/inputmethod/pinyin/ClipboardPanelCompat;->bindClick(Landroid/view/View;Landroid/view/View$OnClickListener;)V

    .line 1015
    new-instance v1, Landroid/widget/LinearLayout$LayoutParams;

    const/high16 v2, 0x42100000    # 36.0f

    invoke-static {p0, v2}, Lcom/google/android/inputmethod/pinyin/ClipboardPanelCompat;->dp(Landroid/content/Context;F)I

    move-result v5

    invoke-static {p0, v2}, Lcom/google/android/inputmethod/pinyin/ClipboardPanelCompat;->dp(Landroid/content/Context;F)I

    move-result v2

    invoke-direct {v1, v5, v2}, Landroid/widget/LinearLayout$LayoutParams;-><init>(II)V

    invoke-virtual {v3, v0, v1}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    .line 1016
    new-instance v0, Landroid/widget/FrameLayout$LayoutParams;

    const v1, 0x800015

    invoke-direct {v0, v12, v12, v1}, Landroid/widget/FrameLayout$LayoutParams;-><init>(III)V

    .line 1019
    invoke-static {p0, v6}, Lcom/google/android/inputmethod/pinyin/ClipboardPanelCompat;->dp(Landroid/content/Context;F)I

    move-result p0

    iput p0, v0, Landroid/widget/FrameLayout$LayoutParams;->rightMargin:I

    .line 1020
    invoke-virtual {v4, v3, v0}, Landroid/widget/FrameLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    goto :goto_e

    .line 1021
    :cond_15
    iget-boolean v2, p1, Lcom/google/android/inputmethod/pinyin/ClipboardHistoryCompat$Entry;->pinned:Z

    if-eqz v2, :cond_16

    .line 1022
    invoke-static {p0}, Lcom/google/android/inputmethod/pinyin/ClipboardPanelCompat;->secondaryColor(Landroid/content/Context;)I

    move-result v2

    invoke-static {p0, v0, v2}, Lcom/google/android/inputmethod/pinyin/ClipboardPanelCompat;->iconView(Landroid/content/Context;Ljava/lang/String;I)Landroid/widget/ImageView;

    move-result-object v0

    .line 1023
    new-instance v2, Landroid/widget/FrameLayout$LayoutParams;

    .line 1024
    invoke-static {p0, v1}, Lcom/google/android/inputmethod/pinyin/ClipboardPanelCompat;->dp(Landroid/content/Context;F)I

    move-result v3

    invoke-static {p0, v1}, Lcom/google/android/inputmethod/pinyin/ClipboardPanelCompat;->dp(Landroid/content/Context;F)I

    move-result v1

    invoke-direct {v2, v3, v1, v9}, Landroid/widget/FrameLayout$LayoutParams;-><init>(III)V

    .line 1025
    invoke-static {p0, v10}, Lcom/google/android/inputmethod/pinyin/ClipboardPanelCompat;->dp(Landroid/content/Context;F)I

    move-result v1

    iput v1, v2, Landroid/widget/FrameLayout$LayoutParams;->topMargin:I

    .line 1026
    invoke-static {p0, v10}, Lcom/google/android/inputmethod/pinyin/ClipboardPanelCompat;->dp(Landroid/content/Context;F)I

    move-result p0

    iput p0, v2, Landroid/widget/FrameLayout$LayoutParams;->rightMargin:I

    .line 1027
    invoke-virtual {v4, v0, v2}, Landroid/widget/FrameLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    goto :goto_f

    .line 1021
    :cond_16
    :goto_e
    nop

    .line 1030
    :goto_f
    new-instance p0, Lcom/google/android/inputmethod/pinyin/ClipboardPanelCompat$15;

    invoke-direct {p0, p1}, Lcom/google/android/inputmethod/pinyin/ClipboardPanelCompat$15;-><init>(Lcom/google/android/inputmethod/pinyin/ClipboardHistoryCompat$Entry;)V

    invoke-static {v4, p0}, Lcom/google/android/inputmethod/pinyin/ClipboardPanelCompat;->bindClick(Landroid/view/View;Landroid/view/View$OnClickListener;)V

    .line 1045
    sget-boolean p0, Lcom/google/android/inputmethod/pinyin/ClipboardPanelCompat;->deleteMode:Z

    if-nez p0, :cond_17

    .line 1046
    new-instance p0, Lcom/google/android/inputmethod/pinyin/ClipboardPanelCompat$16;

    invoke-direct {p0, p1}, Lcom/google/android/inputmethod/pinyin/ClipboardPanelCompat$16;-><init>(Lcom/google/android/inputmethod/pinyin/ClipboardHistoryCompat$Entry;)V

    invoke-static {v4, p0}, Lcom/google/android/inputmethod/pinyin/ClipboardPanelCompat;->bindLongClick(Landroid/view/View;Landroid/view/View$OnLongClickListener;)V

    .line 1054
    :cond_17
    iget-wide v0, p1, Lcom/google/android/inputmethod/pinyin/ClipboardHistoryCompat$Entry;->id:J

    sget-wide v2, Lcom/google/android/inputmethod/pinyin/ClipboardPanelCompat;->menuEntryId:J

    cmp-long p0, v0, v2

    if-nez p0, :cond_18

    sget-boolean p0, Lcom/google/android/inputmethod/pinyin/ClipboardPanelCompat;->deleteMode:Z

    if-nez p0, :cond_18

    .line 1055
    sput-object v4, Lcom/google/android/inputmethod/pinyin/ClipboardPanelCompat;->pendingMenuAnchor:Landroid/view/View;

    .line 1056
    sput-object p1, Lcom/google/android/inputmethod/pinyin/ClipboardPanelCompat;->pendingMenuEntry:Lcom/google/android/inputmethod/pinyin/ClipboardHistoryCompat$Entry;

    .line 1058
    :cond_18
    return-object v4
.end method

.method private static buildEmpty(Landroid/content/Context;)Landroid/view/View;
    .locals 7

    .line 1210
    new-instance v0, Landroid/widget/LinearLayout;

    invoke-direct {v0, p0}, Landroid/widget/LinearLayout;-><init>(Landroid/content/Context;)V

    .line 1211
    const/4 v1, 0x1

    invoke-virtual {v0, v1}, Landroid/widget/LinearLayout;->setOrientation(I)V

    .line 1212
    const/16 v2, 0x11

    invoke-virtual {v0, v2}, Landroid/widget/LinearLayout;->setGravity(I)V

    .line 1214
    new-instance v3, Landroid/widget/FrameLayout;

    invoke-direct {v3, p0}, Landroid/widget/FrameLayout;-><init>(Landroid/content/Context;)V

    .line 1215
    new-instance v4, Landroid/graphics/drawable/GradientDrawable;

    invoke-direct {v4}, Landroid/graphics/drawable/GradientDrawable;-><init>()V

    .line 1216
    invoke-virtual {v4, v1}, Landroid/graphics/drawable/GradientDrawable;->setShape(I)V

    .line 1217
    invoke-static {p0}, Lcom/google/android/inputmethod/pinyin/ClipboardPanelCompat;->cardColor(Landroid/content/Context;)I

    move-result v1

    invoke-virtual {v4, v1}, Landroid/graphics/drawable/GradientDrawable;->setColor(I)V

    .line 1218
    invoke-virtual {v3, v4}, Landroid/widget/FrameLayout;->setBackground(Landroid/graphics/drawable/Drawable;)V

    .line 1219
    const-string v1, "ic_access_point_clipboard"

    invoke-static {p0}, Lcom/google/android/inputmethod/pinyin/ClipboardPanelCompat;->secondaryColor(Landroid/content/Context;)I

    move-result v4

    invoke-static {p0, v1, v4}, Lcom/google/android/inputmethod/pinyin/ClipboardPanelCompat;->iconView(Landroid/content/Context;Ljava/lang/String;I)Landroid/widget/ImageView;

    move-result-object v1

    .line 1220
    new-instance v4, Landroid/widget/FrameLayout$LayoutParams;

    .line 1221
    const/high16 v5, 0x41d00000    # 26.0f

    invoke-static {p0, v5}, Lcom/google/android/inputmethod/pinyin/ClipboardPanelCompat;->dp(Landroid/content/Context;F)I

    move-result v6

    invoke-static {p0, v5}, Lcom/google/android/inputmethod/pinyin/ClipboardPanelCompat;->dp(Landroid/content/Context;F)I

    move-result v5

    invoke-direct {v4, v6, v5, v2}, Landroid/widget/FrameLayout$LayoutParams;-><init>(III)V

    .line 1220
    invoke-virtual {v3, v1, v4}, Landroid/widget/FrameLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    .line 1222
    new-instance v1, Landroid/widget/LinearLayout$LayoutParams;

    const/high16 v2, 0x42600000    # 56.0f

    invoke-static {p0, v2}, Lcom/google/android/inputmethod/pinyin/ClipboardPanelCompat;->dp(Landroid/content/Context;F)I

    move-result v4

    invoke-static {p0, v2}, Lcom/google/android/inputmethod/pinyin/ClipboardPanelCompat;->dp(Landroid/content/Context;F)I

    move-result v2

    invoke-direct {v1, v4, v2}, Landroid/widget/LinearLayout$LayoutParams;-><init>(II)V

    invoke-virtual {v0, v3, v1}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    .line 1224
    new-instance v1, Landroid/widget/TextView;

    invoke-direct {v1, p0}, Landroid/widget/TextView;-><init>(Landroid/content/Context;)V

    .line 1225
    const-string v2, "clipboard_panel_empty_hint"

    invoke-static {p0, v2}, Lcom/google/android/inputmethod/pinyin/ClipboardPanelCompat;->text(Landroid/content/Context;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v2

    invoke-virtual {v1, v2}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    .line 1226
    const/4 v2, 0x2

    const/high16 v3, 0x41500000    # 13.0f

    invoke-virtual {v1, v2, v3}, Landroid/widget/TextView;->setTextSize(IF)V

    .line 1227
    invoke-static {p0}, Lcom/google/android/inputmethod/pinyin/ClipboardPanelCompat;->secondaryColor(Landroid/content/Context;)I

    move-result v2

    invoke-virtual {v1, v2}, Landroid/widget/TextView;->setTextColor(I)V

    .line 1228
    new-instance v2, Landroid/widget/LinearLayout$LayoutParams;

    const/4 v3, -0x2

    invoke-direct {v2, v3, v3}, Landroid/widget/LinearLayout$LayoutParams;-><init>(II)V

    .line 1230
    const/high16 v3, 0x41400000    # 12.0f

    invoke-static {p0, v3}, Lcom/google/android/inputmethod/pinyin/ClipboardPanelCompat;->dp(Landroid/content/Context;F)I

    move-result p0

    iput p0, v2, Landroid/widget/LinearLayout$LayoutParams;->topMargin:I

    .line 1231
    invoke-virtual {v0, v1, v2}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    .line 1232
    return-object v0
.end method

.method private static buildPanel(Landroid/content/Context;Landroid/view/View;)Landroid/view/View;
    .locals 10

    .line 1147
    new-instance v0, Landroid/widget/FrameLayout;

    invoke-direct {v0, p0}, Landroid/widget/FrameLayout;-><init>(Landroid/content/Context;)V

    .line 1148
    const/4 v1, 0x1

    invoke-virtual {v0, v1}, Landroid/widget/FrameLayout;->setClickable(Z)V

    .line 1149
    invoke-virtual {p1}, Landroid/view/View;->getBackground()Landroid/graphics/drawable/Drawable;

    move-result-object p1

    .line 1150
    const v2, -0xe0e0e1

    if-eqz p1, :cond_0

    invoke-virtual {p1}, Landroid/graphics/drawable/Drawable;->getConstantState()Landroid/graphics/drawable/Drawable$ConstantState;

    move-result-object v3

    if-eqz v3, :cond_0

    .line 1151
    invoke-virtual {p1}, Landroid/graphics/drawable/Drawable;->getConstantState()Landroid/graphics/drawable/Drawable$ConstantState;

    move-result-object p1

    .line 1152
    invoke-virtual {p0}, Landroid/content/Context;->getResources()Landroid/content/res/Resources;

    move-result-object v3

    invoke-virtual {p1, v3}, Landroid/graphics/drawable/Drawable$ConstantState;->newDrawable(Landroid/content/res/Resources;)Landroid/graphics/drawable/Drawable;

    move-result-object p1

    invoke-virtual {p1}, Landroid/graphics/drawable/Drawable;->mutate()Landroid/graphics/drawable/Drawable;

    move-result-object p1

    .line 1151
    invoke-virtual {v0, p1}, Landroid/widget/FrameLayout;->setBackground(Landroid/graphics/drawable/Drawable;)V

    goto :goto_0

    .line 1154
    :cond_0
    const-string p1, "BgKeyboardArea"

    invoke-static {p0, p1}, Lcom/google/android/inputmethod/pinyin/ClipboardPanelCompat;->themeDrawable(Landroid/content/Context;Ljava/lang/String;)Landroid/graphics/drawable/Drawable;

    move-result-object p1

    .line 1155
    if-eqz p1, :cond_1

    .line 1156
    invoke-virtual {v0, p1}, Landroid/widget/FrameLayout;->setBackground(Landroid/graphics/drawable/Drawable;)V

    goto :goto_0

    .line 1158
    :cond_1
    invoke-virtual {v0, v2}, Landroid/widget/FrameLayout;->setBackgroundColor(I)V

    .line 1161
    :goto_0
    invoke-virtual {v0}, Landroid/widget/FrameLayout;->getBackground()Landroid/graphics/drawable/Drawable;

    move-result-object p1

    invoke-static {p1, v2}, Lcom/google/android/inputmethod/pinyin/ClipboardPanelCompat;->sampleSurface(Landroid/graphics/drawable/Drawable;I)I

    move-result p1

    sput p1, Lcom/google/android/inputmethod/pinyin/ClipboardPanelCompat;->surfaceColor:I

    .line 1162
    new-instance p1, Lcom/google/android/inputmethod/pinyin/ClipboardPanelCompat$20;

    invoke-direct {p1}, Lcom/google/android/inputmethod/pinyin/ClipboardPanelCompat$20;-><init>()V

    invoke-static {v0, p1}, Lcom/google/android/inputmethod/pinyin/ClipboardPanelCompat;->bindClick(Landroid/view/View;Landroid/view/View$OnClickListener;)V

    .line 1171
    new-instance p1, Landroid/widget/LinearLayout;

    invoke-direct {p1, p0}, Landroid/widget/LinearLayout;-><init>(Landroid/content/Context;)V

    .line 1172
    invoke-virtual {p1, v1}, Landroid/widget/LinearLayout;->setOrientation(I)V

    .line 1173
    new-instance v2, Landroid/widget/FrameLayout;

    invoke-direct {v2, p0}, Landroid/widget/FrameLayout;-><init>(Landroid/content/Context;)V

    sput-object v2, Lcom/google/android/inputmethod/pinyin/ClipboardPanelCompat;->header:Landroid/widget/FrameLayout;

    .line 1174
    sget-object v2, Lcom/google/android/inputmethod/pinyin/ClipboardPanelCompat;->header:Landroid/widget/FrameLayout;

    new-instance v3, Landroid/widget/LinearLayout$LayoutParams;

    .line 1175
    invoke-static {p0}, Lcom/google/android/inputmethod/pinyin/ClipboardPanelCompat;->headerHeight(Landroid/content/Context;)I

    move-result v4

    const/4 v5, -0x1

    invoke-direct {v3, v5, v4}, Landroid/widget/LinearLayout$LayoutParams;-><init>(II)V

    .line 1174
    invoke-virtual {p1, v2, v3}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    .line 1177
    new-instance v2, Landroid/view/View;

    invoke-direct {v2, p0}, Landroid/view/View;-><init>(Landroid/content/Context;)V

    .line 1178
    invoke-static {p0}, Lcom/google/android/inputmethod/pinyin/ClipboardPanelCompat;->dividerColor(Landroid/content/Context;)I

    move-result v3

    invoke-virtual {v2, v3}, Landroid/view/View;->setBackgroundColor(I)V

    .line 1179
    new-instance v3, Landroid/widget/LinearLayout$LayoutParams;

    .line 1180
    const/high16 v4, 0x3f800000    # 1.0f

    invoke-static {p0, v4}, Lcom/google/android/inputmethod/pinyin/ClipboardPanelCompat;->dp(Landroid/content/Context;F)I

    move-result v6

    invoke-static {v1, v6}, Ljava/lang/Math;->max(II)I

    move-result v6

    invoke-direct {v3, v5, v6}, Landroid/widget/LinearLayout$LayoutParams;-><init>(II)V

    .line 1181
    const/high16 v6, 0x41800000    # 16.0f

    invoke-static {p0, v6}, Lcom/google/android/inputmethod/pinyin/ClipboardPanelCompat;->dp(Landroid/content/Context;F)I

    move-result v7

    iput v7, v3, Landroid/widget/LinearLayout$LayoutParams;->leftMargin:I

    .line 1182
    invoke-static {p0, v6}, Lcom/google/android/inputmethod/pinyin/ClipboardPanelCompat;->dp(Landroid/content/Context;F)I

    move-result v7

    iput v7, v3, Landroid/widget/LinearLayout$LayoutParams;->rightMargin:I

    .line 1183
    invoke-virtual {p1, v2, v3}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    .line 1185
    new-instance v2, Landroid/widget/ScrollView;

    invoke-direct {v2, p0}, Landroid/widget/ScrollView;-><init>(Landroid/content/Context;)V

    .line 1186
    invoke-virtual {v2, v1}, Landroid/widget/ScrollView;->setVerticalScrollBarEnabled(Z)V

    .line 1187
    const/4 v3, 0x0

    invoke-virtual {v2, v3}, Landroid/widget/ScrollView;->setScrollbarFadingEnabled(Z)V

    .line 1188
    sput-object v2, Lcom/google/android/inputmethod/pinyin/ClipboardPanelCompat;->listScroll:Landroid/widget/ScrollView;

    .line 1189
    new-instance v7, Landroid/widget/LinearLayout;

    invoke-direct {v7, p0}, Landroid/widget/LinearLayout;-><init>(Landroid/content/Context;)V

    sput-object v7, Lcom/google/android/inputmethod/pinyin/ClipboardPanelCompat;->listContainer:Landroid/widget/LinearLayout;

    .line 1190
    sget-object v7, Lcom/google/android/inputmethod/pinyin/ClipboardPanelCompat;->listContainer:Landroid/widget/LinearLayout;

    invoke-virtual {v7, v1}, Landroid/widget/LinearLayout;->setOrientation(I)V

    .line 1191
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

    .line 1192
    sget-object v1, Lcom/google/android/inputmethod/pinyin/ClipboardPanelCompat;->listContainer:Landroid/widget/LinearLayout;

    new-instance v6, Landroid/widget/FrameLayout$LayoutParams;

    const/4 v7, -0x2

    invoke-direct {v6, v5, v7}, Landroid/widget/FrameLayout$LayoutParams;-><init>(II)V

    invoke-virtual {v2, v1, v6}, Landroid/widget/ScrollView;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    .line 1194
    new-instance v1, Landroid/widget/LinearLayout$LayoutParams;

    invoke-direct {v1, v5, v3, v4}, Landroid/widget/LinearLayout$LayoutParams;-><init>(IIF)V

    invoke-virtual {p1, v2, v1}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    .line 1197
    invoke-static {p0}, Lcom/google/android/inputmethod/pinyin/ClipboardPanelCompat;->buildEmpty(Landroid/content/Context;)Landroid/view/View;

    move-result-object v1

    sput-object v1, Lcom/google/android/inputmethod/pinyin/ClipboardPanelCompat;->emptyView:Landroid/view/View;

    .line 1198
    sget-object v1, Lcom/google/android/inputmethod/pinyin/ClipboardPanelCompat;->emptyView:Landroid/view/View;

    new-instance v2, Landroid/widget/LinearLayout$LayoutParams;

    invoke-direct {v2, v5, v3, v4}, Landroid/widget/LinearLayout$LayoutParams;-><init>(IIF)V

    invoke-virtual {p1, v1, v2}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    .line 1201
    new-instance v1, Landroid/widget/FrameLayout$LayoutParams;

    invoke-direct {v1, v5, v5}, Landroid/widget/FrameLayout$LayoutParams;-><init>(II)V

    invoke-virtual {v0, p1, v1}, Landroid/widget/FrameLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    .line 1203
    new-instance p1, Landroid/widget/FrameLayout;

    invoke-direct {p1, p0}, Landroid/widget/FrameLayout;-><init>(Landroid/content/Context;)V

    sput-object p1, Lcom/google/android/inputmethod/pinyin/ClipboardPanelCompat;->overlay:Landroid/widget/FrameLayout;

    .line 1204
    sget-object p0, Lcom/google/android/inputmethod/pinyin/ClipboardPanelCompat;->overlay:Landroid/widget/FrameLayout;

    new-instance p1, Landroid/widget/FrameLayout$LayoutParams;

    invoke-direct {p1, v5, v5}, Landroid/widget/FrameLayout$LayoutParams;-><init>(II)V

    invoke-virtual {v0, p0, p1}, Landroid/widget/FrameLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    .line 1206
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

    .line 867
    new-instance v0, Ljava/util/ArrayList;

    invoke-direct {v0}, Ljava/util/ArrayList;-><init>()V

    .line 868
    new-instance v1, Ljava/util/ArrayList;

    invoke-direct {v1}, Ljava/util/ArrayList;-><init>()V

    .line 869
    invoke-interface {p1}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object p1

    :goto_0
    invoke-interface {p1}, Ljava/util/Iterator;->hasNext()Z

    move-result v2

    if-eqz v2, :cond_1

    invoke-interface {p1}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Lcom/google/android/inputmethod/pinyin/ClipboardHistoryCompat$Entry;

    .line 870
    iget-boolean v3, v2, Lcom/google/android/inputmethod/pinyin/ClipboardHistoryCompat$Entry;->pinned:Z

    if-eqz v3, :cond_0

    invoke-interface {v0, v2}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    goto :goto_1

    .line 871
    :cond_0
    invoke-interface {v1, v2}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    .line 872
    :goto_1
    goto :goto_0

    .line 873
    :cond_1
    const-string p1, "clipboard_panel_section_pinned"

    invoke-static {p0, p1}, Lcom/google/android/inputmethod/pinyin/ClipboardPanelCompat;->text(Landroid/content/Context;Ljava/lang/String;)Ljava/lang/String;

    move-result-object p1

    const/4 v2, 0x1

    invoke-static {p0, p1, v0, v2}, Lcom/google/android/inputmethod/pinyin/ClipboardPanelCompat;->addSection(Landroid/content/Context;Ljava/lang/String;Ljava/util/List;Z)V

    .line 874
    const-string p1, "clipboard_panel_section_recent"

    invoke-static {p0, p1}, Lcom/google/android/inputmethod/pinyin/ClipboardPanelCompat;->text(Landroid/content/Context;Ljava/lang/String;)Ljava/lang/String;

    move-result-object p1

    const/4 v0, 0x0

    invoke-static {p0, p1, v1, v0}, Lcom/google/android/inputmethod/pinyin/ClipboardPanelCompat;->addSection(Landroid/content/Context;Ljava/lang/String;Ljava/util/List;Z)V

    .line 875
    return-void
.end method

.method private static candidateTextColor(Landroid/content/Context;)Ljava/lang/Integer;
    .locals 5

    .line 1288
    invoke-virtual {p0}, Landroid/content/Context;->getResources()Landroid/content/res/Resources;

    move-result-object v0

    .line 1289
    invoke-virtual {p0}, Landroid/content/Context;->getPackageName()Ljava/lang/String;

    move-result-object v1

    .line 1288
    const-string v2, "softkey_candidate"

    const-string v3, "layout"

    invoke-virtual {v0, v2, v3, v1}, Landroid/content/res/Resources;->getIdentifier(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)I

    move-result v0

    .line 1290
    invoke-virtual {p0}, Landroid/content/Context;->getResources()Landroid/content/res/Resources;

    move-result-object v1

    .line 1291
    invoke-virtual {p0}, Landroid/content/Context;->getPackageName()Ljava/lang/String;

    move-result-object v2

    .line 1290
    const-string v3, "label"

    const-string v4, "id"

    invoke-virtual {v1, v3, v4, v2}, Landroid/content/res/Resources;->getIdentifier(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)I

    move-result v1

    .line 1292
    const/4 v2, 0x0

    if-eqz v0, :cond_2

    if-nez v1, :cond_0

    goto :goto_0

    .line 1294
    :cond_0
    :try_start_0
    invoke-static {p0}, Landroid/view/LayoutInflater;->from(Landroid/content/Context;)Landroid/view/LayoutInflater;

    move-result-object p0

    const/4 v3, 0x0

    invoke-virtual {p0, v0, v2, v3}, Landroid/view/LayoutInflater;->inflate(ILandroid/view/ViewGroup;Z)Landroid/view/View;

    move-result-object p0

    .line 1295
    invoke-virtual {p0, v1}, Landroid/view/View;->findViewById(I)Landroid/view/View;

    move-result-object p0

    .line 1296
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

    .line 1299
    :cond_1
    nop

    .line 1300
    return-object v2

    .line 1297
    :catchall_0
    move-exception p0

    .line 1298
    return-object v2

    .line 1292
    :cond_2
    :goto_0
    return-object v2
.end method

.method private static cardColor(Landroid/content/Context;)I
    .locals 1

    .line 1312
    invoke-static {p0}, Lcom/google/android/inputmethod/pinyin/ClipboardPanelCompat;->textColor(Landroid/content/Context;)I

    move-result p0

    const v0, 0x3dcccccd    # 0.1f

    invoke-static {p0, v0}, Lcom/google/android/inputmethod/pinyin/ClipboardPanelCompat;->withAlpha(IF)I

    move-result p0

    return p0
.end method

.method private static cardSelectedColor(Landroid/content/Context;)I
    .locals 1

    .line 1316
    invoke-static {p0}, Lcom/google/android/inputmethod/pinyin/ClipboardPanelCompat;->textColor(Landroid/content/Context;)I

    move-result p0

    const v0, 0x3e4ccccd    # 0.2f

    invoke-static {p0, v0}, Lcom/google/android/inputmethod/pinyin/ClipboardPanelCompat;->withAlpha(IF)I

    move-result p0

    return p0
.end method

.method private static commit(Lcom/google/android/inputmethod/pinyin/ClipboardHistoryCompat$Entry;)V
    .locals 3

    .line 1062
    invoke-static {}, Lcom/google/android/inputmethod/pinyin/ClipboardPanelCompat;->service()Landroid/inputmethodservice/InputMethodService;

    move-result-object v0

    .line 1063
    if-nez v0, :cond_0

    return-void

    .line 1064
    :cond_0
    invoke-virtual {v0}, Landroid/inputmethodservice/InputMethodService;->getCurrentInputConnection()Landroid/view/inputmethod/InputConnection;

    move-result-object v0

    .line 1065
    if-nez v0, :cond_1

    return-void

    .line 1066
    :cond_1
    iget-object v1, p0, Lcom/google/android/inputmethod/pinyin/ClipboardHistoryCompat$Entry;->text:Ljava/lang/String;

    const/4 v2, 0x1

    invoke-interface {v0, v1, v2}, Landroid/view/inputmethod/InputConnection;->commitText(Ljava/lang/CharSequence;I)Z

    .line 1067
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

    .line 1068
    invoke-static {}, Lcom/google/android/inputmethod/pinyin/ClipboardPanelCompat;->hide()Z

    .line 1069
    return-void
.end method

.method private static defaultSoundVolume(Landroid/content/Context;)F
    .locals 1

    .line 644
    const-string v0, "pref_def_value_sound_volume_on_keypress"

    invoke-static {p0, v0}, Lcom/google/android/inputmethod/pinyin/ClipboardPanelCompat;->deviceOverride(Landroid/content/Context;Ljava/lang/String;)Ljava/lang/String;

    move-result-object p0

    .line 645
    const/high16 v0, -0x40800000    # -1.0f

    if-nez p0, :cond_0

    return v0

    .line 647
    :cond_0
    :try_start_0
    invoke-virtual {p0}, Ljava/lang/String;->trim()Ljava/lang/String;

    move-result-object p0

    invoke-static {p0}, Ljava/lang/Float;->parseFloat(Ljava/lang/String;)F

    move-result p0
    :try_end_0
    .catch Ljava/lang/NumberFormatException; {:try_start_0 .. :try_end_0} :catch_0

    return p0

    .line 648
    :catch_0
    move-exception p0

    .line 649
    return v0
.end method

.method private static defaultVibrationDuration(Landroid/content/Context;)I
    .locals 1

    .line 654
    const-string v0, "pref_def_value_per_device_vibration_duration_on_keypress"

    invoke-static {p0, v0}, Lcom/google/android/inputmethod/pinyin/ClipboardPanelCompat;->deviceOverride(Landroid/content/Context;Ljava/lang/String;)Ljava/lang/String;

    move-result-object p0

    .line 656
    const/4 v0, -0x1

    if-nez p0, :cond_0

    return v0

    .line 658
    :cond_0
    :try_start_0
    invoke-virtual {p0}, Ljava/lang/String;->trim()Ljava/lang/String;

    move-result-object p0

    invoke-static {p0}, Ljava/lang/Integer;->parseInt(Ljava/lang/String;)I

    move-result p0
    :try_end_0
    .catch Ljava/lang/NumberFormatException; {:try_start_0 .. :try_end_0} :catch_0

    return p0

    .line 659
    :catch_0
    move-exception p0

    .line 660
    return v0
.end method

.method private static deviceOverride(Landroid/content/Context;Ljava/lang/String;)Ljava/lang/String;
    .locals 6

    .line 665
    invoke-virtual {p0}, Landroid/content/Context;->getResources()Landroid/content/res/Resources;

    move-result-object v0

    .line 666
    const-string v1, "array"

    invoke-virtual {p0}, Landroid/content/Context;->getPackageName()Ljava/lang/String;

    move-result-object p0

    invoke-virtual {v0, p1, v1, p0}, Landroid/content/res/Resources;->getIdentifier(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)I

    move-result p0

    .line 667
    const/4 p1, 0x0

    if-nez p0, :cond_0

    return-object p1

    .line 668
    :cond_0
    nop

    .line 669
    invoke-virtual {v0, p0}, Landroid/content/res/Resources;->getStringArray(I)[Ljava/lang/String;

    move-result-object p0

    array-length v0, p0

    const/4 v1, 0x0

    const/4 v2, 0x0

    :goto_0
    if-ge v2, v0, :cond_4

    aget-object v3, p0, v2

    .line 670
    const/16 v4, 0x2c

    invoke-virtual {v3, v4}, Ljava/lang/String;->indexOf(I)I

    move-result v4

    .line 671
    if-gez v4, :cond_1

    goto :goto_1

    .line 672
    :cond_1
    invoke-virtual {v3, v1, v4}, Ljava/lang/String;->substring(II)Ljava/lang/String;

    move-result-object v5

    .line 673
    add-int/lit8 v4, v4, 0x1

    invoke-virtual {v3, v4}, Ljava/lang/String;->substring(I)Ljava/lang/String;

    move-result-object v3

    .line 674
    invoke-virtual {v5}, Ljava/lang/String;->isEmpty()Z

    move-result v4

    if-eqz v4, :cond_2

    .line 675
    if-nez p1, :cond_3

    move-object p1, v3

    goto :goto_1

    .line 678
    :cond_2
    invoke-static {v5}, Lcom/google/android/inputmethod/pinyin/ClipboardPanelCompat;->matchesConditions(Ljava/lang/String;)Z

    move-result v4

    if-eqz v4, :cond_3

    return-object v3

    .line 669
    :cond_3
    :goto_1
    add-int/lit8 v2, v2, 0x1

    goto :goto_0

    .line 680
    :cond_4
    return-object p1
.end method

.method private static dividerColor(Landroid/content/Context;)I
    .locals 1

    .line 1308
    invoke-static {p0}, Lcom/google/android/inputmethod/pinyin/ClipboardPanelCompat;->textColor(Landroid/content/Context;)I

    move-result p0

    const v0, 0x3df5c28f    # 0.12f

    invoke-static {p0, v0}, Lcom/google/android/inputmethod/pinyin/ClipboardPanelCompat;->withAlpha(IF)I

    move-result p0

    return p0
.end method

.method private static dp(Landroid/content/Context;F)I
    .locals 0

    .line 1367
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

    .line 924
    nop

    .line 925
    const/4 v0, 0x1

    :try_start_0
    invoke-static {v0, p2}, Ljava/lang/Math;->max(II)I

    move-result p2

    .line 924
    const/high16 v0, 0x40000000    # 2.0f

    invoke-static {p2, v0}, Landroid/view/View$MeasureSpec;->makeMeasureSpec(II)I

    move-result p2

    .line 926
    const/4 v0, 0x0

    invoke-static {v0, v0}, Landroid/view/View$MeasureSpec;->makeMeasureSpec(II)I

    move-result v0

    .line 927
    invoke-virtual {p0, p2, v0}, Landroid/view/View;->measure(II)V

    .line 928
    invoke-virtual {p1, p2, v0}, Landroid/view/View;->measure(II)V

    .line 929
    invoke-virtual {p0}, Landroid/view/View;->getMeasuredHeight()I

    move-result p2

    invoke-virtual {p1}, Landroid/view/View;->getMeasuredHeight()I

    move-result v0

    invoke-static {p2, v0}, Ljava/lang/Math;->max(II)I

    move-result p2

    .line 930
    invoke-virtual {p0, p2}, Landroid/view/View;->setMinimumHeight(I)V

    .line 931
    invoke-virtual {p1, p2}, Landroid/view/View;->setMinimumHeight(I)V
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    .line 933
    goto :goto_0

    .line 932
    :catchall_0
    move-exception p0

    .line 934
    :goto_0
    return-void
.end method

.method private static exitDeleteMode(Landroid/content/Context;)V
    .locals 1

    .line 861
    const/4 v0, 0x0

    sput-boolean v0, Lcom/google/android/inputmethod/pinyin/ClipboardPanelCompat;->deleteMode:Z

    .line 862
    sget-object v0, Lcom/google/android/inputmethod/pinyin/ClipboardPanelCompat;->selected:Ljava/util/Set;

    invoke-interface {v0}, Ljava/util/Set;->clear()V

    .line 863
    invoke-static {p0}, Lcom/google/android/inputmethod/pinyin/ClipboardPanelCompat;->refresh(Landroid/content/Context;)V

    .line 864
    return-void
.end method

.method private static findAutofillHost(Landroid/view/View;)Landroid/view/View;
    .locals 5

    .line 338
    instance-of v0, p0, Landroid/view/ViewGroup;

    const/4 v1, 0x0

    if-nez v0, :cond_0

    return-object v1

    .line 339
    :cond_0
    check-cast p0, Landroid/view/ViewGroup;

    .line 340
    const/4 v0, 0x0

    :goto_0
    invoke-virtual {p0}, Landroid/view/ViewGroup;->getChildCount()I

    move-result v2

    if-ge v0, v2, :cond_3

    .line 341
    invoke-virtual {p0, v0}, Landroid/view/ViewGroup;->getChildAt(I)Landroid/view/View;

    move-result-object v2

    .line 343
    invoke-virtual {v2}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    move-result-object v3

    invoke-virtual {v3}, Ljava/lang/Class;->getName()Ljava/lang/String;

    move-result-object v3

    const-string v4, "headerplatform.HeaderPlatformHostView"

    invoke-virtual {v3, v4}, Ljava/lang/String;->endsWith(Ljava/lang/String;)Z

    move-result v3

    if-eqz v3, :cond_1

    .line 344
    return-object v2

    .line 346
    :cond_1
    invoke-static {v2}, Lcom/google/android/inputmethod/pinyin/ClipboardPanelCompat;->findAutofillHost(Landroid/view/View;)Landroid/view/View;

    move-result-object v2

    .line 347
    if-eqz v2, :cond_2

    return-object v2

    .line 340
    :cond_2
    add-int/lit8 v0, v0, 0x1

    goto :goto_0

    .line 349
    :cond_3
    return-object v1
.end method

.method private static findKeyboardArea(Landroid/view/View;)Landroid/view/View;
    .locals 4

    .line 1381
    invoke-virtual {p0}, Landroid/view/View;->getResources()Landroid/content/res/Resources;

    move-result-object v0

    .line 1382
    invoke-virtual {p0}, Landroid/view/View;->getContext()Landroid/content/Context;

    move-result-object v1

    invoke-virtual {v1}, Landroid/content/Context;->getPackageName()Ljava/lang/String;

    move-result-object v1

    .line 1381
    const-string v2, "keyboard_area"

    const-string v3, "id"

    invoke-virtual {v0, v2, v3, v1}, Landroid/content/res/Resources;->getIdentifier(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)I

    move-result v0

    .line 1383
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

    .line 294
    instance-of v0, p0, Landroid/view/ViewGroup;

    const/4 v1, 0x0

    if-nez v0, :cond_0

    return-object v1

    .line 295
    :cond_0
    invoke-virtual {p0}, Landroid/view/View;->getResources()Landroid/content/res/Resources;

    move-result-object v0

    .line 296
    invoke-virtual {p0}, Landroid/view/View;->getContext()Landroid/content/Context;

    move-result-object v2

    invoke-virtual {v2}, Landroid/content/Context;->getPackageName()Ljava/lang/String;

    move-result-object v2

    .line 295
    const-string v3, "keyboard_holder"

    const-string v4, "id"

    invoke-virtual {v0, v3, v4, v2}, Landroid/content/res/Resources;->getIdentifier(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)I

    move-result v0

    .line 297
    if-eqz v0, :cond_1

    .line 298
    invoke-virtual {p0, v0}, Landroid/view/View;->findViewById(I)Landroid/view/View;

    move-result-object v0

    .line 299
    if-eqz v0, :cond_1

    invoke-virtual {v0}, Landroid/view/View;->getParent()Landroid/view/ViewParent;

    move-result-object v2

    if-ne v2, p0, :cond_1

    return-object v0

    .line 301
    :cond_1
    check-cast p0, Landroid/view/ViewGroup;

    .line 302
    const/4 v0, 0x0

    :goto_0
    invoke-virtual {p0}, Landroid/view/ViewGroup;->getChildCount()I

    move-result v2

    if-ge v0, v2, :cond_3

    .line 303
    invoke-virtual {p0, v0}, Landroid/view/ViewGroup;->getChildAt(I)Landroid/view/View;

    move-result-object v2

    .line 304
    invoke-virtual {v2}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    move-result-object v3

    invoke-virtual {v3}, Ljava/lang/Class;->getName()Ljava/lang/String;

    move-result-object v3

    const-string v4, "KeyboardHolder"

    invoke-virtual {v3, v4}, Ljava/lang/String;->endsWith(Ljava/lang/String;)Z

    move-result v3

    if-eqz v3, :cond_2

    return-object v2

    .line 302
    :cond_2
    add-int/lit8 v0, v0, 0x1

    goto :goto_0

    .line 306
    :cond_3
    return-object v1
.end method

.method private static findRightColumnReference(Landroid/view/View;)Landroid/view/View;
    .locals 7

    .line 742
    invoke-virtual {p0}, Landroid/view/View;->getRootView()Landroid/view/View;

    move-result-object v0

    .line 743
    if-nez v0, :cond_0

    goto :goto_0

    :cond_0
    move-object p0, v0

    .line 744
    :goto_0
    const/4 v0, 0x4

    new-array v1, v0, [Ljava/lang/String;

    const-string v2, "key_pos_header_voice"

    const/4 v3, 0x0

    aput-object v2, v1, v3

    const-string v2, "softkey_hide_keyboard"

    const/4 v4, 0x1

    aput-object v2, v1, v4

    const-string v2, "key_pos_del"

    const/4 v4, 0x2

    aput-object v2, v1, v4

    const-string v2, "key_pos_move_cursor"

    const/4 v4, 0x3

    aput-object v2, v1, v4

    .line 747
    invoke-virtual {p0}, Landroid/view/View;->getResources()Landroid/content/res/Resources;

    move-result-object v2

    .line 748
    invoke-virtual {p0}, Landroid/view/View;->getContext()Landroid/content/Context;

    move-result-object v4

    invoke-virtual {v4}, Landroid/content/Context;->getPackageName()Ljava/lang/String;

    move-result-object v4

    .line 749
    nop

    :goto_1
    if-ge v3, v0, :cond_3

    aget-object v5, v1, v3

    .line 750
    const-string v6, "id"

    invoke-virtual {v2, v5, v6, v4}, Landroid/content/res/Resources;->getIdentifier(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)I

    move-result v5

    .line 751
    if-nez v5, :cond_1

    goto :goto_2

    .line 752
    :cond_1
    invoke-virtual {p0, v5}, Landroid/view/View;->findViewById(I)Landroid/view/View;

    move-result-object v5

    .line 753
    if-eqz v5, :cond_2

    invoke-virtual {v5}, Landroid/view/View;->isShown()Z

    move-result v6

    if-eqz v6, :cond_2

    invoke-virtual {v5}, Landroid/view/View;->getWidth()I

    move-result v6

    if-lez v6, :cond_2

    .line 754
    return-object v5

    .line 749
    :cond_2
    :goto_2
    add-int/lit8 v3, v3, 0x1

    goto :goto_1

    .line 757
    :cond_3
    const/4 p0, 0x0

    return-object p0
.end method

.method private static formatted(Landroid/content/Context;Ljava/lang/String;I)Ljava/lang/String;
    .locals 3

    .line 143
    invoke-static {p0}, Lcom/google/android/inputmethod/pinyin/ClipboardPanelCompat;->localizedContext(Landroid/content/Context;)Landroid/content/Context;

    move-result-object p0

    .line 144
    invoke-virtual {p0}, Landroid/content/Context;->getResources()Landroid/content/res/Resources;

    move-result-object v0

    .line 145
    invoke-virtual {p0}, Landroid/content/Context;->getPackageName()Ljava/lang/String;

    move-result-object v1

    .line 144
    const-string v2, "string"

    invoke-virtual {v0, p1, v2, v1}, Landroid/content/res/Resources;->getIdentifier(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)I

    move-result v0

    .line 146
    if-eqz v0, :cond_0

    invoke-static {p2}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object p1

    const/4 p2, 0x1

    new-array p2, p2, [Ljava/lang/Object;

    const/4 v1, 0x0

    aput-object p1, p2, v1

    invoke-virtual {p0, v0, p2}, Landroid/content/Context;->getString(I[Ljava/lang/Object;)Ljava/lang/String;

    move-result-object p1

    :cond_0
    return-object p1
.end method

.method private static getBoolean(Landroid/content/SharedPreferences;Ljava/lang/String;Z)Z
    .locals 0

    .line 612
    if-nez p0, :cond_0

    return p2

    .line 614
    :cond_0
    :try_start_0
    invoke-interface {p0, p1, p2}, Landroid/content/SharedPreferences;->getBoolean(Ljava/lang/String;Z)Z

    move-result p0
    :try_end_0
    .catch Ljava/lang/RuntimeException; {:try_start_0 .. :try_end_0} :catch_0

    return p0

    .line 615
    :catch_0
    move-exception p0

    .line 616
    return p2
.end method

.method public static handleBack()Z
    .locals 6

    .line 236
    invoke-static {}, Lcom/google/android/inputmethod/pinyin/ClipboardPanelCompat;->isShowing()Z

    move-result v0

    const/4 v1, 0x0

    if-nez v0, :cond_0

    return v1

    .line 237
    :cond_0
    sget-boolean v0, Lcom/google/android/inputmethod/pinyin/ClipboardPanelCompat;->confirmingClear:Z

    const/4 v2, 0x1

    if-eqz v0, :cond_1

    .line 238
    sput-boolean v1, Lcom/google/android/inputmethod/pinyin/ClipboardPanelCompat;->confirmingClear:Z

    .line 239
    sget-object v0, Lcom/google/android/inputmethod/pinyin/ClipboardPanelCompat;->panel:Landroid/view/View;

    invoke-virtual {v0}, Landroid/view/View;->getContext()Landroid/content/Context;

    move-result-object v0

    invoke-static {v0}, Lcom/google/android/inputmethod/pinyin/ClipboardPanelCompat;->refresh(Landroid/content/Context;)V

    .line 240
    return v2

    .line 242
    :cond_1
    sget-boolean v0, Lcom/google/android/inputmethod/pinyin/ClipboardPanelCompat;->deleteMode:Z

    if-eqz v0, :cond_2

    .line 243
    sget-object v0, Lcom/google/android/inputmethod/pinyin/ClipboardPanelCompat;->panel:Landroid/view/View;

    invoke-virtual {v0}, Landroid/view/View;->getContext()Landroid/content/Context;

    move-result-object v0

    invoke-static {v0}, Lcom/google/android/inputmethod/pinyin/ClipboardPanelCompat;->exitDeleteMode(Landroid/content/Context;)V

    .line 244
    return v2

    .line 246
    :cond_2
    sget-wide v0, Lcom/google/android/inputmethod/pinyin/ClipboardPanelCompat;->menuEntryId:J

    const-wide/16 v3, 0x0

    cmp-long v5, v0, v3

    if-eqz v5, :cond_3

    .line 247
    sput-wide v3, Lcom/google/android/inputmethod/pinyin/ClipboardPanelCompat;->menuEntryId:J

    .line 248
    sget-object v0, Lcom/google/android/inputmethod/pinyin/ClipboardPanelCompat;->panel:Landroid/view/View;

    invoke-virtual {v0}, Landroid/view/View;->getContext()Landroid/content/Context;

    move-result-object v0

    invoke-static {v0}, Lcom/google/android/inputmethod/pinyin/ClipboardPanelCompat;->refresh(Landroid/content/Context;)V

    .line 249
    return v2

    .line 251
    :cond_3
    invoke-static {}, Lcom/google/android/inputmethod/pinyin/ClipboardPanelCompat;->hide()Z

    .line 252
    return v2
.end method

.method private static headerHeight(Landroid/content/Context;)I
    .locals 4

    .line 1371
    invoke-virtual {p0}, Landroid/content/Context;->getResources()Landroid/content/res/Resources;

    move-result-object v0

    .line 1372
    invoke-virtual {p0}, Landroid/content/Context;->getPackageName()Ljava/lang/String;

    move-result-object v1

    .line 1371
    const-string v2, "keyboard_header_height"

    const-string v3, "dimen"

    invoke-virtual {v0, v2, v3, v1}, Landroid/content/res/Resources;->getIdentifier(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)I

    move-result v0

    .line 1373
    if-eqz v0, :cond_0

    .line 1374
    invoke-virtual {p0}, Landroid/content/Context;->getResources()Landroid/content/res/Resources;

    move-result-object v1

    invoke-virtual {v1, v0}, Landroid/content/res/Resources;->getDimensionPixelSize(I)I

    move-result v0

    .line 1375
    if-lez v0, :cond_0

    return v0

    .line 1377
    :cond_0
    const/high16 v0, 0x42200000    # 40.0f

    invoke-static {p0, v0}, Lcom/google/android/inputmethod/pinyin/ClipboardPanelCompat;->dp(Landroid/content/Context;F)I

    move-result p0

    return p0
.end method

.method private static headerText(Landroid/content/Context;Ljava/lang/String;I)Landroid/widget/TextView;
    .locals 3

    .line 772
    new-instance v0, Landroid/widget/TextView;

    invoke-direct {v0, p0}, Landroid/widget/TextView;-><init>(Landroid/content/Context;)V

    .line 773
    invoke-virtual {v0, p1}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    .line 774
    const/4 p1, 0x2

    const/high16 v1, 0x41600000    # 14.0f

    invoke-virtual {v0, p1, v1}, Landroid/widget/TextView;->setTextSize(IF)V

    .line 775
    const-string p1, "sans-serif-medium"

    const/4 v1, 0x0

    invoke-static {p1, v1}, Landroid/graphics/Typeface;->create(Ljava/lang/String;I)Landroid/graphics/Typeface;

    move-result-object p1

    invoke-virtual {v0, p1}, Landroid/widget/TextView;->setTypeface(Landroid/graphics/Typeface;)V

    .line 776
    invoke-virtual {v0, p2}, Landroid/widget/TextView;->setTextColor(I)V

    .line 777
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

    .line 778
    return-object v0
.end method

.method private static headerTitle(Landroid/content/Context;Ljava/lang/String;)Landroid/widget/TextView;
    .locals 2

    .line 761
    new-instance v0, Landroid/widget/TextView;

    invoke-direct {v0, p0}, Landroid/widget/TextView;-><init>(Landroid/content/Context;)V

    .line 762
    invoke-virtual {v0, p1}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    .line 763
    const/4 p1, 0x2

    const/high16 v1, 0x41800000    # 16.0f

    invoke-virtual {v0, p1, v1}, Landroid/widget/TextView;->setTextSize(IF)V

    .line 764
    const-string p1, "sans-serif-medium"

    const/4 v1, 0x0

    invoke-static {p1, v1}, Landroid/graphics/Typeface;->create(Ljava/lang/String;I)Landroid/graphics/Typeface;

    move-result-object p1

    invoke-virtual {v0, p1}, Landroid/widget/TextView;->setTypeface(Landroid/graphics/Typeface;)V

    .line 765
    invoke-static {p0}, Lcom/google/android/inputmethod/pinyin/ClipboardPanelCompat;->textColor(Landroid/content/Context;)I

    move-result p1

    invoke-virtual {v0, p1}, Landroid/widget/TextView;->setTextColor(I)V

    .line 766
    invoke-virtual {v0, v1}, Landroid/widget/TextView;->setIncludeFontPadding(Z)V

    .line 767
    const/high16 p1, 0x3f400000    # 0.75f

    invoke-static {p0, p1}, Lcom/google/android/inputmethod/pinyin/ClipboardPanelCompat;->dp(Landroid/content/Context;F)I

    move-result p0

    neg-int p0, p0

    int-to-float p0, p0

    invoke-virtual {v0, p0}, Landroid/widget/TextView;->setTranslationY(F)V

    .line 768
    return-object v0
.end method

.method public static hide()Z
    .locals 1

    .line 223
    invoke-static {}, Lcom/google/android/inputmethod/pinyin/ClipboardPanelCompat;->isShowing()Z

    move-result v0

    if-nez v0, :cond_0

    .line 224
    invoke-static {}, Lcom/google/android/inputmethod/pinyin/ClipboardPanelCompat;->removePanel()V

    .line 225
    const/4 v0, 0x0

    return v0

    .line 227
    :cond_0
    invoke-static {}, Lcom/google/android/inputmethod/pinyin/ClipboardPanelCompat;->removePanel()V

    .line 228
    const/4 v0, 0x1

    return v0
.end method

.method private static iconButton(Landroid/content/Context;Ljava/lang/String;III)Landroid/widget/ImageButton;
    .locals 1

    .line 1245
    new-instance p3, Landroid/widget/ImageButton;

    invoke-direct {p3, p0}, Landroid/widget/ImageButton;-><init>(Landroid/content/Context;)V

    .line 1246
    invoke-static {p0, p1}, Lcom/google/android/inputmethod/pinyin/ClipboardPanelCompat;->iconRes(Landroid/content/Context;Ljava/lang/String;)I

    move-result p1

    invoke-virtual {p3, p1}, Landroid/widget/ImageButton;->setImageResource(I)V

    .line 1247
    invoke-static {p2}, Landroid/content/res/ColorStateList;->valueOf(I)Landroid/content/res/ColorStateList;

    move-result-object p1

    invoke-virtual {p3, p1}, Landroid/widget/ImageButton;->setImageTintList(Landroid/content/res/ColorStateList;)V

    .line 1248
    sget-object p1, Landroid/widget/ImageView$ScaleType;->FIT_CENTER:Landroid/widget/ImageView$ScaleType;

    invoke-virtual {p3, p1}, Landroid/widget/ImageButton;->setScaleType(Landroid/widget/ImageView$ScaleType;)V

    .line 1249
    int-to-float p1, p4

    invoke-static {p0, p1}, Lcom/google/android/inputmethod/pinyin/ClipboardPanelCompat;->dp(Landroid/content/Context;F)I

    move-result p2

    invoke-static {p0, p1}, Lcom/google/android/inputmethod/pinyin/ClipboardPanelCompat;->dp(Landroid/content/Context;F)I

    move-result p4

    .line 1250
    invoke-static {p0, p1}, Lcom/google/android/inputmethod/pinyin/ClipboardPanelCompat;->dp(Landroid/content/Context;F)I

    move-result v0

    invoke-static {p0, p1}, Lcom/google/android/inputmethod/pinyin/ClipboardPanelCompat;->dp(Landroid/content/Context;F)I

    move-result p1

    .line 1249
    invoke-virtual {p3, p2, p4, v0, p1}, Landroid/widget/ImageButton;->setPadding(IIII)V

    .line 1251
    new-instance p1, Landroid/util/TypedValue;

    invoke-direct {p1}, Landroid/util/TypedValue;-><init>()V

    .line 1252
    invoke-virtual {p0}, Landroid/content/Context;->getTheme()Landroid/content/res/Resources$Theme;

    move-result-object p0

    const p2, 0x101045c

    const/4 p4, 0x1

    invoke-virtual {p0, p2, p1, p4}, Landroid/content/res/Resources$Theme;->resolveAttribute(ILandroid/util/TypedValue;Z)Z

    move-result p0

    if-eqz p0, :cond_0

    iget p0, p1, Landroid/util/TypedValue;->resourceId:I

    if-eqz p0, :cond_0

    .line 1255
    iget p0, p1, Landroid/util/TypedValue;->resourceId:I

    invoke-virtual {p3, p0}, Landroid/widget/ImageButton;->setBackgroundResource(I)V

    goto :goto_0

    .line 1257
    :cond_0
    const/4 p0, 0x0

    invoke-virtual {p3, p0}, Landroid/widget/ImageButton;->setBackgroundColor(I)V

    .line 1259
    :goto_0
    return-object p3
.end method

.method private static iconRes(Landroid/content/Context;Ljava/lang/String;)I
    .locals 2

    .line 1263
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

    .line 1236
    new-instance v0, Landroid/widget/ImageView;

    invoke-direct {v0, p0}, Landroid/widget/ImageView;-><init>(Landroid/content/Context;)V

    .line 1237
    invoke-static {p0, p1}, Lcom/google/android/inputmethod/pinyin/ClipboardPanelCompat;->iconRes(Landroid/content/Context;Ljava/lang/String;)I

    move-result p0

    invoke-virtual {v0, p0}, Landroid/widget/ImageView;->setImageResource(I)V

    .line 1238
    invoke-static {p2}, Landroid/content/res/ColorStateList;->valueOf(I)Landroid/content/res/ColorStateList;

    move-result-object p0

    invoke-virtual {v0, p0}, Landroid/widget/ImageView;->setImageTintList(Landroid/content/res/ColorStateList;)V

    .line 1239
    sget-object p0, Landroid/widget/ImageView$ScaleType;->FIT_CENTER:Landroid/widget/ImageView$ScaleType;

    invoke-virtual {v0, p0}, Landroid/widget/ImageView;->setScaleType(Landroid/widget/ImageView$ScaleType;)V

    .line 1240
    return-object v0
.end method

.method private static installDebugTrigger(Landroid/content/Context;)V
    .locals 5

    .line 101
    sget-boolean v0, Lcom/google/android/inputmethod/pinyin/ClipboardPanelCompat;->triggerInstalled:Z

    if-nez v0, :cond_3

    if-nez p0, :cond_0

    goto :goto_0

    .line 102
    :cond_0
    invoke-virtual {p0}, Landroid/content/Context;->getApplicationInfo()Landroid/content/pm/ApplicationInfo;

    move-result-object v0

    iget v0, v0, Landroid/content/pm/ApplicationInfo;->flags:I

    const/4 v1, 0x2

    and-int/2addr v0, v1

    if-nez v0, :cond_1

    return-void

    .line 103
    :cond_1
    new-instance v0, Lcom/google/android/inputmethod/pinyin/ClipboardPanelCompat$1;

    invoke-direct {v0}, Lcom/google/android/inputmethod/pinyin/ClipboardPanelCompat$1;-><init>()V

    .line 108
    new-instance v2, Landroid/content/IntentFilter;

    const-string v3, "com.google.android.inputmethod.pinyin.DEBUG_CLIPBOARD"

    invoke-direct {v2, v3}, Landroid/content/IntentFilter;-><init>(Ljava/lang/String;)V

    .line 110
    sget v3, Landroid/os/Build$VERSION;->SDK_INT:I

    const/16 v4, 0x21

    if-ge v3, v4, :cond_2

    return-void

    .line 111
    :cond_2
    invoke-virtual {p0}, Landroid/content/Context;->getApplicationContext()Landroid/content/Context;

    move-result-object p0

    .line 112
    invoke-virtual {p0, v0, v2, v1}, Landroid/content/Context;->registerReceiver(Landroid/content/BroadcastReceiver;Landroid/content/IntentFilter;I)Landroid/content/Intent;

    .line 113
    const/4 p0, 0x1

    sput-boolean p0, Lcom/google/android/inputmethod/pinyin/ClipboardPanelCompat;->triggerInstalled:Z

    .line 114
    const-string p0, "ClipboardPanel"

    const-string v0, "debug trigger installed"

    invoke-static {p0, v0}, Landroid/util/Log;->i(Ljava/lang/String;Ljava/lang/String;)I

    .line 115
    return-void

    .line 101
    :cond_3
    :goto_0
    return-void
.end method

.method public static isShowing()Z
    .locals 2

    .line 126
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

    .line 127
    invoke-virtual {v0}, Landroid/view/View;->getVisibility()I

    move-result v0

    if-nez v0, :cond_0

    sget-object v0, Lcom/google/android/inputmethod/pinyin/ClipboardPanelCompat;->panel:Landroid/view/View;

    invoke-virtual {v0}, Landroid/view/View;->isAttachedToWindow()Z

    move-result v0

    if-eqz v0, :cond_0

    sget-object v0, Lcom/google/android/inputmethod/pinyin/ClipboardPanelCompat;->host:Landroid/view/View;

    .line 128
    invoke-virtual {v0}, Landroid/view/View;->isAttachedToWindow()Z

    move-result v0

    if-eqz v0, :cond_0

    const/4 v0, 0x1

    goto :goto_0

    :cond_0
    const/4 v0, 0x0

    .line 126
    :goto_0
    return v0
.end method

.method private static isUserLocked(Landroid/content/Context;)Z
    .locals 3

    .line 701
    sget v0, Landroid/os/Build$VERSION;->SDK_INT:I

    const/16 v1, 0x18

    const/4 v2, 0x0

    if-ge v0, v1, :cond_0

    return v2

    .line 702
    :cond_0
    const-class v0, Landroid/os/UserManager;

    invoke-virtual {p0, v0}, Landroid/content/Context;->getSystemService(Ljava/lang/Class;)Ljava/lang/Object;

    move-result-object p0

    check-cast p0, Landroid/os/UserManager;

    .line 703
    if-eqz p0, :cond_1

    invoke-virtual {p0}, Landroid/os/UserManager;->isUserUnlocked()Z

    move-result p0

    if-nez p0, :cond_1

    const/4 v2, 0x1

    :cond_1
    return v2
.end method

.method private static localizedContext(Landroid/content/Context;)Landroid/content/Context;
    .locals 3

    .line 353
    sget v0, Landroid/os/Build$VERSION;->SDK_INT:I

    const/16 v1, 0x21

    if-lt v0, v1, :cond_3

    if-nez p0, :cond_0

    goto :goto_0

    .line 354
    :cond_0
    const-class v0, Landroid/app/LocaleManager;

    .line 355
    invoke-virtual {p0, v0}, Landroid/content/Context;->getSystemService(Ljava/lang/Class;)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Landroid/app/LocaleManager;

    .line 356
    if-nez v0, :cond_1

    return-object p0

    .line 357
    :cond_1
    invoke-virtual {v0}, Landroid/app/LocaleManager;->getApplicationLocales()Landroid/os/LocaleList;

    move-result-object v0

    .line 358
    invoke-virtual {v0}, Landroid/os/LocaleList;->isEmpty()Z

    move-result v1

    if-eqz v1, :cond_2

    return-object p0

    .line 359
    :cond_2
    new-instance v1, Landroid/content/res/Configuration;

    .line 360
    invoke-virtual {p0}, Landroid/content/Context;->getResources()Landroid/content/res/Resources;

    move-result-object v2

    invoke-virtual {v2}, Landroid/content/res/Resources;->getConfiguration()Landroid/content/res/Configuration;

    move-result-object v2

    invoke-direct {v1, v2}, Landroid/content/res/Configuration;-><init>(Landroid/content/res/Configuration;)V

    .line 361
    invoke-virtual {v1, v0}, Landroid/content/res/Configuration;->setLocales(Landroid/os/LocaleList;)V

    .line 362
    invoke-virtual {p0, v1}, Landroid/content/Context;->createConfigurationContext(Landroid/content/res/Configuration;)Landroid/content/Context;

    move-result-object p0

    return-object p0

    .line 353
    :cond_3
    :goto_0
    return-object p0
.end method

.method private static matchesConditions(Ljava/lang/String;)Z
    .locals 6

    .line 684
    const-string v0, ":"

    invoke-virtual {p0, v0}, Ljava/lang/String;->split(Ljava/lang/String;)[Ljava/lang/String;

    move-result-object p0

    array-length v0, p0

    const/4 v1, 0x0

    const/4 v2, 0x0

    :goto_0
    if-ge v2, v0, :cond_7

    aget-object v3, p0, v2

    .line 685
    const/16 v4, 0x3d

    invoke-virtual {v3, v4}, Ljava/lang/String;->indexOf(I)I

    move-result v4

    .line 686
    if-gez v4, :cond_0

    return v1

    .line 687
    :cond_0
    invoke-virtual {v3, v1, v4}, Ljava/lang/String;->substring(II)Ljava/lang/String;

    move-result-object v5

    .line 688
    add-int/lit8 v4, v4, 0x1

    invoke-virtual {v3, v4}, Ljava/lang/String;->substring(I)Ljava/lang/String;

    move-result-object v3

    .line 690
    const-string v4, "HARDWARE"

    invoke-virtual {v4, v5}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v4

    if-eqz v4, :cond_1

    sget-object v4, Landroid/os/Build;->HARDWARE:Ljava/lang/String;

    goto :goto_1

    .line 691
    :cond_1
    const-string v4, "MODEL"

    invoke-virtual {v4, v5}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v4

    if-eqz v4, :cond_2

    sget-object v4, Landroid/os/Build;->MODEL:Ljava/lang/String;

    goto :goto_1

    .line 692
    :cond_2
    const-string v4, "BRAND"

    invoke-virtual {v4, v5}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v4

    if-eqz v4, :cond_3

    sget-object v4, Landroid/os/Build;->BRAND:Ljava/lang/String;

    goto :goto_1

    .line 693
    :cond_3
    const-string v4, "MANUFACTURER"

    invoke-virtual {v4, v5}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v4

    if-eqz v4, :cond_6

    sget-object v4, Landroid/os/Build;->MANUFACTURER:Ljava/lang/String;

    .line 695
    :goto_1
    if-eqz v4, :cond_5

    invoke-static {v3, v4}, Ljava/util/regex/Pattern;->matches(Ljava/lang/String;Ljava/lang/CharSequence;)Z

    move-result v3

    if-nez v3, :cond_4

    goto :goto_2

    .line 684
    :cond_4
    add-int/lit8 v2, v2, 0x1

    goto :goto_0

    .line 695
    :cond_5
    :goto_2
    return v1

    .line 694
    :cond_6
    return v1

    .line 697
    :cond_7
    const/4 p0, 0x1

    return p0
.end method

.method public static onEditorChanged(Landroid/view/inputmethod/EditorInfo;)V
    .locals 1

    .line 150
    invoke-static {}, Lcom/google/android/inputmethod/pinyin/ClipboardPanelCompat;->service()Landroid/inputmethodservice/InputMethodService;

    move-result-object v0

    if-nez v0, :cond_0

    return-void

    .line 151
    :cond_0
    invoke-static {}, Lcom/google/android/inputmethod/pinyin/ClipboardPanelCompat;->isShowing()Z

    move-result v0

    if-eqz v0, :cond_1

    .line 152
    invoke-static {}, Lcom/google/android/inputmethod/pinyin/ClipboardPanelCompat;->hide()Z

    .line 153
    return-void

    .line 155
    :cond_1
    invoke-static {p0}, Lcom/google/android/inputmethod/pinyin/SensitiveClipboardCompat;->isPasswordEditor(Landroid/view/inputmethod/EditorInfo;)Z

    move-result p0

    .line 156
    sget-boolean v0, Lcom/google/android/inputmethod/pinyin/ClipboardPanelCompat;->masked:Z

    if-eq p0, v0, :cond_2

    .line 157
    sput-boolean p0, Lcom/google/android/inputmethod/pinyin/ClipboardPanelCompat;->masked:Z

    .line 158
    sget-object p0, Lcom/google/android/inputmethod/pinyin/ClipboardPanelCompat;->revealed:Ljava/util/Set;

    invoke-interface {p0}, Ljava/util/Set;->clear()V

    .line 160
    :cond_2
    return-void
.end method

.method private static performSystemTap(Landroid/view/View;)V
    .locals 2

    .line 607
    const/4 v0, 0x3

    const/4 v1, 0x1

    invoke-virtual {p0, v0, v1}, Landroid/view/View;->performHapticFeedback(II)Z

    .line 609
    return-void
.end method

.method private static playKeyFeedback(Landroid/view/View;)V
    .locals 6

    .line 577
    invoke-virtual {p0}, Landroid/view/View;->getContext()Landroid/content/Context;

    move-result-object v0

    .line 578
    nop

    .line 579
    invoke-static {v0}, Lcom/google/android/inputmethod/pinyin/ClipboardPanelCompat;->isUserLocked(Landroid/content/Context;)Z

    move-result v1

    const/4 v2, 0x0

    if-nez v1, :cond_0

    .line 580
    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    .line 581
    invoke-virtual {v0}, Landroid/content/Context;->getPackageName()Ljava/lang/String;

    move-result-object v3

    invoke-virtual {v1, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    const-string v3, "_preferences"

    invoke-virtual {v1, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    .line 580
    invoke-virtual {v0, v1, v2}, Landroid/content/Context;->getSharedPreferences(Ljava/lang/String;I)Landroid/content/SharedPreferences;

    move-result-object v1

    goto :goto_0

    .line 579
    :cond_0
    const/4 v1, 0x0

    .line 583
    :goto_0
    const-string v3, "enable_sound_on_keypress"

    invoke-static {v1, v3, v2}, Lcom/google/android/inputmethod/pinyin/ClipboardPanelCompat;->getBoolean(Landroid/content/SharedPreferences;Ljava/lang/String;Z)Z

    move-result v3

    if-eqz v3, :cond_1

    .line 584
    const-string v3, "audio"

    invoke-virtual {v0, v3}, Landroid/content/Context;->getSystemService(Ljava/lang/String;)Ljava/lang/Object;

    move-result-object v3

    check-cast v3, Landroid/media/AudioManager;

    .line 585
    if-eqz v3, :cond_1

    .line 586
    invoke-static {v0, v1}, Lcom/google/android/inputmethod/pinyin/ClipboardPanelCompat;->soundVolume(Landroid/content/Context;Landroid/content/SharedPreferences;)F

    move-result v4

    invoke-virtual {v3, v2, v4}, Landroid/media/AudioManager;->playSoundEffect(IF)V

    .line 589
    :cond_1
    const-string v3, "enable_vibrate_on_keypress"

    const/4 v4, 0x1

    invoke-static {v1, v3, v4}, Lcom/google/android/inputmethod/pinyin/ClipboardPanelCompat;->getBoolean(Landroid/content/SharedPreferences;Ljava/lang/String;Z)Z

    move-result v3

    if-nez v3, :cond_2

    return-void

    .line 590
    :cond_2
    invoke-static {v0}, Lcom/google/android/inputmethod/pinyin/ClipboardPanelCompat;->defaultVibrationDuration(Landroid/content/Context;)I

    move-result v3

    .line 591
    invoke-static {v0, v1, v3}, Lcom/google/android/inputmethod/pinyin/ClipboardPanelCompat;->vibrationDuration(Landroid/content/Context;Landroid/content/SharedPreferences;I)I

    move-result v1

    .line 592
    if-eq v1, v3, :cond_3

    const/4 v2, 0x1

    .line 593
    :cond_3
    sget v4, Landroid/os/Build$VERSION;->SDK_INT:I

    const/16 v5, 0x1a

    if-ge v4, v5, :cond_4

    if-nez v2, :cond_4

    return-void

    .line 594
    :cond_4
    const-string v4, "vibrator"

    invoke-virtual {v0, v4}, Landroid/content/Context;->getSystemService(Ljava/lang/String;)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Landroid/os/Vibrator;

    .line 595
    if-nez v0, :cond_5

    .line 596
    invoke-static {p0}, Lcom/google/android/inputmethod/pinyin/ClipboardPanelCompat;->performSystemTap(Landroid/view/View;)V

    .line 597
    return-void

    .line 599
    :cond_5
    const/4 v4, -0x1

    if-ne v3, v4, :cond_6

    if-nez v2, :cond_6

    .line 600
    invoke-static {p0}, Lcom/google/android/inputmethod/pinyin/ClipboardPanelCompat;->performSystemTap(Landroid/view/View;)V

    goto :goto_1

    .line 601
    :cond_6
    if-lez v1, :cond_7

    .line 602
    int-to-long v1, v1

    invoke-virtual {v0, v1, v2}, Landroid/os/Vibrator;->vibrate(J)V

    .line 604
    :cond_7
    :goto_1
    return-void
.end method

.method private static rebuildHeader(Landroid/content/Context;)V
    .locals 11

    .line 440
    sget-object v0, Lcom/google/android/inputmethod/pinyin/ClipboardPanelCompat;->header:Landroid/widget/FrameLayout;

    invoke-virtual {v0}, Landroid/widget/FrameLayout;->removeAllViews()V

    .line 441
    new-instance v0, Landroid/widget/LinearLayout;

    invoke-direct {v0, p0}, Landroid/widget/LinearLayout;-><init>(Landroid/content/Context;)V

    .line 442
    const/4 v1, 0x0

    invoke-virtual {v0, v1}, Landroid/widget/LinearLayout;->setOrientation(I)V

    .line 443
    const/16 v2, 0x10

    invoke-virtual {v0, v2}, Landroid/widget/LinearLayout;->setGravity(I)V

    .line 444
    new-instance v3, Landroid/widget/FrameLayout$LayoutParams;

    const/4 v4, -0x2

    invoke-direct {v3, v4, v4}, Landroid/widget/FrameLayout$LayoutParams;-><init>(II)V

    .line 446
    const v5, 0x800013

    iput v5, v3, Landroid/widget/FrameLayout$LayoutParams;->gravity:I

    .line 447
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

    .line 448
    sget-object v5, Lcom/google/android/inputmethod/pinyin/ClipboardPanelCompat;->header:Landroid/widget/FrameLayout;

    invoke-virtual {v5, v0, v3}, Landroid/widget/FrameLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    .line 450
    sget-boolean v3, Lcom/google/android/inputmethod/pinyin/ClipboardPanelCompat;->deleteMode:Z

    const/high16 v5, 0x40c00000    # 6.0f

    const v6, 0x800015

    const/16 v7, 0xa

    const/16 v8, 0x28

    const/high16 v9, 0x42200000    # 40.0f

    if-eqz v3, :cond_2

    .line 451
    nop

    .line 452
    invoke-static {p0}, Lcom/google/android/inputmethod/pinyin/ClipboardPanelCompat;->textColor(Landroid/content/Context;)I

    move-result v3

    .line 451
    const-string v10, "ic_clipboard_panel_back"

    invoke-static {p0, v10, v3, v8, v7}, Lcom/google/android/inputmethod/pinyin/ClipboardPanelCompat;->iconButton(Landroid/content/Context;Ljava/lang/String;III)Landroid/widget/ImageButton;

    move-result-object v3

    .line 453
    new-instance v7, Lcom/google/android/inputmethod/pinyin/ClipboardPanelCompat$5;

    invoke-direct {v7}, Lcom/google/android/inputmethod/pinyin/ClipboardPanelCompat$5;-><init>()V

    invoke-static {v3, v7}, Lcom/google/android/inputmethod/pinyin/ClipboardPanelCompat;->bindClick(Landroid/view/View;Landroid/view/View$OnClickListener;)V

    .line 458
    new-instance v7, Landroid/widget/LinearLayout$LayoutParams;

    invoke-static {p0, v9}, Lcom/google/android/inputmethod/pinyin/ClipboardPanelCompat;->dp(Landroid/content/Context;F)I

    move-result v8

    invoke-static {p0, v9}, Lcom/google/android/inputmethod/pinyin/ClipboardPanelCompat;->dp(Landroid/content/Context;F)I

    move-result v9

    invoke-direct {v7, v8, v9}, Landroid/widget/LinearLayout$LayoutParams;-><init>(II)V

    invoke-virtual {v0, v3, v7}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    .line 459
    sget-object v3, Lcom/google/android/inputmethod/pinyin/ClipboardPanelCompat;->selected:Ljava/util/Set;

    .line 460
    invoke-interface {v3}, Ljava/util/Set;->size()I

    move-result v3

    const-string v7, "clipboard_panel_selected_count"

    invoke-static {p0, v7, v3}, Lcom/google/android/inputmethod/pinyin/ClipboardPanelCompat;->formatted(Landroid/content/Context;Ljava/lang/String;I)Ljava/lang/String;

    move-result-object v3

    .line 459
    invoke-static {p0, v3}, Lcom/google/android/inputmethod/pinyin/ClipboardPanelCompat;->headerTitle(Landroid/content/Context;Ljava/lang/String;)Landroid/widget/TextView;

    move-result-object v3

    invoke-virtual {v0, v3}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V

    .line 462
    new-instance v0, Landroid/widget/LinearLayout;

    invoke-direct {v0, p0}, Landroid/widget/LinearLayout;-><init>(Landroid/content/Context;)V

    .line 463
    invoke-virtual {v0, v1}, Landroid/widget/LinearLayout;->setOrientation(I)V

    .line 464
    invoke-virtual {v0, v2}, Landroid/widget/LinearLayout;->setGravity(I)V

    .line 466
    const-string v1, "clipboard_panel_clear_all"

    invoke-static {p0, v1}, Lcom/google/android/inputmethod/pinyin/ClipboardPanelCompat;->text(Landroid/content/Context;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v1

    .line 467
    invoke-static {p0}, Lcom/google/android/inputmethod/pinyin/ClipboardPanelCompat;->secondaryColor(Landroid/content/Context;)I

    move-result v2

    .line 466
    invoke-static {p0, v1, v2}, Lcom/google/android/inputmethod/pinyin/ClipboardPanelCompat;->headerText(Landroid/content/Context;Ljava/lang/String;I)Landroid/widget/TextView;

    move-result-object v1

    .line 468
    new-instance v2, Lcom/google/android/inputmethod/pinyin/ClipboardPanelCompat$6;

    invoke-direct {v2}, Lcom/google/android/inputmethod/pinyin/ClipboardPanelCompat$6;-><init>()V

    invoke-static {v1, v2}, Lcom/google/android/inputmethod/pinyin/ClipboardPanelCompat;->bindClick(Landroid/view/View;Landroid/view/View$OnClickListener;)V

    .line 473
    invoke-virtual {v0, v1}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V

    .line 475
    const-string v1, "clipboard_panel_done"

    invoke-static {p0, v1}, Lcom/google/android/inputmethod/pinyin/ClipboardPanelCompat;->text(Landroid/content/Context;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v1

    .line 476
    invoke-static {p0}, Lcom/google/android/inputmethod/pinyin/ClipboardPanelCompat;->textColor(Landroid/content/Context;)I

    move-result v2

    .line 475
    invoke-static {p0, v1, v2}, Lcom/google/android/inputmethod/pinyin/ClipboardPanelCompat;->headerText(Landroid/content/Context;Ljava/lang/String;I)Landroid/widget/TextView;

    move-result-object v1

    .line 477
    sget-object v2, Lcom/google/android/inputmethod/pinyin/ClipboardPanelCompat;->selected:Ljava/util/Set;

    invoke-interface {v2}, Ljava/util/Set;->isEmpty()Z

    move-result v2

    xor-int/lit8 v2, v2, 0x1

    invoke-virtual {v1, v2}, Landroid/widget/TextView;->setEnabled(Z)V

    .line 478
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

    .line 479
    new-instance v2, Lcom/google/android/inputmethod/pinyin/ClipboardPanelCompat$7;

    invoke-direct {v2}, Lcom/google/android/inputmethod/pinyin/ClipboardPanelCompat$7;-><init>()V

    invoke-static {v1, v2}, Lcom/google/android/inputmethod/pinyin/ClipboardPanelCompat;->bindClick(Landroid/view/View;Landroid/view/View$OnClickListener;)V

    .line 488
    invoke-virtual {v0, v1}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V

    .line 490
    new-instance v1, Landroid/widget/FrameLayout$LayoutParams;

    invoke-direct {v1, v4, v4}, Landroid/widget/FrameLayout$LayoutParams;-><init>(II)V

    .line 492
    iput v6, v1, Landroid/widget/FrameLayout$LayoutParams;->gravity:I

    .line 493
    invoke-static {p0, v5}, Lcom/google/android/inputmethod/pinyin/ClipboardPanelCompat;->dp(Landroid/content/Context;F)I

    move-result p0

    iput p0, v1, Landroid/widget/FrameLayout$LayoutParams;->rightMargin:I

    .line 494
    sget-object p0, Lcom/google/android/inputmethod/pinyin/ClipboardPanelCompat;->header:Landroid/widget/FrameLayout;

    invoke-virtual {p0, v0, v1}, Landroid/widget/FrameLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    .line 495
    return-void

    .line 498
    :cond_2
    const-string v1, "ic_access_point_clipboard"

    invoke-static {p0}, Lcom/google/android/inputmethod/pinyin/ClipboardPanelCompat;->secondaryColor(Landroid/content/Context;)I

    move-result v2

    invoke-static {p0, v1, v2}, Lcom/google/android/inputmethod/pinyin/ClipboardPanelCompat;->iconView(Landroid/content/Context;Ljava/lang/String;I)Landroid/widget/ImageView;

    move-result-object v1

    .line 499
    new-instance v2, Landroid/widget/LinearLayout$LayoutParams;

    .line 500
    const/high16 v3, 0x41a00000    # 20.0f

    invoke-static {p0, v3}, Lcom/google/android/inputmethod/pinyin/ClipboardPanelCompat;->dp(Landroid/content/Context;F)I

    move-result v4

    invoke-static {p0, v3}, Lcom/google/android/inputmethod/pinyin/ClipboardPanelCompat;->dp(Landroid/content/Context;F)I

    move-result v3

    invoke-direct {v2, v4, v3}, Landroid/widget/LinearLayout$LayoutParams;-><init>(II)V

    .line 501
    const/high16 v3, 0x41200000    # 10.0f

    invoke-static {p0, v3}, Lcom/google/android/inputmethod/pinyin/ClipboardPanelCompat;->dp(Landroid/content/Context;F)I

    move-result v3

    invoke-virtual {v2, v3}, Landroid/widget/LinearLayout$LayoutParams;->setMarginEnd(I)V

    .line 502
    invoke-virtual {v0, v1, v2}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    .line 503
    const-string v1, "clipboard_panel_title"

    invoke-static {p0, v1}, Lcom/google/android/inputmethod/pinyin/ClipboardPanelCompat;->text(Landroid/content/Context;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v1

    invoke-static {p0, v1}, Lcom/google/android/inputmethod/pinyin/ClipboardPanelCompat;->headerTitle(Landroid/content/Context;Ljava/lang/String;)Landroid/widget/TextView;

    move-result-object v1

    invoke-virtual {v0, v1}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V

    .line 505
    nop

    .line 506
    invoke-static {p0}, Lcom/google/android/inputmethod/pinyin/ClipboardPanelCompat;->secondaryColor(Landroid/content/Context;)I

    move-result v0

    .line 505
    const-string v1, "ic_clipboard_panel_trash"

    invoke-static {p0, v1, v0, v8, v7}, Lcom/google/android/inputmethod/pinyin/ClipboardPanelCompat;->iconButton(Landroid/content/Context;Ljava/lang/String;III)Landroid/widget/ImageButton;

    move-result-object v0

    .line 507
    new-instance v1, Lcom/google/android/inputmethod/pinyin/ClipboardPanelCompat$8;

    invoke-direct {v1}, Lcom/google/android/inputmethod/pinyin/ClipboardPanelCompat$8;-><init>()V

    invoke-static {v0, v1}, Lcom/google/android/inputmethod/pinyin/ClipboardPanelCompat;->bindClick(Landroid/view/View;Landroid/view/View$OnClickListener;)V

    .line 516
    new-instance v1, Landroid/widget/FrameLayout$LayoutParams;

    .line 517
    invoke-static {p0, v9}, Lcom/google/android/inputmethod/pinyin/ClipboardPanelCompat;->dp(Landroid/content/Context;F)I

    move-result v2

    invoke-static {p0, v9}, Lcom/google/android/inputmethod/pinyin/ClipboardPanelCompat;->dp(Landroid/content/Context;F)I

    move-result v3

    invoke-direct {v1, v2, v3}, Landroid/widget/FrameLayout$LayoutParams;-><init>(II)V

    .line 518
    iput v6, v1, Landroid/widget/FrameLayout$LayoutParams;->gravity:I

    .line 519
    const/high16 v2, 0x42780000    # 62.0f

    invoke-static {p0, v2}, Lcom/google/android/inputmethod/pinyin/ClipboardPanelCompat;->dp(Landroid/content/Context;F)I

    move-result v2

    iput v2, v1, Landroid/widget/FrameLayout$LayoutParams;->rightMargin:I

    .line 520
    sget-object v2, Lcom/google/android/inputmethod/pinyin/ClipboardPanelCompat;->header:Landroid/widget/FrameLayout;

    invoke-virtual {v2, v0, v1}, Landroid/widget/FrameLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    .line 522
    nop

    .line 523
    invoke-static {p0}, Lcom/google/android/inputmethod/pinyin/ClipboardPanelCompat;->textColor(Landroid/content/Context;)I

    move-result v1

    .line 522
    const-string v2, "ic_clipboard_panel_close"

    invoke-static {p0, v2, v1, v8, v7}, Lcom/google/android/inputmethod/pinyin/ClipboardPanelCompat;->iconButton(Landroid/content/Context;Ljava/lang/String;III)Landroid/widget/ImageButton;

    move-result-object v1

    .line 524
    new-instance v2, Lcom/google/android/inputmethod/pinyin/ClipboardPanelCompat$9;

    invoke-direct {v2}, Lcom/google/android/inputmethod/pinyin/ClipboardPanelCompat$9;-><init>()V

    invoke-static {v1, v2}, Lcom/google/android/inputmethod/pinyin/ClipboardPanelCompat;->bindClick(Landroid/view/View;Landroid/view/View$OnClickListener;)V

    .line 529
    new-instance v2, Landroid/widget/FrameLayout$LayoutParams;

    .line 530
    invoke-static {p0, v9}, Lcom/google/android/inputmethod/pinyin/ClipboardPanelCompat;->dp(Landroid/content/Context;F)I

    move-result v3

    invoke-static {p0, v9}, Lcom/google/android/inputmethod/pinyin/ClipboardPanelCompat;->dp(Landroid/content/Context;F)I

    move-result v4

    invoke-direct {v2, v3, v4}, Landroid/widget/FrameLayout$LayoutParams;-><init>(II)V

    .line 531
    iput v6, v2, Landroid/widget/FrameLayout$LayoutParams;->gravity:I

    .line 532
    invoke-static {p0, v5}, Lcom/google/android/inputmethod/pinyin/ClipboardPanelCompat;->dp(Landroid/content/Context;F)I

    move-result p0

    iput p0, v2, Landroid/widget/FrameLayout$LayoutParams;->rightMargin:I

    .line 533
    sget-object p0, Lcom/google/android/inputmethod/pinyin/ClipboardPanelCompat;->header:Landroid/widget/FrameLayout;

    invoke-virtual {p0, v1, v2}, Landroid/widget/FrameLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    .line 534
    invoke-static {v1, v0}, Lcom/google/android/inputmethod/pinyin/ClipboardPanelCompat;->alignHeaderTrailing(Landroid/view/View;Landroid/view/View;)V

    .line 535
    return-void
.end method

.method private static refresh(Landroid/content/Context;)V
    .locals 8

    .line 383
    sget-object v0, Lcom/google/android/inputmethod/pinyin/ClipboardPanelCompat;->listContainer:Landroid/widget/LinearLayout;

    if-eqz v0, :cond_d

    sget-object v0, Lcom/google/android/inputmethod/pinyin/ClipboardPanelCompat;->header:Landroid/widget/FrameLayout;

    if-eqz v0, :cond_d

    sget-object v0, Lcom/google/android/inputmethod/pinyin/ClipboardPanelCompat;->emptyView:Landroid/view/View;

    if-nez v0, :cond_0

    goto/16 :goto_4

    .line 384
    :cond_0
    invoke-static {}, Lcom/google/android/inputmethod/pinyin/ClipboardPanelCompat;->service()Landroid/inputmethodservice/InputMethodService;

    move-result-object v0

    .line 385
    if-eqz v0, :cond_1

    .line 386
    nop

    .line 387
    invoke-virtual {v0}, Landroid/inputmethodservice/InputMethodService;->getCurrentInputEditorInfo()Landroid/view/inputmethod/EditorInfo;

    move-result-object v0

    .line 386
    invoke-static {v0}, Lcom/google/android/inputmethod/pinyin/SensitiveClipboardCompat;->isPasswordEditor(Landroid/view/inputmethod/EditorInfo;)Z

    move-result v0

    .line 388
    sget-boolean v1, Lcom/google/android/inputmethod/pinyin/ClipboardPanelCompat;->masked:Z

    if-eq v0, v1, :cond_1

    .line 389
    sput-boolean v0, Lcom/google/android/inputmethod/pinyin/ClipboardPanelCompat;->masked:Z

    .line 390
    sget-object v0, Lcom/google/android/inputmethod/pinyin/ClipboardPanelCompat;->revealed:Ljava/util/Set;

    invoke-interface {v0}, Ljava/util/Set;->clear()V

    .line 393
    :cond_1
    const/4 v0, 0x0

    sput-boolean v0, Lcom/google/android/inputmethod/pinyin/ClipboardPanelCompat;->confirmingClear:Z

    .line 394
    invoke-static {}, Lcom/google/android/inputmethod/pinyin/ClipboardHistoryCompat;->snapshot()Ljava/util/List;

    move-result-object v1

    .line 395
    new-instance v2, Ljava/util/HashSet;

    invoke-direct {v2}, Ljava/util/HashSet;-><init>()V

    .line 396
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

    .line 397
    :cond_2
    sget-object v3, Lcom/google/android/inputmethod/pinyin/ClipboardPanelCompat;->selected:Ljava/util/Set;

    invoke-interface {v3, v2}, Ljava/util/Set;->retainAll(Ljava/util/Collection;)Z

    .line 398
    sget-object v3, Lcom/google/android/inputmethod/pinyin/ClipboardPanelCompat;->revealed:Ljava/util/Set;

    invoke-interface {v3, v2}, Ljava/util/Set;->retainAll(Ljava/util/Collection;)Z

    .line 399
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

    .line 400
    sput-wide v5, Lcom/google/android/inputmethod/pinyin/ClipboardPanelCompat;->menuEntryId:J

    .line 402
    :cond_3
    invoke-interface {v1}, Ljava/util/List;->isEmpty()Z

    move-result v2

    .line 403
    if-eqz v2, :cond_4

    .line 404
    sput-boolean v0, Lcom/google/android/inputmethod/pinyin/ClipboardPanelCompat;->deleteMode:Z

    .line 405
    sget-object v3, Lcom/google/android/inputmethod/pinyin/ClipboardPanelCompat;->selected:Ljava/util/Set;

    invoke-interface {v3}, Ljava/util/Set;->clear()V

    .line 406
    sput-wide v5, Lcom/google/android/inputmethod/pinyin/ClipboardPanelCompat;->menuEntryId:J

    .line 408
    :cond_4
    sget-object v3, Lcom/google/android/inputmethod/pinyin/ClipboardPanelCompat;->listScroll:Landroid/widget/ScrollView;

    if-eqz v3, :cond_5

    sget-object v3, Lcom/google/android/inputmethod/pinyin/ClipboardPanelCompat;->listScroll:Landroid/widget/ScrollView;

    invoke-virtual {v3}, Landroid/widget/ScrollView;->getScrollY()I

    move-result v3

    goto :goto_1

    :cond_5
    const/4 v3, 0x0

    .line 409
    :goto_1
    invoke-static {p0}, Lcom/google/android/inputmethod/pinyin/ClipboardPanelCompat;->rebuildHeader(Landroid/content/Context;)V

    .line 410
    sget-object v4, Lcom/google/android/inputmethod/pinyin/ClipboardPanelCompat;->overlay:Landroid/widget/FrameLayout;

    if-eqz v4, :cond_6

    sget-object v4, Lcom/google/android/inputmethod/pinyin/ClipboardPanelCompat;->overlay:Landroid/widget/FrameLayout;

    invoke-virtual {v4}, Landroid/widget/FrameLayout;->removeAllViews()V

    .line 411
    :cond_6
    const/4 v4, 0x0

    sput-object v4, Lcom/google/android/inputmethod/pinyin/ClipboardPanelCompat;->pendingMenuAnchor:Landroid/view/View;

    .line 412
    sput-object v4, Lcom/google/android/inputmethod/pinyin/ClipboardPanelCompat;->pendingMenuEntry:Lcom/google/android/inputmethod/pinyin/ClipboardHistoryCompat$Entry;

    .line 413
    sget-object v5, Lcom/google/android/inputmethod/pinyin/ClipboardPanelCompat;->listContainer:Landroid/widget/LinearLayout;

    invoke-virtual {v5}, Landroid/widget/LinearLayout;->removeAllViews()V

    .line 414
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

    .line 415
    :cond_8
    sget-object v5, Lcom/google/android/inputmethod/pinyin/ClipboardPanelCompat;->emptyView:Landroid/view/View;

    if-eqz v2, :cond_9

    goto :goto_3

    :cond_9
    const/16 v0, 0x8

    :goto_3
    invoke-virtual {v5, v0}, Landroid/view/View;->setVisibility(I)V

    .line 416
    if-eqz v2, :cond_a

    return-void

    .line 417
    :cond_a
    invoke-static {p0, v1}, Lcom/google/android/inputmethod/pinyin/ClipboardPanelCompat;->buildSections(Landroid/content/Context;Ljava/util/List;)V

    .line 418
    sget-object v0, Lcom/google/android/inputmethod/pinyin/ClipboardPanelCompat;->listScroll:Landroid/widget/ScrollView;

    if-eqz v0, :cond_b

    if-lez v3, :cond_b

    .line 419
    sget-object v0, Lcom/google/android/inputmethod/pinyin/ClipboardPanelCompat;->listScroll:Landroid/widget/ScrollView;

    new-instance v1, Lcom/google/android/inputmethod/pinyin/ClipboardPanelCompat$3;

    invoke-direct {v1, v3}, Lcom/google/android/inputmethod/pinyin/ClipboardPanelCompat$3;-><init>(I)V

    invoke-virtual {v0, v1}, Landroid/widget/ScrollView;->post(Ljava/lang/Runnable;)Z

    .line 425
    :cond_b
    sget-object v0, Lcom/google/android/inputmethod/pinyin/ClipboardPanelCompat;->pendingMenuAnchor:Landroid/view/View;

    .line 426
    sget-object v1, Lcom/google/android/inputmethod/pinyin/ClipboardPanelCompat;->pendingMenuEntry:Lcom/google/android/inputmethod/pinyin/ClipboardHistoryCompat$Entry;

    .line 427
    sput-object v4, Lcom/google/android/inputmethod/pinyin/ClipboardPanelCompat;->pendingMenuAnchor:Landroid/view/View;

    .line 428
    sput-object v4, Lcom/google/android/inputmethod/pinyin/ClipboardPanelCompat;->pendingMenuEntry:Lcom/google/android/inputmethod/pinyin/ClipboardHistoryCompat$Entry;

    .line 429
    if-eqz v0, :cond_c

    if-eqz v1, :cond_c

    sget-boolean v2, Lcom/google/android/inputmethod/pinyin/ClipboardPanelCompat;->deleteMode:Z

    if-nez v2, :cond_c

    .line 430
    nop

    .line 431
    new-instance v2, Lcom/google/android/inputmethod/pinyin/ClipboardPanelCompat$4;

    invoke-direct {v2, p0, v0, v1}, Lcom/google/android/inputmethod/pinyin/ClipboardPanelCompat$4;-><init>(Landroid/content/Context;Landroid/view/View;Lcom/google/android/inputmethod/pinyin/ClipboardHistoryCompat$Entry;)V

    invoke-virtual {v0, v2}, Landroid/view/View;->post(Ljava/lang/Runnable;)Z

    .line 437
    :cond_c
    return-void

    .line 383
    :cond_d
    :goto_4
    return-void
.end method

.method private static removePanel()V
    .locals 5

    .line 256
    sget-object v0, Lcom/google/android/inputmethod/pinyin/ClipboardPanelCompat;->trackedArea:Landroid/view/View;

    if-eqz v0, :cond_0

    sget-object v0, Lcom/google/android/inputmethod/pinyin/ClipboardPanelCompat;->areaLayoutListener:Landroid/view/View$OnLayoutChangeListener;

    if-eqz v0, :cond_0

    .line 257
    sget-object v0, Lcom/google/android/inputmethod/pinyin/ClipboardPanelCompat;->trackedArea:Landroid/view/View;

    sget-object v1, Lcom/google/android/inputmethod/pinyin/ClipboardPanelCompat;->areaLayoutListener:Landroid/view/View$OnLayoutChangeListener;

    invoke-virtual {v0, v1}, Landroid/view/View;->removeOnLayoutChangeListener(Landroid/view/View$OnLayoutChangeListener;)V

    .line 259
    :cond_0
    const/4 v0, 0x0

    sput-object v0, Lcom/google/android/inputmethod/pinyin/ClipboardPanelCompat;->trackedArea:Landroid/view/View;

    .line 260
    sget-object v1, Lcom/google/android/inputmethod/pinyin/ClipboardPanelCompat;->panel:Landroid/view/View;

    if-eqz v1, :cond_1

    sget-object v1, Lcom/google/android/inputmethod/pinyin/ClipboardPanelCompat;->host:Landroid/view/View;

    if-eqz v1, :cond_1

    sget-object v1, Lcom/google/android/inputmethod/pinyin/ClipboardPanelCompat;->panel:Landroid/view/View;

    invoke-virtual {v1}, Landroid/view/View;->getParent()Landroid/view/ViewParent;

    move-result-object v1

    sget-object v2, Lcom/google/android/inputmethod/pinyin/ClipboardPanelCompat;->host:Landroid/view/View;

    if-ne v1, v2, :cond_1

    .line 261
    sget-object v1, Lcom/google/android/inputmethod/pinyin/ClipboardPanelCompat;->host:Landroid/view/View;

    check-cast v1, Landroid/view/ViewGroup;

    sget-object v2, Lcom/google/android/inputmethod/pinyin/ClipboardPanelCompat;->panel:Landroid/view/View;

    invoke-virtual {v1, v2}, Landroid/view/ViewGroup;->removeView(Landroid/view/View;)V

    .line 263
    :cond_1
    sput-object v0, Lcom/google/android/inputmethod/pinyin/ClipboardPanelCompat;->panel:Landroid/view/View;

    .line 264
    sput-object v0, Lcom/google/android/inputmethod/pinyin/ClipboardPanelCompat;->host:Landroid/view/View;

    .line 265
    sput-object v0, Lcom/google/android/inputmethod/pinyin/ClipboardPanelCompat;->overlay:Landroid/widget/FrameLayout;

    .line 266
    sput-object v0, Lcom/google/android/inputmethod/pinyin/ClipboardPanelCompat;->header:Landroid/widget/FrameLayout;

    .line 267
    sput-object v0, Lcom/google/android/inputmethod/pinyin/ClipboardPanelCompat;->listContainer:Landroid/widget/LinearLayout;

    .line 268
    sput-object v0, Lcom/google/android/inputmethod/pinyin/ClipboardPanelCompat;->listScroll:Landroid/widget/ScrollView;

    .line 269
    sput-object v0, Lcom/google/android/inputmethod/pinyin/ClipboardPanelCompat;->emptyView:Landroid/view/View;

    .line 270
    const-wide/16 v1, 0x0

    sput-wide v1, Lcom/google/android/inputmethod/pinyin/ClipboardPanelCompat;->menuEntryId:J

    .line 271
    const/4 v1, 0x0

    sput-boolean v1, Lcom/google/android/inputmethod/pinyin/ClipboardPanelCompat;->deleteMode:Z

    .line 272
    sput-boolean v1, Lcom/google/android/inputmethod/pinyin/ClipboardPanelCompat;->confirmingClear:Z

    .line 273
    sget-object v2, Lcom/google/android/inputmethod/pinyin/ClipboardPanelCompat;->selected:Ljava/util/Set;

    invoke-interface {v2}, Ljava/util/Set;->clear()V

    .line 274
    sget-object v2, Lcom/google/android/inputmethod/pinyin/ClipboardPanelCompat;->revealed:Ljava/util/Set;

    invoke-interface {v2}, Ljava/util/Set;->clear()V

    .line 275
    sput-object v0, Lcom/google/android/inputmethod/pinyin/ClipboardPanelCompat;->pendingMenuAnchor:Landroid/view/View;

    .line 276
    sput-object v0, Lcom/google/android/inputmethod/pinyin/ClipboardPanelCompat;->pendingMenuEntry:Lcom/google/android/inputmethod/pinyin/ClipboardHistoryCompat$Entry;

    .line 277
    sget-object v2, Lcom/google/android/inputmethod/pinyin/ClipboardPanelCompat;->hiddenAutofillHost:Landroid/view/View;

    if-eqz v2, :cond_2

    .line 279
    :try_start_0
    sget-object v2, Lcom/google/android/inputmethod/pinyin/ClipboardPanelCompat;->hiddenAutofillHost:Landroid/view/View;

    sget v3, Lcom/google/android/inputmethod/pinyin/ClipboardPanelCompat;->hiddenAutofillVisibility:I

    invoke-virtual {v2, v3}, Landroid/view/View;->setVisibility(I)V
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    .line 282
    goto :goto_0

    .line 280
    :catchall_0
    move-exception v2

    .line 281
    const-string v3, "ClipboardPanel"

    const-string v4, "restore autofill host failed"

    invoke-static {v3, v4, v2}, Landroid/util/Log;->w(Ljava/lang/String;Ljava/lang/String;Ljava/lang/Throwable;)I

    .line 283
    :goto_0
    sput-object v0, Lcom/google/android/inputmethod/pinyin/ClipboardPanelCompat;->hiddenAutofillHost:Landroid/view/View;

    .line 285
    :cond_2
    sput-object v0, Lcom/google/android/inputmethod/pinyin/ClipboardPanelCompat;->colorContext:Landroid/content/Context;

    .line 286
    sput v1, Lcom/google/android/inputmethod/pinyin/ClipboardPanelCompat;->cachedTextColor:I

    .line 287
    return-void
.end method

.method private static sampleSurface(Landroid/graphics/drawable/Drawable;I)I
    .locals 4

    .line 1334
    :try_start_0
    instance-of v0, p0, Landroid/graphics/drawable/ColorDrawable;

    if-eqz v0, :cond_0

    .line 1335
    check-cast p0, Landroid/graphics/drawable/ColorDrawable;

    invoke-virtual {p0}, Landroid/graphics/drawable/ColorDrawable;->getColor()I

    move-result p0

    return p0

    .line 1337
    :cond_0
    if-eqz p0, :cond_1

    .line 1338
    sget-object v0, Landroid/graphics/Bitmap$Config;->ARGB_8888:Landroid/graphics/Bitmap$Config;

    const/4 v1, 0x4

    invoke-static {v1, v1, v0}, Landroid/graphics/Bitmap;->createBitmap(IILandroid/graphics/Bitmap$Config;)Landroid/graphics/Bitmap;

    move-result-object v0

    .line 1339
    new-instance v2, Landroid/graphics/Canvas;

    invoke-direct {v2, v0}, Landroid/graphics/Canvas;-><init>(Landroid/graphics/Bitmap;)V

    .line 1340
    const/4 v3, 0x0

    invoke-virtual {p0, v3, v3, v1, v1}, Landroid/graphics/drawable/Drawable;->setBounds(IIII)V

    .line 1341
    invoke-virtual {p0, v2}, Landroid/graphics/drawable/Drawable;->draw(Landroid/graphics/Canvas;)V

    .line 1342
    const/4 p0, 0x2

    invoke-virtual {v0, p0, p0}, Landroid/graphics/Bitmap;->getPixel(II)I

    move-result p0

    .line 1343
    invoke-virtual {v0}, Landroid/graphics/Bitmap;->recycle()V
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    .line 1344
    return p0

    .line 1347
    :cond_1
    goto :goto_0

    .line 1346
    :catchall_0
    move-exception p0

    .line 1348
    :goto_0
    return p1
.end method

.method private static secondaryColor(Landroid/content/Context;)I
    .locals 1

    .line 1304
    invoke-static {p0}, Lcom/google/android/inputmethod/pinyin/ClipboardPanelCompat;->textColor(Landroid/content/Context;)I

    move-result p0

    const v0, 0x3f333333    # 0.7f

    invoke-static {p0, v0}, Lcom/google/android/inputmethod/pinyin/ClipboardPanelCompat;->withAlpha(IF)I

    move-result p0

    return p0
.end method

.method private static service()Landroid/inputmethodservice/InputMethodService;
    .locals 1

    .line 132
    sget-object v0, Lcom/google/android/inputmethod/pinyin/ClipboardPanelCompat;->serviceRef:Ljava/lang/ref/WeakReference;

    if-nez v0, :cond_0

    const/4 v0, 0x0

    goto :goto_0

    :cond_0
    sget-object v0, Lcom/google/android/inputmethod/pinyin/ClipboardPanelCompat;->serviceRef:Ljava/lang/ref/WeakReference;

    invoke-virtual {v0}, Ljava/lang/ref/WeakReference;->get()Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Landroid/inputmethodservice/InputMethodService;

    :goto_0
    return-object v0
.end method

.method public static show()Z
    .locals 10

    .line 163
    invoke-static {}, Lcom/google/android/inputmethod/pinyin/ClipboardPanelCompat;->service()Landroid/inputmethodservice/InputMethodService;

    move-result-object v0

    .line 164
    const/4 v1, 0x0

    if-nez v0, :cond_0

    return v1

    .line 165
    :cond_0
    invoke-virtual {v0}, Landroid/inputmethodservice/InputMethodService;->getWindow()Landroid/app/Dialog;

    move-result-object v2

    .line 166
    if-eqz v2, :cond_c

    invoke-virtual {v2}, Landroid/app/Dialog;->getWindow()Landroid/view/Window;

    move-result-object v3

    if-nez v3, :cond_1

    goto/16 :goto_4

    .line 167
    :cond_1
    invoke-virtual {v2}, Landroid/app/Dialog;->getWindow()Landroid/view/Window;

    move-result-object v2

    invoke-virtual {v2}, Landroid/view/Window;->getDecorView()Landroid/view/View;

    move-result-object v2

    .line 168
    if-nez v2, :cond_2

    return v1

    .line 169
    :cond_2
    invoke-static {v2}, Lcom/google/android/inputmethod/pinyin/ClipboardPanelCompat;->findKeyboardArea(Landroid/view/View;)Landroid/view/View;

    move-result-object v3

    .line 170
    if-eqz v3, :cond_b

    instance-of v4, v3, Landroid/view/ViewGroup;

    if-nez v4, :cond_3

    goto/16 :goto_3

    .line 171
    :cond_3
    invoke-virtual {v0}, Landroid/inputmethodservice/InputMethodService;->getCurrentInputConnection()Landroid/view/inputmethod/InputConnection;

    move-result-object v4

    .line 172
    invoke-virtual {v0}, Landroid/inputmethodservice/InputMethodService;->getCurrentInputEditorInfo()Landroid/view/inputmethod/EditorInfo;

    move-result-object v5

    invoke-static {v5}, Lcom/google/android/inputmethod/pinyin/SensitiveClipboardCompat;->isPasswordEditor(Landroid/view/inputmethod/EditorInfo;)Z

    move-result v5

    sput-boolean v5, Lcom/google/android/inputmethod/pinyin/ClipboardPanelCompat;->masked:Z

    .line 173
    if-nez v4, :cond_4

    sget-boolean v4, Lcom/google/android/inputmethod/pinyin/ClipboardPanelCompat;->masked:Z

    if-nez v4, :cond_4

    return v1

    .line 174
    :cond_4
    invoke-static {}, Lcom/google/android/inputmethod/pinyin/ClipboardPanelCompat;->removePanel()V

    .line 175
    invoke-static {v0}, Lcom/google/android/inputmethod/pinyin/ClipboardPanelCompat;->themedContext(Landroid/content/Context;)Landroid/content/Context;

    move-result-object v4

    .line 176
    invoke-static {v3}, Lcom/google/android/inputmethod/pinyin/ClipboardPanelCompat;->findKeyboardHolder(Landroid/view/View;)Landroid/view/View;

    move-result-object v5

    .line 177
    const/4 v6, 0x1

    if-eqz v5, :cond_5

    invoke-virtual {v5}, Landroid/view/View;->getVisibility()I

    move-result v7

    if-nez v7, :cond_5

    .line 178
    invoke-virtual {v5}, Landroid/view/View;->getWidth()I

    move-result v7

    if-lez v7, :cond_5

    invoke-virtual {v3}, Landroid/view/View;->getScaleX()F

    move-result v7

    const/high16 v8, 0x3f800000    # 1.0f

    cmpl-float v7, v7, v8

    if-nez v7, :cond_5

    invoke-virtual {v3}, Landroid/view/View;->getScaleY()F

    move-result v7

    cmpl-float v7, v7, v8

    if-nez v7, :cond_5

    const/4 v7, 0x1

    goto :goto_0

    :cond_5
    const/4 v7, 0x0

    .line 180
    :goto_0
    if-eqz v7, :cond_6

    .line 181
    new-instance v7, Landroid/widget/FrameLayout$LayoutParams;

    invoke-virtual {v5}, Landroid/view/View;->getWidth()I

    move-result v8

    invoke-virtual {v5}, Landroid/view/View;->getHeight()I

    move-result v9

    invoke-direct {v7, v8, v9}, Landroid/widget/FrameLayout$LayoutParams;-><init>(II)V

    .line 182
    invoke-virtual {v5}, Landroid/view/View;->getLeft()I

    move-result v8

    iput v8, v7, Landroid/widget/FrameLayout$LayoutParams;->leftMargin:I

    .line 183
    invoke-virtual {v5}, Landroid/view/View;->getTop()I

    move-result v8

    iput v8, v7, Landroid/widget/FrameLayout$LayoutParams;->topMargin:I

    .line 184
    invoke-virtual {v5}, Landroid/view/View;->getWidth()I

    move-result v5

    sput v5, Lcom/google/android/inputmethod/pinyin/ClipboardPanelCompat;->panelWidth:I

    goto :goto_2

    .line 186
    :cond_6
    new-instance v7, Landroid/widget/FrameLayout$LayoutParams;

    const/4 v5, -0x1

    invoke-direct {v7, v5, v5}, Landroid/widget/FrameLayout$LayoutParams;-><init>(II)V

    .line 188
    invoke-virtual {v3}, Landroid/view/View;->getWidth()I

    move-result v5

    if-lez v5, :cond_7

    invoke-virtual {v3}, Landroid/view/View;->getWidth()I

    move-result v5

    goto :goto_1

    .line 189
    :cond_7
    invoke-virtual {v0}, Landroid/inputmethodservice/InputMethodService;->getResources()Landroid/content/res/Resources;

    move-result-object v5

    invoke-virtual {v5}, Landroid/content/res/Resources;->getDisplayMetrics()Landroid/util/DisplayMetrics;

    move-result-object v5

    iget v5, v5, Landroid/util/DisplayMetrics;->widthPixels:I

    :goto_1
    sput v5, Lcom/google/android/inputmethod/pinyin/ClipboardPanelCompat;->panelWidth:I

    .line 191
    :goto_2
    invoke-static {v4, v3}, Lcom/google/android/inputmethod/pinyin/ClipboardPanelCompat;->buildPanel(Landroid/content/Context;Landroid/view/View;)Landroid/view/View;

    move-result-object v5

    .line 192
    move-object v8, v3

    check-cast v8, Landroid/view/ViewGroup;

    .line 193
    invoke-virtual {v8, v5, v7}, Landroid/view/ViewGroup;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    .line 194
    sput-object v3, Lcom/google/android/inputmethod/pinyin/ClipboardPanelCompat;->host:Landroid/view/View;

    .line 195
    sput-object v5, Lcom/google/android/inputmethod/pinyin/ClipboardPanelCompat;->panel:Landroid/view/View;

    .line 196
    sput-object v3, Lcom/google/android/inputmethod/pinyin/ClipboardPanelCompat;->trackedArea:Landroid/view/View;

    .line 197
    sget-object v5, Lcom/google/android/inputmethod/pinyin/ClipboardPanelCompat;->areaLayoutListener:Landroid/view/View$OnLayoutChangeListener;

    if-nez v5, :cond_8

    .line 198
    new-instance v5, Lcom/google/android/inputmethod/pinyin/ClipboardPanelCompat$2;

    invoke-direct {v5}, Lcom/google/android/inputmethod/pinyin/ClipboardPanelCompat$2;-><init>()V

    sput-object v5, Lcom/google/android/inputmethod/pinyin/ClipboardPanelCompat;->areaLayoutListener:Landroid/view/View$OnLayoutChangeListener;

    .line 205
    :cond_8
    sget-object v5, Lcom/google/android/inputmethod/pinyin/ClipboardPanelCompat;->areaLayoutListener:Landroid/view/View$OnLayoutChangeListener;

    invoke-virtual {v3, v5}, Landroid/view/View;->addOnLayoutChangeListener(Landroid/view/View$OnLayoutChangeListener;)V

    .line 208
    invoke-static {v2}, Lcom/google/android/inputmethod/pinyin/ClipboardPanelCompat;->findAutofillHost(Landroid/view/View;)Landroid/view/View;

    move-result-object v2

    sput-object v2, Lcom/google/android/inputmethod/pinyin/ClipboardPanelCompat;->hiddenAutofillHost:Landroid/view/View;

    .line 209
    sget-object v2, Lcom/google/android/inputmethod/pinyin/ClipboardPanelCompat;->hiddenAutofillHost:Landroid/view/View;

    if-eqz v2, :cond_9

    .line 210
    sget-object v2, Lcom/google/android/inputmethod/pinyin/ClipboardPanelCompat;->hiddenAutofillHost:Landroid/view/View;

    invoke-virtual {v2}, Landroid/view/View;->getVisibility()I

    move-result v2

    sput v2, Lcom/google/android/inputmethod/pinyin/ClipboardPanelCompat;->hiddenAutofillVisibility:I

    .line 211
    sget-object v2, Lcom/google/android/inputmethod/pinyin/ClipboardPanelCompat;->hiddenAutofillHost:Landroid/view/View;

    const/4 v3, 0x4

    invoke-virtual {v2, v3}, Landroid/view/View;->setVisibility(I)V

    .line 213
    :cond_9
    invoke-static {v4}, Lcom/google/android/inputmethod/pinyin/ClipboardPanelCompat;->refresh(Landroid/content/Context;)V

    .line 214
    new-instance v2, Ljava/lang/StringBuilder;

    invoke-direct {v2}, Ljava/lang/StringBuilder;-><init>()V

    const-string v3, "show masked="

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v2

    sget-boolean v3, Lcom/google/android/inputmethod/pinyin/ClipboardPanelCompat;->masked:Z

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Z)Ljava/lang/StringBuilder;

    move-result-object v2

    const-string v3, " entries="

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v2

    .line 215
    invoke-static {}, Lcom/google/android/inputmethod/pinyin/ClipboardHistoryCompat;->snapshot()Ljava/util/List;

    move-result-object v3

    invoke-interface {v3}, Ljava/util/List;->size()I

    move-result v3

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v2

    const-string v3, " themed="

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v2

    if-eq v4, v0, :cond_a

    const/4 v1, 0x1

    :cond_a
    invoke-virtual {v2, v1}, Ljava/lang/StringBuilder;->append(Z)Ljava/lang/StringBuilder;

    move-result-object v0

    const-string v1, " text="

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    .line 217
    invoke-static {v4}, Lcom/google/android/inputmethod/pinyin/ClipboardPanelCompat;->textColor(Landroid/content/Context;)I

    move-result v1

    invoke-static {v1}, Ljava/lang/Integer;->toHexString(I)Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    const-string v1, " surface="

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    sget v1, Lcom/google/android/inputmethod/pinyin/ClipboardPanelCompat;->surfaceColor:I

    .line 218
    invoke-static {v1}, Ljava/lang/Integer;->toHexString(I)Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    .line 214
    const-string v1, "ClipboardPanel"

    invoke-static {v1, v0}, Landroid/util/Log;->i(Ljava/lang/String;Ljava/lang/String;)I

    .line 219
    return v6

    .line 170
    :cond_b
    :goto_3
    return v1

    .line 166
    :cond_c
    :goto_4
    return v1
.end method

.method private static showClearConfirm(Landroid/content/Context;)V
    .locals 6

    .line 786
    sget-object v0, Lcom/google/android/inputmethod/pinyin/ClipboardPanelCompat;->overlay:Landroid/widget/FrameLayout;

    if-nez v0, :cond_0

    return-void

    .line 787
    :cond_0
    const/4 v0, 0x1

    sput-boolean v0, Lcom/google/android/inputmethod/pinyin/ClipboardPanelCompat;->confirmingClear:Z

    .line 788
    sget-object v1, Lcom/google/android/inputmethod/pinyin/ClipboardPanelCompat;->overlay:Landroid/widget/FrameLayout;

    invoke-virtual {v1}, Landroid/widget/FrameLayout;->removeAllViews()V

    .line 789
    new-instance v1, Landroid/view/View;

    invoke-direct {v1, p0}, Landroid/view/View;-><init>(Landroid/content/Context;)V

    .line 790
    const/high16 v2, 0x66000000

    invoke-virtual {v1, v2}, Landroid/view/View;->setBackgroundColor(I)V

    .line 791
    invoke-virtual {v1, v0}, Landroid/view/View;->setClickable(Z)V

    .line 792
    new-instance v2, Lcom/google/android/inputmethod/pinyin/ClipboardPanelCompat$11;

    invoke-direct {v2}, Lcom/google/android/inputmethod/pinyin/ClipboardPanelCompat$11;-><init>()V

    invoke-static {v1, v2}, Lcom/google/android/inputmethod/pinyin/ClipboardPanelCompat;->bindClick(Landroid/view/View;Landroid/view/View$OnClickListener;)V

    .line 798
    sget-object v2, Lcom/google/android/inputmethod/pinyin/ClipboardPanelCompat;->overlay:Landroid/widget/FrameLayout;

    new-instance v3, Landroid/widget/FrameLayout$LayoutParams;

    const/4 v4, -0x1

    invoke-direct {v3, v4, v4}, Landroid/widget/FrameLayout$LayoutParams;-><init>(II)V

    invoke-virtual {v2, v1, v3}, Landroid/widget/FrameLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    .line 801
    new-instance v1, Landroid/widget/LinearLayout;

    invoke-direct {v1, p0}, Landroid/widget/LinearLayout;-><init>(Landroid/content/Context;)V

    .line 802
    invoke-virtual {v1, v0}, Landroid/widget/LinearLayout;->setOrientation(I)V

    .line 803
    invoke-virtual {v1, v0}, Landroid/widget/LinearLayout;->setClickable(Z)V

    .line 804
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

    .line 805
    new-instance v0, Landroid/graphics/drawable/GradientDrawable;

    invoke-direct {v0}, Landroid/graphics/drawable/GradientDrawable;-><init>()V

    .line 806
    const/high16 v2, 0x41800000    # 16.0f

    invoke-static {p0, v2}, Lcom/google/android/inputmethod/pinyin/ClipboardPanelCompat;->dp(Landroid/content/Context;F)I

    move-result v3

    int-to-float v3, v3

    invoke-virtual {v0, v3}, Landroid/graphics/drawable/GradientDrawable;->setCornerRadius(F)V

    .line 807
    sget v3, Lcom/google/android/inputmethod/pinyin/ClipboardPanelCompat;->surfaceColor:I

    invoke-virtual {v0, v3}, Landroid/graphics/drawable/GradientDrawable;->setColor(I)V

    .line 808
    invoke-virtual {v1, v0}, Landroid/widget/LinearLayout;->setBackground(Landroid/graphics/drawable/Drawable;)V

    .line 809
    const/high16 v0, 0x40c00000    # 6.0f

    invoke-static {p0, v0}, Lcom/google/android/inputmethod/pinyin/ClipboardPanelCompat;->dp(Landroid/content/Context;F)I

    move-result v3

    int-to-float v3, v3

    invoke-virtual {v1, v3}, Landroid/widget/LinearLayout;->setElevation(F)V

    .line 811
    new-instance v3, Landroid/widget/TextView;

    invoke-direct {v3, p0}, Landroid/widget/TextView;-><init>(Landroid/content/Context;)V

    .line 812
    const-string v4, "clipboard_panel_clear_confirm_title"

    invoke-static {p0, v4}, Lcom/google/android/inputmethod/pinyin/ClipboardPanelCompat;->text(Landroid/content/Context;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v4

    invoke-virtual {v3, v4}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    .line 813
    const/4 v4, 0x2

    invoke-virtual {v3, v4, v2}, Landroid/widget/TextView;->setTextSize(IF)V

    .line 814
    const-string v2, "sans-serif-medium"

    const/4 v5, 0x0

    invoke-static {v2, v5}, Landroid/graphics/Typeface;->create(Ljava/lang/String;I)Landroid/graphics/Typeface;

    move-result-object v2

    invoke-virtual {v3, v2}, Landroid/widget/TextView;->setTypeface(Landroid/graphics/Typeface;)V

    .line 815
    invoke-static {p0}, Lcom/google/android/inputmethod/pinyin/ClipboardPanelCompat;->textColor(Landroid/content/Context;)I

    move-result v2

    invoke-virtual {v3, v2}, Landroid/widget/TextView;->setTextColor(I)V

    .line 816
    invoke-virtual {v1, v3}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V

    .line 818
    new-instance v2, Landroid/widget/TextView;

    invoke-direct {v2, p0}, Landroid/widget/TextView;-><init>(Landroid/content/Context;)V

    .line 819
    const-string v3, "clipboard_panel_clear_confirm_message"

    invoke-static {p0, v3}, Lcom/google/android/inputmethod/pinyin/ClipboardPanelCompat;->text(Landroid/content/Context;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v3

    invoke-virtual {v2, v3}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    .line 820
    const/high16 v3, 0x41600000    # 14.0f

    invoke-virtual {v2, v4, v3}, Landroid/widget/TextView;->setTextSize(IF)V

    .line 821
    invoke-static {p0}, Lcom/google/android/inputmethod/pinyin/ClipboardPanelCompat;->secondaryColor(Landroid/content/Context;)I

    move-result v3

    invoke-virtual {v2, v3}, Landroid/widget/TextView;->setTextColor(I)V

    .line 822
    invoke-static {p0, v0}, Lcom/google/android/inputmethod/pinyin/ClipboardPanelCompat;->dp(Landroid/content/Context;F)I

    move-result v0

    const/high16 v3, 0x41000000    # 8.0f

    invoke-static {p0, v3}, Lcom/google/android/inputmethod/pinyin/ClipboardPanelCompat;->dp(Landroid/content/Context;F)I

    move-result v3

    invoke-virtual {v2, v5, v0, v5, v3}, Landroid/widget/TextView;->setPadding(IIII)V

    .line 823
    invoke-virtual {v1, v2}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V

    .line 825
    new-instance v0, Landroid/widget/LinearLayout;

    invoke-direct {v0, p0}, Landroid/widget/LinearLayout;-><init>(Landroid/content/Context;)V

    .line 826
    invoke-virtual {v0, v5}, Landroid/widget/LinearLayout;->setOrientation(I)V

    .line 827
    const v2, 0x800015

    invoke-virtual {v0, v2}, Landroid/widget/LinearLayout;->setGravity(I)V

    .line 828
    const-string v2, "clipboard_panel_cancel"

    invoke-static {p0, v2}, Lcom/google/android/inputmethod/pinyin/ClipboardPanelCompat;->text(Landroid/content/Context;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v2

    .line 829
    invoke-static {p0}, Lcom/google/android/inputmethod/pinyin/ClipboardPanelCompat;->secondaryColor(Landroid/content/Context;)I

    move-result v3

    .line 828
    invoke-static {p0, v2, v3}, Lcom/google/android/inputmethod/pinyin/ClipboardPanelCompat;->headerText(Landroid/content/Context;Ljava/lang/String;I)Landroid/widget/TextView;

    move-result-object v2

    .line 830
    new-instance v3, Lcom/google/android/inputmethod/pinyin/ClipboardPanelCompat$12;

    invoke-direct {v3}, Lcom/google/android/inputmethod/pinyin/ClipboardPanelCompat$12;-><init>()V

    invoke-static {v2, v3}, Lcom/google/android/inputmethod/pinyin/ClipboardPanelCompat;->bindClick(Landroid/view/View;Landroid/view/View$OnClickListener;)V

    .line 836
    invoke-virtual {v0, v2}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V

    .line 837
    const-string v2, "clipboard_panel_clear"

    invoke-static {p0, v2}, Lcom/google/android/inputmethod/pinyin/ClipboardPanelCompat;->text(Landroid/content/Context;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v2

    .line 838
    invoke-static {p0}, Lcom/google/android/inputmethod/pinyin/ClipboardPanelCompat;->textColor(Landroid/content/Context;)I

    move-result v3

    .line 837
    invoke-static {p0, v2, v3}, Lcom/google/android/inputmethod/pinyin/ClipboardPanelCompat;->headerText(Landroid/content/Context;Ljava/lang/String;I)Landroid/widget/TextView;

    move-result-object v2

    .line 839
    new-instance v3, Lcom/google/android/inputmethod/pinyin/ClipboardPanelCompat$13;

    invoke-direct {v3}, Lcom/google/android/inputmethod/pinyin/ClipboardPanelCompat$13;-><init>()V

    invoke-static {v2, v3}, Lcom/google/android/inputmethod/pinyin/ClipboardPanelCompat;->bindClick(Landroid/view/View;Landroid/view/View$OnClickListener;)V

    .line 848
    invoke-virtual {v0, v2}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V

    .line 849
    invoke-virtual {v1, v0}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V

    .line 851
    new-instance v0, Landroid/widget/FrameLayout$LayoutParams;

    const/16 v2, 0x11

    const/4 v3, -0x2

    invoke-direct {v0, v3, v3, v2}, Landroid/widget/FrameLayout$LayoutParams;-><init>(III)V

    .line 854
    const/high16 v2, 0x42000000    # 32.0f

    invoke-static {p0, v2}, Lcom/google/android/inputmethod/pinyin/ClipboardPanelCompat;->dp(Landroid/content/Context;F)I

    move-result v3

    iput v3, v0, Landroid/widget/FrameLayout$LayoutParams;->leftMargin:I

    .line 855
    invoke-static {p0, v2}, Lcom/google/android/inputmethod/pinyin/ClipboardPanelCompat;->dp(Landroid/content/Context;F)I

    move-result p0

    iput p0, v0, Landroid/widget/FrameLayout$LayoutParams;->rightMargin:I

    .line 856
    sget-object p0, Lcom/google/android/inputmethod/pinyin/ClipboardPanelCompat;->overlay:Landroid/widget/FrameLayout;

    invoke-virtual {p0, v1, v0}, Landroid/widget/FrameLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    .line 857
    const-string p0, "ClipboardPanel"

    const-string v0, "clear confirm shown"

    invoke-static {p0, v0}, Landroid/util/Log;->i(Ljava/lang/String;Ljava/lang/String;)I

    .line 858
    return-void
.end method

.method private static showMenu(Landroid/content/Context;Landroid/view/View;Lcom/google/android/inputmethod/pinyin/ClipboardHistoryCompat$Entry;)V
    .locals 9

    .line 1073
    sget-object v0, Lcom/google/android/inputmethod/pinyin/ClipboardPanelCompat;->overlay:Landroid/widget/FrameLayout;

    if-eqz v0, :cond_4

    if-nez p1, :cond_0

    goto/16 :goto_0

    .line 1074
    :cond_0
    new-instance v0, Landroid/widget/LinearLayout;

    invoke-direct {v0, p0}, Landroid/widget/LinearLayout;-><init>(Landroid/content/Context;)V

    .line 1075
    const/4 v1, 0x0

    invoke-virtual {v0, v1}, Landroid/widget/LinearLayout;->setOrientation(I)V

    .line 1076
    const/16 v2, 0x10

    invoke-virtual {v0, v2}, Landroid/widget/LinearLayout;->setGravity(I)V

    .line 1077
    new-instance v2, Landroid/graphics/drawable/GradientDrawable;

    invoke-direct {v2}, Landroid/graphics/drawable/GradientDrawable;-><init>()V

    .line 1078
    const/high16 v3, 0x41a00000    # 20.0f

    invoke-static {p0, v3}, Lcom/google/android/inputmethod/pinyin/ClipboardPanelCompat;->dp(Landroid/content/Context;F)I

    move-result v3

    int-to-float v3, v3

    invoke-virtual {v2, v3}, Landroid/graphics/drawable/GradientDrawable;->setCornerRadius(F)V

    .line 1079
    sget v3, Lcom/google/android/inputmethod/pinyin/ClipboardPanelCompat;->surfaceColor:I

    invoke-static {p0}, Lcom/google/android/inputmethod/pinyin/ClipboardPanelCompat;->textColor(Landroid/content/Context;)I

    move-result v4

    const v5, 0x3e0f5c29    # 0.14f

    invoke-static {v3, v4, v5}, Lcom/google/android/inputmethod/pinyin/ClipboardPanelCompat;->blend(IIF)I

    move-result v3

    invoke-virtual {v2, v3}, Landroid/graphics/drawable/GradientDrawable;->setColor(I)V

    .line 1080
    invoke-virtual {v0, v2}, Landroid/widget/LinearLayout;->setBackground(Landroid/graphics/drawable/Drawable;)V

    .line 1081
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

    .line 1082
    const/high16 v2, 0x40800000    # 4.0f

    invoke-static {p0, v2}, Lcom/google/android/inputmethod/pinyin/ClipboardPanelCompat;->dp(Landroid/content/Context;F)I

    move-result v2

    int-to-float v2, v2

    invoke-virtual {v0, v2}, Landroid/widget/LinearLayout;->setElevation(F)V

    .line 1084
    nop

    .line 1085
    invoke-static {p0}, Lcom/google/android/inputmethod/pinyin/ClipboardPanelCompat;->textColor(Landroid/content/Context;)I

    move-result v2

    .line 1084
    const-string v3, "ic_clipboard_panel_pin"

    const/16 v4, 0x24

    const/16 v5, 0x8

    invoke-static {p0, v3, v2, v4, v5}, Lcom/google/android/inputmethod/pinyin/ClipboardPanelCompat;->iconButton(Landroid/content/Context;Ljava/lang/String;III)Landroid/widget/ImageButton;

    move-result-object v2

    .line 1086
    new-instance v3, Lcom/google/android/inputmethod/pinyin/ClipboardPanelCompat$17;

    invoke-direct {v3, p2}, Lcom/google/android/inputmethod/pinyin/ClipboardPanelCompat$17;-><init>(Lcom/google/android/inputmethod/pinyin/ClipboardHistoryCompat$Entry;)V

    invoke-static {v2, v3}, Lcom/google/android/inputmethod/pinyin/ClipboardPanelCompat;->bindClick(Landroid/view/View;Landroid/view/View$OnClickListener;)V

    .line 1093
    new-instance v3, Landroid/widget/LinearLayout$LayoutParams;

    const/high16 v6, 0x42100000    # 36.0f

    invoke-static {p0, v6}, Lcom/google/android/inputmethod/pinyin/ClipboardPanelCompat;->dp(Landroid/content/Context;F)I

    move-result v7

    invoke-static {p0, v6}, Lcom/google/android/inputmethod/pinyin/ClipboardPanelCompat;->dp(Landroid/content/Context;F)I

    move-result v8

    invoke-direct {v3, v7, v8}, Landroid/widget/LinearLayout$LayoutParams;-><init>(II)V

    invoke-virtual {v0, v2, v3}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    .line 1095
    nop

    .line 1096
    invoke-static {p0}, Lcom/google/android/inputmethod/pinyin/ClipboardPanelCompat;->textColor(Landroid/content/Context;)I

    move-result v2

    .line 1095
    const-string v3, "ic_clipboard_panel_trash"

    invoke-static {p0, v3, v2, v4, v5}, Lcom/google/android/inputmethod/pinyin/ClipboardPanelCompat;->iconButton(Landroid/content/Context;Ljava/lang/String;III)Landroid/widget/ImageButton;

    move-result-object v2

    .line 1097
    new-instance v3, Lcom/google/android/inputmethod/pinyin/ClipboardPanelCompat$18;

    invoke-direct {v3, p2}, Lcom/google/android/inputmethod/pinyin/ClipboardPanelCompat$18;-><init>(Lcom/google/android/inputmethod/pinyin/ClipboardHistoryCompat$Entry;)V

    invoke-static {v2, v3}, Lcom/google/android/inputmethod/pinyin/ClipboardPanelCompat;->bindClick(Landroid/view/View;Landroid/view/View$OnClickListener;)V

    .line 1104
    new-instance p2, Landroid/widget/LinearLayout$LayoutParams;

    invoke-static {p0, v6}, Lcom/google/android/inputmethod/pinyin/ClipboardPanelCompat;->dp(Landroid/content/Context;F)I

    move-result v3

    invoke-static {p0, v6}, Lcom/google/android/inputmethod/pinyin/ClipboardPanelCompat;->dp(Landroid/content/Context;F)I

    move-result v7

    invoke-direct {p2, v3, v7}, Landroid/widget/LinearLayout$LayoutParams;-><init>(II)V

    invoke-virtual {v0, v2, p2}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    .line 1106
    nop

    .line 1107
    invoke-static {p0}, Lcom/google/android/inputmethod/pinyin/ClipboardPanelCompat;->textColor(Landroid/content/Context;)I

    move-result p2

    .line 1106
    const-string v2, "ic_clipboard_panel_close"

    invoke-static {p0, v2, p2, v4, v5}, Lcom/google/android/inputmethod/pinyin/ClipboardPanelCompat;->iconButton(Landroid/content/Context;Ljava/lang/String;III)Landroid/widget/ImageButton;

    move-result-object p2

    .line 1108
    new-instance v2, Lcom/google/android/inputmethod/pinyin/ClipboardPanelCompat$19;

    invoke-direct {v2}, Lcom/google/android/inputmethod/pinyin/ClipboardPanelCompat$19;-><init>()V

    invoke-static {p2, v2}, Lcom/google/android/inputmethod/pinyin/ClipboardPanelCompat;->bindClick(Landroid/view/View;Landroid/view/View$OnClickListener;)V

    .line 1114
    new-instance v2, Landroid/widget/LinearLayout$LayoutParams;

    invoke-static {p0, v6}, Lcom/google/android/inputmethod/pinyin/ClipboardPanelCompat;->dp(Landroid/content/Context;F)I

    move-result v3

    invoke-static {p0, v6}, Lcom/google/android/inputmethod/pinyin/ClipboardPanelCompat;->dp(Landroid/content/Context;F)I

    move-result v4

    invoke-direct {v2, v3, v4}, Landroid/widget/LinearLayout$LayoutParams;-><init>(II)V

    invoke-virtual {v0, p2, v2}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    .line 1116
    const/4 p2, 0x2

    new-array v2, p2, [I

    .line 1117
    new-array p2, p2, [I

    .line 1118
    sget-object v3, Lcom/google/android/inputmethod/pinyin/ClipboardPanelCompat;->overlay:Landroid/widget/FrameLayout;

    invoke-virtual {v3, v2}, Landroid/widget/FrameLayout;->getLocationInWindow([I)V

    .line 1119
    invoke-virtual {p1, p2}, Landroid/view/View;->getLocationInWindow([I)V

    .line 1120
    invoke-static {v1, v1}, Landroid/view/View$MeasureSpec;->makeMeasureSpec(II)I

    move-result v3

    .line 1121
    invoke-static {v1, v1}, Landroid/view/View$MeasureSpec;->makeMeasureSpec(II)I

    move-result v4

    .line 1120
    invoke-virtual {v0, v3, v4}, Landroid/widget/LinearLayout;->measure(II)V

    .line 1122
    sget-object v3, Lcom/google/android/inputmethod/pinyin/ClipboardPanelCompat;->overlay:Landroid/widget/FrameLayout;

    invoke-static {v3}, Lcom/google/android/inputmethod/pinyin/ClipboardDismissAlign;->accumulatedScaleX(Landroid/view/View;)F

    move-result v3

    .line 1123
    sget-object v4, Lcom/google/android/inputmethod/pinyin/ClipboardPanelCompat;->overlay:Landroid/widget/FrameLayout;

    invoke-static {v4}, Lcom/google/android/inputmethod/pinyin/ClipboardDismissAlign;->accumulatedScaleY(Landroid/view/View;)F

    move-result v4

    .line 1124
    aget v5, p2, v1

    aget v1, v2, v1

    sub-int/2addr v5, v1

    int-to-float v1, v5

    div-float/2addr v1, v3

    invoke-static {v1}, Ljava/lang/Math;->round(F)I

    move-result v1

    .line 1125
    const/4 v3, 0x1

    aget p2, p2, v3

    aget v2, v2, v3

    sub-int/2addr p2, v2

    int-to-float p2, p2

    div-float/2addr p2, v4

    invoke-static {p2}, Ljava/lang/Math;->round(F)I

    move-result p2

    .line 1126
    invoke-virtual {v0}, Landroid/widget/LinearLayout;->getMeasuredWidth()I

    move-result v2

    .line 1127
    invoke-virtual {v0}, Landroid/widget/LinearLayout;->getMeasuredHeight()I

    move-result v3

    .line 1128
    const/high16 v4, 0x40c00000    # 6.0f

    invoke-static {p0, v4}, Lcom/google/android/inputmethod/pinyin/ClipboardPanelCompat;->dp(Landroid/content/Context;F)I

    move-result v4

    .line 1129
    const/high16 v5, 0x41000000    # 8.0f

    invoke-static {p0, v5}, Lcom/google/android/inputmethod/pinyin/ClipboardPanelCompat;->dp(Landroid/content/Context;F)I

    move-result p0

    .line 1130
    nop

    .line 1131
    invoke-virtual {p1}, Landroid/view/View;->getHeight()I

    move-result p1

    add-int/2addr p1, p2

    add-int/2addr p1, v4

    .line 1132
    sget-object v5, Lcom/google/android/inputmethod/pinyin/ClipboardPanelCompat;->overlay:Landroid/widget/FrameLayout;

    invoke-virtual {v5}, Landroid/widget/FrameLayout;->getWidth()I

    move-result v5

    sub-int/2addr v5, v2

    sub-int/2addr v5, p0

    invoke-static {p0, v5}, Ljava/lang/Math;->max(II)I

    move-result v2

    .line 1133
    if-le v1, v2, :cond_1

    move v1, v2

    .line 1134
    :cond_1
    if-ge v1, p0, :cond_2

    move v1, p0

    .line 1135
    :cond_2
    sget-object v2, Lcom/google/android/inputmethod/pinyin/ClipboardPanelCompat;->overlay:Landroid/widget/FrameLayout;

    invoke-virtual {v2}, Landroid/widget/FrameLayout;->getHeight()I

    move-result v2

    .line 1136
    if-lez v2, :cond_3

    add-int v5, p1, v3

    add-int/2addr v5, p0

    if-le v5, v2, :cond_3

    .line 1137
    sub-int/2addr p2, v4

    sub-int/2addr p2, v3

    invoke-static {p0, p2}, Ljava/lang/Math;->max(II)I

    move-result p1

    .line 1139
    :cond_3
    new-instance p0, Landroid/widget/FrameLayout$LayoutParams;

    const/4 p2, -0x2

    invoke-direct {p0, p2, p2}, Landroid/widget/FrameLayout$LayoutParams;-><init>(II)V

    .line 1141
    iput v1, p0, Landroid/widget/FrameLayout$LayoutParams;->leftMargin:I

    .line 1142
    iput p1, p0, Landroid/widget/FrameLayout$LayoutParams;->topMargin:I

    .line 1143
    sget-object p1, Lcom/google/android/inputmethod/pinyin/ClipboardPanelCompat;->overlay:Landroid/widget/FrameLayout;

    invoke-virtual {p1, v0, p0}, Landroid/widget/FrameLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    .line 1144
    return-void

    .line 1073
    :cond_4
    :goto_0
    return-void
.end method

.method private static soundVolume(Landroid/content/Context;Landroid/content/SharedPreferences;)F
    .locals 2

    .line 621
    invoke-static {p0}, Lcom/google/android/inputmethod/pinyin/ClipboardPanelCompat;->defaultSoundVolume(Landroid/content/Context;)F

    move-result p0

    .line 622
    if-eqz p1, :cond_1

    const-string v0, "sound_volume"

    invoke-interface {p1, v0}, Landroid/content/SharedPreferences;->contains(Ljava/lang/String;)Z

    move-result v1

    if-nez v1, :cond_0

    goto :goto_0

    .line 624
    :cond_0
    :try_start_0
    invoke-interface {p1, v0, p0}, Landroid/content/SharedPreferences;->getFloat(Ljava/lang/String;F)F

    move-result p0
    :try_end_0
    .catch Ljava/lang/RuntimeException; {:try_start_0 .. :try_end_0} :catch_0

    return p0

    .line 625
    :catch_0
    move-exception p1

    .line 626
    return p0

    .line 622
    :cond_1
    :goto_0
    return p0
.end method

.method private static spacer(Landroid/content/Context;)Landroid/view/View;
    .locals 1

    .line 782
    new-instance v0, Landroid/view/View;

    invoke-direct {v0, p0}, Landroid/view/View;-><init>(Landroid/content/Context;)V

    return-object v0
.end method

.method private static text(Landroid/content/Context;Ljava/lang/String;)Ljava/lang/String;
    .locals 3

    .line 136
    invoke-static {p0}, Lcom/google/android/inputmethod/pinyin/ClipboardPanelCompat;->localizedContext(Landroid/content/Context;)Landroid/content/Context;

    move-result-object p0

    .line 137
    invoke-virtual {p0}, Landroid/content/Context;->getResources()Landroid/content/res/Resources;

    move-result-object v0

    .line 138
    invoke-virtual {p0}, Landroid/content/Context;->getPackageName()Ljava/lang/String;

    move-result-object v1

    .line 137
    const-string v2, "string"

    invoke-virtual {v0, p1, v2, v1}, Landroid/content/res/Resources;->getIdentifier(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)I

    move-result v0

    .line 139
    if-eqz v0, :cond_0

    invoke-virtual {p0, v0}, Landroid/content/Context;->getString(I)Ljava/lang/String;

    move-result-object p1

    :cond_0
    return-object p1
.end method

.method private static textColor(Landroid/content/Context;)I
    .locals 2

    .line 1267
    sget-object v0, Lcom/google/android/inputmethod/pinyin/ClipboardPanelCompat;->colorContext:Landroid/content/Context;

    if-ne p0, v0, :cond_0

    sget v0, Lcom/google/android/inputmethod/pinyin/ClipboardPanelCompat;->cachedTextColor:I

    if-eqz v0, :cond_0

    sget p0, Lcom/google/android/inputmethod/pinyin/ClipboardPanelCompat;->cachedTextColor:I

    return p0

    .line 1268
    :cond_0
    invoke-static {p0}, Lcom/google/android/inputmethod/pinyin/ClipboardPanelCompat;->candidateTextColor(Landroid/content/Context;)Ljava/lang/Integer;

    move-result-object v0

    .line 1270
    if-eqz v0, :cond_1

    .line 1271
    invoke-virtual {v0}, Ljava/lang/Integer;->intValue()I

    move-result v0

    goto :goto_1

    .line 1273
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

    .line 1276
    :goto_0
    if-eqz v0, :cond_3

    const v0, -0x121213

    goto :goto_1

    :cond_3
    const v0, -0xe0e0e1

    .line 1278
    :goto_1
    sput-object p0, Lcom/google/android/inputmethod/pinyin/ClipboardPanelCompat;->colorContext:Landroid/content/Context;

    .line 1279
    sput v0, Lcom/google/android/inputmethod/pinyin/ClipboardPanelCompat;->cachedTextColor:I

    .line 1280
    return v0
.end method

.method private static themeDrawable(Landroid/content/Context;Ljava/lang/String;)Landroid/graphics/drawable/Drawable;
    .locals 4

    .line 1352
    invoke-virtual {p0}, Landroid/content/Context;->getResources()Landroid/content/res/Resources;

    move-result-object v0

    const-string v1, "attr"

    invoke-virtual {p0}, Landroid/content/Context;->getPackageName()Ljava/lang/String;

    move-result-object v2

    invoke-virtual {v0, p1, v1, v2}, Landroid/content/res/Resources;->getIdentifier(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)I

    move-result p1

    .line 1353
    const/4 v0, 0x0

    if-nez p1, :cond_0

    return-object v0

    .line 1354
    :cond_0
    new-instance v1, Landroid/util/TypedValue;

    invoke-direct {v1}, Landroid/util/TypedValue;-><init>()V

    .line 1355
    invoke-virtual {p0}, Landroid/content/Context;->getTheme()Landroid/content/res/Resources$Theme;

    move-result-object v2

    const/4 v3, 0x1

    invoke-virtual {v2, p1, v1, v3}, Landroid/content/res/Resources$Theme;->resolveAttribute(ILandroid/util/TypedValue;Z)Z

    move-result p1

    if-nez p1, :cond_1

    return-object v0

    .line 1356
    :cond_1
    iget p1, v1, Landroid/util/TypedValue;->resourceId:I

    if-eqz p1, :cond_2

    .line 1358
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

    .line 1359
    :catchall_0
    move-exception p0

    .line 1360
    return-object v0

    .line 1363
    :cond_2
    return-object v0
.end method

.method private static themedContext(Landroid/content/Context;)Landroid/content/Context;
    .locals 3

    .line 370
    instance-of v0, p0, Lcom/google/android/inputmethod/pinyin/PinyinIME;

    if-eqz v0, :cond_0

    .line 371
    move-object v0, p0

    check-cast v0, Lcom/google/android/inputmethod/pinyin/PinyinIME;

    invoke-virtual {v0}, Lcom/google/android/inputmethod/pinyin/PinyinIME;->a()Lcom/google/android/apps/inputmethod/libs/framework/keyboard/IKeyboardTheme;

    move-result-object v0

    .line 372
    if-eqz v0, :cond_0

    .line 373
    new-instance v1, Landroid/view/ContextThemeWrapper;

    const/4 v2, 0x0

    invoke-direct {v1, p0, v2}, Landroid/view/ContextThemeWrapper;-><init>(Landroid/content/Context;I)V

    .line 374
    invoke-virtual {v1}, Landroid/view/ContextThemeWrapper;->getTheme()Landroid/content/res/Resources$Theme;

    move-result-object v2

    invoke-virtual {p0}, Landroid/content/Context;->getTheme()Landroid/content/res/Resources$Theme;

    move-result-object p0

    invoke-virtual {v2, p0}, Landroid/content/res/Resources$Theme;->setTo(Landroid/content/res/Resources$Theme;)V

    .line 375
    invoke-interface {v0, v1}, Lcom/google/android/apps/inputmethod/libs/framework/keyboard/IKeyboardTheme;->applyToContext(Landroid/content/Context;)V

    .line 376
    return-object v1

    .line 379
    :cond_0
    return-object p0
.end method

.method public static toggle()Z
    .locals 1

    .line 118
    invoke-static {}, Lcom/google/android/inputmethod/pinyin/ClipboardPanelCompat;->isShowing()Z

    move-result v0

    if-eqz v0, :cond_0

    .line 119
    invoke-static {}, Lcom/google/android/inputmethod/pinyin/ClipboardPanelCompat;->hide()Z

    .line 120
    const/4 v0, 0x1

    return v0

    .line 122
    :cond_0
    invoke-static {}, Lcom/google/android/inputmethod/pinyin/ClipboardPanelCompat;->show()Z

    move-result v0

    return v0
.end method

.method private static vibrationDuration(Landroid/content/Context;Landroid/content/SharedPreferences;I)I
    .locals 1

    .line 632
    if-eqz p1, :cond_3

    const-string p0, "vibration_duration"

    invoke-interface {p1, p0}, Landroid/content/SharedPreferences;->contains(Ljava/lang/String;)Z

    move-result v0

    if-nez v0, :cond_0

    goto :goto_1

    .line 634
    :cond_0
    const/4 v0, 0x0

    :try_start_0
    invoke-interface {p1, p0, v0}, Landroid/content/SharedPreferences;->getString(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object p0

    .line 635
    if-nez p0, :cond_1

    return p2

    .line 636
    :cond_1
    invoke-virtual {p0}, Ljava/lang/String;->trim()Ljava/lang/String;

    move-result-object p0

    invoke-static {p0}, Ljava/lang/Integer;->parseInt(Ljava/lang/String;)I

    move-result p0
    :try_end_0
    .catch Ljava/lang/RuntimeException; {:try_start_0 .. :try_end_0} :catch_0

    .line 637
    if-nez p0, :cond_2

    const/4 p0, 0x0

    goto :goto_0

    :cond_2
    add-int/lit8 p0, p0, -0x1

    :goto_0
    return p0

    .line 638
    :catch_0
    move-exception p0

    .line 639
    return p2

    .line 632
    :cond_3
    :goto_1
    return p2
.end method

.method private static withAlpha(IF)I
    .locals 1

    .line 1320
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

    .line 1321
    shl-int/lit8 p1, p1, 0x18

    const v0, 0xffffff

    and-int/2addr p0, v0

    or-int/2addr p0, p1

    return p0
.end method
