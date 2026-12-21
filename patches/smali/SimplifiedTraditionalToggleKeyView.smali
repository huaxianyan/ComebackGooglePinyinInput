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

.field private legacyToggleSlotId:I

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

    .line 88
    invoke-direct {p0, p1}, Lcom/google/android/apps/inputmethod/libs/framework/keyboard/SoftKeyView;-><init>(Landroid/content/Context;)V

    .line 65
    new-instance p1, Ljava/util/HashMap;

    invoke-direct {p1}, Ljava/util/HashMap;-><init>()V

    iput-object p1, p0, Lcom/google/android/inputmethod/pinyin/SimplifiedTraditionalToggleKeyView;->extraViews:Ljava/util/Map;

    .line 66
    new-instance p1, Ljava/util/HashMap;

    invoke-direct {p1}, Ljava/util/HashMap;-><init>()V

    iput-object p1, p0, Lcom/google/android/inputmethod/pinyin/SimplifiedTraditionalToggleKeyView;->extraEntries:Ljava/util/Map;

    .line 74
    sget-object p1, Lcom/google/android/inputmethod/pinyin/SimplifiedTraditionalToggleKeyView;->LEFT_SLOT_IDS:[Ljava/lang/String;

    array-length p1, p1

    new-array p1, p1, [I

    iput-object p1, p0, Lcom/google/android/inputmethod/pinyin/SimplifiedTraditionalToggleKeyView;->leftSlotIds:[I

    .line 75
    new-instance p1, Ljava/util/ArrayList;

    invoke-direct {p1}, Ljava/util/ArrayList;-><init>()V

    iput-object p1, p0, Lcom/google/android/inputmethod/pinyin/SimplifiedTraditionalToggleKeyView;->geometryHidden:Ljava/util/List;

    .line 82
    invoke-static {}, Ljava/util/Collections;->emptyList()Ljava/util/List;

    move-result-object p1

    iput-object p1, p0, Lcom/google/android/inputmethod/pinyin/SimplifiedTraditionalToggleKeyView;->visiblePinnedHighToLow:Ljava/util/List;

    .line 85
    const-string p1, ""

    iput-object p1, p0, Lcom/google/android/inputmethod/pinyin/SimplifiedTraditionalToggleKeyView;->lastSignature:Ljava/lang/String;

    .line 89
    return-void
.end method

.method public constructor <init>(Landroid/content/Context;Landroid/util/AttributeSet;)V
    .locals 0

    .line 92
    invoke-direct {p0, p1, p2}, Lcom/google/android/apps/inputmethod/libs/framework/keyboard/SoftKeyView;-><init>(Landroid/content/Context;Landroid/util/AttributeSet;)V

    .line 65
    new-instance p1, Ljava/util/HashMap;

    invoke-direct {p1}, Ljava/util/HashMap;-><init>()V

    iput-object p1, p0, Lcom/google/android/inputmethod/pinyin/SimplifiedTraditionalToggleKeyView;->extraViews:Ljava/util/Map;

    .line 66
    new-instance p1, Ljava/util/HashMap;

    invoke-direct {p1}, Ljava/util/HashMap;-><init>()V

    iput-object p1, p0, Lcom/google/android/inputmethod/pinyin/SimplifiedTraditionalToggleKeyView;->extraEntries:Ljava/util/Map;

    .line 74
    sget-object p1, Lcom/google/android/inputmethod/pinyin/SimplifiedTraditionalToggleKeyView;->LEFT_SLOT_IDS:[Ljava/lang/String;

    array-length p1, p1

    new-array p1, p1, [I

    iput-object p1, p0, Lcom/google/android/inputmethod/pinyin/SimplifiedTraditionalToggleKeyView;->leftSlotIds:[I

    .line 75
    new-instance p1, Ljava/util/ArrayList;

    invoke-direct {p1}, Ljava/util/ArrayList;-><init>()V

    iput-object p1, p0, Lcom/google/android/inputmethod/pinyin/SimplifiedTraditionalToggleKeyView;->geometryHidden:Ljava/util/List;

    .line 82
    invoke-static {}, Ljava/util/Collections;->emptyList()Ljava/util/List;

    move-result-object p1

    iput-object p1, p0, Lcom/google/android/inputmethod/pinyin/SimplifiedTraditionalToggleKeyView;->visiblePinnedHighToLow:Ljava/util/List;

    .line 85
    const-string p1, ""

    iput-object p1, p0, Lcom/google/android/inputmethod/pinyin/SimplifiedTraditionalToggleKeyView;->lastSignature:Ljava/lang/String;

    .line 93
    return-void
.end method

.method public constructor <init>(Landroid/content/Context;Landroid/util/AttributeSet;I)V
    .locals 0

    .line 97
    invoke-direct {p0, p1, p2, p3}, Lcom/google/android/apps/inputmethod/libs/framework/keyboard/SoftKeyView;-><init>(Landroid/content/Context;Landroid/util/AttributeSet;I)V

    .line 65
    new-instance p1, Ljava/util/HashMap;

    invoke-direct {p1}, Ljava/util/HashMap;-><init>()V

    iput-object p1, p0, Lcom/google/android/inputmethod/pinyin/SimplifiedTraditionalToggleKeyView;->extraViews:Ljava/util/Map;

    .line 66
    new-instance p1, Ljava/util/HashMap;

    invoke-direct {p1}, Ljava/util/HashMap;-><init>()V

    iput-object p1, p0, Lcom/google/android/inputmethod/pinyin/SimplifiedTraditionalToggleKeyView;->extraEntries:Ljava/util/Map;

    .line 74
    sget-object p1, Lcom/google/android/inputmethod/pinyin/SimplifiedTraditionalToggleKeyView;->LEFT_SLOT_IDS:[Ljava/lang/String;

    array-length p1, p1

    new-array p1, p1, [I

    iput-object p1, p0, Lcom/google/android/inputmethod/pinyin/SimplifiedTraditionalToggleKeyView;->leftSlotIds:[I

    .line 75
    new-instance p1, Ljava/util/ArrayList;

    invoke-direct {p1}, Ljava/util/ArrayList;-><init>()V

    iput-object p1, p0, Lcom/google/android/inputmethod/pinyin/SimplifiedTraditionalToggleKeyView;->geometryHidden:Ljava/util/List;

    .line 82
    invoke-static {}, Ljava/util/Collections;->emptyList()Ljava/util/List;

    move-result-object p1

    iput-object p1, p0, Lcom/google/android/inputmethod/pinyin/SimplifiedTraditionalToggleKeyView;->visiblePinnedHighToLow:Ljava/util/List;

    .line 85
    const-string p1, ""

    iput-object p1, p0, Lcom/google/android/inputmethod/pinyin/SimplifiedTraditionalToggleKeyView;->lastSignature:Ljava/lang/String;

    .line 98
    return-void
.end method

.method private applyHeaderBackground(Landroid/view/View;Landroid/graphics/drawable/Drawable;)V
    .locals 1

    .line 632
    if-nez p2, :cond_0

    const/4 v0, 0x0

    goto :goto_0

    :cond_0
    invoke-virtual {p2}, Landroid/graphics/drawable/Drawable;->getConstantState()Landroid/graphics/drawable/Drawable$ConstantState;

    move-result-object v0

    .line 633
    :goto_0
    if-nez v0, :cond_1

    .line 634
    invoke-virtual {p1, p2}, Landroid/view/View;->setBackground(Landroid/graphics/drawable/Drawable;)V

    .line 635
    return-void

    .line 637
    :cond_1
    invoke-virtual {p0}, Lcom/google/android/inputmethod/pinyin/SimplifiedTraditionalToggleKeyView;->getResources()Landroid/content/res/Resources;

    move-result-object p2

    invoke-virtual {v0, p2}, Landroid/graphics/drawable/Drawable$ConstantState;->newDrawable(Landroid/content/res/Resources;)Landroid/graphics/drawable/Drawable;

    move-result-object p2

    invoke-virtual {p2}, Landroid/graphics/drawable/Drawable;->mutate()Landroid/graphics/drawable/Drawable;

    move-result-object p2

    invoke-virtual {p1, p2}, Landroid/view/View;->setBackground(Landroid/graphics/drawable/Drawable;)V

    .line 638
    return-void
.end method

.method private applyNativeHeaderIconAlpha(Landroid/view/View;Landroid/view/View;)V
    .locals 1

    .line 641
    invoke-direct {p0, p2}, Lcom/google/android/inputmethod/pinyin/SimplifiedTraditionalToggleKeyView;->findEntryIcon(Landroid/view/View;)Landroid/view/View;

    move-result-object p2

    .line 642
    if-nez p2, :cond_0

    return-void

    .line 643
    :cond_0
    invoke-direct {p0, p1}, Lcom/google/android/inputmethod/pinyin/SimplifiedTraditionalToggleKeyView;->findEntryIcon(Landroid/view/View;)Landroid/view/View;

    move-result-object p1

    .line 644
    if-nez p1, :cond_1

    return-void

    .line 645
    :cond_1
    invoke-static {p2}, Lcom/google/android/inputmethod/pinyin/SimplifiedTraditionalToggleKeyView;->iconAlpha(Landroid/view/View;)I

    move-result p2

    .line 646
    if-gez p2, :cond_2

    return-void

    .line 647
    :cond_2
    instance-of v0, p1, Landroid/widget/ImageView;

    if-eqz v0, :cond_3

    .line 648
    move-object v0, p1

    check-cast v0, Landroid/widget/ImageView;

    .line 649
    invoke-virtual {v0, p2}, Landroid/widget/ImageView;->setImageAlpha(I)V

    .line 650
    const/high16 p2, 0x3f800000    # 1.0f

    invoke-virtual {p1, p2}, Landroid/view/View;->setAlpha(F)V

    .line 651
    goto :goto_0

    .line 652
    :cond_3
    int-to-float p2, p2

    const/high16 v0, 0x437f0000    # 255.0f

    div-float/2addr p2, v0

    invoke-virtual {p1, p2}, Landroid/view/View;->setAlpha(F)V

    .line 654
    :goto_0
    return-void
.end method

.method public static applyNativeHeaderLabel(Landroid/widget/TextView;I)V
    .locals 1

    .line 111
    invoke-virtual {p0}, Landroid/widget/TextView;->getParent()Landroid/view/ViewParent;

    move-result-object v0

    instance-of v0, v0, Lcom/google/android/inputmethod/pinyin/SimplifiedTraditionalToggleKeyView;

    if-eqz v0, :cond_0

    .line 112
    invoke-virtual {p0}, Landroid/widget/TextView;->getParent()Landroid/view/ViewParent;

    move-result-object v0

    check-cast v0, Lcom/google/android/inputmethod/pinyin/SimplifiedTraditionalToggleKeyView;

    .line 113
    invoke-direct {v0, p0, p1}, Lcom/google/android/inputmethod/pinyin/SimplifiedTraditionalToggleKeyView;->bindNativeHeaderLabel(Landroid/widget/TextView;I)V

    .line 115
    :cond_0
    return-void
.end method

.method private applyNativeHeaderLabelState(Z)V
    .locals 2

    .line 127
    iget-object v0, p0, Lcom/google/android/inputmethod/pinyin/SimplifiedTraditionalToggleKeyView;->nativeHeaderLabel:Landroid/widget/TextView;

    if-nez v0, :cond_0

    return-void

    .line 128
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

    .line 129
    return-void
.end method

.method private applySelfVisibility(Z)V
    .locals 1

    .line 565
    xor-int/lit8 v0, p1, 0x1

    iput-boolean v0, p0, Lcom/google/android/inputmethod/pinyin/SimplifiedTraditionalToggleKeyView;->selfSuppressed:Z

    .line 566
    if-eqz p1, :cond_0

    const/4 p1, 0x0

    goto :goto_0

    :cond_0
    const/16 p1, 0x8

    :goto_0
    invoke-super {p0, p1}, Lcom/google/android/apps/inputmethod/libs/framework/keyboard/SoftKeyView;->setVisibility(I)V

    .line 567
    return-void
.end method

.method private applyVisibility(Landroid/view/ViewGroup;Landroid/view/View;)V
    .locals 7

    .line 570
    invoke-direct {p0, p1}, Lcom/google/android/inputmethod/pinyin/SimplifiedTraditionalToggleKeyView;->isOverlayVisible(Landroid/view/ViewGroup;)Z

    move-result p1

    .line 571
    const-string v0, "access_point_simplified_traditional"

    const/4 v1, 0x0

    if-eqz p1, :cond_0

    .line 572
    invoke-direct {p0}, Lcom/google/android/inputmethod/pinyin/SimplifiedTraditionalToggleKeyView;->ownsLegacyToggleSlot()Z

    move-result v2

    if-eqz v2, :cond_0

    iget-object v2, p0, Lcom/google/android/inputmethod/pinyin/SimplifiedTraditionalToggleKeyView;->visiblePinnedHighToLow:Ljava/util/List;

    .line 573
    invoke-interface {v2, v0}, Ljava/util/List;->contains(Ljava/lang/Object;)Z

    move-result v2

    if-eqz v2, :cond_0

    iget-object v2, p0, Lcom/google/android/inputmethod/pinyin/SimplifiedTraditionalToggleKeyView;->geometryHidden:Ljava/util/List;

    .line 574
    invoke-interface {v2, v0}, Ljava/util/List;->contains(Ljava/lang/Object;)Z

    move-result v2

    if-nez v2, :cond_0

    const/4 v2, 0x1

    goto :goto_0

    :cond_0
    const/4 v2, 0x0

    .line 575
    :goto_0
    invoke-direct {p0, v2}, Lcom/google/android/inputmethod/pinyin/SimplifiedTraditionalToggleKeyView;->applySelfVisibility(Z)V

    .line 576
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

    .line 577
    invoke-virtual {v0, v3}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v5

    if-eqz v5, :cond_1

    goto :goto_1

    .line 578
    :cond_1
    invoke-direct {p0, v3}, Lcom/google/android/inputmethod/pinyin/SimplifiedTraditionalToggleKeyView;->viewFor(Ljava/lang/String;)Landroid/view/View;

    move-result-object v5

    .line 579
    if-nez v5, :cond_2

    goto :goto_1

    .line 580
    :cond_2
    if-eqz p1, :cond_3

    iget-object v6, p0, Lcom/google/android/inputmethod/pinyin/SimplifiedTraditionalToggleKeyView;->geometryHidden:Ljava/util/List;

    invoke-interface {v6, v3}, Ljava/util/List;->contains(Ljava/lang/Object;)Z

    move-result v3

    if-nez v3, :cond_3

    .line 581
    const/4 v4, 0x0

    goto :goto_2

    :cond_3
    nop

    .line 582
    :goto_2
    invoke-virtual {v5}, Landroid/view/View;->getVisibility()I

    move-result v3

    if-eq v3, v4, :cond_4

    invoke-virtual {v5, v4}, Landroid/view/View;->setVisibility(I)V

    .line 583
    :cond_4
    goto :goto_1

    .line 584
    :cond_5
    if-eqz p2, :cond_7

    .line 585
    if-eqz p1, :cond_6

    iget-boolean p1, p0, Lcom/google/android/inputmethod/pinyin/SimplifiedTraditionalToggleKeyView;->geometryHiddenEdit:Z

    if-nez p1, :cond_6

    goto :goto_3

    :cond_6
    const/16 v1, 0x8

    .line 586
    :goto_3
    invoke-virtual {p2}, Landroid/view/View;->getVisibility()I

    move-result p1

    if-eq p1, v1, :cond_7

    invoke-virtual {p2, v1}, Landroid/view/View;->setVisibility(I)V

    .line 588
    :cond_7
    return-void
.end method

.method private arrangeExtraViews(Landroid/view/ViewGroup;)V
    .locals 10

    .line 496
    new-instance v0, Ljava/util/ArrayList;

    iget-object v1, p0, Lcom/google/android/inputmethod/pinyin/SimplifiedTraditionalToggleKeyView;->visiblePinnedHighToLow:Ljava/util/List;

    invoke-direct {v0, v1}, Ljava/util/ArrayList;-><init>(Ljava/util/Collection;)V

    .line 497
    invoke-static {v0}, Ljava/util/Collections;->reverse(Ljava/util/List;)V

    .line 498
    const-string v1, "access_point_simplified_traditional"

    invoke-interface {v0, v1}, Ljava/util/List;->contains(Ljava/lang/Object;)Z

    move-result v2

    .line 499
    if-eqz v2, :cond_0

    invoke-interface {v0, v1}, Ljava/util/List;->indexOf(Ljava/lang/Object;)I

    move-result v2

    goto :goto_0

    :cond_0
    invoke-interface {v0}, Ljava/util/List;->size()I

    move-result v2

    .line 501
    :goto_0
    invoke-direct {p0, p1}, Lcom/google/android/inputmethod/pinyin/SimplifiedTraditionalToggleKeyView;->findEditEntry(Landroid/view/ViewGroup;)Landroid/view/View;

    move-result-object v3

    .line 502
    new-instance v4, Ljava/util/ArrayList;

    invoke-direct {v4}, Ljava/util/ArrayList;-><init>()V

    .line 503
    if-eqz v3, :cond_1

    invoke-interface {v4, v3}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    .line 505
    :cond_1
    invoke-virtual {p1, p0}, Landroid/view/ViewGroup;->indexOfChild(Landroid/view/View;)I

    move-result v5

    .line 506
    const/4 v6, 0x0

    const/4 v7, 0x0

    :goto_1
    if-ge v7, v5, :cond_4

    .line 507
    invoke-virtual {p1, v7}, Landroid/view/ViewGroup;->getChildAt(I)Landroid/view/View;

    move-result-object v8

    .line 508
    if-eq v8, v3, :cond_3

    iget-object v9, p0, Lcom/google/android/inputmethod/pinyin/SimplifiedTraditionalToggleKeyView;->extraViews:Ljava/util/Map;

    invoke-interface {v9, v8}, Ljava/util/Map;->containsValue(Ljava/lang/Object;)Z

    move-result v9

    if-eqz v9, :cond_2

    goto :goto_2

    .line 509
    :cond_2
    invoke-interface {v4, v8}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    .line 506
    :cond_3
    :goto_2
    add-int/lit8 v7, v7, 0x1

    goto :goto_1

    .line 511
    :cond_4
    const/4 v7, 0x0

    :goto_3
    if-ge v7, v2, :cond_6

    .line 512
    iget-object v8, p0, Lcom/google/android/inputmethod/pinyin/SimplifiedTraditionalToggleKeyView;->extraViews:Ljava/util/Map;

    invoke-interface {v0, v7}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object v9

    invoke-interface {v8, v9}, Ljava/util/Map;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v8

    check-cast v8, Landroid/view/View;

    .line 513
    if-eqz v8, :cond_5

    invoke-interface {v4, v8}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    .line 511
    :cond_5
    add-int/lit8 v7, v7, 0x1

    goto :goto_3

    .line 515
    :cond_6
    invoke-interface {v4, p0}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    .line 516
    nop

    :goto_4
    invoke-interface {v0}, Ljava/util/List;->size()I

    move-result v7

    if-ge v2, v7, :cond_9

    .line 517
    invoke-interface {v0, v2}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object v7

    check-cast v7, Ljava/lang/String;

    .line 518
    invoke-virtual {v1, v7}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v8

    if-eqz v8, :cond_7

    goto :goto_5

    .line 519
    :cond_7
    iget-object v8, p0, Lcom/google/android/inputmethod/pinyin/SimplifiedTraditionalToggleKeyView;->extraViews:Ljava/util/Map;

    invoke-interface {v8, v7}, Ljava/util/Map;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v7

    check-cast v7, Landroid/view/View;

    .line 520
    if-eqz v7, :cond_8

    invoke-interface {v4, v7}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    .line 516
    :cond_8
    :goto_5
    add-int/lit8 v2, v2, 0x1

    goto :goto_4

    .line 522
    :cond_9
    const/4 v0, 0x1

    add-int/2addr v5, v0

    :goto_6
    invoke-virtual {p1}, Landroid/view/ViewGroup;->getChildCount()I

    move-result v1

    if-ge v5, v1, :cond_c

    .line 523
    invoke-virtual {p1, v5}, Landroid/view/ViewGroup;->getChildAt(I)Landroid/view/View;

    move-result-object v1

    .line 524
    if-eq v1, v3, :cond_b

    iget-object v2, p0, Lcom/google/android/inputmethod/pinyin/SimplifiedTraditionalToggleKeyView;->extraViews:Ljava/util/Map;

    invoke-interface {v2, v1}, Ljava/util/Map;->containsValue(Ljava/lang/Object;)Z

    move-result v2

    if-eqz v2, :cond_a

    goto :goto_7

    .line 525
    :cond_a
    invoke-interface {v4, v1}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    .line 522
    :cond_b
    :goto_7
    add-int/lit8 v5, v5, 0x1

    goto :goto_6

    .line 528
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

    .line 529
    :goto_8
    if-eqz v1, :cond_f

    .line 530
    const/4 v2, 0x0

    :goto_9
    invoke-interface {v4}, Ljava/util/List;->size()I

    move-result v5

    if-ge v2, v5, :cond_f

    .line 531
    invoke-virtual {p1, v2}, Landroid/view/ViewGroup;->getChildAt(I)Landroid/view/View;

    move-result-object v5

    invoke-interface {v4, v2}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object v7

    if-eq v5, v7, :cond_e

    .line 532
    nop

    .line 533
    const/4 v1, 0x0

    goto :goto_a

    .line 530
    :cond_e
    add-int/lit8 v2, v2, 0x1

    goto :goto_9

    .line 537
    :cond_f
    :goto_a
    if-eqz v1, :cond_10

    return-void

    .line 539
    :cond_10
    const/4 v1, 0x0

    :goto_b
    invoke-interface {v4}, Ljava/util/List;->size()I

    move-result v2

    if-ge v1, v2, :cond_16

    .line 540
    invoke-interface {v4, v1}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Landroid/view/View;

    .line 541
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

    .line 542
    :goto_d
    if-nez v5, :cond_13

    goto :goto_e

    .line 543
    :cond_13
    invoke-virtual {p1, v2}, Landroid/view/ViewGroup;->indexOfChild(Landroid/view/View;)I

    move-result v5

    .line 544
    if-ne v5, v1, :cond_14

    goto :goto_e

    .line 545
    :cond_14
    if-ltz v5, :cond_15

    invoke-virtual {p1, v2}, Landroid/view/ViewGroup;->removeView(Landroid/view/View;)V

    .line 546
    :cond_15
    invoke-virtual {v2}, Landroid/view/View;->getLayoutParams()Landroid/view/ViewGroup$LayoutParams;

    move-result-object v5

    invoke-virtual {p1, v2, v1, v5}, Landroid/view/ViewGroup;->addView(Landroid/view/View;ILandroid/view/ViewGroup$LayoutParams;)V

    .line 539
    :goto_e
    add-int/lit8 v1, v1, 0x1

    goto :goto_b

    .line 548
    :cond_16
    return-void
.end method

.method public static bindAccessPointEntry(Landroid/view/View;Ljava/lang/String;)V
    .locals 7

    .line 185
    const-string v0, "id"

    :try_start_0
    invoke-virtual {p0}, Landroid/view/View;->getContext()Landroid/content/Context;

    move-result-object v1

    .line 186
    invoke-virtual {v1}, Landroid/content/Context;->getPackageName()Ljava/lang/String;

    move-result-object v2

    .line 187
    invoke-virtual {v1}, Landroid/content/Context;->getResources()Landroid/content/res/Resources;

    move-result-object v3

    const-string v4, "host"

    invoke-virtual {v3, v4, v0, v2}, Landroid/content/res/Resources;->getIdentifier(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)I

    move-result v3

    .line 188
    if-nez v3, :cond_0

    return-void

    .line 189
    :cond_0
    invoke-virtual {p0, v3}, Landroid/view/View;->findViewById(I)Landroid/view/View;

    move-result-object p0

    .line 190
    instance-of v3, p0, Landroid/view/ViewGroup;

    if-nez v3, :cond_1

    return-void

    .line 191
    :cond_1
    check-cast p0, Landroid/view/ViewGroup;

    .line 192
    invoke-virtual {v1}, Landroid/content/Context;->getResources()Landroid/content/res/Resources;

    move-result-object v3

    const-string v4, "icon"

    invoke-virtual {v3, v4, v0, v2}, Landroid/content/res/Resources;->getIdentifier(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)I

    move-result v3

    .line 193
    const/4 v4, 0x0

    if-eqz v3, :cond_2

    invoke-virtual {p0, v3}, Landroid/view/ViewGroup;->findViewById(I)Landroid/view/View;

    move-result-object v3

    goto :goto_0

    :cond_2
    move-object v3, v4

    .line 194
    :goto_0
    invoke-virtual {v1}, Landroid/content/Context;->getResources()Landroid/content/res/Resources;

    move-result-object v5

    const-string v6, "label"

    invoke-virtual {v5, v6, v0, v2}, Landroid/content/res/Resources;->getIdentifier(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)I

    move-result v0

    .line 195
    const-string v5, "access_point_simplified_traditional"

    invoke-virtual {v5, p1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result p1

    const/4 v5, 0x0

    if-nez p1, :cond_4

    .line 196
    invoke-static {p0, v0}, Lcom/google/android/inputmethod/pinyin/SimplifiedTraditionalToggleKeyView;->removeToolbarLabel(Landroid/view/ViewGroup;I)V

    .line 197
    if-eqz v3, :cond_3

    invoke-virtual {v3}, Landroid/view/View;->getVisibility()I

    move-result p0

    if-eqz p0, :cond_3

    .line 198
    invoke-virtual {v3, v5}, Landroid/view/View;->setVisibility(I)V

    .line 200
    :cond_3
    return-void

    .line 202
    :cond_4
    nop

    .line 203
    if-eqz v0, :cond_5

    .line 204
    invoke-virtual {p0, v0}, Landroid/view/ViewGroup;->findViewById(I)Landroid/view/View;

    move-result-object p1

    .line 205
    instance-of v6, p1, Landroid/widget/TextView;

    if-eqz v6, :cond_5

    move-object v4, p1

    check-cast v4, Landroid/widget/TextView;

    .line 207
    :cond_5
    if-eqz v4, :cond_6

    invoke-virtual {v4}, Landroid/widget/TextView;->getParent()Landroid/view/ViewParent;

    move-result-object p1

    if-eq p1, p0, :cond_a

    .line 208
    :cond_6
    invoke-virtual {v1}, Landroid/content/Context;->getResources()Landroid/content/res/Resources;

    move-result-object p1

    const-string v4, "softkey_header_action_label"

    const-string v6, "layout"

    invoke-virtual {p1, v4, v6, v2}, Landroid/content/res/Resources;->getIdentifier(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)I

    move-result p1

    .line 210
    if-nez p1, :cond_7

    return-void

    .line 211
    :cond_7
    invoke-static {v1}, Landroid/view/LayoutInflater;->from(Landroid/content/Context;)Landroid/view/LayoutInflater;

    move-result-object v2

    invoke-virtual {v2, p1, p0, v5}, Landroid/view/LayoutInflater;->inflate(ILandroid/view/ViewGroup;Z)Landroid/view/View;

    move-result-object p1

    .line 212
    instance-of v2, p1, Landroid/widget/TextView;

    if-nez v2, :cond_8

    return-void

    .line 213
    :cond_8
    move-object v4, p1

    check-cast v4, Landroid/widget/TextView;

    .line 214
    if-eqz v0, :cond_9

    invoke-virtual {v4, v0}, Landroid/widget/TextView;->setId(I)V

    .line 215
    :cond_9
    new-instance p1, Landroid/widget/FrameLayout$LayoutParams;

    const/4 v0, -0x1

    invoke-direct {p1, v0, v0}, Landroid/widget/FrameLayout$LayoutParams;-><init>(II)V

    .line 218
    const/16 v0, 0x11

    iput v0, p1, Landroid/widget/FrameLayout$LayoutParams;->gravity:I

    .line 219
    invoke-virtual {v4, v0}, Landroid/widget/TextView;->setGravity(I)V

    .line 220
    invoke-virtual {v4, v5}, Landroid/widget/TextView;->setVisibility(I)V

    .line 221
    const/4 v0, 0x2

    invoke-virtual {v4, v0}, Landroid/widget/TextView;->setImportantForAccessibility(I)V

    .line 222
    invoke-static {v1}, Lcom/google/android/inputmethod/pinyin/SimplifiedTraditionalToggleKeyView;->toolbarLabelAlpha(Landroid/content/Context;)I

    move-result v0

    int-to-float v0, v0

    const/high16 v1, 0x437f0000    # 255.0f

    div-float/2addr v0, v1

    invoke-virtual {v4, v0}, Landroid/widget/TextView;->setAlpha(F)V

    .line 223
    invoke-virtual {p0, v4, p1}, Landroid/view/ViewGroup;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    .line 225
    :cond_a
    if-eqz v3, :cond_b

    const/4 p1, 0x4

    invoke-virtual {v3, p1}, Landroid/view/View;->setVisibility(I)V

    .line 226
    :cond_b
    sget-object p1, Lcom/google/android/inputmethod/pinyin/SimplifiedTraditionalToggleKeyView;->TOOLBAR_LABELS:Ljava/util/WeakHashMap;

    new-instance v0, Ljava/lang/ref/WeakReference;

    invoke-direct {v0, v4}, Ljava/lang/ref/WeakReference;-><init>(Ljava/lang/Object;)V

    invoke-virtual {p1, p0, v0}, Ljava/util/WeakHashMap;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 227
    if-eqz v3, :cond_c

    .line 228
    sget-object p1, Lcom/google/android/inputmethod/pinyin/SimplifiedTraditionalToggleKeyView;->TOOLBAR_ICONS:Ljava/util/WeakHashMap;

    new-instance v0, Ljava/lang/ref/WeakReference;

    invoke-direct {v0, v3}, Ljava/lang/ref/WeakReference;-><init>(Ljava/lang/Object;)V

    invoke-virtual {p1, p0, v0}, Ljava/util/WeakHashMap;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    goto :goto_1

    .line 230
    :cond_c
    sget-object p1, Lcom/google/android/inputmethod/pinyin/SimplifiedTraditionalToggleKeyView;->TOOLBAR_ICONS:Ljava/util/WeakHashMap;

    invoke-virtual {p1, p0}, Ljava/util/WeakHashMap;->remove(Ljava/lang/Object;)Ljava/lang/Object;

    .line 232
    :goto_1
    invoke-static {p0, v4, v3}, Lcom/google/android/inputmethod/pinyin/SimplifiedTraditionalToggleKeyView;->updateToolbarLabel(Landroid/view/ViewGroup;Landroid/widget/TextView;Landroid/view/View;)V
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    .line 235
    goto :goto_2

    .line 233
    :catchall_0
    move-exception p0

    .line 236
    :goto_2
    return-void
.end method

.method private bindExtraListeners(Landroid/view/ViewGroup;)V
    .locals 2

    .line 551
    iget-boolean v0, p0, Lcom/google/android/inputmethod/pinyin/SimplifiedTraditionalToggleKeyView;->extrasBound:Z

    if-nez v0, :cond_4

    iget-object v0, p0, Lcom/google/android/inputmethod/pinyin/SimplifiedTraditionalToggleKeyView;->extraViews:Ljava/util/Map;

    invoke-interface {v0}, Ljava/util/Map;->isEmpty()Z

    move-result v0

    if-eqz v0, :cond_0

    goto :goto_2

    .line 552
    :cond_0
    invoke-direct {p0, p1}, Lcom/google/android/inputmethod/pinyin/SimplifiedTraditionalToggleKeyView;->findAccessPointsBar(Landroid/view/ViewGroup;)Lcom/google/android/apps/inputmethod/libs/framework/keyboard/widget/AccessPointsBar;

    move-result-object p1

    .line 553
    if-eqz p1, :cond_3

    invoke-virtual {p1}, Lcom/google/android/apps/inputmethod/libs/framework/keyboard/widget/AccessPointsBar;->compatHasSoftKeyViewListener()Z

    move-result v0

    if-nez v0, :cond_1

    goto :goto_1

    .line 554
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

    .line 555
    :cond_2
    const/4 p1, 0x1

    iput-boolean p1, p0, Lcom/google/android/inputmethod/pinyin/SimplifiedTraditionalToggleKeyView;->extrasBound:Z

    .line 556
    return-void

    .line 553
    :cond_3
    :goto_1
    return-void

    .line 551
    :cond_4
    :goto_2
    return-void
.end method

.method private bindNativeHeaderLabel(Landroid/widget/TextView;I)V
    .locals 1

    .line 118
    invoke-direct {p0}, Lcom/google/android/inputmethod/pinyin/SimplifiedTraditionalToggleKeyView;->ownsLegacyToggleSlot()Z

    move-result v0

    if-nez v0, :cond_0

    return-void

    .line 119
    :cond_0
    iput-object p1, p0, Lcom/google/android/inputmethod/pinyin/SimplifiedTraditionalToggleKeyView;->nativeHeaderLabel:Landroid/widget/TextView;

    .line 120
    iput p2, p0, Lcom/google/android/inputmethod/pinyin/SimplifiedTraditionalToggleKeyView;->nativeHeaderLabelAlpha:I

    .line 121
    invoke-virtual {p1}, Landroid/widget/TextView;->getText()Ljava/lang/CharSequence;

    move-result-object p1

    .line 122
    if-eqz p1, :cond_1

    invoke-interface {p1}, Ljava/lang/CharSequence;->length()I

    move-result p2

    if-lez p2, :cond_1

    invoke-interface {p1}, Ljava/lang/CharSequence;->toString()Ljava/lang/String;

    move-result-object p1

    sput-object p1, Lcom/google/android/inputmethod/pinyin/SimplifiedTraditionalToggleKeyView;->latestHeaderLabelText:Ljava/lang/String;

    .line 123
    :cond_1
    invoke-direct {p0}, Lcom/google/android/inputmethod/pinyin/SimplifiedTraditionalToggleKeyView;->isLegacyEntryPinned()Z

    move-result p1

    invoke-direct {p0, p1}, Lcom/google/android/inputmethod/pinyin/SimplifiedTraditionalToggleKeyView;->applyNativeHeaderLabelState(Z)V

    .line 124
    return-void
.end method

.method private buildSignature(Landroid/view/ViewGroup;Landroid/view/View;)Ljava/lang/String;
    .locals 9

    .line 596
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    .line 597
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

    .line 598
    invoke-direct {p0, p1}, Lcom/google/android/inputmethod/pinyin/SimplifiedTraditionalToggleKeyView;->isOverlayVisible(Landroid/view/ViewGroup;)Z

    move-result v1

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Z)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(C)Ljava/lang/StringBuilder;

    .line 599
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

    .line 600
    invoke-virtual {p1}, Landroid/view/ViewGroup;->getParent()Landroid/view/ViewParent;

    move-result-object p2

    instance-of p2, p2, Landroid/view/ViewGroup;

    const/4 v3, 0x0

    if-eqz p2, :cond_1

    .line 601
    invoke-virtual {p1}, Landroid/view/ViewGroup;->getParent()Landroid/view/ViewParent;

    move-result-object p2

    check-cast p2, Landroid/view/ViewGroup;

    goto :goto_1

    :cond_1
    move-object p2, v3

    .line 602
    :goto_1
    iget-object v4, p0, Lcom/google/android/inputmethod/pinyin/SimplifiedTraditionalToggleKeyView;->leftSlotIds:[I

    array-length v5, v4

    :goto_2
    const/16 v6, 0x2c

    const/4 v7, -0x1

    if-ge v1, v5, :cond_5

    aget v8, v4, v1

    .line 603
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

    .line 604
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

    .line 602
    add-int/lit8 v1, v1, 0x1

    goto :goto_2

    .line 606
    :cond_5
    invoke-direct {p0, p1}, Lcom/google/android/inputmethod/pinyin/SimplifiedTraditionalToggleKeyView;->findVoiceSlot(Landroid/view/ViewGroup;)Landroid/view/View;

    move-result-object p1

    .line 607
    if-nez p1, :cond_6

    goto :goto_6

    :cond_6
    invoke-virtual {p1}, Landroid/view/View;->getVisibility()I

    move-result v7

    :goto_6
    invoke-virtual {v0, v7}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object p1

    invoke-virtual {p1, v2}, Ljava/lang/StringBuilder;->append(C)Ljava/lang/StringBuilder;

    .line 608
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

    .line 609
    :cond_7
    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    return-object p1
.end method

.method private static currentToolbarLabelText(Landroid/content/Context;)Ljava/lang/String;
    .locals 4

    .line 275
    sget-object v0, Lcom/google/android/inputmethod/pinyin/SimplifiedTraditionalToggleKeyView;->ACTIVE:Ljava/util/List;

    monitor-enter v0

    .line 276
    :try_start_0
    sget-object v1, Lcom/google/android/inputmethod/pinyin/SimplifiedTraditionalToggleKeyView;->ACTIVE:Ljava/util/List;

    invoke-interface {v1}, Ljava/util/List;->size()I

    move-result v1

    add-int/lit8 v1, v1, -0x1

    :goto_0
    if-ltz v1, :cond_3

    .line 277
    sget-object v2, Lcom/google/android/inputmethod/pinyin/SimplifiedTraditionalToggleKeyView;->ACTIVE:Ljava/util/List;

    invoke-interface {v2, v1}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Ljava/lang/ref/WeakReference;

    invoke-virtual {v2}, Ljava/lang/ref/WeakReference;->get()Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Lcom/google/android/inputmethod/pinyin/SimplifiedTraditionalToggleKeyView;

    .line 278
    if-eqz v2, :cond_2

    invoke-virtual {v2}, Lcom/google/android/inputmethod/pinyin/SimplifiedTraditionalToggleKeyView;->isAttachedToWindow()Z

    move-result v3

    if-nez v3, :cond_0

    goto :goto_1

    .line 279
    :cond_0
    invoke-direct {v2}, Lcom/google/android/inputmethod/pinyin/SimplifiedTraditionalToggleKeyView;->ownsLegacyToggleSlot()Z

    move-result v3

    if-eqz v3, :cond_2

    iget-object v3, v2, Lcom/google/android/inputmethod/pinyin/SimplifiedTraditionalToggleKeyView;->nativeHeaderLabel:Landroid/widget/TextView;

    if-nez v3, :cond_1

    goto :goto_1

    .line 280
    :cond_1
    iget-object v2, v2, Lcom/google/android/inputmethod/pinyin/SimplifiedTraditionalToggleKeyView;->nativeHeaderLabel:Landroid/widget/TextView;

    invoke-virtual {v2}, Landroid/widget/TextView;->getText()Ljava/lang/CharSequence;

    move-result-object v2

    .line 281
    if-eqz v2, :cond_2

    invoke-interface {v2}, Ljava/lang/CharSequence;->length()I

    move-result v3

    if-lez v3, :cond_2

    invoke-interface {v2}, Ljava/lang/CharSequence;->toString()Ljava/lang/String;

    move-result-object p0

    monitor-exit v0

    return-object p0

    .line 276
    :cond_2
    :goto_1
    add-int/lit8 v1, v1, -0x1

    goto :goto_0

    .line 283
    :cond_3
    monitor-exit v0
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    .line 284
    sget-object v0, Lcom/google/android/inputmethod/pinyin/SimplifiedTraditionalToggleKeyView;->latestHeaderLabelText:Ljava/lang/String;

    if-eqz v0, :cond_4

    sget-object p0, Lcom/google/android/inputmethod/pinyin/SimplifiedTraditionalToggleKeyView;->latestHeaderLabelText:Ljava/lang/String;

    return-object p0

    .line 285
    :cond_4
    invoke-virtual {p0}, Landroid/content/Context;->getResources()Landroid/content/res/Resources;

    move-result-object v0

    const-string v1, "label_simplified_chinese_mode"

    const-string v2, "string"

    .line 286
    invoke-virtual {p0}, Landroid/content/Context;->getPackageName()Ljava/lang/String;

    move-result-object v3

    .line 285
    invoke-virtual {v0, v1, v2, v3}, Landroid/content/res/Resources;->getIdentifier(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)I

    move-result v0

    .line 287
    if-nez v0, :cond_5

    const/4 p0, 0x0

    goto :goto_2

    :cond_5
    invoke-virtual {p0, v0}, Landroid/content/Context;->getString(I)Ljava/lang/String;

    move-result-object p0

    :goto_2
    return-object p0

    .line 283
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

    .line 853
    new-instance v0, Landroid/graphics/Rect;

    invoke-virtual {p1}, Landroid/view/View;->getWidth()I

    move-result v1

    invoke-virtual {p1}, Landroid/view/View;->getHeight()I

    move-result v2

    const/4 v3, 0x0

    invoke-direct {v0, v3, v3, v1, v2}, Landroid/graphics/Rect;-><init>(IIII)V

    .line 854
    invoke-virtual {p0, p1, v0}, Landroid/view/ViewGroup;->offsetDescendantRectToMyCoords(Landroid/view/View;Landroid/graphics/Rect;)V

    .line 855
    return-object v0
.end method

.method private ensureExtraView(Landroid/view/ViewGroup;Ljava/lang/String;Ljava/lang/Object;)Z
    .locals 6

    .line 453
    iget-object v0, p0, Lcom/google/android/inputmethod/pinyin/SimplifiedTraditionalToggleKeyView;->extraViews:Ljava/util/Map;

    invoke-interface {v0, p2}, Ljava/util/Map;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Landroid/view/View;

    .line 454
    if-eqz v0, :cond_0

    invoke-virtual {v0}, Landroid/view/View;->getParent()Landroid/view/ViewParent;

    move-result-object v1

    if-eq v1, p1, :cond_0

    .line 455
    iget-object v0, p0, Lcom/google/android/inputmethod/pinyin/SimplifiedTraditionalToggleKeyView;->extraViews:Ljava/util/Map;

    invoke-interface {v0, p2}, Ljava/util/Map;->remove(Ljava/lang/Object;)Ljava/lang/Object;

    .line 456
    iget-object v0, p0, Lcom/google/android/inputmethod/pinyin/SimplifiedTraditionalToggleKeyView;->extraEntries:Ljava/util/Map;

    invoke-interface {v0, p2}, Ljava/util/Map;->remove(Ljava/lang/Object;)Ljava/lang/Object;

    .line 457
    const/4 v0, 0x0

    .line 459
    :cond_0
    const/4 v1, 0x1

    if-eqz v0, :cond_1

    iget-object v2, p0, Lcom/google/android/inputmethod/pinyin/SimplifiedTraditionalToggleKeyView;->extraEntries:Ljava/util/Map;

    invoke-interface {v2, p2}, Ljava/util/Map;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v2

    if-ne v2, p3, :cond_1

    return v1

    .line 460
    :cond_1
    if-eqz v0, :cond_2

    .line 461
    invoke-virtual {p1, v0}, Landroid/view/ViewGroup;->removeView(Landroid/view/View;)V

    .line 462
    iget-object v0, p0, Lcom/google/android/inputmethod/pinyin/SimplifiedTraditionalToggleKeyView;->extraViews:Ljava/util/Map;

    invoke-interface {v0, p2}, Ljava/util/Map;->remove(Ljava/lang/Object;)Ljava/lang/Object;

    .line 463
    iget-object v0, p0, Lcom/google/android/inputmethod/pinyin/SimplifiedTraditionalToggleKeyView;->extraEntries:Ljava/util/Map;

    invoke-interface {v0, p2}, Ljava/util/Map;->remove(Ljava/lang/Object;)Ljava/lang/Object;

    .line 466
    :cond_2
    invoke-direct {p0, p1}, Lcom/google/android/inputmethod/pinyin/SimplifiedTraditionalToggleKeyView;->findAccessPointsBar(Landroid/view/ViewGroup;)Lcom/google/android/apps/inputmethod/libs/framework/keyboard/widget/AccessPointsBar;

    move-result-object v0

    .line 467
    const/4 v2, 0x0

    if-nez v0, :cond_3

    return v2

    .line 470
    :cond_3
    :try_start_0
    invoke-virtual {v0, p1, p3}, Lcom/google/android/apps/inputmethod/libs/framework/keyboard/widget/AccessPointsBar;->compatCreatePinnedView(Landroid/view/ViewGroup;Ljava/lang/Object;)Landroid/view/View;

    move-result-object v0
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    .line 473
    nop

    .line 474
    if-nez v0, :cond_4

    return v2

    .line 476
    :cond_4
    invoke-direct {p0, p1}, Lcom/google/android/inputmethod/pinyin/SimplifiedTraditionalToggleKeyView;->findVoiceSlot(Landroid/view/ViewGroup;)Landroid/view/View;

    move-result-object p1

    .line 477
    if-eqz p1, :cond_5

    move-object v3, p1

    goto :goto_0

    :cond_5
    move-object v3, p0

    .line 478
    :goto_0
    invoke-virtual {v3}, Landroid/view/View;->getBackground()Landroid/graphics/drawable/Drawable;

    move-result-object v4

    invoke-direct {p0, v0, v4}, Lcom/google/android/inputmethod/pinyin/SimplifiedTraditionalToggleKeyView;->applyHeaderBackground(Landroid/view/View;Landroid/graphics/drawable/Drawable;)V

    .line 479
    nop

    .line 480
    if-eqz p1, :cond_6

    invoke-virtual {p1}, Landroid/view/View;->getLayoutParams()Landroid/view/ViewGroup$LayoutParams;

    move-result-object v4

    instance-of v4, v4, Landroid/widget/LinearLayout$LayoutParams;

    if-eqz v4, :cond_6

    .line 481
    nop

    .line 482
    invoke-virtual {p1}, Landroid/view/View;->getLayoutParams()Landroid/view/ViewGroup$LayoutParams;

    move-result-object p1

    check-cast p1, Landroid/widget/LinearLayout$LayoutParams;

    .line 483
    iget v4, p1, Landroid/widget/LinearLayout$LayoutParams;->weight:F

    const/4 v5, 0x0

    cmpl-float v4, v4, v5

    if-lez v4, :cond_6

    iget p1, p1, Landroid/widget/LinearLayout$LayoutParams;->weight:F

    goto :goto_1

    .line 485
    :cond_6
    const/high16 p1, 0x3f800000    # 1.0f

    :goto_1
    new-instance v4, Landroid/widget/LinearLayout$LayoutParams;

    const/4 v5, -0x1

    invoke-direct {v4, v2, v5, p1}, Landroid/widget/LinearLayout$LayoutParams;-><init>(IIF)V

    invoke-virtual {v0, v4}, Landroid/view/View;->setLayoutParams(Landroid/view/ViewGroup$LayoutParams;)V

    .line 487
    invoke-virtual {v3}, Landroid/view/View;->getTag()Ljava/lang/Object;

    move-result-object p1

    invoke-virtual {v0, p1}, Landroid/view/View;->setTag(Ljava/lang/Object;)V

    .line 488
    invoke-static {v0}, Lcom/google/android/inputmethod/pinyin/SimplifiedTraditionalToggleKeyView;->stripAccessPointBackground(Landroid/view/View;)V

    .line 489
    invoke-direct {p0, v0, v3}, Lcom/google/android/inputmethod/pinyin/SimplifiedTraditionalToggleKeyView;->applyNativeHeaderIconAlpha(Landroid/view/View;Landroid/view/View;)V

    .line 490
    iget-object p1, p0, Lcom/google/android/inputmethod/pinyin/SimplifiedTraditionalToggleKeyView;->extraViews:Ljava/util/Map;

    invoke-interface {p1, p2, v0}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 491
    iget-object p1, p0, Lcom/google/android/inputmethod/pinyin/SimplifiedTraditionalToggleKeyView;->extraEntries:Ljava/util/Map;

    invoke-interface {p1, p2, p3}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 492
    return v1

    .line 471
    :catchall_0
    move-exception p1

    .line 472
    return v2
.end method

.method private ensureHeaderIds()V
    .locals 6

    .line 826
    iget-boolean v0, p0, Lcom/google/android/inputmethod/pinyin/SimplifiedTraditionalToggleKeyView;->headerIdsResolved:Z

    if-eqz v0, :cond_0

    return-void

    .line 827
    :cond_0
    const/4 v0, 0x1

    iput-boolean v0, p0, Lcom/google/android/inputmethod/pinyin/SimplifiedTraditionalToggleKeyView;->headerIdsResolved:Z

    .line 828
    invoke-virtual {p0}, Lcom/google/android/inputmethod/pinyin/SimplifiedTraditionalToggleKeyView;->getContext()Landroid/content/Context;

    move-result-object v0

    invoke-virtual {v0}, Landroid/content/Context;->getPackageName()Ljava/lang/String;

    move-result-object v0

    .line 829
    invoke-virtual {p0}, Lcom/google/android/inputmethod/pinyin/SimplifiedTraditionalToggleKeyView;->getResources()Landroid/content/res/Resources;

    move-result-object v1

    const-string v2, "key_pos_header_sc_tc_toggle"

    const-string v3, "id"

    invoke-virtual {v1, v2, v3, v0}, Landroid/content/res/Resources;->getIdentifier(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)I

    move-result v1

    iput v1, p0, Lcom/google/android/inputmethod/pinyin/SimplifiedTraditionalToggleKeyView;->legacyToggleSlotId:I

    .line 831
    invoke-virtual {p0}, Lcom/google/android/inputmethod/pinyin/SimplifiedTraditionalToggleKeyView;->getResources()Landroid/content/res/Resources;

    move-result-object v1

    const-string v2, "key_pos_header_voice"

    invoke-virtual {v1, v2, v3, v0}, Landroid/content/res/Resources;->getIdentifier(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)I

    move-result v1

    iput v1, p0, Lcom/google/android/inputmethod/pinyin/SimplifiedTraditionalToggleKeyView;->voiceSlotId:I

    .line 832
    invoke-virtual {p0}, Lcom/google/android/inputmethod/pinyin/SimplifiedTraditionalToggleKeyView;->getResources()Landroid/content/res/Resources;

    move-result-object v1

    const-string v2, "access_points_overlay_view"

    invoke-virtual {v1, v2, v3, v0}, Landroid/content/res/Resources;->getIdentifier(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)I

    move-result v1

    iput v1, p0, Lcom/google/android/inputmethod/pinyin/SimplifiedTraditionalToggleKeyView;->overlaySlotId:I

    .line 833
    const/4 v1, 0x0

    :goto_0
    sget-object v2, Lcom/google/android/inputmethod/pinyin/SimplifiedTraditionalToggleKeyView;->LEFT_SLOT_IDS:[Ljava/lang/String;

    array-length v2, v2

    if-ge v1, v2, :cond_1

    .line 834
    iget-object v2, p0, Lcom/google/android/inputmethod/pinyin/SimplifiedTraditionalToggleKeyView;->leftSlotIds:[I

    invoke-virtual {p0}, Lcom/google/android/inputmethod/pinyin/SimplifiedTraditionalToggleKeyView;->getResources()Landroid/content/res/Resources;

    move-result-object v4

    sget-object v5, Lcom/google/android/inputmethod/pinyin/SimplifiedTraditionalToggleKeyView;->LEFT_SLOT_IDS:[Ljava/lang/String;

    aget-object v5, v5, v1

    invoke-virtual {v4, v5, v3, v0}, Landroid/content/res/Resources;->getIdentifier(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)I

    move-result v4

    aput v4, v2, v1

    .line 833
    add-int/lit8 v1, v1, 0x1

    goto :goto_0

    .line 836
    :cond_1
    return-void
.end method

.method private ensurePreferencesBound()V
    .locals 3

    .line 386
    iget-object v0, p0, Lcom/google/android/inputmethod/pinyin/SimplifiedTraditionalToggleKeyView;->preferences:Landroid/content/SharedPreferences;

    if-nez v0, :cond_1

    invoke-virtual {p0}, Lcom/google/android/inputmethod/pinyin/SimplifiedTraditionalToggleKeyView;->getContext()Landroid/content/Context;

    move-result-object v0

    invoke-static {v0}, Lcom/google/android/inputmethod/pinyin/SimplifiedTraditionalToggleKeyView;->isUserLocked(Landroid/content/Context;)Z

    move-result v0

    if-eqz v0, :cond_0

    goto :goto_0

    .line 388
    :cond_0
    :try_start_0
    invoke-virtual {p0}, Lcom/google/android/inputmethod/pinyin/SimplifiedTraditionalToggleKeyView;->getContext()Landroid/content/Context;

    move-result-object v0

    const-string v1, "floating_keyboard_preferences"

    const/4 v2, 0x0

    invoke-virtual {v0, v1, v2}, Landroid/content/Context;->getSharedPreferences(Ljava/lang/String;I)Landroid/content/SharedPreferences;

    move-result-object v0

    iput-object v0, p0, Lcom/google/android/inputmethod/pinyin/SimplifiedTraditionalToggleKeyView;->preferences:Landroid/content/SharedPreferences;

    .line 389
    iget-object v0, p0, Lcom/google/android/inputmethod/pinyin/SimplifiedTraditionalToggleKeyView;->preferences:Landroid/content/SharedPreferences;

    invoke-interface {v0, p0}, Landroid/content/SharedPreferences;->registerOnSharedPreferenceChangeListener(Landroid/content/SharedPreferences$OnSharedPreferenceChangeListener;)V
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    .line 393
    nop

    .line 394
    invoke-virtual {p0}, Lcom/google/android/inputmethod/pinyin/SimplifiedTraditionalToggleKeyView;->getContext()Landroid/content/Context;

    move-result-object v0

    invoke-static {v0}, Lcom/google/android/inputmethod/pinyin/AccessPointsOrder;->refreshHeaderPins(Landroid/content/Context;)V

    .line 395
    return-void

    .line 390
    :catchall_0
    move-exception v0

    .line 391
    const/4 v0, 0x0

    iput-object v0, p0, Lcom/google/android/inputmethod/pinyin/SimplifiedTraditionalToggleKeyView;->preferences:Landroid/content/SharedPreferences;

    .line 392
    return-void

    .line 386
    :cond_1
    :goto_0
    return-void
.end method

.method private entryIconId()I
    .locals 4

    .line 665
    iget v0, p0, Lcom/google/android/inputmethod/pinyin/SimplifiedTraditionalToggleKeyView;->entryIconId:I

    if-nez v0, :cond_0

    .line 666
    invoke-virtual {p0}, Lcom/google/android/inputmethod/pinyin/SimplifiedTraditionalToggleKeyView;->getResources()Landroid/content/res/Resources;

    move-result-object v0

    .line 667
    invoke-virtual {p0}, Lcom/google/android/inputmethod/pinyin/SimplifiedTraditionalToggleKeyView;->getContext()Landroid/content/Context;

    move-result-object v1

    invoke-virtual {v1}, Landroid/content/Context;->getPackageName()Ljava/lang/String;

    move-result-object v1

    .line 666
    const-string v2, "icon"

    const-string v3, "id"

    invoke-virtual {v0, v2, v3, v1}, Landroid/content/res/Resources;->getIdentifier(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)I

    move-result v0

    iput v0, p0, Lcom/google/android/inputmethod/pinyin/SimplifiedTraditionalToggleKeyView;->entryIconId:I

    .line 669
    :cond_0
    iget v0, p0, Lcom/google/android/inputmethod/pinyin/SimplifiedTraditionalToggleKeyView;->entryIconId:I

    return v0
.end method

.method private findAccessPointsBar(Landroid/view/ViewGroup;)Lcom/google/android/apps/inputmethod/libs/framework/keyboard/widget/AccessPointsBar;
    .locals 4

    .line 843
    invoke-virtual {p1}, Landroid/view/ViewGroup;->getParent()Landroid/view/ViewParent;

    move-result-object v0

    instance-of v0, v0, Landroid/view/ViewGroup;

    const/4 v1, 0x0

    if-nez v0, :cond_0

    return-object v1

    .line 844
    :cond_0
    invoke-virtual {p1}, Landroid/view/ViewGroup;->getParent()Landroid/view/ViewParent;

    move-result-object p1

    check-cast p1, Landroid/view/ViewGroup;

    .line 845
    const/4 v0, 0x0

    :goto_0
    invoke-virtual {p1}, Landroid/view/ViewGroup;->getChildCount()I

    move-result v2

    if-ge v0, v2, :cond_2

    .line 846
    invoke-virtual {p1, v0}, Landroid/view/ViewGroup;->getChildAt(I)Landroid/view/View;

    move-result-object v2

    .line 847
    instance-of v3, v2, Lcom/google/android/apps/inputmethod/libs/framework/keyboard/widget/AccessPointsBar;

    if-eqz v3, :cond_1

    check-cast v2, Lcom/google/android/apps/inputmethod/libs/framework/keyboard/widget/AccessPointsBar;

    return-object v2

    .line 845
    :cond_1
    add-int/lit8 v0, v0, 0x1

    goto :goto_0

    .line 849
    :cond_2
    return-object v1
.end method

.method private findEditEntry(Landroid/view/ViewGroup;)Landroid/view/View;
    .locals 4

    .line 813
    const/4 v0, 0x0

    :goto_0
    invoke-virtual {p1}, Landroid/view/ViewGroup;->getChildCount()I

    move-result v1

    if-ge v0, v1, :cond_1

    .line 814
    invoke-virtual {p1, v0}, Landroid/view/ViewGroup;->getChildAt(I)Landroid/view/View;

    move-result-object v1

    .line 815
    const-string v2, "floating_edit_entry"

    invoke-virtual {v1}, Landroid/view/View;->getTag()Ljava/lang/Object;

    move-result-object v3

    invoke-virtual {v2, v3}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v2

    if-eqz v2, :cond_0

    return-object v1

    .line 813
    :cond_0
    add-int/lit8 v0, v0, 0x1

    goto :goto_0

    .line 817
    :cond_1
    const/4 p1, 0x0

    return-object p1
.end method

.method private findEntryIcon(Landroid/view/View;)Landroid/view/View;
    .locals 1

    .line 673
    invoke-direct {p0}, Lcom/google/android/inputmethod/pinyin/SimplifiedTraditionalToggleKeyView;->entryIconId()I

    move-result v0

    .line 674
    if-eqz v0, :cond_0

    .line 675
    invoke-virtual {p1, v0}, Landroid/view/View;->findViewById(I)Landroid/view/View;

    move-result-object v0

    .line 676
    if-eqz v0, :cond_0

    return-object v0

    .line 678
    :cond_0
    invoke-static {p1}, Lcom/google/android/inputmethod/pinyin/SimplifiedTraditionalToggleKeyView;->findTaggedIcon(Landroid/view/View;)Landroid/view/View;

    move-result-object p1

    return-object p1
.end method

.method private static findTaggedIcon(Landroid/view/View;)Landroid/view/View;
    .locals 3

    .line 682
    const-string v0, ".icon"

    invoke-virtual {p0}, Landroid/view/View;->getTag()Ljava/lang/Object;

    move-result-object v1

    invoke-virtual {v0, v1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_0

    return-object p0

    .line 683
    :cond_0
    instance-of v0, p0, Landroid/view/ViewGroup;

    const/4 v1, 0x0

    if-nez v0, :cond_1

    return-object v1

    .line 684
    :cond_1
    check-cast p0, Landroid/view/ViewGroup;

    .line 685
    const/4 v0, 0x0

    :goto_0
    invoke-virtual {p0}, Landroid/view/ViewGroup;->getChildCount()I

    move-result v2

    if-ge v0, v2, :cond_3

    .line 686
    invoke-virtual {p0, v0}, Landroid/view/ViewGroup;->getChildAt(I)Landroid/view/View;

    move-result-object v2

    invoke-static {v2}, Lcom/google/android/inputmethod/pinyin/SimplifiedTraditionalToggleKeyView;->findTaggedIcon(Landroid/view/View;)Landroid/view/View;

    move-result-object v2

    .line 687
    if-eqz v2, :cond_2

    return-object v2

    .line 685
    :cond_2
    add-int/lit8 v0, v0, 0x1

    goto :goto_0

    .line 689
    :cond_3
    return-object v1
.end method

.method private findVoiceSlot(Landroid/view/ViewGroup;)Landroid/view/View;
    .locals 1

    .line 839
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
    .locals 4

    .line 170
    sget-object v0, Lcom/google/android/inputmethod/pinyin/SimplifiedTraditionalToggleKeyView;->ACTIVE:Ljava/util/List;

    monitor-enter v0

    .line 171
    :try_start_0
    sget-object v1, Lcom/google/android/inputmethod/pinyin/SimplifiedTraditionalToggleKeyView;->ACTIVE:Ljava/util/List;

    .line 172
    invoke-interface {v1}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object v1

    .line 173
    :goto_0
    invoke-interface {v1}, Ljava/util/Iterator;->hasNext()Z

    move-result v2

    if-eqz v2, :cond_2

    .line 174
    invoke-interface {v1}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Ljava/lang/ref/WeakReference;

    invoke-virtual {v2}, Ljava/lang/ref/WeakReference;->get()Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Lcom/google/android/inputmethod/pinyin/SimplifiedTraditionalToggleKeyView;

    .line 175
    if-nez v2, :cond_0

    invoke-interface {v1}, Ljava/util/Iterator;->remove()V

    goto :goto_1

    .line 176
    :cond_0
    invoke-virtual {v2}, Lcom/google/android/inputmethod/pinyin/SimplifiedTraditionalToggleKeyView;->isAttachedToWindow()Z

    move-result v3

    if-eqz v3, :cond_1

    invoke-direct {v2}, Lcom/google/android/inputmethod/pinyin/SimplifiedTraditionalToggleKeyView;->ownsLegacyToggleSlot()Z

    move-result v2

    if-eqz v2, :cond_1

    monitor-exit v0

    const/4 v0, 0x1

    return v0

    .line 177
    :cond_1
    :goto_1
    goto :goto_0

    .line 178
    :cond_2
    monitor-exit v0

    .line 179
    const/4 v0, 0x0

    return v0

    .line 178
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

    .line 657
    instance-of v0, p0, Landroid/widget/ImageView;

    if-eqz v0, :cond_0

    .line 658
    check-cast p0, Landroid/widget/ImageView;

    .line 659
    invoke-virtual {p0}, Landroid/widget/ImageView;->getImageAlpha()I

    move-result v0

    int-to-float v0, v0

    invoke-virtual {p0}, Landroid/widget/ImageView;->getAlpha()F

    move-result p0

    mul-float v0, v0, p0

    invoke-static {v0}, Ljava/lang/Math;->round(F)I

    move-result p0

    return p0

    .line 661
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

    .line 132
    const-string v0, "pinned"

    invoke-virtual {p0}, Lcom/google/android/inputmethod/pinyin/SimplifiedTraditionalToggleKeyView;->getContext()Landroid/content/Context;

    move-result-object v1

    invoke-static {v1}, Lcom/google/android/inputmethod/pinyin/SimplifiedTraditionalToggleKeyView;->isUserLocked(Landroid/content/Context;)Z

    move-result v1

    const/4 v2, 0x1

    if-eqz v1, :cond_0

    return v2

    .line 133
    :cond_0
    invoke-static {}, Lcom/google/android/inputmethod/pinyin/AccessPointsOrder;->currentPinnedIds()Ljava/util/List;

    move-result-object v1

    .line 134
    invoke-interface {v1}, Ljava/util/List;->isEmpty()Z

    move-result v3

    const-string v4, "access_point_simplified_traditional"

    if-nez v3, :cond_1

    invoke-interface {v1, v4}, Ljava/util/List;->contains(Ljava/lang/Object;)Z

    move-result v0

    return v0

    .line 136
    :cond_1
    nop

    .line 137
    :try_start_0
    invoke-virtual {p0}, Lcom/google/android/inputmethod/pinyin/SimplifiedTraditionalToggleKeyView;->getContext()Landroid/content/Context;

    move-result-object v1

    const-string v3, "floating_keyboard_preferences"

    const/4 v5, 0x0

    invoke-virtual {v1, v3, v5}, Landroid/content/Context;->getSharedPreferences(Ljava/lang/String;I)Landroid/content/SharedPreferences;

    move-result-object v1

    .line 138
    invoke-interface {v1, v0}, Landroid/content/SharedPreferences;->contains(Ljava/lang/String;)Z

    move-result v3

    if-eqz v3, :cond_4

    .line 139
    const-string v3, ""

    invoke-interface {v1, v0, v3}, Landroid/content/SharedPreferences;->getString(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    .line 140
    if-eqz v0, :cond_3

    .line 141
    const-string v1, "\\|"

    invoke-virtual {v0, v1}, Ljava/lang/String;->split(Ljava/lang/String;)[Ljava/lang/String;

    move-result-object v0

    array-length v1, v0

    const/4 v3, 0x0

    :goto_0
    if-ge v3, v1, :cond_3

    aget-object v6, v0, v3

    .line 142
    invoke-virtual {v4, v6}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v6
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    if-eqz v6, :cond_2

    return v2

    .line 141
    :cond_2
    add-int/lit8 v3, v3, 0x1

    goto :goto_0

    .line 145
    :cond_3
    return v5

    .line 149
    :cond_4
    goto :goto_1

    .line 147
    :catchall_0
    move-exception v0

    .line 150
    :goto_1
    invoke-virtual {p0}, Lcom/google/android/inputmethod/pinyin/SimplifiedTraditionalToggleKeyView;->getContext()Landroid/content/Context;

    move-result-object v0

    invoke-static {v0}, Lcom/google/android/inputmethod/pinyin/AccessPointsOrder;->readLegacyToggle(Landroid/content/Context;)Z

    move-result v0

    return v0
.end method

.method private isOverlayVisible(Landroid/view/ViewGroup;)Z
    .locals 3

    .line 801
    invoke-virtual {p1}, Landroid/view/ViewGroup;->getParent()Landroid/view/ViewParent;

    move-result-object v0

    instance-of v0, v0, Landroid/view/ViewGroup;

    const/4 v1, 0x0

    if-eqz v0, :cond_0

    .line 802
    invoke-virtual {p1}, Landroid/view/ViewGroup;->getParent()Landroid/view/ViewParent;

    move-result-object p1

    check-cast p1, Landroid/view/ViewGroup;

    goto :goto_0

    :cond_0
    move-object p1, v1

    .line 803
    :goto_0
    const/4 v0, 0x0

    if-nez p1, :cond_1

    return v0

    .line 804
    :cond_1
    iget v2, p0, Lcom/google/android/inputmethod/pinyin/SimplifiedTraditionalToggleKeyView;->overlaySlotId:I

    if-nez v2, :cond_2

    goto :goto_1

    :cond_2
    iget v1, p0, Lcom/google/android/inputmethod/pinyin/SimplifiedTraditionalToggleKeyView;->overlaySlotId:I

    invoke-virtual {p1, v1}, Landroid/view/ViewGroup;->findViewById(I)Landroid/view/View;

    move-result-object v1

    .line 805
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

    .line 101
    const/4 v0, 0x0

    if-eqz p0, :cond_2

    sget v1, Landroid/os/Build$VERSION;->SDK_INT:I

    const/16 v2, 0x18

    if-ge v1, v2, :cond_0

    goto :goto_0

    .line 104
    :cond_0
    const-class v1, Landroid/os/UserManager;

    .line 105
    invoke-virtual {p0, v1}, Landroid/content/Context;->getSystemService(Ljava/lang/Class;)Ljava/lang/Object;

    move-result-object p0

    check-cast p0, Landroid/os/UserManager;

    .line 106
    if-eqz p0, :cond_1

    invoke-virtual {p0}, Landroid/os/UserManager;->isUserUnlocked()Z

    move-result p0

    if-nez p0, :cond_1

    const/4 v0, 0x1

    :cond_1
    return v0

    .line 102
    :cond_2
    :goto_0
    return v0
.end method

.method private ownsLegacyToggleSlot()Z
    .locals 2

    .line 821
    invoke-direct {p0}, Lcom/google/android/inputmethod/pinyin/SimplifiedTraditionalToggleKeyView;->ensureHeaderIds()V

    .line 822
    iget v0, p0, Lcom/google/android/inputmethod/pinyin/SimplifiedTraditionalToggleKeyView;->legacyToggleSlotId:I

    if-eqz v0, :cond_0

    invoke-virtual {p0}, Lcom/google/android/inputmethod/pinyin/SimplifiedTraditionalToggleKeyView;->getId()I

    move-result v0

    iget v1, p0, Lcom/google/android/inputmethod/pinyin/SimplifiedTraditionalToggleKeyView;->legacyToggleSlotId:I

    if-ne v0, v1, :cond_0

    const/4 v0, 0x1

    goto :goto_0

    :cond_0
    const/4 v0, 0x0

    :goto_0
    return v0
.end method

.method private parentSlots()Landroid/view/ViewGroup;
    .locals 1

    .line 809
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

    .line 154
    new-instance v0, Ljava/util/ArrayList;

    invoke-direct {v0}, Ljava/util/ArrayList;-><init>()V

    .line 156
    sget-object v1, Lcom/google/android/inputmethod/pinyin/SimplifiedTraditionalToggleKeyView;->ACTIVE:Ljava/util/List;

    monitor-enter v1

    .line 157
    :try_start_0
    sget-object v2, Lcom/google/android/inputmethod/pinyin/SimplifiedTraditionalToggleKeyView;->ACTIVE:Ljava/util/List;

    .line 158
    invoke-interface {v2}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object v2

    .line 159
    :goto_0
    invoke-interface {v2}, Ljava/util/Iterator;->hasNext()Z

    move-result v3

    if-eqz v3, :cond_1

    .line 160
    invoke-interface {v2}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v3

    check-cast v3, Ljava/lang/ref/WeakReference;

    invoke-virtual {v3}, Ljava/lang/ref/WeakReference;->get()Ljava/lang/Object;

    move-result-object v3

    check-cast v3, Lcom/google/android/inputmethod/pinyin/SimplifiedTraditionalToggleKeyView;

    .line 161
    if-nez v3, :cond_0

    invoke-interface {v2}, Ljava/util/Iterator;->remove()V

    goto :goto_1

    .line 162
    :cond_0
    invoke-interface {v0, v3}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    .line 163
    :goto_1
    goto :goto_0

    .line 164
    :cond_1
    monitor-exit v1
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    .line 165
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

    .line 166
    :cond_2
    return-void

    .line 164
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

    .line 411
    iget-boolean v0, p0, Lcom/google/android/inputmethod/pinyin/SimplifiedTraditionalToggleKeyView;->attaching:Z

    if-eqz v0, :cond_0

    return-void

    .line 412
    :cond_0
    invoke-direct {p0}, Lcom/google/android/inputmethod/pinyin/SimplifiedTraditionalToggleKeyView;->parentSlots()Landroid/view/ViewGroup;

    move-result-object v0

    .line 413
    if-nez v0, :cond_1

    return-void

    .line 414
    :cond_1
    invoke-direct {p0}, Lcom/google/android/inputmethod/pinyin/SimplifiedTraditionalToggleKeyView;->ensureHeaderIds()V

    .line 416
    invoke-virtual {p0}, Lcom/google/android/inputmethod/pinyin/SimplifiedTraditionalToggleKeyView;->getContext()Landroid/content/Context;

    move-result-object v1

    invoke-static {v1}, Lcom/google/android/inputmethod/pinyin/SimplifiedTraditionalToggleKeyView;->isUserLocked(Landroid/content/Context;)Z

    move-result v1

    const-string v2, "access_point_simplified_traditional"

    if-eqz v1, :cond_2

    .line 417
    invoke-static {v2}, Ljava/util/Collections;->singletonList(Ljava/lang/Object;)Ljava/util/List;

    move-result-object v1

    goto :goto_0

    .line 418
    :cond_2
    invoke-static {}, Lcom/google/android/inputmethod/pinyin/AccessPointsOrder;->currentPinnedIds()Ljava/util/List;

    move-result-object v1

    .line 419
    :goto_0
    new-instance v3, Ljava/util/ArrayList;

    invoke-direct {v3}, Ljava/util/ArrayList;-><init>()V

    .line 420
    invoke-interface {v1}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object v1

    :cond_3
    :goto_1
    invoke-interface {v1}, Ljava/util/Iterator;->hasNext()Z

    move-result v4

    if-eqz v4, :cond_7

    invoke-interface {v1}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v4

    check-cast v4, Ljava/lang/String;

    .line 421
    invoke-virtual {v2, v4}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v5

    if-eqz v5, :cond_4

    .line 422
    invoke-direct {p0}, Lcom/google/android/inputmethod/pinyin/SimplifiedTraditionalToggleKeyView;->ownsLegacyToggleSlot()Z

    move-result v5

    if-eqz v5, :cond_3

    invoke-interface {v3, v4}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    goto :goto_1

    .line 425
    :cond_4
    invoke-static {v4}, Lcom/google/android/inputmethod/pinyin/AccessPointsOrder;->currentEntry(Ljava/lang/String;)Ljava/lang/Object;

    move-result-object v5

    .line 426
    if-nez v5, :cond_5

    goto :goto_1

    .line 427
    :cond_5
    invoke-direct {p0, v0, v4, v5}, Lcom/google/android/inputmethod/pinyin/SimplifiedTraditionalToggleKeyView;->ensureExtraView(Landroid/view/ViewGroup;Ljava/lang/String;Ljava/lang/Object;)Z

    move-result v5

    if-nez v5, :cond_6

    goto :goto_1

    .line 428
    :cond_6
    invoke-interface {v3, v4}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    .line 429
    goto :goto_1

    .line 431
    :cond_7
    iget-object v1, p0, Lcom/google/android/inputmethod/pinyin/SimplifiedTraditionalToggleKeyView;->extraViews:Ljava/util/Map;

    invoke-interface {v1}, Ljava/util/Map;->entrySet()Ljava/util/Set;

    move-result-object v1

    invoke-interface {v1}, Ljava/util/Set;->iterator()Ljava/util/Iterator;

    move-result-object v1

    .line 432
    :goto_2
    invoke-interface {v1}, Ljava/util/Iterator;->hasNext()Z

    move-result v4

    if-eqz v4, :cond_9

    .line 433
    invoke-interface {v1}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v4

    check-cast v4, Ljava/util/Map$Entry;

    .line 434
    invoke-interface {v4}, Ljava/util/Map$Entry;->getKey()Ljava/lang/Object;

    move-result-object v5

    invoke-interface {v3, v5}, Ljava/util/List;->contains(Ljava/lang/Object;)Z

    move-result v5

    if-eqz v5, :cond_8

    goto :goto_2

    .line 435
    :cond_8
    invoke-interface {v4}, Ljava/util/Map$Entry;->getValue()Ljava/lang/Object;

    move-result-object v5

    check-cast v5, Landroid/view/View;

    invoke-virtual {v0, v5}, Landroid/view/ViewGroup;->removeView(Landroid/view/View;)V

    .line 436
    iget-object v5, p0, Lcom/google/android/inputmethod/pinyin/SimplifiedTraditionalToggleKeyView;->extraEntries:Ljava/util/Map;

    invoke-interface {v4}, Ljava/util/Map$Entry;->getKey()Ljava/lang/Object;

    move-result-object v4

    invoke-interface {v5, v4}, Ljava/util/Map;->remove(Ljava/lang/Object;)Ljava/lang/Object;

    .line 437
    invoke-interface {v1}, Ljava/util/Iterator;->remove()V

    .line 438
    goto :goto_2

    .line 440
    :cond_9
    invoke-interface {v3, v2}, Ljava/util/List;->contains(Ljava/lang/Object;)Z

    move-result v1

    invoke-direct {p0, v1}, Lcom/google/android/inputmethod/pinyin/SimplifiedTraditionalToggleKeyView;->applyNativeHeaderLabelState(Z)V

    .line 441
    iput-object v3, p0, Lcom/google/android/inputmethod/pinyin/SimplifiedTraditionalToggleKeyView;->visiblePinnedHighToLow:Ljava/util/List;

    .line 442
    iget-object v1, p0, Lcom/google/android/inputmethod/pinyin/SimplifiedTraditionalToggleKeyView;->geometryHidden:Ljava/util/List;

    invoke-interface {v1}, Ljava/util/List;->clear()V

    .line 443
    const/4 v1, 0x0

    iput-boolean v1, p0, Lcom/google/android/inputmethod/pinyin/SimplifiedTraditionalToggleKeyView;->geometryHiddenEdit:Z

    .line 444
    const-string v2, ""

    iput-object v2, p0, Lcom/google/android/inputmethod/pinyin/SimplifiedTraditionalToggleKeyView;->lastSignature:Ljava/lang/String;

    .line 445
    iput-boolean v1, p0, Lcom/google/android/inputmethod/pinyin/SimplifiedTraditionalToggleKeyView;->extrasBound:Z

    .line 446
    invoke-direct {p0, v0}, Lcom/google/android/inputmethod/pinyin/SimplifiedTraditionalToggleKeyView;->arrangeExtraViews(Landroid/view/ViewGroup;)V

    .line 447
    invoke-direct {p0, v0}, Lcom/google/android/inputmethod/pinyin/SimplifiedTraditionalToggleKeyView;->bindExtraListeners(Landroid/view/ViewGroup;)V

    .line 448
    invoke-direct {p0, v0}, Lcom/google/android/inputmethod/pinyin/SimplifiedTraditionalToggleKeyView;->findEditEntry(Landroid/view/ViewGroup;)Landroid/view/View;

    move-result-object v1

    invoke-direct {p0, v0, v1}, Lcom/google/android/inputmethod/pinyin/SimplifiedTraditionalToggleKeyView;->applyVisibility(Landroid/view/ViewGroup;Landroid/view/View;)V

    .line 449
    invoke-virtual {p0}, Lcom/google/android/inputmethod/pinyin/SimplifiedTraditionalToggleKeyView;->requestLayout()V

    .line 450
    return-void
.end method

.method private static removeToolbarLabel(Landroid/view/ViewGroup;I)V
    .locals 1

    .line 239
    sget-object v0, Lcom/google/android/inputmethod/pinyin/SimplifiedTraditionalToggleKeyView;->TOOLBAR_LABELS:Ljava/util/WeakHashMap;

    invoke-virtual {v0, p0}, Ljava/util/WeakHashMap;->remove(Ljava/lang/Object;)Ljava/lang/Object;

    .line 240
    sget-object v0, Lcom/google/android/inputmethod/pinyin/SimplifiedTraditionalToggleKeyView;->TOOLBAR_ICONS:Ljava/util/WeakHashMap;

    invoke-virtual {v0, p0}, Ljava/util/WeakHashMap;->remove(Ljava/lang/Object;)Ljava/lang/Object;

    .line 241
    if-nez p1, :cond_0

    return-void

    .line 242
    :cond_0
    invoke-virtual {p0, p1}, Landroid/view/ViewGroup;->findViewById(I)Landroid/view/View;

    move-result-object p1

    .line 243
    instance-of v0, p1, Landroid/widget/TextView;

    if-eqz v0, :cond_1

    invoke-virtual {p1}, Landroid/view/View;->getParent()Landroid/view/ViewParent;

    move-result-object v0

    if-ne v0, p0, :cond_1

    .line 244
    invoke-virtual {p0, p1}, Landroid/view/ViewGroup;->removeView(Landroid/view/View;)V

    .line 246
    :cond_1
    return-void
.end method

.method private resolveGeometry(Landroid/view/ViewGroup;Landroid/view/View;)Z
    .locals 11

    .line 732
    invoke-virtual {p1}, Landroid/view/ViewGroup;->getParent()Landroid/view/ViewParent;

    move-result-object v0

    instance-of v0, v0, Landroid/view/ViewGroup;

    const/4 v1, 0x0

    if-eqz v0, :cond_0

    .line 733
    invoke-virtual {p1}, Landroid/view/ViewGroup;->getParent()Landroid/view/ViewParent;

    move-result-object v0

    check-cast v0, Landroid/view/ViewGroup;

    goto :goto_0

    :cond_0
    move-object v0, v1

    .line 734
    :goto_0
    const/4 v2, 0x1

    if-nez v0, :cond_1

    return v2

    .line 735
    :cond_1
    invoke-direct {p0, p1}, Lcom/google/android/inputmethod/pinyin/SimplifiedTraditionalToggleKeyView;->findVoiceSlot(Landroid/view/ViewGroup;)Landroid/view/View;

    move-result-object p1

    .line 736
    const/4 v3, 0x0

    if-eqz p1, :cond_11

    invoke-virtual {p1}, Landroid/view/View;->getVisibility()I

    move-result p1

    if-eqz p1, :cond_2

    goto/16 :goto_5

    .line 750
    :cond_2
    nop

    .line 751
    iget-object p1, p0, Lcom/google/android/inputmethod/pinyin/SimplifiedTraditionalToggleKeyView;->leftSlotIds:[I

    array-length v4, p1

    const/4 v5, 0x0

    const/4 v6, 0x0

    :goto_1
    if-ge v5, v4, :cond_5

    aget v7, p1, v5

    .line 752
    if-nez v7, :cond_3

    move-object v7, v1

    goto :goto_2

    :cond_3
    invoke-virtual {v0, v7}, Landroid/view/ViewGroup;->findViewById(I)Landroid/view/View;

    move-result-object v7

    .line 753
    :goto_2
    if-eqz v7, :cond_4

    invoke-virtual {v7}, Landroid/view/View;->getVisibility()I

    move-result v8

    if-nez v8, :cond_4

    .line 754
    invoke-static {v0, v7}, Lcom/google/android/inputmethod/pinyin/SimplifiedTraditionalToggleKeyView;->descendantRect(Landroid/view/ViewGroup;Landroid/view/View;)Landroid/graphics/Rect;

    move-result-object v7

    iget v7, v7, Landroid/graphics/Rect;->right:I

    invoke-static {v6, v7}, Ljava/lang/Math;->max(II)I

    move-result v6

    .line 751
    :cond_4
    add-int/lit8 v5, v5, 0x1

    goto :goto_1

    .line 758
    :cond_5
    nop

    .line 759
    nop

    .line 760
    nop

    .line 761
    nop

    .line 762
    new-instance p1, Ljava/util/ArrayList;

    iget-object v4, p0, Lcom/google/android/inputmethod/pinyin/SimplifiedTraditionalToggleKeyView;->visiblePinnedHighToLow:Ljava/util/List;

    invoke-direct {p1, v4}, Ljava/util/ArrayList;-><init>(Ljava/util/Collection;)V

    .line 763
    invoke-static {p1}, Ljava/util/Collections;->reverse(Ljava/util/List;)V

    .line 764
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

    .line 765
    invoke-direct {p0, v8}, Lcom/google/android/inputmethod/pinyin/SimplifiedTraditionalToggleKeyView;->viewFor(Ljava/lang/String;)Landroid/view/View;

    move-result-object v9

    .line 766
    if-eqz v9, :cond_6

    invoke-virtual {v9}, Landroid/view/View;->getVisibility()I

    move-result v10

    if-eqz v10, :cond_7

    goto :goto_3

    .line 767
    :cond_7
    add-int/lit8 v7, v7, 0x1

    .line 768
    if-nez v1, :cond_8

    move-object v1, v8

    .line 769
    :cond_8
    invoke-static {v0, v9}, Lcom/google/android/inputmethod/pinyin/SimplifiedTraditionalToggleKeyView;->descendantRect(Landroid/view/ViewGroup;Landroid/view/View;)Landroid/graphics/Rect;

    move-result-object v8

    iget v8, v8, Landroid/graphics/Rect;->left:I

    .line 770
    if-ge v8, v5, :cond_9

    .line 771
    nop

    .line 772
    move v5, v8

    move-object v4, v9

    .line 774
    :cond_9
    goto :goto_3

    .line 775
    :cond_a
    if-eqz p2, :cond_b

    invoke-virtual {p2}, Landroid/view/View;->getVisibility()I

    move-result p1

    if-nez p1, :cond_b

    .line 776
    invoke-static {v0, p2}, Lcom/google/android/inputmethod/pinyin/SimplifiedTraditionalToggleKeyView;->descendantRect(Landroid/view/ViewGroup;Landroid/view/View;)Landroid/graphics/Rect;

    move-result-object p1

    iget p1, p1, Landroid/graphics/Rect;->left:I

    .line 777
    if-ge p1, v5, :cond_b

    .line 778
    nop

    .line 779
    move v5, p1

    move-object v4, p2

    .line 782
    :cond_b
    if-eqz v4, :cond_10

    if-lt v5, v6, :cond_c

    goto :goto_4

    .line 784
    :cond_c
    const/4 p1, 0x2

    if-lt v7, p1, :cond_d

    if-eqz v1, :cond_d

    .line 785
    iget-object p1, p0, Lcom/google/android/inputmethod/pinyin/SimplifiedTraditionalToggleKeyView;->geometryHidden:Ljava/util/List;

    invoke-interface {p1, v1}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    .line 786
    return v3

    .line 788
    :cond_d
    if-eqz p2, :cond_e

    invoke-virtual {p2}, Landroid/view/View;->getVisibility()I

    move-result p1

    if-nez p1, :cond_e

    .line 789
    iput-boolean v2, p0, Lcom/google/android/inputmethod/pinyin/SimplifiedTraditionalToggleKeyView;->geometryHiddenEdit:Z

    .line 790
    iget-object p1, p0, Lcom/google/android/inputmethod/pinyin/SimplifiedTraditionalToggleKeyView;->geometryHidden:Ljava/util/List;

    invoke-interface {p1}, Ljava/util/List;->clear()V

    .line 791
    return v3

    .line 793
    :cond_e
    if-eqz v1, :cond_f

    .line 794
    iget-object p1, p0, Lcom/google/android/inputmethod/pinyin/SimplifiedTraditionalToggleKeyView;->geometryHidden:Ljava/util/List;

    invoke-interface {p1, v1}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    .line 795
    return v3

    .line 797
    :cond_f
    return v2

    .line 782
    :cond_10
    :goto_4
    return v2

    .line 737
    :cond_11
    :goto_5
    nop

    .line 738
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

    .line 739
    iget-object v1, p0, Lcom/google/android/inputmethod/pinyin/SimplifiedTraditionalToggleKeyView;->geometryHidden:Ljava/util/List;

    invoke-interface {v1, v0}, Ljava/util/List;->contains(Ljava/lang/Object;)Z

    move-result v1

    if-eqz v1, :cond_12

    goto :goto_6

    .line 740
    :cond_12
    iget-object v1, p0, Lcom/google/android/inputmethod/pinyin/SimplifiedTraditionalToggleKeyView;->geometryHidden:Ljava/util/List;

    invoke-interface {v1, v0}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    .line 741
    nop

    .line 742
    const/4 v3, 0x1

    goto :goto_6

    .line 743
    :cond_13
    if-eqz p2, :cond_14

    invoke-virtual {p2}, Landroid/view/View;->getVisibility()I

    move-result p1

    if-nez p1, :cond_14

    iget-boolean p1, p0, Lcom/google/android/inputmethod/pinyin/SimplifiedTraditionalToggleKeyView;->geometryHiddenEdit:Z

    if-nez p1, :cond_14

    .line 744
    iput-boolean v2, p0, Lcom/google/android/inputmethod/pinyin/SimplifiedTraditionalToggleKeyView;->geometryHiddenEdit:Z

    .line 745
    const/4 v3, 0x1

    .line 747
    :cond_14
    xor-int/lit8 p1, v3, 0x1

    return p1
.end method

.method private scheduleRefresh()V
    .locals 1

    .line 380
    iget-boolean v0, p0, Lcom/google/android/inputmethod/pinyin/SimplifiedTraditionalToggleKeyView;->refreshPosted:Z

    if-eqz v0, :cond_0

    return-void

    .line 381
    :cond_0
    const/4 v0, 0x1

    iput-boolean v0, p0, Lcom/google/android/inputmethod/pinyin/SimplifiedTraditionalToggleKeyView;->refreshPosted:Z

    .line 382
    invoke-virtual {p0, p0}, Lcom/google/android/inputmethod/pinyin/SimplifiedTraditionalToggleKeyView;->post(Ljava/lang/Runnable;)Z

    .line 383
    return-void
.end method

.method private static stripAccessPointBackground(Landroid/view/View;)V
    .locals 4

    .line 693
    instance-of v0, p0, Landroid/view/ViewGroup;

    if-nez v0, :cond_0

    return-void

    .line 694
    :cond_0
    check-cast p0, Landroid/view/ViewGroup;

    .line 695
    invoke-virtual {p0}, Landroid/view/ViewGroup;->getChildCount()I

    move-result v0

    add-int/lit8 v0, v0, -0x1

    :goto_0
    if-ltz v0, :cond_2

    .line 696
    invoke-virtual {p0, v0}, Landroid/view/ViewGroup;->getChildAt(I)Landroid/view/View;

    move-result-object v1

    .line 697
    const-string v2, ".icon.access-point-item"

    invoke-virtual {v1}, Landroid/view/View;->getTag()Ljava/lang/Object;

    move-result-object v3

    invoke-virtual {v2, v3}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v2

    if-eqz v2, :cond_1

    .line 698
    invoke-virtual {p0, v0}, Landroid/view/ViewGroup;->removeViewAt(I)V

    goto :goto_1

    .line 700
    :cond_1
    invoke-static {v1}, Lcom/google/android/inputmethod/pinyin/SimplifiedTraditionalToggleKeyView;->stripAccessPointBackground(Landroid/view/View;)V

    .line 695
    :goto_1
    add-int/lit8 v0, v0, -0x1

    goto :goto_0

    .line 703
    :cond_2
    return-void
.end method

.method private syncPinnedHeaderStyles(Landroid/view/ViewGroup;)V
    .locals 6

    .line 613
    iget-object v0, p0, Lcom/google/android/inputmethod/pinyin/SimplifiedTraditionalToggleKeyView;->extraViews:Ljava/util/Map;

    invoke-interface {v0}, Ljava/util/Map;->isEmpty()Z

    move-result v0

    if-eqz v0, :cond_0

    return-void

    .line 614
    :cond_0
    invoke-direct {p0, p1}, Lcom/google/android/inputmethod/pinyin/SimplifiedTraditionalToggleKeyView;->findVoiceSlot(Landroid/view/ViewGroup;)Landroid/view/View;

    move-result-object p1

    .line 615
    if-eqz p1, :cond_1

    goto :goto_0

    :cond_1
    move-object p1, p0

    .line 616
    :goto_0
    invoke-virtual {p1}, Landroid/view/View;->getTag()Ljava/lang/Object;

    move-result-object v0

    .line 617
    invoke-virtual {p1}, Landroid/view/View;->getBackground()Landroid/graphics/drawable/Drawable;

    move-result-object v1

    .line 618
    iget-object v2, p0, Lcom/google/android/inputmethod/pinyin/SimplifiedTraditionalToggleKeyView;->syncedHeaderBackground:Landroid/graphics/drawable/Drawable;

    if-eq v1, v2, :cond_2

    const/4 v2, 0x1

    goto :goto_1

    :cond_2
    const/4 v2, 0x0

    .line 619
    :goto_1
    if-eqz v2, :cond_3

    iput-object v1, p0, Lcom/google/android/inputmethod/pinyin/SimplifiedTraditionalToggleKeyView;->syncedHeaderBackground:Landroid/graphics/drawable/Drawable;

    .line 620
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

    .line 621
    invoke-virtual {v4}, Landroid/view/View;->getTag()Ljava/lang/Object;

    move-result-object v5

    .line 622
    if-nez v0, :cond_4

    if-eqz v5, :cond_5

    goto :goto_3

    :cond_4
    invoke-virtual {v0, v5}, Ljava/lang/Object;->equals(Ljava/lang/Object;)Z

    move-result v5

    if-nez v5, :cond_5

    .line 623
    :goto_3
    invoke-virtual {v4, v0}, Landroid/view/View;->setTag(Ljava/lang/Object;)V

    .line 625
    :cond_5
    if-eqz v2, :cond_6

    invoke-direct {p0, v4, v1}, Lcom/google/android/inputmethod/pinyin/SimplifiedTraditionalToggleKeyView;->applyHeaderBackground(Landroid/view/View;Landroid/graphics/drawable/Drawable;)V

    .line 626
    :cond_6
    invoke-direct {p0, v4, p1}, Lcom/google/android/inputmethod/pinyin/SimplifiedTraditionalToggleKeyView;->applyNativeHeaderIconAlpha(Landroid/view/View;Landroid/view/View;)V

    .line 627
    goto :goto_2

    .line 628
    :cond_7
    return-void
.end method

.method private static syncToolbarLabels()V
    .locals 4

    .line 257
    sget-object v0, Lcom/google/android/inputmethod/pinyin/SimplifiedTraditionalToggleKeyView;->TOOLBAR_LABELS:Ljava/util/WeakHashMap;

    invoke-virtual {v0}, Ljava/util/WeakHashMap;->isEmpty()Z

    move-result v0

    if-eqz v0, :cond_0

    return-void

    .line 258
    :cond_0
    sget-object v0, Lcom/google/android/inputmethod/pinyin/SimplifiedTraditionalToggleKeyView;->TOOLBAR_LABELS:Ljava/util/WeakHashMap;

    .line 259
    invoke-virtual {v0}, Ljava/util/WeakHashMap;->entrySet()Ljava/util/Set;

    move-result-object v0

    invoke-interface {v0}, Ljava/util/Set;->iterator()Ljava/util/Iterator;

    move-result-object v0

    .line 260
    :cond_1
    :goto_0
    invoke-interface {v0}, Ljava/util/Iterator;->hasNext()Z

    move-result v1

    if-eqz v1, :cond_5

    .line 261
    invoke-interface {v0}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Ljava/util/Map$Entry;

    .line 262
    invoke-interface {v1}, Ljava/util/Map$Entry;->getKey()Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Landroid/view/ViewGroup;

    .line 263
    invoke-interface {v1}, Ljava/util/Map$Entry;->getValue()Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Ljava/lang/ref/WeakReference;

    invoke-virtual {v1}, Ljava/lang/ref/WeakReference;->get()Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Landroid/widget/TextView;

    .line 264
    if-eqz v2, :cond_4

    if-eqz v1, :cond_4

    invoke-virtual {v1}, Landroid/widget/TextView;->getParent()Landroid/view/ViewParent;

    move-result-object v3

    if-eq v3, v2, :cond_2

    goto :goto_2

    .line 269
    :cond_2
    sget-object v3, Lcom/google/android/inputmethod/pinyin/SimplifiedTraditionalToggleKeyView;->TOOLBAR_ICONS:Ljava/util/WeakHashMap;

    invoke-virtual {v3, v2}, Ljava/util/WeakHashMap;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v3

    check-cast v3, Ljava/lang/ref/WeakReference;

    .line 270
    if-nez v3, :cond_3

    const/4 v3, 0x0

    goto :goto_1

    :cond_3
    invoke-virtual {v3}, Ljava/lang/ref/WeakReference;->get()Ljava/lang/Object;

    move-result-object v3

    check-cast v3, Landroid/view/View;

    :goto_1
    invoke-static {v2, v1, v3}, Lcom/google/android/inputmethod/pinyin/SimplifiedTraditionalToggleKeyView;->updateToolbarLabel(Landroid/view/ViewGroup;Landroid/widget/TextView;Landroid/view/View;)V

    .line 271
    goto :goto_0

    .line 265
    :cond_4
    :goto_2
    invoke-interface {v0}, Ljava/util/Iterator;->remove()V

    .line 266
    if-eqz v2, :cond_1

    sget-object v1, Lcom/google/android/inputmethod/pinyin/SimplifiedTraditionalToggleKeyView;->TOOLBAR_ICONS:Ljava/util/WeakHashMap;

    invoke-virtual {v1, v2}, Ljava/util/WeakHashMap;->remove(Ljava/lang/Object;)Ljava/lang/Object;

    goto :goto_0

    .line 272
    :cond_5
    return-void
.end method

.method public static toggleFromAccessPoint()Z
    .locals 5

    .line 316
    new-instance v0, Ljava/util/ArrayList;

    invoke-direct {v0}, Ljava/util/ArrayList;-><init>()V

    .line 318
    sget-object v1, Lcom/google/android/inputmethod/pinyin/SimplifiedTraditionalToggleKeyView;->ACTIVE:Ljava/util/List;

    monitor-enter v1

    .line 319
    :try_start_0
    sget-object v2, Lcom/google/android/inputmethod/pinyin/SimplifiedTraditionalToggleKeyView;->ACTIVE:Ljava/util/List;

    .line 320
    invoke-interface {v2}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object v2

    .line 321
    :goto_0
    invoke-interface {v2}, Ljava/util/Iterator;->hasNext()Z

    move-result v3

    if-eqz v3, :cond_1

    .line 322
    invoke-interface {v2}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v3

    check-cast v3, Ljava/lang/ref/WeakReference;

    invoke-virtual {v3}, Ljava/lang/ref/WeakReference;->get()Ljava/lang/Object;

    move-result-object v3

    check-cast v3, Lcom/google/android/inputmethod/pinyin/SimplifiedTraditionalToggleKeyView;

    .line 323
    if-nez v3, :cond_0

    invoke-interface {v2}, Ljava/util/Iterator;->remove()V

    goto :goto_1

    .line 324
    :cond_0
    invoke-interface {v0, v3}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    .line 325
    :goto_1
    goto :goto_0

    .line 326
    :cond_1
    monitor-exit v1
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    .line 327
    invoke-interface {v0}, Ljava/util/List;->size()I

    move-result v1

    const/4 v2, 0x1

    sub-int/2addr v1, v2

    :goto_2
    if-ltz v1, :cond_4

    .line 328
    invoke-interface {v0, v1}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object v3

    check-cast v3, Lcom/google/android/inputmethod/pinyin/SimplifiedTraditionalToggleKeyView;

    .line 329
    invoke-virtual {v3}, Lcom/google/android/inputmethod/pinyin/SimplifiedTraditionalToggleKeyView;->isAttachedToWindow()Z

    move-result v4

    if-eqz v4, :cond_3

    invoke-direct {v3}, Lcom/google/android/inputmethod/pinyin/SimplifiedTraditionalToggleKeyView;->ownsLegacyToggleSlot()Z

    move-result v4

    if-nez v4, :cond_2

    goto :goto_3

    .line 330
    :cond_2
    invoke-virtual {v3}, Lcom/google/android/inputmethod/pinyin/SimplifiedTraditionalToggleKeyView;->performClick()Z

    move-result v3

    if-eqz v3, :cond_3

    return v2

    .line 327
    :cond_3
    :goto_3
    add-int/lit8 v1, v1, -0x1

    goto :goto_2

    .line 332
    :cond_4
    const/4 v0, 0x0

    return v0

    .line 326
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

    .line 291
    sget-object v0, Lcom/google/android/inputmethod/pinyin/SimplifiedTraditionalToggleKeyView;->ACTIVE:Ljava/util/List;

    monitor-enter v0

    .line 292
    :try_start_0
    sget-object v1, Lcom/google/android/inputmethod/pinyin/SimplifiedTraditionalToggleKeyView;->ACTIVE:Ljava/util/List;

    invoke-interface {v1}, Ljava/util/List;->size()I

    move-result v1

    const/4 v2, 0x1

    sub-int/2addr v1, v2

    :goto_0
    if-ltz v1, :cond_1

    .line 293
    sget-object v3, Lcom/google/android/inputmethod/pinyin/SimplifiedTraditionalToggleKeyView;->ACTIVE:Ljava/util/List;

    invoke-interface {v3, v1}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object v3

    check-cast v3, Ljava/lang/ref/WeakReference;

    invoke-virtual {v3}, Ljava/lang/ref/WeakReference;->get()Ljava/lang/Object;

    move-result-object v3

    check-cast v3, Lcom/google/android/inputmethod/pinyin/SimplifiedTraditionalToggleKeyView;

    .line 294
    if-eqz v3, :cond_0

    invoke-virtual {v3}, Lcom/google/android/inputmethod/pinyin/SimplifiedTraditionalToggleKeyView;->isAttachedToWindow()Z

    move-result v4

    if-eqz v4, :cond_0

    invoke-direct {v3}, Lcom/google/android/inputmethod/pinyin/SimplifiedTraditionalToggleKeyView;->ownsLegacyToggleSlot()Z

    move-result v4

    if-eqz v4, :cond_0

    iget v4, v3, Lcom/google/android/inputmethod/pinyin/SimplifiedTraditionalToggleKeyView;->nativeHeaderLabelAlpha:I

    if-lez v4, :cond_0

    .line 296
    iget p0, v3, Lcom/google/android/inputmethod/pinyin/SimplifiedTraditionalToggleKeyView;->nativeHeaderLabelAlpha:I

    monitor-exit v0

    return p0

    .line 292
    :cond_0
    add-int/lit8 v1, v1, -0x1

    goto :goto_0

    .line 299
    :cond_1
    monitor-exit v0
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    .line 300
    invoke-virtual {p0}, Landroid/content/Context;->getResources()Landroid/content/res/Resources;

    move-result-object v0

    const-string v1, "IconAlpha"

    const-string v3, "attr"

    .line 301
    invoke-virtual {p0}, Landroid/content/Context;->getPackageName()Ljava/lang/String;

    move-result-object v4

    .line 300
    invoke-virtual {v0, v1, v3, v4}, Landroid/content/res/Resources;->getIdentifier(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)I

    move-result v0

    .line 302
    if-eqz v0, :cond_3

    .line 303
    new-instance v1, Landroid/util/TypedValue;

    invoke-direct {v1}, Landroid/util/TypedValue;-><init>()V

    .line 304
    invoke-virtual {p0}, Landroid/content/Context;->getTheme()Landroid/content/res/Resources$Theme;

    move-result-object p0

    invoke-virtual {p0, v0, v1, v2}, Landroid/content/res/Resources$Theme;->resolveAttribute(ILandroid/util/TypedValue;Z)Z

    move-result p0

    if-eqz p0, :cond_3

    .line 305
    iget p0, v1, Landroid/util/TypedValue;->type:I

    const/16 v0, 0x10

    if-ne p0, v0, :cond_2

    iget p0, v1, Landroid/util/TypedValue;->data:I

    return p0

    .line 306
    :cond_2
    iget p0, v1, Landroid/util/TypedValue;->type:I

    const/4 v0, 0x4

    if-ne p0, v0, :cond_3

    .line 307
    invoke-virtual {v1}, Landroid/util/TypedValue;->getFloat()F

    move-result p0

    const/high16 v0, 0x437f0000    # 255.0f

    mul-float p0, p0, v0

    invoke-static {p0}, Ljava/lang/Math;->round(F)I

    move-result p0

    return p0

    .line 311
    :cond_3
    const/16 p0, 0x99

    return p0

    .line 299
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

    .line 249
    if-eqz p2, :cond_0

    invoke-virtual {p2}, Landroid/view/View;->getVisibility()I

    move-result v0

    const/4 v1, 0x4

    if-eq v0, v1, :cond_0

    .line 250
    invoke-virtual {p2, v1}, Landroid/view/View;->setVisibility(I)V

    .line 252
    :cond_0
    invoke-virtual {p0}, Landroid/view/ViewGroup;->getContext()Landroid/content/Context;

    move-result-object p0

    invoke-static {p0}, Lcom/google/android/inputmethod/pinyin/SimplifiedTraditionalToggleKeyView;->currentToolbarLabelText(Landroid/content/Context;)Ljava/lang/String;

    move-result-object p0

    .line 253
    if-eqz p0, :cond_1

    invoke-virtual {p1}, Landroid/widget/TextView;->getText()Ljava/lang/CharSequence;

    move-result-object p2

    invoke-virtual {p0, p2}, Ljava/lang/String;->contentEquals(Ljava/lang/CharSequence;)Z

    move-result p2

    if-nez p2, :cond_1

    invoke-virtual {p1, p0}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    .line 254
    :cond_1
    return-void
.end method

.method private viewFor(Ljava/lang/String;)Landroid/view/View;
    .locals 1

    .line 591
    const-string v0, "access_point_simplified_traditional"

    invoke-virtual {v0, p1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_0

    return-object p0

    .line 592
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

    .line 337
    invoke-super {p0}, Lcom/google/android/apps/inputmethod/libs/framework/keyboard/SoftKeyView;->onAttachedToWindow()V

    .line 338
    invoke-direct {p0}, Lcom/google/android/inputmethod/pinyin/SimplifiedTraditionalToggleKeyView;->ensureHeaderIds()V

    .line 339
    sget-object v0, Lcom/google/android/inputmethod/pinyin/SimplifiedTraditionalToggleKeyView;->ACTIVE:Ljava/util/List;

    monitor-enter v0

    .line 340
    :try_start_0
    sget-object v1, Lcom/google/android/inputmethod/pinyin/SimplifiedTraditionalToggleKeyView;->ACTIVE:Ljava/util/List;

    new-instance v2, Ljava/lang/ref/WeakReference;

    invoke-direct {v2, p0}, Ljava/lang/ref/WeakReference;-><init>(Ljava/lang/Object;)V

    invoke-interface {v1, v2}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    .line 341
    monitor-exit v0
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_1

    .line 342
    invoke-virtual {p0}, Lcom/google/android/inputmethod/pinyin/SimplifiedTraditionalToggleKeyView;->getViewTreeObserver()Landroid/view/ViewTreeObserver;

    move-result-object v0

    invoke-virtual {v0, p0}, Landroid/view/ViewTreeObserver;->addOnPreDrawListener(Landroid/view/ViewTreeObserver$OnPreDrawListener;)V

    .line 343
    const/4 v0, 0x1

    iput-boolean v0, p0, Lcom/google/android/inputmethod/pinyin/SimplifiedTraditionalToggleKeyView;->attaching:Z

    .line 345
    const/4 v0, 0x0

    :try_start_1
    invoke-direct {p0}, Lcom/google/android/inputmethod/pinyin/SimplifiedTraditionalToggleKeyView;->ensurePreferencesBound()V

    .line 346
    iget-object v1, p0, Lcom/google/android/inputmethod/pinyin/SimplifiedTraditionalToggleKeyView;->preferences:Landroid/content/SharedPreferences;

    if-nez v1, :cond_0

    invoke-direct {p0}, Lcom/google/android/inputmethod/pinyin/SimplifiedTraditionalToggleKeyView;->refreshPinnedState()V
    :try_end_1
    .catchall {:try_start_1 .. :try_end_1} :catchall_0

    .line 348
    :cond_0
    iput-boolean v0, p0, Lcom/google/android/inputmethod/pinyin/SimplifiedTraditionalToggleKeyView;->attaching:Z

    .line 349
    nop

    .line 350
    invoke-direct {p0}, Lcom/google/android/inputmethod/pinyin/SimplifiedTraditionalToggleKeyView;->scheduleRefresh()V

    .line 351
    return-void

    .line 348
    :catchall_0
    move-exception v1

    iput-boolean v0, p0, Lcom/google/android/inputmethod/pinyin/SimplifiedTraditionalToggleKeyView;->attaching:Z

    .line 349
    throw v1

    .line 341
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

    .line 355
    invoke-virtual {p0, p0}, Lcom/google/android/inputmethod/pinyin/SimplifiedTraditionalToggleKeyView;->removeCallbacks(Ljava/lang/Runnable;)Z

    .line 356
    const/4 v0, 0x0

    iput-boolean v0, p0, Lcom/google/android/inputmethod/pinyin/SimplifiedTraditionalToggleKeyView;->refreshPosted:Z

    .line 357
    iput-boolean v0, p0, Lcom/google/android/inputmethod/pinyin/SimplifiedTraditionalToggleKeyView;->attaching:Z

    .line 358
    invoke-virtual {p0}, Lcom/google/android/inputmethod/pinyin/SimplifiedTraditionalToggleKeyView;->getViewTreeObserver()Landroid/view/ViewTreeObserver;

    move-result-object v1

    .line 359
    invoke-virtual {v1}, Landroid/view/ViewTreeObserver;->isAlive()Z

    move-result v2

    if-eqz v2, :cond_0

    invoke-virtual {v1, p0}, Landroid/view/ViewTreeObserver;->removeOnPreDrawListener(Landroid/view/ViewTreeObserver$OnPreDrawListener;)V

    .line 360
    :cond_0
    iget-object v1, p0, Lcom/google/android/inputmethod/pinyin/SimplifiedTraditionalToggleKeyView;->preferences:Landroid/content/SharedPreferences;

    if-eqz v1, :cond_1

    .line 361
    iget-object v1, p0, Lcom/google/android/inputmethod/pinyin/SimplifiedTraditionalToggleKeyView;->preferences:Landroid/content/SharedPreferences;

    invoke-interface {v1, p0}, Landroid/content/SharedPreferences;->unregisterOnSharedPreferenceChangeListener(Landroid/content/SharedPreferences$OnSharedPreferenceChangeListener;)V

    .line 362
    const/4 v1, 0x0

    iput-object v1, p0, Lcom/google/android/inputmethod/pinyin/SimplifiedTraditionalToggleKeyView;->preferences:Landroid/content/SharedPreferences;

    .line 364
    :cond_1
    sget-object v1, Lcom/google/android/inputmethod/pinyin/SimplifiedTraditionalToggleKeyView;->ACTIVE:Ljava/util/List;

    monitor-enter v1

    .line 365
    :try_start_0
    sget-object v2, Lcom/google/android/inputmethod/pinyin/SimplifiedTraditionalToggleKeyView;->ACTIVE:Ljava/util/List;

    .line 366
    invoke-interface {v2}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object v2

    .line 367
    :goto_0
    invoke-interface {v2}, Ljava/util/Iterator;->hasNext()Z

    move-result v3

    if-eqz v3, :cond_4

    .line 368
    invoke-interface {v2}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v3

    check-cast v3, Ljava/lang/ref/WeakReference;

    invoke-virtual {v3}, Ljava/lang/ref/WeakReference;->get()Ljava/lang/Object;

    move-result-object v3

    check-cast v3, Lcom/google/android/inputmethod/pinyin/SimplifiedTraditionalToggleKeyView;

    .line 369
    if-eqz v3, :cond_2

    if-ne v3, p0, :cond_3

    :cond_2
    invoke-interface {v2}, Ljava/util/Iterator;->remove()V

    .line 370
    :cond_3
    goto :goto_0

    .line 371
    :cond_4
    monitor-exit v1
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    .line 372
    iput-boolean v0, p0, Lcom/google/android/inputmethod/pinyin/SimplifiedTraditionalToggleKeyView;->extrasBound:Z

    .line 373
    iget-object v1, p0, Lcom/google/android/inputmethod/pinyin/SimplifiedTraditionalToggleKeyView;->geometryHidden:Ljava/util/List;

    invoke-interface {v1}, Ljava/util/List;->clear()V

    .line 374
    iput-boolean v0, p0, Lcom/google/android/inputmethod/pinyin/SimplifiedTraditionalToggleKeyView;->geometryHiddenEdit:Z

    .line 375
    const-string v0, ""

    iput-object v0, p0, Lcom/google/android/inputmethod/pinyin/SimplifiedTraditionalToggleKeyView;->lastSignature:Ljava/lang/String;

    .line 376
    invoke-super {p0}, Lcom/google/android/apps/inputmethod/libs/framework/keyboard/SoftKeyView;->onDetachedFromWindow()V

    .line 377
    return-void

    .line 371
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

    .line 707
    invoke-static {}, Lcom/google/android/inputmethod/pinyin/SimplifiedTraditionalToggleKeyView;->syncToolbarLabels()V

    .line 708
    invoke-direct {p0}, Lcom/google/android/inputmethod/pinyin/SimplifiedTraditionalToggleKeyView;->ensurePreferencesBound()V

    .line 709
    invoke-direct {p0}, Lcom/google/android/inputmethod/pinyin/SimplifiedTraditionalToggleKeyView;->parentSlots()Landroid/view/ViewGroup;

    move-result-object v0

    .line 710
    const/4 v1, 0x1

    if-nez v0, :cond_0

    return v1

    .line 711
    :cond_0
    invoke-direct {p0, v0}, Lcom/google/android/inputmethod/pinyin/SimplifiedTraditionalToggleKeyView;->syncPinnedHeaderStyles(Landroid/view/ViewGroup;)V

    .line 712
    invoke-direct {p0, v0}, Lcom/google/android/inputmethod/pinyin/SimplifiedTraditionalToggleKeyView;->findEditEntry(Landroid/view/ViewGroup;)Landroid/view/View;

    move-result-object v2

    .line 713
    iget-boolean v3, p0, Lcom/google/android/inputmethod/pinyin/SimplifiedTraditionalToggleKeyView;->extrasBound:Z

    if-nez v3, :cond_1

    invoke-direct {p0, v0}, Lcom/google/android/inputmethod/pinyin/SimplifiedTraditionalToggleKeyView;->bindExtraListeners(Landroid/view/ViewGroup;)V

    .line 715
    :cond_1
    invoke-direct {p0, v0, v2}, Lcom/google/android/inputmethod/pinyin/SimplifiedTraditionalToggleKeyView;->buildSignature(Landroid/view/ViewGroup;Landroid/view/View;)Ljava/lang/String;

    move-result-object v3

    .line 716
    iget-object v4, p0, Lcom/google/android/inputmethod/pinyin/SimplifiedTraditionalToggleKeyView;->lastSignature:Ljava/lang/String;

    invoke-virtual {v3, v4}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v4

    const/4 v5, 0x0

    if-nez v4, :cond_2

    .line 717
    iput-object v3, p0, Lcom/google/android/inputmethod/pinyin/SimplifiedTraditionalToggleKeyView;->lastSignature:Ljava/lang/String;

    .line 718
    iget-object v1, p0, Lcom/google/android/inputmethod/pinyin/SimplifiedTraditionalToggleKeyView;->geometryHidden:Ljava/util/List;

    invoke-interface {v1}, Ljava/util/List;->clear()V

    .line 719
    iput-boolean v5, p0, Lcom/google/android/inputmethod/pinyin/SimplifiedTraditionalToggleKeyView;->geometryHiddenEdit:Z

    .line 720
    invoke-direct {p0, v0, v2}, Lcom/google/android/inputmethod/pinyin/SimplifiedTraditionalToggleKeyView;->applyVisibility(Landroid/view/ViewGroup;Landroid/view/View;)V

    .line 721
    invoke-virtual {p0}, Lcom/google/android/inputmethod/pinyin/SimplifiedTraditionalToggleKeyView;->requestLayout()V

    .line 722
    return v5

    .line 724
    :cond_2
    invoke-direct {p0, v0}, Lcom/google/android/inputmethod/pinyin/SimplifiedTraditionalToggleKeyView;->isOverlayVisible(Landroid/view/ViewGroup;)Z

    move-result v3

    if-nez v3, :cond_3

    return v1

    .line 725
    :cond_3
    invoke-direct {p0, v0, v2}, Lcom/google/android/inputmethod/pinyin/SimplifiedTraditionalToggleKeyView;->resolveGeometry(Landroid/view/ViewGroup;Landroid/view/View;)Z

    move-result v3

    if-eqz v3, :cond_4

    return v1

    .line 726
    :cond_4
    invoke-direct {p0, v0, v2}, Lcom/google/android/inputmethod/pinyin/SimplifiedTraditionalToggleKeyView;->applyVisibility(Landroid/view/ViewGroup;Landroid/view/View;)V

    .line 727
    invoke-virtual {p0}, Lcom/google/android/inputmethod/pinyin/SimplifiedTraditionalToggleKeyView;->requestLayout()V

    .line 728
    return v5
.end method

.method public onSharedPreferenceChanged(Landroid/content/SharedPreferences;Ljava/lang/String;)V
    .locals 0

    .line 399
    const-string p1, "shortcuts"

    invoke-virtual {p1, p2}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result p1

    if-nez p1, :cond_0

    const-string p1, "pinned"

    invoke-virtual {p1, p2}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result p1

    if-nez p1, :cond_0

    return-void

    .line 400
    :cond_0
    invoke-direct {p0}, Lcom/google/android/inputmethod/pinyin/SimplifiedTraditionalToggleKeyView;->scheduleRefresh()V

    .line 401
    return-void
.end method

.method public run()V
    .locals 1

    .line 405
    const/4 v0, 0x0

    iput-boolean v0, p0, Lcom/google/android/inputmethod/pinyin/SimplifiedTraditionalToggleKeyView;->refreshPosted:Z

    .line 406
    invoke-virtual {p0}, Lcom/google/android/inputmethod/pinyin/SimplifiedTraditionalToggleKeyView;->isAttachedToWindow()Z

    move-result v0

    if-nez v0, :cond_0

    return-void

    .line 407
    :cond_0
    invoke-virtual {p0}, Lcom/google/android/inputmethod/pinyin/SimplifiedTraditionalToggleKeyView;->getContext()Landroid/content/Context;

    move-result-object v0

    invoke-static {v0}, Lcom/google/android/inputmethod/pinyin/AccessPointsOrder;->refreshHeaderPins(Landroid/content/Context;)V

    .line 408
    return-void
.end method

.method public setVisibility(I)V
    .locals 1

    .line 560
    iget-boolean v0, p0, Lcom/google/android/inputmethod/pinyin/SimplifiedTraditionalToggleKeyView;->selfSuppressed:Z

    if-eqz v0, :cond_0

    const/16 v0, 0x8

    if-eq p1, v0, :cond_0

    const/16 p1, 0x8

    .line 561
    :cond_0
    invoke-super {p0, p1}, Lcom/google/android/apps/inputmethod/libs/framework/keyboard/SoftKeyView;->setVisibility(I)V

    .line 562
    return-void
.end method
