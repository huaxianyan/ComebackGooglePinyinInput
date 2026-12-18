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

    .line 72
    new-instance v0, Ljava/util/HashSet;

    invoke-direct {v0}, Ljava/util/HashSet;-><init>()V

    sput-object v0, Lcom/google/android/inputmethod/pinyin/ClipboardPanelCompat;->selected:Ljava/util/Set;

    .line 73
    new-instance v0, Ljava/util/HashSet;

    invoke-direct {v0}, Ljava/util/HashSet;-><init>()V

    sput-object v0, Lcom/google/android/inputmethod/pinyin/ClipboardPanelCompat;->revealed:Ljava/util/Set;

    .line 76
    const v0, -0xe0e0e1

    sput v0, Lcom/google/android/inputmethod/pinyin/ClipboardPanelCompat;->surfaceColor:I

    return-void
.end method

.method private constructor <init>()V
    .locals 0

    .line 86
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 87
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

    .line 882
    invoke-interface {p2}, Ljava/util/List;->isEmpty()Z

    move-result v0

    if-eqz v0, :cond_0

    return-void

    .line 883
    :cond_0
    new-instance v0, Landroid/widget/TextView;

    invoke-direct {v0, p0}, Landroid/widget/TextView;-><init>(Landroid/content/Context;)V

    .line 884
    invoke-virtual {v0, p1}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    .line 885
    const/high16 p1, 0x41400000    # 12.0f

    const/4 v1, 0x2

    invoke-virtual {v0, v1, p1}, Landroid/widget/TextView;->setTextSize(IF)V

    .line 886
    const-string p1, "sans-serif-medium"

    const/4 v2, 0x0

    invoke-static {p1, v2}, Landroid/graphics/Typeface;->create(Ljava/lang/String;I)Landroid/graphics/Typeface;

    move-result-object p1

    invoke-virtual {v0, p1}, Landroid/widget/TextView;->setTypeface(Landroid/graphics/Typeface;)V

    .line 887
    const p1, 0x3ca3d70a    # 0.02f

    invoke-virtual {v0, p1}, Landroid/widget/TextView;->setLetterSpacing(F)V

    .line 888
    invoke-static {p0}, Lcom/google/android/inputmethod/pinyin/ClipboardPanelCompat;->secondaryColor(Landroid/content/Context;)I

    move-result p1

    invoke-virtual {v0, p1}, Landroid/widget/TextView;->setTextColor(I)V

    .line 889
    new-instance p1, Landroid/widget/LinearLayout$LayoutParams;

    const/4 v3, -0x1

    const/4 v4, -0x2

    invoke-direct {p1, v3, v4}, Landroid/widget/LinearLayout$LayoutParams;-><init>(II)V

    .line 891
    const/high16 v5, 0x41000000    # 8.0f

    if-eqz p3, :cond_1

    const/4 p3, 0x0

    goto :goto_0

    :cond_1
    invoke-static {p0, v5}, Lcom/google/android/inputmethod/pinyin/ClipboardPanelCompat;->dp(Landroid/content/Context;F)I

    move-result p3

    :goto_0
    iput p3, p1, Landroid/widget/LinearLayout$LayoutParams;->topMargin:I

    .line 892
    const/high16 p3, 0x40c00000    # 6.0f

    invoke-static {p0, p3}, Lcom/google/android/inputmethod/pinyin/ClipboardPanelCompat;->dp(Landroid/content/Context;F)I

    move-result p3

    iput p3, p1, Landroid/widget/LinearLayout$LayoutParams;->bottomMargin:I

    .line 893
    sget-object p3, Lcom/google/android/inputmethod/pinyin/ClipboardPanelCompat;->listContainer:Landroid/widget/LinearLayout;

    invoke-virtual {p3, v0, p1}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    .line 895
    invoke-static {p0, v5}, Lcom/google/android/inputmethod/pinyin/ClipboardPanelCompat;->dp(Landroid/content/Context;F)I

    move-result p1

    .line 896
    sget p3, Lcom/google/android/inputmethod/pinyin/ClipboardPanelCompat;->panelWidth:I

    const/high16 v0, 0x42000000    # 32.0f

    invoke-static {p0, v0}, Lcom/google/android/inputmethod/pinyin/ClipboardPanelCompat;->dp(Landroid/content/Context;F)I

    move-result v0

    sub-int/2addr p3, v0

    sub-int/2addr p3, p1

    div-int/2addr p3, v1

    .line 897
    const/4 v0, 0x0

    :goto_1
    invoke-interface {p2}, Ljava/util/List;->size()I

    move-result v1

    if-ge v0, v1, :cond_4

    .line 898
    new-instance v1, Landroid/widget/LinearLayout;

    invoke-direct {v1, p0}, Landroid/widget/LinearLayout;-><init>(Landroid/content/Context;)V

    .line 899
    invoke-virtual {v1, v2}, Landroid/widget/LinearLayout;->setOrientation(I)V

    .line 900
    invoke-interface {p2, v0}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object v5

    check-cast v5, Lcom/google/android/inputmethod/pinyin/ClipboardHistoryCompat$Entry;

    invoke-static {p0, v5}, Lcom/google/android/inputmethod/pinyin/ClipboardPanelCompat;->buildCard(Landroid/content/Context;Lcom/google/android/inputmethod/pinyin/ClipboardHistoryCompat$Entry;)Landroid/view/View;

    move-result-object v5

    .line 901
    new-instance v6, Landroid/widget/LinearLayout$LayoutParams;

    const/high16 v7, 0x3f800000    # 1.0f

    invoke-direct {v6, v2, v4, v7}, Landroid/widget/LinearLayout$LayoutParams;-><init>(IIF)V

    invoke-virtual {v1, v5, v6}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    .line 903
    nop

    .line 904
    add-int/lit8 v6, v0, 0x1

    invoke-interface {p2}, Ljava/util/List;->size()I

    move-result v8

    if-ge v6, v8, :cond_2

    .line 905
    invoke-interface {p2, v6}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object v6

    check-cast v6, Lcom/google/android/inputmethod/pinyin/ClipboardHistoryCompat$Entry;

    invoke-static {p0, v6}, Lcom/google/android/inputmethod/pinyin/ClipboardPanelCompat;->buildCard(Landroid/content/Context;Lcom/google/android/inputmethod/pinyin/ClipboardHistoryCompat$Entry;)Landroid/view/View;

    move-result-object v6

    goto :goto_2

    .line 904
    :cond_2
    const/4 v6, 0x0

    .line 907
    :goto_2
    new-instance v8, Landroid/view/View;

    invoke-direct {v8, p0}, Landroid/view/View;-><init>(Landroid/content/Context;)V

    .line 908
    new-instance v9, Landroid/widget/LinearLayout$LayoutParams;

    invoke-direct {v9, p1, v3}, Landroid/widget/LinearLayout$LayoutParams;-><init>(II)V

    invoke-virtual {v1, v8, v9}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    .line 910
    if-eqz v6, :cond_3

    .line 911
    new-instance v8, Landroid/widget/LinearLayout$LayoutParams;

    invoke-direct {v8, v2, v4, v7}, Landroid/widget/LinearLayout$LayoutParams;-><init>(IIF)V

    invoke-virtual {v1, v6, v8}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    .line 913
    invoke-static {v5, v6, p3}, Lcom/google/android/inputmethod/pinyin/ClipboardPanelCompat;->equalizeRow(Landroid/view/View;Landroid/view/View;I)V

    goto :goto_3

    .line 915
    :cond_3
    new-instance v5, Landroid/view/View;

    invoke-direct {v5, p0}, Landroid/view/View;-><init>(Landroid/content/Context;)V

    new-instance v6, Landroid/widget/LinearLayout$LayoutParams;

    invoke-direct {v6, v2, v2, v7}, Landroid/widget/LinearLayout$LayoutParams;-><init>(IIF)V

    invoke-virtual {v1, v5, v6}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    .line 917
    :goto_3
    new-instance v5, Landroid/widget/LinearLayout$LayoutParams;

    invoke-direct {v5, v3, v4}, Landroid/widget/LinearLayout$LayoutParams;-><init>(II)V

    .line 919
    iput p1, v5, Landroid/widget/LinearLayout$LayoutParams;->bottomMargin:I

    .line 920
    sget-object v6, Lcom/google/android/inputmethod/pinyin/ClipboardPanelCompat;->listContainer:Landroid/widget/LinearLayout;

    invoke-virtual {v6, v1, v5}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    .line 897
    add-int/lit8 v0, v0, 0x2

    goto :goto_1

    .line 922
    :cond_4
    return-void
.end method

.method private static alignHeaderTrailing(Landroid/view/View;Landroid/view/View;)V
    .locals 2

    .line 709
    sget-object v0, Lcom/google/android/inputmethod/pinyin/ClipboardPanelCompat;->header:Landroid/widget/FrameLayout;

    .line 710
    if-nez v0, :cond_0

    return-void

    .line 711
    :cond_0
    new-instance v1, Lcom/google/android/inputmethod/pinyin/ClipboardPanelCompat$10;

    invoke-direct {v1, v0, p0, p1}, Lcom/google/android/inputmethod/pinyin/ClipboardPanelCompat$10;-><init>(Landroid/widget/FrameLayout;Landroid/view/View;Landroid/view/View;)V

    invoke-virtual {v0, v1}, Landroid/widget/FrameLayout;->post(Ljava/lang/Runnable;)Z

    .line 741
    return-void
.end method

.method private static applyContentBounds()V
    .locals 10

    .line 308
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

    .line 309
    :cond_0
    sget-object v0, Lcom/google/android/inputmethod/pinyin/ClipboardPanelCompat;->host:Landroid/view/View;

    invoke-static {v0}, Lcom/google/android/inputmethod/pinyin/ClipboardPanelCompat;->findKeyboardHolder(Landroid/view/View;)Landroid/view/View;

    move-result-object v0

    .line 310
    const/4 v1, 0x1

    const/4 v2, 0x0

    if-eqz v0, :cond_1

    invoke-virtual {v0}, Landroid/view/View;->getVisibility()I

    move-result v3

    if-nez v3, :cond_1

    .line 311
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

    .line 312
    :goto_0
    if-eqz v3, :cond_2

    invoke-virtual {v0}, Landroid/view/View;->getLeft()I

    move-result v4

    goto :goto_1

    :cond_2
    const/4 v4, 0x0

    .line 313
    :goto_1
    if-eqz v3, :cond_3

    invoke-virtual {v0}, Landroid/view/View;->getTop()I

    move-result v5

    goto :goto_2

    :cond_3
    const/4 v5, 0x0

    .line 314
    :goto_2
    const/4 v6, -0x1

    if-eqz v3, :cond_4

    invoke-virtual {v0}, Landroid/view/View;->getWidth()I

    move-result v7

    goto :goto_3

    :cond_4
    const/4 v7, -0x1

    .line 315
    :goto_3
    if-eqz v3, :cond_5

    invoke-virtual {v0}, Landroid/view/View;->getHeight()I

    move-result v6

    .line 316
    :cond_5
    sget-object v8, Lcom/google/android/inputmethod/pinyin/ClipboardPanelCompat;->panel:Landroid/view/View;

    invoke-virtual {v8}, Landroid/view/View;->getLayoutParams()Landroid/view/ViewGroup$LayoutParams;

    move-result-object v8

    instance-of v8, v8, Landroid/widget/FrameLayout$LayoutParams;

    if-nez v8, :cond_6

    return-void

    .line 317
    :cond_6
    sget-object v8, Lcom/google/android/inputmethod/pinyin/ClipboardPanelCompat;->panel:Landroid/view/View;

    invoke-virtual {v8}, Landroid/view/View;->getLayoutParams()Landroid/view/ViewGroup$LayoutParams;

    move-result-object v8

    check-cast v8, Landroid/widget/FrameLayout$LayoutParams;

    .line 318
    if-eqz v3, :cond_7

    goto :goto_4

    :cond_7
    sget-object v0, Lcom/google/android/inputmethod/pinyin/ClipboardPanelCompat;->host:Landroid/view/View;

    :goto_4
    invoke-virtual {v0}, Landroid/view/View;->getWidth()I

    move-result v0

    .line 319
    if-lez v0, :cond_8

    sget v3, Lcom/google/android/inputmethod/pinyin/ClipboardPanelCompat;->panelWidth:I

    if-eq v0, v3, :cond_8

    const/4 v3, 0x1

    goto :goto_5

    :cond_8
    const/4 v3, 0x0

    .line 320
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

    .line 322
    :cond_a
    :goto_6
    if-nez v1, :cond_b

    if-nez v3, :cond_b

    return-void

    .line 323
    :cond_b
    if-eqz v1, :cond_c

    .line 324
    new-instance v1, Landroid/widget/FrameLayout$LayoutParams;

    invoke-direct {v1, v7, v6}, Landroid/widget/FrameLayout$LayoutParams;-><init>(II)V

    .line 325
    iput v4, v1, Landroid/widget/FrameLayout$LayoutParams;->leftMargin:I

    .line 326
    iput v5, v1, Landroid/widget/FrameLayout$LayoutParams;->topMargin:I

    .line 327
    sget-object v2, Lcom/google/android/inputmethod/pinyin/ClipboardPanelCompat;->panel:Landroid/view/View;

    invoke-virtual {v2, v1}, Landroid/view/View;->setLayoutParams(Landroid/view/ViewGroup$LayoutParams;)V

    .line 329
    :cond_c
    if-eqz v3, :cond_d

    .line 330
    sput v0, Lcom/google/android/inputmethod/pinyin/ClipboardPanelCompat;->panelWidth:I

    .line 331
    sget-object v0, Lcom/google/android/inputmethod/pinyin/ClipboardPanelCompat;->panel:Landroid/view/View;

    invoke-virtual {v0}, Landroid/view/View;->getContext()Landroid/content/Context;

    move-result-object v0

    invoke-static {v0}, Lcom/google/android/inputmethod/pinyin/ClipboardPanelCompat;->refresh(Landroid/content/Context;)V

    .line 333
    :cond_d
    return-void

    .line 308
    :cond_e
    :goto_7
    return-void
.end method

.method public static bind(Landroid/content/Context;)V
    .locals 2

    .line 91
    instance-of v0, p0, Landroid/inputmethodservice/InputMethodService;

    if-eqz v0, :cond_0

    .line 92
    new-instance v0, Ljava/lang/ref/WeakReference;

    move-object v1, p0

    check-cast v1, Landroid/inputmethodservice/InputMethodService;

    invoke-direct {v0, v1}, Ljava/lang/ref/WeakReference;-><init>(Ljava/lang/Object;)V

    sput-object v0, Lcom/google/android/inputmethod/pinyin/ClipboardPanelCompat;->serviceRef:Ljava/lang/ref/WeakReference;

    .line 94
    :cond_0
    invoke-static {p0}, Lcom/google/android/inputmethod/pinyin/ClipboardPanelCompat;->installDebugTrigger(Landroid/content/Context;)V

    .line 95
    return-void
.end method

.method private static bindClick(Landroid/view/View;Landroid/view/View$OnClickListener;)V
    .locals 2

    .line 536
    const/4 v0, 0x0

    invoke-virtual {p0, v0}, Landroid/view/View;->setSoundEffectsEnabled(Z)V

    .line 537
    invoke-virtual {p0, v0}, Landroid/view/View;->setHapticFeedbackEnabled(Z)V

    .line 538
    new-instance v0, Lcom/google/android/inputmethod/pinyin/ClipboardPanelCompat$FeedbackClickListener;

    const/4 v1, 0x0

    invoke-direct {v0, p1, v1}, Lcom/google/android/inputmethod/pinyin/ClipboardPanelCompat$FeedbackClickListener;-><init>(Landroid/view/View$OnClickListener;Lcom/google/android/inputmethod/pinyin/ClipboardPanelCompat$1;)V

    invoke-virtual {p0, v0}, Landroid/view/View;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    .line 539
    return-void
.end method

.method private static bindLongClick(Landroid/view/View;Landroid/view/View$OnLongClickListener;)V
    .locals 2

    .line 542
    const/4 v0, 0x0

    invoke-virtual {p0, v0}, Landroid/view/View;->setSoundEffectsEnabled(Z)V

    .line 543
    invoke-virtual {p0, v0}, Landroid/view/View;->setHapticFeedbackEnabled(Z)V

    .line 544
    new-instance v0, Lcom/google/android/inputmethod/pinyin/ClipboardPanelCompat$FeedbackLongClickListener;

    const/4 v1, 0x0

    invoke-direct {v0, p1, v1}, Lcom/google/android/inputmethod/pinyin/ClipboardPanelCompat$FeedbackLongClickListener;-><init>(Landroid/view/View$OnLongClickListener;Lcom/google/android/inputmethod/pinyin/ClipboardPanelCompat$1;)V

    invoke-virtual {p0, v0}, Landroid/view/View;->setOnLongClickListener(Landroid/view/View$OnLongClickListener;)V

    .line 545
    return-void
.end method

.method private static blend(IIF)I
    .locals 4

    .line 1328
    const/high16 v0, 0x3f800000    # 1.0f

    sub-float/2addr v0, p2

    .line 1329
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

    .line 1330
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

    .line 1331
    and-int/lit16 p0, p0, 0xff

    int-to-float p0, p0

    mul-float p0, p0, v0

    and-int/lit16 p1, p1, 0xff

    int-to-float p1, p1

    mul-float p1, p1, p2

    add-float/2addr p0, p1

    invoke-static {p0}, Ljava/lang/Math;->round(F)I

    move-result p0

    .line 1332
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

    .line 940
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

    .line 941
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

    .line 942
    :goto_2
    new-instance v4, Landroid/widget/FrameLayout;

    invoke-direct {v4, p0}, Landroid/widget/FrameLayout;-><init>(Landroid/content/Context;)V

    .line 943
    new-instance v5, Landroid/graphics/drawable/GradientDrawable;

    invoke-direct {v5}, Landroid/graphics/drawable/GradientDrawable;-><init>()V

    .line 944
    const/high16 v6, 0x41400000    # 12.0f

    invoke-static {p0, v6}, Lcom/google/android/inputmethod/pinyin/ClipboardPanelCompat;->dp(Landroid/content/Context;F)I

    move-result v7

    int-to-float v7, v7

    invoke-virtual {v5, v7}, Landroid/graphics/drawable/GradientDrawable;->setCornerRadius(F)V

    .line 945
    if-eqz v3, :cond_3

    invoke-static {p0}, Lcom/google/android/inputmethod/pinyin/ClipboardPanelCompat;->cardSelectedColor(Landroid/content/Context;)I

    move-result v7

    goto :goto_3

    :cond_3
    invoke-static {p0}, Lcom/google/android/inputmethod/pinyin/ClipboardPanelCompat;->cardColor(Landroid/content/Context;)I

    move-result v7

    :goto_3
    invoke-virtual {v5, v7}, Landroid/graphics/drawable/GradientDrawable;->setColor(I)V

    .line 946
    if-eqz v3, :cond_4

    const/high16 v3, 0x40000000    # 2.0f

    invoke-static {p0, v3}, Lcom/google/android/inputmethod/pinyin/ClipboardPanelCompat;->dp(Landroid/content/Context;F)I

    move-result v3

    invoke-static {p0}, Lcom/google/android/inputmethod/pinyin/ClipboardPanelCompat;->textColor(Landroid/content/Context;)I

    move-result v7

    invoke-virtual {v5, v3, v7}, Landroid/graphics/drawable/GradientDrawable;->setStroke(II)V

    .line 947
    :cond_4
    new-instance v3, Landroid/graphics/drawable/GradientDrawable;

    invoke-direct {v3}, Landroid/graphics/drawable/GradientDrawable;-><init>()V

    .line 948
    invoke-static {p0, v6}, Lcom/google/android/inputmethod/pinyin/ClipboardPanelCompat;->dp(Landroid/content/Context;F)I

    move-result v7

    int-to-float v7, v7

    invoke-virtual {v3, v7}, Landroid/graphics/drawable/GradientDrawable;->setCornerRadius(F)V

    .line 949
    const/4 v7, -0x1

    invoke-virtual {v3, v7}, Landroid/graphics/drawable/GradientDrawable;->setColor(I)V

    .line 950
    new-instance v8, Landroid/graphics/drawable/RippleDrawable;

    .line 951
    invoke-static {p0}, Lcom/google/android/inputmethod/pinyin/ClipboardPanelCompat;->textColor(Landroid/content/Context;)I

    move-result v9

    const v10, 0x3df5c28f    # 0.12f

    invoke-static {v9, v10}, Lcom/google/android/inputmethod/pinyin/ClipboardPanelCompat;->withAlpha(IF)I

    move-result v9

    invoke-static {v9}, Landroid/content/res/ColorStateList;->valueOf(I)Landroid/content/res/ColorStateList;

    move-result-object v9

    invoke-direct {v8, v9, v5, v3}, Landroid/graphics/drawable/RippleDrawable;-><init>(Landroid/content/res/ColorStateList;Landroid/graphics/drawable/Drawable;Landroid/graphics/drawable/Drawable;)V

    .line 950
    invoke-virtual {v4, v8}, Landroid/widget/FrameLayout;->setBackground(Landroid/graphics/drawable/Drawable;)V

    .line 953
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

    .line 954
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

    .line 955
    :goto_6
    if-eqz v3, :cond_8

    sget-boolean v8, Lcom/google/android/inputmethod/pinyin/ClipboardPanelCompat;->deleteMode:Z

    if-nez v8, :cond_8

    const/4 v8, 0x1

    goto :goto_7

    :cond_8
    const/4 v8, 0x0

    .line 956
    :goto_7
    new-instance v9, Landroid/widget/TextView;

    invoke-direct {v9, p0}, Landroid/widget/TextView;-><init>(Landroid/content/Context;)V

    .line 957
    if-eqz v3, :cond_9

    if-nez v5, :cond_9

    .line 958
    iget-object v10, p1, Lcom/google/android/inputmethod/pinyin/ClipboardHistoryCompat$Entry;->text:Ljava/lang/String;

    invoke-static {v10}, Lcom/google/android/inputmethod/pinyin/SensitiveClipboardCompat;->mask(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v10

    goto :goto_8

    :cond_9
    iget-object v10, p1, Lcom/google/android/inputmethod/pinyin/ClipboardHistoryCompat$Entry;->text:Ljava/lang/String;

    .line 957
    :goto_8
    invoke-virtual {v9, v10}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    .line 959
    const/4 v10, 0x2

    invoke-virtual {v9, v10}, Landroid/widget/TextView;->setMaxLines(I)V

    .line 960
    sget-object v11, Landroid/text/TextUtils$TruncateAt;->END:Landroid/text/TextUtils$TruncateAt;

    invoke-virtual {v9, v11}, Landroid/widget/TextView;->setEllipsize(Landroid/text/TextUtils$TruncateAt;)V

    .line 961
    const/high16 v11, 0x41600000    # 14.0f

    invoke-virtual {v9, v10, v11}, Landroid/widget/TextView;->setTextSize(IF)V

    .line 962
    invoke-static {p0}, Lcom/google/android/inputmethod/pinyin/ClipboardPanelCompat;->textColor(Landroid/content/Context;)I

    move-result v10

    invoke-virtual {v9, v10}, Landroid/widget/TextView;->setTextColor(I)V

    .line 963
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

    .line 964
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

    .line 965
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

    .line 966
    const/high16 v8, 0x42500000    # 52.0f

    invoke-static {p0, v8}, Lcom/google/android/inputmethod/pinyin/ClipboardPanelCompat;->dp(Landroid/content/Context;F)I

    move-result v8

    invoke-virtual {v9, v8}, Landroid/widget/TextView;->setMinHeight(I)V

    .line 967
    const/16 v8, 0x10

    invoke-virtual {v9, v8}, Landroid/widget/TextView;->setGravity(I)V

    .line 968
    new-instance v10, Landroid/widget/FrameLayout$LayoutParams;

    const/4 v12, -0x2

    invoke-direct {v10, v7, v12}, Landroid/widget/FrameLayout$LayoutParams;-><init>(II)V

    invoke-virtual {v4, v9, v10}, Landroid/widget/FrameLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    .line 970
    if-eqz v3, :cond_e

    if-nez v5, :cond_e

    .line 971
    const-string v7, "clipboard_panel_sensitive_content_desc"

    invoke-static {p0, v7}, Lcom/google/android/inputmethod/pinyin/ClipboardPanelCompat;->text(Landroid/content/Context;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v7

    invoke-virtual {v4, v7}, Landroid/widget/FrameLayout;->setContentDescription(Ljava/lang/CharSequence;)V

    .line 974
    :cond_e
    sget-boolean v7, Lcom/google/android/inputmethod/pinyin/ClipboardPanelCompat;->deleteMode:Z

    const v9, 0x800035

    const/high16 v10, 0x41000000    # 8.0f

    if-eqz v7, :cond_11

    .line 975
    new-instance v3, Landroid/widget/FrameLayout;

    invoke-direct {v3, p0}, Landroid/widget/FrameLayout;-><init>(Landroid/content/Context;)V

    .line 976
    new-instance v5, Landroid/graphics/drawable/GradientDrawable;

    invoke-direct {v5}, Landroid/graphics/drawable/GradientDrawable;-><init>()V

    .line 977
    invoke-virtual {v5, v1}, Landroid/graphics/drawable/GradientDrawable;->setShape(I)V

    .line 978
    if-eqz v0, :cond_f

    .line 979
    invoke-static {p0}, Lcom/google/android/inputmethod/pinyin/ClipboardPanelCompat;->textColor(Landroid/content/Context;)I

    move-result v1

    invoke-virtual {v5, v1}, Landroid/graphics/drawable/GradientDrawable;->setColor(I)V

    goto :goto_b

    .line 981
    :cond_f
    invoke-virtual {v5, v2}, Landroid/graphics/drawable/GradientDrawable;->setColor(I)V

    .line 982
    const/high16 v1, 0x3fc00000    # 1.5f

    invoke-static {p0, v1}, Lcom/google/android/inputmethod/pinyin/ClipboardPanelCompat;->dp(Landroid/content/Context;F)I

    move-result v1

    invoke-static {p0}, Lcom/google/android/inputmethod/pinyin/ClipboardPanelCompat;->secondaryColor(Landroid/content/Context;)I

    move-result v2

    invoke-virtual {v5, v1, v2}, Landroid/graphics/drawable/GradientDrawable;->setStroke(II)V

    .line 984
    :goto_b
    invoke-virtual {v3, v5}, Landroid/widget/FrameLayout;->setBackground(Landroid/graphics/drawable/Drawable;)V

    .line 985
    if-eqz v0, :cond_10

    .line 986
    const-string v0, "ic_clipboard_panel_check"

    sget v1, Lcom/google/android/inputmethod/pinyin/ClipboardPanelCompat;->surfaceColor:I

    invoke-static {p0, v0, v1}, Lcom/google/android/inputmethod/pinyin/ClipboardPanelCompat;->iconView(Landroid/content/Context;Ljava/lang/String;I)Landroid/widget/ImageView;

    move-result-object v0

    .line 987
    new-instance v1, Landroid/widget/FrameLayout$LayoutParams;

    .line 988
    invoke-static {p0, v6}, Lcom/google/android/inputmethod/pinyin/ClipboardPanelCompat;->dp(Landroid/content/Context;F)I

    move-result v2

    invoke-static {p0, v6}, Lcom/google/android/inputmethod/pinyin/ClipboardPanelCompat;->dp(Landroid/content/Context;F)I

    move-result v5

    const/16 v6, 0x11

    invoke-direct {v1, v2, v5, v6}, Landroid/widget/FrameLayout$LayoutParams;-><init>(III)V

    .line 989
    invoke-virtual {v3, v0, v1}, Landroid/widget/FrameLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    .line 991
    :cond_10
    new-instance v0, Landroid/widget/FrameLayout$LayoutParams;

    .line 992
    const/high16 v1, 0x41900000    # 18.0f

    invoke-static {p0, v1}, Lcom/google/android/inputmethod/pinyin/ClipboardPanelCompat;->dp(Landroid/content/Context;F)I

    move-result v2

    invoke-static {p0, v1}, Lcom/google/android/inputmethod/pinyin/ClipboardPanelCompat;->dp(Landroid/content/Context;F)I

    move-result v1

    invoke-direct {v0, v2, v1, v9}, Landroid/widget/FrameLayout$LayoutParams;-><init>(III)V

    .line 993
    invoke-static {p0, v10}, Lcom/google/android/inputmethod/pinyin/ClipboardPanelCompat;->dp(Landroid/content/Context;F)I

    move-result v1

    iput v1, v0, Landroid/widget/FrameLayout$LayoutParams;->topMargin:I

    .line 994
    invoke-static {p0, v10}, Lcom/google/android/inputmethod/pinyin/ClipboardPanelCompat;->dp(Landroid/content/Context;F)I

    move-result p0

    iput p0, v0, Landroid/widget/FrameLayout$LayoutParams;->rightMargin:I

    .line 995
    invoke-virtual {v4, v3, v0}, Landroid/widget/FrameLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    .line 996
    goto/16 :goto_f

    :cond_11
    const-string v0, "ic_clipboard_panel_pin"

    const/high16 v1, 0x41800000    # 16.0f

    if-eqz v3, :cond_15

    .line 997
    new-instance v3, Landroid/widget/LinearLayout;

    invoke-direct {v3, p0}, Landroid/widget/LinearLayout;-><init>(Landroid/content/Context;)V

    .line 998
    invoke-virtual {v3, v2}, Landroid/widget/LinearLayout;->setOrientation(I)V

    .line 999
    invoke-virtual {v3, v8}, Landroid/widget/LinearLayout;->setGravity(I)V

    .line 1000
    iget-boolean v2, p1, Lcom/google/android/inputmethod/pinyin/ClipboardHistoryCompat$Entry;->pinned:Z

    const/high16 v6, 0x40800000    # 4.0f

    if-eqz v2, :cond_12

    .line 1001
    invoke-static {p0}, Lcom/google/android/inputmethod/pinyin/ClipboardPanelCompat;->secondaryColor(Landroid/content/Context;)I

    move-result v2

    invoke-static {p0, v0, v2}, Lcom/google/android/inputmethod/pinyin/ClipboardPanelCompat;->iconView(Landroid/content/Context;Ljava/lang/String;I)Landroid/widget/ImageView;

    move-result-object v0

    .line 1002
    new-instance v2, Landroid/widget/LinearLayout$LayoutParams;

    .line 1003
    invoke-static {p0, v1}, Lcom/google/android/inputmethod/pinyin/ClipboardPanelCompat;->dp(Landroid/content/Context;F)I

    move-result v7

    invoke-static {p0, v1}, Lcom/google/android/inputmethod/pinyin/ClipboardPanelCompat;->dp(Landroid/content/Context;F)I

    move-result v1

    invoke-direct {v2, v7, v1}, Landroid/widget/LinearLayout$LayoutParams;-><init>(II)V

    .line 1004
    invoke-static {p0, v6}, Lcom/google/android/inputmethod/pinyin/ClipboardPanelCompat;->dp(Landroid/content/Context;F)I

    move-result v1

    invoke-virtual {v2, v1}, Landroid/widget/LinearLayout$LayoutParams;->setMarginEnd(I)V

    .line 1005
    invoke-virtual {v3, v0, v2}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    .line 1007
    :cond_12
    nop

    .line 1008
    if-eqz v5, :cond_13

    const-string v0, "ic_clipboard_panel_eye_off"

    goto :goto_c

    :cond_13
    const-string v0, "ic_clipboard_panel_eye"

    .line 1009
    :goto_c
    invoke-static {p0}, Lcom/google/android/inputmethod/pinyin/ClipboardPanelCompat;->secondaryColor(Landroid/content/Context;)I

    move-result v1

    .line 1007
    const/16 v2, 0x8

    invoke-static {p0, v0, v1, v11, v2}, Lcom/google/android/inputmethod/pinyin/ClipboardPanelCompat;->iconButton(Landroid/content/Context;Ljava/lang/String;III)Landroid/widget/ImageButton;

    move-result-object v0

    .line 1010
    if-eqz v5, :cond_14

    .line 1011
    const-string v1, "clipboard_panel_hide_revealed"

    goto :goto_d

    :cond_14
    const-string v1, "clipboard_panel_show_revealed"

    .line 1010
    :goto_d
    invoke-static {p0, v1}, Lcom/google/android/inputmethod/pinyin/ClipboardPanelCompat;->text(Landroid/content/Context;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v0, v1}, Landroid/widget/ImageButton;->setContentDescription(Ljava/lang/CharSequence;)V

    .line 1012
    new-instance v1, Lcom/google/android/inputmethod/pinyin/ClipboardPanelCompat$14;

    invoke-direct {v1, p1}, Lcom/google/android/inputmethod/pinyin/ClipboardPanelCompat$14;-><init>(Lcom/google/android/inputmethod/pinyin/ClipboardHistoryCompat$Entry;)V

    invoke-static {v0, v1}, Lcom/google/android/inputmethod/pinyin/ClipboardPanelCompat;->bindClick(Landroid/view/View;Landroid/view/View$OnClickListener;)V

    .line 1018
    new-instance v1, Landroid/widget/LinearLayout$LayoutParams;

    const/high16 v2, 0x42100000    # 36.0f

    invoke-static {p0, v2}, Lcom/google/android/inputmethod/pinyin/ClipboardPanelCompat;->dp(Landroid/content/Context;F)I

    move-result v5

    invoke-static {p0, v2}, Lcom/google/android/inputmethod/pinyin/ClipboardPanelCompat;->dp(Landroid/content/Context;F)I

    move-result v2

    invoke-direct {v1, v5, v2}, Landroid/widget/LinearLayout$LayoutParams;-><init>(II)V

    invoke-virtual {v3, v0, v1}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    .line 1019
    new-instance v0, Landroid/widget/FrameLayout$LayoutParams;

    const v1, 0x800015

    invoke-direct {v0, v12, v12, v1}, Landroid/widget/FrameLayout$LayoutParams;-><init>(III)V

    .line 1022
    invoke-static {p0, v6}, Lcom/google/android/inputmethod/pinyin/ClipboardPanelCompat;->dp(Landroid/content/Context;F)I

    move-result p0

    iput p0, v0, Landroid/widget/FrameLayout$LayoutParams;->rightMargin:I

    .line 1023
    invoke-virtual {v4, v3, v0}, Landroid/widget/FrameLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    goto :goto_e

    .line 1024
    :cond_15
    iget-boolean v2, p1, Lcom/google/android/inputmethod/pinyin/ClipboardHistoryCompat$Entry;->pinned:Z

    if-eqz v2, :cond_16

    .line 1025
    invoke-static {p0}, Lcom/google/android/inputmethod/pinyin/ClipboardPanelCompat;->secondaryColor(Landroid/content/Context;)I

    move-result v2

    invoke-static {p0, v0, v2}, Lcom/google/android/inputmethod/pinyin/ClipboardPanelCompat;->iconView(Landroid/content/Context;Ljava/lang/String;I)Landroid/widget/ImageView;

    move-result-object v0

    .line 1026
    new-instance v2, Landroid/widget/FrameLayout$LayoutParams;

    .line 1027
    invoke-static {p0, v1}, Lcom/google/android/inputmethod/pinyin/ClipboardPanelCompat;->dp(Landroid/content/Context;F)I

    move-result v3

    invoke-static {p0, v1}, Lcom/google/android/inputmethod/pinyin/ClipboardPanelCompat;->dp(Landroid/content/Context;F)I

    move-result v1

    invoke-direct {v2, v3, v1, v9}, Landroid/widget/FrameLayout$LayoutParams;-><init>(III)V

    .line 1028
    invoke-static {p0, v10}, Lcom/google/android/inputmethod/pinyin/ClipboardPanelCompat;->dp(Landroid/content/Context;F)I

    move-result v1

    iput v1, v2, Landroid/widget/FrameLayout$LayoutParams;->topMargin:I

    .line 1029
    invoke-static {p0, v10}, Lcom/google/android/inputmethod/pinyin/ClipboardPanelCompat;->dp(Landroid/content/Context;F)I

    move-result p0

    iput p0, v2, Landroid/widget/FrameLayout$LayoutParams;->rightMargin:I

    .line 1030
    invoke-virtual {v4, v0, v2}, Landroid/widget/FrameLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    goto :goto_f

    .line 1024
    :cond_16
    :goto_e
    nop

    .line 1033
    :goto_f
    new-instance p0, Lcom/google/android/inputmethod/pinyin/ClipboardPanelCompat$15;

    invoke-direct {p0, p1}, Lcom/google/android/inputmethod/pinyin/ClipboardPanelCompat$15;-><init>(Lcom/google/android/inputmethod/pinyin/ClipboardHistoryCompat$Entry;)V

    invoke-static {v4, p0}, Lcom/google/android/inputmethod/pinyin/ClipboardPanelCompat;->bindClick(Landroid/view/View;Landroid/view/View$OnClickListener;)V

    .line 1048
    sget-boolean p0, Lcom/google/android/inputmethod/pinyin/ClipboardPanelCompat;->deleteMode:Z

    if-nez p0, :cond_17

    .line 1049
    new-instance p0, Lcom/google/android/inputmethod/pinyin/ClipboardPanelCompat$16;

    invoke-direct {p0, p1}, Lcom/google/android/inputmethod/pinyin/ClipboardPanelCompat$16;-><init>(Lcom/google/android/inputmethod/pinyin/ClipboardHistoryCompat$Entry;)V

    invoke-static {v4, p0}, Lcom/google/android/inputmethod/pinyin/ClipboardPanelCompat;->bindLongClick(Landroid/view/View;Landroid/view/View$OnLongClickListener;)V

    .line 1057
    :cond_17
    iget-wide v0, p1, Lcom/google/android/inputmethod/pinyin/ClipboardHistoryCompat$Entry;->id:J

    sget-wide v2, Lcom/google/android/inputmethod/pinyin/ClipboardPanelCompat;->menuEntryId:J

    cmp-long p0, v0, v2

    if-nez p0, :cond_18

    sget-boolean p0, Lcom/google/android/inputmethod/pinyin/ClipboardPanelCompat;->deleteMode:Z

    if-nez p0, :cond_18

    .line 1058
    sput-object v4, Lcom/google/android/inputmethod/pinyin/ClipboardPanelCompat;->pendingMenuAnchor:Landroid/view/View;

    .line 1059
    sput-object p1, Lcom/google/android/inputmethod/pinyin/ClipboardPanelCompat;->pendingMenuEntry:Lcom/google/android/inputmethod/pinyin/ClipboardHistoryCompat$Entry;

    .line 1061
    :cond_18
    return-object v4
.end method

.method private static buildEmpty(Landroid/content/Context;)Landroid/view/View;
    .locals 7

    .line 1213
    new-instance v0, Landroid/widget/LinearLayout;

    invoke-direct {v0, p0}, Landroid/widget/LinearLayout;-><init>(Landroid/content/Context;)V

    .line 1214
    const/4 v1, 0x1

    invoke-virtual {v0, v1}, Landroid/widget/LinearLayout;->setOrientation(I)V

    .line 1215
    const/16 v2, 0x11

    invoke-virtual {v0, v2}, Landroid/widget/LinearLayout;->setGravity(I)V

    .line 1217
    new-instance v3, Landroid/widget/FrameLayout;

    invoke-direct {v3, p0}, Landroid/widget/FrameLayout;-><init>(Landroid/content/Context;)V

    .line 1218
    new-instance v4, Landroid/graphics/drawable/GradientDrawable;

    invoke-direct {v4}, Landroid/graphics/drawable/GradientDrawable;-><init>()V

    .line 1219
    invoke-virtual {v4, v1}, Landroid/graphics/drawable/GradientDrawable;->setShape(I)V

    .line 1220
    invoke-static {p0}, Lcom/google/android/inputmethod/pinyin/ClipboardPanelCompat;->cardColor(Landroid/content/Context;)I

    move-result v1

    invoke-virtual {v4, v1}, Landroid/graphics/drawable/GradientDrawable;->setColor(I)V

    .line 1221
    invoke-virtual {v3, v4}, Landroid/widget/FrameLayout;->setBackground(Landroid/graphics/drawable/Drawable;)V

    .line 1222
    const-string v1, "ic_access_point_clipboard"

    invoke-static {p0}, Lcom/google/android/inputmethod/pinyin/ClipboardPanelCompat;->secondaryColor(Landroid/content/Context;)I

    move-result v4

    invoke-static {p0, v1, v4}, Lcom/google/android/inputmethod/pinyin/ClipboardPanelCompat;->iconView(Landroid/content/Context;Ljava/lang/String;I)Landroid/widget/ImageView;

    move-result-object v1

    .line 1223
    new-instance v4, Landroid/widget/FrameLayout$LayoutParams;

    .line 1224
    const/high16 v5, 0x41d00000    # 26.0f

    invoke-static {p0, v5}, Lcom/google/android/inputmethod/pinyin/ClipboardPanelCompat;->dp(Landroid/content/Context;F)I

    move-result v6

    invoke-static {p0, v5}, Lcom/google/android/inputmethod/pinyin/ClipboardPanelCompat;->dp(Landroid/content/Context;F)I

    move-result v5

    invoke-direct {v4, v6, v5, v2}, Landroid/widget/FrameLayout$LayoutParams;-><init>(III)V

    .line 1223
    invoke-virtual {v3, v1, v4}, Landroid/widget/FrameLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    .line 1225
    new-instance v1, Landroid/widget/LinearLayout$LayoutParams;

    const/high16 v2, 0x42600000    # 56.0f

    invoke-static {p0, v2}, Lcom/google/android/inputmethod/pinyin/ClipboardPanelCompat;->dp(Landroid/content/Context;F)I

    move-result v4

    invoke-static {p0, v2}, Lcom/google/android/inputmethod/pinyin/ClipboardPanelCompat;->dp(Landroid/content/Context;F)I

    move-result v2

    invoke-direct {v1, v4, v2}, Landroid/widget/LinearLayout$LayoutParams;-><init>(II)V

    invoke-virtual {v0, v3, v1}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    .line 1227
    new-instance v1, Landroid/widget/TextView;

    invoke-direct {v1, p0}, Landroid/widget/TextView;-><init>(Landroid/content/Context;)V

    .line 1228
    const-string v2, "clipboard_panel_empty_hint"

    invoke-static {p0, v2}, Lcom/google/android/inputmethod/pinyin/ClipboardPanelCompat;->text(Landroid/content/Context;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v2

    invoke-virtual {v1, v2}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    .line 1229
    const/4 v2, 0x2

    const/high16 v3, 0x41500000    # 13.0f

    invoke-virtual {v1, v2, v3}, Landroid/widget/TextView;->setTextSize(IF)V

    .line 1230
    invoke-static {p0}, Lcom/google/android/inputmethod/pinyin/ClipboardPanelCompat;->secondaryColor(Landroid/content/Context;)I

    move-result v2

    invoke-virtual {v1, v2}, Landroid/widget/TextView;->setTextColor(I)V

    .line 1231
    new-instance v2, Landroid/widget/LinearLayout$LayoutParams;

    const/4 v3, -0x2

    invoke-direct {v2, v3, v3}, Landroid/widget/LinearLayout$LayoutParams;-><init>(II)V

    .line 1233
    const/high16 v3, 0x41400000    # 12.0f

    invoke-static {p0, v3}, Lcom/google/android/inputmethod/pinyin/ClipboardPanelCompat;->dp(Landroid/content/Context;F)I

    move-result p0

    iput p0, v2, Landroid/widget/LinearLayout$LayoutParams;->topMargin:I

    .line 1234
    invoke-virtual {v0, v1, v2}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    .line 1235
    return-object v0
.end method

.method private static buildPanel(Landroid/content/Context;Landroid/view/View;)Landroid/view/View;
    .locals 10

    .line 1150
    new-instance v0, Landroid/widget/FrameLayout;

    invoke-direct {v0, p0}, Landroid/widget/FrameLayout;-><init>(Landroid/content/Context;)V

    .line 1151
    const/4 v1, 0x1

    invoke-virtual {v0, v1}, Landroid/widget/FrameLayout;->setClickable(Z)V

    .line 1152
    invoke-virtual {p1}, Landroid/view/View;->getBackground()Landroid/graphics/drawable/Drawable;

    move-result-object p1

    .line 1153
    const v2, -0xe0e0e1

    if-eqz p1, :cond_0

    invoke-virtual {p1}, Landroid/graphics/drawable/Drawable;->getConstantState()Landroid/graphics/drawable/Drawable$ConstantState;

    move-result-object v3

    if-eqz v3, :cond_0

    .line 1154
    invoke-virtual {p1}, Landroid/graphics/drawable/Drawable;->getConstantState()Landroid/graphics/drawable/Drawable$ConstantState;

    move-result-object p1

    .line 1155
    invoke-virtual {p0}, Landroid/content/Context;->getResources()Landroid/content/res/Resources;

    move-result-object v3

    invoke-virtual {p1, v3}, Landroid/graphics/drawable/Drawable$ConstantState;->newDrawable(Landroid/content/res/Resources;)Landroid/graphics/drawable/Drawable;

    move-result-object p1

    invoke-virtual {p1}, Landroid/graphics/drawable/Drawable;->mutate()Landroid/graphics/drawable/Drawable;

    move-result-object p1

    .line 1154
    invoke-virtual {v0, p1}, Landroid/widget/FrameLayout;->setBackground(Landroid/graphics/drawable/Drawable;)V

    goto :goto_0

    .line 1157
    :cond_0
    const-string p1, "BgKeyboardArea"

    invoke-static {p0, p1}, Lcom/google/android/inputmethod/pinyin/ClipboardPanelCompat;->themeDrawable(Landroid/content/Context;Ljava/lang/String;)Landroid/graphics/drawable/Drawable;

    move-result-object p1

    .line 1158
    if-eqz p1, :cond_1

    .line 1159
    invoke-virtual {v0, p1}, Landroid/widget/FrameLayout;->setBackground(Landroid/graphics/drawable/Drawable;)V

    goto :goto_0

    .line 1161
    :cond_1
    invoke-virtual {v0, v2}, Landroid/widget/FrameLayout;->setBackgroundColor(I)V

    .line 1164
    :goto_0
    invoke-virtual {v0}, Landroid/widget/FrameLayout;->getBackground()Landroid/graphics/drawable/Drawable;

    move-result-object p1

    invoke-static {p1, v2}, Lcom/google/android/inputmethod/pinyin/ClipboardPanelCompat;->sampleSurface(Landroid/graphics/drawable/Drawable;I)I

    move-result p1

    sput p1, Lcom/google/android/inputmethod/pinyin/ClipboardPanelCompat;->surfaceColor:I

    .line 1165
    new-instance p1, Lcom/google/android/inputmethod/pinyin/ClipboardPanelCompat$20;

    invoke-direct {p1}, Lcom/google/android/inputmethod/pinyin/ClipboardPanelCompat$20;-><init>()V

    invoke-static {v0, p1}, Lcom/google/android/inputmethod/pinyin/ClipboardPanelCompat;->bindClick(Landroid/view/View;Landroid/view/View$OnClickListener;)V

    .line 1174
    new-instance p1, Landroid/widget/LinearLayout;

    invoke-direct {p1, p0}, Landroid/widget/LinearLayout;-><init>(Landroid/content/Context;)V

    .line 1175
    invoke-virtual {p1, v1}, Landroid/widget/LinearLayout;->setOrientation(I)V

    .line 1176
    new-instance v2, Landroid/widget/FrameLayout;

    invoke-direct {v2, p0}, Landroid/widget/FrameLayout;-><init>(Landroid/content/Context;)V

    sput-object v2, Lcom/google/android/inputmethod/pinyin/ClipboardPanelCompat;->header:Landroid/widget/FrameLayout;

    .line 1177
    sget-object v2, Lcom/google/android/inputmethod/pinyin/ClipboardPanelCompat;->header:Landroid/widget/FrameLayout;

    new-instance v3, Landroid/widget/LinearLayout$LayoutParams;

    .line 1178
    const/high16 v4, 0x42400000    # 48.0f

    invoke-static {p0, v4}, Lcom/google/android/inputmethod/pinyin/ClipboardPanelCompat;->dp(Landroid/content/Context;F)I

    move-result v4

    const/4 v5, -0x1

    invoke-direct {v3, v5, v4}, Landroid/widget/LinearLayout$LayoutParams;-><init>(II)V

    .line 1177
    invoke-virtual {p1, v2, v3}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    .line 1180
    new-instance v2, Landroid/view/View;

    invoke-direct {v2, p0}, Landroid/view/View;-><init>(Landroid/content/Context;)V

    .line 1181
    invoke-static {p0}, Lcom/google/android/inputmethod/pinyin/ClipboardPanelCompat;->dividerColor(Landroid/content/Context;)I

    move-result v3

    invoke-virtual {v2, v3}, Landroid/view/View;->setBackgroundColor(I)V

    .line 1182
    new-instance v3, Landroid/widget/LinearLayout$LayoutParams;

    .line 1183
    const/high16 v4, 0x3f800000    # 1.0f

    invoke-static {p0, v4}, Lcom/google/android/inputmethod/pinyin/ClipboardPanelCompat;->dp(Landroid/content/Context;F)I

    move-result v6

    invoke-static {v1, v6}, Ljava/lang/Math;->max(II)I

    move-result v6

    invoke-direct {v3, v5, v6}, Landroid/widget/LinearLayout$LayoutParams;-><init>(II)V

    .line 1184
    const/high16 v6, 0x41800000    # 16.0f

    invoke-static {p0, v6}, Lcom/google/android/inputmethod/pinyin/ClipboardPanelCompat;->dp(Landroid/content/Context;F)I

    move-result v7

    iput v7, v3, Landroid/widget/LinearLayout$LayoutParams;->leftMargin:I

    .line 1185
    invoke-static {p0, v6}, Lcom/google/android/inputmethod/pinyin/ClipboardPanelCompat;->dp(Landroid/content/Context;F)I

    move-result v7

    iput v7, v3, Landroid/widget/LinearLayout$LayoutParams;->rightMargin:I

    .line 1186
    invoke-virtual {p1, v2, v3}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    .line 1188
    new-instance v2, Landroid/widget/ScrollView;

    invoke-direct {v2, p0}, Landroid/widget/ScrollView;-><init>(Landroid/content/Context;)V

    .line 1189
    invoke-virtual {v2, v1}, Landroid/widget/ScrollView;->setVerticalScrollBarEnabled(Z)V

    .line 1190
    const/4 v3, 0x0

    invoke-virtual {v2, v3}, Landroid/widget/ScrollView;->setScrollbarFadingEnabled(Z)V

    .line 1191
    sput-object v2, Lcom/google/android/inputmethod/pinyin/ClipboardPanelCompat;->listScroll:Landroid/widget/ScrollView;

    .line 1192
    new-instance v7, Landroid/widget/LinearLayout;

    invoke-direct {v7, p0}, Landroid/widget/LinearLayout;-><init>(Landroid/content/Context;)V

    sput-object v7, Lcom/google/android/inputmethod/pinyin/ClipboardPanelCompat;->listContainer:Landroid/widget/LinearLayout;

    .line 1193
    sget-object v7, Lcom/google/android/inputmethod/pinyin/ClipboardPanelCompat;->listContainer:Landroid/widget/LinearLayout;

    invoke-virtual {v7, v1}, Landroid/widget/LinearLayout;->setOrientation(I)V

    .line 1194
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

    .line 1195
    sget-object v1, Lcom/google/android/inputmethod/pinyin/ClipboardPanelCompat;->listContainer:Landroid/widget/LinearLayout;

    new-instance v6, Landroid/widget/FrameLayout$LayoutParams;

    const/4 v7, -0x2

    invoke-direct {v6, v5, v7}, Landroid/widget/FrameLayout$LayoutParams;-><init>(II)V

    invoke-virtual {v2, v1, v6}, Landroid/widget/ScrollView;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    .line 1197
    new-instance v1, Landroid/widget/LinearLayout$LayoutParams;

    invoke-direct {v1, v5, v3, v4}, Landroid/widget/LinearLayout$LayoutParams;-><init>(IIF)V

    invoke-virtual {p1, v2, v1}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    .line 1200
    invoke-static {p0}, Lcom/google/android/inputmethod/pinyin/ClipboardPanelCompat;->buildEmpty(Landroid/content/Context;)Landroid/view/View;

    move-result-object v1

    sput-object v1, Lcom/google/android/inputmethod/pinyin/ClipboardPanelCompat;->emptyView:Landroid/view/View;

    .line 1201
    sget-object v1, Lcom/google/android/inputmethod/pinyin/ClipboardPanelCompat;->emptyView:Landroid/view/View;

    new-instance v2, Landroid/widget/LinearLayout$LayoutParams;

    invoke-direct {v2, v5, v3, v4}, Landroid/widget/LinearLayout$LayoutParams;-><init>(IIF)V

    invoke-virtual {p1, v1, v2}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    .line 1204
    new-instance v1, Landroid/widget/FrameLayout$LayoutParams;

    invoke-direct {v1, v5, v5}, Landroid/widget/FrameLayout$LayoutParams;-><init>(II)V

    invoke-virtual {v0, p1, v1}, Landroid/widget/FrameLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    .line 1206
    new-instance p1, Landroid/widget/FrameLayout;

    invoke-direct {p1, p0}, Landroid/widget/FrameLayout;-><init>(Landroid/content/Context;)V

    sput-object p1, Lcom/google/android/inputmethod/pinyin/ClipboardPanelCompat;->overlay:Landroid/widget/FrameLayout;

    .line 1207
    sget-object p0, Lcom/google/android/inputmethod/pinyin/ClipboardPanelCompat;->overlay:Landroid/widget/FrameLayout;

    new-instance p1, Landroid/widget/FrameLayout$LayoutParams;

    invoke-direct {p1, v5, v5}, Landroid/widget/FrameLayout$LayoutParams;-><init>(II)V

    invoke-virtual {v0, p0, p1}, Landroid/widget/FrameLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    .line 1209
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

    .line 870
    new-instance v0, Ljava/util/ArrayList;

    invoke-direct {v0}, Ljava/util/ArrayList;-><init>()V

    .line 871
    new-instance v1, Ljava/util/ArrayList;

    invoke-direct {v1}, Ljava/util/ArrayList;-><init>()V

    .line 872
    invoke-interface {p1}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object p1

    :goto_0
    invoke-interface {p1}, Ljava/util/Iterator;->hasNext()Z

    move-result v2

    if-eqz v2, :cond_1

    invoke-interface {p1}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Lcom/google/android/inputmethod/pinyin/ClipboardHistoryCompat$Entry;

    .line 873
    iget-boolean v3, v2, Lcom/google/android/inputmethod/pinyin/ClipboardHistoryCompat$Entry;->pinned:Z

    if-eqz v3, :cond_0

    invoke-interface {v0, v2}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    goto :goto_1

    .line 874
    :cond_0
    invoke-interface {v1, v2}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    .line 875
    :goto_1
    goto :goto_0

    .line 876
    :cond_1
    const-string p1, "clipboard_panel_section_pinned"

    invoke-static {p0, p1}, Lcom/google/android/inputmethod/pinyin/ClipboardPanelCompat;->text(Landroid/content/Context;Ljava/lang/String;)Ljava/lang/String;

    move-result-object p1

    const/4 v2, 0x1

    invoke-static {p0, p1, v0, v2}, Lcom/google/android/inputmethod/pinyin/ClipboardPanelCompat;->addSection(Landroid/content/Context;Ljava/lang/String;Ljava/util/List;Z)V

    .line 877
    const-string p1, "clipboard_panel_section_recent"

    invoke-static {p0, p1}, Lcom/google/android/inputmethod/pinyin/ClipboardPanelCompat;->text(Landroid/content/Context;Ljava/lang/String;)Ljava/lang/String;

    move-result-object p1

    const/4 v0, 0x0

    invoke-static {p0, p1, v1, v0}, Lcom/google/android/inputmethod/pinyin/ClipboardPanelCompat;->addSection(Landroid/content/Context;Ljava/lang/String;Ljava/util/List;Z)V

    .line 878
    return-void
.end method

.method private static candidateTextColor(Landroid/content/Context;)Ljava/lang/Integer;
    .locals 5

    .line 1291
    invoke-virtual {p0}, Landroid/content/Context;->getResources()Landroid/content/res/Resources;

    move-result-object v0

    .line 1292
    invoke-virtual {p0}, Landroid/content/Context;->getPackageName()Ljava/lang/String;

    move-result-object v1

    .line 1291
    const-string v2, "softkey_candidate"

    const-string v3, "layout"

    invoke-virtual {v0, v2, v3, v1}, Landroid/content/res/Resources;->getIdentifier(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)I

    move-result v0

    .line 1293
    invoke-virtual {p0}, Landroid/content/Context;->getResources()Landroid/content/res/Resources;

    move-result-object v1

    .line 1294
    invoke-virtual {p0}, Landroid/content/Context;->getPackageName()Ljava/lang/String;

    move-result-object v2

    .line 1293
    const-string v3, "label"

    const-string v4, "id"

    invoke-virtual {v1, v3, v4, v2}, Landroid/content/res/Resources;->getIdentifier(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)I

    move-result v1

    .line 1295
    const/4 v2, 0x0

    if-eqz v0, :cond_2

    if-nez v1, :cond_0

    goto :goto_0

    .line 1297
    :cond_0
    :try_start_0
    invoke-static {p0}, Landroid/view/LayoutInflater;->from(Landroid/content/Context;)Landroid/view/LayoutInflater;

    move-result-object p0

    const/4 v3, 0x0

    invoke-virtual {p0, v0, v2, v3}, Landroid/view/LayoutInflater;->inflate(ILandroid/view/ViewGroup;Z)Landroid/view/View;

    move-result-object p0

    .line 1298
    invoke-virtual {p0, v1}, Landroid/view/View;->findViewById(I)Landroid/view/View;

    move-result-object p0

    .line 1299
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

    .line 1302
    :cond_1
    nop

    .line 1303
    return-object v2

    .line 1300
    :catchall_0
    move-exception p0

    .line 1301
    return-object v2

    .line 1295
    :cond_2
    :goto_0
    return-object v2
.end method

.method private static cardColor(Landroid/content/Context;)I
    .locals 1

    .line 1315
    invoke-static {p0}, Lcom/google/android/inputmethod/pinyin/ClipboardPanelCompat;->textColor(Landroid/content/Context;)I

    move-result p0

    const v0, 0x3dcccccd    # 0.1f

    invoke-static {p0, v0}, Lcom/google/android/inputmethod/pinyin/ClipboardPanelCompat;->withAlpha(IF)I

    move-result p0

    return p0
.end method

.method private static cardSelectedColor(Landroid/content/Context;)I
    .locals 1

    .line 1319
    invoke-static {p0}, Lcom/google/android/inputmethod/pinyin/ClipboardPanelCompat;->textColor(Landroid/content/Context;)I

    move-result p0

    const v0, 0x3e4ccccd    # 0.2f

    invoke-static {p0, v0}, Lcom/google/android/inputmethod/pinyin/ClipboardPanelCompat;->withAlpha(IF)I

    move-result p0

    return p0
.end method

.method private static commit(Lcom/google/android/inputmethod/pinyin/ClipboardHistoryCompat$Entry;)V
    .locals 3

    .line 1065
    invoke-static {}, Lcom/google/android/inputmethod/pinyin/ClipboardPanelCompat;->service()Landroid/inputmethodservice/InputMethodService;

    move-result-object v0

    .line 1066
    if-nez v0, :cond_0

    return-void

    .line 1067
    :cond_0
    invoke-virtual {v0}, Landroid/inputmethodservice/InputMethodService;->getCurrentInputConnection()Landroid/view/inputmethod/InputConnection;

    move-result-object v0

    .line 1068
    if-nez v0, :cond_1

    return-void

    .line 1069
    :cond_1
    iget-object v1, p0, Lcom/google/android/inputmethod/pinyin/ClipboardHistoryCompat$Entry;->text:Ljava/lang/String;

    const/4 v2, 0x1

    invoke-interface {v0, v1, v2}, Landroid/view/inputmethod/InputConnection;->commitText(Ljava/lang/CharSequence;I)Z

    .line 1070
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

    .line 1071
    invoke-static {}, Lcom/google/android/inputmethod/pinyin/ClipboardPanelCompat;->hide()Z

    .line 1072
    return-void
.end method

.method private static defaultSoundVolume(Landroid/content/Context;)F
    .locals 1

    .line 642
    const-string v0, "pref_def_value_sound_volume_on_keypress"

    invoke-static {p0, v0}, Lcom/google/android/inputmethod/pinyin/ClipboardPanelCompat;->deviceOverride(Landroid/content/Context;Ljava/lang/String;)Ljava/lang/String;

    move-result-object p0

    .line 643
    const/high16 v0, -0x40800000    # -1.0f

    if-nez p0, :cond_0

    return v0

    .line 645
    :cond_0
    :try_start_0
    invoke-virtual {p0}, Ljava/lang/String;->trim()Ljava/lang/String;

    move-result-object p0

    invoke-static {p0}, Ljava/lang/Float;->parseFloat(Ljava/lang/String;)F

    move-result p0
    :try_end_0
    .catch Ljava/lang/NumberFormatException; {:try_start_0 .. :try_end_0} :catch_0

    return p0

    .line 646
    :catch_0
    move-exception p0

    .line 647
    return v0
.end method

.method private static defaultVibrationDuration(Landroid/content/Context;)I
    .locals 1

    .line 652
    const-string v0, "pref_def_value_per_device_vibration_duration_on_keypress"

    invoke-static {p0, v0}, Lcom/google/android/inputmethod/pinyin/ClipboardPanelCompat;->deviceOverride(Landroid/content/Context;Ljava/lang/String;)Ljava/lang/String;

    move-result-object p0

    .line 654
    const/4 v0, -0x1

    if-nez p0, :cond_0

    return v0

    .line 656
    :cond_0
    :try_start_0
    invoke-virtual {p0}, Ljava/lang/String;->trim()Ljava/lang/String;

    move-result-object p0

    invoke-static {p0}, Ljava/lang/Integer;->parseInt(Ljava/lang/String;)I

    move-result p0
    :try_end_0
    .catch Ljava/lang/NumberFormatException; {:try_start_0 .. :try_end_0} :catch_0

    return p0

    .line 657
    :catch_0
    move-exception p0

    .line 658
    return v0
.end method

.method private static deviceOverride(Landroid/content/Context;Ljava/lang/String;)Ljava/lang/String;
    .locals 6

    .line 663
    invoke-virtual {p0}, Landroid/content/Context;->getResources()Landroid/content/res/Resources;

    move-result-object v0

    .line 664
    const-string v1, "array"

    invoke-virtual {p0}, Landroid/content/Context;->getPackageName()Ljava/lang/String;

    move-result-object p0

    invoke-virtual {v0, p1, v1, p0}, Landroid/content/res/Resources;->getIdentifier(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)I

    move-result p0

    .line 665
    const/4 p1, 0x0

    if-nez p0, :cond_0

    return-object p1

    .line 666
    :cond_0
    nop

    .line 667
    invoke-virtual {v0, p0}, Landroid/content/res/Resources;->getStringArray(I)[Ljava/lang/String;

    move-result-object p0

    array-length v0, p0

    const/4 v1, 0x0

    const/4 v2, 0x0

    :goto_0
    if-ge v2, v0, :cond_4

    aget-object v3, p0, v2

    .line 668
    const/16 v4, 0x2c

    invoke-virtual {v3, v4}, Ljava/lang/String;->indexOf(I)I

    move-result v4

    .line 669
    if-gez v4, :cond_1

    goto :goto_1

    .line 670
    :cond_1
    invoke-virtual {v3, v1, v4}, Ljava/lang/String;->substring(II)Ljava/lang/String;

    move-result-object v5

    .line 671
    add-int/lit8 v4, v4, 0x1

    invoke-virtual {v3, v4}, Ljava/lang/String;->substring(I)Ljava/lang/String;

    move-result-object v3

    .line 672
    invoke-virtual {v5}, Ljava/lang/String;->isEmpty()Z

    move-result v4

    if-eqz v4, :cond_2

    .line 673
    if-nez p1, :cond_3

    move-object p1, v3

    goto :goto_1

    .line 676
    :cond_2
    invoke-static {v5}, Lcom/google/android/inputmethod/pinyin/ClipboardPanelCompat;->matchesConditions(Ljava/lang/String;)Z

    move-result v4

    if-eqz v4, :cond_3

    return-object v3

    .line 667
    :cond_3
    :goto_1
    add-int/lit8 v2, v2, 0x1

    goto :goto_0

    .line 678
    :cond_4
    return-object p1
.end method

.method private static dividerColor(Landroid/content/Context;)I
    .locals 1

    .line 1311
    invoke-static {p0}, Lcom/google/android/inputmethod/pinyin/ClipboardPanelCompat;->textColor(Landroid/content/Context;)I

    move-result p0

    const v0, 0x3df5c28f    # 0.12f

    invoke-static {p0, v0}, Lcom/google/android/inputmethod/pinyin/ClipboardPanelCompat;->withAlpha(IF)I

    move-result p0

    return p0
.end method

.method private static dp(Landroid/content/Context;F)I
    .locals 0

    .line 1370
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

    .line 927
    nop

    .line 928
    const/4 v0, 0x1

    :try_start_0
    invoke-static {v0, p2}, Ljava/lang/Math;->max(II)I

    move-result p2

    .line 927
    const/high16 v0, 0x40000000    # 2.0f

    invoke-static {p2, v0}, Landroid/view/View$MeasureSpec;->makeMeasureSpec(II)I

    move-result p2

    .line 929
    const/4 v0, 0x0

    invoke-static {v0, v0}, Landroid/view/View$MeasureSpec;->makeMeasureSpec(II)I

    move-result v0

    .line 930
    invoke-virtual {p0, p2, v0}, Landroid/view/View;->measure(II)V

    .line 931
    invoke-virtual {p1, p2, v0}, Landroid/view/View;->measure(II)V

    .line 932
    invoke-virtual {p0}, Landroid/view/View;->getMeasuredHeight()I

    move-result p2

    invoke-virtual {p1}, Landroid/view/View;->getMeasuredHeight()I

    move-result v0

    invoke-static {p2, v0}, Ljava/lang/Math;->max(II)I

    move-result p2

    .line 933
    invoke-virtual {p0, p2}, Landroid/view/View;->setMinimumHeight(I)V

    .line 934
    invoke-virtual {p1, p2}, Landroid/view/View;->setMinimumHeight(I)V
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    .line 936
    goto :goto_0

    .line 935
    :catchall_0
    move-exception p0

    .line 937
    :goto_0
    return-void
.end method

.method private static exitDeleteMode(Landroid/content/Context;)V
    .locals 1

    .line 864
    const/4 v0, 0x0

    sput-boolean v0, Lcom/google/android/inputmethod/pinyin/ClipboardPanelCompat;->deleteMode:Z

    .line 865
    sget-object v0, Lcom/google/android/inputmethod/pinyin/ClipboardPanelCompat;->selected:Ljava/util/Set;

    invoke-interface {v0}, Ljava/util/Set;->clear()V

    .line 866
    invoke-static {p0}, Lcom/google/android/inputmethod/pinyin/ClipboardPanelCompat;->refresh(Landroid/content/Context;)V

    .line 867
    return-void
.end method

.method private static findAutofillHost(Landroid/view/View;)Landroid/view/View;
    .locals 5

    .line 336
    instance-of v0, p0, Landroid/view/ViewGroup;

    const/4 v1, 0x0

    if-nez v0, :cond_0

    return-object v1

    .line 337
    :cond_0
    check-cast p0, Landroid/view/ViewGroup;

    .line 338
    const/4 v0, 0x0

    :goto_0
    invoke-virtual {p0}, Landroid/view/ViewGroup;->getChildCount()I

    move-result v2

    if-ge v0, v2, :cond_3

    .line 339
    invoke-virtual {p0, v0}, Landroid/view/ViewGroup;->getChildAt(I)Landroid/view/View;

    move-result-object v2

    .line 341
    invoke-virtual {v2}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    move-result-object v3

    invoke-virtual {v3}, Ljava/lang/Class;->getName()Ljava/lang/String;

    move-result-object v3

    const-string v4, "headerplatform.HeaderPlatformHostView"

    invoke-virtual {v3, v4}, Ljava/lang/String;->endsWith(Ljava/lang/String;)Z

    move-result v3

    if-eqz v3, :cond_1

    .line 342
    return-object v2

    .line 344
    :cond_1
    invoke-static {v2}, Lcom/google/android/inputmethod/pinyin/ClipboardPanelCompat;->findAutofillHost(Landroid/view/View;)Landroid/view/View;

    move-result-object v2

    .line 345
    if-eqz v2, :cond_2

    return-object v2

    .line 338
    :cond_2
    add-int/lit8 v0, v0, 0x1

    goto :goto_0

    .line 347
    :cond_3
    return-object v1
.end method

.method private static findKeyboardArea(Landroid/view/View;)Landroid/view/View;
    .locals 4

    .line 1374
    invoke-virtual {p0}, Landroid/view/View;->getResources()Landroid/content/res/Resources;

    move-result-object v0

    .line 1375
    invoke-virtual {p0}, Landroid/view/View;->getContext()Landroid/content/Context;

    move-result-object v1

    invoke-virtual {v1}, Landroid/content/Context;->getPackageName()Ljava/lang/String;

    move-result-object v1

    .line 1374
    const-string v2, "keyboard_area"

    const-string v3, "id"

    invoke-virtual {v0, v2, v3, v1}, Landroid/content/res/Resources;->getIdentifier(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)I

    move-result v0

    .line 1376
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

    .line 292
    instance-of v0, p0, Landroid/view/ViewGroup;

    const/4 v1, 0x0

    if-nez v0, :cond_0

    return-object v1

    .line 293
    :cond_0
    invoke-virtual {p0}, Landroid/view/View;->getResources()Landroid/content/res/Resources;

    move-result-object v0

    .line 294
    invoke-virtual {p0}, Landroid/view/View;->getContext()Landroid/content/Context;

    move-result-object v2

    invoke-virtual {v2}, Landroid/content/Context;->getPackageName()Ljava/lang/String;

    move-result-object v2

    .line 293
    const-string v3, "keyboard_holder"

    const-string v4, "id"

    invoke-virtual {v0, v3, v4, v2}, Landroid/content/res/Resources;->getIdentifier(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)I

    move-result v0

    .line 295
    if-eqz v0, :cond_1

    .line 296
    invoke-virtual {p0, v0}, Landroid/view/View;->findViewById(I)Landroid/view/View;

    move-result-object v0

    .line 297
    if-eqz v0, :cond_1

    invoke-virtual {v0}, Landroid/view/View;->getParent()Landroid/view/ViewParent;

    move-result-object v2

    if-ne v2, p0, :cond_1

    return-object v0

    .line 299
    :cond_1
    check-cast p0, Landroid/view/ViewGroup;

    .line 300
    const/4 v0, 0x0

    :goto_0
    invoke-virtual {p0}, Landroid/view/ViewGroup;->getChildCount()I

    move-result v2

    if-ge v0, v2, :cond_3

    .line 301
    invoke-virtual {p0, v0}, Landroid/view/ViewGroup;->getChildAt(I)Landroid/view/View;

    move-result-object v2

    .line 302
    invoke-virtual {v2}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    move-result-object v3

    invoke-virtual {v3}, Ljava/lang/Class;->getName()Ljava/lang/String;

    move-result-object v3

    const-string v4, "KeyboardHolder"

    invoke-virtual {v3, v4}, Ljava/lang/String;->endsWith(Ljava/lang/String;)Z

    move-result v3

    if-eqz v3, :cond_2

    return-object v2

    .line 300
    :cond_2
    add-int/lit8 v0, v0, 0x1

    goto :goto_0

    .line 304
    :cond_3
    return-object v1
.end method

.method private static findRightColumnReference(Landroid/view/View;)Landroid/view/View;
    .locals 7

    .line 745
    invoke-virtual {p0}, Landroid/view/View;->getRootView()Landroid/view/View;

    move-result-object v0

    .line 746
    if-nez v0, :cond_0

    goto :goto_0

    :cond_0
    move-object p0, v0

    .line 747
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

    .line 750
    invoke-virtual {p0}, Landroid/view/View;->getResources()Landroid/content/res/Resources;

    move-result-object v2

    .line 751
    invoke-virtual {p0}, Landroid/view/View;->getContext()Landroid/content/Context;

    move-result-object v4

    invoke-virtual {v4}, Landroid/content/Context;->getPackageName()Ljava/lang/String;

    move-result-object v4

    .line 752
    nop

    :goto_1
    if-ge v3, v0, :cond_3

    aget-object v5, v1, v3

    .line 753
    const-string v6, "id"

    invoke-virtual {v2, v5, v6, v4}, Landroid/content/res/Resources;->getIdentifier(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)I

    move-result v5

    .line 754
    if-nez v5, :cond_1

    goto :goto_2

    .line 755
    :cond_1
    invoke-virtual {p0, v5}, Landroid/view/View;->findViewById(I)Landroid/view/View;

    move-result-object v5

    .line 756
    if-eqz v5, :cond_2

    invoke-virtual {v5}, Landroid/view/View;->isShown()Z

    move-result v6

    if-eqz v6, :cond_2

    invoke-virtual {v5}, Landroid/view/View;->getWidth()I

    move-result v6

    if-lez v6, :cond_2

    .line 757
    return-object v5

    .line 752
    :cond_2
    :goto_2
    add-int/lit8 v3, v3, 0x1

    goto :goto_1

    .line 760
    :cond_3
    const/4 p0, 0x0

    return-object p0
.end method

.method private static formatted(Landroid/content/Context;Ljava/lang/String;I)Ljava/lang/String;
    .locals 3

    .line 141
    invoke-static {p0}, Lcom/google/android/inputmethod/pinyin/ClipboardPanelCompat;->localizedContext(Landroid/content/Context;)Landroid/content/Context;

    move-result-object p0

    .line 142
    invoke-virtual {p0}, Landroid/content/Context;->getResources()Landroid/content/res/Resources;

    move-result-object v0

    .line 143
    invoke-virtual {p0}, Landroid/content/Context;->getPackageName()Ljava/lang/String;

    move-result-object v1

    .line 142
    const-string v2, "string"

    invoke-virtual {v0, p1, v2, v1}, Landroid/content/res/Resources;->getIdentifier(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)I

    move-result v0

    .line 144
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

    .line 610
    if-nez p0, :cond_0

    return p2

    .line 612
    :cond_0
    :try_start_0
    invoke-interface {p0, p1, p2}, Landroid/content/SharedPreferences;->getBoolean(Ljava/lang/String;Z)Z

    move-result p0
    :try_end_0
    .catch Ljava/lang/RuntimeException; {:try_start_0 .. :try_end_0} :catch_0

    return p0

    .line 613
    :catch_0
    move-exception p0

    .line 614
    return p2
.end method

.method public static handleBack()Z
    .locals 6

    .line 234
    invoke-static {}, Lcom/google/android/inputmethod/pinyin/ClipboardPanelCompat;->isShowing()Z

    move-result v0

    const/4 v1, 0x0

    if-nez v0, :cond_0

    return v1

    .line 235
    :cond_0
    sget-boolean v0, Lcom/google/android/inputmethod/pinyin/ClipboardPanelCompat;->confirmingClear:Z

    const/4 v2, 0x1

    if-eqz v0, :cond_1

    .line 236
    sput-boolean v1, Lcom/google/android/inputmethod/pinyin/ClipboardPanelCompat;->confirmingClear:Z

    .line 237
    sget-object v0, Lcom/google/android/inputmethod/pinyin/ClipboardPanelCompat;->panel:Landroid/view/View;

    invoke-virtual {v0}, Landroid/view/View;->getContext()Landroid/content/Context;

    move-result-object v0

    invoke-static {v0}, Lcom/google/android/inputmethod/pinyin/ClipboardPanelCompat;->refresh(Landroid/content/Context;)V

    .line 238
    return v2

    .line 240
    :cond_1
    sget-boolean v0, Lcom/google/android/inputmethod/pinyin/ClipboardPanelCompat;->deleteMode:Z

    if-eqz v0, :cond_2

    .line 241
    sget-object v0, Lcom/google/android/inputmethod/pinyin/ClipboardPanelCompat;->panel:Landroid/view/View;

    invoke-virtual {v0}, Landroid/view/View;->getContext()Landroid/content/Context;

    move-result-object v0

    invoke-static {v0}, Lcom/google/android/inputmethod/pinyin/ClipboardPanelCompat;->exitDeleteMode(Landroid/content/Context;)V

    .line 242
    return v2

    .line 244
    :cond_2
    sget-wide v0, Lcom/google/android/inputmethod/pinyin/ClipboardPanelCompat;->menuEntryId:J

    const-wide/16 v3, 0x0

    cmp-long v5, v0, v3

    if-eqz v5, :cond_3

    .line 245
    sput-wide v3, Lcom/google/android/inputmethod/pinyin/ClipboardPanelCompat;->menuEntryId:J

    .line 246
    sget-object v0, Lcom/google/android/inputmethod/pinyin/ClipboardPanelCompat;->panel:Landroid/view/View;

    invoke-virtual {v0}, Landroid/view/View;->getContext()Landroid/content/Context;

    move-result-object v0

    invoke-static {v0}, Lcom/google/android/inputmethod/pinyin/ClipboardPanelCompat;->refresh(Landroid/content/Context;)V

    .line 247
    return v2

    .line 249
    :cond_3
    invoke-static {}, Lcom/google/android/inputmethod/pinyin/ClipboardPanelCompat;->hide()Z

    .line 250
    return v2
.end method

.method private static headerText(Landroid/content/Context;Ljava/lang/String;I)Landroid/widget/TextView;
    .locals 3

    .line 775
    new-instance v0, Landroid/widget/TextView;

    invoke-direct {v0, p0}, Landroid/widget/TextView;-><init>(Landroid/content/Context;)V

    .line 776
    invoke-virtual {v0, p1}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    .line 777
    const/4 p1, 0x2

    const/high16 v1, 0x41600000    # 14.0f

    invoke-virtual {v0, p1, v1}, Landroid/widget/TextView;->setTextSize(IF)V

    .line 778
    const-string p1, "sans-serif-medium"

    const/4 v1, 0x0

    invoke-static {p1, v1}, Landroid/graphics/Typeface;->create(Ljava/lang/String;I)Landroid/graphics/Typeface;

    move-result-object p1

    invoke-virtual {v0, p1}, Landroid/widget/TextView;->setTypeface(Landroid/graphics/Typeface;)V

    .line 779
    invoke-virtual {v0, p2}, Landroid/widget/TextView;->setTextColor(I)V

    .line 780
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

    .line 781
    return-object v0
.end method

.method private static headerTitle(Landroid/content/Context;Ljava/lang/String;)Landroid/widget/TextView;
    .locals 2

    .line 764
    new-instance v0, Landroid/widget/TextView;

    invoke-direct {v0, p0}, Landroid/widget/TextView;-><init>(Landroid/content/Context;)V

    .line 765
    invoke-virtual {v0, p1}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    .line 766
    const/4 p1, 0x2

    const/high16 v1, 0x41800000    # 16.0f

    invoke-virtual {v0, p1, v1}, Landroid/widget/TextView;->setTextSize(IF)V

    .line 767
    const-string p1, "sans-serif-medium"

    const/4 v1, 0x0

    invoke-static {p1, v1}, Landroid/graphics/Typeface;->create(Ljava/lang/String;I)Landroid/graphics/Typeface;

    move-result-object p1

    invoke-virtual {v0, p1}, Landroid/widget/TextView;->setTypeface(Landroid/graphics/Typeface;)V

    .line 768
    invoke-static {p0}, Lcom/google/android/inputmethod/pinyin/ClipboardPanelCompat;->textColor(Landroid/content/Context;)I

    move-result p1

    invoke-virtual {v0, p1}, Landroid/widget/TextView;->setTextColor(I)V

    .line 769
    invoke-virtual {v0, v1}, Landroid/widget/TextView;->setIncludeFontPadding(Z)V

    .line 770
    const/high16 p1, 0x3f400000    # 0.75f

    invoke-static {p0, p1}, Lcom/google/android/inputmethod/pinyin/ClipboardPanelCompat;->dp(Landroid/content/Context;F)I

    move-result p0

    neg-int p0, p0

    int-to-float p0, p0

    invoke-virtual {v0, p0}, Landroid/widget/TextView;->setTranslationY(F)V

    .line 771
    return-object v0
.end method

.method public static hide()Z
    .locals 1

    .line 221
    invoke-static {}, Lcom/google/android/inputmethod/pinyin/ClipboardPanelCompat;->isShowing()Z

    move-result v0

    if-nez v0, :cond_0

    .line 222
    invoke-static {}, Lcom/google/android/inputmethod/pinyin/ClipboardPanelCompat;->removePanel()V

    .line 223
    const/4 v0, 0x0

    return v0

    .line 225
    :cond_0
    invoke-static {}, Lcom/google/android/inputmethod/pinyin/ClipboardPanelCompat;->removePanel()V

    .line 226
    const/4 v0, 0x1

    return v0
.end method

.method private static iconButton(Landroid/content/Context;Ljava/lang/String;III)Landroid/widget/ImageButton;
    .locals 1

    .line 1248
    new-instance p3, Landroid/widget/ImageButton;

    invoke-direct {p3, p0}, Landroid/widget/ImageButton;-><init>(Landroid/content/Context;)V

    .line 1249
    invoke-static {p0, p1}, Lcom/google/android/inputmethod/pinyin/ClipboardPanelCompat;->iconRes(Landroid/content/Context;Ljava/lang/String;)I

    move-result p1

    invoke-virtual {p3, p1}, Landroid/widget/ImageButton;->setImageResource(I)V

    .line 1250
    invoke-static {p2}, Landroid/content/res/ColorStateList;->valueOf(I)Landroid/content/res/ColorStateList;

    move-result-object p1

    invoke-virtual {p3, p1}, Landroid/widget/ImageButton;->setImageTintList(Landroid/content/res/ColorStateList;)V

    .line 1251
    sget-object p1, Landroid/widget/ImageView$ScaleType;->FIT_CENTER:Landroid/widget/ImageView$ScaleType;

    invoke-virtual {p3, p1}, Landroid/widget/ImageButton;->setScaleType(Landroid/widget/ImageView$ScaleType;)V

    .line 1252
    int-to-float p1, p4

    invoke-static {p0, p1}, Lcom/google/android/inputmethod/pinyin/ClipboardPanelCompat;->dp(Landroid/content/Context;F)I

    move-result p2

    invoke-static {p0, p1}, Lcom/google/android/inputmethod/pinyin/ClipboardPanelCompat;->dp(Landroid/content/Context;F)I

    move-result p4

    .line 1253
    invoke-static {p0, p1}, Lcom/google/android/inputmethod/pinyin/ClipboardPanelCompat;->dp(Landroid/content/Context;F)I

    move-result v0

    invoke-static {p0, p1}, Lcom/google/android/inputmethod/pinyin/ClipboardPanelCompat;->dp(Landroid/content/Context;F)I

    move-result p1

    .line 1252
    invoke-virtual {p3, p2, p4, v0, p1}, Landroid/widget/ImageButton;->setPadding(IIII)V

    .line 1254
    new-instance p1, Landroid/util/TypedValue;

    invoke-direct {p1}, Landroid/util/TypedValue;-><init>()V

    .line 1255
    invoke-virtual {p0}, Landroid/content/Context;->getTheme()Landroid/content/res/Resources$Theme;

    move-result-object p0

    const p2, 0x101045c

    const/4 p4, 0x1

    invoke-virtual {p0, p2, p1, p4}, Landroid/content/res/Resources$Theme;->resolveAttribute(ILandroid/util/TypedValue;Z)Z

    move-result p0

    if-eqz p0, :cond_0

    iget p0, p1, Landroid/util/TypedValue;->resourceId:I

    if-eqz p0, :cond_0

    .line 1258
    iget p0, p1, Landroid/util/TypedValue;->resourceId:I

    invoke-virtual {p3, p0}, Landroid/widget/ImageButton;->setBackgroundResource(I)V

    goto :goto_0

    .line 1260
    :cond_0
    const/4 p0, 0x0

    invoke-virtual {p3, p0}, Landroid/widget/ImageButton;->setBackgroundColor(I)V

    .line 1262
    :goto_0
    return-object p3
.end method

.method private static iconRes(Landroid/content/Context;Ljava/lang/String;)I
    .locals 2

    .line 1266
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

    .line 1239
    new-instance v0, Landroid/widget/ImageView;

    invoke-direct {v0, p0}, Landroid/widget/ImageView;-><init>(Landroid/content/Context;)V

    .line 1240
    invoke-static {p0, p1}, Lcom/google/android/inputmethod/pinyin/ClipboardPanelCompat;->iconRes(Landroid/content/Context;Ljava/lang/String;)I

    move-result p0

    invoke-virtual {v0, p0}, Landroid/widget/ImageView;->setImageResource(I)V

    .line 1241
    invoke-static {p2}, Landroid/content/res/ColorStateList;->valueOf(I)Landroid/content/res/ColorStateList;

    move-result-object p0

    invoke-virtual {v0, p0}, Landroid/widget/ImageView;->setImageTintList(Landroid/content/res/ColorStateList;)V

    .line 1242
    sget-object p0, Landroid/widget/ImageView$ScaleType;->FIT_CENTER:Landroid/widget/ImageView$ScaleType;

    invoke-virtual {v0, p0}, Landroid/widget/ImageView;->setScaleType(Landroid/widget/ImageView$ScaleType;)V

    .line 1243
    return-object v0
.end method

.method private static installDebugTrigger(Landroid/content/Context;)V
    .locals 5

    .line 99
    sget-boolean v0, Lcom/google/android/inputmethod/pinyin/ClipboardPanelCompat;->triggerInstalled:Z

    if-nez v0, :cond_3

    if-nez p0, :cond_0

    goto :goto_0

    .line 100
    :cond_0
    invoke-virtual {p0}, Landroid/content/Context;->getApplicationInfo()Landroid/content/pm/ApplicationInfo;

    move-result-object v0

    iget v0, v0, Landroid/content/pm/ApplicationInfo;->flags:I

    const/4 v1, 0x2

    and-int/2addr v0, v1

    if-nez v0, :cond_1

    return-void

    .line 101
    :cond_1
    new-instance v0, Lcom/google/android/inputmethod/pinyin/ClipboardPanelCompat$1;

    invoke-direct {v0}, Lcom/google/android/inputmethod/pinyin/ClipboardPanelCompat$1;-><init>()V

    .line 106
    new-instance v2, Landroid/content/IntentFilter;

    const-string v3, "com.google.android.inputmethod.pinyin.DEBUG_CLIPBOARD"

    invoke-direct {v2, v3}, Landroid/content/IntentFilter;-><init>(Ljava/lang/String;)V

    .line 108
    sget v3, Landroid/os/Build$VERSION;->SDK_INT:I

    const/16 v4, 0x21

    if-ge v3, v4, :cond_2

    return-void

    .line 109
    :cond_2
    invoke-virtual {p0}, Landroid/content/Context;->getApplicationContext()Landroid/content/Context;

    move-result-object p0

    .line 110
    invoke-virtual {p0, v0, v2, v1}, Landroid/content/Context;->registerReceiver(Landroid/content/BroadcastReceiver;Landroid/content/IntentFilter;I)Landroid/content/Intent;

    .line 111
    const/4 p0, 0x1

    sput-boolean p0, Lcom/google/android/inputmethod/pinyin/ClipboardPanelCompat;->triggerInstalled:Z

    .line 112
    const-string p0, "ClipboardPanel"

    const-string v0, "debug trigger installed"

    invoke-static {p0, v0}, Landroid/util/Log;->i(Ljava/lang/String;Ljava/lang/String;)I

    .line 113
    return-void

    .line 99
    :cond_3
    :goto_0
    return-void
.end method

.method public static isShowing()Z
    .locals 2

    .line 124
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

    .line 125
    invoke-virtual {v0}, Landroid/view/View;->getVisibility()I

    move-result v0

    if-nez v0, :cond_0

    sget-object v0, Lcom/google/android/inputmethod/pinyin/ClipboardPanelCompat;->panel:Landroid/view/View;

    invoke-virtual {v0}, Landroid/view/View;->isAttachedToWindow()Z

    move-result v0

    if-eqz v0, :cond_0

    sget-object v0, Lcom/google/android/inputmethod/pinyin/ClipboardPanelCompat;->host:Landroid/view/View;

    .line 126
    invoke-virtual {v0}, Landroid/view/View;->isAttachedToWindow()Z

    move-result v0

    if-eqz v0, :cond_0

    const/4 v0, 0x1

    goto :goto_0

    :cond_0
    const/4 v0, 0x0

    .line 124
    :goto_0
    return v0
.end method

.method private static isUserLocked(Landroid/content/Context;)Z
    .locals 3

    .line 699
    sget v0, Landroid/os/Build$VERSION;->SDK_INT:I

    const/16 v1, 0x18

    const/4 v2, 0x0

    if-ge v0, v1, :cond_0

    return v2

    .line 700
    :cond_0
    const-class v0, Landroid/os/UserManager;

    invoke-virtual {p0, v0}, Landroid/content/Context;->getSystemService(Ljava/lang/Class;)Ljava/lang/Object;

    move-result-object p0

    check-cast p0, Landroid/os/UserManager;

    .line 701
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

    .line 351
    sget v0, Landroid/os/Build$VERSION;->SDK_INT:I

    const/16 v1, 0x21

    if-lt v0, v1, :cond_3

    if-nez p0, :cond_0

    goto :goto_0

    .line 352
    :cond_0
    const-class v0, Landroid/app/LocaleManager;

    .line 353
    invoke-virtual {p0, v0}, Landroid/content/Context;->getSystemService(Ljava/lang/Class;)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Landroid/app/LocaleManager;

    .line 354
    if-nez v0, :cond_1

    return-object p0

    .line 355
    :cond_1
    invoke-virtual {v0}, Landroid/app/LocaleManager;->getApplicationLocales()Landroid/os/LocaleList;

    move-result-object v0

    .line 356
    invoke-virtual {v0}, Landroid/os/LocaleList;->isEmpty()Z

    move-result v1

    if-eqz v1, :cond_2

    return-object p0

    .line 357
    :cond_2
    new-instance v1, Landroid/content/res/Configuration;

    .line 358
    invoke-virtual {p0}, Landroid/content/Context;->getResources()Landroid/content/res/Resources;

    move-result-object v2

    invoke-virtual {v2}, Landroid/content/res/Resources;->getConfiguration()Landroid/content/res/Configuration;

    move-result-object v2

    invoke-direct {v1, v2}, Landroid/content/res/Configuration;-><init>(Landroid/content/res/Configuration;)V

    .line 359
    invoke-virtual {v1, v0}, Landroid/content/res/Configuration;->setLocales(Landroid/os/LocaleList;)V

    .line 360
    invoke-virtual {p0, v1}, Landroid/content/Context;->createConfigurationContext(Landroid/content/res/Configuration;)Landroid/content/Context;

    move-result-object p0

    return-object p0

    .line 351
    :cond_3
    :goto_0
    return-object p0
.end method

.method private static matchesConditions(Ljava/lang/String;)Z
    .locals 6

    .line 682
    const-string v0, ":"

    invoke-virtual {p0, v0}, Ljava/lang/String;->split(Ljava/lang/String;)[Ljava/lang/String;

    move-result-object p0

    array-length v0, p0

    const/4 v1, 0x0

    const/4 v2, 0x0

    :goto_0
    if-ge v2, v0, :cond_7

    aget-object v3, p0, v2

    .line 683
    const/16 v4, 0x3d

    invoke-virtual {v3, v4}, Ljava/lang/String;->indexOf(I)I

    move-result v4

    .line 684
    if-gez v4, :cond_0

    return v1

    .line 685
    :cond_0
    invoke-virtual {v3, v1, v4}, Ljava/lang/String;->substring(II)Ljava/lang/String;

    move-result-object v5

    .line 686
    add-int/lit8 v4, v4, 0x1

    invoke-virtual {v3, v4}, Ljava/lang/String;->substring(I)Ljava/lang/String;

    move-result-object v3

    .line 688
    const-string v4, "HARDWARE"

    invoke-virtual {v4, v5}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v4

    if-eqz v4, :cond_1

    sget-object v4, Landroid/os/Build;->HARDWARE:Ljava/lang/String;

    goto :goto_1

    .line 689
    :cond_1
    const-string v4, "MODEL"

    invoke-virtual {v4, v5}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v4

    if-eqz v4, :cond_2

    sget-object v4, Landroid/os/Build;->MODEL:Ljava/lang/String;

    goto :goto_1

    .line 690
    :cond_2
    const-string v4, "BRAND"

    invoke-virtual {v4, v5}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v4

    if-eqz v4, :cond_3

    sget-object v4, Landroid/os/Build;->BRAND:Ljava/lang/String;

    goto :goto_1

    .line 691
    :cond_3
    const-string v4, "MANUFACTURER"

    invoke-virtual {v4, v5}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v4

    if-eqz v4, :cond_6

    sget-object v4, Landroid/os/Build;->MANUFACTURER:Ljava/lang/String;

    .line 693
    :goto_1
    if-eqz v4, :cond_5

    invoke-static {v3, v4}, Ljava/util/regex/Pattern;->matches(Ljava/lang/String;Ljava/lang/CharSequence;)Z

    move-result v3

    if-nez v3, :cond_4

    goto :goto_2

    .line 682
    :cond_4
    add-int/lit8 v2, v2, 0x1

    goto :goto_0

    .line 693
    :cond_5
    :goto_2
    return v1

    .line 692
    :cond_6
    return v1

    .line 695
    :cond_7
    const/4 p0, 0x1

    return p0
.end method

.method public static onEditorChanged(Landroid/view/inputmethod/EditorInfo;)V
    .locals 1

    .line 148
    invoke-static {}, Lcom/google/android/inputmethod/pinyin/ClipboardPanelCompat;->service()Landroid/inputmethodservice/InputMethodService;

    move-result-object v0

    if-nez v0, :cond_0

    return-void

    .line 149
    :cond_0
    invoke-static {}, Lcom/google/android/inputmethod/pinyin/ClipboardPanelCompat;->isShowing()Z

    move-result v0

    if-eqz v0, :cond_1

    .line 150
    invoke-static {}, Lcom/google/android/inputmethod/pinyin/ClipboardPanelCompat;->hide()Z

    .line 151
    return-void

    .line 153
    :cond_1
    invoke-static {p0}, Lcom/google/android/inputmethod/pinyin/SensitiveClipboardCompat;->isPasswordEditor(Landroid/view/inputmethod/EditorInfo;)Z

    move-result p0

    .line 154
    sget-boolean v0, Lcom/google/android/inputmethod/pinyin/ClipboardPanelCompat;->masked:Z

    if-eq p0, v0, :cond_2

    .line 155
    sput-boolean p0, Lcom/google/android/inputmethod/pinyin/ClipboardPanelCompat;->masked:Z

    .line 156
    sget-object p0, Lcom/google/android/inputmethod/pinyin/ClipboardPanelCompat;->revealed:Ljava/util/Set;

    invoke-interface {p0}, Ljava/util/Set;->clear()V

    .line 158
    :cond_2
    return-void
.end method

.method private static performSystemTap(Landroid/view/View;)V
    .locals 2

    .line 605
    const/4 v0, 0x3

    const/4 v1, 0x1

    invoke-virtual {p0, v0, v1}, Landroid/view/View;->performHapticFeedback(II)Z

    .line 607
    return-void
.end method

.method private static playKeyFeedback(Landroid/view/View;)V
    .locals 6

    .line 575
    invoke-virtual {p0}, Landroid/view/View;->getContext()Landroid/content/Context;

    move-result-object v0

    .line 576
    nop

    .line 577
    invoke-static {v0}, Lcom/google/android/inputmethod/pinyin/ClipboardPanelCompat;->isUserLocked(Landroid/content/Context;)Z

    move-result v1

    const/4 v2, 0x0

    if-nez v1, :cond_0

    .line 578
    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    .line 579
    invoke-virtual {v0}, Landroid/content/Context;->getPackageName()Ljava/lang/String;

    move-result-object v3

    invoke-virtual {v1, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    const-string v3, "_preferences"

    invoke-virtual {v1, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    .line 578
    invoke-virtual {v0, v1, v2}, Landroid/content/Context;->getSharedPreferences(Ljava/lang/String;I)Landroid/content/SharedPreferences;

    move-result-object v1

    goto :goto_0

    .line 577
    :cond_0
    const/4 v1, 0x0

    .line 581
    :goto_0
    const-string v3, "enable_sound_on_keypress"

    invoke-static {v1, v3, v2}, Lcom/google/android/inputmethod/pinyin/ClipboardPanelCompat;->getBoolean(Landroid/content/SharedPreferences;Ljava/lang/String;Z)Z

    move-result v3

    if-eqz v3, :cond_1

    .line 582
    const-string v3, "audio"

    invoke-virtual {v0, v3}, Landroid/content/Context;->getSystemService(Ljava/lang/String;)Ljava/lang/Object;

    move-result-object v3

    check-cast v3, Landroid/media/AudioManager;

    .line 583
    if-eqz v3, :cond_1

    .line 584
    invoke-static {v0, v1}, Lcom/google/android/inputmethod/pinyin/ClipboardPanelCompat;->soundVolume(Landroid/content/Context;Landroid/content/SharedPreferences;)F

    move-result v4

    invoke-virtual {v3, v2, v4}, Landroid/media/AudioManager;->playSoundEffect(IF)V

    .line 587
    :cond_1
    const-string v3, "enable_vibrate_on_keypress"

    const/4 v4, 0x1

    invoke-static {v1, v3, v4}, Lcom/google/android/inputmethod/pinyin/ClipboardPanelCompat;->getBoolean(Landroid/content/SharedPreferences;Ljava/lang/String;Z)Z

    move-result v3

    if-nez v3, :cond_2

    return-void

    .line 588
    :cond_2
    invoke-static {v0}, Lcom/google/android/inputmethod/pinyin/ClipboardPanelCompat;->defaultVibrationDuration(Landroid/content/Context;)I

    move-result v3

    .line 589
    invoke-static {v0, v1, v3}, Lcom/google/android/inputmethod/pinyin/ClipboardPanelCompat;->vibrationDuration(Landroid/content/Context;Landroid/content/SharedPreferences;I)I

    move-result v1

    .line 590
    if-eq v1, v3, :cond_3

    const/4 v2, 0x1

    .line 591
    :cond_3
    sget v4, Landroid/os/Build$VERSION;->SDK_INT:I

    const/16 v5, 0x1a

    if-ge v4, v5, :cond_4

    if-nez v2, :cond_4

    return-void

    .line 592
    :cond_4
    const-string v4, "vibrator"

    invoke-virtual {v0, v4}, Landroid/content/Context;->getSystemService(Ljava/lang/String;)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Landroid/os/Vibrator;

    .line 593
    if-nez v0, :cond_5

    .line 594
    invoke-static {p0}, Lcom/google/android/inputmethod/pinyin/ClipboardPanelCompat;->performSystemTap(Landroid/view/View;)V

    .line 595
    return-void

    .line 597
    :cond_5
    const/4 v4, -0x1

    if-ne v3, v4, :cond_6

    if-nez v2, :cond_6

    .line 598
    invoke-static {p0}, Lcom/google/android/inputmethod/pinyin/ClipboardPanelCompat;->performSystemTap(Landroid/view/View;)V

    goto :goto_1

    .line 599
    :cond_6
    if-lez v1, :cond_7

    .line 600
    int-to-long v1, v1

    invoke-virtual {v0, v1, v2}, Landroid/os/Vibrator;->vibrate(J)V

    .line 602
    :cond_7
    :goto_1
    return-void
.end method

.method private static rebuildHeader(Landroid/content/Context;)V
    .locals 11

    .line 438
    sget-object v0, Lcom/google/android/inputmethod/pinyin/ClipboardPanelCompat;->header:Landroid/widget/FrameLayout;

    invoke-virtual {v0}, Landroid/widget/FrameLayout;->removeAllViews()V

    .line 439
    new-instance v0, Landroid/widget/LinearLayout;

    invoke-direct {v0, p0}, Landroid/widget/LinearLayout;-><init>(Landroid/content/Context;)V

    .line 440
    const/4 v1, 0x0

    invoke-virtual {v0, v1}, Landroid/widget/LinearLayout;->setOrientation(I)V

    .line 441
    const/16 v2, 0x10

    invoke-virtual {v0, v2}, Landroid/widget/LinearLayout;->setGravity(I)V

    .line 442
    new-instance v3, Landroid/widget/FrameLayout$LayoutParams;

    const/4 v4, -0x2

    invoke-direct {v3, v4, v4}, Landroid/widget/FrameLayout$LayoutParams;-><init>(II)V

    .line 444
    const v5, 0x800013

    iput v5, v3, Landroid/widget/FrameLayout$LayoutParams;->gravity:I

    .line 445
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

    .line 446
    sget-object v5, Lcom/google/android/inputmethod/pinyin/ClipboardPanelCompat;->header:Landroid/widget/FrameLayout;

    invoke-virtual {v5, v0, v3}, Landroid/widget/FrameLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    .line 448
    sget-boolean v3, Lcom/google/android/inputmethod/pinyin/ClipboardPanelCompat;->deleteMode:Z

    const/high16 v5, 0x40c00000    # 6.0f

    const v6, 0x800015

    const/16 v7, 0xa

    const/16 v8, 0x28

    const/high16 v9, 0x42200000    # 40.0f

    if-eqz v3, :cond_2

    .line 449
    nop

    .line 450
    invoke-static {p0}, Lcom/google/android/inputmethod/pinyin/ClipboardPanelCompat;->textColor(Landroid/content/Context;)I

    move-result v3

    .line 449
    const-string v10, "ic_clipboard_panel_back"

    invoke-static {p0, v10, v3, v8, v7}, Lcom/google/android/inputmethod/pinyin/ClipboardPanelCompat;->iconButton(Landroid/content/Context;Ljava/lang/String;III)Landroid/widget/ImageButton;

    move-result-object v3

    .line 451
    new-instance v7, Lcom/google/android/inputmethod/pinyin/ClipboardPanelCompat$5;

    invoke-direct {v7}, Lcom/google/android/inputmethod/pinyin/ClipboardPanelCompat$5;-><init>()V

    invoke-static {v3, v7}, Lcom/google/android/inputmethod/pinyin/ClipboardPanelCompat;->bindClick(Landroid/view/View;Landroid/view/View$OnClickListener;)V

    .line 456
    new-instance v7, Landroid/widget/LinearLayout$LayoutParams;

    invoke-static {p0, v9}, Lcom/google/android/inputmethod/pinyin/ClipboardPanelCompat;->dp(Landroid/content/Context;F)I

    move-result v8

    invoke-static {p0, v9}, Lcom/google/android/inputmethod/pinyin/ClipboardPanelCompat;->dp(Landroid/content/Context;F)I

    move-result v9

    invoke-direct {v7, v8, v9}, Landroid/widget/LinearLayout$LayoutParams;-><init>(II)V

    invoke-virtual {v0, v3, v7}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    .line 457
    sget-object v3, Lcom/google/android/inputmethod/pinyin/ClipboardPanelCompat;->selected:Ljava/util/Set;

    .line 458
    invoke-interface {v3}, Ljava/util/Set;->size()I

    move-result v3

    const-string v7, "clipboard_panel_selected_count"

    invoke-static {p0, v7, v3}, Lcom/google/android/inputmethod/pinyin/ClipboardPanelCompat;->formatted(Landroid/content/Context;Ljava/lang/String;I)Ljava/lang/String;

    move-result-object v3

    .line 457
    invoke-static {p0, v3}, Lcom/google/android/inputmethod/pinyin/ClipboardPanelCompat;->headerTitle(Landroid/content/Context;Ljava/lang/String;)Landroid/widget/TextView;

    move-result-object v3

    invoke-virtual {v0, v3}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V

    .line 460
    new-instance v0, Landroid/widget/LinearLayout;

    invoke-direct {v0, p0}, Landroid/widget/LinearLayout;-><init>(Landroid/content/Context;)V

    .line 461
    invoke-virtual {v0, v1}, Landroid/widget/LinearLayout;->setOrientation(I)V

    .line 462
    invoke-virtual {v0, v2}, Landroid/widget/LinearLayout;->setGravity(I)V

    .line 464
    const-string v1, "clipboard_panel_clear_all"

    invoke-static {p0, v1}, Lcom/google/android/inputmethod/pinyin/ClipboardPanelCompat;->text(Landroid/content/Context;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v1

    .line 465
    invoke-static {p0}, Lcom/google/android/inputmethod/pinyin/ClipboardPanelCompat;->secondaryColor(Landroid/content/Context;)I

    move-result v2

    .line 464
    invoke-static {p0, v1, v2}, Lcom/google/android/inputmethod/pinyin/ClipboardPanelCompat;->headerText(Landroid/content/Context;Ljava/lang/String;I)Landroid/widget/TextView;

    move-result-object v1

    .line 466
    new-instance v2, Lcom/google/android/inputmethod/pinyin/ClipboardPanelCompat$6;

    invoke-direct {v2}, Lcom/google/android/inputmethod/pinyin/ClipboardPanelCompat$6;-><init>()V

    invoke-static {v1, v2}, Lcom/google/android/inputmethod/pinyin/ClipboardPanelCompat;->bindClick(Landroid/view/View;Landroid/view/View$OnClickListener;)V

    .line 471
    invoke-virtual {v0, v1}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V

    .line 473
    const-string v1, "clipboard_panel_done"

    invoke-static {p0, v1}, Lcom/google/android/inputmethod/pinyin/ClipboardPanelCompat;->text(Landroid/content/Context;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v1

    .line 474
    invoke-static {p0}, Lcom/google/android/inputmethod/pinyin/ClipboardPanelCompat;->textColor(Landroid/content/Context;)I

    move-result v2

    .line 473
    invoke-static {p0, v1, v2}, Lcom/google/android/inputmethod/pinyin/ClipboardPanelCompat;->headerText(Landroid/content/Context;Ljava/lang/String;I)Landroid/widget/TextView;

    move-result-object v1

    .line 475
    sget-object v2, Lcom/google/android/inputmethod/pinyin/ClipboardPanelCompat;->selected:Ljava/util/Set;

    invoke-interface {v2}, Ljava/util/Set;->isEmpty()Z

    move-result v2

    xor-int/lit8 v2, v2, 0x1

    invoke-virtual {v1, v2}, Landroid/widget/TextView;->setEnabled(Z)V

    .line 476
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

    .line 477
    new-instance v2, Lcom/google/android/inputmethod/pinyin/ClipboardPanelCompat$7;

    invoke-direct {v2}, Lcom/google/android/inputmethod/pinyin/ClipboardPanelCompat$7;-><init>()V

    invoke-static {v1, v2}, Lcom/google/android/inputmethod/pinyin/ClipboardPanelCompat;->bindClick(Landroid/view/View;Landroid/view/View$OnClickListener;)V

    .line 486
    invoke-virtual {v0, v1}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V

    .line 488
    new-instance v1, Landroid/widget/FrameLayout$LayoutParams;

    invoke-direct {v1, v4, v4}, Landroid/widget/FrameLayout$LayoutParams;-><init>(II)V

    .line 490
    iput v6, v1, Landroid/widget/FrameLayout$LayoutParams;->gravity:I

    .line 491
    invoke-static {p0, v5}, Lcom/google/android/inputmethod/pinyin/ClipboardPanelCompat;->dp(Landroid/content/Context;F)I

    move-result p0

    iput p0, v1, Landroid/widget/FrameLayout$LayoutParams;->rightMargin:I

    .line 492
    sget-object p0, Lcom/google/android/inputmethod/pinyin/ClipboardPanelCompat;->header:Landroid/widget/FrameLayout;

    invoke-virtual {p0, v0, v1}, Landroid/widget/FrameLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    .line 493
    return-void

    .line 496
    :cond_2
    const-string v1, "ic_access_point_clipboard"

    invoke-static {p0}, Lcom/google/android/inputmethod/pinyin/ClipboardPanelCompat;->secondaryColor(Landroid/content/Context;)I

    move-result v2

    invoke-static {p0, v1, v2}, Lcom/google/android/inputmethod/pinyin/ClipboardPanelCompat;->iconView(Landroid/content/Context;Ljava/lang/String;I)Landroid/widget/ImageView;

    move-result-object v1

    .line 497
    new-instance v2, Landroid/widget/LinearLayout$LayoutParams;

    .line 498
    const/high16 v3, 0x41a00000    # 20.0f

    invoke-static {p0, v3}, Lcom/google/android/inputmethod/pinyin/ClipboardPanelCompat;->dp(Landroid/content/Context;F)I

    move-result v4

    invoke-static {p0, v3}, Lcom/google/android/inputmethod/pinyin/ClipboardPanelCompat;->dp(Landroid/content/Context;F)I

    move-result v3

    invoke-direct {v2, v4, v3}, Landroid/widget/LinearLayout$LayoutParams;-><init>(II)V

    .line 499
    const/high16 v3, 0x41200000    # 10.0f

    invoke-static {p0, v3}, Lcom/google/android/inputmethod/pinyin/ClipboardPanelCompat;->dp(Landroid/content/Context;F)I

    move-result v3

    invoke-virtual {v2, v3}, Landroid/widget/LinearLayout$LayoutParams;->setMarginEnd(I)V

    .line 500
    invoke-virtual {v0, v1, v2}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    .line 501
    const-string v1, "clipboard_panel_title"

    invoke-static {p0, v1}, Lcom/google/android/inputmethod/pinyin/ClipboardPanelCompat;->text(Landroid/content/Context;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v1

    invoke-static {p0, v1}, Lcom/google/android/inputmethod/pinyin/ClipboardPanelCompat;->headerTitle(Landroid/content/Context;Ljava/lang/String;)Landroid/widget/TextView;

    move-result-object v1

    invoke-virtual {v0, v1}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V

    .line 503
    nop

    .line 504
    invoke-static {p0}, Lcom/google/android/inputmethod/pinyin/ClipboardPanelCompat;->secondaryColor(Landroid/content/Context;)I

    move-result v0

    .line 503
    const-string v1, "ic_clipboard_panel_trash"

    invoke-static {p0, v1, v0, v8, v7}, Lcom/google/android/inputmethod/pinyin/ClipboardPanelCompat;->iconButton(Landroid/content/Context;Ljava/lang/String;III)Landroid/widget/ImageButton;

    move-result-object v0

    .line 505
    new-instance v1, Lcom/google/android/inputmethod/pinyin/ClipboardPanelCompat$8;

    invoke-direct {v1}, Lcom/google/android/inputmethod/pinyin/ClipboardPanelCompat$8;-><init>()V

    invoke-static {v0, v1}, Lcom/google/android/inputmethod/pinyin/ClipboardPanelCompat;->bindClick(Landroid/view/View;Landroid/view/View$OnClickListener;)V

    .line 514
    new-instance v1, Landroid/widget/FrameLayout$LayoutParams;

    .line 515
    invoke-static {p0, v9}, Lcom/google/android/inputmethod/pinyin/ClipboardPanelCompat;->dp(Landroid/content/Context;F)I

    move-result v2

    invoke-static {p0, v9}, Lcom/google/android/inputmethod/pinyin/ClipboardPanelCompat;->dp(Landroid/content/Context;F)I

    move-result v3

    invoke-direct {v1, v2, v3}, Landroid/widget/FrameLayout$LayoutParams;-><init>(II)V

    .line 516
    iput v6, v1, Landroid/widget/FrameLayout$LayoutParams;->gravity:I

    .line 517
    const/high16 v2, 0x42480000    # 50.0f

    invoke-static {p0, v2}, Lcom/google/android/inputmethod/pinyin/ClipboardPanelCompat;->dp(Landroid/content/Context;F)I

    move-result v2

    iput v2, v1, Landroid/widget/FrameLayout$LayoutParams;->rightMargin:I

    .line 518
    sget-object v2, Lcom/google/android/inputmethod/pinyin/ClipboardPanelCompat;->header:Landroid/widget/FrameLayout;

    invoke-virtual {v2, v0, v1}, Landroid/widget/FrameLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    .line 520
    nop

    .line 521
    invoke-static {p0}, Lcom/google/android/inputmethod/pinyin/ClipboardPanelCompat;->textColor(Landroid/content/Context;)I

    move-result v1

    .line 520
    const-string v2, "ic_clipboard_panel_close"

    invoke-static {p0, v2, v1, v8, v7}, Lcom/google/android/inputmethod/pinyin/ClipboardPanelCompat;->iconButton(Landroid/content/Context;Ljava/lang/String;III)Landroid/widget/ImageButton;

    move-result-object v1

    .line 522
    new-instance v2, Lcom/google/android/inputmethod/pinyin/ClipboardPanelCompat$9;

    invoke-direct {v2}, Lcom/google/android/inputmethod/pinyin/ClipboardPanelCompat$9;-><init>()V

    invoke-static {v1, v2}, Lcom/google/android/inputmethod/pinyin/ClipboardPanelCompat;->bindClick(Landroid/view/View;Landroid/view/View$OnClickListener;)V

    .line 527
    new-instance v2, Landroid/widget/FrameLayout$LayoutParams;

    .line 528
    invoke-static {p0, v9}, Lcom/google/android/inputmethod/pinyin/ClipboardPanelCompat;->dp(Landroid/content/Context;F)I

    move-result v3

    invoke-static {p0, v9}, Lcom/google/android/inputmethod/pinyin/ClipboardPanelCompat;->dp(Landroid/content/Context;F)I

    move-result v4

    invoke-direct {v2, v3, v4}, Landroid/widget/FrameLayout$LayoutParams;-><init>(II)V

    .line 529
    iput v6, v2, Landroid/widget/FrameLayout$LayoutParams;->gravity:I

    .line 530
    invoke-static {p0, v5}, Lcom/google/android/inputmethod/pinyin/ClipboardPanelCompat;->dp(Landroid/content/Context;F)I

    move-result p0

    iput p0, v2, Landroid/widget/FrameLayout$LayoutParams;->rightMargin:I

    .line 531
    sget-object p0, Lcom/google/android/inputmethod/pinyin/ClipboardPanelCompat;->header:Landroid/widget/FrameLayout;

    invoke-virtual {p0, v1, v2}, Landroid/widget/FrameLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    .line 532
    invoke-static {v1, v0}, Lcom/google/android/inputmethod/pinyin/ClipboardPanelCompat;->alignHeaderTrailing(Landroid/view/View;Landroid/view/View;)V

    .line 533
    return-void
.end method

.method private static refresh(Landroid/content/Context;)V
    .locals 8

    .line 381
    sget-object v0, Lcom/google/android/inputmethod/pinyin/ClipboardPanelCompat;->listContainer:Landroid/widget/LinearLayout;

    if-eqz v0, :cond_d

    sget-object v0, Lcom/google/android/inputmethod/pinyin/ClipboardPanelCompat;->header:Landroid/widget/FrameLayout;

    if-eqz v0, :cond_d

    sget-object v0, Lcom/google/android/inputmethod/pinyin/ClipboardPanelCompat;->emptyView:Landroid/view/View;

    if-nez v0, :cond_0

    goto/16 :goto_4

    .line 382
    :cond_0
    invoke-static {}, Lcom/google/android/inputmethod/pinyin/ClipboardPanelCompat;->service()Landroid/inputmethodservice/InputMethodService;

    move-result-object v0

    .line 383
    if-eqz v0, :cond_1

    .line 384
    nop

    .line 385
    invoke-virtual {v0}, Landroid/inputmethodservice/InputMethodService;->getCurrentInputEditorInfo()Landroid/view/inputmethod/EditorInfo;

    move-result-object v0

    .line 384
    invoke-static {v0}, Lcom/google/android/inputmethod/pinyin/SensitiveClipboardCompat;->isPasswordEditor(Landroid/view/inputmethod/EditorInfo;)Z

    move-result v0

    .line 386
    sget-boolean v1, Lcom/google/android/inputmethod/pinyin/ClipboardPanelCompat;->masked:Z

    if-eq v0, v1, :cond_1

    .line 387
    sput-boolean v0, Lcom/google/android/inputmethod/pinyin/ClipboardPanelCompat;->masked:Z

    .line 388
    sget-object v0, Lcom/google/android/inputmethod/pinyin/ClipboardPanelCompat;->revealed:Ljava/util/Set;

    invoke-interface {v0}, Ljava/util/Set;->clear()V

    .line 391
    :cond_1
    const/4 v0, 0x0

    sput-boolean v0, Lcom/google/android/inputmethod/pinyin/ClipboardPanelCompat;->confirmingClear:Z

    .line 392
    invoke-static {}, Lcom/google/android/inputmethod/pinyin/ClipboardHistoryCompat;->snapshot()Ljava/util/List;

    move-result-object v1

    .line 393
    new-instance v2, Ljava/util/HashSet;

    invoke-direct {v2}, Ljava/util/HashSet;-><init>()V

    .line 394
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

    .line 395
    :cond_2
    sget-object v3, Lcom/google/android/inputmethod/pinyin/ClipboardPanelCompat;->selected:Ljava/util/Set;

    invoke-interface {v3, v2}, Ljava/util/Set;->retainAll(Ljava/util/Collection;)Z

    .line 396
    sget-object v3, Lcom/google/android/inputmethod/pinyin/ClipboardPanelCompat;->revealed:Ljava/util/Set;

    invoke-interface {v3, v2}, Ljava/util/Set;->retainAll(Ljava/util/Collection;)Z

    .line 397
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

    .line 398
    sput-wide v5, Lcom/google/android/inputmethod/pinyin/ClipboardPanelCompat;->menuEntryId:J

    .line 400
    :cond_3
    invoke-interface {v1}, Ljava/util/List;->isEmpty()Z

    move-result v2

    .line 401
    if-eqz v2, :cond_4

    .line 402
    sput-boolean v0, Lcom/google/android/inputmethod/pinyin/ClipboardPanelCompat;->deleteMode:Z

    .line 403
    sget-object v3, Lcom/google/android/inputmethod/pinyin/ClipboardPanelCompat;->selected:Ljava/util/Set;

    invoke-interface {v3}, Ljava/util/Set;->clear()V

    .line 404
    sput-wide v5, Lcom/google/android/inputmethod/pinyin/ClipboardPanelCompat;->menuEntryId:J

    .line 406
    :cond_4
    sget-object v3, Lcom/google/android/inputmethod/pinyin/ClipboardPanelCompat;->listScroll:Landroid/widget/ScrollView;

    if-eqz v3, :cond_5

    sget-object v3, Lcom/google/android/inputmethod/pinyin/ClipboardPanelCompat;->listScroll:Landroid/widget/ScrollView;

    invoke-virtual {v3}, Landroid/widget/ScrollView;->getScrollY()I

    move-result v3

    goto :goto_1

    :cond_5
    const/4 v3, 0x0

    .line 407
    :goto_1
    invoke-static {p0}, Lcom/google/android/inputmethod/pinyin/ClipboardPanelCompat;->rebuildHeader(Landroid/content/Context;)V

    .line 408
    sget-object v4, Lcom/google/android/inputmethod/pinyin/ClipboardPanelCompat;->overlay:Landroid/widget/FrameLayout;

    if-eqz v4, :cond_6

    sget-object v4, Lcom/google/android/inputmethod/pinyin/ClipboardPanelCompat;->overlay:Landroid/widget/FrameLayout;

    invoke-virtual {v4}, Landroid/widget/FrameLayout;->removeAllViews()V

    .line 409
    :cond_6
    const/4 v4, 0x0

    sput-object v4, Lcom/google/android/inputmethod/pinyin/ClipboardPanelCompat;->pendingMenuAnchor:Landroid/view/View;

    .line 410
    sput-object v4, Lcom/google/android/inputmethod/pinyin/ClipboardPanelCompat;->pendingMenuEntry:Lcom/google/android/inputmethod/pinyin/ClipboardHistoryCompat$Entry;

    .line 411
    sget-object v5, Lcom/google/android/inputmethod/pinyin/ClipboardPanelCompat;->listContainer:Landroid/widget/LinearLayout;

    invoke-virtual {v5}, Landroid/widget/LinearLayout;->removeAllViews()V

    .line 412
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

    .line 413
    :cond_8
    sget-object v5, Lcom/google/android/inputmethod/pinyin/ClipboardPanelCompat;->emptyView:Landroid/view/View;

    if-eqz v2, :cond_9

    goto :goto_3

    :cond_9
    const/16 v0, 0x8

    :goto_3
    invoke-virtual {v5, v0}, Landroid/view/View;->setVisibility(I)V

    .line 414
    if-eqz v2, :cond_a

    return-void

    .line 415
    :cond_a
    invoke-static {p0, v1}, Lcom/google/android/inputmethod/pinyin/ClipboardPanelCompat;->buildSections(Landroid/content/Context;Ljava/util/List;)V

    .line 416
    sget-object v0, Lcom/google/android/inputmethod/pinyin/ClipboardPanelCompat;->listScroll:Landroid/widget/ScrollView;

    if-eqz v0, :cond_b

    if-lez v3, :cond_b

    .line 417
    sget-object v0, Lcom/google/android/inputmethod/pinyin/ClipboardPanelCompat;->listScroll:Landroid/widget/ScrollView;

    new-instance v1, Lcom/google/android/inputmethod/pinyin/ClipboardPanelCompat$3;

    invoke-direct {v1, v3}, Lcom/google/android/inputmethod/pinyin/ClipboardPanelCompat$3;-><init>(I)V

    invoke-virtual {v0, v1}, Landroid/widget/ScrollView;->post(Ljava/lang/Runnable;)Z

    .line 423
    :cond_b
    sget-object v0, Lcom/google/android/inputmethod/pinyin/ClipboardPanelCompat;->pendingMenuAnchor:Landroid/view/View;

    .line 424
    sget-object v1, Lcom/google/android/inputmethod/pinyin/ClipboardPanelCompat;->pendingMenuEntry:Lcom/google/android/inputmethod/pinyin/ClipboardHistoryCompat$Entry;

    .line 425
    sput-object v4, Lcom/google/android/inputmethod/pinyin/ClipboardPanelCompat;->pendingMenuAnchor:Landroid/view/View;

    .line 426
    sput-object v4, Lcom/google/android/inputmethod/pinyin/ClipboardPanelCompat;->pendingMenuEntry:Lcom/google/android/inputmethod/pinyin/ClipboardHistoryCompat$Entry;

    .line 427
    if-eqz v0, :cond_c

    if-eqz v1, :cond_c

    sget-boolean v2, Lcom/google/android/inputmethod/pinyin/ClipboardPanelCompat;->deleteMode:Z

    if-nez v2, :cond_c

    .line 428
    nop

    .line 429
    new-instance v2, Lcom/google/android/inputmethod/pinyin/ClipboardPanelCompat$4;

    invoke-direct {v2, p0, v0, v1}, Lcom/google/android/inputmethod/pinyin/ClipboardPanelCompat$4;-><init>(Landroid/content/Context;Landroid/view/View;Lcom/google/android/inputmethod/pinyin/ClipboardHistoryCompat$Entry;)V

    invoke-virtual {v0, v2}, Landroid/view/View;->post(Ljava/lang/Runnable;)Z

    .line 435
    :cond_c
    return-void

    .line 381
    :cond_d
    :goto_4
    return-void
.end method

.method private static removePanel()V
    .locals 5

    .line 254
    sget-object v0, Lcom/google/android/inputmethod/pinyin/ClipboardPanelCompat;->trackedArea:Landroid/view/View;

    if-eqz v0, :cond_0

    sget-object v0, Lcom/google/android/inputmethod/pinyin/ClipboardPanelCompat;->areaLayoutListener:Landroid/view/View$OnLayoutChangeListener;

    if-eqz v0, :cond_0

    .line 255
    sget-object v0, Lcom/google/android/inputmethod/pinyin/ClipboardPanelCompat;->trackedArea:Landroid/view/View;

    sget-object v1, Lcom/google/android/inputmethod/pinyin/ClipboardPanelCompat;->areaLayoutListener:Landroid/view/View$OnLayoutChangeListener;

    invoke-virtual {v0, v1}, Landroid/view/View;->removeOnLayoutChangeListener(Landroid/view/View$OnLayoutChangeListener;)V

    .line 257
    :cond_0
    const/4 v0, 0x0

    sput-object v0, Lcom/google/android/inputmethod/pinyin/ClipboardPanelCompat;->trackedArea:Landroid/view/View;

    .line 258
    sget-object v1, Lcom/google/android/inputmethod/pinyin/ClipboardPanelCompat;->panel:Landroid/view/View;

    if-eqz v1, :cond_1

    sget-object v1, Lcom/google/android/inputmethod/pinyin/ClipboardPanelCompat;->host:Landroid/view/View;

    if-eqz v1, :cond_1

    sget-object v1, Lcom/google/android/inputmethod/pinyin/ClipboardPanelCompat;->panel:Landroid/view/View;

    invoke-virtual {v1}, Landroid/view/View;->getParent()Landroid/view/ViewParent;

    move-result-object v1

    sget-object v2, Lcom/google/android/inputmethod/pinyin/ClipboardPanelCompat;->host:Landroid/view/View;

    if-ne v1, v2, :cond_1

    .line 259
    sget-object v1, Lcom/google/android/inputmethod/pinyin/ClipboardPanelCompat;->host:Landroid/view/View;

    check-cast v1, Landroid/view/ViewGroup;

    sget-object v2, Lcom/google/android/inputmethod/pinyin/ClipboardPanelCompat;->panel:Landroid/view/View;

    invoke-virtual {v1, v2}, Landroid/view/ViewGroup;->removeView(Landroid/view/View;)V

    .line 261
    :cond_1
    sput-object v0, Lcom/google/android/inputmethod/pinyin/ClipboardPanelCompat;->panel:Landroid/view/View;

    .line 262
    sput-object v0, Lcom/google/android/inputmethod/pinyin/ClipboardPanelCompat;->host:Landroid/view/View;

    .line 263
    sput-object v0, Lcom/google/android/inputmethod/pinyin/ClipboardPanelCompat;->overlay:Landroid/widget/FrameLayout;

    .line 264
    sput-object v0, Lcom/google/android/inputmethod/pinyin/ClipboardPanelCompat;->header:Landroid/widget/FrameLayout;

    .line 265
    sput-object v0, Lcom/google/android/inputmethod/pinyin/ClipboardPanelCompat;->listContainer:Landroid/widget/LinearLayout;

    .line 266
    sput-object v0, Lcom/google/android/inputmethod/pinyin/ClipboardPanelCompat;->listScroll:Landroid/widget/ScrollView;

    .line 267
    sput-object v0, Lcom/google/android/inputmethod/pinyin/ClipboardPanelCompat;->emptyView:Landroid/view/View;

    .line 268
    const-wide/16 v1, 0x0

    sput-wide v1, Lcom/google/android/inputmethod/pinyin/ClipboardPanelCompat;->menuEntryId:J

    .line 269
    const/4 v1, 0x0

    sput-boolean v1, Lcom/google/android/inputmethod/pinyin/ClipboardPanelCompat;->deleteMode:Z

    .line 270
    sput-boolean v1, Lcom/google/android/inputmethod/pinyin/ClipboardPanelCompat;->confirmingClear:Z

    .line 271
    sget-object v2, Lcom/google/android/inputmethod/pinyin/ClipboardPanelCompat;->selected:Ljava/util/Set;

    invoke-interface {v2}, Ljava/util/Set;->clear()V

    .line 272
    sget-object v2, Lcom/google/android/inputmethod/pinyin/ClipboardPanelCompat;->revealed:Ljava/util/Set;

    invoke-interface {v2}, Ljava/util/Set;->clear()V

    .line 273
    sput-object v0, Lcom/google/android/inputmethod/pinyin/ClipboardPanelCompat;->pendingMenuAnchor:Landroid/view/View;

    .line 274
    sput-object v0, Lcom/google/android/inputmethod/pinyin/ClipboardPanelCompat;->pendingMenuEntry:Lcom/google/android/inputmethod/pinyin/ClipboardHistoryCompat$Entry;

    .line 275
    sget-object v2, Lcom/google/android/inputmethod/pinyin/ClipboardPanelCompat;->hiddenAutofillHost:Landroid/view/View;

    if-eqz v2, :cond_2

    .line 277
    :try_start_0
    sget-object v2, Lcom/google/android/inputmethod/pinyin/ClipboardPanelCompat;->hiddenAutofillHost:Landroid/view/View;

    sget v3, Lcom/google/android/inputmethod/pinyin/ClipboardPanelCompat;->hiddenAutofillVisibility:I

    invoke-virtual {v2, v3}, Landroid/view/View;->setVisibility(I)V
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    .line 280
    goto :goto_0

    .line 278
    :catchall_0
    move-exception v2

    .line 279
    const-string v3, "ClipboardPanel"

    const-string v4, "restore autofill host failed"

    invoke-static {v3, v4, v2}, Landroid/util/Log;->w(Ljava/lang/String;Ljava/lang/String;Ljava/lang/Throwable;)I

    .line 281
    :goto_0
    sput-object v0, Lcom/google/android/inputmethod/pinyin/ClipboardPanelCompat;->hiddenAutofillHost:Landroid/view/View;

    .line 283
    :cond_2
    sput-object v0, Lcom/google/android/inputmethod/pinyin/ClipboardPanelCompat;->colorContext:Landroid/content/Context;

    .line 284
    sput v1, Lcom/google/android/inputmethod/pinyin/ClipboardPanelCompat;->cachedTextColor:I

    .line 285
    return-void
.end method

.method private static sampleSurface(Landroid/graphics/drawable/Drawable;I)I
    .locals 4

    .line 1337
    :try_start_0
    instance-of v0, p0, Landroid/graphics/drawable/ColorDrawable;

    if-eqz v0, :cond_0

    .line 1338
    check-cast p0, Landroid/graphics/drawable/ColorDrawable;

    invoke-virtual {p0}, Landroid/graphics/drawable/ColorDrawable;->getColor()I

    move-result p0

    return p0

    .line 1340
    :cond_0
    if-eqz p0, :cond_1

    .line 1341
    sget-object v0, Landroid/graphics/Bitmap$Config;->ARGB_8888:Landroid/graphics/Bitmap$Config;

    const/4 v1, 0x4

    invoke-static {v1, v1, v0}, Landroid/graphics/Bitmap;->createBitmap(IILandroid/graphics/Bitmap$Config;)Landroid/graphics/Bitmap;

    move-result-object v0

    .line 1342
    new-instance v2, Landroid/graphics/Canvas;

    invoke-direct {v2, v0}, Landroid/graphics/Canvas;-><init>(Landroid/graphics/Bitmap;)V

    .line 1343
    const/4 v3, 0x0

    invoke-virtual {p0, v3, v3, v1, v1}, Landroid/graphics/drawable/Drawable;->setBounds(IIII)V

    .line 1344
    invoke-virtual {p0, v2}, Landroid/graphics/drawable/Drawable;->draw(Landroid/graphics/Canvas;)V

    .line 1345
    const/4 p0, 0x2

    invoke-virtual {v0, p0, p0}, Landroid/graphics/Bitmap;->getPixel(II)I

    move-result p0

    .line 1346
    invoke-virtual {v0}, Landroid/graphics/Bitmap;->recycle()V
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    .line 1347
    return p0

    .line 1350
    :cond_1
    goto :goto_0

    .line 1349
    :catchall_0
    move-exception p0

    .line 1351
    :goto_0
    return p1
.end method

.method private static secondaryColor(Landroid/content/Context;)I
    .locals 1

    .line 1307
    invoke-static {p0}, Lcom/google/android/inputmethod/pinyin/ClipboardPanelCompat;->textColor(Landroid/content/Context;)I

    move-result p0

    const v0, 0x3f333333    # 0.7f

    invoke-static {p0, v0}, Lcom/google/android/inputmethod/pinyin/ClipboardPanelCompat;->withAlpha(IF)I

    move-result p0

    return p0
.end method

.method private static service()Landroid/inputmethodservice/InputMethodService;
    .locals 1

    .line 130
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

    .line 161
    invoke-static {}, Lcom/google/android/inputmethod/pinyin/ClipboardPanelCompat;->service()Landroid/inputmethodservice/InputMethodService;

    move-result-object v0

    .line 162
    const/4 v1, 0x0

    if-nez v0, :cond_0

    return v1

    .line 163
    :cond_0
    invoke-virtual {v0}, Landroid/inputmethodservice/InputMethodService;->getWindow()Landroid/app/Dialog;

    move-result-object v2

    .line 164
    if-eqz v2, :cond_c

    invoke-virtual {v2}, Landroid/app/Dialog;->getWindow()Landroid/view/Window;

    move-result-object v3

    if-nez v3, :cond_1

    goto/16 :goto_4

    .line 165
    :cond_1
    invoke-virtual {v2}, Landroid/app/Dialog;->getWindow()Landroid/view/Window;

    move-result-object v2

    invoke-virtual {v2}, Landroid/view/Window;->getDecorView()Landroid/view/View;

    move-result-object v2

    .line 166
    if-nez v2, :cond_2

    return v1

    .line 167
    :cond_2
    invoke-static {v2}, Lcom/google/android/inputmethod/pinyin/ClipboardPanelCompat;->findKeyboardArea(Landroid/view/View;)Landroid/view/View;

    move-result-object v3

    .line 168
    if-eqz v3, :cond_b

    instance-of v4, v3, Landroid/view/ViewGroup;

    if-nez v4, :cond_3

    goto/16 :goto_3

    .line 169
    :cond_3
    invoke-virtual {v0}, Landroid/inputmethodservice/InputMethodService;->getCurrentInputConnection()Landroid/view/inputmethod/InputConnection;

    move-result-object v4

    .line 170
    invoke-virtual {v0}, Landroid/inputmethodservice/InputMethodService;->getCurrentInputEditorInfo()Landroid/view/inputmethod/EditorInfo;

    move-result-object v5

    invoke-static {v5}, Lcom/google/android/inputmethod/pinyin/SensitiveClipboardCompat;->isPasswordEditor(Landroid/view/inputmethod/EditorInfo;)Z

    move-result v5

    sput-boolean v5, Lcom/google/android/inputmethod/pinyin/ClipboardPanelCompat;->masked:Z

    .line 171
    if-nez v4, :cond_4

    sget-boolean v4, Lcom/google/android/inputmethod/pinyin/ClipboardPanelCompat;->masked:Z

    if-nez v4, :cond_4

    return v1

    .line 172
    :cond_4
    invoke-static {}, Lcom/google/android/inputmethod/pinyin/ClipboardPanelCompat;->removePanel()V

    .line 173
    invoke-static {v0}, Lcom/google/android/inputmethod/pinyin/ClipboardPanelCompat;->themedContext(Landroid/content/Context;)Landroid/content/Context;

    move-result-object v4

    .line 174
    invoke-static {v3}, Lcom/google/android/inputmethod/pinyin/ClipboardPanelCompat;->findKeyboardHolder(Landroid/view/View;)Landroid/view/View;

    move-result-object v5

    .line 175
    const/4 v6, 0x1

    if-eqz v5, :cond_5

    invoke-virtual {v5}, Landroid/view/View;->getVisibility()I

    move-result v7

    if-nez v7, :cond_5

    .line 176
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

    .line 178
    :goto_0
    if-eqz v7, :cond_6

    .line 179
    new-instance v7, Landroid/widget/FrameLayout$LayoutParams;

    invoke-virtual {v5}, Landroid/view/View;->getWidth()I

    move-result v8

    invoke-virtual {v5}, Landroid/view/View;->getHeight()I

    move-result v9

    invoke-direct {v7, v8, v9}, Landroid/widget/FrameLayout$LayoutParams;-><init>(II)V

    .line 180
    invoke-virtual {v5}, Landroid/view/View;->getLeft()I

    move-result v8

    iput v8, v7, Landroid/widget/FrameLayout$LayoutParams;->leftMargin:I

    .line 181
    invoke-virtual {v5}, Landroid/view/View;->getTop()I

    move-result v8

    iput v8, v7, Landroid/widget/FrameLayout$LayoutParams;->topMargin:I

    .line 182
    invoke-virtual {v5}, Landroid/view/View;->getWidth()I

    move-result v5

    sput v5, Lcom/google/android/inputmethod/pinyin/ClipboardPanelCompat;->panelWidth:I

    goto :goto_2

    .line 184
    :cond_6
    new-instance v7, Landroid/widget/FrameLayout$LayoutParams;

    const/4 v5, -0x1

    invoke-direct {v7, v5, v5}, Landroid/widget/FrameLayout$LayoutParams;-><init>(II)V

    .line 186
    invoke-virtual {v3}, Landroid/view/View;->getWidth()I

    move-result v5

    if-lez v5, :cond_7

    invoke-virtual {v3}, Landroid/view/View;->getWidth()I

    move-result v5

    goto :goto_1

    .line 187
    :cond_7
    invoke-virtual {v0}, Landroid/inputmethodservice/InputMethodService;->getResources()Landroid/content/res/Resources;

    move-result-object v5

    invoke-virtual {v5}, Landroid/content/res/Resources;->getDisplayMetrics()Landroid/util/DisplayMetrics;

    move-result-object v5

    iget v5, v5, Landroid/util/DisplayMetrics;->widthPixels:I

    :goto_1
    sput v5, Lcom/google/android/inputmethod/pinyin/ClipboardPanelCompat;->panelWidth:I

    .line 189
    :goto_2
    invoke-static {v4, v3}, Lcom/google/android/inputmethod/pinyin/ClipboardPanelCompat;->buildPanel(Landroid/content/Context;Landroid/view/View;)Landroid/view/View;

    move-result-object v5

    .line 190
    move-object v8, v3

    check-cast v8, Landroid/view/ViewGroup;

    .line 191
    invoke-virtual {v8, v5, v7}, Landroid/view/ViewGroup;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    .line 192
    sput-object v3, Lcom/google/android/inputmethod/pinyin/ClipboardPanelCompat;->host:Landroid/view/View;

    .line 193
    sput-object v5, Lcom/google/android/inputmethod/pinyin/ClipboardPanelCompat;->panel:Landroid/view/View;

    .line 194
    sput-object v3, Lcom/google/android/inputmethod/pinyin/ClipboardPanelCompat;->trackedArea:Landroid/view/View;

    .line 195
    sget-object v5, Lcom/google/android/inputmethod/pinyin/ClipboardPanelCompat;->areaLayoutListener:Landroid/view/View$OnLayoutChangeListener;

    if-nez v5, :cond_8

    .line 196
    new-instance v5, Lcom/google/android/inputmethod/pinyin/ClipboardPanelCompat$2;

    invoke-direct {v5}, Lcom/google/android/inputmethod/pinyin/ClipboardPanelCompat$2;-><init>()V

    sput-object v5, Lcom/google/android/inputmethod/pinyin/ClipboardPanelCompat;->areaLayoutListener:Landroid/view/View$OnLayoutChangeListener;

    .line 203
    :cond_8
    sget-object v5, Lcom/google/android/inputmethod/pinyin/ClipboardPanelCompat;->areaLayoutListener:Landroid/view/View$OnLayoutChangeListener;

    invoke-virtual {v3, v5}, Landroid/view/View;->addOnLayoutChangeListener(Landroid/view/View$OnLayoutChangeListener;)V

    .line 206
    invoke-static {v2}, Lcom/google/android/inputmethod/pinyin/ClipboardPanelCompat;->findAutofillHost(Landroid/view/View;)Landroid/view/View;

    move-result-object v2

    sput-object v2, Lcom/google/android/inputmethod/pinyin/ClipboardPanelCompat;->hiddenAutofillHost:Landroid/view/View;

    .line 207
    sget-object v2, Lcom/google/android/inputmethod/pinyin/ClipboardPanelCompat;->hiddenAutofillHost:Landroid/view/View;

    if-eqz v2, :cond_9

    .line 208
    sget-object v2, Lcom/google/android/inputmethod/pinyin/ClipboardPanelCompat;->hiddenAutofillHost:Landroid/view/View;

    invoke-virtual {v2}, Landroid/view/View;->getVisibility()I

    move-result v2

    sput v2, Lcom/google/android/inputmethod/pinyin/ClipboardPanelCompat;->hiddenAutofillVisibility:I

    .line 209
    sget-object v2, Lcom/google/android/inputmethod/pinyin/ClipboardPanelCompat;->hiddenAutofillHost:Landroid/view/View;

    const/4 v3, 0x4

    invoke-virtual {v2, v3}, Landroid/view/View;->setVisibility(I)V

    .line 211
    :cond_9
    invoke-static {v4}, Lcom/google/android/inputmethod/pinyin/ClipboardPanelCompat;->refresh(Landroid/content/Context;)V

    .line 212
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

    .line 213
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

    .line 215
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

    .line 216
    invoke-static {v1}, Ljava/lang/Integer;->toHexString(I)Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    .line 212
    const-string v1, "ClipboardPanel"

    invoke-static {v1, v0}, Landroid/util/Log;->i(Ljava/lang/String;Ljava/lang/String;)I

    .line 217
    return v6

    .line 168
    :cond_b
    :goto_3
    return v1

    .line 164
    :cond_c
    :goto_4
    return v1
.end method

.method private static showClearConfirm(Landroid/content/Context;)V
    .locals 6

    .line 789
    sget-object v0, Lcom/google/android/inputmethod/pinyin/ClipboardPanelCompat;->overlay:Landroid/widget/FrameLayout;

    if-nez v0, :cond_0

    return-void

    .line 790
    :cond_0
    const/4 v0, 0x1

    sput-boolean v0, Lcom/google/android/inputmethod/pinyin/ClipboardPanelCompat;->confirmingClear:Z

    .line 791
    sget-object v1, Lcom/google/android/inputmethod/pinyin/ClipboardPanelCompat;->overlay:Landroid/widget/FrameLayout;

    invoke-virtual {v1}, Landroid/widget/FrameLayout;->removeAllViews()V

    .line 792
    new-instance v1, Landroid/view/View;

    invoke-direct {v1, p0}, Landroid/view/View;-><init>(Landroid/content/Context;)V

    .line 793
    const/high16 v2, 0x66000000

    invoke-virtual {v1, v2}, Landroid/view/View;->setBackgroundColor(I)V

    .line 794
    invoke-virtual {v1, v0}, Landroid/view/View;->setClickable(Z)V

    .line 795
    new-instance v2, Lcom/google/android/inputmethod/pinyin/ClipboardPanelCompat$11;

    invoke-direct {v2}, Lcom/google/android/inputmethod/pinyin/ClipboardPanelCompat$11;-><init>()V

    invoke-static {v1, v2}, Lcom/google/android/inputmethod/pinyin/ClipboardPanelCompat;->bindClick(Landroid/view/View;Landroid/view/View$OnClickListener;)V

    .line 801
    sget-object v2, Lcom/google/android/inputmethod/pinyin/ClipboardPanelCompat;->overlay:Landroid/widget/FrameLayout;

    new-instance v3, Landroid/widget/FrameLayout$LayoutParams;

    const/4 v4, -0x1

    invoke-direct {v3, v4, v4}, Landroid/widget/FrameLayout$LayoutParams;-><init>(II)V

    invoke-virtual {v2, v1, v3}, Landroid/widget/FrameLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    .line 804
    new-instance v1, Landroid/widget/LinearLayout;

    invoke-direct {v1, p0}, Landroid/widget/LinearLayout;-><init>(Landroid/content/Context;)V

    .line 805
    invoke-virtual {v1, v0}, Landroid/widget/LinearLayout;->setOrientation(I)V

    .line 806
    invoke-virtual {v1, v0}, Landroid/widget/LinearLayout;->setClickable(Z)V

    .line 807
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

    .line 808
    new-instance v0, Landroid/graphics/drawable/GradientDrawable;

    invoke-direct {v0}, Landroid/graphics/drawable/GradientDrawable;-><init>()V

    .line 809
    const/high16 v2, 0x41800000    # 16.0f

    invoke-static {p0, v2}, Lcom/google/android/inputmethod/pinyin/ClipboardPanelCompat;->dp(Landroid/content/Context;F)I

    move-result v3

    int-to-float v3, v3

    invoke-virtual {v0, v3}, Landroid/graphics/drawable/GradientDrawable;->setCornerRadius(F)V

    .line 810
    sget v3, Lcom/google/android/inputmethod/pinyin/ClipboardPanelCompat;->surfaceColor:I

    invoke-virtual {v0, v3}, Landroid/graphics/drawable/GradientDrawable;->setColor(I)V

    .line 811
    invoke-virtual {v1, v0}, Landroid/widget/LinearLayout;->setBackground(Landroid/graphics/drawable/Drawable;)V

    .line 812
    const/high16 v0, 0x40c00000    # 6.0f

    invoke-static {p0, v0}, Lcom/google/android/inputmethod/pinyin/ClipboardPanelCompat;->dp(Landroid/content/Context;F)I

    move-result v3

    int-to-float v3, v3

    invoke-virtual {v1, v3}, Landroid/widget/LinearLayout;->setElevation(F)V

    .line 814
    new-instance v3, Landroid/widget/TextView;

    invoke-direct {v3, p0}, Landroid/widget/TextView;-><init>(Landroid/content/Context;)V

    .line 815
    const-string v4, "clipboard_panel_clear_confirm_title"

    invoke-static {p0, v4}, Lcom/google/android/inputmethod/pinyin/ClipboardPanelCompat;->text(Landroid/content/Context;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v4

    invoke-virtual {v3, v4}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    .line 816
    const/4 v4, 0x2

    invoke-virtual {v3, v4, v2}, Landroid/widget/TextView;->setTextSize(IF)V

    .line 817
    const-string v2, "sans-serif-medium"

    const/4 v5, 0x0

    invoke-static {v2, v5}, Landroid/graphics/Typeface;->create(Ljava/lang/String;I)Landroid/graphics/Typeface;

    move-result-object v2

    invoke-virtual {v3, v2}, Landroid/widget/TextView;->setTypeface(Landroid/graphics/Typeface;)V

    .line 818
    invoke-static {p0}, Lcom/google/android/inputmethod/pinyin/ClipboardPanelCompat;->textColor(Landroid/content/Context;)I

    move-result v2

    invoke-virtual {v3, v2}, Landroid/widget/TextView;->setTextColor(I)V

    .line 819
    invoke-virtual {v1, v3}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V

    .line 821
    new-instance v2, Landroid/widget/TextView;

    invoke-direct {v2, p0}, Landroid/widget/TextView;-><init>(Landroid/content/Context;)V

    .line 822
    const-string v3, "clipboard_panel_clear_confirm_message"

    invoke-static {p0, v3}, Lcom/google/android/inputmethod/pinyin/ClipboardPanelCompat;->text(Landroid/content/Context;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v3

    invoke-virtual {v2, v3}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    .line 823
    const/high16 v3, 0x41600000    # 14.0f

    invoke-virtual {v2, v4, v3}, Landroid/widget/TextView;->setTextSize(IF)V

    .line 824
    invoke-static {p0}, Lcom/google/android/inputmethod/pinyin/ClipboardPanelCompat;->secondaryColor(Landroid/content/Context;)I

    move-result v3

    invoke-virtual {v2, v3}, Landroid/widget/TextView;->setTextColor(I)V

    .line 825
    invoke-static {p0, v0}, Lcom/google/android/inputmethod/pinyin/ClipboardPanelCompat;->dp(Landroid/content/Context;F)I

    move-result v0

    const/high16 v3, 0x41000000    # 8.0f

    invoke-static {p0, v3}, Lcom/google/android/inputmethod/pinyin/ClipboardPanelCompat;->dp(Landroid/content/Context;F)I

    move-result v3

    invoke-virtual {v2, v5, v0, v5, v3}, Landroid/widget/TextView;->setPadding(IIII)V

    .line 826
    invoke-virtual {v1, v2}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V

    .line 828
    new-instance v0, Landroid/widget/LinearLayout;

    invoke-direct {v0, p0}, Landroid/widget/LinearLayout;-><init>(Landroid/content/Context;)V

    .line 829
    invoke-virtual {v0, v5}, Landroid/widget/LinearLayout;->setOrientation(I)V

    .line 830
    const v2, 0x800015

    invoke-virtual {v0, v2}, Landroid/widget/LinearLayout;->setGravity(I)V

    .line 831
    const-string v2, "clipboard_panel_cancel"

    invoke-static {p0, v2}, Lcom/google/android/inputmethod/pinyin/ClipboardPanelCompat;->text(Landroid/content/Context;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v2

    .line 832
    invoke-static {p0}, Lcom/google/android/inputmethod/pinyin/ClipboardPanelCompat;->secondaryColor(Landroid/content/Context;)I

    move-result v3

    .line 831
    invoke-static {p0, v2, v3}, Lcom/google/android/inputmethod/pinyin/ClipboardPanelCompat;->headerText(Landroid/content/Context;Ljava/lang/String;I)Landroid/widget/TextView;

    move-result-object v2

    .line 833
    new-instance v3, Lcom/google/android/inputmethod/pinyin/ClipboardPanelCompat$12;

    invoke-direct {v3}, Lcom/google/android/inputmethod/pinyin/ClipboardPanelCompat$12;-><init>()V

    invoke-static {v2, v3}, Lcom/google/android/inputmethod/pinyin/ClipboardPanelCompat;->bindClick(Landroid/view/View;Landroid/view/View$OnClickListener;)V

    .line 839
    invoke-virtual {v0, v2}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V

    .line 840
    const-string v2, "clipboard_panel_clear"

    invoke-static {p0, v2}, Lcom/google/android/inputmethod/pinyin/ClipboardPanelCompat;->text(Landroid/content/Context;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v2

    .line 841
    invoke-static {p0}, Lcom/google/android/inputmethod/pinyin/ClipboardPanelCompat;->textColor(Landroid/content/Context;)I

    move-result v3

    .line 840
    invoke-static {p0, v2, v3}, Lcom/google/android/inputmethod/pinyin/ClipboardPanelCompat;->headerText(Landroid/content/Context;Ljava/lang/String;I)Landroid/widget/TextView;

    move-result-object v2

    .line 842
    new-instance v3, Lcom/google/android/inputmethod/pinyin/ClipboardPanelCompat$13;

    invoke-direct {v3}, Lcom/google/android/inputmethod/pinyin/ClipboardPanelCompat$13;-><init>()V

    invoke-static {v2, v3}, Lcom/google/android/inputmethod/pinyin/ClipboardPanelCompat;->bindClick(Landroid/view/View;Landroid/view/View$OnClickListener;)V

    .line 851
    invoke-virtual {v0, v2}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V

    .line 852
    invoke-virtual {v1, v0}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V

    .line 854
    new-instance v0, Landroid/widget/FrameLayout$LayoutParams;

    const/16 v2, 0x11

    const/4 v3, -0x2

    invoke-direct {v0, v3, v3, v2}, Landroid/widget/FrameLayout$LayoutParams;-><init>(III)V

    .line 857
    const/high16 v2, 0x42000000    # 32.0f

    invoke-static {p0, v2}, Lcom/google/android/inputmethod/pinyin/ClipboardPanelCompat;->dp(Landroid/content/Context;F)I

    move-result v3

    iput v3, v0, Landroid/widget/FrameLayout$LayoutParams;->leftMargin:I

    .line 858
    invoke-static {p0, v2}, Lcom/google/android/inputmethod/pinyin/ClipboardPanelCompat;->dp(Landroid/content/Context;F)I

    move-result p0

    iput p0, v0, Landroid/widget/FrameLayout$LayoutParams;->rightMargin:I

    .line 859
    sget-object p0, Lcom/google/android/inputmethod/pinyin/ClipboardPanelCompat;->overlay:Landroid/widget/FrameLayout;

    invoke-virtual {p0, v1, v0}, Landroid/widget/FrameLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    .line 860
    const-string p0, "ClipboardPanel"

    const-string v0, "clear confirm shown"

    invoke-static {p0, v0}, Landroid/util/Log;->i(Ljava/lang/String;Ljava/lang/String;)I

    .line 861
    return-void
.end method

.method private static showMenu(Landroid/content/Context;Landroid/view/View;Lcom/google/android/inputmethod/pinyin/ClipboardHistoryCompat$Entry;)V
    .locals 9

    .line 1076
    sget-object v0, Lcom/google/android/inputmethod/pinyin/ClipboardPanelCompat;->overlay:Landroid/widget/FrameLayout;

    if-eqz v0, :cond_4

    if-nez p1, :cond_0

    goto/16 :goto_0

    .line 1077
    :cond_0
    new-instance v0, Landroid/widget/LinearLayout;

    invoke-direct {v0, p0}, Landroid/widget/LinearLayout;-><init>(Landroid/content/Context;)V

    .line 1078
    const/4 v1, 0x0

    invoke-virtual {v0, v1}, Landroid/widget/LinearLayout;->setOrientation(I)V

    .line 1079
    const/16 v2, 0x10

    invoke-virtual {v0, v2}, Landroid/widget/LinearLayout;->setGravity(I)V

    .line 1080
    new-instance v2, Landroid/graphics/drawable/GradientDrawable;

    invoke-direct {v2}, Landroid/graphics/drawable/GradientDrawable;-><init>()V

    .line 1081
    const/high16 v3, 0x41a00000    # 20.0f

    invoke-static {p0, v3}, Lcom/google/android/inputmethod/pinyin/ClipboardPanelCompat;->dp(Landroid/content/Context;F)I

    move-result v3

    int-to-float v3, v3

    invoke-virtual {v2, v3}, Landroid/graphics/drawable/GradientDrawable;->setCornerRadius(F)V

    .line 1082
    sget v3, Lcom/google/android/inputmethod/pinyin/ClipboardPanelCompat;->surfaceColor:I

    invoke-static {p0}, Lcom/google/android/inputmethod/pinyin/ClipboardPanelCompat;->textColor(Landroid/content/Context;)I

    move-result v4

    const v5, 0x3e0f5c29    # 0.14f

    invoke-static {v3, v4, v5}, Lcom/google/android/inputmethod/pinyin/ClipboardPanelCompat;->blend(IIF)I

    move-result v3

    invoke-virtual {v2, v3}, Landroid/graphics/drawable/GradientDrawable;->setColor(I)V

    .line 1083
    invoke-virtual {v0, v2}, Landroid/widget/LinearLayout;->setBackground(Landroid/graphics/drawable/Drawable;)V

    .line 1084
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

    .line 1085
    const/high16 v2, 0x40800000    # 4.0f

    invoke-static {p0, v2}, Lcom/google/android/inputmethod/pinyin/ClipboardPanelCompat;->dp(Landroid/content/Context;F)I

    move-result v2

    int-to-float v2, v2

    invoke-virtual {v0, v2}, Landroid/widget/LinearLayout;->setElevation(F)V

    .line 1087
    nop

    .line 1088
    invoke-static {p0}, Lcom/google/android/inputmethod/pinyin/ClipboardPanelCompat;->textColor(Landroid/content/Context;)I

    move-result v2

    .line 1087
    const-string v3, "ic_clipboard_panel_pin"

    const/16 v4, 0x24

    const/16 v5, 0x8

    invoke-static {p0, v3, v2, v4, v5}, Lcom/google/android/inputmethod/pinyin/ClipboardPanelCompat;->iconButton(Landroid/content/Context;Ljava/lang/String;III)Landroid/widget/ImageButton;

    move-result-object v2

    .line 1089
    new-instance v3, Lcom/google/android/inputmethod/pinyin/ClipboardPanelCompat$17;

    invoke-direct {v3, p2}, Lcom/google/android/inputmethod/pinyin/ClipboardPanelCompat$17;-><init>(Lcom/google/android/inputmethod/pinyin/ClipboardHistoryCompat$Entry;)V

    invoke-static {v2, v3}, Lcom/google/android/inputmethod/pinyin/ClipboardPanelCompat;->bindClick(Landroid/view/View;Landroid/view/View$OnClickListener;)V

    .line 1096
    new-instance v3, Landroid/widget/LinearLayout$LayoutParams;

    const/high16 v6, 0x42100000    # 36.0f

    invoke-static {p0, v6}, Lcom/google/android/inputmethod/pinyin/ClipboardPanelCompat;->dp(Landroid/content/Context;F)I

    move-result v7

    invoke-static {p0, v6}, Lcom/google/android/inputmethod/pinyin/ClipboardPanelCompat;->dp(Landroid/content/Context;F)I

    move-result v8

    invoke-direct {v3, v7, v8}, Landroid/widget/LinearLayout$LayoutParams;-><init>(II)V

    invoke-virtual {v0, v2, v3}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    .line 1098
    nop

    .line 1099
    invoke-static {p0}, Lcom/google/android/inputmethod/pinyin/ClipboardPanelCompat;->textColor(Landroid/content/Context;)I

    move-result v2

    .line 1098
    const-string v3, "ic_clipboard_panel_trash"

    invoke-static {p0, v3, v2, v4, v5}, Lcom/google/android/inputmethod/pinyin/ClipboardPanelCompat;->iconButton(Landroid/content/Context;Ljava/lang/String;III)Landroid/widget/ImageButton;

    move-result-object v2

    .line 1100
    new-instance v3, Lcom/google/android/inputmethod/pinyin/ClipboardPanelCompat$18;

    invoke-direct {v3, p2}, Lcom/google/android/inputmethod/pinyin/ClipboardPanelCompat$18;-><init>(Lcom/google/android/inputmethod/pinyin/ClipboardHistoryCompat$Entry;)V

    invoke-static {v2, v3}, Lcom/google/android/inputmethod/pinyin/ClipboardPanelCompat;->bindClick(Landroid/view/View;Landroid/view/View$OnClickListener;)V

    .line 1107
    new-instance p2, Landroid/widget/LinearLayout$LayoutParams;

    invoke-static {p0, v6}, Lcom/google/android/inputmethod/pinyin/ClipboardPanelCompat;->dp(Landroid/content/Context;F)I

    move-result v3

    invoke-static {p0, v6}, Lcom/google/android/inputmethod/pinyin/ClipboardPanelCompat;->dp(Landroid/content/Context;F)I

    move-result v7

    invoke-direct {p2, v3, v7}, Landroid/widget/LinearLayout$LayoutParams;-><init>(II)V

    invoke-virtual {v0, v2, p2}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    .line 1109
    nop

    .line 1110
    invoke-static {p0}, Lcom/google/android/inputmethod/pinyin/ClipboardPanelCompat;->textColor(Landroid/content/Context;)I

    move-result p2

    .line 1109
    const-string v2, "ic_clipboard_panel_close"

    invoke-static {p0, v2, p2, v4, v5}, Lcom/google/android/inputmethod/pinyin/ClipboardPanelCompat;->iconButton(Landroid/content/Context;Ljava/lang/String;III)Landroid/widget/ImageButton;

    move-result-object p2

    .line 1111
    new-instance v2, Lcom/google/android/inputmethod/pinyin/ClipboardPanelCompat$19;

    invoke-direct {v2}, Lcom/google/android/inputmethod/pinyin/ClipboardPanelCompat$19;-><init>()V

    invoke-static {p2, v2}, Lcom/google/android/inputmethod/pinyin/ClipboardPanelCompat;->bindClick(Landroid/view/View;Landroid/view/View$OnClickListener;)V

    .line 1117
    new-instance v2, Landroid/widget/LinearLayout$LayoutParams;

    invoke-static {p0, v6}, Lcom/google/android/inputmethod/pinyin/ClipboardPanelCompat;->dp(Landroid/content/Context;F)I

    move-result v3

    invoke-static {p0, v6}, Lcom/google/android/inputmethod/pinyin/ClipboardPanelCompat;->dp(Landroid/content/Context;F)I

    move-result v4

    invoke-direct {v2, v3, v4}, Landroid/widget/LinearLayout$LayoutParams;-><init>(II)V

    invoke-virtual {v0, p2, v2}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    .line 1119
    const/4 p2, 0x2

    new-array v2, p2, [I

    .line 1120
    new-array p2, p2, [I

    .line 1121
    sget-object v3, Lcom/google/android/inputmethod/pinyin/ClipboardPanelCompat;->overlay:Landroid/widget/FrameLayout;

    invoke-virtual {v3, v2}, Landroid/widget/FrameLayout;->getLocationInWindow([I)V

    .line 1122
    invoke-virtual {p1, p2}, Landroid/view/View;->getLocationInWindow([I)V

    .line 1123
    invoke-static {v1, v1}, Landroid/view/View$MeasureSpec;->makeMeasureSpec(II)I

    move-result v3

    .line 1124
    invoke-static {v1, v1}, Landroid/view/View$MeasureSpec;->makeMeasureSpec(II)I

    move-result v4

    .line 1123
    invoke-virtual {v0, v3, v4}, Landroid/widget/LinearLayout;->measure(II)V

    .line 1125
    sget-object v3, Lcom/google/android/inputmethod/pinyin/ClipboardPanelCompat;->overlay:Landroid/widget/FrameLayout;

    invoke-static {v3}, Lcom/google/android/inputmethod/pinyin/ClipboardDismissAlign;->accumulatedScaleX(Landroid/view/View;)F

    move-result v3

    .line 1126
    sget-object v4, Lcom/google/android/inputmethod/pinyin/ClipboardPanelCompat;->overlay:Landroid/widget/FrameLayout;

    invoke-static {v4}, Lcom/google/android/inputmethod/pinyin/ClipboardDismissAlign;->accumulatedScaleY(Landroid/view/View;)F

    move-result v4

    .line 1127
    aget v5, p2, v1

    aget v1, v2, v1

    sub-int/2addr v5, v1

    int-to-float v1, v5

    div-float/2addr v1, v3

    invoke-static {v1}, Ljava/lang/Math;->round(F)I

    move-result v1

    .line 1128
    const/4 v3, 0x1

    aget p2, p2, v3

    aget v2, v2, v3

    sub-int/2addr p2, v2

    int-to-float p2, p2

    div-float/2addr p2, v4

    invoke-static {p2}, Ljava/lang/Math;->round(F)I

    move-result p2

    .line 1129
    invoke-virtual {v0}, Landroid/widget/LinearLayout;->getMeasuredWidth()I

    move-result v2

    .line 1130
    invoke-virtual {v0}, Landroid/widget/LinearLayout;->getMeasuredHeight()I

    move-result v3

    .line 1131
    const/high16 v4, 0x40c00000    # 6.0f

    invoke-static {p0, v4}, Lcom/google/android/inputmethod/pinyin/ClipboardPanelCompat;->dp(Landroid/content/Context;F)I

    move-result v4

    .line 1132
    const/high16 v5, 0x41000000    # 8.0f

    invoke-static {p0, v5}, Lcom/google/android/inputmethod/pinyin/ClipboardPanelCompat;->dp(Landroid/content/Context;F)I

    move-result p0

    .line 1133
    nop

    .line 1134
    invoke-virtual {p1}, Landroid/view/View;->getHeight()I

    move-result p1

    add-int/2addr p1, p2

    add-int/2addr p1, v4

    .line 1135
    sget-object v5, Lcom/google/android/inputmethod/pinyin/ClipboardPanelCompat;->overlay:Landroid/widget/FrameLayout;

    invoke-virtual {v5}, Landroid/widget/FrameLayout;->getWidth()I

    move-result v5

    sub-int/2addr v5, v2

    sub-int/2addr v5, p0

    invoke-static {p0, v5}, Ljava/lang/Math;->max(II)I

    move-result v2

    .line 1136
    if-le v1, v2, :cond_1

    move v1, v2

    .line 1137
    :cond_1
    if-ge v1, p0, :cond_2

    move v1, p0

    .line 1138
    :cond_2
    sget-object v2, Lcom/google/android/inputmethod/pinyin/ClipboardPanelCompat;->overlay:Landroid/widget/FrameLayout;

    invoke-virtual {v2}, Landroid/widget/FrameLayout;->getHeight()I

    move-result v2

    .line 1139
    if-lez v2, :cond_3

    add-int v5, p1, v3

    add-int/2addr v5, p0

    if-le v5, v2, :cond_3

    .line 1140
    sub-int/2addr p2, v4

    sub-int/2addr p2, v3

    invoke-static {p0, p2}, Ljava/lang/Math;->max(II)I

    move-result p1

    .line 1142
    :cond_3
    new-instance p0, Landroid/widget/FrameLayout$LayoutParams;

    const/4 p2, -0x2

    invoke-direct {p0, p2, p2}, Landroid/widget/FrameLayout$LayoutParams;-><init>(II)V

    .line 1144
    iput v1, p0, Landroid/widget/FrameLayout$LayoutParams;->leftMargin:I

    .line 1145
    iput p1, p0, Landroid/widget/FrameLayout$LayoutParams;->topMargin:I

    .line 1146
    sget-object p1, Lcom/google/android/inputmethod/pinyin/ClipboardPanelCompat;->overlay:Landroid/widget/FrameLayout;

    invoke-virtual {p1, v0, p0}, Landroid/widget/FrameLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    .line 1147
    return-void

    .line 1076
    :cond_4
    :goto_0
    return-void
.end method

.method private static soundVolume(Landroid/content/Context;Landroid/content/SharedPreferences;)F
    .locals 2

    .line 619
    invoke-static {p0}, Lcom/google/android/inputmethod/pinyin/ClipboardPanelCompat;->defaultSoundVolume(Landroid/content/Context;)F

    move-result p0

    .line 620
    if-eqz p1, :cond_1

    const-string v0, "sound_volume"

    invoke-interface {p1, v0}, Landroid/content/SharedPreferences;->contains(Ljava/lang/String;)Z

    move-result v1

    if-nez v1, :cond_0

    goto :goto_0

    .line 622
    :cond_0
    :try_start_0
    invoke-interface {p1, v0, p0}, Landroid/content/SharedPreferences;->getFloat(Ljava/lang/String;F)F

    move-result p0
    :try_end_0
    .catch Ljava/lang/RuntimeException; {:try_start_0 .. :try_end_0} :catch_0

    return p0

    .line 623
    :catch_0
    move-exception p1

    .line 624
    return p0

    .line 620
    :cond_1
    :goto_0
    return p0
.end method

.method private static spacer(Landroid/content/Context;)Landroid/view/View;
    .locals 1

    .line 785
    new-instance v0, Landroid/view/View;

    invoke-direct {v0, p0}, Landroid/view/View;-><init>(Landroid/content/Context;)V

    return-object v0
.end method

.method private static text(Landroid/content/Context;Ljava/lang/String;)Ljava/lang/String;
    .locals 3

    .line 134
    invoke-static {p0}, Lcom/google/android/inputmethod/pinyin/ClipboardPanelCompat;->localizedContext(Landroid/content/Context;)Landroid/content/Context;

    move-result-object p0

    .line 135
    invoke-virtual {p0}, Landroid/content/Context;->getResources()Landroid/content/res/Resources;

    move-result-object v0

    .line 136
    invoke-virtual {p0}, Landroid/content/Context;->getPackageName()Ljava/lang/String;

    move-result-object v1

    .line 135
    const-string v2, "string"

    invoke-virtual {v0, p1, v2, v1}, Landroid/content/res/Resources;->getIdentifier(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)I

    move-result v0

    .line 137
    if-eqz v0, :cond_0

    invoke-virtual {p0, v0}, Landroid/content/Context;->getString(I)Ljava/lang/String;

    move-result-object p1

    :cond_0
    return-object p1
.end method

.method private static textColor(Landroid/content/Context;)I
    .locals 2

    .line 1270
    sget-object v0, Lcom/google/android/inputmethod/pinyin/ClipboardPanelCompat;->colorContext:Landroid/content/Context;

    if-ne p0, v0, :cond_0

    sget v0, Lcom/google/android/inputmethod/pinyin/ClipboardPanelCompat;->cachedTextColor:I

    if-eqz v0, :cond_0

    sget p0, Lcom/google/android/inputmethod/pinyin/ClipboardPanelCompat;->cachedTextColor:I

    return p0

    .line 1271
    :cond_0
    invoke-static {p0}, Lcom/google/android/inputmethod/pinyin/ClipboardPanelCompat;->candidateTextColor(Landroid/content/Context;)Ljava/lang/Integer;

    move-result-object v0

    .line 1273
    if-eqz v0, :cond_1

    .line 1274
    invoke-virtual {v0}, Ljava/lang/Integer;->intValue()I

    move-result v0

    goto :goto_1

    .line 1276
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

    .line 1279
    :goto_0
    if-eqz v0, :cond_3

    const v0, -0x121213

    goto :goto_1

    :cond_3
    const v0, -0xe0e0e1

    .line 1281
    :goto_1
    sput-object p0, Lcom/google/android/inputmethod/pinyin/ClipboardPanelCompat;->colorContext:Landroid/content/Context;

    .line 1282
    sput v0, Lcom/google/android/inputmethod/pinyin/ClipboardPanelCompat;->cachedTextColor:I

    .line 1283
    return v0
.end method

.method private static themeDrawable(Landroid/content/Context;Ljava/lang/String;)Landroid/graphics/drawable/Drawable;
    .locals 4

    .line 1355
    invoke-virtual {p0}, Landroid/content/Context;->getResources()Landroid/content/res/Resources;

    move-result-object v0

    const-string v1, "attr"

    invoke-virtual {p0}, Landroid/content/Context;->getPackageName()Ljava/lang/String;

    move-result-object v2

    invoke-virtual {v0, p1, v1, v2}, Landroid/content/res/Resources;->getIdentifier(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)I

    move-result p1

    .line 1356
    const/4 v0, 0x0

    if-nez p1, :cond_0

    return-object v0

    .line 1357
    :cond_0
    new-instance v1, Landroid/util/TypedValue;

    invoke-direct {v1}, Landroid/util/TypedValue;-><init>()V

    .line 1358
    invoke-virtual {p0}, Landroid/content/Context;->getTheme()Landroid/content/res/Resources$Theme;

    move-result-object v2

    const/4 v3, 0x1

    invoke-virtual {v2, p1, v1, v3}, Landroid/content/res/Resources$Theme;->resolveAttribute(ILandroid/util/TypedValue;Z)Z

    move-result p1

    if-nez p1, :cond_1

    return-object v0

    .line 1359
    :cond_1
    iget p1, v1, Landroid/util/TypedValue;->resourceId:I

    if-eqz p1, :cond_2

    .line 1361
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

    .line 1362
    :catchall_0
    move-exception p0

    .line 1363
    return-object v0

    .line 1366
    :cond_2
    return-object v0
.end method

.method private static themedContext(Landroid/content/Context;)Landroid/content/Context;
    .locals 3

    .line 368
    instance-of v0, p0, Lcom/google/android/inputmethod/pinyin/PinyinIME;

    if-eqz v0, :cond_0

    .line 369
    move-object v0, p0

    check-cast v0, Lcom/google/android/inputmethod/pinyin/PinyinIME;

    invoke-virtual {v0}, Lcom/google/android/inputmethod/pinyin/PinyinIME;->a()Lcom/google/android/apps/inputmethod/libs/framework/keyboard/IKeyboardTheme;

    move-result-object v0

    .line 370
    if-eqz v0, :cond_0

    .line 371
    new-instance v1, Landroid/view/ContextThemeWrapper;

    const/4 v2, 0x0

    invoke-direct {v1, p0, v2}, Landroid/view/ContextThemeWrapper;-><init>(Landroid/content/Context;I)V

    .line 372
    invoke-virtual {v1}, Landroid/view/ContextThemeWrapper;->getTheme()Landroid/content/res/Resources$Theme;

    move-result-object v2

    invoke-virtual {p0}, Landroid/content/Context;->getTheme()Landroid/content/res/Resources$Theme;

    move-result-object p0

    invoke-virtual {v2, p0}, Landroid/content/res/Resources$Theme;->setTo(Landroid/content/res/Resources$Theme;)V

    .line 373
    invoke-interface {v0, v1}, Lcom/google/android/apps/inputmethod/libs/framework/keyboard/IKeyboardTheme;->applyToContext(Landroid/content/Context;)V

    .line 374
    return-object v1

    .line 377
    :cond_0
    return-object p0
.end method

.method public static toggle()Z
    .locals 1

    .line 116
    invoke-static {}, Lcom/google/android/inputmethod/pinyin/ClipboardPanelCompat;->isShowing()Z

    move-result v0

    if-eqz v0, :cond_0

    .line 117
    invoke-static {}, Lcom/google/android/inputmethod/pinyin/ClipboardPanelCompat;->hide()Z

    .line 118
    const/4 v0, 0x1

    return v0

    .line 120
    :cond_0
    invoke-static {}, Lcom/google/android/inputmethod/pinyin/ClipboardPanelCompat;->show()Z

    move-result v0

    return v0
.end method

.method private static vibrationDuration(Landroid/content/Context;Landroid/content/SharedPreferences;I)I
    .locals 1

    .line 630
    if-eqz p1, :cond_3

    const-string p0, "vibration_duration"

    invoke-interface {p1, p0}, Landroid/content/SharedPreferences;->contains(Ljava/lang/String;)Z

    move-result v0

    if-nez v0, :cond_0

    goto :goto_1

    .line 632
    :cond_0
    const/4 v0, 0x0

    :try_start_0
    invoke-interface {p1, p0, v0}, Landroid/content/SharedPreferences;->getString(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object p0

    .line 633
    if-nez p0, :cond_1

    return p2

    .line 634
    :cond_1
    invoke-virtual {p0}, Ljava/lang/String;->trim()Ljava/lang/String;

    move-result-object p0

    invoke-static {p0}, Ljava/lang/Integer;->parseInt(Ljava/lang/String;)I

    move-result p0
    :try_end_0
    .catch Ljava/lang/RuntimeException; {:try_start_0 .. :try_end_0} :catch_0

    .line 635
    if-nez p0, :cond_2

    const/4 p0, 0x0

    goto :goto_0

    :cond_2
    add-int/lit8 p0, p0, -0x1

    :goto_0
    return p0

    .line 636
    :catch_0
    move-exception p0

    .line 637
    return p2

    .line 630
    :cond_3
    :goto_1
    return p2
.end method

.method private static withAlpha(IF)I
    .locals 1

    .line 1323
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

    .line 1324
    shl-int/lit8 p1, p1, 0x18

    const v0, 0xffffff

    and-int/2addr p0, v0

    or-int/2addr p0, p1

    return p0
.end method
