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

    .line 73
    new-instance v0, Ljava/util/HashSet;

    invoke-direct {v0}, Ljava/util/HashSet;-><init>()V

    sput-object v0, Lcom/google/android/inputmethod/pinyin/ClipboardPanelCompat;->selected:Ljava/util/Set;

    .line 74
    new-instance v0, Ljava/util/HashSet;

    invoke-direct {v0}, Ljava/util/HashSet;-><init>()V

    sput-object v0, Lcom/google/android/inputmethod/pinyin/ClipboardPanelCompat;->revealed:Ljava/util/Set;

    .line 77
    const v0, -0xe0e0e1

    sput v0, Lcom/google/android/inputmethod/pinyin/ClipboardPanelCompat;->surfaceColor:I

    return-void
.end method

.method private constructor <init>()V
    .locals 0

    .line 87
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 88
    return-void
.end method

.method static synthetic access$000()V
    .locals 0

    .line 57
    invoke-static {}, Lcom/google/android/inputmethod/pinyin/ClipboardPanelCompat;->applyContentBounds()V

    return-void
.end method

.method static synthetic access$100()Landroid/widget/ScrollView;
    .locals 1

    .line 57
    sget-object v0, Lcom/google/android/inputmethod/pinyin/ClipboardPanelCompat;->listScroll:Landroid/widget/ScrollView;

    return-object v0
.end method

.method static synthetic access$1100(Landroid/view/View;)V
    .locals 0

    .line 57
    invoke-static {p0}, Lcom/google/android/inputmethod/pinyin/ClipboardPanelCompat;->playKeyFeedback(Landroid/view/View;)V

    return-void
.end method

.method static synthetic access$1200()Landroid/widget/FrameLayout;
    .locals 1

    .line 57
    sget-object v0, Lcom/google/android/inputmethod/pinyin/ClipboardPanelCompat;->header:Landroid/widget/FrameLayout;

    return-object v0
.end method

.method static synthetic access$1300(Landroid/view/View;)Landroid/view/View;
    .locals 0

    .line 57
    invoke-static {p0}, Lcom/google/android/inputmethod/pinyin/ClipboardPanelCompat;->findRightColumnReference(Landroid/view/View;)Landroid/view/View;

    move-result-object p0

    return-object p0
.end method

.method static synthetic access$1400(Landroid/content/Context;F)I
    .locals 0

    .line 57
    invoke-static {p0, p1}, Lcom/google/android/inputmethod/pinyin/ClipboardPanelCompat;->dp(Landroid/content/Context;F)I

    move-result p0

    return p0
.end method

.method static synthetic access$1502(Z)Z
    .locals 0

    .line 57
    sput-boolean p0, Lcom/google/android/inputmethod/pinyin/ClipboardPanelCompat;->confirmingClear:Z

    return p0
.end method

.method static synthetic access$1600()Ljava/util/Set;
    .locals 1

    .line 57
    sget-object v0, Lcom/google/android/inputmethod/pinyin/ClipboardPanelCompat;->revealed:Ljava/util/Set;

    return-object v0
.end method

.method static synthetic access$1700(Lcom/google/android/inputmethod/pinyin/ClipboardHistoryCompat$Entry;)V
    .locals 0

    .line 57
    invoke-static {p0}, Lcom/google/android/inputmethod/pinyin/ClipboardPanelCompat;->commit(Lcom/google/android/inputmethod/pinyin/ClipboardHistoryCompat$Entry;)V

    return-void
.end method

.method static synthetic access$200(Landroid/content/Context;Landroid/view/View;Lcom/google/android/inputmethod/pinyin/ClipboardHistoryCompat$Entry;)V
    .locals 0

    .line 57
    invoke-static {p0, p1, p2}, Lcom/google/android/inputmethod/pinyin/ClipboardPanelCompat;->showMenu(Landroid/content/Context;Landroid/view/View;Lcom/google/android/inputmethod/pinyin/ClipboardHistoryCompat$Entry;)V

    return-void
.end method

.method static synthetic access$300(Landroid/content/Context;)V
    .locals 0

    .line 57
    invoke-static {p0}, Lcom/google/android/inputmethod/pinyin/ClipboardPanelCompat;->exitDeleteMode(Landroid/content/Context;)V

    return-void
.end method

.method static synthetic access$400(Landroid/content/Context;)V
    .locals 0

    .line 57
    invoke-static {p0}, Lcom/google/android/inputmethod/pinyin/ClipboardPanelCompat;->showClearConfirm(Landroid/content/Context;)V

    return-void
.end method

.method static synthetic access$500()Ljava/util/Set;
    .locals 1

    .line 57
    sget-object v0, Lcom/google/android/inputmethod/pinyin/ClipboardPanelCompat;->selected:Ljava/util/Set;

    return-object v0
.end method

.method static synthetic access$600()Z
    .locals 1

    .line 57
    sget-boolean v0, Lcom/google/android/inputmethod/pinyin/ClipboardPanelCompat;->deleteMode:Z

    return v0
.end method

.method static synthetic access$602(Z)Z
    .locals 0

    .line 57
    sput-boolean p0, Lcom/google/android/inputmethod/pinyin/ClipboardPanelCompat;->deleteMode:Z

    return p0
.end method

.method static synthetic access$700(Landroid/content/Context;)V
    .locals 0

    .line 57
    invoke-static {p0}, Lcom/google/android/inputmethod/pinyin/ClipboardPanelCompat;->refresh(Landroid/content/Context;)V

    return-void
.end method

.method static synthetic access$800()J
    .locals 2

    .line 57
    sget-wide v0, Lcom/google/android/inputmethod/pinyin/ClipboardPanelCompat;->menuEntryId:J

    return-wide v0
.end method

.method static synthetic access$802(J)J
    .locals 0

    .line 57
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

    .line 884
    invoke-interface {p2}, Ljava/util/List;->isEmpty()Z

    move-result v0

    if-eqz v0, :cond_0

    return-void

    .line 885
    :cond_0
    new-instance v0, Landroid/widget/TextView;

    invoke-direct {v0, p0}, Landroid/widget/TextView;-><init>(Landroid/content/Context;)V

    .line 886
    invoke-virtual {v0, p1}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    .line 887
    const/high16 p1, 0x41400000    # 12.0f

    const/4 v1, 0x2

    invoke-virtual {v0, v1, p1}, Landroid/widget/TextView;->setTextSize(IF)V

    .line 888
    const-string p1, "sans-serif-medium"

    const/4 v2, 0x0

    invoke-static {p1, v2}, Landroid/graphics/Typeface;->create(Ljava/lang/String;I)Landroid/graphics/Typeface;

    move-result-object p1

    invoke-virtual {v0, p1}, Landroid/widget/TextView;->setTypeface(Landroid/graphics/Typeface;)V

    .line 889
    const p1, 0x3ca3d70a    # 0.02f

    invoke-virtual {v0, p1}, Landroid/widget/TextView;->setLetterSpacing(F)V

    .line 890
    invoke-static {p0}, Lcom/google/android/inputmethod/pinyin/ClipboardPanelCompat;->secondaryColor(Landroid/content/Context;)I

    move-result p1

    invoke-virtual {v0, p1}, Landroid/widget/TextView;->setTextColor(I)V

    .line 891
    new-instance p1, Landroid/widget/LinearLayout$LayoutParams;

    const/4 v3, -0x1

    const/4 v4, -0x2

    invoke-direct {p1, v3, v4}, Landroid/widget/LinearLayout$LayoutParams;-><init>(II)V

    .line 893
    const/high16 v5, 0x41000000    # 8.0f

    if-eqz p3, :cond_1

    const/4 p3, 0x0

    goto :goto_0

    :cond_1
    invoke-static {p0, v5}, Lcom/google/android/inputmethod/pinyin/ClipboardPanelCompat;->dp(Landroid/content/Context;F)I

    move-result p3

    :goto_0
    iput p3, p1, Landroid/widget/LinearLayout$LayoutParams;->topMargin:I

    .line 894
    const/high16 p3, 0x40c00000    # 6.0f

    invoke-static {p0, p3}, Lcom/google/android/inputmethod/pinyin/ClipboardPanelCompat;->dp(Landroid/content/Context;F)I

    move-result p3

    iput p3, p1, Landroid/widget/LinearLayout$LayoutParams;->bottomMargin:I

    .line 895
    sget-object p3, Lcom/google/android/inputmethod/pinyin/ClipboardPanelCompat;->listContainer:Landroid/widget/LinearLayout;

    invoke-virtual {p3, v0, p1}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    .line 897
    invoke-static {p0, v5}, Lcom/google/android/inputmethod/pinyin/ClipboardPanelCompat;->dp(Landroid/content/Context;F)I

    move-result p1

    .line 898
    sget p3, Lcom/google/android/inputmethod/pinyin/ClipboardPanelCompat;->panelWidth:I

    const/high16 v0, 0x42000000    # 32.0f

    invoke-static {p0, v0}, Lcom/google/android/inputmethod/pinyin/ClipboardPanelCompat;->dp(Landroid/content/Context;F)I

    move-result v0

    sub-int/2addr p3, v0

    sub-int/2addr p3, p1

    div-int/2addr p3, v1

    .line 899
    const/4 v0, 0x0

    :goto_1
    invoke-interface {p2}, Ljava/util/List;->size()I

    move-result v1

    if-ge v0, v1, :cond_4

    .line 900
    new-instance v1, Landroid/widget/LinearLayout;

    invoke-direct {v1, p0}, Landroid/widget/LinearLayout;-><init>(Landroid/content/Context;)V

    .line 901
    invoke-virtual {v1, v2}, Landroid/widget/LinearLayout;->setOrientation(I)V

    .line 902
    invoke-interface {p2, v0}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object v5

    check-cast v5, Lcom/google/android/inputmethod/pinyin/ClipboardHistoryCompat$Entry;

    invoke-static {p0, v5}, Lcom/google/android/inputmethod/pinyin/ClipboardPanelCompat;->buildCard(Landroid/content/Context;Lcom/google/android/inputmethod/pinyin/ClipboardHistoryCompat$Entry;)Landroid/view/View;

    move-result-object v5

    .line 903
    new-instance v6, Landroid/widget/LinearLayout$LayoutParams;

    const/high16 v7, 0x3f800000    # 1.0f

    invoke-direct {v6, v2, v4, v7}, Landroid/widget/LinearLayout$LayoutParams;-><init>(IIF)V

    invoke-virtual {v1, v5, v6}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    .line 905
    nop

    .line 906
    add-int/lit8 v6, v0, 0x1

    invoke-interface {p2}, Ljava/util/List;->size()I

    move-result v8

    if-ge v6, v8, :cond_2

    .line 907
    invoke-interface {p2, v6}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object v6

    check-cast v6, Lcom/google/android/inputmethod/pinyin/ClipboardHistoryCompat$Entry;

    invoke-static {p0, v6}, Lcom/google/android/inputmethod/pinyin/ClipboardPanelCompat;->buildCard(Landroid/content/Context;Lcom/google/android/inputmethod/pinyin/ClipboardHistoryCompat$Entry;)Landroid/view/View;

    move-result-object v6

    goto :goto_2

    .line 906
    :cond_2
    const/4 v6, 0x0

    .line 909
    :goto_2
    new-instance v8, Landroid/view/View;

    invoke-direct {v8, p0}, Landroid/view/View;-><init>(Landroid/content/Context;)V

    .line 910
    new-instance v9, Landroid/widget/LinearLayout$LayoutParams;

    invoke-direct {v9, p1, v3}, Landroid/widget/LinearLayout$LayoutParams;-><init>(II)V

    invoke-virtual {v1, v8, v9}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    .line 912
    if-eqz v6, :cond_3

    .line 913
    new-instance v8, Landroid/widget/LinearLayout$LayoutParams;

    invoke-direct {v8, v2, v4, v7}, Landroid/widget/LinearLayout$LayoutParams;-><init>(IIF)V

    invoke-virtual {v1, v6, v8}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    .line 915
    invoke-static {v5, v6, p3}, Lcom/google/android/inputmethod/pinyin/ClipboardPanelCompat;->equalizeRow(Landroid/view/View;Landroid/view/View;I)V

    goto :goto_3

    .line 917
    :cond_3
    new-instance v5, Landroid/view/View;

    invoke-direct {v5, p0}, Landroid/view/View;-><init>(Landroid/content/Context;)V

    new-instance v6, Landroid/widget/LinearLayout$LayoutParams;

    invoke-direct {v6, v2, v2, v7}, Landroid/widget/LinearLayout$LayoutParams;-><init>(IIF)V

    invoke-virtual {v1, v5, v6}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    .line 919
    :goto_3
    new-instance v5, Landroid/widget/LinearLayout$LayoutParams;

    invoke-direct {v5, v3, v4}, Landroid/widget/LinearLayout$LayoutParams;-><init>(II)V

    .line 921
    iput p1, v5, Landroid/widget/LinearLayout$LayoutParams;->bottomMargin:I

    .line 922
    sget-object v6, Lcom/google/android/inputmethod/pinyin/ClipboardPanelCompat;->listContainer:Landroid/widget/LinearLayout;

    invoke-virtual {v6, v1, v5}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    .line 899
    add-int/lit8 v0, v0, 0x2

    goto :goto_1

    .line 924
    :cond_4
    return-void
.end method

.method private static alignHeaderTrailing(Landroid/view/View;Landroid/view/View;)V
    .locals 2

    .line 710
    sget-object v0, Lcom/google/android/inputmethod/pinyin/ClipboardPanelCompat;->header:Landroid/widget/FrameLayout;

    .line 711
    if-nez v0, :cond_0

    return-void

    .line 712
    :cond_0
    new-instance v1, Lcom/google/android/inputmethod/pinyin/ClipboardPanelCompat$10;

    invoke-direct {v1, v0, p0, p1}, Lcom/google/android/inputmethod/pinyin/ClipboardPanelCompat$10;-><init>(Landroid/widget/FrameLayout;Landroid/view/View;Landroid/view/View;)V

    invoke-virtual {v0, v1}, Landroid/widget/FrameLayout;->post(Ljava/lang/Runnable;)Z

    .line 743
    return-void
.end method

.method private static applyContentBounds()V
    .locals 10

    .line 309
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

    .line 310
    :cond_0
    sget-object v0, Lcom/google/android/inputmethod/pinyin/ClipboardPanelCompat;->host:Landroid/view/View;

    invoke-static {v0}, Lcom/google/android/inputmethod/pinyin/ClipboardPanelCompat;->findKeyboardHolder(Landroid/view/View;)Landroid/view/View;

    move-result-object v0

    .line 311
    const/4 v1, 0x1

    const/4 v2, 0x0

    if-eqz v0, :cond_1

    invoke-virtual {v0}, Landroid/view/View;->getVisibility()I

    move-result v3

    if-nez v3, :cond_1

    .line 312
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

    .line 313
    :goto_0
    if-eqz v3, :cond_2

    invoke-virtual {v0}, Landroid/view/View;->getLeft()I

    move-result v4

    goto :goto_1

    :cond_2
    const/4 v4, 0x0

    .line 314
    :goto_1
    if-eqz v3, :cond_3

    invoke-virtual {v0}, Landroid/view/View;->getTop()I

    move-result v5

    goto :goto_2

    :cond_3
    const/4 v5, 0x0

    .line 315
    :goto_2
    const/4 v6, -0x1

    if-eqz v3, :cond_4

    invoke-virtual {v0}, Landroid/view/View;->getWidth()I

    move-result v7

    goto :goto_3

    :cond_4
    const/4 v7, -0x1

    .line 316
    :goto_3
    if-eqz v3, :cond_5

    invoke-virtual {v0}, Landroid/view/View;->getHeight()I

    move-result v6

    .line 317
    :cond_5
    sget-object v8, Lcom/google/android/inputmethod/pinyin/ClipboardPanelCompat;->panel:Landroid/view/View;

    invoke-virtual {v8}, Landroid/view/View;->getLayoutParams()Landroid/view/ViewGroup$LayoutParams;

    move-result-object v8

    instance-of v8, v8, Landroid/widget/FrameLayout$LayoutParams;

    if-nez v8, :cond_6

    return-void

    .line 318
    :cond_6
    sget-object v8, Lcom/google/android/inputmethod/pinyin/ClipboardPanelCompat;->panel:Landroid/view/View;

    invoke-virtual {v8}, Landroid/view/View;->getLayoutParams()Landroid/view/ViewGroup$LayoutParams;

    move-result-object v8

    check-cast v8, Landroid/widget/FrameLayout$LayoutParams;

    .line 319
    if-eqz v3, :cond_7

    goto :goto_4

    :cond_7
    sget-object v0, Lcom/google/android/inputmethod/pinyin/ClipboardPanelCompat;->host:Landroid/view/View;

    :goto_4
    invoke-virtual {v0}, Landroid/view/View;->getWidth()I

    move-result v0

    .line 320
    if-lez v0, :cond_8

    sget v3, Lcom/google/android/inputmethod/pinyin/ClipboardPanelCompat;->panelWidth:I

    if-eq v0, v3, :cond_8

    const/4 v3, 0x1

    goto :goto_5

    :cond_8
    const/4 v3, 0x0

    .line 321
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

    .line 323
    :cond_a
    :goto_6
    if-nez v1, :cond_b

    if-nez v3, :cond_b

    return-void

    .line 324
    :cond_b
    if-eqz v1, :cond_c

    .line 325
    new-instance v1, Landroid/widget/FrameLayout$LayoutParams;

    invoke-direct {v1, v7, v6}, Landroid/widget/FrameLayout$LayoutParams;-><init>(II)V

    .line 326
    iput v4, v1, Landroid/widget/FrameLayout$LayoutParams;->leftMargin:I

    .line 327
    iput v5, v1, Landroid/widget/FrameLayout$LayoutParams;->topMargin:I

    .line 328
    sget-object v2, Lcom/google/android/inputmethod/pinyin/ClipboardPanelCompat;->panel:Landroid/view/View;

    invoke-virtual {v2, v1}, Landroid/view/View;->setLayoutParams(Landroid/view/ViewGroup$LayoutParams;)V

    .line 330
    :cond_c
    if-eqz v3, :cond_d

    .line 331
    sput v0, Lcom/google/android/inputmethod/pinyin/ClipboardPanelCompat;->panelWidth:I

    .line 332
    sget-object v0, Lcom/google/android/inputmethod/pinyin/ClipboardPanelCompat;->panel:Landroid/view/View;

    invoke-virtual {v0}, Landroid/view/View;->getContext()Landroid/content/Context;

    move-result-object v0

    invoke-static {v0}, Lcom/google/android/inputmethod/pinyin/ClipboardPanelCompat;->refresh(Landroid/content/Context;)V

    .line 334
    :cond_d
    return-void

    .line 309
    :cond_e
    :goto_7
    return-void
.end method

.method public static bind(Landroid/content/Context;)V
    .locals 2

    .line 92
    instance-of v0, p0, Landroid/inputmethodservice/InputMethodService;

    if-eqz v0, :cond_0

    .line 93
    new-instance v0, Ljava/lang/ref/WeakReference;

    move-object v1, p0

    check-cast v1, Landroid/inputmethodservice/InputMethodService;

    invoke-direct {v0, v1}, Ljava/lang/ref/WeakReference;-><init>(Ljava/lang/Object;)V

    sput-object v0, Lcom/google/android/inputmethod/pinyin/ClipboardPanelCompat;->serviceRef:Ljava/lang/ref/WeakReference;

    .line 95
    :cond_0
    invoke-static {p0}, Lcom/google/android/inputmethod/pinyin/ClipboardPanelCompat;->installDebugTrigger(Landroid/content/Context;)V

    .line 96
    return-void
.end method

.method private static bindClick(Landroid/view/View;Landroid/view/View$OnClickListener;)V
    .locals 2

    .line 537
    const/4 v0, 0x0

    invoke-virtual {p0, v0}, Landroid/view/View;->setSoundEffectsEnabled(Z)V

    .line 538
    invoke-virtual {p0, v0}, Landroid/view/View;->setHapticFeedbackEnabled(Z)V

    .line 539
    new-instance v0, Lcom/google/android/inputmethod/pinyin/ClipboardPanelCompat$FeedbackClickListener;

    const/4 v1, 0x0

    invoke-direct {v0, p1, v1}, Lcom/google/android/inputmethod/pinyin/ClipboardPanelCompat$FeedbackClickListener;-><init>(Landroid/view/View$OnClickListener;Lcom/google/android/inputmethod/pinyin/ClipboardPanelCompat$1;)V

    invoke-virtual {p0, v0}, Landroid/view/View;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    .line 540
    return-void
.end method

.method private static bindLongClick(Landroid/view/View;Landroid/view/View$OnLongClickListener;)V
    .locals 2

    .line 543
    const/4 v0, 0x0

    invoke-virtual {p0, v0}, Landroid/view/View;->setSoundEffectsEnabled(Z)V

    .line 544
    invoke-virtual {p0, v0}, Landroid/view/View;->setHapticFeedbackEnabled(Z)V

    .line 545
    new-instance v0, Lcom/google/android/inputmethod/pinyin/ClipboardPanelCompat$FeedbackLongClickListener;

    const/4 v1, 0x0

    invoke-direct {v0, p1, v1}, Lcom/google/android/inputmethod/pinyin/ClipboardPanelCompat$FeedbackLongClickListener;-><init>(Landroid/view/View$OnLongClickListener;Lcom/google/android/inputmethod/pinyin/ClipboardPanelCompat$1;)V

    invoke-virtual {p0, v0}, Landroid/view/View;->setOnLongClickListener(Landroid/view/View$OnLongClickListener;)V

    .line 546
    return-void
.end method

.method private static blend(IIF)I
    .locals 4

    .line 1330
    const/high16 v0, 0x3f800000    # 1.0f

    sub-float/2addr v0, p2

    .line 1331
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

    .line 1332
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

    .line 1333
    and-int/lit16 p0, p0, 0xff

    int-to-float p0, p0

    mul-float p0, p0, v0

    and-int/lit16 p1, p1, 0xff

    int-to-float p1, p1

    mul-float p1, p1, p2

    add-float/2addr p0, p1

    invoke-static {p0}, Ljava/lang/Math;->round(F)I

    move-result p0

    .line 1334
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

    .line 942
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

    .line 943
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

    .line 944
    :goto_2
    new-instance v4, Landroid/widget/FrameLayout;

    invoke-direct {v4, p0}, Landroid/widget/FrameLayout;-><init>(Landroid/content/Context;)V

    .line 945
    new-instance v5, Landroid/graphics/drawable/GradientDrawable;

    invoke-direct {v5}, Landroid/graphics/drawable/GradientDrawable;-><init>()V

    .line 946
    const/high16 v6, 0x41400000    # 12.0f

    invoke-static {p0, v6}, Lcom/google/android/inputmethod/pinyin/ClipboardPanelCompat;->dp(Landroid/content/Context;F)I

    move-result v7

    int-to-float v7, v7

    invoke-virtual {v5, v7}, Landroid/graphics/drawable/GradientDrawable;->setCornerRadius(F)V

    .line 947
    if-eqz v3, :cond_3

    invoke-static {p0}, Lcom/google/android/inputmethod/pinyin/ClipboardPanelCompat;->cardSelectedColor(Landroid/content/Context;)I

    move-result v7

    goto :goto_3

    :cond_3
    invoke-static {p0}, Lcom/google/android/inputmethod/pinyin/ClipboardPanelCompat;->cardColor(Landroid/content/Context;)I

    move-result v7

    :goto_3
    invoke-virtual {v5, v7}, Landroid/graphics/drawable/GradientDrawable;->setColor(I)V

    .line 948
    if-eqz v3, :cond_4

    const/high16 v3, 0x40000000    # 2.0f

    invoke-static {p0, v3}, Lcom/google/android/inputmethod/pinyin/ClipboardPanelCompat;->dp(Landroid/content/Context;F)I

    move-result v3

    invoke-static {p0}, Lcom/google/android/inputmethod/pinyin/ClipboardPanelCompat;->textColor(Landroid/content/Context;)I

    move-result v7

    invoke-virtual {v5, v3, v7}, Landroid/graphics/drawable/GradientDrawable;->setStroke(II)V

    .line 949
    :cond_4
    new-instance v3, Landroid/graphics/drawable/GradientDrawable;

    invoke-direct {v3}, Landroid/graphics/drawable/GradientDrawable;-><init>()V

    .line 950
    invoke-static {p0, v6}, Lcom/google/android/inputmethod/pinyin/ClipboardPanelCompat;->dp(Landroid/content/Context;F)I

    move-result v7

    int-to-float v7, v7

    invoke-virtual {v3, v7}, Landroid/graphics/drawable/GradientDrawable;->setCornerRadius(F)V

    .line 951
    const/4 v7, -0x1

    invoke-virtual {v3, v7}, Landroid/graphics/drawable/GradientDrawable;->setColor(I)V

    .line 952
    new-instance v8, Landroid/graphics/drawable/RippleDrawable;

    .line 953
    invoke-static {p0}, Lcom/google/android/inputmethod/pinyin/ClipboardPanelCompat;->textColor(Landroid/content/Context;)I

    move-result v9

    const v10, 0x3df5c28f    # 0.12f

    invoke-static {v9, v10}, Lcom/google/android/inputmethod/pinyin/ClipboardPanelCompat;->withAlpha(IF)I

    move-result v9

    invoke-static {v9}, Landroid/content/res/ColorStateList;->valueOf(I)Landroid/content/res/ColorStateList;

    move-result-object v9

    invoke-direct {v8, v9, v5, v3}, Landroid/graphics/drawable/RippleDrawable;-><init>(Landroid/content/res/ColorStateList;Landroid/graphics/drawable/Drawable;Landroid/graphics/drawable/Drawable;)V

    .line 952
    invoke-virtual {v4, v8}, Landroid/widget/FrameLayout;->setBackground(Landroid/graphics/drawable/Drawable;)V

    .line 955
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

    .line 956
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

    .line 957
    :goto_6
    if-eqz v3, :cond_8

    sget-boolean v8, Lcom/google/android/inputmethod/pinyin/ClipboardPanelCompat;->deleteMode:Z

    if-nez v8, :cond_8

    const/4 v8, 0x1

    goto :goto_7

    :cond_8
    const/4 v8, 0x0

    .line 958
    :goto_7
    new-instance v9, Landroid/widget/TextView;

    invoke-direct {v9, p0}, Landroid/widget/TextView;-><init>(Landroid/content/Context;)V

    .line 959
    if-eqz v3, :cond_9

    if-nez v5, :cond_9

    .line 960
    iget-object v10, p1, Lcom/google/android/inputmethod/pinyin/ClipboardHistoryCompat$Entry;->text:Ljava/lang/String;

    invoke-static {v10}, Lcom/google/android/inputmethod/pinyin/SensitiveClipboardCompat;->mask(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v10

    goto :goto_8

    :cond_9
    iget-object v10, p1, Lcom/google/android/inputmethod/pinyin/ClipboardHistoryCompat$Entry;->text:Ljava/lang/String;

    .line 959
    :goto_8
    invoke-virtual {v9, v10}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    .line 961
    const/4 v10, 0x2

    invoke-virtual {v9, v10}, Landroid/widget/TextView;->setMaxLines(I)V

    .line 962
    sget-object v11, Landroid/text/TextUtils$TruncateAt;->END:Landroid/text/TextUtils$TruncateAt;

    invoke-virtual {v9, v11}, Landroid/widget/TextView;->setEllipsize(Landroid/text/TextUtils$TruncateAt;)V

    .line 963
    const/high16 v11, 0x41600000    # 14.0f

    invoke-virtual {v9, v10, v11}, Landroid/widget/TextView;->setTextSize(IF)V

    .line 964
    invoke-static {p0}, Lcom/google/android/inputmethod/pinyin/ClipboardPanelCompat;->textColor(Landroid/content/Context;)I

    move-result v10

    invoke-virtual {v9, v10}, Landroid/widget/TextView;->setTextColor(I)V

    .line 965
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

    .line 966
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

    .line 967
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

    .line 968
    const/high16 v8, 0x42500000    # 52.0f

    invoke-static {p0, v8}, Lcom/google/android/inputmethod/pinyin/ClipboardPanelCompat;->dp(Landroid/content/Context;F)I

    move-result v8

    invoke-virtual {v9, v8}, Landroid/widget/TextView;->setMinHeight(I)V

    .line 969
    const/16 v8, 0x10

    invoke-virtual {v9, v8}, Landroid/widget/TextView;->setGravity(I)V

    .line 970
    new-instance v10, Landroid/widget/FrameLayout$LayoutParams;

    const/4 v12, -0x2

    invoke-direct {v10, v7, v12}, Landroid/widget/FrameLayout$LayoutParams;-><init>(II)V

    invoke-virtual {v4, v9, v10}, Landroid/widget/FrameLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    .line 972
    if-eqz v3, :cond_e

    if-nez v5, :cond_e

    .line 973
    const-string v7, "clipboard_panel_sensitive_content_desc"

    invoke-static {p0, v7}, Lcom/google/android/inputmethod/pinyin/ClipboardPanelCompat;->text(Landroid/content/Context;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v7

    invoke-virtual {v4, v7}, Landroid/widget/FrameLayout;->setContentDescription(Ljava/lang/CharSequence;)V

    .line 976
    :cond_e
    sget-boolean v7, Lcom/google/android/inputmethod/pinyin/ClipboardPanelCompat;->deleteMode:Z

    const v9, 0x800035

    const/high16 v10, 0x41000000    # 8.0f

    if-eqz v7, :cond_11

    .line 977
    new-instance v3, Landroid/widget/FrameLayout;

    invoke-direct {v3, p0}, Landroid/widget/FrameLayout;-><init>(Landroid/content/Context;)V

    .line 978
    new-instance v5, Landroid/graphics/drawable/GradientDrawable;

    invoke-direct {v5}, Landroid/graphics/drawable/GradientDrawable;-><init>()V

    .line 979
    invoke-virtual {v5, v1}, Landroid/graphics/drawable/GradientDrawable;->setShape(I)V

    .line 980
    if-eqz v0, :cond_f

    .line 981
    invoke-static {p0}, Lcom/google/android/inputmethod/pinyin/ClipboardPanelCompat;->textColor(Landroid/content/Context;)I

    move-result v1

    invoke-virtual {v5, v1}, Landroid/graphics/drawable/GradientDrawable;->setColor(I)V

    goto :goto_b

    .line 983
    :cond_f
    invoke-virtual {v5, v2}, Landroid/graphics/drawable/GradientDrawable;->setColor(I)V

    .line 984
    const/high16 v1, 0x3fc00000    # 1.5f

    invoke-static {p0, v1}, Lcom/google/android/inputmethod/pinyin/ClipboardPanelCompat;->dp(Landroid/content/Context;F)I

    move-result v1

    invoke-static {p0}, Lcom/google/android/inputmethod/pinyin/ClipboardPanelCompat;->secondaryColor(Landroid/content/Context;)I

    move-result v2

    invoke-virtual {v5, v1, v2}, Landroid/graphics/drawable/GradientDrawable;->setStroke(II)V

    .line 986
    :goto_b
    invoke-virtual {v3, v5}, Landroid/widget/FrameLayout;->setBackground(Landroid/graphics/drawable/Drawable;)V

    .line 987
    if-eqz v0, :cond_10

    .line 988
    const-string v0, "ic_clipboard_panel_check"

    sget v1, Lcom/google/android/inputmethod/pinyin/ClipboardPanelCompat;->surfaceColor:I

    invoke-static {p0, v0, v1}, Lcom/google/android/inputmethod/pinyin/ClipboardPanelCompat;->iconView(Landroid/content/Context;Ljava/lang/String;I)Landroid/widget/ImageView;

    move-result-object v0

    .line 989
    new-instance v1, Landroid/widget/FrameLayout$LayoutParams;

    .line 990
    invoke-static {p0, v6}, Lcom/google/android/inputmethod/pinyin/ClipboardPanelCompat;->dp(Landroid/content/Context;F)I

    move-result v2

    invoke-static {p0, v6}, Lcom/google/android/inputmethod/pinyin/ClipboardPanelCompat;->dp(Landroid/content/Context;F)I

    move-result v5

    const/16 v6, 0x11

    invoke-direct {v1, v2, v5, v6}, Landroid/widget/FrameLayout$LayoutParams;-><init>(III)V

    .line 991
    invoke-virtual {v3, v0, v1}, Landroid/widget/FrameLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    .line 993
    :cond_10
    new-instance v0, Landroid/widget/FrameLayout$LayoutParams;

    .line 994
    const/high16 v1, 0x41900000    # 18.0f

    invoke-static {p0, v1}, Lcom/google/android/inputmethod/pinyin/ClipboardPanelCompat;->dp(Landroid/content/Context;F)I

    move-result v2

    invoke-static {p0, v1}, Lcom/google/android/inputmethod/pinyin/ClipboardPanelCompat;->dp(Landroid/content/Context;F)I

    move-result v1

    invoke-direct {v0, v2, v1, v9}, Landroid/widget/FrameLayout$LayoutParams;-><init>(III)V

    .line 995
    invoke-static {p0, v10}, Lcom/google/android/inputmethod/pinyin/ClipboardPanelCompat;->dp(Landroid/content/Context;F)I

    move-result v1

    iput v1, v0, Landroid/widget/FrameLayout$LayoutParams;->topMargin:I

    .line 996
    invoke-static {p0, v10}, Lcom/google/android/inputmethod/pinyin/ClipboardPanelCompat;->dp(Landroid/content/Context;F)I

    move-result p0

    iput p0, v0, Landroid/widget/FrameLayout$LayoutParams;->rightMargin:I

    .line 997
    invoke-virtual {v4, v3, v0}, Landroid/widget/FrameLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    .line 998
    goto/16 :goto_f

    :cond_11
    const-string v0, "ic_clipboard_panel_pin"

    const/high16 v1, 0x41800000    # 16.0f

    if-eqz v3, :cond_15

    .line 999
    new-instance v3, Landroid/widget/LinearLayout;

    invoke-direct {v3, p0}, Landroid/widget/LinearLayout;-><init>(Landroid/content/Context;)V

    .line 1000
    invoke-virtual {v3, v2}, Landroid/widget/LinearLayout;->setOrientation(I)V

    .line 1001
    invoke-virtual {v3, v8}, Landroid/widget/LinearLayout;->setGravity(I)V

    .line 1002
    iget-boolean v2, p1, Lcom/google/android/inputmethod/pinyin/ClipboardHistoryCompat$Entry;->pinned:Z

    const/high16 v6, 0x40800000    # 4.0f

    if-eqz v2, :cond_12

    .line 1003
    invoke-static {p0}, Lcom/google/android/inputmethod/pinyin/ClipboardPanelCompat;->secondaryColor(Landroid/content/Context;)I

    move-result v2

    invoke-static {p0, v0, v2}, Lcom/google/android/inputmethod/pinyin/ClipboardPanelCompat;->iconView(Landroid/content/Context;Ljava/lang/String;I)Landroid/widget/ImageView;

    move-result-object v0

    .line 1004
    new-instance v2, Landroid/widget/LinearLayout$LayoutParams;

    .line 1005
    invoke-static {p0, v1}, Lcom/google/android/inputmethod/pinyin/ClipboardPanelCompat;->dp(Landroid/content/Context;F)I

    move-result v7

    invoke-static {p0, v1}, Lcom/google/android/inputmethod/pinyin/ClipboardPanelCompat;->dp(Landroid/content/Context;F)I

    move-result v1

    invoke-direct {v2, v7, v1}, Landroid/widget/LinearLayout$LayoutParams;-><init>(II)V

    .line 1006
    invoke-static {p0, v6}, Lcom/google/android/inputmethod/pinyin/ClipboardPanelCompat;->dp(Landroid/content/Context;F)I

    move-result v1

    invoke-virtual {v2, v1}, Landroid/widget/LinearLayout$LayoutParams;->setMarginEnd(I)V

    .line 1007
    invoke-virtual {v3, v0, v2}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    .line 1009
    :cond_12
    nop

    .line 1010
    if-eqz v5, :cond_13

    const-string v0, "ic_clipboard_panel_eye_off"

    goto :goto_c

    :cond_13
    const-string v0, "ic_clipboard_panel_eye"

    .line 1011
    :goto_c
    invoke-static {p0}, Lcom/google/android/inputmethod/pinyin/ClipboardPanelCompat;->secondaryColor(Landroid/content/Context;)I

    move-result v1

    .line 1009
    const/16 v2, 0x8

    invoke-static {p0, v0, v1, v11, v2}, Lcom/google/android/inputmethod/pinyin/ClipboardPanelCompat;->iconButton(Landroid/content/Context;Ljava/lang/String;III)Landroid/widget/ImageButton;

    move-result-object v0

    .line 1012
    if-eqz v5, :cond_14

    .line 1013
    const-string v1, "clipboard_panel_hide_revealed"

    goto :goto_d

    :cond_14
    const-string v1, "clipboard_panel_show_revealed"

    .line 1012
    :goto_d
    invoke-static {p0, v1}, Lcom/google/android/inputmethod/pinyin/ClipboardPanelCompat;->text(Landroid/content/Context;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v0, v1}, Landroid/widget/ImageButton;->setContentDescription(Ljava/lang/CharSequence;)V

    .line 1014
    new-instance v1, Lcom/google/android/inputmethod/pinyin/ClipboardPanelCompat$14;

    invoke-direct {v1, p1}, Lcom/google/android/inputmethod/pinyin/ClipboardPanelCompat$14;-><init>(Lcom/google/android/inputmethod/pinyin/ClipboardHistoryCompat$Entry;)V

    invoke-static {v0, v1}, Lcom/google/android/inputmethod/pinyin/ClipboardPanelCompat;->bindClick(Landroid/view/View;Landroid/view/View$OnClickListener;)V

    .line 1020
    new-instance v1, Landroid/widget/LinearLayout$LayoutParams;

    const/high16 v2, 0x42100000    # 36.0f

    invoke-static {p0, v2}, Lcom/google/android/inputmethod/pinyin/ClipboardPanelCompat;->dp(Landroid/content/Context;F)I

    move-result v5

    invoke-static {p0, v2}, Lcom/google/android/inputmethod/pinyin/ClipboardPanelCompat;->dp(Landroid/content/Context;F)I

    move-result v2

    invoke-direct {v1, v5, v2}, Landroid/widget/LinearLayout$LayoutParams;-><init>(II)V

    invoke-virtual {v3, v0, v1}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    .line 1021
    new-instance v0, Landroid/widget/FrameLayout$LayoutParams;

    const v1, 0x800015

    invoke-direct {v0, v12, v12, v1}, Landroid/widget/FrameLayout$LayoutParams;-><init>(III)V

    .line 1024
    invoke-static {p0, v6}, Lcom/google/android/inputmethod/pinyin/ClipboardPanelCompat;->dp(Landroid/content/Context;F)I

    move-result p0

    iput p0, v0, Landroid/widget/FrameLayout$LayoutParams;->rightMargin:I

    .line 1025
    invoke-virtual {v4, v3, v0}, Landroid/widget/FrameLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    goto :goto_e

    .line 1026
    :cond_15
    iget-boolean v2, p1, Lcom/google/android/inputmethod/pinyin/ClipboardHistoryCompat$Entry;->pinned:Z

    if-eqz v2, :cond_16

    .line 1027
    invoke-static {p0}, Lcom/google/android/inputmethod/pinyin/ClipboardPanelCompat;->secondaryColor(Landroid/content/Context;)I

    move-result v2

    invoke-static {p0, v0, v2}, Lcom/google/android/inputmethod/pinyin/ClipboardPanelCompat;->iconView(Landroid/content/Context;Ljava/lang/String;I)Landroid/widget/ImageView;

    move-result-object v0

    .line 1028
    new-instance v2, Landroid/widget/FrameLayout$LayoutParams;

    .line 1029
    invoke-static {p0, v1}, Lcom/google/android/inputmethod/pinyin/ClipboardPanelCompat;->dp(Landroid/content/Context;F)I

    move-result v3

    invoke-static {p0, v1}, Lcom/google/android/inputmethod/pinyin/ClipboardPanelCompat;->dp(Landroid/content/Context;F)I

    move-result v1

    invoke-direct {v2, v3, v1, v9}, Landroid/widget/FrameLayout$LayoutParams;-><init>(III)V

    .line 1030
    invoke-static {p0, v10}, Lcom/google/android/inputmethod/pinyin/ClipboardPanelCompat;->dp(Landroid/content/Context;F)I

    move-result v1

    iput v1, v2, Landroid/widget/FrameLayout$LayoutParams;->topMargin:I

    .line 1031
    invoke-static {p0, v10}, Lcom/google/android/inputmethod/pinyin/ClipboardPanelCompat;->dp(Landroid/content/Context;F)I

    move-result p0

    iput p0, v2, Landroid/widget/FrameLayout$LayoutParams;->rightMargin:I

    .line 1032
    invoke-virtual {v4, v0, v2}, Landroid/widget/FrameLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    goto :goto_f

    .line 1026
    :cond_16
    :goto_e
    nop

    .line 1035
    :goto_f
    new-instance p0, Lcom/google/android/inputmethod/pinyin/ClipboardPanelCompat$15;

    invoke-direct {p0, p1}, Lcom/google/android/inputmethod/pinyin/ClipboardPanelCompat$15;-><init>(Lcom/google/android/inputmethod/pinyin/ClipboardHistoryCompat$Entry;)V

    invoke-static {v4, p0}, Lcom/google/android/inputmethod/pinyin/ClipboardPanelCompat;->bindClick(Landroid/view/View;Landroid/view/View$OnClickListener;)V

    .line 1050
    sget-boolean p0, Lcom/google/android/inputmethod/pinyin/ClipboardPanelCompat;->deleteMode:Z

    if-nez p0, :cond_17

    .line 1051
    new-instance p0, Lcom/google/android/inputmethod/pinyin/ClipboardPanelCompat$16;

    invoke-direct {p0, p1}, Lcom/google/android/inputmethod/pinyin/ClipboardPanelCompat$16;-><init>(Lcom/google/android/inputmethod/pinyin/ClipboardHistoryCompat$Entry;)V

    invoke-static {v4, p0}, Lcom/google/android/inputmethod/pinyin/ClipboardPanelCompat;->bindLongClick(Landroid/view/View;Landroid/view/View$OnLongClickListener;)V

    .line 1059
    :cond_17
    iget-wide v0, p1, Lcom/google/android/inputmethod/pinyin/ClipboardHistoryCompat$Entry;->id:J

    sget-wide v2, Lcom/google/android/inputmethod/pinyin/ClipboardPanelCompat;->menuEntryId:J

    cmp-long p0, v0, v2

    if-nez p0, :cond_18

    sget-boolean p0, Lcom/google/android/inputmethod/pinyin/ClipboardPanelCompat;->deleteMode:Z

    if-nez p0, :cond_18

    .line 1060
    sput-object v4, Lcom/google/android/inputmethod/pinyin/ClipboardPanelCompat;->pendingMenuAnchor:Landroid/view/View;

    .line 1061
    sput-object p1, Lcom/google/android/inputmethod/pinyin/ClipboardPanelCompat;->pendingMenuEntry:Lcom/google/android/inputmethod/pinyin/ClipboardHistoryCompat$Entry;

    .line 1063
    :cond_18
    return-object v4
.end method

.method private static buildEmpty(Landroid/content/Context;)Landroid/view/View;
    .locals 7

    .line 1215
    new-instance v0, Landroid/widget/LinearLayout;

    invoke-direct {v0, p0}, Landroid/widget/LinearLayout;-><init>(Landroid/content/Context;)V

    .line 1216
    const/4 v1, 0x1

    invoke-virtual {v0, v1}, Landroid/widget/LinearLayout;->setOrientation(I)V

    .line 1217
    const/16 v2, 0x11

    invoke-virtual {v0, v2}, Landroid/widget/LinearLayout;->setGravity(I)V

    .line 1219
    new-instance v3, Landroid/widget/FrameLayout;

    invoke-direct {v3, p0}, Landroid/widget/FrameLayout;-><init>(Landroid/content/Context;)V

    .line 1220
    new-instance v4, Landroid/graphics/drawable/GradientDrawable;

    invoke-direct {v4}, Landroid/graphics/drawable/GradientDrawable;-><init>()V

    .line 1221
    invoke-virtual {v4, v1}, Landroid/graphics/drawable/GradientDrawable;->setShape(I)V

    .line 1222
    invoke-static {p0}, Lcom/google/android/inputmethod/pinyin/ClipboardPanelCompat;->cardColor(Landroid/content/Context;)I

    move-result v1

    invoke-virtual {v4, v1}, Landroid/graphics/drawable/GradientDrawable;->setColor(I)V

    .line 1223
    invoke-virtual {v3, v4}, Landroid/widget/FrameLayout;->setBackground(Landroid/graphics/drawable/Drawable;)V

    .line 1224
    const-string v1, "ic_access_point_clipboard"

    invoke-static {p0}, Lcom/google/android/inputmethod/pinyin/ClipboardPanelCompat;->secondaryColor(Landroid/content/Context;)I

    move-result v4

    invoke-static {p0, v1, v4}, Lcom/google/android/inputmethod/pinyin/ClipboardPanelCompat;->iconView(Landroid/content/Context;Ljava/lang/String;I)Landroid/widget/ImageView;

    move-result-object v1

    .line 1225
    new-instance v4, Landroid/widget/FrameLayout$LayoutParams;

    .line 1226
    const/high16 v5, 0x41d00000    # 26.0f

    invoke-static {p0, v5}, Lcom/google/android/inputmethod/pinyin/ClipboardPanelCompat;->dp(Landroid/content/Context;F)I

    move-result v6

    invoke-static {p0, v5}, Lcom/google/android/inputmethod/pinyin/ClipboardPanelCompat;->dp(Landroid/content/Context;F)I

    move-result v5

    invoke-direct {v4, v6, v5, v2}, Landroid/widget/FrameLayout$LayoutParams;-><init>(III)V

    .line 1225
    invoke-virtual {v3, v1, v4}, Landroid/widget/FrameLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    .line 1227
    new-instance v1, Landroid/widget/LinearLayout$LayoutParams;

    const/high16 v2, 0x42600000    # 56.0f

    invoke-static {p0, v2}, Lcom/google/android/inputmethod/pinyin/ClipboardPanelCompat;->dp(Landroid/content/Context;F)I

    move-result v4

    invoke-static {p0, v2}, Lcom/google/android/inputmethod/pinyin/ClipboardPanelCompat;->dp(Landroid/content/Context;F)I

    move-result v2

    invoke-direct {v1, v4, v2}, Landroid/widget/LinearLayout$LayoutParams;-><init>(II)V

    invoke-virtual {v0, v3, v1}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    .line 1229
    new-instance v1, Landroid/widget/TextView;

    invoke-direct {v1, p0}, Landroid/widget/TextView;-><init>(Landroid/content/Context;)V

    .line 1230
    const-string v2, "clipboard_panel_empty_hint"

    invoke-static {p0, v2}, Lcom/google/android/inputmethod/pinyin/ClipboardPanelCompat;->text(Landroid/content/Context;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v2

    invoke-virtual {v1, v2}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    .line 1231
    const/4 v2, 0x2

    const/high16 v3, 0x41500000    # 13.0f

    invoke-virtual {v1, v2, v3}, Landroid/widget/TextView;->setTextSize(IF)V

    .line 1232
    invoke-static {p0}, Lcom/google/android/inputmethod/pinyin/ClipboardPanelCompat;->secondaryColor(Landroid/content/Context;)I

    move-result v2

    invoke-virtual {v1, v2}, Landroid/widget/TextView;->setTextColor(I)V

    .line 1233
    new-instance v2, Landroid/widget/LinearLayout$LayoutParams;

    const/4 v3, -0x2

    invoke-direct {v2, v3, v3}, Landroid/widget/LinearLayout$LayoutParams;-><init>(II)V

    .line 1235
    const/high16 v3, 0x41400000    # 12.0f

    invoke-static {p0, v3}, Lcom/google/android/inputmethod/pinyin/ClipboardPanelCompat;->dp(Landroid/content/Context;F)I

    move-result p0

    iput p0, v2, Landroid/widget/LinearLayout$LayoutParams;->topMargin:I

    .line 1236
    invoke-virtual {v0, v1, v2}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    .line 1237
    return-object v0
.end method

.method private static buildPanel(Landroid/content/Context;Landroid/view/View;)Landroid/view/View;
    .locals 10

    .line 1152
    new-instance v0, Landroid/widget/FrameLayout;

    invoke-direct {v0, p0}, Landroid/widget/FrameLayout;-><init>(Landroid/content/Context;)V

    .line 1153
    const/4 v1, 0x1

    invoke-virtual {v0, v1}, Landroid/widget/FrameLayout;->setClickable(Z)V

    .line 1154
    invoke-virtual {p1}, Landroid/view/View;->getBackground()Landroid/graphics/drawable/Drawable;

    move-result-object p1

    .line 1155
    const v2, -0xe0e0e1

    if-eqz p1, :cond_0

    invoke-virtual {p1}, Landroid/graphics/drawable/Drawable;->getConstantState()Landroid/graphics/drawable/Drawable$ConstantState;

    move-result-object v3

    if-eqz v3, :cond_0

    .line 1156
    invoke-virtual {p1}, Landroid/graphics/drawable/Drawable;->getConstantState()Landroid/graphics/drawable/Drawable$ConstantState;

    move-result-object p1

    .line 1157
    invoke-virtual {p0}, Landroid/content/Context;->getResources()Landroid/content/res/Resources;

    move-result-object v3

    invoke-virtual {p1, v3}, Landroid/graphics/drawable/Drawable$ConstantState;->newDrawable(Landroid/content/res/Resources;)Landroid/graphics/drawable/Drawable;

    move-result-object p1

    invoke-virtual {p1}, Landroid/graphics/drawable/Drawable;->mutate()Landroid/graphics/drawable/Drawable;

    move-result-object p1

    .line 1156
    invoke-virtual {v0, p1}, Landroid/widget/FrameLayout;->setBackground(Landroid/graphics/drawable/Drawable;)V

    goto :goto_0

    .line 1159
    :cond_0
    const-string p1, "BgKeyboardArea"

    invoke-static {p0, p1}, Lcom/google/android/inputmethod/pinyin/ClipboardPanelCompat;->themeDrawable(Landroid/content/Context;Ljava/lang/String;)Landroid/graphics/drawable/Drawable;

    move-result-object p1

    .line 1160
    if-eqz p1, :cond_1

    .line 1161
    invoke-virtual {v0, p1}, Landroid/widget/FrameLayout;->setBackground(Landroid/graphics/drawable/Drawable;)V

    goto :goto_0

    .line 1163
    :cond_1
    invoke-virtual {v0, v2}, Landroid/widget/FrameLayout;->setBackgroundColor(I)V

    .line 1166
    :goto_0
    invoke-virtual {v0}, Landroid/widget/FrameLayout;->getBackground()Landroid/graphics/drawable/Drawable;

    move-result-object p1

    invoke-static {p1, v2}, Lcom/google/android/inputmethod/pinyin/ClipboardPanelCompat;->sampleSurface(Landroid/graphics/drawable/Drawable;I)I

    move-result p1

    sput p1, Lcom/google/android/inputmethod/pinyin/ClipboardPanelCompat;->surfaceColor:I

    .line 1167
    new-instance p1, Lcom/google/android/inputmethod/pinyin/ClipboardPanelCompat$20;

    invoke-direct {p1}, Lcom/google/android/inputmethod/pinyin/ClipboardPanelCompat$20;-><init>()V

    invoke-static {v0, p1}, Lcom/google/android/inputmethod/pinyin/ClipboardPanelCompat;->bindClick(Landroid/view/View;Landroid/view/View$OnClickListener;)V

    .line 1176
    new-instance p1, Landroid/widget/LinearLayout;

    invoke-direct {p1, p0}, Landroid/widget/LinearLayout;-><init>(Landroid/content/Context;)V

    .line 1177
    invoke-virtual {p1, v1}, Landroid/widget/LinearLayout;->setOrientation(I)V

    .line 1178
    new-instance v2, Landroid/widget/FrameLayout;

    invoke-direct {v2, p0}, Landroid/widget/FrameLayout;-><init>(Landroid/content/Context;)V

    sput-object v2, Lcom/google/android/inputmethod/pinyin/ClipboardPanelCompat;->header:Landroid/widget/FrameLayout;

    .line 1179
    sget-object v2, Lcom/google/android/inputmethod/pinyin/ClipboardPanelCompat;->header:Landroid/widget/FrameLayout;

    new-instance v3, Landroid/widget/LinearLayout$LayoutParams;

    .line 1180
    invoke-static {p0}, Lcom/google/android/inputmethod/pinyin/ClipboardPanelCompat;->headerHeight(Landroid/content/Context;)I

    move-result v4

    const/4 v5, -0x1

    invoke-direct {v3, v5, v4}, Landroid/widget/LinearLayout$LayoutParams;-><init>(II)V

    .line 1179
    invoke-virtual {p1, v2, v3}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    .line 1182
    new-instance v2, Landroid/view/View;

    invoke-direct {v2, p0}, Landroid/view/View;-><init>(Landroid/content/Context;)V

    .line 1183
    invoke-static {p0}, Lcom/google/android/inputmethod/pinyin/ClipboardPanelCompat;->dividerColor(Landroid/content/Context;)I

    move-result v3

    invoke-virtual {v2, v3}, Landroid/view/View;->setBackgroundColor(I)V

    .line 1184
    new-instance v3, Landroid/widget/LinearLayout$LayoutParams;

    .line 1185
    const/high16 v4, 0x3f800000    # 1.0f

    invoke-static {p0, v4}, Lcom/google/android/inputmethod/pinyin/ClipboardPanelCompat;->dp(Landroid/content/Context;F)I

    move-result v6

    invoke-static {v1, v6}, Ljava/lang/Math;->max(II)I

    move-result v6

    invoke-direct {v3, v5, v6}, Landroid/widget/LinearLayout$LayoutParams;-><init>(II)V

    .line 1186
    const/high16 v6, 0x41800000    # 16.0f

    invoke-static {p0, v6}, Lcom/google/android/inputmethod/pinyin/ClipboardPanelCompat;->dp(Landroid/content/Context;F)I

    move-result v7

    iput v7, v3, Landroid/widget/LinearLayout$LayoutParams;->leftMargin:I

    .line 1187
    invoke-static {p0, v6}, Lcom/google/android/inputmethod/pinyin/ClipboardPanelCompat;->dp(Landroid/content/Context;F)I

    move-result v7

    iput v7, v3, Landroid/widget/LinearLayout$LayoutParams;->rightMargin:I

    .line 1188
    invoke-virtual {p1, v2, v3}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    .line 1190
    new-instance v2, Landroid/widget/ScrollView;

    invoke-direct {v2, p0}, Landroid/widget/ScrollView;-><init>(Landroid/content/Context;)V

    .line 1191
    invoke-virtual {v2, v1}, Landroid/widget/ScrollView;->setVerticalScrollBarEnabled(Z)V

    .line 1192
    const/4 v3, 0x0

    invoke-virtual {v2, v3}, Landroid/widget/ScrollView;->setScrollbarFadingEnabled(Z)V

    .line 1193
    sput-object v2, Lcom/google/android/inputmethod/pinyin/ClipboardPanelCompat;->listScroll:Landroid/widget/ScrollView;

    .line 1194
    new-instance v7, Landroid/widget/LinearLayout;

    invoke-direct {v7, p0}, Landroid/widget/LinearLayout;-><init>(Landroid/content/Context;)V

    sput-object v7, Lcom/google/android/inputmethod/pinyin/ClipboardPanelCompat;->listContainer:Landroid/widget/LinearLayout;

    .line 1195
    sget-object v7, Lcom/google/android/inputmethod/pinyin/ClipboardPanelCompat;->listContainer:Landroid/widget/LinearLayout;

    invoke-virtual {v7, v1}, Landroid/widget/LinearLayout;->setOrientation(I)V

    .line 1196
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

    .line 1197
    sget-object v1, Lcom/google/android/inputmethod/pinyin/ClipboardPanelCompat;->listContainer:Landroid/widget/LinearLayout;

    new-instance v6, Landroid/widget/FrameLayout$LayoutParams;

    const/4 v7, -0x2

    invoke-direct {v6, v5, v7}, Landroid/widget/FrameLayout$LayoutParams;-><init>(II)V

    invoke-virtual {v2, v1, v6}, Landroid/widget/ScrollView;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    .line 1199
    new-instance v1, Landroid/widget/LinearLayout$LayoutParams;

    invoke-direct {v1, v5, v3, v4}, Landroid/widget/LinearLayout$LayoutParams;-><init>(IIF)V

    invoke-virtual {p1, v2, v1}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    .line 1202
    invoke-static {p0}, Lcom/google/android/inputmethod/pinyin/ClipboardPanelCompat;->buildEmpty(Landroid/content/Context;)Landroid/view/View;

    move-result-object v1

    sput-object v1, Lcom/google/android/inputmethod/pinyin/ClipboardPanelCompat;->emptyView:Landroid/view/View;

    .line 1203
    sget-object v1, Lcom/google/android/inputmethod/pinyin/ClipboardPanelCompat;->emptyView:Landroid/view/View;

    new-instance v2, Landroid/widget/LinearLayout$LayoutParams;

    invoke-direct {v2, v5, v3, v4}, Landroid/widget/LinearLayout$LayoutParams;-><init>(IIF)V

    invoke-virtual {p1, v1, v2}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    .line 1206
    new-instance v1, Landroid/widget/FrameLayout$LayoutParams;

    invoke-direct {v1, v5, v5}, Landroid/widget/FrameLayout$LayoutParams;-><init>(II)V

    invoke-virtual {v0, p1, v1}, Landroid/widget/FrameLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    .line 1208
    new-instance p1, Landroid/widget/FrameLayout;

    invoke-direct {p1, p0}, Landroid/widget/FrameLayout;-><init>(Landroid/content/Context;)V

    sput-object p1, Lcom/google/android/inputmethod/pinyin/ClipboardPanelCompat;->overlay:Landroid/widget/FrameLayout;

    .line 1209
    sget-object p0, Lcom/google/android/inputmethod/pinyin/ClipboardPanelCompat;->overlay:Landroid/widget/FrameLayout;

    new-instance p1, Landroid/widget/FrameLayout$LayoutParams;

    invoke-direct {p1, v5, v5}, Landroid/widget/FrameLayout$LayoutParams;-><init>(II)V

    invoke-virtual {v0, p0, p1}, Landroid/widget/FrameLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    .line 1211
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

    .line 872
    new-instance v0, Ljava/util/ArrayList;

    invoke-direct {v0}, Ljava/util/ArrayList;-><init>()V

    .line 873
    new-instance v1, Ljava/util/ArrayList;

    invoke-direct {v1}, Ljava/util/ArrayList;-><init>()V

    .line 874
    invoke-interface {p1}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object p1

    :goto_0
    invoke-interface {p1}, Ljava/util/Iterator;->hasNext()Z

    move-result v2

    if-eqz v2, :cond_1

    invoke-interface {p1}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Lcom/google/android/inputmethod/pinyin/ClipboardHistoryCompat$Entry;

    .line 875
    iget-boolean v3, v2, Lcom/google/android/inputmethod/pinyin/ClipboardHistoryCompat$Entry;->pinned:Z

    if-eqz v3, :cond_0

    invoke-interface {v0, v2}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    goto :goto_1

    .line 876
    :cond_0
    invoke-interface {v1, v2}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    .line 877
    :goto_1
    goto :goto_0

    .line 878
    :cond_1
    const-string p1, "clipboard_panel_section_pinned"

    invoke-static {p0, p1}, Lcom/google/android/inputmethod/pinyin/ClipboardPanelCompat;->text(Landroid/content/Context;Ljava/lang/String;)Ljava/lang/String;

    move-result-object p1

    const/4 v2, 0x1

    invoke-static {p0, p1, v0, v2}, Lcom/google/android/inputmethod/pinyin/ClipboardPanelCompat;->addSection(Landroid/content/Context;Ljava/lang/String;Ljava/util/List;Z)V

    .line 879
    const-string p1, "clipboard_panel_section_recent"

    invoke-static {p0, p1}, Lcom/google/android/inputmethod/pinyin/ClipboardPanelCompat;->text(Landroid/content/Context;Ljava/lang/String;)Ljava/lang/String;

    move-result-object p1

    const/4 v0, 0x0

    invoke-static {p0, p1, v1, v0}, Lcom/google/android/inputmethod/pinyin/ClipboardPanelCompat;->addSection(Landroid/content/Context;Ljava/lang/String;Ljava/util/List;Z)V

    .line 880
    return-void
.end method

.method private static candidateTextColor(Landroid/content/Context;)Ljava/lang/Integer;
    .locals 5

    .line 1293
    invoke-virtual {p0}, Landroid/content/Context;->getResources()Landroid/content/res/Resources;

    move-result-object v0

    .line 1294
    invoke-virtual {p0}, Landroid/content/Context;->getPackageName()Ljava/lang/String;

    move-result-object v1

    .line 1293
    const-string v2, "softkey_candidate"

    const-string v3, "layout"

    invoke-virtual {v0, v2, v3, v1}, Landroid/content/res/Resources;->getIdentifier(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)I

    move-result v0

    .line 1295
    invoke-virtual {p0}, Landroid/content/Context;->getResources()Landroid/content/res/Resources;

    move-result-object v1

    .line 1296
    invoke-virtual {p0}, Landroid/content/Context;->getPackageName()Ljava/lang/String;

    move-result-object v2

    .line 1295
    const-string v3, "label"

    const-string v4, "id"

    invoke-virtual {v1, v3, v4, v2}, Landroid/content/res/Resources;->getIdentifier(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)I

    move-result v1

    .line 1297
    const/4 v2, 0x0

    if-eqz v0, :cond_2

    if-nez v1, :cond_0

    goto :goto_0

    .line 1299
    :cond_0
    :try_start_0
    invoke-static {p0}, Landroid/view/LayoutInflater;->from(Landroid/content/Context;)Landroid/view/LayoutInflater;

    move-result-object p0

    const/4 v3, 0x0

    invoke-virtual {p0, v0, v2, v3}, Landroid/view/LayoutInflater;->inflate(ILandroid/view/ViewGroup;Z)Landroid/view/View;

    move-result-object p0

    .line 1300
    invoke-virtual {p0, v1}, Landroid/view/View;->findViewById(I)Landroid/view/View;

    move-result-object p0

    .line 1301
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

    .line 1304
    :cond_1
    nop

    .line 1305
    return-object v2

    .line 1302
    :catchall_0
    move-exception p0

    .line 1303
    return-object v2

    .line 1297
    :cond_2
    :goto_0
    return-object v2
.end method

.method private static cardColor(Landroid/content/Context;)I
    .locals 1

    .line 1317
    invoke-static {p0}, Lcom/google/android/inputmethod/pinyin/ClipboardPanelCompat;->textColor(Landroid/content/Context;)I

    move-result p0

    const v0, 0x3dcccccd    # 0.1f

    invoke-static {p0, v0}, Lcom/google/android/inputmethod/pinyin/ClipboardPanelCompat;->withAlpha(IF)I

    move-result p0

    return p0
.end method

.method private static cardSelectedColor(Landroid/content/Context;)I
    .locals 1

    .line 1321
    invoke-static {p0}, Lcom/google/android/inputmethod/pinyin/ClipboardPanelCompat;->textColor(Landroid/content/Context;)I

    move-result p0

    const v0, 0x3e4ccccd    # 0.2f

    invoke-static {p0, v0}, Lcom/google/android/inputmethod/pinyin/ClipboardPanelCompat;->withAlpha(IF)I

    move-result p0

    return p0
.end method

.method private static commit(Lcom/google/android/inputmethod/pinyin/ClipboardHistoryCompat$Entry;)V
    .locals 3

    .line 1067
    invoke-static {}, Lcom/google/android/inputmethod/pinyin/ClipboardPanelCompat;->service()Landroid/inputmethodservice/InputMethodService;

    move-result-object v0

    .line 1068
    if-nez v0, :cond_0

    return-void

    .line 1069
    :cond_0
    invoke-virtual {v0}, Landroid/inputmethodservice/InputMethodService;->getCurrentInputConnection()Landroid/view/inputmethod/InputConnection;

    move-result-object v0

    .line 1070
    if-nez v0, :cond_1

    return-void

    .line 1071
    :cond_1
    iget-object v1, p0, Lcom/google/android/inputmethod/pinyin/ClipboardHistoryCompat$Entry;->text:Ljava/lang/String;

    const/4 v2, 0x1

    invoke-interface {v0, v1, v2}, Landroid/view/inputmethod/InputConnection;->commitText(Ljava/lang/CharSequence;I)Z

    .line 1072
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

    .line 1073
    invoke-static {}, Lcom/google/android/inputmethod/pinyin/ClipboardPanelCompat;->hide()Z

    .line 1074
    return-void
.end method

.method private static defaultSoundVolume(Landroid/content/Context;)F
    .locals 1

    .line 643
    const-string v0, "pref_def_value_sound_volume_on_keypress"

    invoke-static {p0, v0}, Lcom/google/android/inputmethod/pinyin/ClipboardPanelCompat;->deviceOverride(Landroid/content/Context;Ljava/lang/String;)Ljava/lang/String;

    move-result-object p0

    .line 644
    const/high16 v0, -0x40800000    # -1.0f

    if-nez p0, :cond_0

    return v0

    .line 646
    :cond_0
    :try_start_0
    invoke-virtual {p0}, Ljava/lang/String;->trim()Ljava/lang/String;

    move-result-object p0

    invoke-static {p0}, Ljava/lang/Float;->parseFloat(Ljava/lang/String;)F

    move-result p0
    :try_end_0
    .catch Ljava/lang/NumberFormatException; {:try_start_0 .. :try_end_0} :catch_0

    return p0

    .line 647
    :catch_0
    move-exception p0

    .line 648
    return v0
.end method

.method private static defaultVibrationDuration(Landroid/content/Context;)I
    .locals 1

    .line 653
    const-string v0, "pref_def_value_per_device_vibration_duration_on_keypress"

    invoke-static {p0, v0}, Lcom/google/android/inputmethod/pinyin/ClipboardPanelCompat;->deviceOverride(Landroid/content/Context;Ljava/lang/String;)Ljava/lang/String;

    move-result-object p0

    .line 655
    const/4 v0, -0x1

    if-nez p0, :cond_0

    return v0

    .line 657
    :cond_0
    :try_start_0
    invoke-virtual {p0}, Ljava/lang/String;->trim()Ljava/lang/String;

    move-result-object p0

    invoke-static {p0}, Ljava/lang/Integer;->parseInt(Ljava/lang/String;)I

    move-result p0
    :try_end_0
    .catch Ljava/lang/NumberFormatException; {:try_start_0 .. :try_end_0} :catch_0

    return p0

    .line 658
    :catch_0
    move-exception p0

    .line 659
    return v0
.end method

.method private static deviceOverride(Landroid/content/Context;Ljava/lang/String;)Ljava/lang/String;
    .locals 6

    .line 664
    invoke-virtual {p0}, Landroid/content/Context;->getResources()Landroid/content/res/Resources;

    move-result-object v0

    .line 665
    const-string v1, "array"

    invoke-virtual {p0}, Landroid/content/Context;->getPackageName()Ljava/lang/String;

    move-result-object p0

    invoke-virtual {v0, p1, v1, p0}, Landroid/content/res/Resources;->getIdentifier(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)I

    move-result p0

    .line 666
    const/4 p1, 0x0

    if-nez p0, :cond_0

    return-object p1

    .line 667
    :cond_0
    nop

    .line 668
    invoke-virtual {v0, p0}, Landroid/content/res/Resources;->getStringArray(I)[Ljava/lang/String;

    move-result-object p0

    array-length v0, p0

    const/4 v1, 0x0

    const/4 v2, 0x0

    :goto_0
    if-ge v2, v0, :cond_4

    aget-object v3, p0, v2

    .line 669
    const/16 v4, 0x2c

    invoke-virtual {v3, v4}, Ljava/lang/String;->indexOf(I)I

    move-result v4

    .line 670
    if-gez v4, :cond_1

    goto :goto_1

    .line 671
    :cond_1
    invoke-virtual {v3, v1, v4}, Ljava/lang/String;->substring(II)Ljava/lang/String;

    move-result-object v5

    .line 672
    add-int/lit8 v4, v4, 0x1

    invoke-virtual {v3, v4}, Ljava/lang/String;->substring(I)Ljava/lang/String;

    move-result-object v3

    .line 673
    invoke-virtual {v5}, Ljava/lang/String;->isEmpty()Z

    move-result v4

    if-eqz v4, :cond_2

    .line 674
    if-nez p1, :cond_3

    move-object p1, v3

    goto :goto_1

    .line 677
    :cond_2
    invoke-static {v5}, Lcom/google/android/inputmethod/pinyin/ClipboardPanelCompat;->matchesConditions(Ljava/lang/String;)Z

    move-result v4

    if-eqz v4, :cond_3

    return-object v3

    .line 668
    :cond_3
    :goto_1
    add-int/lit8 v2, v2, 0x1

    goto :goto_0

    .line 679
    :cond_4
    return-object p1
.end method

.method private static dividerColor(Landroid/content/Context;)I
    .locals 1

    .line 1313
    invoke-static {p0}, Lcom/google/android/inputmethod/pinyin/ClipboardPanelCompat;->textColor(Landroid/content/Context;)I

    move-result p0

    const v0, 0x3df5c28f    # 0.12f

    invoke-static {p0, v0}, Lcom/google/android/inputmethod/pinyin/ClipboardPanelCompat;->withAlpha(IF)I

    move-result p0

    return p0
.end method

.method private static dp(Landroid/content/Context;F)I
    .locals 0

    .line 1372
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

    .line 929
    nop

    .line 930
    const/4 v0, 0x1

    :try_start_0
    invoke-static {v0, p2}, Ljava/lang/Math;->max(II)I

    move-result p2

    .line 929
    const/high16 v0, 0x40000000    # 2.0f

    invoke-static {p2, v0}, Landroid/view/View$MeasureSpec;->makeMeasureSpec(II)I

    move-result p2

    .line 931
    const/4 v0, 0x0

    invoke-static {v0, v0}, Landroid/view/View$MeasureSpec;->makeMeasureSpec(II)I

    move-result v0

    .line 932
    invoke-virtual {p0, p2, v0}, Landroid/view/View;->measure(II)V

    .line 933
    invoke-virtual {p1, p2, v0}, Landroid/view/View;->measure(II)V

    .line 934
    invoke-virtual {p0}, Landroid/view/View;->getMeasuredHeight()I

    move-result p2

    invoke-virtual {p1}, Landroid/view/View;->getMeasuredHeight()I

    move-result v0

    invoke-static {p2, v0}, Ljava/lang/Math;->max(II)I

    move-result p2

    .line 935
    invoke-virtual {p0, p2}, Landroid/view/View;->setMinimumHeight(I)V

    .line 936
    invoke-virtual {p1, p2}, Landroid/view/View;->setMinimumHeight(I)V
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    .line 938
    goto :goto_0

    .line 937
    :catchall_0
    move-exception p0

    .line 939
    :goto_0
    return-void
.end method

.method private static exitDeleteMode(Landroid/content/Context;)V
    .locals 1

    .line 866
    const/4 v0, 0x0

    sput-boolean v0, Lcom/google/android/inputmethod/pinyin/ClipboardPanelCompat;->deleteMode:Z

    .line 867
    sget-object v0, Lcom/google/android/inputmethod/pinyin/ClipboardPanelCompat;->selected:Ljava/util/Set;

    invoke-interface {v0}, Ljava/util/Set;->clear()V

    .line 868
    invoke-static {p0}, Lcom/google/android/inputmethod/pinyin/ClipboardPanelCompat;->refresh(Landroid/content/Context;)V

    .line 869
    return-void
.end method

.method private static findAutofillHost(Landroid/view/View;)Landroid/view/View;
    .locals 5

    .line 337
    instance-of v0, p0, Landroid/view/ViewGroup;

    const/4 v1, 0x0

    if-nez v0, :cond_0

    return-object v1

    .line 338
    :cond_0
    check-cast p0, Landroid/view/ViewGroup;

    .line 339
    const/4 v0, 0x0

    :goto_0
    invoke-virtual {p0}, Landroid/view/ViewGroup;->getChildCount()I

    move-result v2

    if-ge v0, v2, :cond_3

    .line 340
    invoke-virtual {p0, v0}, Landroid/view/ViewGroup;->getChildAt(I)Landroid/view/View;

    move-result-object v2

    .line 342
    invoke-virtual {v2}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    move-result-object v3

    invoke-virtual {v3}, Ljava/lang/Class;->getName()Ljava/lang/String;

    move-result-object v3

    const-string v4, "headerplatform.HeaderPlatformHostView"

    invoke-virtual {v3, v4}, Ljava/lang/String;->endsWith(Ljava/lang/String;)Z

    move-result v3

    if-eqz v3, :cond_1

    .line 343
    return-object v2

    .line 345
    :cond_1
    invoke-static {v2}, Lcom/google/android/inputmethod/pinyin/ClipboardPanelCompat;->findAutofillHost(Landroid/view/View;)Landroid/view/View;

    move-result-object v2

    .line 346
    if-eqz v2, :cond_2

    return-object v2

    .line 339
    :cond_2
    add-int/lit8 v0, v0, 0x1

    goto :goto_0

    .line 348
    :cond_3
    return-object v1
.end method

.method private static findKeyboardArea(Landroid/view/View;)Landroid/view/View;
    .locals 4

    .line 1386
    invoke-virtual {p0}, Landroid/view/View;->getResources()Landroid/content/res/Resources;

    move-result-object v0

    .line 1387
    invoke-virtual {p0}, Landroid/view/View;->getContext()Landroid/content/Context;

    move-result-object v1

    invoke-virtual {v1}, Landroid/content/Context;->getPackageName()Ljava/lang/String;

    move-result-object v1

    .line 1386
    const-string v2, "keyboard_area"

    const-string v3, "id"

    invoke-virtual {v0, v2, v3, v1}, Landroid/content/res/Resources;->getIdentifier(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)I

    move-result v0

    .line 1388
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

    .line 293
    instance-of v0, p0, Landroid/view/ViewGroup;

    const/4 v1, 0x0

    if-nez v0, :cond_0

    return-object v1

    .line 294
    :cond_0
    invoke-virtual {p0}, Landroid/view/View;->getResources()Landroid/content/res/Resources;

    move-result-object v0

    .line 295
    invoke-virtual {p0}, Landroid/view/View;->getContext()Landroid/content/Context;

    move-result-object v2

    invoke-virtual {v2}, Landroid/content/Context;->getPackageName()Ljava/lang/String;

    move-result-object v2

    .line 294
    const-string v3, "keyboard_holder"

    const-string v4, "id"

    invoke-virtual {v0, v3, v4, v2}, Landroid/content/res/Resources;->getIdentifier(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)I

    move-result v0

    .line 296
    if-eqz v0, :cond_1

    .line 297
    invoke-virtual {p0, v0}, Landroid/view/View;->findViewById(I)Landroid/view/View;

    move-result-object v0

    .line 298
    if-eqz v0, :cond_1

    invoke-virtual {v0}, Landroid/view/View;->getParent()Landroid/view/ViewParent;

    move-result-object v2

    if-ne v2, p0, :cond_1

    return-object v0

    .line 300
    :cond_1
    check-cast p0, Landroid/view/ViewGroup;

    .line 301
    const/4 v0, 0x0

    :goto_0
    invoke-virtual {p0}, Landroid/view/ViewGroup;->getChildCount()I

    move-result v2

    if-ge v0, v2, :cond_3

    .line 302
    invoke-virtual {p0, v0}, Landroid/view/ViewGroup;->getChildAt(I)Landroid/view/View;

    move-result-object v2

    .line 303
    invoke-virtual {v2}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    move-result-object v3

    invoke-virtual {v3}, Ljava/lang/Class;->getName()Ljava/lang/String;

    move-result-object v3

    const-string v4, "KeyboardHolder"

    invoke-virtual {v3, v4}, Ljava/lang/String;->endsWith(Ljava/lang/String;)Z

    move-result v3

    if-eqz v3, :cond_2

    return-object v2

    .line 301
    :cond_2
    add-int/lit8 v0, v0, 0x1

    goto :goto_0

    .line 305
    :cond_3
    return-object v1
.end method

.method private static findRightColumnReference(Landroid/view/View;)Landroid/view/View;
    .locals 7

    .line 747
    invoke-virtual {p0}, Landroid/view/View;->getRootView()Landroid/view/View;

    move-result-object v0

    .line 748
    if-nez v0, :cond_0

    goto :goto_0

    :cond_0
    move-object p0, v0

    .line 749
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

    .line 752
    invoke-virtual {p0}, Landroid/view/View;->getResources()Landroid/content/res/Resources;

    move-result-object v2

    .line 753
    invoke-virtual {p0}, Landroid/view/View;->getContext()Landroid/content/Context;

    move-result-object v4

    invoke-virtual {v4}, Landroid/content/Context;->getPackageName()Ljava/lang/String;

    move-result-object v4

    .line 754
    nop

    :goto_1
    if-ge v3, v0, :cond_3

    aget-object v5, v1, v3

    .line 755
    const-string v6, "id"

    invoke-virtual {v2, v5, v6, v4}, Landroid/content/res/Resources;->getIdentifier(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)I

    move-result v5

    .line 756
    if-nez v5, :cond_1

    goto :goto_2

    .line 757
    :cond_1
    invoke-virtual {p0, v5}, Landroid/view/View;->findViewById(I)Landroid/view/View;

    move-result-object v5

    .line 758
    if-eqz v5, :cond_2

    invoke-virtual {v5}, Landroid/view/View;->isShown()Z

    move-result v6

    if-eqz v6, :cond_2

    invoke-virtual {v5}, Landroid/view/View;->getWidth()I

    move-result v6

    if-lez v6, :cond_2

    .line 759
    return-object v5

    .line 754
    :cond_2
    :goto_2
    add-int/lit8 v3, v3, 0x1

    goto :goto_1

    .line 762
    :cond_3
    const/4 p0, 0x0

    return-object p0
.end method

.method private static formatted(Landroid/content/Context;Ljava/lang/String;I)Ljava/lang/String;
    .locals 3

    .line 142
    invoke-static {p0}, Lcom/google/android/inputmethod/pinyin/ClipboardPanelCompat;->localizedContext(Landroid/content/Context;)Landroid/content/Context;

    move-result-object p0

    .line 143
    invoke-virtual {p0}, Landroid/content/Context;->getResources()Landroid/content/res/Resources;

    move-result-object v0

    .line 144
    invoke-virtual {p0}, Landroid/content/Context;->getPackageName()Ljava/lang/String;

    move-result-object v1

    .line 143
    const-string v2, "string"

    invoke-virtual {v0, p1, v2, v1}, Landroid/content/res/Resources;->getIdentifier(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)I

    move-result v0

    .line 145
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

    .line 611
    if-nez p0, :cond_0

    return p2

    .line 613
    :cond_0
    :try_start_0
    invoke-interface {p0, p1, p2}, Landroid/content/SharedPreferences;->getBoolean(Ljava/lang/String;Z)Z

    move-result p0
    :try_end_0
    .catch Ljava/lang/RuntimeException; {:try_start_0 .. :try_end_0} :catch_0

    return p0

    .line 614
    :catch_0
    move-exception p0

    .line 615
    return p2
.end method

.method public static handleBack()Z
    .locals 6

    .line 235
    invoke-static {}, Lcom/google/android/inputmethod/pinyin/ClipboardPanelCompat;->isShowing()Z

    move-result v0

    const/4 v1, 0x0

    if-nez v0, :cond_0

    return v1

    .line 236
    :cond_0
    sget-boolean v0, Lcom/google/android/inputmethod/pinyin/ClipboardPanelCompat;->confirmingClear:Z

    const/4 v2, 0x1

    if-eqz v0, :cond_1

    .line 237
    sput-boolean v1, Lcom/google/android/inputmethod/pinyin/ClipboardPanelCompat;->confirmingClear:Z

    .line 238
    sget-object v0, Lcom/google/android/inputmethod/pinyin/ClipboardPanelCompat;->panel:Landroid/view/View;

    invoke-virtual {v0}, Landroid/view/View;->getContext()Landroid/content/Context;

    move-result-object v0

    invoke-static {v0}, Lcom/google/android/inputmethod/pinyin/ClipboardPanelCompat;->refresh(Landroid/content/Context;)V

    .line 239
    return v2

    .line 241
    :cond_1
    sget-boolean v0, Lcom/google/android/inputmethod/pinyin/ClipboardPanelCompat;->deleteMode:Z

    if-eqz v0, :cond_2

    .line 242
    sget-object v0, Lcom/google/android/inputmethod/pinyin/ClipboardPanelCompat;->panel:Landroid/view/View;

    invoke-virtual {v0}, Landroid/view/View;->getContext()Landroid/content/Context;

    move-result-object v0

    invoke-static {v0}, Lcom/google/android/inputmethod/pinyin/ClipboardPanelCompat;->exitDeleteMode(Landroid/content/Context;)V

    .line 243
    return v2

    .line 245
    :cond_2
    sget-wide v0, Lcom/google/android/inputmethod/pinyin/ClipboardPanelCompat;->menuEntryId:J

    const-wide/16 v3, 0x0

    cmp-long v5, v0, v3

    if-eqz v5, :cond_3

    .line 246
    sput-wide v3, Lcom/google/android/inputmethod/pinyin/ClipboardPanelCompat;->menuEntryId:J

    .line 247
    sget-object v0, Lcom/google/android/inputmethod/pinyin/ClipboardPanelCompat;->panel:Landroid/view/View;

    invoke-virtual {v0}, Landroid/view/View;->getContext()Landroid/content/Context;

    move-result-object v0

    invoke-static {v0}, Lcom/google/android/inputmethod/pinyin/ClipboardPanelCompat;->refresh(Landroid/content/Context;)V

    .line 248
    return v2

    .line 250
    :cond_3
    invoke-static {}, Lcom/google/android/inputmethod/pinyin/ClipboardPanelCompat;->hide()Z

    .line 251
    return v2
.end method

.method private static headerHeight(Landroid/content/Context;)I
    .locals 4

    .line 1376
    invoke-virtual {p0}, Landroid/content/Context;->getResources()Landroid/content/res/Resources;

    move-result-object v0

    .line 1377
    invoke-virtual {p0}, Landroid/content/Context;->getPackageName()Ljava/lang/String;

    move-result-object v1

    .line 1376
    const-string v2, "keyboard_header_height"

    const-string v3, "dimen"

    invoke-virtual {v0, v2, v3, v1}, Landroid/content/res/Resources;->getIdentifier(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)I

    move-result v0

    .line 1378
    if-eqz v0, :cond_0

    .line 1379
    invoke-virtual {p0}, Landroid/content/Context;->getResources()Landroid/content/res/Resources;

    move-result-object v1

    invoke-virtual {v1, v0}, Landroid/content/res/Resources;->getDimensionPixelSize(I)I

    move-result v0

    .line 1380
    if-lez v0, :cond_0

    return v0

    .line 1382
    :cond_0
    const/high16 v0, 0x42200000    # 40.0f

    invoke-static {p0, v0}, Lcom/google/android/inputmethod/pinyin/ClipboardPanelCompat;->dp(Landroid/content/Context;F)I

    move-result p0

    return p0
.end method

.method private static headerText(Landroid/content/Context;Ljava/lang/String;I)Landroid/widget/TextView;
    .locals 3

    .line 777
    new-instance v0, Landroid/widget/TextView;

    invoke-direct {v0, p0}, Landroid/widget/TextView;-><init>(Landroid/content/Context;)V

    .line 778
    invoke-virtual {v0, p1}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    .line 779
    const/4 p1, 0x2

    const/high16 v1, 0x41600000    # 14.0f

    invoke-virtual {v0, p1, v1}, Landroid/widget/TextView;->setTextSize(IF)V

    .line 780
    const-string p1, "sans-serif-medium"

    const/4 v1, 0x0

    invoke-static {p1, v1}, Landroid/graphics/Typeface;->create(Ljava/lang/String;I)Landroid/graphics/Typeface;

    move-result-object p1

    invoke-virtual {v0, p1}, Landroid/widget/TextView;->setTypeface(Landroid/graphics/Typeface;)V

    .line 781
    invoke-virtual {v0, p2}, Landroid/widget/TextView;->setTextColor(I)V

    .line 782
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

    .line 783
    return-object v0
.end method

.method private static headerTitle(Landroid/content/Context;Ljava/lang/String;)Landroid/widget/TextView;
    .locals 2

    .line 766
    new-instance v0, Landroid/widget/TextView;

    invoke-direct {v0, p0}, Landroid/widget/TextView;-><init>(Landroid/content/Context;)V

    .line 767
    invoke-virtual {v0, p1}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    .line 768
    const/4 p1, 0x2

    const/high16 v1, 0x41800000    # 16.0f

    invoke-virtual {v0, p1, v1}, Landroid/widget/TextView;->setTextSize(IF)V

    .line 769
    const-string p1, "sans-serif-medium"

    const/4 v1, 0x0

    invoke-static {p1, v1}, Landroid/graphics/Typeface;->create(Ljava/lang/String;I)Landroid/graphics/Typeface;

    move-result-object p1

    invoke-virtual {v0, p1}, Landroid/widget/TextView;->setTypeface(Landroid/graphics/Typeface;)V

    .line 770
    invoke-static {p0}, Lcom/google/android/inputmethod/pinyin/ClipboardPanelCompat;->textColor(Landroid/content/Context;)I

    move-result p1

    invoke-virtual {v0, p1}, Landroid/widget/TextView;->setTextColor(I)V

    .line 771
    invoke-virtual {v0, v1}, Landroid/widget/TextView;->setIncludeFontPadding(Z)V

    .line 772
    const/high16 p1, 0x3f400000    # 0.75f

    invoke-static {p0, p1}, Lcom/google/android/inputmethod/pinyin/ClipboardPanelCompat;->dp(Landroid/content/Context;F)I

    move-result p0

    neg-int p0, p0

    int-to-float p0, p0

    invoke-virtual {v0, p0}, Landroid/widget/TextView;->setTranslationY(F)V

    .line 773
    return-object v0
.end method

.method public static hide()Z
    .locals 1

    .line 222
    invoke-static {}, Lcom/google/android/inputmethod/pinyin/ClipboardPanelCompat;->isShowing()Z

    move-result v0

    if-nez v0, :cond_0

    .line 223
    invoke-static {}, Lcom/google/android/inputmethod/pinyin/ClipboardPanelCompat;->removePanel()V

    .line 224
    const/4 v0, 0x0

    return v0

    .line 226
    :cond_0
    invoke-static {}, Lcom/google/android/inputmethod/pinyin/ClipboardPanelCompat;->removePanel()V

    .line 227
    const/4 v0, 0x1

    return v0
.end method

.method private static iconButton(Landroid/content/Context;Ljava/lang/String;III)Landroid/widget/ImageButton;
    .locals 1

    .line 1250
    new-instance p3, Landroid/widget/ImageButton;

    invoke-direct {p3, p0}, Landroid/widget/ImageButton;-><init>(Landroid/content/Context;)V

    .line 1251
    invoke-static {p0, p1}, Lcom/google/android/inputmethod/pinyin/ClipboardPanelCompat;->iconRes(Landroid/content/Context;Ljava/lang/String;)I

    move-result p1

    invoke-virtual {p3, p1}, Landroid/widget/ImageButton;->setImageResource(I)V

    .line 1252
    invoke-static {p2}, Landroid/content/res/ColorStateList;->valueOf(I)Landroid/content/res/ColorStateList;

    move-result-object p1

    invoke-virtual {p3, p1}, Landroid/widget/ImageButton;->setImageTintList(Landroid/content/res/ColorStateList;)V

    .line 1253
    sget-object p1, Landroid/widget/ImageView$ScaleType;->FIT_CENTER:Landroid/widget/ImageView$ScaleType;

    invoke-virtual {p3, p1}, Landroid/widget/ImageButton;->setScaleType(Landroid/widget/ImageView$ScaleType;)V

    .line 1254
    int-to-float p1, p4

    invoke-static {p0, p1}, Lcom/google/android/inputmethod/pinyin/ClipboardPanelCompat;->dp(Landroid/content/Context;F)I

    move-result p2

    invoke-static {p0, p1}, Lcom/google/android/inputmethod/pinyin/ClipboardPanelCompat;->dp(Landroid/content/Context;F)I

    move-result p4

    .line 1255
    invoke-static {p0, p1}, Lcom/google/android/inputmethod/pinyin/ClipboardPanelCompat;->dp(Landroid/content/Context;F)I

    move-result v0

    invoke-static {p0, p1}, Lcom/google/android/inputmethod/pinyin/ClipboardPanelCompat;->dp(Landroid/content/Context;F)I

    move-result p1

    .line 1254
    invoke-virtual {p3, p2, p4, v0, p1}, Landroid/widget/ImageButton;->setPadding(IIII)V

    .line 1256
    new-instance p1, Landroid/util/TypedValue;

    invoke-direct {p1}, Landroid/util/TypedValue;-><init>()V

    .line 1257
    invoke-virtual {p0}, Landroid/content/Context;->getTheme()Landroid/content/res/Resources$Theme;

    move-result-object p0

    const p2, 0x101045c

    const/4 p4, 0x1

    invoke-virtual {p0, p2, p1, p4}, Landroid/content/res/Resources$Theme;->resolveAttribute(ILandroid/util/TypedValue;Z)Z

    move-result p0

    if-eqz p0, :cond_0

    iget p0, p1, Landroid/util/TypedValue;->resourceId:I

    if-eqz p0, :cond_0

    .line 1260
    iget p0, p1, Landroid/util/TypedValue;->resourceId:I

    invoke-virtual {p3, p0}, Landroid/widget/ImageButton;->setBackgroundResource(I)V

    goto :goto_0

    .line 1262
    :cond_0
    const/4 p0, 0x0

    invoke-virtual {p3, p0}, Landroid/widget/ImageButton;->setBackgroundColor(I)V

    .line 1264
    :goto_0
    return-object p3
.end method

.method private static iconRes(Landroid/content/Context;Ljava/lang/String;)I
    .locals 2

    .line 1268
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

    .line 1241
    new-instance v0, Landroid/widget/ImageView;

    invoke-direct {v0, p0}, Landroid/widget/ImageView;-><init>(Landroid/content/Context;)V

    .line 1242
    invoke-static {p0, p1}, Lcom/google/android/inputmethod/pinyin/ClipboardPanelCompat;->iconRes(Landroid/content/Context;Ljava/lang/String;)I

    move-result p0

    invoke-virtual {v0, p0}, Landroid/widget/ImageView;->setImageResource(I)V

    .line 1243
    invoke-static {p2}, Landroid/content/res/ColorStateList;->valueOf(I)Landroid/content/res/ColorStateList;

    move-result-object p0

    invoke-virtual {v0, p0}, Landroid/widget/ImageView;->setImageTintList(Landroid/content/res/ColorStateList;)V

    .line 1244
    sget-object p0, Landroid/widget/ImageView$ScaleType;->FIT_CENTER:Landroid/widget/ImageView$ScaleType;

    invoke-virtual {v0, p0}, Landroid/widget/ImageView;->setScaleType(Landroid/widget/ImageView$ScaleType;)V

    .line 1245
    return-object v0
.end method

.method private static installDebugTrigger(Landroid/content/Context;)V
    .locals 5

    .line 100
    sget-boolean v0, Lcom/google/android/inputmethod/pinyin/ClipboardPanelCompat;->triggerInstalled:Z

    if-nez v0, :cond_3

    if-nez p0, :cond_0

    goto :goto_0

    .line 101
    :cond_0
    invoke-virtual {p0}, Landroid/content/Context;->getApplicationInfo()Landroid/content/pm/ApplicationInfo;

    move-result-object v0

    iget v0, v0, Landroid/content/pm/ApplicationInfo;->flags:I

    const/4 v1, 0x2

    and-int/2addr v0, v1

    if-nez v0, :cond_1

    return-void

    .line 102
    :cond_1
    new-instance v0, Lcom/google/android/inputmethod/pinyin/ClipboardPanelCompat$1;

    invoke-direct {v0}, Lcom/google/android/inputmethod/pinyin/ClipboardPanelCompat$1;-><init>()V

    .line 107
    new-instance v2, Landroid/content/IntentFilter;

    const-string v3, "com.google.android.inputmethod.pinyin.DEBUG_CLIPBOARD"

    invoke-direct {v2, v3}, Landroid/content/IntentFilter;-><init>(Ljava/lang/String;)V

    .line 109
    sget v3, Landroid/os/Build$VERSION;->SDK_INT:I

    const/16 v4, 0x21

    if-ge v3, v4, :cond_2

    return-void

    .line 110
    :cond_2
    invoke-virtual {p0}, Landroid/content/Context;->getApplicationContext()Landroid/content/Context;

    move-result-object p0

    .line 111
    invoke-virtual {p0, v0, v2, v1}, Landroid/content/Context;->registerReceiver(Landroid/content/BroadcastReceiver;Landroid/content/IntentFilter;I)Landroid/content/Intent;

    .line 112
    const/4 p0, 0x1

    sput-boolean p0, Lcom/google/android/inputmethod/pinyin/ClipboardPanelCompat;->triggerInstalled:Z

    .line 113
    const-string p0, "ClipboardPanel"

    const-string v0, "debug trigger installed"

    invoke-static {p0, v0}, Landroid/util/Log;->i(Ljava/lang/String;Ljava/lang/String;)I

    .line 114
    return-void

    .line 100
    :cond_3
    :goto_0
    return-void
.end method

.method public static isShowing()Z
    .locals 2

    .line 125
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

    .line 126
    invoke-virtual {v0}, Landroid/view/View;->getVisibility()I

    move-result v0

    if-nez v0, :cond_0

    sget-object v0, Lcom/google/android/inputmethod/pinyin/ClipboardPanelCompat;->panel:Landroid/view/View;

    invoke-virtual {v0}, Landroid/view/View;->isAttachedToWindow()Z

    move-result v0

    if-eqz v0, :cond_0

    sget-object v0, Lcom/google/android/inputmethod/pinyin/ClipboardPanelCompat;->host:Landroid/view/View;

    .line 127
    invoke-virtual {v0}, Landroid/view/View;->isAttachedToWindow()Z

    move-result v0

    if-eqz v0, :cond_0

    const/4 v0, 0x1

    goto :goto_0

    :cond_0
    const/4 v0, 0x0

    .line 125
    :goto_0
    return v0
.end method

.method private static isUserLocked(Landroid/content/Context;)Z
    .locals 3

    .line 700
    sget v0, Landroid/os/Build$VERSION;->SDK_INT:I

    const/16 v1, 0x18

    const/4 v2, 0x0

    if-ge v0, v1, :cond_0

    return v2

    .line 701
    :cond_0
    const-class v0, Landroid/os/UserManager;

    invoke-virtual {p0, v0}, Landroid/content/Context;->getSystemService(Ljava/lang/Class;)Ljava/lang/Object;

    move-result-object p0

    check-cast p0, Landroid/os/UserManager;

    .line 702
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

    .line 352
    sget v0, Landroid/os/Build$VERSION;->SDK_INT:I

    const/16 v1, 0x21

    if-lt v0, v1, :cond_3

    if-nez p0, :cond_0

    goto :goto_0

    .line 353
    :cond_0
    const-class v0, Landroid/app/LocaleManager;

    .line 354
    invoke-virtual {p0, v0}, Landroid/content/Context;->getSystemService(Ljava/lang/Class;)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Landroid/app/LocaleManager;

    .line 355
    if-nez v0, :cond_1

    return-object p0

    .line 356
    :cond_1
    invoke-virtual {v0}, Landroid/app/LocaleManager;->getApplicationLocales()Landroid/os/LocaleList;

    move-result-object v0

    .line 357
    invoke-virtual {v0}, Landroid/os/LocaleList;->isEmpty()Z

    move-result v1

    if-eqz v1, :cond_2

    return-object p0

    .line 358
    :cond_2
    new-instance v1, Landroid/content/res/Configuration;

    .line 359
    invoke-virtual {p0}, Landroid/content/Context;->getResources()Landroid/content/res/Resources;

    move-result-object v2

    invoke-virtual {v2}, Landroid/content/res/Resources;->getConfiguration()Landroid/content/res/Configuration;

    move-result-object v2

    invoke-direct {v1, v2}, Landroid/content/res/Configuration;-><init>(Landroid/content/res/Configuration;)V

    .line 360
    invoke-virtual {v1, v0}, Landroid/content/res/Configuration;->setLocales(Landroid/os/LocaleList;)V

    .line 361
    invoke-virtual {p0, v1}, Landroid/content/Context;->createConfigurationContext(Landroid/content/res/Configuration;)Landroid/content/Context;

    move-result-object p0

    return-object p0

    .line 352
    :cond_3
    :goto_0
    return-object p0
.end method

.method private static matchesConditions(Ljava/lang/String;)Z
    .locals 6

    .line 683
    const-string v0, ":"

    invoke-virtual {p0, v0}, Ljava/lang/String;->split(Ljava/lang/String;)[Ljava/lang/String;

    move-result-object p0

    array-length v0, p0

    const/4 v1, 0x0

    const/4 v2, 0x0

    :goto_0
    if-ge v2, v0, :cond_7

    aget-object v3, p0, v2

    .line 684
    const/16 v4, 0x3d

    invoke-virtual {v3, v4}, Ljava/lang/String;->indexOf(I)I

    move-result v4

    .line 685
    if-gez v4, :cond_0

    return v1

    .line 686
    :cond_0
    invoke-virtual {v3, v1, v4}, Ljava/lang/String;->substring(II)Ljava/lang/String;

    move-result-object v5

    .line 687
    add-int/lit8 v4, v4, 0x1

    invoke-virtual {v3, v4}, Ljava/lang/String;->substring(I)Ljava/lang/String;

    move-result-object v3

    .line 689
    const-string v4, "HARDWARE"

    invoke-virtual {v4, v5}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v4

    if-eqz v4, :cond_1

    sget-object v4, Landroid/os/Build;->HARDWARE:Ljava/lang/String;

    goto :goto_1

    .line 690
    :cond_1
    const-string v4, "MODEL"

    invoke-virtual {v4, v5}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v4

    if-eqz v4, :cond_2

    sget-object v4, Landroid/os/Build;->MODEL:Ljava/lang/String;

    goto :goto_1

    .line 691
    :cond_2
    const-string v4, "BRAND"

    invoke-virtual {v4, v5}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v4

    if-eqz v4, :cond_3

    sget-object v4, Landroid/os/Build;->BRAND:Ljava/lang/String;

    goto :goto_1

    .line 692
    :cond_3
    const-string v4, "MANUFACTURER"

    invoke-virtual {v4, v5}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v4

    if-eqz v4, :cond_6

    sget-object v4, Landroid/os/Build;->MANUFACTURER:Ljava/lang/String;

    .line 694
    :goto_1
    if-eqz v4, :cond_5

    invoke-static {v3, v4}, Ljava/util/regex/Pattern;->matches(Ljava/lang/String;Ljava/lang/CharSequence;)Z

    move-result v3

    if-nez v3, :cond_4

    goto :goto_2

    .line 683
    :cond_4
    add-int/lit8 v2, v2, 0x1

    goto :goto_0

    .line 694
    :cond_5
    :goto_2
    return v1

    .line 693
    :cond_6
    return v1

    .line 696
    :cond_7
    const/4 p0, 0x1

    return p0
.end method

.method public static onEditorChanged(Landroid/view/inputmethod/EditorInfo;)V
    .locals 1

    .line 149
    invoke-static {}, Lcom/google/android/inputmethod/pinyin/ClipboardPanelCompat;->service()Landroid/inputmethodservice/InputMethodService;

    move-result-object v0

    if-nez v0, :cond_0

    return-void

    .line 150
    :cond_0
    invoke-static {}, Lcom/google/android/inputmethod/pinyin/ClipboardPanelCompat;->isShowing()Z

    move-result v0

    if-eqz v0, :cond_1

    .line 151
    invoke-static {}, Lcom/google/android/inputmethod/pinyin/ClipboardPanelCompat;->hide()Z

    .line 152
    return-void

    .line 154
    :cond_1
    invoke-static {p0}, Lcom/google/android/inputmethod/pinyin/SensitiveClipboardCompat;->isPasswordEditor(Landroid/view/inputmethod/EditorInfo;)Z

    move-result p0

    .line 155
    sget-boolean v0, Lcom/google/android/inputmethod/pinyin/ClipboardPanelCompat;->masked:Z

    if-eq p0, v0, :cond_2

    .line 156
    sput-boolean p0, Lcom/google/android/inputmethod/pinyin/ClipboardPanelCompat;->masked:Z

    .line 157
    sget-object p0, Lcom/google/android/inputmethod/pinyin/ClipboardPanelCompat;->revealed:Ljava/util/Set;

    invoke-interface {p0}, Ljava/util/Set;->clear()V

    .line 159
    :cond_2
    return-void
.end method

.method private static performSystemTap(Landroid/view/View;)V
    .locals 2

    .line 606
    const/4 v0, 0x3

    const/4 v1, 0x1

    invoke-virtual {p0, v0, v1}, Landroid/view/View;->performHapticFeedback(II)Z

    .line 608
    return-void
.end method

.method private static playKeyFeedback(Landroid/view/View;)V
    .locals 6

    .line 576
    invoke-virtual {p0}, Landroid/view/View;->getContext()Landroid/content/Context;

    move-result-object v0

    .line 577
    nop

    .line 578
    invoke-static {v0}, Lcom/google/android/inputmethod/pinyin/ClipboardPanelCompat;->isUserLocked(Landroid/content/Context;)Z

    move-result v1

    const/4 v2, 0x0

    if-nez v1, :cond_0

    .line 579
    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    .line 580
    invoke-virtual {v0}, Landroid/content/Context;->getPackageName()Ljava/lang/String;

    move-result-object v3

    invoke-virtual {v1, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    const-string v3, "_preferences"

    invoke-virtual {v1, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    .line 579
    invoke-virtual {v0, v1, v2}, Landroid/content/Context;->getSharedPreferences(Ljava/lang/String;I)Landroid/content/SharedPreferences;

    move-result-object v1

    goto :goto_0

    .line 578
    :cond_0
    const/4 v1, 0x0

    .line 582
    :goto_0
    const-string v3, "enable_sound_on_keypress"

    invoke-static {v1, v3, v2}, Lcom/google/android/inputmethod/pinyin/ClipboardPanelCompat;->getBoolean(Landroid/content/SharedPreferences;Ljava/lang/String;Z)Z

    move-result v3

    if-eqz v3, :cond_1

    .line 583
    const-string v3, "audio"

    invoke-virtual {v0, v3}, Landroid/content/Context;->getSystemService(Ljava/lang/String;)Ljava/lang/Object;

    move-result-object v3

    check-cast v3, Landroid/media/AudioManager;

    .line 584
    if-eqz v3, :cond_1

    .line 585
    invoke-static {v0, v1}, Lcom/google/android/inputmethod/pinyin/ClipboardPanelCompat;->soundVolume(Landroid/content/Context;Landroid/content/SharedPreferences;)F

    move-result v4

    invoke-virtual {v3, v2, v4}, Landroid/media/AudioManager;->playSoundEffect(IF)V

    .line 588
    :cond_1
    const-string v3, "enable_vibrate_on_keypress"

    const/4 v4, 0x1

    invoke-static {v1, v3, v4}, Lcom/google/android/inputmethod/pinyin/ClipboardPanelCompat;->getBoolean(Landroid/content/SharedPreferences;Ljava/lang/String;Z)Z

    move-result v3

    if-nez v3, :cond_2

    return-void

    .line 589
    :cond_2
    invoke-static {v0}, Lcom/google/android/inputmethod/pinyin/ClipboardPanelCompat;->defaultVibrationDuration(Landroid/content/Context;)I

    move-result v3

    .line 590
    invoke-static {v0, v1, v3}, Lcom/google/android/inputmethod/pinyin/ClipboardPanelCompat;->vibrationDuration(Landroid/content/Context;Landroid/content/SharedPreferences;I)I

    move-result v1

    .line 591
    if-eq v1, v3, :cond_3

    const/4 v2, 0x1

    .line 592
    :cond_3
    sget v4, Landroid/os/Build$VERSION;->SDK_INT:I

    const/16 v5, 0x1a

    if-ge v4, v5, :cond_4

    if-nez v2, :cond_4

    return-void

    .line 593
    :cond_4
    const-string v4, "vibrator"

    invoke-virtual {v0, v4}, Landroid/content/Context;->getSystemService(Ljava/lang/String;)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Landroid/os/Vibrator;

    .line 594
    if-nez v0, :cond_5

    .line 595
    invoke-static {p0}, Lcom/google/android/inputmethod/pinyin/ClipboardPanelCompat;->performSystemTap(Landroid/view/View;)V

    .line 596
    return-void

    .line 598
    :cond_5
    const/4 v4, -0x1

    if-ne v3, v4, :cond_6

    if-nez v2, :cond_6

    .line 599
    invoke-static {p0}, Lcom/google/android/inputmethod/pinyin/ClipboardPanelCompat;->performSystemTap(Landroid/view/View;)V

    goto :goto_1

    .line 600
    :cond_6
    if-lez v1, :cond_7

    .line 601
    int-to-long v1, v1

    invoke-virtual {v0, v1, v2}, Landroid/os/Vibrator;->vibrate(J)V

    .line 603
    :cond_7
    :goto_1
    return-void
.end method

.method private static rebuildHeader(Landroid/content/Context;)V
    .locals 11

    .line 439
    sget-object v0, Lcom/google/android/inputmethod/pinyin/ClipboardPanelCompat;->header:Landroid/widget/FrameLayout;

    invoke-virtual {v0}, Landroid/widget/FrameLayout;->removeAllViews()V

    .line 440
    new-instance v0, Landroid/widget/LinearLayout;

    invoke-direct {v0, p0}, Landroid/widget/LinearLayout;-><init>(Landroid/content/Context;)V

    .line 441
    const/4 v1, 0x0

    invoke-virtual {v0, v1}, Landroid/widget/LinearLayout;->setOrientation(I)V

    .line 442
    const/16 v2, 0x10

    invoke-virtual {v0, v2}, Landroid/widget/LinearLayout;->setGravity(I)V

    .line 443
    new-instance v3, Landroid/widget/FrameLayout$LayoutParams;

    const/4 v4, -0x2

    invoke-direct {v3, v4, v4}, Landroid/widget/FrameLayout$LayoutParams;-><init>(II)V

    .line 445
    const v5, 0x800013

    iput v5, v3, Landroid/widget/FrameLayout$LayoutParams;->gravity:I

    .line 446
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

    .line 447
    sget-object v5, Lcom/google/android/inputmethod/pinyin/ClipboardPanelCompat;->header:Landroid/widget/FrameLayout;

    invoke-virtual {v5, v0, v3}, Landroid/widget/FrameLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    .line 449
    sget-boolean v3, Lcom/google/android/inputmethod/pinyin/ClipboardPanelCompat;->deleteMode:Z

    const/high16 v5, 0x40c00000    # 6.0f

    const v6, 0x800015

    const/16 v7, 0xa

    const/16 v8, 0x28

    const/high16 v9, 0x42200000    # 40.0f

    if-eqz v3, :cond_2

    .line 450
    nop

    .line 451
    invoke-static {p0}, Lcom/google/android/inputmethod/pinyin/ClipboardPanelCompat;->textColor(Landroid/content/Context;)I

    move-result v3

    .line 450
    const-string v10, "ic_clipboard_panel_back"

    invoke-static {p0, v10, v3, v8, v7}, Lcom/google/android/inputmethod/pinyin/ClipboardPanelCompat;->iconButton(Landroid/content/Context;Ljava/lang/String;III)Landroid/widget/ImageButton;

    move-result-object v3

    .line 452
    new-instance v7, Lcom/google/android/inputmethod/pinyin/ClipboardPanelCompat$5;

    invoke-direct {v7}, Lcom/google/android/inputmethod/pinyin/ClipboardPanelCompat$5;-><init>()V

    invoke-static {v3, v7}, Lcom/google/android/inputmethod/pinyin/ClipboardPanelCompat;->bindClick(Landroid/view/View;Landroid/view/View$OnClickListener;)V

    .line 457
    new-instance v7, Landroid/widget/LinearLayout$LayoutParams;

    invoke-static {p0, v9}, Lcom/google/android/inputmethod/pinyin/ClipboardPanelCompat;->dp(Landroid/content/Context;F)I

    move-result v8

    invoke-static {p0, v9}, Lcom/google/android/inputmethod/pinyin/ClipboardPanelCompat;->dp(Landroid/content/Context;F)I

    move-result v9

    invoke-direct {v7, v8, v9}, Landroid/widget/LinearLayout$LayoutParams;-><init>(II)V

    invoke-virtual {v0, v3, v7}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    .line 458
    sget-object v3, Lcom/google/android/inputmethod/pinyin/ClipboardPanelCompat;->selected:Ljava/util/Set;

    .line 459
    invoke-interface {v3}, Ljava/util/Set;->size()I

    move-result v3

    const-string v7, "clipboard_panel_selected_count"

    invoke-static {p0, v7, v3}, Lcom/google/android/inputmethod/pinyin/ClipboardPanelCompat;->formatted(Landroid/content/Context;Ljava/lang/String;I)Ljava/lang/String;

    move-result-object v3

    .line 458
    invoke-static {p0, v3}, Lcom/google/android/inputmethod/pinyin/ClipboardPanelCompat;->headerTitle(Landroid/content/Context;Ljava/lang/String;)Landroid/widget/TextView;

    move-result-object v3

    invoke-virtual {v0, v3}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V

    .line 461
    new-instance v0, Landroid/widget/LinearLayout;

    invoke-direct {v0, p0}, Landroid/widget/LinearLayout;-><init>(Landroid/content/Context;)V

    .line 462
    invoke-virtual {v0, v1}, Landroid/widget/LinearLayout;->setOrientation(I)V

    .line 463
    invoke-virtual {v0, v2}, Landroid/widget/LinearLayout;->setGravity(I)V

    .line 465
    const-string v1, "clipboard_panel_clear_all"

    invoke-static {p0, v1}, Lcom/google/android/inputmethod/pinyin/ClipboardPanelCompat;->text(Landroid/content/Context;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v1

    .line 466
    invoke-static {p0}, Lcom/google/android/inputmethod/pinyin/ClipboardPanelCompat;->secondaryColor(Landroid/content/Context;)I

    move-result v2

    .line 465
    invoke-static {p0, v1, v2}, Lcom/google/android/inputmethod/pinyin/ClipboardPanelCompat;->headerText(Landroid/content/Context;Ljava/lang/String;I)Landroid/widget/TextView;

    move-result-object v1

    .line 467
    new-instance v2, Lcom/google/android/inputmethod/pinyin/ClipboardPanelCompat$6;

    invoke-direct {v2}, Lcom/google/android/inputmethod/pinyin/ClipboardPanelCompat$6;-><init>()V

    invoke-static {v1, v2}, Lcom/google/android/inputmethod/pinyin/ClipboardPanelCompat;->bindClick(Landroid/view/View;Landroid/view/View$OnClickListener;)V

    .line 472
    invoke-virtual {v0, v1}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V

    .line 474
    const-string v1, "clipboard_panel_done"

    invoke-static {p0, v1}, Lcom/google/android/inputmethod/pinyin/ClipboardPanelCompat;->text(Landroid/content/Context;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v1

    .line 475
    invoke-static {p0}, Lcom/google/android/inputmethod/pinyin/ClipboardPanelCompat;->textColor(Landroid/content/Context;)I

    move-result v2

    .line 474
    invoke-static {p0, v1, v2}, Lcom/google/android/inputmethod/pinyin/ClipboardPanelCompat;->headerText(Landroid/content/Context;Ljava/lang/String;I)Landroid/widget/TextView;

    move-result-object v1

    .line 476
    sget-object v2, Lcom/google/android/inputmethod/pinyin/ClipboardPanelCompat;->selected:Ljava/util/Set;

    invoke-interface {v2}, Ljava/util/Set;->isEmpty()Z

    move-result v2

    xor-int/lit8 v2, v2, 0x1

    invoke-virtual {v1, v2}, Landroid/widget/TextView;->setEnabled(Z)V

    .line 477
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

    .line 478
    new-instance v2, Lcom/google/android/inputmethod/pinyin/ClipboardPanelCompat$7;

    invoke-direct {v2}, Lcom/google/android/inputmethod/pinyin/ClipboardPanelCompat$7;-><init>()V

    invoke-static {v1, v2}, Lcom/google/android/inputmethod/pinyin/ClipboardPanelCompat;->bindClick(Landroid/view/View;Landroid/view/View$OnClickListener;)V

    .line 487
    invoke-virtual {v0, v1}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V

    .line 489
    new-instance v1, Landroid/widget/FrameLayout$LayoutParams;

    invoke-direct {v1, v4, v4}, Landroid/widget/FrameLayout$LayoutParams;-><init>(II)V

    .line 491
    iput v6, v1, Landroid/widget/FrameLayout$LayoutParams;->gravity:I

    .line 492
    invoke-static {p0, v5}, Lcom/google/android/inputmethod/pinyin/ClipboardPanelCompat;->dp(Landroid/content/Context;F)I

    move-result p0

    iput p0, v1, Landroid/widget/FrameLayout$LayoutParams;->rightMargin:I

    .line 493
    sget-object p0, Lcom/google/android/inputmethod/pinyin/ClipboardPanelCompat;->header:Landroid/widget/FrameLayout;

    invoke-virtual {p0, v0, v1}, Landroid/widget/FrameLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    .line 494
    return-void

    .line 497
    :cond_2
    const-string v1, "ic_access_point_clipboard"

    invoke-static {p0}, Lcom/google/android/inputmethod/pinyin/ClipboardPanelCompat;->secondaryColor(Landroid/content/Context;)I

    move-result v2

    invoke-static {p0, v1, v2}, Lcom/google/android/inputmethod/pinyin/ClipboardPanelCompat;->iconView(Landroid/content/Context;Ljava/lang/String;I)Landroid/widget/ImageView;

    move-result-object v1

    .line 498
    new-instance v2, Landroid/widget/LinearLayout$LayoutParams;

    .line 499
    const/high16 v3, 0x41a00000    # 20.0f

    invoke-static {p0, v3}, Lcom/google/android/inputmethod/pinyin/ClipboardPanelCompat;->dp(Landroid/content/Context;F)I

    move-result v4

    invoke-static {p0, v3}, Lcom/google/android/inputmethod/pinyin/ClipboardPanelCompat;->dp(Landroid/content/Context;F)I

    move-result v3

    invoke-direct {v2, v4, v3}, Landroid/widget/LinearLayout$LayoutParams;-><init>(II)V

    .line 500
    const/high16 v3, 0x41200000    # 10.0f

    invoke-static {p0, v3}, Lcom/google/android/inputmethod/pinyin/ClipboardPanelCompat;->dp(Landroid/content/Context;F)I

    move-result v3

    invoke-virtual {v2, v3}, Landroid/widget/LinearLayout$LayoutParams;->setMarginEnd(I)V

    .line 501
    invoke-virtual {v0, v1, v2}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    .line 502
    const-string v1, "clipboard_panel_title"

    invoke-static {p0, v1}, Lcom/google/android/inputmethod/pinyin/ClipboardPanelCompat;->text(Landroid/content/Context;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v1

    invoke-static {p0, v1}, Lcom/google/android/inputmethod/pinyin/ClipboardPanelCompat;->headerTitle(Landroid/content/Context;Ljava/lang/String;)Landroid/widget/TextView;

    move-result-object v1

    invoke-virtual {v0, v1}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V

    .line 504
    nop

    .line 505
    invoke-static {p0}, Lcom/google/android/inputmethod/pinyin/ClipboardPanelCompat;->secondaryColor(Landroid/content/Context;)I

    move-result v0

    .line 504
    const-string v1, "ic_clipboard_panel_trash"

    invoke-static {p0, v1, v0, v8, v7}, Lcom/google/android/inputmethod/pinyin/ClipboardPanelCompat;->iconButton(Landroid/content/Context;Ljava/lang/String;III)Landroid/widget/ImageButton;

    move-result-object v0

    .line 506
    new-instance v1, Lcom/google/android/inputmethod/pinyin/ClipboardPanelCompat$8;

    invoke-direct {v1}, Lcom/google/android/inputmethod/pinyin/ClipboardPanelCompat$8;-><init>()V

    invoke-static {v0, v1}, Lcom/google/android/inputmethod/pinyin/ClipboardPanelCompat;->bindClick(Landroid/view/View;Landroid/view/View$OnClickListener;)V

    .line 515
    new-instance v1, Landroid/widget/FrameLayout$LayoutParams;

    .line 516
    invoke-static {p0, v9}, Lcom/google/android/inputmethod/pinyin/ClipboardPanelCompat;->dp(Landroid/content/Context;F)I

    move-result v2

    invoke-static {p0, v9}, Lcom/google/android/inputmethod/pinyin/ClipboardPanelCompat;->dp(Landroid/content/Context;F)I

    move-result v3

    invoke-direct {v1, v2, v3}, Landroid/widget/FrameLayout$LayoutParams;-><init>(II)V

    .line 517
    iput v6, v1, Landroid/widget/FrameLayout$LayoutParams;->gravity:I

    .line 518
    const/high16 v2, 0x42780000    # 62.0f

    invoke-static {p0, v2}, Lcom/google/android/inputmethod/pinyin/ClipboardPanelCompat;->dp(Landroid/content/Context;F)I

    move-result v2

    iput v2, v1, Landroid/widget/FrameLayout$LayoutParams;->rightMargin:I

    .line 519
    sget-object v2, Lcom/google/android/inputmethod/pinyin/ClipboardPanelCompat;->header:Landroid/widget/FrameLayout;

    invoke-virtual {v2, v0, v1}, Landroid/widget/FrameLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    .line 521
    nop

    .line 522
    invoke-static {p0}, Lcom/google/android/inputmethod/pinyin/ClipboardPanelCompat;->textColor(Landroid/content/Context;)I

    move-result v1

    .line 521
    const-string v2, "ic_clipboard_panel_close"

    invoke-static {p0, v2, v1, v8, v7}, Lcom/google/android/inputmethod/pinyin/ClipboardPanelCompat;->iconButton(Landroid/content/Context;Ljava/lang/String;III)Landroid/widget/ImageButton;

    move-result-object v1

    .line 523
    new-instance v2, Lcom/google/android/inputmethod/pinyin/ClipboardPanelCompat$9;

    invoke-direct {v2}, Lcom/google/android/inputmethod/pinyin/ClipboardPanelCompat$9;-><init>()V

    invoke-static {v1, v2}, Lcom/google/android/inputmethod/pinyin/ClipboardPanelCompat;->bindClick(Landroid/view/View;Landroid/view/View$OnClickListener;)V

    .line 528
    new-instance v2, Landroid/widget/FrameLayout$LayoutParams;

    .line 529
    invoke-static {p0, v9}, Lcom/google/android/inputmethod/pinyin/ClipboardPanelCompat;->dp(Landroid/content/Context;F)I

    move-result v3

    invoke-static {p0, v9}, Lcom/google/android/inputmethod/pinyin/ClipboardPanelCompat;->dp(Landroid/content/Context;F)I

    move-result v4

    invoke-direct {v2, v3, v4}, Landroid/widget/FrameLayout$LayoutParams;-><init>(II)V

    .line 530
    iput v6, v2, Landroid/widget/FrameLayout$LayoutParams;->gravity:I

    .line 531
    invoke-static {p0, v5}, Lcom/google/android/inputmethod/pinyin/ClipboardPanelCompat;->dp(Landroid/content/Context;F)I

    move-result p0

    iput p0, v2, Landroid/widget/FrameLayout$LayoutParams;->rightMargin:I

    .line 532
    sget-object p0, Lcom/google/android/inputmethod/pinyin/ClipboardPanelCompat;->header:Landroid/widget/FrameLayout;

    invoke-virtual {p0, v1, v2}, Landroid/widget/FrameLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    .line 533
    invoke-static {v1, v0}, Lcom/google/android/inputmethod/pinyin/ClipboardPanelCompat;->alignHeaderTrailing(Landroid/view/View;Landroid/view/View;)V

    .line 534
    return-void
.end method

.method private static refresh(Landroid/content/Context;)V
    .locals 8

    .line 382
    sget-object v0, Lcom/google/android/inputmethod/pinyin/ClipboardPanelCompat;->listContainer:Landroid/widget/LinearLayout;

    if-eqz v0, :cond_d

    sget-object v0, Lcom/google/android/inputmethod/pinyin/ClipboardPanelCompat;->header:Landroid/widget/FrameLayout;

    if-eqz v0, :cond_d

    sget-object v0, Lcom/google/android/inputmethod/pinyin/ClipboardPanelCompat;->emptyView:Landroid/view/View;

    if-nez v0, :cond_0

    goto/16 :goto_4

    .line 383
    :cond_0
    invoke-static {}, Lcom/google/android/inputmethod/pinyin/ClipboardPanelCompat;->service()Landroid/inputmethodservice/InputMethodService;

    move-result-object v0

    .line 384
    if-eqz v0, :cond_1

    .line 385
    nop

    .line 386
    invoke-virtual {v0}, Landroid/inputmethodservice/InputMethodService;->getCurrentInputEditorInfo()Landroid/view/inputmethod/EditorInfo;

    move-result-object v0

    .line 385
    invoke-static {v0}, Lcom/google/android/inputmethod/pinyin/SensitiveClipboardCompat;->isPasswordEditor(Landroid/view/inputmethod/EditorInfo;)Z

    move-result v0

    .line 387
    sget-boolean v1, Lcom/google/android/inputmethod/pinyin/ClipboardPanelCompat;->masked:Z

    if-eq v0, v1, :cond_1

    .line 388
    sput-boolean v0, Lcom/google/android/inputmethod/pinyin/ClipboardPanelCompat;->masked:Z

    .line 389
    sget-object v0, Lcom/google/android/inputmethod/pinyin/ClipboardPanelCompat;->revealed:Ljava/util/Set;

    invoke-interface {v0}, Ljava/util/Set;->clear()V

    .line 392
    :cond_1
    const/4 v0, 0x0

    sput-boolean v0, Lcom/google/android/inputmethod/pinyin/ClipboardPanelCompat;->confirmingClear:Z

    .line 393
    invoke-static {}, Lcom/google/android/inputmethod/pinyin/ClipboardHistoryCompat;->snapshot()Ljava/util/List;

    move-result-object v1

    .line 394
    new-instance v2, Ljava/util/HashSet;

    invoke-direct {v2}, Ljava/util/HashSet;-><init>()V

    .line 395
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

    .line 396
    :cond_2
    sget-object v3, Lcom/google/android/inputmethod/pinyin/ClipboardPanelCompat;->selected:Ljava/util/Set;

    invoke-interface {v3, v2}, Ljava/util/Set;->retainAll(Ljava/util/Collection;)Z

    .line 397
    sget-object v3, Lcom/google/android/inputmethod/pinyin/ClipboardPanelCompat;->revealed:Ljava/util/Set;

    invoke-interface {v3, v2}, Ljava/util/Set;->retainAll(Ljava/util/Collection;)Z

    .line 398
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

    .line 399
    sput-wide v5, Lcom/google/android/inputmethod/pinyin/ClipboardPanelCompat;->menuEntryId:J

    .line 401
    :cond_3
    invoke-interface {v1}, Ljava/util/List;->isEmpty()Z

    move-result v2

    .line 402
    if-eqz v2, :cond_4

    .line 403
    sput-boolean v0, Lcom/google/android/inputmethod/pinyin/ClipboardPanelCompat;->deleteMode:Z

    .line 404
    sget-object v3, Lcom/google/android/inputmethod/pinyin/ClipboardPanelCompat;->selected:Ljava/util/Set;

    invoke-interface {v3}, Ljava/util/Set;->clear()V

    .line 405
    sput-wide v5, Lcom/google/android/inputmethod/pinyin/ClipboardPanelCompat;->menuEntryId:J

    .line 407
    :cond_4
    sget-object v3, Lcom/google/android/inputmethod/pinyin/ClipboardPanelCompat;->listScroll:Landroid/widget/ScrollView;

    if-eqz v3, :cond_5

    sget-object v3, Lcom/google/android/inputmethod/pinyin/ClipboardPanelCompat;->listScroll:Landroid/widget/ScrollView;

    invoke-virtual {v3}, Landroid/widget/ScrollView;->getScrollY()I

    move-result v3

    goto :goto_1

    :cond_5
    const/4 v3, 0x0

    .line 408
    :goto_1
    invoke-static {p0}, Lcom/google/android/inputmethod/pinyin/ClipboardPanelCompat;->rebuildHeader(Landroid/content/Context;)V

    .line 409
    sget-object v4, Lcom/google/android/inputmethod/pinyin/ClipboardPanelCompat;->overlay:Landroid/widget/FrameLayout;

    if-eqz v4, :cond_6

    sget-object v4, Lcom/google/android/inputmethod/pinyin/ClipboardPanelCompat;->overlay:Landroid/widget/FrameLayout;

    invoke-virtual {v4}, Landroid/widget/FrameLayout;->removeAllViews()V

    .line 410
    :cond_6
    const/4 v4, 0x0

    sput-object v4, Lcom/google/android/inputmethod/pinyin/ClipboardPanelCompat;->pendingMenuAnchor:Landroid/view/View;

    .line 411
    sput-object v4, Lcom/google/android/inputmethod/pinyin/ClipboardPanelCompat;->pendingMenuEntry:Lcom/google/android/inputmethod/pinyin/ClipboardHistoryCompat$Entry;

    .line 412
    sget-object v5, Lcom/google/android/inputmethod/pinyin/ClipboardPanelCompat;->listContainer:Landroid/widget/LinearLayout;

    invoke-virtual {v5}, Landroid/widget/LinearLayout;->removeAllViews()V

    .line 413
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

    .line 414
    :cond_8
    sget-object v5, Lcom/google/android/inputmethod/pinyin/ClipboardPanelCompat;->emptyView:Landroid/view/View;

    if-eqz v2, :cond_9

    goto :goto_3

    :cond_9
    const/16 v0, 0x8

    :goto_3
    invoke-virtual {v5, v0}, Landroid/view/View;->setVisibility(I)V

    .line 415
    if-eqz v2, :cond_a

    return-void

    .line 416
    :cond_a
    invoke-static {p0, v1}, Lcom/google/android/inputmethod/pinyin/ClipboardPanelCompat;->buildSections(Landroid/content/Context;Ljava/util/List;)V

    .line 417
    sget-object v0, Lcom/google/android/inputmethod/pinyin/ClipboardPanelCompat;->listScroll:Landroid/widget/ScrollView;

    if-eqz v0, :cond_b

    if-lez v3, :cond_b

    .line 418
    sget-object v0, Lcom/google/android/inputmethod/pinyin/ClipboardPanelCompat;->listScroll:Landroid/widget/ScrollView;

    new-instance v1, Lcom/google/android/inputmethod/pinyin/ClipboardPanelCompat$3;

    invoke-direct {v1, v3}, Lcom/google/android/inputmethod/pinyin/ClipboardPanelCompat$3;-><init>(I)V

    invoke-virtual {v0, v1}, Landroid/widget/ScrollView;->post(Ljava/lang/Runnable;)Z

    .line 424
    :cond_b
    sget-object v0, Lcom/google/android/inputmethod/pinyin/ClipboardPanelCompat;->pendingMenuAnchor:Landroid/view/View;

    .line 425
    sget-object v1, Lcom/google/android/inputmethod/pinyin/ClipboardPanelCompat;->pendingMenuEntry:Lcom/google/android/inputmethod/pinyin/ClipboardHistoryCompat$Entry;

    .line 426
    sput-object v4, Lcom/google/android/inputmethod/pinyin/ClipboardPanelCompat;->pendingMenuAnchor:Landroid/view/View;

    .line 427
    sput-object v4, Lcom/google/android/inputmethod/pinyin/ClipboardPanelCompat;->pendingMenuEntry:Lcom/google/android/inputmethod/pinyin/ClipboardHistoryCompat$Entry;

    .line 428
    if-eqz v0, :cond_c

    if-eqz v1, :cond_c

    sget-boolean v2, Lcom/google/android/inputmethod/pinyin/ClipboardPanelCompat;->deleteMode:Z

    if-nez v2, :cond_c

    .line 429
    nop

    .line 430
    new-instance v2, Lcom/google/android/inputmethod/pinyin/ClipboardPanelCompat$4;

    invoke-direct {v2, p0, v0, v1}, Lcom/google/android/inputmethod/pinyin/ClipboardPanelCompat$4;-><init>(Landroid/content/Context;Landroid/view/View;Lcom/google/android/inputmethod/pinyin/ClipboardHistoryCompat$Entry;)V

    invoke-virtual {v0, v2}, Landroid/view/View;->post(Ljava/lang/Runnable;)Z

    .line 436
    :cond_c
    return-void

    .line 382
    :cond_d
    :goto_4
    return-void
.end method

.method private static removePanel()V
    .locals 5

    .line 255
    sget-object v0, Lcom/google/android/inputmethod/pinyin/ClipboardPanelCompat;->trackedArea:Landroid/view/View;

    if-eqz v0, :cond_0

    sget-object v0, Lcom/google/android/inputmethod/pinyin/ClipboardPanelCompat;->areaLayoutListener:Landroid/view/View$OnLayoutChangeListener;

    if-eqz v0, :cond_0

    .line 256
    sget-object v0, Lcom/google/android/inputmethod/pinyin/ClipboardPanelCompat;->trackedArea:Landroid/view/View;

    sget-object v1, Lcom/google/android/inputmethod/pinyin/ClipboardPanelCompat;->areaLayoutListener:Landroid/view/View$OnLayoutChangeListener;

    invoke-virtual {v0, v1}, Landroid/view/View;->removeOnLayoutChangeListener(Landroid/view/View$OnLayoutChangeListener;)V

    .line 258
    :cond_0
    const/4 v0, 0x0

    sput-object v0, Lcom/google/android/inputmethod/pinyin/ClipboardPanelCompat;->trackedArea:Landroid/view/View;

    .line 259
    sget-object v1, Lcom/google/android/inputmethod/pinyin/ClipboardPanelCompat;->panel:Landroid/view/View;

    if-eqz v1, :cond_1

    sget-object v1, Lcom/google/android/inputmethod/pinyin/ClipboardPanelCompat;->host:Landroid/view/View;

    if-eqz v1, :cond_1

    sget-object v1, Lcom/google/android/inputmethod/pinyin/ClipboardPanelCompat;->panel:Landroid/view/View;

    invoke-virtual {v1}, Landroid/view/View;->getParent()Landroid/view/ViewParent;

    move-result-object v1

    sget-object v2, Lcom/google/android/inputmethod/pinyin/ClipboardPanelCompat;->host:Landroid/view/View;

    if-ne v1, v2, :cond_1

    .line 260
    sget-object v1, Lcom/google/android/inputmethod/pinyin/ClipboardPanelCompat;->host:Landroid/view/View;

    check-cast v1, Landroid/view/ViewGroup;

    sget-object v2, Lcom/google/android/inputmethod/pinyin/ClipboardPanelCompat;->panel:Landroid/view/View;

    invoke-virtual {v1, v2}, Landroid/view/ViewGroup;->removeView(Landroid/view/View;)V

    .line 262
    :cond_1
    sput-object v0, Lcom/google/android/inputmethod/pinyin/ClipboardPanelCompat;->panel:Landroid/view/View;

    .line 263
    sput-object v0, Lcom/google/android/inputmethod/pinyin/ClipboardPanelCompat;->host:Landroid/view/View;

    .line 264
    sput-object v0, Lcom/google/android/inputmethod/pinyin/ClipboardPanelCompat;->overlay:Landroid/widget/FrameLayout;

    .line 265
    sput-object v0, Lcom/google/android/inputmethod/pinyin/ClipboardPanelCompat;->header:Landroid/widget/FrameLayout;

    .line 266
    sput-object v0, Lcom/google/android/inputmethod/pinyin/ClipboardPanelCompat;->listContainer:Landroid/widget/LinearLayout;

    .line 267
    sput-object v0, Lcom/google/android/inputmethod/pinyin/ClipboardPanelCompat;->listScroll:Landroid/widget/ScrollView;

    .line 268
    sput-object v0, Lcom/google/android/inputmethod/pinyin/ClipboardPanelCompat;->emptyView:Landroid/view/View;

    .line 269
    const-wide/16 v1, 0x0

    sput-wide v1, Lcom/google/android/inputmethod/pinyin/ClipboardPanelCompat;->menuEntryId:J

    .line 270
    const/4 v1, 0x0

    sput-boolean v1, Lcom/google/android/inputmethod/pinyin/ClipboardPanelCompat;->deleteMode:Z

    .line 271
    sput-boolean v1, Lcom/google/android/inputmethod/pinyin/ClipboardPanelCompat;->confirmingClear:Z

    .line 272
    sget-object v2, Lcom/google/android/inputmethod/pinyin/ClipboardPanelCompat;->selected:Ljava/util/Set;

    invoke-interface {v2}, Ljava/util/Set;->clear()V

    .line 273
    sget-object v2, Lcom/google/android/inputmethod/pinyin/ClipboardPanelCompat;->revealed:Ljava/util/Set;

    invoke-interface {v2}, Ljava/util/Set;->clear()V

    .line 274
    sput-object v0, Lcom/google/android/inputmethod/pinyin/ClipboardPanelCompat;->pendingMenuAnchor:Landroid/view/View;

    .line 275
    sput-object v0, Lcom/google/android/inputmethod/pinyin/ClipboardPanelCompat;->pendingMenuEntry:Lcom/google/android/inputmethod/pinyin/ClipboardHistoryCompat$Entry;

    .line 276
    sget-object v2, Lcom/google/android/inputmethod/pinyin/ClipboardPanelCompat;->hiddenAutofillHost:Landroid/view/View;

    if-eqz v2, :cond_2

    .line 278
    :try_start_0
    sget-object v2, Lcom/google/android/inputmethod/pinyin/ClipboardPanelCompat;->hiddenAutofillHost:Landroid/view/View;

    sget v3, Lcom/google/android/inputmethod/pinyin/ClipboardPanelCompat;->hiddenAutofillVisibility:I

    invoke-virtual {v2, v3}, Landroid/view/View;->setVisibility(I)V
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    .line 281
    goto :goto_0

    .line 279
    :catchall_0
    move-exception v2

    .line 280
    const-string v3, "ClipboardPanel"

    const-string v4, "restore autofill host failed"

    invoke-static {v3, v4, v2}, Landroid/util/Log;->w(Ljava/lang/String;Ljava/lang/String;Ljava/lang/Throwable;)I

    .line 282
    :goto_0
    sput-object v0, Lcom/google/android/inputmethod/pinyin/ClipboardPanelCompat;->hiddenAutofillHost:Landroid/view/View;

    .line 284
    :cond_2
    sput-object v0, Lcom/google/android/inputmethod/pinyin/ClipboardPanelCompat;->colorContext:Landroid/content/Context;

    .line 285
    sput v1, Lcom/google/android/inputmethod/pinyin/ClipboardPanelCompat;->cachedTextColor:I

    .line 286
    return-void
.end method

.method private static sampleSurface(Landroid/graphics/drawable/Drawable;I)I
    .locals 4

    .line 1339
    :try_start_0
    instance-of v0, p0, Landroid/graphics/drawable/ColorDrawable;

    if-eqz v0, :cond_0

    .line 1340
    check-cast p0, Landroid/graphics/drawable/ColorDrawable;

    invoke-virtual {p0}, Landroid/graphics/drawable/ColorDrawable;->getColor()I

    move-result p0

    return p0

    .line 1342
    :cond_0
    if-eqz p0, :cond_1

    .line 1343
    sget-object v0, Landroid/graphics/Bitmap$Config;->ARGB_8888:Landroid/graphics/Bitmap$Config;

    const/4 v1, 0x4

    invoke-static {v1, v1, v0}, Landroid/graphics/Bitmap;->createBitmap(IILandroid/graphics/Bitmap$Config;)Landroid/graphics/Bitmap;

    move-result-object v0

    .line 1344
    new-instance v2, Landroid/graphics/Canvas;

    invoke-direct {v2, v0}, Landroid/graphics/Canvas;-><init>(Landroid/graphics/Bitmap;)V

    .line 1345
    const/4 v3, 0x0

    invoke-virtual {p0, v3, v3, v1, v1}, Landroid/graphics/drawable/Drawable;->setBounds(IIII)V

    .line 1346
    invoke-virtual {p0, v2}, Landroid/graphics/drawable/Drawable;->draw(Landroid/graphics/Canvas;)V

    .line 1347
    const/4 p0, 0x2

    invoke-virtual {v0, p0, p0}, Landroid/graphics/Bitmap;->getPixel(II)I

    move-result p0

    .line 1348
    invoke-virtual {v0}, Landroid/graphics/Bitmap;->recycle()V
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    .line 1349
    return p0

    .line 1352
    :cond_1
    goto :goto_0

    .line 1351
    :catchall_0
    move-exception p0

    .line 1353
    :goto_0
    return p1
.end method

.method private static secondaryColor(Landroid/content/Context;)I
    .locals 1

    .line 1309
    invoke-static {p0}, Lcom/google/android/inputmethod/pinyin/ClipboardPanelCompat;->textColor(Landroid/content/Context;)I

    move-result p0

    const v0, 0x3f333333    # 0.7f

    invoke-static {p0, v0}, Lcom/google/android/inputmethod/pinyin/ClipboardPanelCompat;->withAlpha(IF)I

    move-result p0

    return p0
.end method

.method private static service()Landroid/inputmethodservice/InputMethodService;
    .locals 1

    .line 131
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

    .line 162
    invoke-static {}, Lcom/google/android/inputmethod/pinyin/ClipboardPanelCompat;->service()Landroid/inputmethodservice/InputMethodService;

    move-result-object v0

    .line 163
    const/4 v1, 0x0

    if-nez v0, :cond_0

    return v1

    .line 164
    :cond_0
    invoke-virtual {v0}, Landroid/inputmethodservice/InputMethodService;->getWindow()Landroid/app/Dialog;

    move-result-object v2

    .line 165
    if-eqz v2, :cond_c

    invoke-virtual {v2}, Landroid/app/Dialog;->getWindow()Landroid/view/Window;

    move-result-object v3

    if-nez v3, :cond_1

    goto/16 :goto_4

    .line 166
    :cond_1
    invoke-virtual {v2}, Landroid/app/Dialog;->getWindow()Landroid/view/Window;

    move-result-object v2

    invoke-virtual {v2}, Landroid/view/Window;->getDecorView()Landroid/view/View;

    move-result-object v2

    .line 167
    if-nez v2, :cond_2

    return v1

    .line 168
    :cond_2
    invoke-static {v2}, Lcom/google/android/inputmethod/pinyin/ClipboardPanelCompat;->findKeyboardArea(Landroid/view/View;)Landroid/view/View;

    move-result-object v3

    .line 169
    if-eqz v3, :cond_b

    instance-of v4, v3, Landroid/view/ViewGroup;

    if-nez v4, :cond_3

    goto/16 :goto_3

    .line 170
    :cond_3
    invoke-virtual {v0}, Landroid/inputmethodservice/InputMethodService;->getCurrentInputConnection()Landroid/view/inputmethod/InputConnection;

    move-result-object v4

    .line 171
    invoke-virtual {v0}, Landroid/inputmethodservice/InputMethodService;->getCurrentInputEditorInfo()Landroid/view/inputmethod/EditorInfo;

    move-result-object v5

    invoke-static {v5}, Lcom/google/android/inputmethod/pinyin/SensitiveClipboardCompat;->isPasswordEditor(Landroid/view/inputmethod/EditorInfo;)Z

    move-result v5

    sput-boolean v5, Lcom/google/android/inputmethod/pinyin/ClipboardPanelCompat;->masked:Z

    .line 172
    if-nez v4, :cond_4

    sget-boolean v4, Lcom/google/android/inputmethod/pinyin/ClipboardPanelCompat;->masked:Z

    if-nez v4, :cond_4

    return v1

    .line 173
    :cond_4
    invoke-static {}, Lcom/google/android/inputmethod/pinyin/ClipboardPanelCompat;->removePanel()V

    .line 174
    invoke-static {v0}, Lcom/google/android/inputmethod/pinyin/ClipboardPanelCompat;->themedContext(Landroid/content/Context;)Landroid/content/Context;

    move-result-object v4

    .line 175
    invoke-static {v3}, Lcom/google/android/inputmethod/pinyin/ClipboardPanelCompat;->findKeyboardHolder(Landroid/view/View;)Landroid/view/View;

    move-result-object v5

    .line 176
    const/4 v6, 0x1

    if-eqz v5, :cond_5

    invoke-virtual {v5}, Landroid/view/View;->getVisibility()I

    move-result v7

    if-nez v7, :cond_5

    .line 177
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

    .line 179
    :goto_0
    if-eqz v7, :cond_6

    .line 180
    new-instance v7, Landroid/widget/FrameLayout$LayoutParams;

    invoke-virtual {v5}, Landroid/view/View;->getWidth()I

    move-result v8

    invoke-virtual {v5}, Landroid/view/View;->getHeight()I

    move-result v9

    invoke-direct {v7, v8, v9}, Landroid/widget/FrameLayout$LayoutParams;-><init>(II)V

    .line 181
    invoke-virtual {v5}, Landroid/view/View;->getLeft()I

    move-result v8

    iput v8, v7, Landroid/widget/FrameLayout$LayoutParams;->leftMargin:I

    .line 182
    invoke-virtual {v5}, Landroid/view/View;->getTop()I

    move-result v8

    iput v8, v7, Landroid/widget/FrameLayout$LayoutParams;->topMargin:I

    .line 183
    invoke-virtual {v5}, Landroid/view/View;->getWidth()I

    move-result v5

    sput v5, Lcom/google/android/inputmethod/pinyin/ClipboardPanelCompat;->panelWidth:I

    goto :goto_2

    .line 185
    :cond_6
    new-instance v7, Landroid/widget/FrameLayout$LayoutParams;

    const/4 v5, -0x1

    invoke-direct {v7, v5, v5}, Landroid/widget/FrameLayout$LayoutParams;-><init>(II)V

    .line 187
    invoke-virtual {v3}, Landroid/view/View;->getWidth()I

    move-result v5

    if-lez v5, :cond_7

    invoke-virtual {v3}, Landroid/view/View;->getWidth()I

    move-result v5

    goto :goto_1

    .line 188
    :cond_7
    invoke-virtual {v0}, Landroid/inputmethodservice/InputMethodService;->getResources()Landroid/content/res/Resources;

    move-result-object v5

    invoke-virtual {v5}, Landroid/content/res/Resources;->getDisplayMetrics()Landroid/util/DisplayMetrics;

    move-result-object v5

    iget v5, v5, Landroid/util/DisplayMetrics;->widthPixels:I

    :goto_1
    sput v5, Lcom/google/android/inputmethod/pinyin/ClipboardPanelCompat;->panelWidth:I

    .line 190
    :goto_2
    invoke-static {v4, v3}, Lcom/google/android/inputmethod/pinyin/ClipboardPanelCompat;->buildPanel(Landroid/content/Context;Landroid/view/View;)Landroid/view/View;

    move-result-object v5

    .line 191
    move-object v8, v3

    check-cast v8, Landroid/view/ViewGroup;

    .line 192
    invoke-virtual {v8, v5, v7}, Landroid/view/ViewGroup;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    .line 193
    sput-object v3, Lcom/google/android/inputmethod/pinyin/ClipboardPanelCompat;->host:Landroid/view/View;

    .line 194
    sput-object v5, Lcom/google/android/inputmethod/pinyin/ClipboardPanelCompat;->panel:Landroid/view/View;

    .line 195
    sput-object v3, Lcom/google/android/inputmethod/pinyin/ClipboardPanelCompat;->trackedArea:Landroid/view/View;

    .line 196
    sget-object v5, Lcom/google/android/inputmethod/pinyin/ClipboardPanelCompat;->areaLayoutListener:Landroid/view/View$OnLayoutChangeListener;

    if-nez v5, :cond_8

    .line 197
    new-instance v5, Lcom/google/android/inputmethod/pinyin/ClipboardPanelCompat$2;

    invoke-direct {v5}, Lcom/google/android/inputmethod/pinyin/ClipboardPanelCompat$2;-><init>()V

    sput-object v5, Lcom/google/android/inputmethod/pinyin/ClipboardPanelCompat;->areaLayoutListener:Landroid/view/View$OnLayoutChangeListener;

    .line 204
    :cond_8
    sget-object v5, Lcom/google/android/inputmethod/pinyin/ClipboardPanelCompat;->areaLayoutListener:Landroid/view/View$OnLayoutChangeListener;

    invoke-virtual {v3, v5}, Landroid/view/View;->addOnLayoutChangeListener(Landroid/view/View$OnLayoutChangeListener;)V

    .line 207
    invoke-static {v2}, Lcom/google/android/inputmethod/pinyin/ClipboardPanelCompat;->findAutofillHost(Landroid/view/View;)Landroid/view/View;

    move-result-object v2

    sput-object v2, Lcom/google/android/inputmethod/pinyin/ClipboardPanelCompat;->hiddenAutofillHost:Landroid/view/View;

    .line 208
    sget-object v2, Lcom/google/android/inputmethod/pinyin/ClipboardPanelCompat;->hiddenAutofillHost:Landroid/view/View;

    if-eqz v2, :cond_9

    .line 209
    sget-object v2, Lcom/google/android/inputmethod/pinyin/ClipboardPanelCompat;->hiddenAutofillHost:Landroid/view/View;

    invoke-virtual {v2}, Landroid/view/View;->getVisibility()I

    move-result v2

    sput v2, Lcom/google/android/inputmethod/pinyin/ClipboardPanelCompat;->hiddenAutofillVisibility:I

    .line 210
    sget-object v2, Lcom/google/android/inputmethod/pinyin/ClipboardPanelCompat;->hiddenAutofillHost:Landroid/view/View;

    const/4 v3, 0x4

    invoke-virtual {v2, v3}, Landroid/view/View;->setVisibility(I)V

    .line 212
    :cond_9
    invoke-static {v4}, Lcom/google/android/inputmethod/pinyin/ClipboardPanelCompat;->refresh(Landroid/content/Context;)V

    .line 213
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

    .line 214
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

    .line 216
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

    .line 217
    invoke-static {v1}, Ljava/lang/Integer;->toHexString(I)Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    .line 213
    const-string v1, "ClipboardPanel"

    invoke-static {v1, v0}, Landroid/util/Log;->i(Ljava/lang/String;Ljava/lang/String;)I

    .line 218
    return v6

    .line 169
    :cond_b
    :goto_3
    return v1

    .line 165
    :cond_c
    :goto_4
    return v1
.end method

.method private static showClearConfirm(Landroid/content/Context;)V
    .locals 6

    .line 791
    sget-object v0, Lcom/google/android/inputmethod/pinyin/ClipboardPanelCompat;->overlay:Landroid/widget/FrameLayout;

    if-nez v0, :cond_0

    return-void

    .line 792
    :cond_0
    const/4 v0, 0x1

    sput-boolean v0, Lcom/google/android/inputmethod/pinyin/ClipboardPanelCompat;->confirmingClear:Z

    .line 793
    sget-object v1, Lcom/google/android/inputmethod/pinyin/ClipboardPanelCompat;->overlay:Landroid/widget/FrameLayout;

    invoke-virtual {v1}, Landroid/widget/FrameLayout;->removeAllViews()V

    .line 794
    new-instance v1, Landroid/view/View;

    invoke-direct {v1, p0}, Landroid/view/View;-><init>(Landroid/content/Context;)V

    .line 795
    const/high16 v2, 0x66000000

    invoke-virtual {v1, v2}, Landroid/view/View;->setBackgroundColor(I)V

    .line 796
    invoke-virtual {v1, v0}, Landroid/view/View;->setClickable(Z)V

    .line 797
    new-instance v2, Lcom/google/android/inputmethod/pinyin/ClipboardPanelCompat$11;

    invoke-direct {v2}, Lcom/google/android/inputmethod/pinyin/ClipboardPanelCompat$11;-><init>()V

    invoke-static {v1, v2}, Lcom/google/android/inputmethod/pinyin/ClipboardPanelCompat;->bindClick(Landroid/view/View;Landroid/view/View$OnClickListener;)V

    .line 803
    sget-object v2, Lcom/google/android/inputmethod/pinyin/ClipboardPanelCompat;->overlay:Landroid/widget/FrameLayout;

    new-instance v3, Landroid/widget/FrameLayout$LayoutParams;

    const/4 v4, -0x1

    invoke-direct {v3, v4, v4}, Landroid/widget/FrameLayout$LayoutParams;-><init>(II)V

    invoke-virtual {v2, v1, v3}, Landroid/widget/FrameLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    .line 806
    new-instance v1, Landroid/widget/LinearLayout;

    invoke-direct {v1, p0}, Landroid/widget/LinearLayout;-><init>(Landroid/content/Context;)V

    .line 807
    invoke-virtual {v1, v0}, Landroid/widget/LinearLayout;->setOrientation(I)V

    .line 808
    invoke-virtual {v1, v0}, Landroid/widget/LinearLayout;->setClickable(Z)V

    .line 809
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

    .line 810
    new-instance v0, Landroid/graphics/drawable/GradientDrawable;

    invoke-direct {v0}, Landroid/graphics/drawable/GradientDrawable;-><init>()V

    .line 811
    const/high16 v2, 0x41800000    # 16.0f

    invoke-static {p0, v2}, Lcom/google/android/inputmethod/pinyin/ClipboardPanelCompat;->dp(Landroid/content/Context;F)I

    move-result v3

    int-to-float v3, v3

    invoke-virtual {v0, v3}, Landroid/graphics/drawable/GradientDrawable;->setCornerRadius(F)V

    .line 812
    sget v3, Lcom/google/android/inputmethod/pinyin/ClipboardPanelCompat;->surfaceColor:I

    invoke-virtual {v0, v3}, Landroid/graphics/drawable/GradientDrawable;->setColor(I)V

    .line 813
    invoke-virtual {v1, v0}, Landroid/widget/LinearLayout;->setBackground(Landroid/graphics/drawable/Drawable;)V

    .line 814
    const/high16 v0, 0x40c00000    # 6.0f

    invoke-static {p0, v0}, Lcom/google/android/inputmethod/pinyin/ClipboardPanelCompat;->dp(Landroid/content/Context;F)I

    move-result v3

    int-to-float v3, v3

    invoke-virtual {v1, v3}, Landroid/widget/LinearLayout;->setElevation(F)V

    .line 816
    new-instance v3, Landroid/widget/TextView;

    invoke-direct {v3, p0}, Landroid/widget/TextView;-><init>(Landroid/content/Context;)V

    .line 817
    const-string v4, "clipboard_panel_clear_confirm_title"

    invoke-static {p0, v4}, Lcom/google/android/inputmethod/pinyin/ClipboardPanelCompat;->text(Landroid/content/Context;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v4

    invoke-virtual {v3, v4}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    .line 818
    const/4 v4, 0x2

    invoke-virtual {v3, v4, v2}, Landroid/widget/TextView;->setTextSize(IF)V

    .line 819
    const-string v2, "sans-serif-medium"

    const/4 v5, 0x0

    invoke-static {v2, v5}, Landroid/graphics/Typeface;->create(Ljava/lang/String;I)Landroid/graphics/Typeface;

    move-result-object v2

    invoke-virtual {v3, v2}, Landroid/widget/TextView;->setTypeface(Landroid/graphics/Typeface;)V

    .line 820
    invoke-static {p0}, Lcom/google/android/inputmethod/pinyin/ClipboardPanelCompat;->textColor(Landroid/content/Context;)I

    move-result v2

    invoke-virtual {v3, v2}, Landroid/widget/TextView;->setTextColor(I)V

    .line 821
    invoke-virtual {v1, v3}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V

    .line 823
    new-instance v2, Landroid/widget/TextView;

    invoke-direct {v2, p0}, Landroid/widget/TextView;-><init>(Landroid/content/Context;)V

    .line 824
    const-string v3, "clipboard_panel_clear_confirm_message"

    invoke-static {p0, v3}, Lcom/google/android/inputmethod/pinyin/ClipboardPanelCompat;->text(Landroid/content/Context;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v3

    invoke-virtual {v2, v3}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    .line 825
    const/high16 v3, 0x41600000    # 14.0f

    invoke-virtual {v2, v4, v3}, Landroid/widget/TextView;->setTextSize(IF)V

    .line 826
    invoke-static {p0}, Lcom/google/android/inputmethod/pinyin/ClipboardPanelCompat;->secondaryColor(Landroid/content/Context;)I

    move-result v3

    invoke-virtual {v2, v3}, Landroid/widget/TextView;->setTextColor(I)V

    .line 827
    invoke-static {p0, v0}, Lcom/google/android/inputmethod/pinyin/ClipboardPanelCompat;->dp(Landroid/content/Context;F)I

    move-result v0

    const/high16 v3, 0x41000000    # 8.0f

    invoke-static {p0, v3}, Lcom/google/android/inputmethod/pinyin/ClipboardPanelCompat;->dp(Landroid/content/Context;F)I

    move-result v3

    invoke-virtual {v2, v5, v0, v5, v3}, Landroid/widget/TextView;->setPadding(IIII)V

    .line 828
    invoke-virtual {v1, v2}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V

    .line 830
    new-instance v0, Landroid/widget/LinearLayout;

    invoke-direct {v0, p0}, Landroid/widget/LinearLayout;-><init>(Landroid/content/Context;)V

    .line 831
    invoke-virtual {v0, v5}, Landroid/widget/LinearLayout;->setOrientation(I)V

    .line 832
    const v2, 0x800015

    invoke-virtual {v0, v2}, Landroid/widget/LinearLayout;->setGravity(I)V

    .line 833
    const-string v2, "clipboard_panel_cancel"

    invoke-static {p0, v2}, Lcom/google/android/inputmethod/pinyin/ClipboardPanelCompat;->text(Landroid/content/Context;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v2

    .line 834
    invoke-static {p0}, Lcom/google/android/inputmethod/pinyin/ClipboardPanelCompat;->secondaryColor(Landroid/content/Context;)I

    move-result v3

    .line 833
    invoke-static {p0, v2, v3}, Lcom/google/android/inputmethod/pinyin/ClipboardPanelCompat;->headerText(Landroid/content/Context;Ljava/lang/String;I)Landroid/widget/TextView;

    move-result-object v2

    .line 835
    new-instance v3, Lcom/google/android/inputmethod/pinyin/ClipboardPanelCompat$12;

    invoke-direct {v3}, Lcom/google/android/inputmethod/pinyin/ClipboardPanelCompat$12;-><init>()V

    invoke-static {v2, v3}, Lcom/google/android/inputmethod/pinyin/ClipboardPanelCompat;->bindClick(Landroid/view/View;Landroid/view/View$OnClickListener;)V

    .line 841
    invoke-virtual {v0, v2}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V

    .line 842
    const-string v2, "clipboard_panel_clear"

    invoke-static {p0, v2}, Lcom/google/android/inputmethod/pinyin/ClipboardPanelCompat;->text(Landroid/content/Context;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v2

    .line 843
    invoke-static {p0}, Lcom/google/android/inputmethod/pinyin/ClipboardPanelCompat;->textColor(Landroid/content/Context;)I

    move-result v3

    .line 842
    invoke-static {p0, v2, v3}, Lcom/google/android/inputmethod/pinyin/ClipboardPanelCompat;->headerText(Landroid/content/Context;Ljava/lang/String;I)Landroid/widget/TextView;

    move-result-object v2

    .line 844
    new-instance v3, Lcom/google/android/inputmethod/pinyin/ClipboardPanelCompat$13;

    invoke-direct {v3}, Lcom/google/android/inputmethod/pinyin/ClipboardPanelCompat$13;-><init>()V

    invoke-static {v2, v3}, Lcom/google/android/inputmethod/pinyin/ClipboardPanelCompat;->bindClick(Landroid/view/View;Landroid/view/View$OnClickListener;)V

    .line 853
    invoke-virtual {v0, v2}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V

    .line 854
    invoke-virtual {v1, v0}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V

    .line 856
    new-instance v0, Landroid/widget/FrameLayout$LayoutParams;

    const/16 v2, 0x11

    const/4 v3, -0x2

    invoke-direct {v0, v3, v3, v2}, Landroid/widget/FrameLayout$LayoutParams;-><init>(III)V

    .line 859
    const/high16 v2, 0x42000000    # 32.0f

    invoke-static {p0, v2}, Lcom/google/android/inputmethod/pinyin/ClipboardPanelCompat;->dp(Landroid/content/Context;F)I

    move-result v3

    iput v3, v0, Landroid/widget/FrameLayout$LayoutParams;->leftMargin:I

    .line 860
    invoke-static {p0, v2}, Lcom/google/android/inputmethod/pinyin/ClipboardPanelCompat;->dp(Landroid/content/Context;F)I

    move-result p0

    iput p0, v0, Landroid/widget/FrameLayout$LayoutParams;->rightMargin:I

    .line 861
    sget-object p0, Lcom/google/android/inputmethod/pinyin/ClipboardPanelCompat;->overlay:Landroid/widget/FrameLayout;

    invoke-virtual {p0, v1, v0}, Landroid/widget/FrameLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    .line 862
    const-string p0, "ClipboardPanel"

    const-string v0, "clear confirm shown"

    invoke-static {p0, v0}, Landroid/util/Log;->i(Ljava/lang/String;Ljava/lang/String;)I

    .line 863
    return-void
.end method

.method private static showMenu(Landroid/content/Context;Landroid/view/View;Lcom/google/android/inputmethod/pinyin/ClipboardHistoryCompat$Entry;)V
    .locals 9

    .line 1078
    sget-object v0, Lcom/google/android/inputmethod/pinyin/ClipboardPanelCompat;->overlay:Landroid/widget/FrameLayout;

    if-eqz v0, :cond_4

    if-nez p1, :cond_0

    goto/16 :goto_0

    .line 1079
    :cond_0
    new-instance v0, Landroid/widget/LinearLayout;

    invoke-direct {v0, p0}, Landroid/widget/LinearLayout;-><init>(Landroid/content/Context;)V

    .line 1080
    const/4 v1, 0x0

    invoke-virtual {v0, v1}, Landroid/widget/LinearLayout;->setOrientation(I)V

    .line 1081
    const/16 v2, 0x10

    invoke-virtual {v0, v2}, Landroid/widget/LinearLayout;->setGravity(I)V

    .line 1082
    new-instance v2, Landroid/graphics/drawable/GradientDrawable;

    invoke-direct {v2}, Landroid/graphics/drawable/GradientDrawable;-><init>()V

    .line 1083
    const/high16 v3, 0x41a00000    # 20.0f

    invoke-static {p0, v3}, Lcom/google/android/inputmethod/pinyin/ClipboardPanelCompat;->dp(Landroid/content/Context;F)I

    move-result v3

    int-to-float v3, v3

    invoke-virtual {v2, v3}, Landroid/graphics/drawable/GradientDrawable;->setCornerRadius(F)V

    .line 1084
    sget v3, Lcom/google/android/inputmethod/pinyin/ClipboardPanelCompat;->surfaceColor:I

    invoke-static {p0}, Lcom/google/android/inputmethod/pinyin/ClipboardPanelCompat;->textColor(Landroid/content/Context;)I

    move-result v4

    const v5, 0x3e0f5c29    # 0.14f

    invoke-static {v3, v4, v5}, Lcom/google/android/inputmethod/pinyin/ClipboardPanelCompat;->blend(IIF)I

    move-result v3

    invoke-virtual {v2, v3}, Landroid/graphics/drawable/GradientDrawable;->setColor(I)V

    .line 1085
    invoke-virtual {v0, v2}, Landroid/widget/LinearLayout;->setBackground(Landroid/graphics/drawable/Drawable;)V

    .line 1086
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

    .line 1087
    const/high16 v2, 0x40800000    # 4.0f

    invoke-static {p0, v2}, Lcom/google/android/inputmethod/pinyin/ClipboardPanelCompat;->dp(Landroid/content/Context;F)I

    move-result v2

    int-to-float v2, v2

    invoke-virtual {v0, v2}, Landroid/widget/LinearLayout;->setElevation(F)V

    .line 1089
    nop

    .line 1090
    invoke-static {p0}, Lcom/google/android/inputmethod/pinyin/ClipboardPanelCompat;->textColor(Landroid/content/Context;)I

    move-result v2

    .line 1089
    const-string v3, "ic_clipboard_panel_pin"

    const/16 v4, 0x24

    const/16 v5, 0x8

    invoke-static {p0, v3, v2, v4, v5}, Lcom/google/android/inputmethod/pinyin/ClipboardPanelCompat;->iconButton(Landroid/content/Context;Ljava/lang/String;III)Landroid/widget/ImageButton;

    move-result-object v2

    .line 1091
    new-instance v3, Lcom/google/android/inputmethod/pinyin/ClipboardPanelCompat$17;

    invoke-direct {v3, p2}, Lcom/google/android/inputmethod/pinyin/ClipboardPanelCompat$17;-><init>(Lcom/google/android/inputmethod/pinyin/ClipboardHistoryCompat$Entry;)V

    invoke-static {v2, v3}, Lcom/google/android/inputmethod/pinyin/ClipboardPanelCompat;->bindClick(Landroid/view/View;Landroid/view/View$OnClickListener;)V

    .line 1098
    new-instance v3, Landroid/widget/LinearLayout$LayoutParams;

    const/high16 v6, 0x42100000    # 36.0f

    invoke-static {p0, v6}, Lcom/google/android/inputmethod/pinyin/ClipboardPanelCompat;->dp(Landroid/content/Context;F)I

    move-result v7

    invoke-static {p0, v6}, Lcom/google/android/inputmethod/pinyin/ClipboardPanelCompat;->dp(Landroid/content/Context;F)I

    move-result v8

    invoke-direct {v3, v7, v8}, Landroid/widget/LinearLayout$LayoutParams;-><init>(II)V

    invoke-virtual {v0, v2, v3}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    .line 1100
    nop

    .line 1101
    invoke-static {p0}, Lcom/google/android/inputmethod/pinyin/ClipboardPanelCompat;->textColor(Landroid/content/Context;)I

    move-result v2

    .line 1100
    const-string v3, "ic_clipboard_panel_trash"

    invoke-static {p0, v3, v2, v4, v5}, Lcom/google/android/inputmethod/pinyin/ClipboardPanelCompat;->iconButton(Landroid/content/Context;Ljava/lang/String;III)Landroid/widget/ImageButton;

    move-result-object v2

    .line 1102
    new-instance v3, Lcom/google/android/inputmethod/pinyin/ClipboardPanelCompat$18;

    invoke-direct {v3, p2}, Lcom/google/android/inputmethod/pinyin/ClipboardPanelCompat$18;-><init>(Lcom/google/android/inputmethod/pinyin/ClipboardHistoryCompat$Entry;)V

    invoke-static {v2, v3}, Lcom/google/android/inputmethod/pinyin/ClipboardPanelCompat;->bindClick(Landroid/view/View;Landroid/view/View$OnClickListener;)V

    .line 1109
    new-instance p2, Landroid/widget/LinearLayout$LayoutParams;

    invoke-static {p0, v6}, Lcom/google/android/inputmethod/pinyin/ClipboardPanelCompat;->dp(Landroid/content/Context;F)I

    move-result v3

    invoke-static {p0, v6}, Lcom/google/android/inputmethod/pinyin/ClipboardPanelCompat;->dp(Landroid/content/Context;F)I

    move-result v7

    invoke-direct {p2, v3, v7}, Landroid/widget/LinearLayout$LayoutParams;-><init>(II)V

    invoke-virtual {v0, v2, p2}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    .line 1111
    nop

    .line 1112
    invoke-static {p0}, Lcom/google/android/inputmethod/pinyin/ClipboardPanelCompat;->textColor(Landroid/content/Context;)I

    move-result p2

    .line 1111
    const-string v2, "ic_clipboard_panel_close"

    invoke-static {p0, v2, p2, v4, v5}, Lcom/google/android/inputmethod/pinyin/ClipboardPanelCompat;->iconButton(Landroid/content/Context;Ljava/lang/String;III)Landroid/widget/ImageButton;

    move-result-object p2

    .line 1113
    new-instance v2, Lcom/google/android/inputmethod/pinyin/ClipboardPanelCompat$19;

    invoke-direct {v2}, Lcom/google/android/inputmethod/pinyin/ClipboardPanelCompat$19;-><init>()V

    invoke-static {p2, v2}, Lcom/google/android/inputmethod/pinyin/ClipboardPanelCompat;->bindClick(Landroid/view/View;Landroid/view/View$OnClickListener;)V

    .line 1119
    new-instance v2, Landroid/widget/LinearLayout$LayoutParams;

    invoke-static {p0, v6}, Lcom/google/android/inputmethod/pinyin/ClipboardPanelCompat;->dp(Landroid/content/Context;F)I

    move-result v3

    invoke-static {p0, v6}, Lcom/google/android/inputmethod/pinyin/ClipboardPanelCompat;->dp(Landroid/content/Context;F)I

    move-result v4

    invoke-direct {v2, v3, v4}, Landroid/widget/LinearLayout$LayoutParams;-><init>(II)V

    invoke-virtual {v0, p2, v2}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    .line 1121
    const/4 p2, 0x2

    new-array v2, p2, [I

    .line 1122
    new-array p2, p2, [I

    .line 1123
    sget-object v3, Lcom/google/android/inputmethod/pinyin/ClipboardPanelCompat;->overlay:Landroid/widget/FrameLayout;

    invoke-virtual {v3, v2}, Landroid/widget/FrameLayout;->getLocationInWindow([I)V

    .line 1124
    invoke-virtual {p1, p2}, Landroid/view/View;->getLocationInWindow([I)V

    .line 1125
    invoke-static {v1, v1}, Landroid/view/View$MeasureSpec;->makeMeasureSpec(II)I

    move-result v3

    .line 1126
    invoke-static {v1, v1}, Landroid/view/View$MeasureSpec;->makeMeasureSpec(II)I

    move-result v4

    .line 1125
    invoke-virtual {v0, v3, v4}, Landroid/widget/LinearLayout;->measure(II)V

    .line 1127
    sget-object v3, Lcom/google/android/inputmethod/pinyin/ClipboardPanelCompat;->overlay:Landroid/widget/FrameLayout;

    invoke-static {v3}, Lcom/google/android/inputmethod/pinyin/ClipboardDismissAlign;->accumulatedScaleX(Landroid/view/View;)F

    move-result v3

    .line 1128
    sget-object v4, Lcom/google/android/inputmethod/pinyin/ClipboardPanelCompat;->overlay:Landroid/widget/FrameLayout;

    invoke-static {v4}, Lcom/google/android/inputmethod/pinyin/ClipboardDismissAlign;->accumulatedScaleY(Landroid/view/View;)F

    move-result v4

    .line 1129
    aget v5, p2, v1

    aget v1, v2, v1

    sub-int/2addr v5, v1

    int-to-float v1, v5

    div-float/2addr v1, v3

    invoke-static {v1}, Ljava/lang/Math;->round(F)I

    move-result v1

    .line 1130
    const/4 v3, 0x1

    aget p2, p2, v3

    aget v2, v2, v3

    sub-int/2addr p2, v2

    int-to-float p2, p2

    div-float/2addr p2, v4

    invoke-static {p2}, Ljava/lang/Math;->round(F)I

    move-result p2

    .line 1131
    invoke-virtual {v0}, Landroid/widget/LinearLayout;->getMeasuredWidth()I

    move-result v2

    .line 1132
    invoke-virtual {v0}, Landroid/widget/LinearLayout;->getMeasuredHeight()I

    move-result v3

    .line 1133
    const/high16 v4, 0x40c00000    # 6.0f

    invoke-static {p0, v4}, Lcom/google/android/inputmethod/pinyin/ClipboardPanelCompat;->dp(Landroid/content/Context;F)I

    move-result v4

    .line 1134
    const/high16 v5, 0x41000000    # 8.0f

    invoke-static {p0, v5}, Lcom/google/android/inputmethod/pinyin/ClipboardPanelCompat;->dp(Landroid/content/Context;F)I

    move-result p0

    .line 1135
    nop

    .line 1136
    invoke-virtual {p1}, Landroid/view/View;->getHeight()I

    move-result p1

    add-int/2addr p1, p2

    add-int/2addr p1, v4

    .line 1137
    sget-object v5, Lcom/google/android/inputmethod/pinyin/ClipboardPanelCompat;->overlay:Landroid/widget/FrameLayout;

    invoke-virtual {v5}, Landroid/widget/FrameLayout;->getWidth()I

    move-result v5

    sub-int/2addr v5, v2

    sub-int/2addr v5, p0

    invoke-static {p0, v5}, Ljava/lang/Math;->max(II)I

    move-result v2

    .line 1138
    if-le v1, v2, :cond_1

    move v1, v2

    .line 1139
    :cond_1
    if-ge v1, p0, :cond_2

    move v1, p0

    .line 1140
    :cond_2
    sget-object v2, Lcom/google/android/inputmethod/pinyin/ClipboardPanelCompat;->overlay:Landroid/widget/FrameLayout;

    invoke-virtual {v2}, Landroid/widget/FrameLayout;->getHeight()I

    move-result v2

    .line 1141
    if-lez v2, :cond_3

    add-int v5, p1, v3

    add-int/2addr v5, p0

    if-le v5, v2, :cond_3

    .line 1142
    sub-int/2addr p2, v4

    sub-int/2addr p2, v3

    invoke-static {p0, p2}, Ljava/lang/Math;->max(II)I

    move-result p1

    .line 1144
    :cond_3
    new-instance p0, Landroid/widget/FrameLayout$LayoutParams;

    const/4 p2, -0x2

    invoke-direct {p0, p2, p2}, Landroid/widget/FrameLayout$LayoutParams;-><init>(II)V

    .line 1146
    iput v1, p0, Landroid/widget/FrameLayout$LayoutParams;->leftMargin:I

    .line 1147
    iput p1, p0, Landroid/widget/FrameLayout$LayoutParams;->topMargin:I

    .line 1148
    sget-object p1, Lcom/google/android/inputmethod/pinyin/ClipboardPanelCompat;->overlay:Landroid/widget/FrameLayout;

    invoke-virtual {p1, v0, p0}, Landroid/widget/FrameLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    .line 1149
    return-void

    .line 1078
    :cond_4
    :goto_0
    return-void
.end method

.method private static soundVolume(Landroid/content/Context;Landroid/content/SharedPreferences;)F
    .locals 2

    .line 620
    invoke-static {p0}, Lcom/google/android/inputmethod/pinyin/ClipboardPanelCompat;->defaultSoundVolume(Landroid/content/Context;)F

    move-result p0

    .line 621
    if-eqz p1, :cond_1

    const-string v0, "sound_volume"

    invoke-interface {p1, v0}, Landroid/content/SharedPreferences;->contains(Ljava/lang/String;)Z

    move-result v1

    if-nez v1, :cond_0

    goto :goto_0

    .line 623
    :cond_0
    :try_start_0
    invoke-interface {p1, v0, p0}, Landroid/content/SharedPreferences;->getFloat(Ljava/lang/String;F)F

    move-result p0
    :try_end_0
    .catch Ljava/lang/RuntimeException; {:try_start_0 .. :try_end_0} :catch_0

    return p0

    .line 624
    :catch_0
    move-exception p1

    .line 625
    return p0

    .line 621
    :cond_1
    :goto_0
    return p0
.end method

.method private static spacer(Landroid/content/Context;)Landroid/view/View;
    .locals 1

    .line 787
    new-instance v0, Landroid/view/View;

    invoke-direct {v0, p0}, Landroid/view/View;-><init>(Landroid/content/Context;)V

    return-object v0
.end method

.method private static text(Landroid/content/Context;Ljava/lang/String;)Ljava/lang/String;
    .locals 3

    .line 135
    invoke-static {p0}, Lcom/google/android/inputmethod/pinyin/ClipboardPanelCompat;->localizedContext(Landroid/content/Context;)Landroid/content/Context;

    move-result-object p0

    .line 136
    invoke-virtual {p0}, Landroid/content/Context;->getResources()Landroid/content/res/Resources;

    move-result-object v0

    .line 137
    invoke-virtual {p0}, Landroid/content/Context;->getPackageName()Ljava/lang/String;

    move-result-object v1

    .line 136
    const-string v2, "string"

    invoke-virtual {v0, p1, v2, v1}, Landroid/content/res/Resources;->getIdentifier(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)I

    move-result v0

    .line 138
    if-eqz v0, :cond_0

    invoke-virtual {p0, v0}, Landroid/content/Context;->getString(I)Ljava/lang/String;

    move-result-object p1

    :cond_0
    return-object p1
.end method

.method private static textColor(Landroid/content/Context;)I
    .locals 2

    .line 1272
    sget-object v0, Lcom/google/android/inputmethod/pinyin/ClipboardPanelCompat;->colorContext:Landroid/content/Context;

    if-ne p0, v0, :cond_0

    sget v0, Lcom/google/android/inputmethod/pinyin/ClipboardPanelCompat;->cachedTextColor:I

    if-eqz v0, :cond_0

    sget p0, Lcom/google/android/inputmethod/pinyin/ClipboardPanelCompat;->cachedTextColor:I

    return p0

    .line 1273
    :cond_0
    invoke-static {p0}, Lcom/google/android/inputmethod/pinyin/ClipboardPanelCompat;->candidateTextColor(Landroid/content/Context;)Ljava/lang/Integer;

    move-result-object v0

    .line 1275
    if-eqz v0, :cond_1

    .line 1276
    invoke-virtual {v0}, Ljava/lang/Integer;->intValue()I

    move-result v0

    goto :goto_1

    .line 1278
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

    .line 1281
    :goto_0
    if-eqz v0, :cond_3

    const v0, -0x121213

    goto :goto_1

    :cond_3
    const v0, -0xe0e0e1

    .line 1283
    :goto_1
    sput-object p0, Lcom/google/android/inputmethod/pinyin/ClipboardPanelCompat;->colorContext:Landroid/content/Context;

    .line 1284
    sput v0, Lcom/google/android/inputmethod/pinyin/ClipboardPanelCompat;->cachedTextColor:I

    .line 1285
    return v0
.end method

.method private static themeDrawable(Landroid/content/Context;Ljava/lang/String;)Landroid/graphics/drawable/Drawable;
    .locals 4

    .line 1357
    invoke-virtual {p0}, Landroid/content/Context;->getResources()Landroid/content/res/Resources;

    move-result-object v0

    const-string v1, "attr"

    invoke-virtual {p0}, Landroid/content/Context;->getPackageName()Ljava/lang/String;

    move-result-object v2

    invoke-virtual {v0, p1, v1, v2}, Landroid/content/res/Resources;->getIdentifier(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)I

    move-result p1

    .line 1358
    const/4 v0, 0x0

    if-nez p1, :cond_0

    return-object v0

    .line 1359
    :cond_0
    new-instance v1, Landroid/util/TypedValue;

    invoke-direct {v1}, Landroid/util/TypedValue;-><init>()V

    .line 1360
    invoke-virtual {p0}, Landroid/content/Context;->getTheme()Landroid/content/res/Resources$Theme;

    move-result-object v2

    const/4 v3, 0x1

    invoke-virtual {v2, p1, v1, v3}, Landroid/content/res/Resources$Theme;->resolveAttribute(ILandroid/util/TypedValue;Z)Z

    move-result p1

    if-nez p1, :cond_1

    return-object v0

    .line 1361
    :cond_1
    iget p1, v1, Landroid/util/TypedValue;->resourceId:I

    if-eqz p1, :cond_2

    .line 1363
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

    .line 1364
    :catchall_0
    move-exception p0

    .line 1365
    return-object v0

    .line 1368
    :cond_2
    return-object v0
.end method

.method private static themedContext(Landroid/content/Context;)Landroid/content/Context;
    .locals 3

    .line 369
    instance-of v0, p0, Lcom/google/android/inputmethod/pinyin/PinyinIME;

    if-eqz v0, :cond_0

    .line 370
    move-object v0, p0

    check-cast v0, Lcom/google/android/inputmethod/pinyin/PinyinIME;

    invoke-virtual {v0}, Lcom/google/android/inputmethod/pinyin/PinyinIME;->a()Lcom/google/android/apps/inputmethod/libs/framework/keyboard/IKeyboardTheme;

    move-result-object v0

    .line 371
    if-eqz v0, :cond_0

    .line 372
    new-instance v1, Landroid/view/ContextThemeWrapper;

    const/4 v2, 0x0

    invoke-direct {v1, p0, v2}, Landroid/view/ContextThemeWrapper;-><init>(Landroid/content/Context;I)V

    .line 373
    invoke-virtual {v1}, Landroid/view/ContextThemeWrapper;->getTheme()Landroid/content/res/Resources$Theme;

    move-result-object v2

    invoke-virtual {p0}, Landroid/content/Context;->getTheme()Landroid/content/res/Resources$Theme;

    move-result-object p0

    invoke-virtual {v2, p0}, Landroid/content/res/Resources$Theme;->setTo(Landroid/content/res/Resources$Theme;)V

    .line 374
    invoke-interface {v0, v1}, Lcom/google/android/apps/inputmethod/libs/framework/keyboard/IKeyboardTheme;->applyToContext(Landroid/content/Context;)V

    .line 375
    return-object v1

    .line 378
    :cond_0
    return-object p0
.end method

.method public static toggle()Z
    .locals 1

    .line 117
    invoke-static {}, Lcom/google/android/inputmethod/pinyin/ClipboardPanelCompat;->isShowing()Z

    move-result v0

    if-eqz v0, :cond_0

    .line 118
    invoke-static {}, Lcom/google/android/inputmethod/pinyin/ClipboardPanelCompat;->hide()Z

    .line 119
    const/4 v0, 0x1

    return v0

    .line 121
    :cond_0
    invoke-static {}, Lcom/google/android/inputmethod/pinyin/ClipboardPanelCompat;->show()Z

    move-result v0

    return v0
.end method

.method private static vibrationDuration(Landroid/content/Context;Landroid/content/SharedPreferences;I)I
    .locals 1

    .line 631
    if-eqz p1, :cond_3

    const-string p0, "vibration_duration"

    invoke-interface {p1, p0}, Landroid/content/SharedPreferences;->contains(Ljava/lang/String;)Z

    move-result v0

    if-nez v0, :cond_0

    goto :goto_1

    .line 633
    :cond_0
    const/4 v0, 0x0

    :try_start_0
    invoke-interface {p1, p0, v0}, Landroid/content/SharedPreferences;->getString(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object p0

    .line 634
    if-nez p0, :cond_1

    return p2

    .line 635
    :cond_1
    invoke-virtual {p0}, Ljava/lang/String;->trim()Ljava/lang/String;

    move-result-object p0

    invoke-static {p0}, Ljava/lang/Integer;->parseInt(Ljava/lang/String;)I

    move-result p0
    :try_end_0
    .catch Ljava/lang/RuntimeException; {:try_start_0 .. :try_end_0} :catch_0

    .line 636
    if-nez p0, :cond_2

    const/4 p0, 0x0

    goto :goto_0

    :cond_2
    add-int/lit8 p0, p0, -0x1

    :goto_0
    return p0

    .line 637
    :catch_0
    move-exception p0

    .line 638
    return p2

    .line 631
    :cond_3
    :goto_1
    return p2
.end method

.method private static withAlpha(IF)I
    .locals 1

    .line 1325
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

    .line 1326
    shl-int/lit8 p1, p1, 0x18

    const v0, 0xffffff

    and-int/2addr p0, v0

    or-int/2addr p0, p1

    return p0
.end method
