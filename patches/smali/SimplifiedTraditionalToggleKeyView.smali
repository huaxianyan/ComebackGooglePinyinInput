.class public final Lcom/google/android/inputmethod/pinyin/SimplifiedTraditionalToggleKeyView;
.super Lcom/google/android/apps/inputmethod/libs/framework/keyboard/SoftKeyView;
.source "SimplifiedTraditionalToggleKeyView.java"

# interfaces
.implements Landroid/content/SharedPreferences$OnSharedPreferenceChangeListener;
.implements Landroid/view/ViewTreeObserver$OnPreDrawListener;
.implements Ljava/lang/Runnable;


# static fields
.field private static final ACCESS_POINTS_OVERLAY_ID:Ljava/lang/String; = "access_points_overlay_view"

.field private static final ACCESS_POINT_BACKGROUND_TAG:Ljava/lang/String; = ".icon.access-point-item"

.field private static final ACTIVE:Ljava/util/List;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/List<",
            "Ljava/lang/ref/WeakReference<",
            "Lcom/google/android/inputmethod/pinyin/SimplifiedTraditionalToggleKeyView;",
            ">;>;"
        }
    .end annotation
.end field

.field private static final EDIT_ENTRY_TAG:Ljava/lang/String; = "floating_edit_entry"

.field private static final ICON_TAG:Ljava/lang/String; = ".icon"

.field private static final LEFT_SLOT_IDS:[Ljava/lang/String;

.field private static final LEGACY_PINNED_ID:Ljava/lang/String; = "access_point_simplified_traditional"

.field private static final PINNED_KEY:Ljava/lang/String; = "pinned"

.field private static final PREFERENCES:Ljava/lang/String; = "floating_keyboard_preferences"

.field private static final SHORTCUTS_KEY:Ljava/lang/String; = "shortcuts"

.field private static final TOOLBAR_ICONS:Ljava/util/WeakHashMap;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/WeakHashMap<",
            "Landroid/view/ViewGroup;",
            "Ljava/lang/ref/WeakReference<",
            "Landroid/view/View;",
            ">;>;"
        }
    .end annotation
.end field

.field private static final TOOLBAR_LABELS:Ljava/util/WeakHashMap;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/WeakHashMap<",
            "Landroid/view/ViewGroup;",
            "Ljava/lang/ref/WeakReference<",
            "Landroid/widget/TextView;",
            ">;>;"
        }
    .end annotation
.end field

.field private static final VOICE_SLOT_ID:Ljava/lang/String; = "key_pos_header_voice"

.field private static volatile latestHeaderLabelText:Ljava/lang/String;


# instance fields
.field private attaching:Z

.field private entryIconId:I

.field private final extraEntries:Ljava/util/Map;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/Map<",
            "Ljava/lang/String;",
            "Ljava/lang/Object;",
            ">;"
        }
    .end annotation
.end field

.field private final extraViews:Ljava/util/Map;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/Map<",
            "Ljava/lang/String;",
            "Landroid/view/View;",
            ">;"
        }
    .end annotation
.end field

.field private extrasBound:Z

.field private final geometryHidden:Ljava/util/List;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/List<",
            "Ljava/lang/String;",
            ">;"
        }
    .end annotation
.end field

.field private geometryHiddenEdit:Z

.field private headerIdsResolved:Z

.field private lastSignature:Ljava/lang/String;

.field private final leftSlotIds:[I

.field private nativeHeaderLabel:Landroid/widget/TextView;

.field private nativeHeaderLabelAlpha:I

.field private overlaySlotId:I

.field private preferences:Landroid/content/SharedPreferences;

.field private refreshPosted:Z

.field private selfSuppressed:Z

.field private syncedHeaderBackground:Landroid/graphics/drawable/Drawable;

.field private visiblePinnedHighToLow:Ljava/util/List;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/List<",
            "Ljava/lang/String;",
            ">;"
        }
    .end annotation
.end field

.field private voiceSlotId:I


# direct methods
.method static constructor <clinit>()V
    .locals 3

    .line 47
    new-instance v0, Ljava/util/WeakHashMap;

    invoke-direct {v0}, Ljava/util/WeakHashMap;-><init>()V

    sput-object v0, Lcom/google/android/inputmethod/pinyin/SimplifiedTraditionalToggleKeyView;->TOOLBAR_LABELS:Ljava/util/WeakHashMap;

    .line 49
    new-instance v0, Ljava/util/WeakHashMap;

    invoke-direct {v0}, Ljava/util/WeakHashMap;-><init>()V

    sput-object v0, Lcom/google/android/inputmethod/pinyin/SimplifiedTraditionalToggleKeyView;->TOOLBAR_ICONS:Ljava/util/WeakHashMap;

    .line 54
    const/4 v0, 0x3

    new-array v0, v0, [Ljava/lang/String;

    const-string v1, "key_pos_header_access_points_menu"

    const/4 v2, 0x0

    aput-object v1, v0, v2

    const-string v1, "key_pos_header_lang_1"

    const/4 v2, 0x1

    aput-object v1, v0, v2

    const-string v1, "key_pos_header_lang_2"

    const/4 v2, 0x2

    aput-object v1, v0, v2

    sput-object v0, Lcom/google/android/inputmethod/pinyin/SimplifiedTraditionalToggleKeyView;->LEFT_SLOT_IDS:[Ljava/lang/String;

    .line 62
    new-instance v0, Ljava/util/ArrayList;

    invoke-direct {v0}, Ljava/util/ArrayList;-><init>()V

    sput-object v0, Lcom/google/android/inputmethod/pinyin/SimplifiedTraditionalToggleKeyView;->ACTIVE:Ljava/util/List;

    return-void
.end method

.method public constructor <init>(Landroid/content/Context;)V
    .locals 0

    .line 87
    invoke-direct {p0, p1}, Lcom/google/android/apps/inputmethod/libs/framework/keyboard/SoftKeyView;-><init>(Landroid/content/Context;)V

    .line 65
    new-instance p1, Ljava/util/HashMap;

    invoke-direct {p1}, Ljava/util/HashMap;-><init>()V

    iput-object p1, p0, Lcom/google/android/inputmethod/pinyin/SimplifiedTraditionalToggleKeyView;->extraViews:Ljava/util/Map;

    .line 66
    new-instance p1, Ljava/util/HashMap;

    invoke-direct {p1}, Ljava/util/HashMap;-><init>()V

    iput-object p1, p0, Lcom/google/android/inputmethod/pinyin/SimplifiedTraditionalToggleKeyView;->extraEntries:Ljava/util/Map;

    .line 73
    sget-object p1, Lcom/google/android/inputmethod/pinyin/SimplifiedTraditionalToggleKeyView;->LEFT_SLOT_IDS:[Ljava/lang/String;

    array-length p1, p1

    new-array p1, p1, [I

    iput-object p1, p0, Lcom/google/android/inputmethod/pinyin/SimplifiedTraditionalToggleKeyView;->leftSlotIds:[I

    .line 74
    new-instance p1, Ljava/util/ArrayList;

    invoke-direct {p1}, Ljava/util/ArrayList;-><init>()V

    iput-object p1, p0, Lcom/google/android/inputmethod/pinyin/SimplifiedTraditionalToggleKeyView;->geometryHidden:Ljava/util/List;

    .line 81
    invoke-static {}, Ljava/util/Collections;->emptyList()Ljava/util/List;

    move-result-object p1

    iput-object p1, p0, Lcom/google/android/inputmethod/pinyin/SimplifiedTraditionalToggleKeyView;->visiblePinnedHighToLow:Ljava/util/List;

    .line 84
    const-string p1, ""

    iput-object p1, p0, Lcom/google/android/inputmethod/pinyin/SimplifiedTraditionalToggleKeyView;->lastSignature:Ljava/lang/String;

    .line 88
    return-void
.end method

.method public constructor <init>(Landroid/content/Context;Landroid/util/AttributeSet;)V
    .locals 0

    .line 91
    invoke-direct {p0, p1, p2}, Lcom/google/android/apps/inputmethod/libs/framework/keyboard/SoftKeyView;-><init>(Landroid/content/Context;Landroid/util/AttributeSet;)V

    .line 65
    new-instance p1, Ljava/util/HashMap;

    invoke-direct {p1}, Ljava/util/HashMap;-><init>()V

    iput-object p1, p0, Lcom/google/android/inputmethod/pinyin/SimplifiedTraditionalToggleKeyView;->extraViews:Ljava/util/Map;

    .line 66
    new-instance p1, Ljava/util/HashMap;

    invoke-direct {p1}, Ljava/util/HashMap;-><init>()V

    iput-object p1, p0, Lcom/google/android/inputmethod/pinyin/SimplifiedTraditionalToggleKeyView;->extraEntries:Ljava/util/Map;

    .line 73
    sget-object p1, Lcom/google/android/inputmethod/pinyin/SimplifiedTraditionalToggleKeyView;->LEFT_SLOT_IDS:[Ljava/lang/String;

    array-length p1, p1

    new-array p1, p1, [I

    iput-object p1, p0, Lcom/google/android/inputmethod/pinyin/SimplifiedTraditionalToggleKeyView;->leftSlotIds:[I

    .line 74
    new-instance p1, Ljava/util/ArrayList;

    invoke-direct {p1}, Ljava/util/ArrayList;-><init>()V

    iput-object p1, p0, Lcom/google/android/inputmethod/pinyin/SimplifiedTraditionalToggleKeyView;->geometryHidden:Ljava/util/List;

    .line 81
    invoke-static {}, Ljava/util/Collections;->emptyList()Ljava/util/List;

    move-result-object p1

    iput-object p1, p0, Lcom/google/android/inputmethod/pinyin/SimplifiedTraditionalToggleKeyView;->visiblePinnedHighToLow:Ljava/util/List;

    .line 84
    const-string p1, ""

    iput-object p1, p0, Lcom/google/android/inputmethod/pinyin/SimplifiedTraditionalToggleKeyView;->lastSignature:Ljava/lang/String;

    .line 92
    return-void
.end method

.method public constructor <init>(Landroid/content/Context;Landroid/util/AttributeSet;I)V
    .locals 0

    .line 96
    invoke-direct {p0, p1, p2, p3}, Lcom/google/android/apps/inputmethod/libs/framework/keyboard/SoftKeyView;-><init>(Landroid/content/Context;Landroid/util/AttributeSet;I)V

    .line 65
    new-instance p1, Ljava/util/HashMap;

    invoke-direct {p1}, Ljava/util/HashMap;-><init>()V

    iput-object p1, p0, Lcom/google/android/inputmethod/pinyin/SimplifiedTraditionalToggleKeyView;->extraViews:Ljava/util/Map;

    .line 66
    new-instance p1, Ljava/util/HashMap;

    invoke-direct {p1}, Ljava/util/HashMap;-><init>()V

    iput-object p1, p0, Lcom/google/android/inputmethod/pinyin/SimplifiedTraditionalToggleKeyView;->extraEntries:Ljava/util/Map;

    .line 73
    sget-object p1, Lcom/google/android/inputmethod/pinyin/SimplifiedTraditionalToggleKeyView;->LEFT_SLOT_IDS:[Ljava/lang/String;

    array-length p1, p1

    new-array p1, p1, [I

    iput-object p1, p0, Lcom/google/android/inputmethod/pinyin/SimplifiedTraditionalToggleKeyView;->leftSlotIds:[I

    .line 74
    new-instance p1, Ljava/util/ArrayList;

    invoke-direct {p1}, Ljava/util/ArrayList;-><init>()V

    iput-object p1, p0, Lcom/google/android/inputmethod/pinyin/SimplifiedTraditionalToggleKeyView;->geometryHidden:Ljava/util/List;

    .line 81
    invoke-static {}, Ljava/util/Collections;->emptyList()Ljava/util/List;

    move-result-object p1

    iput-object p1, p0, Lcom/google/android/inputmethod/pinyin/SimplifiedTraditionalToggleKeyView;->visiblePinnedHighToLow:Ljava/util/List;

    .line 84
    const-string p1, ""

    iput-object p1, p0, Lcom/google/android/inputmethod/pinyin/SimplifiedTraditionalToggleKeyView;->lastSignature:Ljava/lang/String;

    .line 97
    return-void
.end method

.method private applyHeaderBackground(Landroid/view/View;Landroid/graphics/drawable/Drawable;)V
    .locals 1

    .line 628
    if-nez p2, :cond_0

    const/4 v0, 0x0

    goto :goto_0

    :cond_0
    invoke-virtual {p2}, Landroid/graphics/drawable/Drawable;->getConstantState()Landroid/graphics/drawable/Drawable$ConstantState;

    move-result-object v0

    .line 629
    :goto_0
    if-nez v0, :cond_1

    .line 630
    invoke-virtual {p1, p2}, Landroid/view/View;->setBackground(Landroid/graphics/drawable/Drawable;)V

    .line 631
    return-void

    .line 633
    :cond_1
    invoke-virtual {p0}, Lcom/google/android/inputmethod/pinyin/SimplifiedTraditionalToggleKeyView;->getResources()Landroid/content/res/Resources;

    move-result-object p2

    invoke-virtual {v0, p2}, Landroid/graphics/drawable/Drawable$ConstantState;->newDrawable(Landroid/content/res/Resources;)Landroid/graphics/drawable/Drawable;

    move-result-object p2

    invoke-virtual {p2}, Landroid/graphics/drawable/Drawable;->mutate()Landroid/graphics/drawable/Drawable;

    move-result-object p2

    invoke-virtual {p1, p2}, Landroid/view/View;->setBackground(Landroid/graphics/drawable/Drawable;)V

    .line 634
    return-void
.end method

.method private applyNativeHeaderIconAlpha(Landroid/view/View;Landroid/view/View;)V
    .locals 1

    .line 637
    invoke-direct {p0, p2}, Lcom/google/android/inputmethod/pinyin/SimplifiedTraditionalToggleKeyView;->findEntryIcon(Landroid/view/View;)Landroid/view/View;

    move-result-object p2

    .line 638
    if-nez p2, :cond_0

    return-void

    .line 639
    :cond_0
    invoke-direct {p0, p1}, Lcom/google/android/inputmethod/pinyin/SimplifiedTraditionalToggleKeyView;->findEntryIcon(Landroid/view/View;)Landroid/view/View;

    move-result-object p1

    .line 640
    if-nez p1, :cond_1

    return-void

    .line 641
    :cond_1
    invoke-static {p2}, Lcom/google/android/inputmethod/pinyin/SimplifiedTraditionalToggleKeyView;->iconAlpha(Landroid/view/View;)I

    move-result p2

    .line 642
    if-gez p2, :cond_2

    return-void

    .line 643
    :cond_2
    instance-of v0, p1, Landroid/widget/ImageView;

    if-eqz v0, :cond_3

    .line 644
    move-object v0, p1

    check-cast v0, Landroid/widget/ImageView;

    .line 645
    invoke-virtual {v0, p2}, Landroid/widget/ImageView;->setImageAlpha(I)V

    .line 646
    const/high16 p2, 0x3f800000    # 1.0f

    invoke-virtual {p1, p2}, Landroid/view/View;->setAlpha(F)V

    .line 647
    goto :goto_0

    .line 648
    :cond_3
    int-to-float p2, p2

    const/high16 v0, 0x437f0000    # 255.0f

    div-float/2addr p2, v0

    invoke-virtual {p1, p2}, Landroid/view/View;->setAlpha(F)V

    .line 650
    :goto_0
    return-void
.end method

.method public static applyNativeHeaderLabel(Landroid/widget/TextView;I)V
    .locals 1

    .line 110
    invoke-virtual {p0}, Landroid/widget/TextView;->getParent()Landroid/view/ViewParent;

    move-result-object v0

    instance-of v0, v0, Lcom/google/android/inputmethod/pinyin/SimplifiedTraditionalToggleKeyView;

    if-eqz v0, :cond_0

    .line 111
    invoke-virtual {p0}, Landroid/widget/TextView;->getParent()Landroid/view/ViewParent;

    move-result-object v0

    check-cast v0, Lcom/google/android/inputmethod/pinyin/SimplifiedTraditionalToggleKeyView;

    .line 112
    invoke-direct {v0, p0, p1}, Lcom/google/android/inputmethod/pinyin/SimplifiedTraditionalToggleKeyView;->bindNativeHeaderLabel(Landroid/widget/TextView;I)V

    .line 114
    :cond_0
    return-void
.end method

.method private applyNativeHeaderLabelState(Z)V
    .locals 2

    .line 125
    iget-object v0, p0, Lcom/google/android/inputmethod/pinyin/SimplifiedTraditionalToggleKeyView;->nativeHeaderLabel:Landroid/widget/TextView;

    if-nez v0, :cond_0

    return-void

    .line 126
    :cond_0
    iget-object v0, p0, Lcom/google/android/inputmethod/pinyin/SimplifiedTraditionalToggleKeyView;->nativeHeaderLabel:Landroid/widget/TextView;

    if-eqz p1, :cond_1

    iget p1, p0, Lcom/google/android/inputmethod/pinyin/SimplifiedTraditionalToggleKeyView;->nativeHeaderLabelAlpha:I

    int-to-float p1, p1

    const/high16 v1, 0x437f0000    # 255.0f

    div-float/2addr p1, v1

    goto :goto_0

    :cond_1
    const/high16 p1, 0x3f800000    # 1.0f

    :goto_0
    invoke-virtual {v0, p1}, Landroid/widget/TextView;->setAlpha(F)V

    .line 127
    return-void
.end method

.method private applySelfVisibility(Z)V
    .locals 1

    .line 562
    xor-int/lit8 v0, p1, 0x1

    iput-boolean v0, p0, Lcom/google/android/inputmethod/pinyin/SimplifiedTraditionalToggleKeyView;->selfSuppressed:Z

    .line 563
    if-eqz p1, :cond_0

    const/4 p1, 0x0

    goto :goto_0

    :cond_0
    const/16 p1, 0x8

    :goto_0
    invoke-super {p0, p1}, Lcom/google/android/apps/inputmethod/libs/framework/keyboard/SoftKeyView;->setVisibility(I)V

    .line 564
    return-void
.end method

.method private applyVisibility(Landroid/view/ViewGroup;Landroid/view/View;)V
    .locals 7

    .line 567
    invoke-direct {p0, p1}, Lcom/google/android/inputmethod/pinyin/SimplifiedTraditionalToggleKeyView;->isOverlayVisible(Landroid/view/ViewGroup;)Z

    move-result p1

    .line 568
    const-string v0, "access_point_simplified_traditional"

    const/4 v1, 0x0

    if-eqz p1, :cond_0

    iget-object v2, p0, Lcom/google/android/inputmethod/pinyin/SimplifiedTraditionalToggleKeyView;->visiblePinnedHighToLow:Ljava/util/List;

    .line 569
    invoke-interface {v2, v0}, Ljava/util/List;->contains(Ljava/lang/Object;)Z

    move-result v2

    if-eqz v2, :cond_0

    iget-object v2, p0, Lcom/google/android/inputmethod/pinyin/SimplifiedTraditionalToggleKeyView;->geometryHidden:Ljava/util/List;

    .line 570
    invoke-interface {v2, v0}, Ljava/util/List;->contains(Ljava/lang/Object;)Z

    move-result v2

    if-nez v2, :cond_0

    const/4 v2, 0x1

    goto :goto_0

    :cond_0
    const/4 v2, 0x0

    .line 571
    :goto_0
    invoke-direct {p0, v2}, Lcom/google/android/inputmethod/pinyin/SimplifiedTraditionalToggleKeyView;->applySelfVisibility(Z)V

    .line 572
    iget-object v2, p0, Lcom/google/android/inputmethod/pinyin/SimplifiedTraditionalToggleKeyView;->visiblePinnedHighToLow:Ljava/util/List;

    invoke-interface {v2}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object v2

    :goto_1
    invoke-interface {v2}, Ljava/util/Iterator;->hasNext()Z

    move-result v3

    const/16 v4, 0x8

    if-eqz v3, :cond_5

    invoke-interface {v2}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v3

    check-cast v3, Ljava/lang/String;

    .line 573
    invoke-virtual {v0, v3}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v5

    if-eqz v5, :cond_1

    goto :goto_1

    .line 574
    :cond_1
    invoke-direct {p0, v3}, Lcom/google/android/inputmethod/pinyin/SimplifiedTraditionalToggleKeyView;->viewFor(Ljava/lang/String;)Landroid/view/View;

    move-result-object v5

    .line 575
    if-nez v5, :cond_2

    goto :goto_1

    .line 576
    :cond_2
    if-eqz p1, :cond_3

    iget-object v6, p0, Lcom/google/android/inputmethod/pinyin/SimplifiedTraditionalToggleKeyView;->geometryHidden:Ljava/util/List;

    invoke-interface {v6, v3}, Ljava/util/List;->contains(Ljava/lang/Object;)Z

    move-result v3

    if-nez v3, :cond_3

    .line 577
    const/4 v4, 0x0

    goto :goto_2

    :cond_3
    nop

    .line 578
    :goto_2
    invoke-virtual {v5}, Landroid/view/View;->getVisibility()I

    move-result v3

    if-eq v3, v4, :cond_4

    invoke-virtual {v5, v4}, Landroid/view/View;->setVisibility(I)V

    .line 579
    :cond_4
    goto :goto_1

    .line 580
    :cond_5
    if-eqz p2, :cond_7

    .line 581
    if-eqz p1, :cond_6

    iget-boolean p1, p0, Lcom/google/android/inputmethod/pinyin/SimplifiedTraditionalToggleKeyView;->geometryHiddenEdit:Z

    if-nez p1, :cond_6

    goto :goto_3

    :cond_6
    const/16 v1, 0x8

    .line 582
    :goto_3
    invoke-virtual {p2}, Landroid/view/View;->getVisibility()I

    move-result p1

    if-eq p1, v1, :cond_7

    invoke-virtual {p2, v1}, Landroid/view/View;->setVisibility(I)V

    .line 584
    :cond_7
    return-void
.end method

.method private arrangeExtraViews(Landroid/view/ViewGroup;)V
    .locals 10

    .line 493
    new-instance v0, Ljava/util/ArrayList;

    iget-object v1, p0, Lcom/google/android/inputmethod/pinyin/SimplifiedTraditionalToggleKeyView;->visiblePinnedHighToLow:Ljava/util/List;

    invoke-direct {v0, v1}, Ljava/util/ArrayList;-><init>(Ljava/util/Collection;)V

    .line 494
    invoke-static {v0}, Ljava/util/Collections;->reverse(Ljava/util/List;)V

    .line 495
    const-string v1, "access_point_simplified_traditional"

    invoke-interface {v0, v1}, Ljava/util/List;->contains(Ljava/lang/Object;)Z

    move-result v2

    .line 496
    if-eqz v2, :cond_0

    invoke-interface {v0, v1}, Ljava/util/List;->indexOf(Ljava/lang/Object;)I

    move-result v2

    goto :goto_0

    :cond_0
    invoke-interface {v0}, Ljava/util/List;->size()I

    move-result v2

    .line 498
    :goto_0
    invoke-direct {p0, p1}, Lcom/google/android/inputmethod/pinyin/SimplifiedTraditionalToggleKeyView;->findEditEntry(Landroid/view/ViewGroup;)Landroid/view/View;

    move-result-object v3

    .line 499
    new-instance v4, Ljava/util/ArrayList;

    invoke-direct {v4}, Ljava/util/ArrayList;-><init>()V

    .line 500
    if-eqz v3, :cond_1

    invoke-interface {v4, v3}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    .line 502
    :cond_1
    invoke-virtual {p1, p0}, Landroid/view/ViewGroup;->indexOfChild(Landroid/view/View;)I

    move-result v5

    .line 503
    const/4 v6, 0x0

    const/4 v7, 0x0

    :goto_1
    if-ge v7, v5, :cond_4

    .line 504
    invoke-virtual {p1, v7}, Landroid/view/ViewGroup;->getChildAt(I)Landroid/view/View;

    move-result-object v8

    .line 505
    if-eq v8, v3, :cond_3

    iget-object v9, p0, Lcom/google/android/inputmethod/pinyin/SimplifiedTraditionalToggleKeyView;->extraViews:Ljava/util/Map;

    invoke-interface {v9, v8}, Ljava/util/Map;->containsValue(Ljava/lang/Object;)Z

    move-result v9

    if-eqz v9, :cond_2

    goto :goto_2

    .line 506
    :cond_2
    invoke-interface {v4, v8}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    .line 503
    :cond_3
    :goto_2
    add-int/lit8 v7, v7, 0x1

    goto :goto_1

    .line 508
    :cond_4
    const/4 v7, 0x0

    :goto_3
    if-ge v7, v2, :cond_6

    .line 509
    iget-object v8, p0, Lcom/google/android/inputmethod/pinyin/SimplifiedTraditionalToggleKeyView;->extraViews:Ljava/util/Map;

    invoke-interface {v0, v7}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object v9

    invoke-interface {v8, v9}, Ljava/util/Map;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v8

    check-cast v8, Landroid/view/View;

    .line 510
    if-eqz v8, :cond_5

    invoke-interface {v4, v8}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    .line 508
    :cond_5
    add-int/lit8 v7, v7, 0x1

    goto :goto_3

    .line 512
    :cond_6
    invoke-interface {v4, p0}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    .line 513
    nop

    :goto_4
    invoke-interface {v0}, Ljava/util/List;->size()I

    move-result v7

    if-ge v2, v7, :cond_9

    .line 514
    invoke-interface {v0, v2}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object v7

    check-cast v7, Ljava/lang/String;

    .line 515
    invoke-virtual {v1, v7}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v8

    if-eqz v8, :cond_7

    goto :goto_5

    .line 516
    :cond_7
    iget-object v8, p0, Lcom/google/android/inputmethod/pinyin/SimplifiedTraditionalToggleKeyView;->extraViews:Ljava/util/Map;

    invoke-interface {v8, v7}, Ljava/util/Map;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v7

    check-cast v7, Landroid/view/View;

    .line 517
    if-eqz v7, :cond_8

    invoke-interface {v4, v7}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    .line 513
    :cond_8
    :goto_5
    add-int/lit8 v2, v2, 0x1

    goto :goto_4

    .line 519
    :cond_9
    const/4 v0, 0x1

    add-int/2addr v5, v0

    :goto_6
    invoke-virtual {p1}, Landroid/view/ViewGroup;->getChildCount()I

    move-result v1

    if-ge v5, v1, :cond_c

    .line 520
    invoke-virtual {p1, v5}, Landroid/view/ViewGroup;->getChildAt(I)Landroid/view/View;

    move-result-object v1

    .line 521
    if-eq v1, v3, :cond_b

    iget-object v2, p0, Lcom/google/android/inputmethod/pinyin/SimplifiedTraditionalToggleKeyView;->extraViews:Ljava/util/Map;

    invoke-interface {v2, v1}, Ljava/util/Map;->containsValue(Ljava/lang/Object;)Z

    move-result v2

    if-eqz v2, :cond_a

    goto :goto_7

    .line 522
    :cond_a
    invoke-interface {v4, v1}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    .line 519
    :cond_b
    :goto_7
    add-int/lit8 v5, v5, 0x1

    goto :goto_6

    .line 525
    :cond_c
    invoke-interface {v4}, Ljava/util/List;->size()I

    move-result v1

    invoke-virtual {p1}, Landroid/view/ViewGroup;->getChildCount()I

    move-result v2

    if-ne v1, v2, :cond_d

    const/4 v1, 0x1

    goto :goto_8

    :cond_d
    const/4 v1, 0x0

    .line 526
    :goto_8
    if-eqz v1, :cond_f

    .line 527
    const/4 v2, 0x0

    :goto_9
    invoke-interface {v4}, Ljava/util/List;->size()I

    move-result v5

    if-ge v2, v5, :cond_f

    .line 528
    invoke-virtual {p1, v2}, Landroid/view/ViewGroup;->getChildAt(I)Landroid/view/View;

    move-result-object v5

    invoke-interface {v4, v2}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object v7

    if-eq v5, v7, :cond_e

    .line 529
    nop

    .line 530
    const/4 v1, 0x0

    goto :goto_a

    .line 527
    :cond_e
    add-int/lit8 v2, v2, 0x1

    goto :goto_9

    .line 534
    :cond_f
    :goto_a
    if-eqz v1, :cond_10

    return-void

    .line 536
    :cond_10
    const/4 v1, 0x0

    :goto_b
    invoke-interface {v4}, Ljava/util/List;->size()I

    move-result v2

    if-ge v1, v2, :cond_16

    .line 537
    invoke-interface {v4, v1}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Landroid/view/View;

    .line 538
    if-eq v2, v3, :cond_12

    iget-object v5, p0, Lcom/google/android/inputmethod/pinyin/SimplifiedTraditionalToggleKeyView;->extraViews:Ljava/util/Map;

    invoke-interface {v5, v2}, Ljava/util/Map;->containsValue(Ljava/lang/Object;)Z

    move-result v5

    if-eqz v5, :cond_11

    goto :goto_c

    :cond_11
    const/4 v5, 0x0

    goto :goto_d

    :cond_12
    :goto_c
    const/4 v5, 0x1

    .line 539
    :goto_d
    if-nez v5, :cond_13

    goto :goto_e

    .line 540
    :cond_13
    invoke-virtual {p1, v2}, Landroid/view/ViewGroup;->indexOfChild(Landroid/view/View;)I

    move-result v5

    .line 541
    if-ne v5, v1, :cond_14

    goto :goto_e

    .line 542
    :cond_14
    if-ltz v5, :cond_15

    invoke-virtual {p1, v2}, Landroid/view/ViewGroup;->removeView(Landroid/view/View;)V

    .line 543
    :cond_15
    invoke-virtual {v2}, Landroid/view/View;->getLayoutParams()Landroid/view/ViewGroup$LayoutParams;

    move-result-object v5

    invoke-virtual {p1, v2, v1, v5}, Landroid/view/ViewGroup;->addView(Landroid/view/View;ILandroid/view/ViewGroup$LayoutParams;)V

    .line 536
    :goto_e
    add-int/lit8 v1, v1, 0x1

    goto :goto_b

    .line 545
    :cond_16
    return-void
.end method

.method public static bindAccessPointEntry(Landroid/view/View;Ljava/lang/String;)V
    .locals 7

    .line 183
    const-string v0, "id"

    :try_start_0
    invoke-virtual {p0}, Landroid/view/View;->getContext()Landroid/content/Context;

    move-result-object v1

    .line 184
    invoke-virtual {v1}, Landroid/content/Context;->getPackageName()Ljava/lang/String;

    move-result-object v2

    .line 185
    invoke-virtual {v1}, Landroid/content/Context;->getResources()Landroid/content/res/Resources;

    move-result-object v3

    const-string v4, "host"

    invoke-virtual {v3, v4, v0, v2}, Landroid/content/res/Resources;->getIdentifier(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)I

    move-result v3

    .line 186
    if-nez v3, :cond_0

    return-void

    .line 187
    :cond_0
    invoke-virtual {p0, v3}, Landroid/view/View;->findViewById(I)Landroid/view/View;

    move-result-object p0

    .line 188
    instance-of v3, p0, Landroid/view/ViewGroup;

    if-nez v3, :cond_1

    return-void

    .line 189
    :cond_1
    check-cast p0, Landroid/view/ViewGroup;

    .line 190
    invoke-virtual {v1}, Landroid/content/Context;->getResources()Landroid/content/res/Resources;

    move-result-object v3

    const-string v4, "icon"

    invoke-virtual {v3, v4, v0, v2}, Landroid/content/res/Resources;->getIdentifier(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)I

    move-result v3

    .line 191
    const/4 v4, 0x0

    if-eqz v3, :cond_2

    invoke-virtual {p0, v3}, Landroid/view/ViewGroup;->findViewById(I)Landroid/view/View;

    move-result-object v3

    goto :goto_0

    :cond_2
    move-object v3, v4

    .line 192
    :goto_0
    invoke-virtual {v1}, Landroid/content/Context;->getResources()Landroid/content/res/Resources;

    move-result-object v5

    const-string v6, "label"

    invoke-virtual {v5, v6, v0, v2}, Landroid/content/res/Resources;->getIdentifier(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)I

    move-result v0

    .line 193
    const-string v5, "access_point_simplified_traditional"

    invoke-virtual {v5, p1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result p1

    const/4 v5, 0x0

    if-nez p1, :cond_4

    .line 194
    invoke-static {p0, v0}, Lcom/google/android/inputmethod/pinyin/SimplifiedTraditionalToggleKeyView;->removeToolbarLabel(Landroid/view/ViewGroup;I)V

    .line 195
    if-eqz v3, :cond_3

    invoke-virtual {v3}, Landroid/view/View;->getVisibility()I

    move-result p0

    if-eqz p0, :cond_3

    .line 196
    invoke-virtual {v3, v5}, Landroid/view/View;->setVisibility(I)V

    .line 198
    :cond_3
    return-void

    .line 200
    :cond_4
    nop

    .line 201
    if-eqz v0, :cond_5

    .line 202
    invoke-virtual {p0, v0}, Landroid/view/ViewGroup;->findViewById(I)Landroid/view/View;

    move-result-object p1

    .line 203
    instance-of v6, p1, Landroid/widget/TextView;

    if-eqz v6, :cond_5

    move-object v4, p1

    check-cast v4, Landroid/widget/TextView;

    .line 205
    :cond_5
    if-eqz v4, :cond_6

    invoke-virtual {v4}, Landroid/widget/TextView;->getParent()Landroid/view/ViewParent;

    move-result-object p1

    if-eq p1, p0, :cond_a

    .line 206
    :cond_6
    invoke-virtual {v1}, Landroid/content/Context;->getResources()Landroid/content/res/Resources;

    move-result-object p1

    const-string v4, "softkey_header_action_label"

    const-string v6, "layout"

    invoke-virtual {p1, v4, v6, v2}, Landroid/content/res/Resources;->getIdentifier(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)I

    move-result p1

    .line 208
    if-nez p1, :cond_7

    return-void

    .line 209
    :cond_7
    invoke-static {v1}, Landroid/view/LayoutInflater;->from(Landroid/content/Context;)Landroid/view/LayoutInflater;

    move-result-object v2

    invoke-virtual {v2, p1, p0, v5}, Landroid/view/LayoutInflater;->inflate(ILandroid/view/ViewGroup;Z)Landroid/view/View;

    move-result-object p1

    .line 210
    instance-of v2, p1, Landroid/widget/TextView;

    if-nez v2, :cond_8

    return-void

    .line 211
    :cond_8
    move-object v4, p1

    check-cast v4, Landroid/widget/TextView;

    .line 212
    if-eqz v0, :cond_9

    invoke-virtual {v4, v0}, Landroid/widget/TextView;->setId(I)V

    .line 213
    :cond_9
    new-instance p1, Landroid/widget/FrameLayout$LayoutParams;

    const/4 v0, -0x1

    invoke-direct {p1, v0, v0}, Landroid/widget/FrameLayout$LayoutParams;-><init>(II)V

    .line 216
    const/16 v0, 0x11

    iput v0, p1, Landroid/widget/FrameLayout$LayoutParams;->gravity:I

    .line 217
    invoke-virtual {v4, v0}, Landroid/widget/TextView;->setGravity(I)V

    .line 218
    invoke-virtual {v4, v5}, Landroid/widget/TextView;->setVisibility(I)V

    .line 219
    const/4 v0, 0x2

    invoke-virtual {v4, v0}, Landroid/widget/TextView;->setImportantForAccessibility(I)V

    .line 220
    invoke-static {v1}, Lcom/google/android/inputmethod/pinyin/SimplifiedTraditionalToggleKeyView;->toolbarLabelAlpha(Landroid/content/Context;)I

    move-result v0

    int-to-float v0, v0

    const/high16 v1, 0x437f0000    # 255.0f

    div-float/2addr v0, v1

    invoke-virtual {v4, v0}, Landroid/widget/TextView;->setAlpha(F)V

    .line 221
    invoke-virtual {p0, v4, p1}, Landroid/view/ViewGroup;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    .line 223
    :cond_a
    if-eqz v3, :cond_b

    const/4 p1, 0x4

    invoke-virtual {v3, p1}, Landroid/view/View;->setVisibility(I)V

    .line 224
    :cond_b
    sget-object p1, Lcom/google/android/inputmethod/pinyin/SimplifiedTraditionalToggleKeyView;->TOOLBAR_LABELS:Ljava/util/WeakHashMap;

    new-instance v0, Ljava/lang/ref/WeakReference;

    invoke-direct {v0, v4}, Ljava/lang/ref/WeakReference;-><init>(Ljava/lang/Object;)V

    invoke-virtual {p1, p0, v0}, Ljava/util/WeakHashMap;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 225
    if-eqz v3, :cond_c

    .line 226
    sget-object p1, Lcom/google/android/inputmethod/pinyin/SimplifiedTraditionalToggleKeyView;->TOOLBAR_ICONS:Ljava/util/WeakHashMap;

    new-instance v0, Ljava/lang/ref/WeakReference;

    invoke-direct {v0, v3}, Ljava/lang/ref/WeakReference;-><init>(Ljava/lang/Object;)V

    invoke-virtual {p1, p0, v0}, Ljava/util/WeakHashMap;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    goto :goto_1

    .line 228
    :cond_c
    sget-object p1, Lcom/google/android/inputmethod/pinyin/SimplifiedTraditionalToggleKeyView;->TOOLBAR_ICONS:Ljava/util/WeakHashMap;

    invoke-virtual {p1, p0}, Ljava/util/WeakHashMap;->remove(Ljava/lang/Object;)Ljava/lang/Object;

    .line 230
    :goto_1
    invoke-static {p0, v4, v3}, Lcom/google/android/inputmethod/pinyin/SimplifiedTraditionalToggleKeyView;->updateToolbarLabel(Landroid/view/ViewGroup;Landroid/widget/TextView;Landroid/view/View;)V
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    .line 233
    goto :goto_2

    .line 231
    :catchall_0
    move-exception p0

    .line 234
    :goto_2
    return-void
.end method

.method private bindExtraListeners(Landroid/view/ViewGroup;)V
    .locals 2

    .line 548
    iget-boolean v0, p0, Lcom/google/android/inputmethod/pinyin/SimplifiedTraditionalToggleKeyView;->extrasBound:Z

    if-nez v0, :cond_4

    iget-object v0, p0, Lcom/google/android/inputmethod/pinyin/SimplifiedTraditionalToggleKeyView;->extraViews:Ljava/util/Map;

    invoke-interface {v0}, Ljava/util/Map;->isEmpty()Z

    move-result v0

    if-eqz v0, :cond_0

    goto :goto_2

    .line 549
    :cond_0
    invoke-direct {p0, p1}, Lcom/google/android/inputmethod/pinyin/SimplifiedTraditionalToggleKeyView;->findAccessPointsBar(Landroid/view/ViewGroup;)Lcom/google/android/apps/inputmethod/libs/framework/keyboard/widget/AccessPointsBar;

    move-result-object p1

    .line 550
    if-eqz p1, :cond_3

    invoke-virtual {p1}, Lcom/google/android/apps/inputmethod/libs/framework/keyboard/widget/AccessPointsBar;->compatHasSoftKeyViewListener()Z

    move-result v0

    if-nez v0, :cond_1

    goto :goto_1

    .line 551
    :cond_1
    iget-object v0, p0, Lcom/google/android/inputmethod/pinyin/SimplifiedTraditionalToggleKeyView;->extraViews:Ljava/util/Map;

    invoke-interface {v0}, Ljava/util/Map;->values()Ljava/util/Collection;

    move-result-object v0

    invoke-interface {v0}, Ljava/util/Collection;->iterator()Ljava/util/Iterator;

    move-result-object v0

    :goto_0
    invoke-interface {v0}, Ljava/util/Iterator;->hasNext()Z

    move-result v1

    if-eqz v1, :cond_2

    invoke-interface {v0}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Landroid/view/View;

    invoke-virtual {p1, v1}, Lcom/google/android/apps/inputmethod/libs/framework/keyboard/widget/AccessPointsBar;->compatBindPinnedView(Landroid/view/View;)V

    goto :goto_0

    .line 552
    :cond_2
    const/4 p1, 0x1

    iput-boolean p1, p0, Lcom/google/android/inputmethod/pinyin/SimplifiedTraditionalToggleKeyView;->extrasBound:Z

    .line 553
    return-void

    .line 550
    :cond_3
    :goto_1
    return-void

    .line 548
    :cond_4
    :goto_2
    return-void
.end method

.method private bindNativeHeaderLabel(Landroid/widget/TextView;I)V
    .locals 0

    .line 117
    iput-object p1, p0, Lcom/google/android/inputmethod/pinyin/SimplifiedTraditionalToggleKeyView;->nativeHeaderLabel:Landroid/widget/TextView;

    .line 118
    iput p2, p0, Lcom/google/android/inputmethod/pinyin/SimplifiedTraditionalToggleKeyView;->nativeHeaderLabelAlpha:I

    .line 119
    invoke-virtual {p1}, Landroid/widget/TextView;->getText()Ljava/lang/CharSequence;

    move-result-object p1

    .line 120
    if-eqz p1, :cond_0

    invoke-interface {p1}, Ljava/lang/CharSequence;->length()I

    move-result p2

    if-lez p2, :cond_0

    invoke-interface {p1}, Ljava/lang/CharSequence;->toString()Ljava/lang/String;

    move-result-object p1

    sput-object p1, Lcom/google/android/inputmethod/pinyin/SimplifiedTraditionalToggleKeyView;->latestHeaderLabelText:Ljava/lang/String;

    .line 121
    :cond_0
    invoke-direct {p0}, Lcom/google/android/inputmethod/pinyin/SimplifiedTraditionalToggleKeyView;->isLegacyEntryPinned()Z

    move-result p1

    invoke-direct {p0, p1}, Lcom/google/android/inputmethod/pinyin/SimplifiedTraditionalToggleKeyView;->applyNativeHeaderLabelState(Z)V

    .line 122
    return-void
.end method

.method private buildSignature(Landroid/view/ViewGroup;Landroid/view/View;)Ljava/lang/String;
    .locals 9

    .line 592
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    .line 593
    invoke-virtual {p1}, Landroid/view/ViewGroup;->getWidth()I

    move-result v1

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v1

    const/16 v2, 0x78

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(C)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {p1}, Landroid/view/ViewGroup;->getHeight()I

    move-result v2

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v1

    const/16 v2, 0x7c

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(C)Ljava/lang/StringBuilder;

    .line 594
    invoke-direct {p0, p1}, Lcom/google/android/inputmethod/pinyin/SimplifiedTraditionalToggleKeyView;->isOverlayVisible(Landroid/view/ViewGroup;)Z

    move-result v1

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Z)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(C)Ljava/lang/StringBuilder;

    .line 595
    const/4 v1, 0x0

    if-eqz p2, :cond_0

    const/4 p2, 0x1

    goto :goto_0

    :cond_0
    const/4 p2, 0x0

    :goto_0
    invoke-virtual {v0, p2}, Ljava/lang/StringBuilder;->append(Z)Ljava/lang/StringBuilder;

    move-result-object p2

    invoke-virtual {p2, v2}, Ljava/lang/StringBuilder;->append(C)Ljava/lang/StringBuilder;

    .line 596
    invoke-virtual {p1}, Landroid/view/ViewGroup;->getParent()Landroid/view/ViewParent;

    move-result-object p2

    instance-of p2, p2, Landroid/view/ViewGroup;

    const/4 v3, 0x0

    if-eqz p2, :cond_1

    .line 597
    invoke-virtual {p1}, Landroid/view/ViewGroup;->getParent()Landroid/view/ViewParent;

    move-result-object p2

    check-cast p2, Landroid/view/ViewGroup;

    goto :goto_1

    :cond_1
    move-object p2, v3

    .line 598
    :goto_1
    iget-object v4, p0, Lcom/google/android/inputmethod/pinyin/SimplifiedTraditionalToggleKeyView;->leftSlotIds:[I

    array-length v5, v4

    :goto_2
    const/16 v6, 0x2c

    const/4 v7, -0x1

    if-ge v1, v5, :cond_5

    aget v8, v4, v1

    .line 599
    if-eqz p2, :cond_3

    if-nez v8, :cond_2

    goto :goto_3

    :cond_2
    invoke-virtual {p2, v8}, Landroid/view/ViewGroup;->findViewById(I)Landroid/view/View;

    move-result-object v8

    goto :goto_4

    :cond_3
    :goto_3
    move-object v8, v3

    .line 600
    :goto_4
    if-nez v8, :cond_4

    goto :goto_5

    :cond_4
    invoke-virtual {v8}, Landroid/view/View;->getVisibility()I

    move-result v7

    :goto_5
    invoke-virtual {v0, v7}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v7

    invoke-virtual {v7, v6}, Ljava/lang/StringBuilder;->append(C)Ljava/lang/StringBuilder;

    .line 598
    add-int/lit8 v1, v1, 0x1

    goto :goto_2

    .line 602
    :cond_5
    invoke-direct {p0, p1}, Lcom/google/android/inputmethod/pinyin/SimplifiedTraditionalToggleKeyView;->findVoiceSlot(Landroid/view/ViewGroup;)Landroid/view/View;

    move-result-object p1

    .line 603
    if-nez p1, :cond_6

    goto :goto_6

    :cond_6
    invoke-virtual {p1}, Landroid/view/View;->getVisibility()I

    move-result v7

    :goto_6
    invoke-virtual {v0, v7}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object p1

    invoke-virtual {p1, v2}, Ljava/lang/StringBuilder;->append(C)Ljava/lang/StringBuilder;

    .line 604
    iget-object p1, p0, Lcom/google/android/inputmethod/pinyin/SimplifiedTraditionalToggleKeyView;->visiblePinnedHighToLow:Ljava/util/List;

    invoke-interface {p1}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object p1

    :goto_7
    invoke-interface {p1}, Ljava/util/Iterator;->hasNext()Z

    move-result p2

    if-eqz p2, :cond_7

    invoke-interface {p1}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object p2

    check-cast p2, Ljava/lang/String;

    invoke-virtual {v0, p2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p2

    invoke-virtual {p2, v6}, Ljava/lang/StringBuilder;->append(C)Ljava/lang/StringBuilder;

    goto :goto_7

    .line 605
    :cond_7
    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    return-object p1
.end method

.method private static currentToolbarLabelText(Landroid/content/Context;)Ljava/lang/String;
    .locals 4

    .line 273
    sget-object v0, Lcom/google/android/inputmethod/pinyin/SimplifiedTraditionalToggleKeyView;->ACTIVE:Ljava/util/List;

    monitor-enter v0

    .line 274
    :try_start_0
    sget-object v1, Lcom/google/android/inputmethod/pinyin/SimplifiedTraditionalToggleKeyView;->ACTIVE:Ljava/util/List;

    invoke-interface {v1}, Ljava/util/List;->size()I

    move-result v1

    add-int/lit8 v1, v1, -0x1

    :goto_0
    if-ltz v1, :cond_3

    .line 275
    sget-object v2, Lcom/google/android/inputmethod/pinyin/SimplifiedTraditionalToggleKeyView;->ACTIVE:Ljava/util/List;

    invoke-interface {v2, v1}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Ljava/lang/ref/WeakReference;

    invoke-virtual {v2}, Ljava/lang/ref/WeakReference;->get()Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Lcom/google/android/inputmethod/pinyin/SimplifiedTraditionalToggleKeyView;

    .line 276
    if-eqz v2, :cond_2

    invoke-virtual {v2}, Lcom/google/android/inputmethod/pinyin/SimplifiedTraditionalToggleKeyView;->isAttachedToWindow()Z

    move-result v3

    if-nez v3, :cond_0

    goto :goto_1

    .line 277
    :cond_0
    iget-object v3, v2, Lcom/google/android/inputmethod/pinyin/SimplifiedTraditionalToggleKeyView;->nativeHeaderLabel:Landroid/widget/TextView;

    if-nez v3, :cond_1

    goto :goto_1

    .line 278
    :cond_1
    iget-object v2, v2, Lcom/google/android/inputmethod/pinyin/SimplifiedTraditionalToggleKeyView;->nativeHeaderLabel:Landroid/widget/TextView;

    invoke-virtual {v2}, Landroid/widget/TextView;->getText()Ljava/lang/CharSequence;

    move-result-object v2

    .line 279
    if-eqz v2, :cond_2

    invoke-interface {v2}, Ljava/lang/CharSequence;->length()I

    move-result v3

    if-lez v3, :cond_2

    invoke-interface {v2}, Ljava/lang/CharSequence;->toString()Ljava/lang/String;

    move-result-object p0

    monitor-exit v0

    return-object p0

    .line 274
    :cond_2
    :goto_1
    add-int/lit8 v1, v1, -0x1

    goto :goto_0

    .line 281
    :cond_3
    monitor-exit v0
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    .line 282
    sget-object v0, Lcom/google/android/inputmethod/pinyin/SimplifiedTraditionalToggleKeyView;->latestHeaderLabelText:Ljava/lang/String;

    if-eqz v0, :cond_4

    sget-object p0, Lcom/google/android/inputmethod/pinyin/SimplifiedTraditionalToggleKeyView;->latestHeaderLabelText:Ljava/lang/String;

    return-object p0

    .line 283
    :cond_4
    invoke-virtual {p0}, Landroid/content/Context;->getResources()Landroid/content/res/Resources;

    move-result-object v0

    const-string v1, "label_simplified_chinese_mode"

    const-string v2, "string"

    .line 284
    invoke-virtual {p0}, Landroid/content/Context;->getPackageName()Ljava/lang/String;

    move-result-object v3

    .line 283
    invoke-virtual {v0, v1, v2, v3}, Landroid/content/res/Resources;->getIdentifier(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)I

    move-result v0

    .line 285
    if-nez v0, :cond_5

    const/4 p0, 0x0

    goto :goto_2

    :cond_5
    invoke-virtual {p0, v0}, Landroid/content/Context;->getString(I)Ljava/lang/String;

    move-result-object p0

    :goto_2
    return-object p0

    .line 281
    :catchall_0
    move-exception p0

    :try_start_1
    monitor-exit v0
    :try_end_1
    .catchall {:try_start_1 .. :try_end_1} :catchall_0

    goto :goto_4

    :goto_3
    throw p0

    :goto_4
    goto :goto_3
.end method

.method private static descendantRect(Landroid/view/ViewGroup;Landroid/view/View;)Landroid/graphics/Rect;
    .locals 4

    .line 842
    new-instance v0, Landroid/graphics/Rect;

    invoke-virtual {p1}, Landroid/view/View;->getWidth()I

    move-result v1

    invoke-virtual {p1}, Landroid/view/View;->getHeight()I

    move-result v2

    const/4 v3, 0x0

    invoke-direct {v0, v3, v3, v1, v2}, Landroid/graphics/Rect;-><init>(IIII)V

    .line 843
    invoke-virtual {p0, p1, v0}, Landroid/view/ViewGroup;->offsetDescendantRectToMyCoords(Landroid/view/View;Landroid/graphics/Rect;)V

    .line 844
    return-object v0
.end method

.method private ensureExtraView(Landroid/view/ViewGroup;Ljava/lang/String;Ljava/lang/Object;)Z
    .locals 6

    .line 450
    iget-object v0, p0, Lcom/google/android/inputmethod/pinyin/SimplifiedTraditionalToggleKeyView;->extraViews:Ljava/util/Map;

    invoke-interface {v0, p2}, Ljava/util/Map;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Landroid/view/View;

    .line 451
    if-eqz v0, :cond_0

    invoke-virtual {v0}, Landroid/view/View;->getParent()Landroid/view/ViewParent;

    move-result-object v1

    if-eq v1, p1, :cond_0

    .line 452
    iget-object v0, p0, Lcom/google/android/inputmethod/pinyin/SimplifiedTraditionalToggleKeyView;->extraViews:Ljava/util/Map;

    invoke-interface {v0, p2}, Ljava/util/Map;->remove(Ljava/lang/Object;)Ljava/lang/Object;

    .line 453
    iget-object v0, p0, Lcom/google/android/inputmethod/pinyin/SimplifiedTraditionalToggleKeyView;->extraEntries:Ljava/util/Map;

    invoke-interface {v0, p2}, Ljava/util/Map;->remove(Ljava/lang/Object;)Ljava/lang/Object;

    .line 454
    const/4 v0, 0x0

    .line 456
    :cond_0
    const/4 v1, 0x1

    if-eqz v0, :cond_1

    iget-object v2, p0, Lcom/google/android/inputmethod/pinyin/SimplifiedTraditionalToggleKeyView;->extraEntries:Ljava/util/Map;

    invoke-interface {v2, p2}, Ljava/util/Map;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v2

    if-ne v2, p3, :cond_1

    return v1

    .line 457
    :cond_1
    if-eqz v0, :cond_2

    .line 458
    invoke-virtual {p1, v0}, Landroid/view/ViewGroup;->removeView(Landroid/view/View;)V

    .line 459
    iget-object v0, p0, Lcom/google/android/inputmethod/pinyin/SimplifiedTraditionalToggleKeyView;->extraViews:Ljava/util/Map;

    invoke-interface {v0, p2}, Ljava/util/Map;->remove(Ljava/lang/Object;)Ljava/lang/Object;

    .line 460
    iget-object v0, p0, Lcom/google/android/inputmethod/pinyin/SimplifiedTraditionalToggleKeyView;->extraEntries:Ljava/util/Map;

    invoke-interface {v0, p2}, Ljava/util/Map;->remove(Ljava/lang/Object;)Ljava/lang/Object;

    .line 463
    :cond_2
    invoke-direct {p0, p1}, Lcom/google/android/inputmethod/pinyin/SimplifiedTraditionalToggleKeyView;->findAccessPointsBar(Landroid/view/ViewGroup;)Lcom/google/android/apps/inputmethod/libs/framework/keyboard/widget/AccessPointsBar;

    move-result-object v0

    .line 464
    const/4 v2, 0x0

    if-nez v0, :cond_3

    return v2

    .line 467
    :cond_3
    :try_start_0
    invoke-virtual {v0, p1, p3}, Lcom/google/android/apps/inputmethod/libs/framework/keyboard/widget/AccessPointsBar;->compatCreatePinnedView(Landroid/view/ViewGroup;Ljava/lang/Object;)Landroid/view/View;

    move-result-object v0
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    .line 470
    nop

    .line 471
    if-nez v0, :cond_4

    return v2

    .line 473
    :cond_4
    invoke-direct {p0, p1}, Lcom/google/android/inputmethod/pinyin/SimplifiedTraditionalToggleKeyView;->findVoiceSlot(Landroid/view/ViewGroup;)Landroid/view/View;

    move-result-object p1

    .line 474
    if-eqz p1, :cond_5

    move-object v3, p1

    goto :goto_0

    :cond_5
    move-object v3, p0

    .line 475
    :goto_0
    invoke-virtual {v3}, Landroid/view/View;->getBackground()Landroid/graphics/drawable/Drawable;

    move-result-object v4

    invoke-direct {p0, v0, v4}, Lcom/google/android/inputmethod/pinyin/SimplifiedTraditionalToggleKeyView;->applyHeaderBackground(Landroid/view/View;Landroid/graphics/drawable/Drawable;)V

    .line 476
    nop

    .line 477
    if-eqz p1, :cond_6

    invoke-virtual {p1}, Landroid/view/View;->getLayoutParams()Landroid/view/ViewGroup$LayoutParams;

    move-result-object v4

    instance-of v4, v4, Landroid/widget/LinearLayout$LayoutParams;

    if-eqz v4, :cond_6

    .line 478
    nop

    .line 479
    invoke-virtual {p1}, Landroid/view/View;->getLayoutParams()Landroid/view/ViewGroup$LayoutParams;

    move-result-object p1

    check-cast p1, Landroid/widget/LinearLayout$LayoutParams;

    .line 480
    iget v4, p1, Landroid/widget/LinearLayout$LayoutParams;->weight:F

    const/4 v5, 0x0

    cmpl-float v4, v4, v5

    if-lez v4, :cond_6

    iget p1, p1, Landroid/widget/LinearLayout$LayoutParams;->weight:F

    goto :goto_1

    .line 482
    :cond_6
    const/high16 p1, 0x3f800000    # 1.0f

    :goto_1
    new-instance v4, Landroid/widget/LinearLayout$LayoutParams;

    const/4 v5, -0x1

    invoke-direct {v4, v2, v5, p1}, Landroid/widget/LinearLayout$LayoutParams;-><init>(IIF)V

    invoke-virtual {v0, v4}, Landroid/view/View;->setLayoutParams(Landroid/view/ViewGroup$LayoutParams;)V

    .line 484
    invoke-virtual {v3}, Landroid/view/View;->getTag()Ljava/lang/Object;

    move-result-object p1

    invoke-virtual {v0, p1}, Landroid/view/View;->setTag(Ljava/lang/Object;)V

    .line 485
    invoke-static {v0}, Lcom/google/android/inputmethod/pinyin/SimplifiedTraditionalToggleKeyView;->stripAccessPointBackground(Landroid/view/View;)V

    .line 486
    invoke-direct {p0, v0, v3}, Lcom/google/android/inputmethod/pinyin/SimplifiedTraditionalToggleKeyView;->applyNativeHeaderIconAlpha(Landroid/view/View;Landroid/view/View;)V

    .line 487
    iget-object p1, p0, Lcom/google/android/inputmethod/pinyin/SimplifiedTraditionalToggleKeyView;->extraViews:Ljava/util/Map;

    invoke-interface {p1, p2, v0}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 488
    iget-object p1, p0, Lcom/google/android/inputmethod/pinyin/SimplifiedTraditionalToggleKeyView;->extraEntries:Ljava/util/Map;

    invoke-interface {p1, p2, p3}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 489
    return v1

    .line 468
    :catchall_0
    move-exception p1

    .line 469
    return v2
.end method

.method private ensureHeaderIds()V
    .locals 6

    .line 817
    iget-boolean v0, p0, Lcom/google/android/inputmethod/pinyin/SimplifiedTraditionalToggleKeyView;->headerIdsResolved:Z

    if-eqz v0, :cond_0

    return-void

    .line 818
    :cond_0
    const/4 v0, 0x1

    iput-boolean v0, p0, Lcom/google/android/inputmethod/pinyin/SimplifiedTraditionalToggleKeyView;->headerIdsResolved:Z

    .line 819
    invoke-virtual {p0}, Lcom/google/android/inputmethod/pinyin/SimplifiedTraditionalToggleKeyView;->getContext()Landroid/content/Context;

    move-result-object v0

    invoke-virtual {v0}, Landroid/content/Context;->getPackageName()Ljava/lang/String;

    move-result-object v0

    .line 820
    invoke-virtual {p0}, Lcom/google/android/inputmethod/pinyin/SimplifiedTraditionalToggleKeyView;->getResources()Landroid/content/res/Resources;

    move-result-object v1

    const-string v2, "key_pos_header_voice"

    const-string v3, "id"

    invoke-virtual {v1, v2, v3, v0}, Landroid/content/res/Resources;->getIdentifier(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)I

    move-result v1

    iput v1, p0, Lcom/google/android/inputmethod/pinyin/SimplifiedTraditionalToggleKeyView;->voiceSlotId:I

    .line 821
    invoke-virtual {p0}, Lcom/google/android/inputmethod/pinyin/SimplifiedTraditionalToggleKeyView;->getResources()Landroid/content/res/Resources;

    move-result-object v1

    const-string v2, "access_points_overlay_view"

    invoke-virtual {v1, v2, v3, v0}, Landroid/content/res/Resources;->getIdentifier(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)I

    move-result v1

    iput v1, p0, Lcom/google/android/inputmethod/pinyin/SimplifiedTraditionalToggleKeyView;->overlaySlotId:I

    .line 822
    const/4 v1, 0x0

    :goto_0
    sget-object v2, Lcom/google/android/inputmethod/pinyin/SimplifiedTraditionalToggleKeyView;->LEFT_SLOT_IDS:[Ljava/lang/String;

    array-length v2, v2

    if-ge v1, v2, :cond_1

    .line 823
    iget-object v2, p0, Lcom/google/android/inputmethod/pinyin/SimplifiedTraditionalToggleKeyView;->leftSlotIds:[I

    invoke-virtual {p0}, Lcom/google/android/inputmethod/pinyin/SimplifiedTraditionalToggleKeyView;->getResources()Landroid/content/res/Resources;

    move-result-object v4

    sget-object v5, Lcom/google/android/inputmethod/pinyin/SimplifiedTraditionalToggleKeyView;->LEFT_SLOT_IDS:[Ljava/lang/String;

    aget-object v5, v5, v1

    invoke-virtual {v4, v5, v3, v0}, Landroid/content/res/Resources;->getIdentifier(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)I

    move-result v4

    aput v4, v2, v1

    .line 822
    add-int/lit8 v1, v1, 0x1

    goto :goto_0

    .line 825
    :cond_1
    return-void
.end method

.method private ensurePreferencesBound()V
    .locals 3

    .line 383
    iget-object v0, p0, Lcom/google/android/inputmethod/pinyin/SimplifiedTraditionalToggleKeyView;->preferences:Landroid/content/SharedPreferences;

    if-nez v0, :cond_1

    invoke-virtual {p0}, Lcom/google/android/inputmethod/pinyin/SimplifiedTraditionalToggleKeyView;->getContext()Landroid/content/Context;

    move-result-object v0

    invoke-static {v0}, Lcom/google/android/inputmethod/pinyin/SimplifiedTraditionalToggleKeyView;->isUserLocked(Landroid/content/Context;)Z

    move-result v0

    if-eqz v0, :cond_0

    goto :goto_0

    .line 385
    :cond_0
    :try_start_0
    invoke-virtual {p0}, Lcom/google/android/inputmethod/pinyin/SimplifiedTraditionalToggleKeyView;->getContext()Landroid/content/Context;

    move-result-object v0

    const-string v1, "floating_keyboard_preferences"

    const/4 v2, 0x0

    invoke-virtual {v0, v1, v2}, Landroid/content/Context;->getSharedPreferences(Ljava/lang/String;I)Landroid/content/SharedPreferences;

    move-result-object v0

    iput-object v0, p0, Lcom/google/android/inputmethod/pinyin/SimplifiedTraditionalToggleKeyView;->preferences:Landroid/content/SharedPreferences;

    .line 386
    iget-object v0, p0, Lcom/google/android/inputmethod/pinyin/SimplifiedTraditionalToggleKeyView;->preferences:Landroid/content/SharedPreferences;

    invoke-interface {v0, p0}, Landroid/content/SharedPreferences;->registerOnSharedPreferenceChangeListener(Landroid/content/SharedPreferences$OnSharedPreferenceChangeListener;)V
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    .line 390
    nop

    .line 391
    invoke-virtual {p0}, Lcom/google/android/inputmethod/pinyin/SimplifiedTraditionalToggleKeyView;->getContext()Landroid/content/Context;

    move-result-object v0

    invoke-static {v0}, Lcom/google/android/inputmethod/pinyin/AccessPointsOrder;->refreshHeaderPins(Landroid/content/Context;)V

    .line 392
    return-void

    .line 387
    :catchall_0
    move-exception v0

    .line 388
    const/4 v0, 0x0

    iput-object v0, p0, Lcom/google/android/inputmethod/pinyin/SimplifiedTraditionalToggleKeyView;->preferences:Landroid/content/SharedPreferences;

    .line 389
    return-void

    .line 383
    :cond_1
    :goto_0
    return-void
.end method

.method private entryIconId()I
    .locals 4

    .line 661
    iget v0, p0, Lcom/google/android/inputmethod/pinyin/SimplifiedTraditionalToggleKeyView;->entryIconId:I

    if-nez v0, :cond_0

    .line 662
    invoke-virtual {p0}, Lcom/google/android/inputmethod/pinyin/SimplifiedTraditionalToggleKeyView;->getResources()Landroid/content/res/Resources;

    move-result-object v0

    .line 663
    invoke-virtual {p0}, Lcom/google/android/inputmethod/pinyin/SimplifiedTraditionalToggleKeyView;->getContext()Landroid/content/Context;

    move-result-object v1

    invoke-virtual {v1}, Landroid/content/Context;->getPackageName()Ljava/lang/String;

    move-result-object v1

    .line 662
    const-string v2, "icon"

    const-string v3, "id"

    invoke-virtual {v0, v2, v3, v1}, Landroid/content/res/Resources;->getIdentifier(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)I

    move-result v0

    iput v0, p0, Lcom/google/android/inputmethod/pinyin/SimplifiedTraditionalToggleKeyView;->entryIconId:I

    .line 665
    :cond_0
    iget v0, p0, Lcom/google/android/inputmethod/pinyin/SimplifiedTraditionalToggleKeyView;->entryIconId:I

    return v0
.end method

.method private findAccessPointsBar(Landroid/view/ViewGroup;)Lcom/google/android/apps/inputmethod/libs/framework/keyboard/widget/AccessPointsBar;
    .locals 4

    .line 832
    invoke-virtual {p1}, Landroid/view/ViewGroup;->getParent()Landroid/view/ViewParent;

    move-result-object v0

    instance-of v0, v0, Landroid/view/ViewGroup;

    const/4 v1, 0x0

    if-nez v0, :cond_0

    return-object v1

    .line 833
    :cond_0
    invoke-virtual {p1}, Landroid/view/ViewGroup;->getParent()Landroid/view/ViewParent;

    move-result-object p1

    check-cast p1, Landroid/view/ViewGroup;

    .line 834
    const/4 v0, 0x0

    :goto_0
    invoke-virtual {p1}, Landroid/view/ViewGroup;->getChildCount()I

    move-result v2

    if-ge v0, v2, :cond_2

    .line 835
    invoke-virtual {p1, v0}, Landroid/view/ViewGroup;->getChildAt(I)Landroid/view/View;

    move-result-object v2

    .line 836
    instance-of v3, v2, Lcom/google/android/apps/inputmethod/libs/framework/keyboard/widget/AccessPointsBar;

    if-eqz v3, :cond_1

    check-cast v2, Lcom/google/android/apps/inputmethod/libs/framework/keyboard/widget/AccessPointsBar;

    return-object v2

    .line 834
    :cond_1
    add-int/lit8 v0, v0, 0x1

    goto :goto_0

    .line 838
    :cond_2
    return-object v1
.end method

.method private findEditEntry(Landroid/view/ViewGroup;)Landroid/view/View;
    .locals 4

    .line 809
    const/4 v0, 0x0

    :goto_0
    invoke-virtual {p1}, Landroid/view/ViewGroup;->getChildCount()I

    move-result v1

    if-ge v0, v1, :cond_1

    .line 810
    invoke-virtual {p1, v0}, Landroid/view/ViewGroup;->getChildAt(I)Landroid/view/View;

    move-result-object v1

    .line 811
    const-string v2, "floating_edit_entry"

    invoke-virtual {v1}, Landroid/view/View;->getTag()Ljava/lang/Object;

    move-result-object v3

    invoke-virtual {v2, v3}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v2

    if-eqz v2, :cond_0

    return-object v1

    .line 809
    :cond_0
    add-int/lit8 v0, v0, 0x1

    goto :goto_0

    .line 813
    :cond_1
    const/4 p1, 0x0

    return-object p1
.end method

.method private findEntryIcon(Landroid/view/View;)Landroid/view/View;
    .locals 1

    .line 669
    invoke-direct {p0}, Lcom/google/android/inputmethod/pinyin/SimplifiedTraditionalToggleKeyView;->entryIconId()I

    move-result v0

    .line 670
    if-eqz v0, :cond_0

    .line 671
    invoke-virtual {p1, v0}, Landroid/view/View;->findViewById(I)Landroid/view/View;

    move-result-object v0

    .line 672
    if-eqz v0, :cond_0

    return-object v0

    .line 674
    :cond_0
    invoke-static {p1}, Lcom/google/android/inputmethod/pinyin/SimplifiedTraditionalToggleKeyView;->findTaggedIcon(Landroid/view/View;)Landroid/view/View;

    move-result-object p1

    return-object p1
.end method

.method private static findTaggedIcon(Landroid/view/View;)Landroid/view/View;
    .locals 3

    .line 678
    const-string v0, ".icon"

    invoke-virtual {p0}, Landroid/view/View;->getTag()Ljava/lang/Object;

    move-result-object v1

    invoke-virtual {v0, v1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_0

    return-object p0

    .line 679
    :cond_0
    instance-of v0, p0, Landroid/view/ViewGroup;

    const/4 v1, 0x0

    if-nez v0, :cond_1

    return-object v1

    .line 680
    :cond_1
    check-cast p0, Landroid/view/ViewGroup;

    .line 681
    const/4 v0, 0x0

    :goto_0
    invoke-virtual {p0}, Landroid/view/ViewGroup;->getChildCount()I

    move-result v2

    if-ge v0, v2, :cond_3

    .line 682
    invoke-virtual {p0, v0}, Landroid/view/ViewGroup;->getChildAt(I)Landroid/view/View;

    move-result-object v2

    invoke-static {v2}, Lcom/google/android/inputmethod/pinyin/SimplifiedTraditionalToggleKeyView;->findTaggedIcon(Landroid/view/View;)Landroid/view/View;

    move-result-object v2

    .line 683
    if-eqz v2, :cond_2

    return-object v2

    .line 681
    :cond_2
    add-int/lit8 v0, v0, 0x1

    goto :goto_0

    .line 685
    :cond_3
    return-object v1
.end method

.method private findVoiceSlot(Landroid/view/ViewGroup;)Landroid/view/View;
    .locals 1

    .line 828
    iget v0, p0, Lcom/google/android/inputmethod/pinyin/SimplifiedTraditionalToggleKeyView;->voiceSlotId:I

    if-nez v0, :cond_0

    const/4 p1, 0x0

    goto :goto_0

    :cond_0
    iget v0, p0, Lcom/google/android/inputmethod/pinyin/SimplifiedTraditionalToggleKeyView;->voiceSlotId:I

    invoke-virtual {p1, v0}, Landroid/view/ViewGroup;->findViewById(I)Landroid/view/View;

    move-result-object p1

    :goto_0
    return-object p1
.end method

.method public static hasActiveHeader()Z
    .locals 3

    .line 168
    sget-object v0, Lcom/google/android/inputmethod/pinyin/SimplifiedTraditionalToggleKeyView;->ACTIVE:Ljava/util/List;

    monitor-enter v0

    .line 169
    :try_start_0
    sget-object v1, Lcom/google/android/inputmethod/pinyin/SimplifiedTraditionalToggleKeyView;->ACTIVE:Ljava/util/List;

    .line 170
    invoke-interface {v1}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object v1

    .line 171
    :goto_0
    invoke-interface {v1}, Ljava/util/Iterator;->hasNext()Z

    move-result v2

    if-eqz v2, :cond_2

    .line 172
    invoke-interface {v1}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Ljava/lang/ref/WeakReference;

    invoke-virtual {v2}, Ljava/lang/ref/WeakReference;->get()Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Lcom/google/android/inputmethod/pinyin/SimplifiedTraditionalToggleKeyView;

    .line 173
    if-nez v2, :cond_0

    invoke-interface {v1}, Ljava/util/Iterator;->remove()V

    goto :goto_1

    .line 174
    :cond_0
    invoke-virtual {v2}, Lcom/google/android/inputmethod/pinyin/SimplifiedTraditionalToggleKeyView;->isAttachedToWindow()Z

    move-result v2

    if-eqz v2, :cond_1

    monitor-exit v0

    const/4 v0, 0x1

    return v0

    .line 175
    :cond_1
    :goto_1
    goto :goto_0

    .line 176
    :cond_2
    monitor-exit v0

    .line 177
    const/4 v0, 0x0

    return v0

    .line 176
    :catchall_0
    move-exception v1

    monitor-exit v0
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    goto :goto_3

    :goto_2
    throw v1

    :goto_3
    goto :goto_2
.end method

.method private static iconAlpha(Landroid/view/View;)I
    .locals 1

    .line 653
    instance-of v0, p0, Landroid/widget/ImageView;

    if-eqz v0, :cond_0

    .line 654
    check-cast p0, Landroid/widget/ImageView;

    .line 655
    invoke-virtual {p0}, Landroid/widget/ImageView;->getImageAlpha()I

    move-result v0

    int-to-float v0, v0

    invoke-virtual {p0}, Landroid/widget/ImageView;->getAlpha()F

    move-result p0

    mul-float v0, v0, p0

    invoke-static {v0}, Ljava/lang/Math;->round(F)I

    move-result p0

    return p0

    .line 657
    :cond_0
    invoke-virtual {p0}, Landroid/view/View;->getAlpha()F

    move-result p0

    const/high16 v0, 0x437f0000    # 255.0f

    mul-float p0, p0, v0

    invoke-static {p0}, Ljava/lang/Math;->round(F)I

    move-result p0

    return p0
.end method

.method private isLegacyEntryPinned()Z
    .locals 7

    .line 130
    const-string v0, "pinned"

    invoke-virtual {p0}, Lcom/google/android/inputmethod/pinyin/SimplifiedTraditionalToggleKeyView;->getContext()Landroid/content/Context;

    move-result-object v1

    invoke-static {v1}, Lcom/google/android/inputmethod/pinyin/SimplifiedTraditionalToggleKeyView;->isUserLocked(Landroid/content/Context;)Z

    move-result v1

    const/4 v2, 0x1

    if-eqz v1, :cond_0

    return v2

    .line 131
    :cond_0
    invoke-static {}, Lcom/google/android/inputmethod/pinyin/AccessPointsOrder;->currentPinnedIds()Ljava/util/List;

    move-result-object v1

    .line 132
    invoke-interface {v1}, Ljava/util/List;->isEmpty()Z

    move-result v3

    const-string v4, "access_point_simplified_traditional"

    if-nez v3, :cond_1

    invoke-interface {v1, v4}, Ljava/util/List;->contains(Ljava/lang/Object;)Z

    move-result v0

    return v0

    .line 134
    :cond_1
    nop

    .line 135
    :try_start_0
    invoke-virtual {p0}, Lcom/google/android/inputmethod/pinyin/SimplifiedTraditionalToggleKeyView;->getContext()Landroid/content/Context;

    move-result-object v1

    const-string v3, "floating_keyboard_preferences"

    const/4 v5, 0x0

    invoke-virtual {v1, v3, v5}, Landroid/content/Context;->getSharedPreferences(Ljava/lang/String;I)Landroid/content/SharedPreferences;

    move-result-object v1

    .line 136
    invoke-interface {v1, v0}, Landroid/content/SharedPreferences;->contains(Ljava/lang/String;)Z

    move-result v3

    if-eqz v3, :cond_4

    .line 137
    const-string v3, ""

    invoke-interface {v1, v0, v3}, Landroid/content/SharedPreferences;->getString(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    .line 138
    if-eqz v0, :cond_3

    .line 139
    const-string v1, "\\|"

    invoke-virtual {v0, v1}, Ljava/lang/String;->split(Ljava/lang/String;)[Ljava/lang/String;

    move-result-object v0

    array-length v1, v0

    const/4 v3, 0x0

    :goto_0
    if-ge v3, v1, :cond_3

    aget-object v6, v0, v3

    .line 140
    invoke-virtual {v4, v6}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v6
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    if-eqz v6, :cond_2

    return v2

    .line 139
    :cond_2
    add-int/lit8 v3, v3, 0x1

    goto :goto_0

    .line 143
    :cond_3
    return v5

    .line 147
    :cond_4
    goto :goto_1

    .line 145
    :catchall_0
    move-exception v0

    .line 148
    :goto_1
    invoke-virtual {p0}, Lcom/google/android/inputmethod/pinyin/SimplifiedTraditionalToggleKeyView;->getContext()Landroid/content/Context;

    move-result-object v0

    invoke-static {v0}, Lcom/google/android/inputmethod/pinyin/AccessPointsOrder;->readLegacyToggle(Landroid/content/Context;)Z

    move-result v0

    return v0
.end method

.method private isOverlayVisible(Landroid/view/ViewGroup;)Z
    .locals 3

    .line 797
    invoke-virtual {p1}, Landroid/view/ViewGroup;->getParent()Landroid/view/ViewParent;

    move-result-object v0

    instance-of v0, v0, Landroid/view/ViewGroup;

    const/4 v1, 0x0

    if-eqz v0, :cond_0

    .line 798
    invoke-virtual {p1}, Landroid/view/ViewGroup;->getParent()Landroid/view/ViewParent;

    move-result-object p1

    check-cast p1, Landroid/view/ViewGroup;

    goto :goto_0

    :cond_0
    move-object p1, v1

    .line 799
    :goto_0
    const/4 v0, 0x0

    if-nez p1, :cond_1

    return v0

    .line 800
    :cond_1
    iget v2, p0, Lcom/google/android/inputmethod/pinyin/SimplifiedTraditionalToggleKeyView;->overlaySlotId:I

    if-nez v2, :cond_2

    goto :goto_1

    :cond_2
    iget v1, p0, Lcom/google/android/inputmethod/pinyin/SimplifiedTraditionalToggleKeyView;->overlaySlotId:I

    invoke-virtual {p1, v1}, Landroid/view/ViewGroup;->findViewById(I)Landroid/view/View;

    move-result-object v1

    .line 801
    :goto_1
    if-eqz v1, :cond_3

    invoke-virtual {v1}, Landroid/view/View;->getVisibility()I

    move-result p1

    if-nez p1, :cond_3

    const/4 v0, 0x1

    :cond_3
    return v0
.end method

.method private static isUserLocked(Landroid/content/Context;)Z
    .locals 3

    .line 100
    const/4 v0, 0x0

    if-eqz p0, :cond_2

    sget v1, Landroid/os/Build$VERSION;->SDK_INT:I

    const/16 v2, 0x18

    if-ge v1, v2, :cond_0

    goto :goto_0

    .line 103
    :cond_0
    const-class v1, Landroid/os/UserManager;

    .line 104
    invoke-virtual {p0, v1}, Landroid/content/Context;->getSystemService(Ljava/lang/Class;)Ljava/lang/Object;

    move-result-object p0

    check-cast p0, Landroid/os/UserManager;

    .line 105
    if-eqz p0, :cond_1

    invoke-virtual {p0}, Landroid/os/UserManager;->isUserUnlocked()Z

    move-result p0

    if-nez p0, :cond_1

    const/4 v0, 0x1

    :cond_1
    return v0

    .line 101
    :cond_2
    :goto_0
    return v0
.end method

.method private parentSlots()Landroid/view/ViewGroup;
    .locals 1

    .line 805
    invoke-virtual {p0}, Lcom/google/android/inputmethod/pinyin/SimplifiedTraditionalToggleKeyView;->getParent()Landroid/view/ViewParent;

    move-result-object v0

    instance-of v0, v0, Landroid/view/ViewGroup;

    if-eqz v0, :cond_0

    invoke-virtual {p0}, Lcom/google/android/inputmethod/pinyin/SimplifiedTraditionalToggleKeyView;->getParent()Landroid/view/ViewParent;

    move-result-object v0

    check-cast v0, Landroid/view/ViewGroup;

    goto :goto_0

    :cond_0
    const/4 v0, 0x0

    :goto_0
    return-object v0
.end method

.method static refreshAllPins()V
    .locals 4

    .line 152
    new-instance v0, Ljava/util/ArrayList;

    invoke-direct {v0}, Ljava/util/ArrayList;-><init>()V

    .line 154
    sget-object v1, Lcom/google/android/inputmethod/pinyin/SimplifiedTraditionalToggleKeyView;->ACTIVE:Ljava/util/List;

    monitor-enter v1

    .line 155
    :try_start_0
    sget-object v2, Lcom/google/android/inputmethod/pinyin/SimplifiedTraditionalToggleKeyView;->ACTIVE:Ljava/util/List;

    .line 156
    invoke-interface {v2}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object v2

    .line 157
    :goto_0
    invoke-interface {v2}, Ljava/util/Iterator;->hasNext()Z

    move-result v3

    if-eqz v3, :cond_1

    .line 158
    invoke-interface {v2}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v3

    check-cast v3, Ljava/lang/ref/WeakReference;

    invoke-virtual {v3}, Ljava/lang/ref/WeakReference;->get()Ljava/lang/Object;

    move-result-object v3

    check-cast v3, Lcom/google/android/inputmethod/pinyin/SimplifiedTraditionalToggleKeyView;

    .line 159
    if-nez v3, :cond_0

    invoke-interface {v2}, Ljava/util/Iterator;->remove()V

    goto :goto_1

    .line 160
    :cond_0
    invoke-interface {v0, v3}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    .line 161
    :goto_1
    goto :goto_0

    .line 162
    :cond_1
    monitor-exit v1
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    .line 163
    invoke-interface {v0}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object v0

    :goto_2
    invoke-interface {v0}, Ljava/util/Iterator;->hasNext()Z

    move-result v1

    if-eqz v1, :cond_2

    invoke-interface {v0}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Lcom/google/android/inputmethod/pinyin/SimplifiedTraditionalToggleKeyView;

    invoke-direct {v1}, Lcom/google/android/inputmethod/pinyin/SimplifiedTraditionalToggleKeyView;->refreshPinnedState()V

    goto :goto_2

    .line 164
    :cond_2
    return-void

    .line 162
    :catchall_0
    move-exception v0

    :try_start_1
    monitor-exit v1
    :try_end_1
    .catchall {:try_start_1 .. :try_end_1} :catchall_0

    goto :goto_4

    :goto_3
    throw v0

    :goto_4
    goto :goto_3
.end method

.method private refreshPinnedState()V
    .locals 6

    .line 408
    iget-boolean v0, p0, Lcom/google/android/inputmethod/pinyin/SimplifiedTraditionalToggleKeyView;->attaching:Z

    if-eqz v0, :cond_0

    return-void

    .line 409
    :cond_0
    invoke-direct {p0}, Lcom/google/android/inputmethod/pinyin/SimplifiedTraditionalToggleKeyView;->parentSlots()Landroid/view/ViewGroup;

    move-result-object v0

    .line 410
    if-nez v0, :cond_1

    return-void

    .line 411
    :cond_1
    invoke-direct {p0}, Lcom/google/android/inputmethod/pinyin/SimplifiedTraditionalToggleKeyView;->ensureHeaderIds()V

    .line 413
    invoke-virtual {p0}, Lcom/google/android/inputmethod/pinyin/SimplifiedTraditionalToggleKeyView;->getContext()Landroid/content/Context;

    move-result-object v1

    invoke-static {v1}, Lcom/google/android/inputmethod/pinyin/SimplifiedTraditionalToggleKeyView;->isUserLocked(Landroid/content/Context;)Z

    move-result v1

    const-string v2, "access_point_simplified_traditional"

    if-eqz v1, :cond_2

    .line 414
    invoke-static {v2}, Ljava/util/Collections;->singletonList(Ljava/lang/Object;)Ljava/util/List;

    move-result-object v1

    goto :goto_0

    .line 415
    :cond_2
    invoke-static {}, Lcom/google/android/inputmethod/pinyin/AccessPointsOrder;->currentPinnedIds()Ljava/util/List;

    move-result-object v1

    .line 416
    :goto_0
    new-instance v3, Ljava/util/ArrayList;

    invoke-direct {v3}, Ljava/util/ArrayList;-><init>()V

    .line 417
    invoke-interface {v1}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object v1

    :goto_1
    invoke-interface {v1}, Ljava/util/Iterator;->hasNext()Z

    move-result v4

    if-eqz v4, :cond_6

    invoke-interface {v1}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v4

    check-cast v4, Ljava/lang/String;

    .line 418
    invoke-virtual {v2, v4}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v5

    if-eqz v5, :cond_3

    .line 419
    invoke-interface {v3, v4}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    .line 420
    goto :goto_1

    .line 422
    :cond_3
    invoke-static {v4}, Lcom/google/android/inputmethod/pinyin/AccessPointsOrder;->currentEntry(Ljava/lang/String;)Ljava/lang/Object;

    move-result-object v5

    .line 423
    if-nez v5, :cond_4

    goto :goto_1

    .line 424
    :cond_4
    invoke-direct {p0, v0, v4, v5}, Lcom/google/android/inputmethod/pinyin/SimplifiedTraditionalToggleKeyView;->ensureExtraView(Landroid/view/ViewGroup;Ljava/lang/String;Ljava/lang/Object;)Z

    move-result v5

    if-nez v5, :cond_5

    goto :goto_1

    .line 425
    :cond_5
    invoke-interface {v3, v4}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    .line 426
    goto :goto_1

    .line 428
    :cond_6
    iget-object v1, p0, Lcom/google/android/inputmethod/pinyin/SimplifiedTraditionalToggleKeyView;->extraViews:Ljava/util/Map;

    invoke-interface {v1}, Ljava/util/Map;->entrySet()Ljava/util/Set;

    move-result-object v1

    invoke-interface {v1}, Ljava/util/Set;->iterator()Ljava/util/Iterator;

    move-result-object v1

    .line 429
    :goto_2
    invoke-interface {v1}, Ljava/util/Iterator;->hasNext()Z

    move-result v4

    if-eqz v4, :cond_8

    .line 430
    invoke-interface {v1}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v4

    check-cast v4, Ljava/util/Map$Entry;

    .line 431
    invoke-interface {v4}, Ljava/util/Map$Entry;->getKey()Ljava/lang/Object;

    move-result-object v5

    invoke-interface {v3, v5}, Ljava/util/List;->contains(Ljava/lang/Object;)Z

    move-result v5

    if-eqz v5, :cond_7

    goto :goto_2

    .line 432
    :cond_7
    invoke-interface {v4}, Ljava/util/Map$Entry;->getValue()Ljava/lang/Object;

    move-result-object v5

    check-cast v5, Landroid/view/View;

    invoke-virtual {v0, v5}, Landroid/view/ViewGroup;->removeView(Landroid/view/View;)V

    .line 433
    iget-object v5, p0, Lcom/google/android/inputmethod/pinyin/SimplifiedTraditionalToggleKeyView;->extraEntries:Ljava/util/Map;

    invoke-interface {v4}, Ljava/util/Map$Entry;->getKey()Ljava/lang/Object;

    move-result-object v4

    invoke-interface {v5, v4}, Ljava/util/Map;->remove(Ljava/lang/Object;)Ljava/lang/Object;

    .line 434
    invoke-interface {v1}, Ljava/util/Iterator;->remove()V

    .line 435
    goto :goto_2

    .line 437
    :cond_8
    invoke-interface {v3, v2}, Ljava/util/List;->contains(Ljava/lang/Object;)Z

    move-result v1

    invoke-direct {p0, v1}, Lcom/google/android/inputmethod/pinyin/SimplifiedTraditionalToggleKeyView;->applyNativeHeaderLabelState(Z)V

    .line 438
    iput-object v3, p0, Lcom/google/android/inputmethod/pinyin/SimplifiedTraditionalToggleKeyView;->visiblePinnedHighToLow:Ljava/util/List;

    .line 439
    iget-object v1, p0, Lcom/google/android/inputmethod/pinyin/SimplifiedTraditionalToggleKeyView;->geometryHidden:Ljava/util/List;

    invoke-interface {v1}, Ljava/util/List;->clear()V

    .line 440
    const/4 v1, 0x0

    iput-boolean v1, p0, Lcom/google/android/inputmethod/pinyin/SimplifiedTraditionalToggleKeyView;->geometryHiddenEdit:Z

    .line 441
    const-string v2, ""

    iput-object v2, p0, Lcom/google/android/inputmethod/pinyin/SimplifiedTraditionalToggleKeyView;->lastSignature:Ljava/lang/String;

    .line 442
    iput-boolean v1, p0, Lcom/google/android/inputmethod/pinyin/SimplifiedTraditionalToggleKeyView;->extrasBound:Z

    .line 443
    invoke-direct {p0, v0}, Lcom/google/android/inputmethod/pinyin/SimplifiedTraditionalToggleKeyView;->arrangeExtraViews(Landroid/view/ViewGroup;)V

    .line 444
    invoke-direct {p0, v0}, Lcom/google/android/inputmethod/pinyin/SimplifiedTraditionalToggleKeyView;->bindExtraListeners(Landroid/view/ViewGroup;)V

    .line 445
    invoke-direct {p0, v0}, Lcom/google/android/inputmethod/pinyin/SimplifiedTraditionalToggleKeyView;->findEditEntry(Landroid/view/ViewGroup;)Landroid/view/View;

    move-result-object v1

    invoke-direct {p0, v0, v1}, Lcom/google/android/inputmethod/pinyin/SimplifiedTraditionalToggleKeyView;->applyVisibility(Landroid/view/ViewGroup;Landroid/view/View;)V

    .line 446
    invoke-virtual {p0}, Lcom/google/android/inputmethod/pinyin/SimplifiedTraditionalToggleKeyView;->requestLayout()V

    .line 447
    return-void
.end method

.method private static removeToolbarLabel(Landroid/view/ViewGroup;I)V
    .locals 1

    .line 237
    sget-object v0, Lcom/google/android/inputmethod/pinyin/SimplifiedTraditionalToggleKeyView;->TOOLBAR_LABELS:Ljava/util/WeakHashMap;

    invoke-virtual {v0, p0}, Ljava/util/WeakHashMap;->remove(Ljava/lang/Object;)Ljava/lang/Object;

    .line 238
    sget-object v0, Lcom/google/android/inputmethod/pinyin/SimplifiedTraditionalToggleKeyView;->TOOLBAR_ICONS:Ljava/util/WeakHashMap;

    invoke-virtual {v0, p0}, Ljava/util/WeakHashMap;->remove(Ljava/lang/Object;)Ljava/lang/Object;

    .line 239
    if-nez p1, :cond_0

    return-void

    .line 240
    :cond_0
    invoke-virtual {p0, p1}, Landroid/view/ViewGroup;->findViewById(I)Landroid/view/View;

    move-result-object p1

    .line 241
    instance-of v0, p1, Landroid/widget/TextView;

    if-eqz v0, :cond_1

    invoke-virtual {p1}, Landroid/view/View;->getParent()Landroid/view/ViewParent;

    move-result-object v0

    if-ne v0, p0, :cond_1

    .line 242
    invoke-virtual {p0, p1}, Landroid/view/ViewGroup;->removeView(Landroid/view/View;)V

    .line 244
    :cond_1
    return-void
.end method

.method private resolveGeometry(Landroid/view/ViewGroup;Landroid/view/View;)Z
    .locals 11

    .line 728
    invoke-virtual {p1}, Landroid/view/ViewGroup;->getParent()Landroid/view/ViewParent;

    move-result-object v0

    instance-of v0, v0, Landroid/view/ViewGroup;

    const/4 v1, 0x0

    if-eqz v0, :cond_0

    .line 729
    invoke-virtual {p1}, Landroid/view/ViewGroup;->getParent()Landroid/view/ViewParent;

    move-result-object v0

    check-cast v0, Landroid/view/ViewGroup;

    goto :goto_0

    :cond_0
    move-object v0, v1

    .line 730
    :goto_0
    const/4 v2, 0x1

    if-nez v0, :cond_1

    return v2

    .line 731
    :cond_1
    invoke-direct {p0, p1}, Lcom/google/android/inputmethod/pinyin/SimplifiedTraditionalToggleKeyView;->findVoiceSlot(Landroid/view/ViewGroup;)Landroid/view/View;

    move-result-object p1

    .line 732
    const/4 v3, 0x0

    if-eqz p1, :cond_11

    invoke-virtual {p1}, Landroid/view/View;->getVisibility()I

    move-result p1

    if-eqz p1, :cond_2

    goto/16 :goto_5

    .line 746
    :cond_2
    nop

    .line 747
    iget-object p1, p0, Lcom/google/android/inputmethod/pinyin/SimplifiedTraditionalToggleKeyView;->leftSlotIds:[I

    array-length v4, p1

    const/4 v5, 0x0

    const/4 v6, 0x0

    :goto_1
    if-ge v5, v4, :cond_5

    aget v7, p1, v5

    .line 748
    if-nez v7, :cond_3

    move-object v7, v1

    goto :goto_2

    :cond_3
    invoke-virtual {v0, v7}, Landroid/view/ViewGroup;->findViewById(I)Landroid/view/View;

    move-result-object v7

    .line 749
    :goto_2
    if-eqz v7, :cond_4

    invoke-virtual {v7}, Landroid/view/View;->getVisibility()I

    move-result v8

    if-nez v8, :cond_4

    .line 750
    invoke-static {v0, v7}, Lcom/google/android/inputmethod/pinyin/SimplifiedTraditionalToggleKeyView;->descendantRect(Landroid/view/ViewGroup;Landroid/view/View;)Landroid/graphics/Rect;

    move-result-object v7

    iget v7, v7, Landroid/graphics/Rect;->right:I

    invoke-static {v6, v7}, Ljava/lang/Math;->max(II)I

    move-result v6

    .line 747
    :cond_4
    add-int/lit8 v5, v5, 0x1

    goto :goto_1

    .line 754
    :cond_5
    nop

    .line 755
    nop

    .line 756
    nop

    .line 757
    nop

    .line 758
    new-instance p1, Ljava/util/ArrayList;

    iget-object v4, p0, Lcom/google/android/inputmethod/pinyin/SimplifiedTraditionalToggleKeyView;->visiblePinnedHighToLow:Ljava/util/List;

    invoke-direct {p1, v4}, Ljava/util/ArrayList;-><init>(Ljava/util/Collection;)V

    .line 759
    invoke-static {p1}, Ljava/util/Collections;->reverse(Ljava/util/List;)V

    .line 760
    invoke-interface {p1}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object p1

    const v4, 0x7fffffff

    move-object v4, v1

    const v5, 0x7fffffff

    const/4 v7, 0x0

    :cond_6
    :goto_3
    invoke-interface {p1}, Ljava/util/Iterator;->hasNext()Z

    move-result v8

    if-eqz v8, :cond_a

    invoke-interface {p1}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v8

    check-cast v8, Ljava/lang/String;

    .line 761
    invoke-direct {p0, v8}, Lcom/google/android/inputmethod/pinyin/SimplifiedTraditionalToggleKeyView;->viewFor(Ljava/lang/String;)Landroid/view/View;

    move-result-object v9

    .line 762
    if-eqz v9, :cond_6

    invoke-virtual {v9}, Landroid/view/View;->getVisibility()I

    move-result v10

    if-eqz v10, :cond_7

    goto :goto_3

    .line 763
    :cond_7
    add-int/lit8 v7, v7, 0x1

    .line 764
    if-nez v1, :cond_8

    move-object v1, v8

    .line 765
    :cond_8
    invoke-static {v0, v9}, Lcom/google/android/inputmethod/pinyin/SimplifiedTraditionalToggleKeyView;->descendantRect(Landroid/view/ViewGroup;Landroid/view/View;)Landroid/graphics/Rect;

    move-result-object v8

    iget v8, v8, Landroid/graphics/Rect;->left:I

    .line 766
    if-ge v8, v5, :cond_9

    .line 767
    nop

    .line 768
    move v5, v8

    move-object v4, v9

    .line 770
    :cond_9
    goto :goto_3

    .line 771
    :cond_a
    if-eqz p2, :cond_b

    invoke-virtual {p2}, Landroid/view/View;->getVisibility()I

    move-result p1

    if-nez p1, :cond_b

    .line 772
    invoke-static {v0, p2}, Lcom/google/android/inputmethod/pinyin/SimplifiedTraditionalToggleKeyView;->descendantRect(Landroid/view/ViewGroup;Landroid/view/View;)Landroid/graphics/Rect;

    move-result-object p1

    iget p1, p1, Landroid/graphics/Rect;->left:I

    .line 773
    if-ge p1, v5, :cond_b

    .line 774
    nop

    .line 775
    move v5, p1

    move-object v4, p2

    .line 778
    :cond_b
    if-eqz v4, :cond_10

    if-lt v5, v6, :cond_c

    goto :goto_4

    .line 780
    :cond_c
    const/4 p1, 0x2

    if-lt v7, p1, :cond_d

    if-eqz v1, :cond_d

    .line 781
    iget-object p1, p0, Lcom/google/android/inputmethod/pinyin/SimplifiedTraditionalToggleKeyView;->geometryHidden:Ljava/util/List;

    invoke-interface {p1, v1}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    .line 782
    return v3

    .line 784
    :cond_d
    if-eqz p2, :cond_e

    invoke-virtual {p2}, Landroid/view/View;->getVisibility()I

    move-result p1

    if-nez p1, :cond_e

    .line 785
    iput-boolean v2, p0, Lcom/google/android/inputmethod/pinyin/SimplifiedTraditionalToggleKeyView;->geometryHiddenEdit:Z

    .line 786
    iget-object p1, p0, Lcom/google/android/inputmethod/pinyin/SimplifiedTraditionalToggleKeyView;->geometryHidden:Ljava/util/List;

    invoke-interface {p1}, Ljava/util/List;->clear()V

    .line 787
    return v3

    .line 789
    :cond_e
    if-eqz v1, :cond_f

    .line 790
    iget-object p1, p0, Lcom/google/android/inputmethod/pinyin/SimplifiedTraditionalToggleKeyView;->geometryHidden:Ljava/util/List;

    invoke-interface {p1, v1}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    .line 791
    return v3

    .line 793
    :cond_f
    return v2

    .line 778
    :cond_10
    :goto_4
    return v2

    .line 733
    :cond_11
    :goto_5
    nop

    .line 734
    iget-object p1, p0, Lcom/google/android/inputmethod/pinyin/SimplifiedTraditionalToggleKeyView;->visiblePinnedHighToLow:Ljava/util/List;

    invoke-interface {p1}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object p1

    :goto_6
    invoke-interface {p1}, Ljava/util/Iterator;->hasNext()Z

    move-result v0

    if-eqz v0, :cond_13

    invoke-interface {p1}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Ljava/lang/String;

    .line 735
    iget-object v1, p0, Lcom/google/android/inputmethod/pinyin/SimplifiedTraditionalToggleKeyView;->geometryHidden:Ljava/util/List;

    invoke-interface {v1, v0}, Ljava/util/List;->contains(Ljava/lang/Object;)Z

    move-result v1

    if-eqz v1, :cond_12

    goto :goto_6

    .line 736
    :cond_12
    iget-object v1, p0, Lcom/google/android/inputmethod/pinyin/SimplifiedTraditionalToggleKeyView;->geometryHidden:Ljava/util/List;

    invoke-interface {v1, v0}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    .line 737
    nop

    .line 738
    const/4 v3, 0x1

    goto :goto_6

    .line 739
    :cond_13
    if-eqz p2, :cond_14

    invoke-virtual {p2}, Landroid/view/View;->getVisibility()I

    move-result p1

    if-nez p1, :cond_14

    iget-boolean p1, p0, Lcom/google/android/inputmethod/pinyin/SimplifiedTraditionalToggleKeyView;->geometryHiddenEdit:Z

    if-nez p1, :cond_14

    .line 740
    iput-boolean v2, p0, Lcom/google/android/inputmethod/pinyin/SimplifiedTraditionalToggleKeyView;->geometryHiddenEdit:Z

    .line 741
    const/4 v3, 0x1

    .line 743
    :cond_14
    xor-int/lit8 p1, v3, 0x1

    return p1
.end method

.method private scheduleRefresh()V
    .locals 1

    .line 377
    iget-boolean v0, p0, Lcom/google/android/inputmethod/pinyin/SimplifiedTraditionalToggleKeyView;->refreshPosted:Z

    if-eqz v0, :cond_0

    return-void

    .line 378
    :cond_0
    const/4 v0, 0x1

    iput-boolean v0, p0, Lcom/google/android/inputmethod/pinyin/SimplifiedTraditionalToggleKeyView;->refreshPosted:Z

    .line 379
    invoke-virtual {p0, p0}, Lcom/google/android/inputmethod/pinyin/SimplifiedTraditionalToggleKeyView;->post(Ljava/lang/Runnable;)Z

    .line 380
    return-void
.end method

.method private static stripAccessPointBackground(Landroid/view/View;)V
    .locals 4

    .line 689
    instance-of v0, p0, Landroid/view/ViewGroup;

    if-nez v0, :cond_0

    return-void

    .line 690
    :cond_0
    check-cast p0, Landroid/view/ViewGroup;

    .line 691
    invoke-virtual {p0}, Landroid/view/ViewGroup;->getChildCount()I

    move-result v0

    add-int/lit8 v0, v0, -0x1

    :goto_0
    if-ltz v0, :cond_2

    .line 692
    invoke-virtual {p0, v0}, Landroid/view/ViewGroup;->getChildAt(I)Landroid/view/View;

    move-result-object v1

    .line 693
    const-string v2, ".icon.access-point-item"

    invoke-virtual {v1}, Landroid/view/View;->getTag()Ljava/lang/Object;

    move-result-object v3

    invoke-virtual {v2, v3}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v2

    if-eqz v2, :cond_1

    .line 694
    invoke-virtual {p0, v0}, Landroid/view/ViewGroup;->removeViewAt(I)V

    goto :goto_1

    .line 696
    :cond_1
    invoke-static {v1}, Lcom/google/android/inputmethod/pinyin/SimplifiedTraditionalToggleKeyView;->stripAccessPointBackground(Landroid/view/View;)V

    .line 691
    :goto_1
    add-int/lit8 v0, v0, -0x1

    goto :goto_0

    .line 699
    :cond_2
    return-void
.end method

.method private syncPinnedHeaderStyles(Landroid/view/ViewGroup;)V
    .locals 6

    .line 609
    iget-object v0, p0, Lcom/google/android/inputmethod/pinyin/SimplifiedTraditionalToggleKeyView;->extraViews:Ljava/util/Map;

    invoke-interface {v0}, Ljava/util/Map;->isEmpty()Z

    move-result v0

    if-eqz v0, :cond_0

    return-void

    .line 610
    :cond_0
    invoke-direct {p0, p1}, Lcom/google/android/inputmethod/pinyin/SimplifiedTraditionalToggleKeyView;->findVoiceSlot(Landroid/view/ViewGroup;)Landroid/view/View;

    move-result-object p1

    .line 611
    if-eqz p1, :cond_1

    goto :goto_0

    :cond_1
    move-object p1, p0

    .line 612
    :goto_0
    invoke-virtual {p1}, Landroid/view/View;->getTag()Ljava/lang/Object;

    move-result-object v0

    .line 613
    invoke-virtual {p1}, Landroid/view/View;->getBackground()Landroid/graphics/drawable/Drawable;

    move-result-object v1

    .line 614
    iget-object v2, p0, Lcom/google/android/inputmethod/pinyin/SimplifiedTraditionalToggleKeyView;->syncedHeaderBackground:Landroid/graphics/drawable/Drawable;

    if-eq v1, v2, :cond_2

    const/4 v2, 0x1

    goto :goto_1

    :cond_2
    const/4 v2, 0x0

    .line 615
    :goto_1
    if-eqz v2, :cond_3

    iput-object v1, p0, Lcom/google/android/inputmethod/pinyin/SimplifiedTraditionalToggleKeyView;->syncedHeaderBackground:Landroid/graphics/drawable/Drawable;

    .line 616
    :cond_3
    iget-object v3, p0, Lcom/google/android/inputmethod/pinyin/SimplifiedTraditionalToggleKeyView;->extraViews:Ljava/util/Map;

    invoke-interface {v3}, Ljava/util/Map;->values()Ljava/util/Collection;

    move-result-object v3

    invoke-interface {v3}, Ljava/util/Collection;->iterator()Ljava/util/Iterator;

    move-result-object v3

    :goto_2
    invoke-interface {v3}, Ljava/util/Iterator;->hasNext()Z

    move-result v4

    if-eqz v4, :cond_7

    invoke-interface {v3}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v4

    check-cast v4, Landroid/view/View;

    .line 617
    invoke-virtual {v4}, Landroid/view/View;->getTag()Ljava/lang/Object;

    move-result-object v5

    .line 618
    if-nez v0, :cond_4

    if-eqz v5, :cond_5

    goto :goto_3

    :cond_4
    invoke-virtual {v0, v5}, Ljava/lang/Object;->equals(Ljava/lang/Object;)Z

    move-result v5

    if-nez v5, :cond_5

    .line 619
    :goto_3
    invoke-virtual {v4, v0}, Landroid/view/View;->setTag(Ljava/lang/Object;)V

    .line 621
    :cond_5
    if-eqz v2, :cond_6

    invoke-direct {p0, v4, v1}, Lcom/google/android/inputmethod/pinyin/SimplifiedTraditionalToggleKeyView;->applyHeaderBackground(Landroid/view/View;Landroid/graphics/drawable/Drawable;)V

    .line 622
    :cond_6
    invoke-direct {p0, v4, p1}, Lcom/google/android/inputmethod/pinyin/SimplifiedTraditionalToggleKeyView;->applyNativeHeaderIconAlpha(Landroid/view/View;Landroid/view/View;)V

    .line 623
    goto :goto_2

    .line 624
    :cond_7
    return-void
.end method

.method private static syncToolbarLabels()V
    .locals 4

    .line 255
    sget-object v0, Lcom/google/android/inputmethod/pinyin/SimplifiedTraditionalToggleKeyView;->TOOLBAR_LABELS:Ljava/util/WeakHashMap;

    invoke-virtual {v0}, Ljava/util/WeakHashMap;->isEmpty()Z

    move-result v0

    if-eqz v0, :cond_0

    return-void

    .line 256
    :cond_0
    sget-object v0, Lcom/google/android/inputmethod/pinyin/SimplifiedTraditionalToggleKeyView;->TOOLBAR_LABELS:Ljava/util/WeakHashMap;

    .line 257
    invoke-virtual {v0}, Ljava/util/WeakHashMap;->entrySet()Ljava/util/Set;

    move-result-object v0

    invoke-interface {v0}, Ljava/util/Set;->iterator()Ljava/util/Iterator;

    move-result-object v0

    .line 258
    :cond_1
    :goto_0
    invoke-interface {v0}, Ljava/util/Iterator;->hasNext()Z

    move-result v1

    if-eqz v1, :cond_5

    .line 259
    invoke-interface {v0}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Ljava/util/Map$Entry;

    .line 260
    invoke-interface {v1}, Ljava/util/Map$Entry;->getKey()Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Landroid/view/ViewGroup;

    .line 261
    invoke-interface {v1}, Ljava/util/Map$Entry;->getValue()Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Ljava/lang/ref/WeakReference;

    invoke-virtual {v1}, Ljava/lang/ref/WeakReference;->get()Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Landroid/widget/TextView;

    .line 262
    if-eqz v2, :cond_4

    if-eqz v1, :cond_4

    invoke-virtual {v1}, Landroid/widget/TextView;->getParent()Landroid/view/ViewParent;

    move-result-object v3

    if-eq v3, v2, :cond_2

    goto :goto_2

    .line 267
    :cond_2
    sget-object v3, Lcom/google/android/inputmethod/pinyin/SimplifiedTraditionalToggleKeyView;->TOOLBAR_ICONS:Ljava/util/WeakHashMap;

    invoke-virtual {v3, v2}, Ljava/util/WeakHashMap;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v3

    check-cast v3, Ljava/lang/ref/WeakReference;

    .line 268
    if-nez v3, :cond_3

    const/4 v3, 0x0

    goto :goto_1

    :cond_3
    invoke-virtual {v3}, Ljava/lang/ref/WeakReference;->get()Ljava/lang/Object;

    move-result-object v3

    check-cast v3, Landroid/view/View;

    :goto_1
    invoke-static {v2, v1, v3}, Lcom/google/android/inputmethod/pinyin/SimplifiedTraditionalToggleKeyView;->updateToolbarLabel(Landroid/view/ViewGroup;Landroid/widget/TextView;Landroid/view/View;)V

    .line 269
    goto :goto_0

    .line 263
    :cond_4
    :goto_2
    invoke-interface {v0}, Ljava/util/Iterator;->remove()V

    .line 264
    if-eqz v2, :cond_1

    sget-object v1, Lcom/google/android/inputmethod/pinyin/SimplifiedTraditionalToggleKeyView;->TOOLBAR_ICONS:Ljava/util/WeakHashMap;

    invoke-virtual {v1, v2}, Ljava/util/WeakHashMap;->remove(Ljava/lang/Object;)Ljava/lang/Object;

    goto :goto_0

    .line 270
    :cond_5
    return-void
.end method

.method public static toggleFromAccessPoint()Z
    .locals 5

    .line 313
    new-instance v0, Ljava/util/ArrayList;

    invoke-direct {v0}, Ljava/util/ArrayList;-><init>()V

    .line 315
    sget-object v1, Lcom/google/android/inputmethod/pinyin/SimplifiedTraditionalToggleKeyView;->ACTIVE:Ljava/util/List;

    monitor-enter v1

    .line 316
    :try_start_0
    sget-object v2, Lcom/google/android/inputmethod/pinyin/SimplifiedTraditionalToggleKeyView;->ACTIVE:Ljava/util/List;

    .line 317
    invoke-interface {v2}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object v2

    .line 318
    :goto_0
    invoke-interface {v2}, Ljava/util/Iterator;->hasNext()Z

    move-result v3

    if-eqz v3, :cond_1

    .line 319
    invoke-interface {v2}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v3

    check-cast v3, Ljava/lang/ref/WeakReference;

    invoke-virtual {v3}, Ljava/lang/ref/WeakReference;->get()Ljava/lang/Object;

    move-result-object v3

    check-cast v3, Lcom/google/android/inputmethod/pinyin/SimplifiedTraditionalToggleKeyView;

    .line 320
    if-nez v3, :cond_0

    invoke-interface {v2}, Ljava/util/Iterator;->remove()V

    goto :goto_1

    .line 321
    :cond_0
    invoke-interface {v0, v3}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    .line 322
    :goto_1
    goto :goto_0

    .line 323
    :cond_1
    monitor-exit v1
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    .line 324
    invoke-interface {v0}, Ljava/util/List;->size()I

    move-result v1

    const/4 v2, 0x1

    sub-int/2addr v1, v2

    :goto_2
    if-ltz v1, :cond_4

    .line 325
    invoke-interface {v0, v1}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object v3

    check-cast v3, Lcom/google/android/inputmethod/pinyin/SimplifiedTraditionalToggleKeyView;

    .line 326
    invoke-virtual {v3}, Lcom/google/android/inputmethod/pinyin/SimplifiedTraditionalToggleKeyView;->isAttachedToWindow()Z

    move-result v4

    if-nez v4, :cond_2

    goto :goto_3

    .line 327
    :cond_2
    invoke-virtual {v3}, Lcom/google/android/inputmethod/pinyin/SimplifiedTraditionalToggleKeyView;->performClick()Z

    move-result v3

    if-eqz v3, :cond_3

    return v2

    .line 324
    :cond_3
    :goto_3
    add-int/lit8 v1, v1, -0x1

    goto :goto_2

    .line 329
    :cond_4
    const/4 v0, 0x0

    return v0

    .line 323
    :catchall_0
    move-exception v0

    :try_start_1
    monitor-exit v1
    :try_end_1
    .catchall {:try_start_1 .. :try_end_1} :catchall_0

    goto :goto_5

    :goto_4
    throw v0

    :goto_5
    goto :goto_4
.end method

.method private static toolbarLabelAlpha(Landroid/content/Context;)I
    .locals 5

    .line 289
    sget-object v0, Lcom/google/android/inputmethod/pinyin/SimplifiedTraditionalToggleKeyView;->ACTIVE:Ljava/util/List;

    monitor-enter v0

    .line 290
    :try_start_0
    sget-object v1, Lcom/google/android/inputmethod/pinyin/SimplifiedTraditionalToggleKeyView;->ACTIVE:Ljava/util/List;

    invoke-interface {v1}, Ljava/util/List;->size()I

    move-result v1

    const/4 v2, 0x1

    sub-int/2addr v1, v2

    :goto_0
    if-ltz v1, :cond_1

    .line 291
    sget-object v3, Lcom/google/android/inputmethod/pinyin/SimplifiedTraditionalToggleKeyView;->ACTIVE:Ljava/util/List;

    invoke-interface {v3, v1}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object v3

    check-cast v3, Ljava/lang/ref/WeakReference;

    invoke-virtual {v3}, Ljava/lang/ref/WeakReference;->get()Ljava/lang/Object;

    move-result-object v3

    check-cast v3, Lcom/google/android/inputmethod/pinyin/SimplifiedTraditionalToggleKeyView;

    .line 292
    if-eqz v3, :cond_0

    invoke-virtual {v3}, Lcom/google/android/inputmethod/pinyin/SimplifiedTraditionalToggleKeyView;->isAttachedToWindow()Z

    move-result v4

    if-eqz v4, :cond_0

    iget v4, v3, Lcom/google/android/inputmethod/pinyin/SimplifiedTraditionalToggleKeyView;->nativeHeaderLabelAlpha:I

    if-lez v4, :cond_0

    .line 293
    iget p0, v3, Lcom/google/android/inputmethod/pinyin/SimplifiedTraditionalToggleKeyView;->nativeHeaderLabelAlpha:I

    monitor-exit v0

    return p0

    .line 290
    :cond_0
    add-int/lit8 v1, v1, -0x1

    goto :goto_0

    .line 296
    :cond_1
    monitor-exit v0
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    .line 297
    invoke-virtual {p0}, Landroid/content/Context;->getResources()Landroid/content/res/Resources;

    move-result-object v0

    const-string v1, "IconAlpha"

    const-string v3, "attr"

    .line 298
    invoke-virtual {p0}, Landroid/content/Context;->getPackageName()Ljava/lang/String;

    move-result-object v4

    .line 297
    invoke-virtual {v0, v1, v3, v4}, Landroid/content/res/Resources;->getIdentifier(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)I

    move-result v0

    .line 299
    if-eqz v0, :cond_3

    .line 300
    new-instance v1, Landroid/util/TypedValue;

    invoke-direct {v1}, Landroid/util/TypedValue;-><init>()V

    .line 301
    invoke-virtual {p0}, Landroid/content/Context;->getTheme()Landroid/content/res/Resources$Theme;

    move-result-object p0

    invoke-virtual {p0, v0, v1, v2}, Landroid/content/res/Resources$Theme;->resolveAttribute(ILandroid/util/TypedValue;Z)Z

    move-result p0

    if-eqz p0, :cond_3

    .line 302
    iget p0, v1, Landroid/util/TypedValue;->type:I

    const/16 v0, 0x10

    if-ne p0, v0, :cond_2

    iget p0, v1, Landroid/util/TypedValue;->data:I

    return p0

    .line 303
    :cond_2
    iget p0, v1, Landroid/util/TypedValue;->type:I

    const/4 v0, 0x4

    if-ne p0, v0, :cond_3

    .line 304
    invoke-virtual {v1}, Landroid/util/TypedValue;->getFloat()F

    move-result p0

    const/high16 v0, 0x437f0000    # 255.0f

    mul-float p0, p0, v0

    invoke-static {p0}, Ljava/lang/Math;->round(F)I

    move-result p0

    return p0

    .line 308
    :cond_3
    const/16 p0, 0x99

    return p0

    .line 296
    :catchall_0
    move-exception p0

    :try_start_1
    monitor-exit v0
    :try_end_1
    .catchall {:try_start_1 .. :try_end_1} :catchall_0

    goto :goto_2

    :goto_1
    throw p0

    :goto_2
    goto :goto_1
.end method

.method private static updateToolbarLabel(Landroid/view/ViewGroup;Landroid/widget/TextView;Landroid/view/View;)V
    .locals 2

    .line 247
    if-eqz p2, :cond_0

    invoke-virtual {p2}, Landroid/view/View;->getVisibility()I

    move-result v0

    const/4 v1, 0x4

    if-eq v0, v1, :cond_0

    .line 248
    invoke-virtual {p2, v1}, Landroid/view/View;->setVisibility(I)V

    .line 250
    :cond_0
    invoke-virtual {p0}, Landroid/view/ViewGroup;->getContext()Landroid/content/Context;

    move-result-object p0

    invoke-static {p0}, Lcom/google/android/inputmethod/pinyin/SimplifiedTraditionalToggleKeyView;->currentToolbarLabelText(Landroid/content/Context;)Ljava/lang/String;

    move-result-object p0

    .line 251
    if-eqz p0, :cond_1

    invoke-virtual {p1}, Landroid/widget/TextView;->getText()Ljava/lang/CharSequence;

    move-result-object p2

    invoke-virtual {p0, p2}, Ljava/lang/String;->contentEquals(Ljava/lang/CharSequence;)Z

    move-result p2

    if-nez p2, :cond_1

    invoke-virtual {p1, p0}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    .line 252
    :cond_1
    return-void
.end method

.method private viewFor(Ljava/lang/String;)Landroid/view/View;
    .locals 1

    .line 587
    const-string v0, "access_point_simplified_traditional"

    invoke-virtual {v0, p1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_0

    return-object p0

    .line 588
    :cond_0
    iget-object v0, p0, Lcom/google/android/inputmethod/pinyin/SimplifiedTraditionalToggleKeyView;->extraViews:Ljava/util/Map;

    invoke-interface {v0, p1}, Ljava/util/Map;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object p1

    check-cast p1, Landroid/view/View;

    return-object p1
.end method


# virtual methods
.method protected onAttachedToWindow()V
    .locals 3

    .line 334
    invoke-super {p0}, Lcom/google/android/apps/inputmethod/libs/framework/keyboard/SoftKeyView;->onAttachedToWindow()V

    .line 335
    invoke-direct {p0}, Lcom/google/android/inputmethod/pinyin/SimplifiedTraditionalToggleKeyView;->ensureHeaderIds()V

    .line 336
    sget-object v0, Lcom/google/android/inputmethod/pinyin/SimplifiedTraditionalToggleKeyView;->ACTIVE:Ljava/util/List;

    monitor-enter v0

    .line 337
    :try_start_0
    sget-object v1, Lcom/google/android/inputmethod/pinyin/SimplifiedTraditionalToggleKeyView;->ACTIVE:Ljava/util/List;

    new-instance v2, Ljava/lang/ref/WeakReference;

    invoke-direct {v2, p0}, Ljava/lang/ref/WeakReference;-><init>(Ljava/lang/Object;)V

    invoke-interface {v1, v2}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    .line 338
    monitor-exit v0
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_1

    .line 339
    invoke-virtual {p0}, Lcom/google/android/inputmethod/pinyin/SimplifiedTraditionalToggleKeyView;->getViewTreeObserver()Landroid/view/ViewTreeObserver;

    move-result-object v0

    invoke-virtual {v0, p0}, Landroid/view/ViewTreeObserver;->addOnPreDrawListener(Landroid/view/ViewTreeObserver$OnPreDrawListener;)V

    .line 340
    const/4 v0, 0x1

    iput-boolean v0, p0, Lcom/google/android/inputmethod/pinyin/SimplifiedTraditionalToggleKeyView;->attaching:Z

    .line 342
    const/4 v0, 0x0

    :try_start_1
    invoke-direct {p0}, Lcom/google/android/inputmethod/pinyin/SimplifiedTraditionalToggleKeyView;->ensurePreferencesBound()V

    .line 343
    iget-object v1, p0, Lcom/google/android/inputmethod/pinyin/SimplifiedTraditionalToggleKeyView;->preferences:Landroid/content/SharedPreferences;

    if-nez v1, :cond_0

    invoke-direct {p0}, Lcom/google/android/inputmethod/pinyin/SimplifiedTraditionalToggleKeyView;->refreshPinnedState()V
    :try_end_1
    .catchall {:try_start_1 .. :try_end_1} :catchall_0

    .line 345
    :cond_0
    iput-boolean v0, p0, Lcom/google/android/inputmethod/pinyin/SimplifiedTraditionalToggleKeyView;->attaching:Z

    .line 346
    nop

    .line 347
    invoke-direct {p0}, Lcom/google/android/inputmethod/pinyin/SimplifiedTraditionalToggleKeyView;->scheduleRefresh()V

    .line 348
    return-void

    .line 345
    :catchall_0
    move-exception v1

    iput-boolean v0, p0, Lcom/google/android/inputmethod/pinyin/SimplifiedTraditionalToggleKeyView;->attaching:Z

    .line 346
    throw v1

    .line 338
    :catchall_1
    move-exception v1

    :try_start_2
    monitor-exit v0
    :try_end_2
    .catchall {:try_start_2 .. :try_end_2} :catchall_1

    throw v1
.end method

.method protected onDetachedFromWindow()V
    .locals 4

    .line 352
    invoke-virtual {p0, p0}, Lcom/google/android/inputmethod/pinyin/SimplifiedTraditionalToggleKeyView;->removeCallbacks(Ljava/lang/Runnable;)Z

    .line 353
    const/4 v0, 0x0

    iput-boolean v0, p0, Lcom/google/android/inputmethod/pinyin/SimplifiedTraditionalToggleKeyView;->refreshPosted:Z

    .line 354
    iput-boolean v0, p0, Lcom/google/android/inputmethod/pinyin/SimplifiedTraditionalToggleKeyView;->attaching:Z

    .line 355
    invoke-virtual {p0}, Lcom/google/android/inputmethod/pinyin/SimplifiedTraditionalToggleKeyView;->getViewTreeObserver()Landroid/view/ViewTreeObserver;

    move-result-object v1

    .line 356
    invoke-virtual {v1}, Landroid/view/ViewTreeObserver;->isAlive()Z

    move-result v2

    if-eqz v2, :cond_0

    invoke-virtual {v1, p0}, Landroid/view/ViewTreeObserver;->removeOnPreDrawListener(Landroid/view/ViewTreeObserver$OnPreDrawListener;)V

    .line 357
    :cond_0
    iget-object v1, p0, Lcom/google/android/inputmethod/pinyin/SimplifiedTraditionalToggleKeyView;->preferences:Landroid/content/SharedPreferences;

    if-eqz v1, :cond_1

    .line 358
    iget-object v1, p0, Lcom/google/android/inputmethod/pinyin/SimplifiedTraditionalToggleKeyView;->preferences:Landroid/content/SharedPreferences;

    invoke-interface {v1, p0}, Landroid/content/SharedPreferences;->unregisterOnSharedPreferenceChangeListener(Landroid/content/SharedPreferences$OnSharedPreferenceChangeListener;)V

    .line 359
    const/4 v1, 0x0

    iput-object v1, p0, Lcom/google/android/inputmethod/pinyin/SimplifiedTraditionalToggleKeyView;->preferences:Landroid/content/SharedPreferences;

    .line 361
    :cond_1
    sget-object v1, Lcom/google/android/inputmethod/pinyin/SimplifiedTraditionalToggleKeyView;->ACTIVE:Ljava/util/List;

    monitor-enter v1

    .line 362
    :try_start_0
    sget-object v2, Lcom/google/android/inputmethod/pinyin/SimplifiedTraditionalToggleKeyView;->ACTIVE:Ljava/util/List;

    .line 363
    invoke-interface {v2}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object v2

    .line 364
    :goto_0
    invoke-interface {v2}, Ljava/util/Iterator;->hasNext()Z

    move-result v3

    if-eqz v3, :cond_4

    .line 365
    invoke-interface {v2}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v3

    check-cast v3, Ljava/lang/ref/WeakReference;

    invoke-virtual {v3}, Ljava/lang/ref/WeakReference;->get()Ljava/lang/Object;

    move-result-object v3

    check-cast v3, Lcom/google/android/inputmethod/pinyin/SimplifiedTraditionalToggleKeyView;

    .line 366
    if-eqz v3, :cond_2

    if-ne v3, p0, :cond_3

    :cond_2
    invoke-interface {v2}, Ljava/util/Iterator;->remove()V

    .line 367
    :cond_3
    goto :goto_0

    .line 368
    :cond_4
    monitor-exit v1
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    .line 369
    iput-boolean v0, p0, Lcom/google/android/inputmethod/pinyin/SimplifiedTraditionalToggleKeyView;->extrasBound:Z

    .line 370
    iget-object v1, p0, Lcom/google/android/inputmethod/pinyin/SimplifiedTraditionalToggleKeyView;->geometryHidden:Ljava/util/List;

    invoke-interface {v1}, Ljava/util/List;->clear()V

    .line 371
    iput-boolean v0, p0, Lcom/google/android/inputmethod/pinyin/SimplifiedTraditionalToggleKeyView;->geometryHiddenEdit:Z

    .line 372
    const-string v0, ""

    iput-object v0, p0, Lcom/google/android/inputmethod/pinyin/SimplifiedTraditionalToggleKeyView;->lastSignature:Ljava/lang/String;

    .line 373
    invoke-super {p0}, Lcom/google/android/apps/inputmethod/libs/framework/keyboard/SoftKeyView;->onDetachedFromWindow()V

    .line 374
    return-void

    .line 368
    :catchall_0
    move-exception v0

    :try_start_1
    monitor-exit v1
    :try_end_1
    .catchall {:try_start_1 .. :try_end_1} :catchall_0

    goto :goto_2

    :goto_1
    throw v0

    :goto_2
    goto :goto_1
.end method

.method public onPreDraw()Z
    .locals 6

    .line 703
    invoke-static {}, Lcom/google/android/inputmethod/pinyin/SimplifiedTraditionalToggleKeyView;->syncToolbarLabels()V

    .line 704
    invoke-direct {p0}, Lcom/google/android/inputmethod/pinyin/SimplifiedTraditionalToggleKeyView;->ensurePreferencesBound()V

    .line 705
    invoke-direct {p0}, Lcom/google/android/inputmethod/pinyin/SimplifiedTraditionalToggleKeyView;->parentSlots()Landroid/view/ViewGroup;

    move-result-object v0

    .line 706
    const/4 v1, 0x1

    if-nez v0, :cond_0

    return v1

    .line 707
    :cond_0
    invoke-direct {p0, v0}, Lcom/google/android/inputmethod/pinyin/SimplifiedTraditionalToggleKeyView;->syncPinnedHeaderStyles(Landroid/view/ViewGroup;)V

    .line 708
    invoke-direct {p0, v0}, Lcom/google/android/inputmethod/pinyin/SimplifiedTraditionalToggleKeyView;->findEditEntry(Landroid/view/ViewGroup;)Landroid/view/View;

    move-result-object v2

    .line 709
    iget-boolean v3, p0, Lcom/google/android/inputmethod/pinyin/SimplifiedTraditionalToggleKeyView;->extrasBound:Z

    if-nez v3, :cond_1

    invoke-direct {p0, v0}, Lcom/google/android/inputmethod/pinyin/SimplifiedTraditionalToggleKeyView;->bindExtraListeners(Landroid/view/ViewGroup;)V

    .line 711
    :cond_1
    invoke-direct {p0, v0, v2}, Lcom/google/android/inputmethod/pinyin/SimplifiedTraditionalToggleKeyView;->buildSignature(Landroid/view/ViewGroup;Landroid/view/View;)Ljava/lang/String;

    move-result-object v3

    .line 712
    iget-object v4, p0, Lcom/google/android/inputmethod/pinyin/SimplifiedTraditionalToggleKeyView;->lastSignature:Ljava/lang/String;

    invoke-virtual {v3, v4}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v4

    const/4 v5, 0x0

    if-nez v4, :cond_2

    .line 713
    iput-object v3, p0, Lcom/google/android/inputmethod/pinyin/SimplifiedTraditionalToggleKeyView;->lastSignature:Ljava/lang/String;

    .line 714
    iget-object v1, p0, Lcom/google/android/inputmethod/pinyin/SimplifiedTraditionalToggleKeyView;->geometryHidden:Ljava/util/List;

    invoke-interface {v1}, Ljava/util/List;->clear()V

    .line 715
    iput-boolean v5, p0, Lcom/google/android/inputmethod/pinyin/SimplifiedTraditionalToggleKeyView;->geometryHiddenEdit:Z

    .line 716
    invoke-direct {p0, v0, v2}, Lcom/google/android/inputmethod/pinyin/SimplifiedTraditionalToggleKeyView;->applyVisibility(Landroid/view/ViewGroup;Landroid/view/View;)V

    .line 717
    invoke-virtual {p0}, Lcom/google/android/inputmethod/pinyin/SimplifiedTraditionalToggleKeyView;->requestLayout()V

    .line 718
    return v5

    .line 720
    :cond_2
    invoke-direct {p0, v0}, Lcom/google/android/inputmethod/pinyin/SimplifiedTraditionalToggleKeyView;->isOverlayVisible(Landroid/view/ViewGroup;)Z

    move-result v3

    if-nez v3, :cond_3

    return v1

    .line 721
    :cond_3
    invoke-direct {p0, v0, v2}, Lcom/google/android/inputmethod/pinyin/SimplifiedTraditionalToggleKeyView;->resolveGeometry(Landroid/view/ViewGroup;Landroid/view/View;)Z

    move-result v3

    if-eqz v3, :cond_4

    return v1

    .line 722
    :cond_4
    invoke-direct {p0, v0, v2}, Lcom/google/android/inputmethod/pinyin/SimplifiedTraditionalToggleKeyView;->applyVisibility(Landroid/view/ViewGroup;Landroid/view/View;)V

    .line 723
    invoke-virtual {p0}, Lcom/google/android/inputmethod/pinyin/SimplifiedTraditionalToggleKeyView;->requestLayout()V

    .line 724
    return v5
.end method

.method public onSharedPreferenceChanged(Landroid/content/SharedPreferences;Ljava/lang/String;)V
    .locals 0

    .line 396
    const-string p1, "shortcuts"

    invoke-virtual {p1, p2}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result p1

    if-nez p1, :cond_0

    const-string p1, "pinned"

    invoke-virtual {p1, p2}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result p1

    if-nez p1, :cond_0

    return-void

    .line 397
    :cond_0
    invoke-direct {p0}, Lcom/google/android/inputmethod/pinyin/SimplifiedTraditionalToggleKeyView;->scheduleRefresh()V

    .line 398
    return-void
.end method

.method public run()V
    .locals 1

    .line 402
    const/4 v0, 0x0

    iput-boolean v0, p0, Lcom/google/android/inputmethod/pinyin/SimplifiedTraditionalToggleKeyView;->refreshPosted:Z

    .line 403
    invoke-virtual {p0}, Lcom/google/android/inputmethod/pinyin/SimplifiedTraditionalToggleKeyView;->isAttachedToWindow()Z

    move-result v0

    if-nez v0, :cond_0

    return-void

    .line 404
    :cond_0
    invoke-virtual {p0}, Lcom/google/android/inputmethod/pinyin/SimplifiedTraditionalToggleKeyView;->getContext()Landroid/content/Context;

    move-result-object v0

    invoke-static {v0}, Lcom/google/android/inputmethod/pinyin/AccessPointsOrder;->refreshHeaderPins(Landroid/content/Context;)V

    .line 405
    return-void
.end method

.method public setVisibility(I)V
    .locals 1

    .line 557
    iget-boolean v0, p0, Lcom/google/android/inputmethod/pinyin/SimplifiedTraditionalToggleKeyView;->selfSuppressed:Z

    if-eqz v0, :cond_0

    const/16 v0, 0x8

    if-eq p1, v0, :cond_0

    const/16 p1, 0x8

    .line 558
    :cond_0
    invoke-super {p0, p1}, Lcom/google/android/apps/inputmethod/libs/framework/keyboard/SoftKeyView;->setVisibility(I)V

    .line 559
    return-void
.end method
