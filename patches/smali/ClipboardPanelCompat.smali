.class public final Lcom/google/android/inputmethod/pinyin/ClipboardPanelCompat;
.super Ljava/lang/Object;
.source "ClipboardPanelCompat.java"


# static fields
.field private static final TAG:Ljava/lang/String; = "ClipboardPanel"

.field private static emptyView:Landroid/widget/TextView;

.field private static host:Landroid/view/View;

.field private static listContainer:Landroid/widget/LinearLayout;

.field private static listScroll:Landroid/widget/ScrollView;

.field private static masked:Z

.field private static menuEntryId:J

.field private static panel:Landroid/view/View;

.field private static service:Landroid/inputmethodservice/InputMethodService;

.field private static triggerInstalled:Z


# direct methods
.method private constructor <init>()V
    .locals 0

    .line 52
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 53
    return-void
.end method

.method private static accentColor(Landroid/content/Context;)I
    .locals 0

    .line 400
    invoke-static {p0}, Lcom/google/android/inputmethod/pinyin/ClipboardPanelCompat;->textColor(Landroid/content/Context;)I

    move-result p0

    return p0
.end method

.method static synthetic access$000(Lcom/google/android/inputmethod/pinyin/ClipboardHistoryCompat$Entry;)V
    .locals 0

    .line 39
    invoke-static {p0}, Lcom/google/android/inputmethod/pinyin/ClipboardPanelCompat;->commit(Lcom/google/android/inputmethod/pinyin/ClipboardHistoryCompat$Entry;)V

    return-void
.end method

.method static synthetic access$102(J)J
    .locals 0

    .line 39
    sput-wide p0, Lcom/google/android/inputmethod/pinyin/ClipboardPanelCompat;->menuEntryId:J

    return-wide p0
.end method

.method static synthetic access$200(Landroid/content/Context;)V
    .locals 0

    .line 39
    invoke-static {p0}, Lcom/google/android/inputmethod/pinyin/ClipboardPanelCompat;->refresh(Landroid/content/Context;)V

    return-void
.end method

.method private static actionButton(Landroid/content/Context;Ljava/lang/String;Landroid/view/View$OnClickListener;)Landroid/widget/TextView;
    .locals 4

    .line 265
    new-instance v0, Landroid/widget/TextView;

    invoke-direct {v0, p0}, Landroid/widget/TextView;-><init>(Landroid/content/Context;)V

    .line 266
    invoke-virtual {v0, p1}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    .line 267
    const/4 p1, 0x2

    const/high16 v1, 0x41600000    # 14.0f

    invoke-virtual {v0, p1, v1}, Landroid/widget/TextView;->setTextSize(IF)V

    .line 268
    invoke-static {p0}, Lcom/google/android/inputmethod/pinyin/ClipboardPanelCompat;->accentColor(Landroid/content/Context;)I

    move-result p1

    invoke-virtual {v0, p1}, Landroid/widget/TextView;->setTextColor(I)V

    .line 269
    const/16 p1, 0x8

    invoke-static {p0, p1}, Lcom/google/android/inputmethod/pinyin/ClipboardPanelCompat;->dp(Landroid/content/Context;I)I

    move-result p1

    const/16 v1, 0xa

    invoke-static {p0, v1}, Lcom/google/android/inputmethod/pinyin/ClipboardPanelCompat;->dp(Landroid/content/Context;I)I

    move-result v2

    const/16 v3, 0x10

    invoke-static {p0, v3}, Lcom/google/android/inputmethod/pinyin/ClipboardPanelCompat;->dp(Landroid/content/Context;I)I

    move-result v3

    invoke-static {p0, v1}, Lcom/google/android/inputmethod/pinyin/ClipboardPanelCompat;->dp(Landroid/content/Context;I)I

    move-result p0

    invoke-virtual {v0, p1, v2, v3, p0}, Landroid/widget/TextView;->setPadding(IIII)V

    .line 270
    invoke-virtual {v0, p2}, Landroid/widget/TextView;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    .line 271
    return-object v0
.end method

.method public static bind(Landroid/content/Context;)V
    .locals 1

    .line 57
    instance-of v0, p0, Landroid/inputmethodservice/InputMethodService;

    if-eqz v0, :cond_0

    move-object v0, p0

    check-cast v0, Landroid/inputmethodservice/InputMethodService;

    sput-object v0, Lcom/google/android/inputmethod/pinyin/ClipboardPanelCompat;->service:Landroid/inputmethodservice/InputMethodService;

    .line 58
    :cond_0
    invoke-static {p0}, Lcom/google/android/inputmethod/pinyin/ClipboardPanelCompat;->installDebugTrigger(Landroid/content/Context;)V

    .line 59
    return-void
.end method

.method private static buildActions(Landroid/content/Context;Lcom/google/android/inputmethod/pinyin/ClipboardHistoryCompat$Entry;)Landroid/view/View;
    .locals 5

    .line 237
    new-instance v0, Landroid/widget/LinearLayout;

    invoke-direct {v0, p0}, Landroid/widget/LinearLayout;-><init>(Landroid/content/Context;)V

    .line 238
    const/4 v1, 0x0

    invoke-virtual {v0, v1}, Landroid/widget/LinearLayout;->setOrientation(I)V

    .line 239
    const/16 v2, 0x10

    invoke-static {p0, v2}, Lcom/google/android/inputmethod/pinyin/ClipboardPanelCompat;->dp(Landroid/content/Context;I)I

    move-result v3

    invoke-static {p0, v2}, Lcom/google/android/inputmethod/pinyin/ClipboardPanelCompat;->dp(Landroid/content/Context;I)I

    move-result v2

    const/16 v4, 0x8

    invoke-static {p0, v4}, Lcom/google/android/inputmethod/pinyin/ClipboardPanelCompat;->dp(Landroid/content/Context;I)I

    move-result v4

    invoke-virtual {v0, v3, v1, v2, v4}, Landroid/widget/LinearLayout;->setPadding(IIII)V

    .line 240
    iget-boolean v1, p1, Lcom/google/android/inputmethod/pinyin/ClipboardHistoryCompat$Entry;->pinned:Z

    if-eqz v1, :cond_0

    const-string v1, "\u53d6\u6d88\u56fa\u5b9a"

    goto :goto_0

    :cond_0
    const-string v1, "\u56fa\u5b9a"

    :goto_0
    new-instance v2, Lcom/google/android/inputmethod/pinyin/ClipboardPanelCompat$4;

    invoke-direct {v2, p1}, Lcom/google/android/inputmethod/pinyin/ClipboardPanelCompat$4;-><init>(Lcom/google/android/inputmethod/pinyin/ClipboardHistoryCompat$Entry;)V

    invoke-static {p0, v1, v2}, Lcom/google/android/inputmethod/pinyin/ClipboardPanelCompat;->actionButton(Landroid/content/Context;Ljava/lang/String;Landroid/view/View$OnClickListener;)Landroid/widget/TextView;

    move-result-object v1

    invoke-virtual {v0, v1}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V

    .line 248
    new-instance v1, Lcom/google/android/inputmethod/pinyin/ClipboardPanelCompat$5;

    invoke-direct {v1, p1}, Lcom/google/android/inputmethod/pinyin/ClipboardPanelCompat$5;-><init>(Lcom/google/android/inputmethod/pinyin/ClipboardHistoryCompat$Entry;)V

    const-string p1, "\u5220\u9664"

    invoke-static {p0, p1, v1}, Lcom/google/android/inputmethod/pinyin/ClipboardPanelCompat;->actionButton(Landroid/content/Context;Ljava/lang/String;Landroid/view/View$OnClickListener;)Landroid/widget/TextView;

    move-result-object p1

    invoke-virtual {v0, p1}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V

    .line 255
    new-instance p1, Lcom/google/android/inputmethod/pinyin/ClipboardPanelCompat$6;

    invoke-direct {p1}, Lcom/google/android/inputmethod/pinyin/ClipboardPanelCompat$6;-><init>()V

    const-string v1, "\u53d6\u6d88"

    invoke-static {p0, v1, p1}, Lcom/google/android/inputmethod/pinyin/ClipboardPanelCompat;->actionButton(Landroid/content/Context;Ljava/lang/String;Landroid/view/View$OnClickListener;)Landroid/widget/TextView;

    move-result-object p0

    invoke-virtual {v0, p0}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V

    .line 261
    return-object v0
.end method

.method private static buildPanel(Landroid/content/Context;Landroid/view/View;)Landroid/view/View;
    .locals 11

    .line 275
    new-instance v0, Landroid/widget/LinearLayout;

    invoke-direct {v0, p0}, Landroid/widget/LinearLayout;-><init>(Landroid/content/Context;)V

    .line 276
    const/4 v1, 0x1

    invoke-virtual {v0, v1}, Landroid/widget/LinearLayout;->setOrientation(I)V

    .line 277
    invoke-virtual {v0, v1}, Landroid/widget/LinearLayout;->setClickable(Z)V

    .line 278
    invoke-virtual {p1}, Landroid/view/View;->getBackground()Landroid/graphics/drawable/Drawable;

    move-result-object p1

    .line 279
    if-eqz p1, :cond_0

    invoke-virtual {p1}, Landroid/graphics/drawable/Drawable;->getConstantState()Landroid/graphics/drawable/Drawable$ConstantState;

    move-result-object v2

    if-eqz v2, :cond_0

    .line 280
    invoke-virtual {p1}, Landroid/graphics/drawable/Drawable;->getConstantState()Landroid/graphics/drawable/Drawable$ConstantState;

    move-result-object p1

    .line 281
    invoke-virtual {p0}, Landroid/content/Context;->getResources()Landroid/content/res/Resources;

    move-result-object v2

    invoke-virtual {p1, v2}, Landroid/graphics/drawable/Drawable$ConstantState;->newDrawable(Landroid/content/res/Resources;)Landroid/graphics/drawable/Drawable;

    move-result-object p1

    invoke-virtual {p1}, Landroid/graphics/drawable/Drawable;->mutate()Landroid/graphics/drawable/Drawable;

    move-result-object p1

    .line 280
    invoke-virtual {v0, p1}, Landroid/widget/LinearLayout;->setBackground(Landroid/graphics/drawable/Drawable;)V

    goto :goto_0

    .line 283
    :cond_0
    const-string p1, "BgKeyboardArea"

    invoke-static {p0, p1}, Lcom/google/android/inputmethod/pinyin/ClipboardPanelCompat;->themeDrawable(Landroid/content/Context;Ljava/lang/String;)Landroid/graphics/drawable/Drawable;

    move-result-object p1

    .line 284
    if-eqz p1, :cond_1

    .line 285
    invoke-virtual {v0, p1}, Landroid/widget/LinearLayout;->setBackground(Landroid/graphics/drawable/Drawable;)V

    goto :goto_0

    .line 287
    :cond_1
    const p1, -0xe0e0e1

    invoke-virtual {v0, p1}, Landroid/widget/LinearLayout;->setBackgroundColor(I)V

    .line 291
    :goto_0
    new-instance p1, Landroid/widget/LinearLayout;

    invoke-direct {p1, p0}, Landroid/widget/LinearLayout;-><init>(Landroid/content/Context;)V

    .line 292
    const/4 v2, 0x0

    invoke-virtual {p1, v2}, Landroid/widget/LinearLayout;->setOrientation(I)V

    .line 293
    const/16 v3, 0x10

    invoke-virtual {p1, v3}, Landroid/widget/LinearLayout;->setGravity(I)V

    .line 294
    invoke-static {p0, v3}, Lcom/google/android/inputmethod/pinyin/ClipboardPanelCompat;->dp(Landroid/content/Context;I)I

    move-result v4

    const/16 v5, 0x8

    invoke-static {p0, v5}, Lcom/google/android/inputmethod/pinyin/ClipboardPanelCompat;->dp(Landroid/content/Context;I)I

    move-result v6

    invoke-static {p0, v5}, Lcom/google/android/inputmethod/pinyin/ClipboardPanelCompat;->dp(Landroid/content/Context;I)I

    move-result v7

    invoke-static {p0, v5}, Lcom/google/android/inputmethod/pinyin/ClipboardPanelCompat;->dp(Landroid/content/Context;I)I

    move-result v5

    invoke-virtual {p1, v4, v6, v7, v5}, Landroid/widget/LinearLayout;->setPadding(IIII)V

    .line 295
    new-instance v4, Landroid/widget/TextView;

    invoke-direct {v4, p0}, Landroid/widget/TextView;-><init>(Landroid/content/Context;)V

    .line 296
    const-string v5, "\u526a\u8d34\u677f"

    invoke-virtual {v4, v5}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    .line 297
    const/4 v5, 0x2

    const/high16 v6, 0x41500000    # 13.0f

    invoke-virtual {v4, v5, v6}, Landroid/widget/TextView;->setTextSize(IF)V

    .line 298
    invoke-static {p0}, Lcom/google/android/inputmethod/pinyin/ClipboardPanelCompat;->secondaryColor(Landroid/content/Context;)I

    move-result v7

    invoke-virtual {v4, v7}, Landroid/widget/TextView;->setTextColor(I)V

    .line 299
    new-instance v7, Landroid/widget/LinearLayout$LayoutParams;

    const/4 v8, -0x2

    const/high16 v9, 0x3f800000    # 1.0f

    invoke-direct {v7, v2, v8, v9}, Landroid/widget/LinearLayout$LayoutParams;-><init>(IIF)V

    invoke-virtual {p1, v4, v7}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    .line 302
    new-instance v4, Landroid/widget/TextView;

    invoke-direct {v4, p0}, Landroid/widget/TextView;-><init>(Landroid/content/Context;)V

    .line 303
    const-string v7, "\u6e05\u7a7a"

    invoke-virtual {v4, v7}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    .line 304
    invoke-virtual {v4, v5, v6}, Landroid/widget/TextView;->setTextSize(IF)V

    .line 305
    invoke-static {p0}, Lcom/google/android/inputmethod/pinyin/ClipboardPanelCompat;->accentColor(Landroid/content/Context;)I

    move-result v6

    invoke-virtual {v4, v6}, Landroid/widget/TextView;->setTextColor(I)V

    .line 306
    invoke-static {p0, v3}, Lcom/google/android/inputmethod/pinyin/ClipboardPanelCompat;->dp(Landroid/content/Context;I)I

    move-result v6

    const/16 v7, 0xa

    invoke-static {p0, v7}, Lcom/google/android/inputmethod/pinyin/ClipboardPanelCompat;->dp(Landroid/content/Context;I)I

    move-result v10

    invoke-static {p0, v3}, Lcom/google/android/inputmethod/pinyin/ClipboardPanelCompat;->dp(Landroid/content/Context;I)I

    move-result v3

    invoke-static {p0, v7}, Lcom/google/android/inputmethod/pinyin/ClipboardPanelCompat;->dp(Landroid/content/Context;I)I

    move-result v7

    invoke-virtual {v4, v6, v10, v3, v7}, Landroid/widget/TextView;->setPadding(IIII)V

    .line 307
    new-instance v3, Lcom/google/android/inputmethod/pinyin/ClipboardPanelCompat$7;

    invoke-direct {v3}, Lcom/google/android/inputmethod/pinyin/ClipboardPanelCompat$7;-><init>()V

    invoke-virtual {v4, v3}, Landroid/widget/TextView;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    .line 313
    invoke-virtual {p1, v4}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V

    .line 314
    new-instance v3, Landroid/widget/LinearLayout$LayoutParams;

    const/4 v4, -0x1

    invoke-direct {v3, v4, v8}, Landroid/widget/LinearLayout$LayoutParams;-><init>(II)V

    invoke-virtual {v0, p1, v3}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    .line 317
    new-instance p1, Landroid/widget/ScrollView;

    invoke-direct {p1, p0}, Landroid/widget/ScrollView;-><init>(Landroid/content/Context;)V

    .line 318
    invoke-virtual {p1, v1}, Landroid/widget/ScrollView;->setVerticalScrollBarEnabled(Z)V

    .line 319
    invoke-virtual {p1, v2}, Landroid/widget/ScrollView;->setScrollbarFadingEnabled(Z)V

    .line 320
    sput-object p1, Lcom/google/android/inputmethod/pinyin/ClipboardPanelCompat;->listScroll:Landroid/widget/ScrollView;

    .line 321
    new-instance v3, Landroid/widget/LinearLayout;

    invoke-direct {v3, p0}, Landroid/widget/LinearLayout;-><init>(Landroid/content/Context;)V

    sput-object v3, Lcom/google/android/inputmethod/pinyin/ClipboardPanelCompat;->listContainer:Landroid/widget/LinearLayout;

    .line 322
    sget-object v3, Lcom/google/android/inputmethod/pinyin/ClipboardPanelCompat;->listContainer:Landroid/widget/LinearLayout;

    invoke-virtual {v3, v1}, Landroid/widget/LinearLayout;->setOrientation(I)V

    .line 323
    sget-object v1, Lcom/google/android/inputmethod/pinyin/ClipboardPanelCompat;->listContainer:Landroid/widget/LinearLayout;

    new-instance v3, Landroid/widget/FrameLayout$LayoutParams;

    invoke-direct {v3, v4, v8}, Landroid/widget/FrameLayout$LayoutParams;-><init>(II)V

    invoke-virtual {p1, v1, v3}, Landroid/widget/ScrollView;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    .line 325
    new-instance v1, Landroid/widget/LinearLayout$LayoutParams;

    invoke-direct {v1, v4, v2, v9}, Landroid/widget/LinearLayout$LayoutParams;-><init>(IIF)V

    invoke-virtual {v0, p1, v1}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    .line 328
    new-instance p1, Landroid/widget/TextView;

    invoke-direct {p1, p0}, Landroid/widget/TextView;-><init>(Landroid/content/Context;)V

    sput-object p1, Lcom/google/android/inputmethod/pinyin/ClipboardPanelCompat;->emptyView:Landroid/widget/TextView;

    .line 329
    sget-object p1, Lcom/google/android/inputmethod/pinyin/ClipboardPanelCompat;->emptyView:Landroid/widget/TextView;

    const-string v1, "\u6682\u65e0\u526a\u8d34\u677f\u8bb0\u5f55"

    invoke-virtual {p1, v1}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    .line 330
    sget-object p1, Lcom/google/android/inputmethod/pinyin/ClipboardPanelCompat;->emptyView:Landroid/widget/TextView;

    const/high16 v1, 0x41600000    # 14.0f

    invoke-virtual {p1, v5, v1}, Landroid/widget/TextView;->setTextSize(IF)V

    .line 331
    sget-object p1, Lcom/google/android/inputmethod/pinyin/ClipboardPanelCompat;->emptyView:Landroid/widget/TextView;

    invoke-static {p0}, Lcom/google/android/inputmethod/pinyin/ClipboardPanelCompat;->secondaryColor(Landroid/content/Context;)I

    move-result p0

    invoke-virtual {p1, p0}, Landroid/widget/TextView;->setTextColor(I)V

    .line 332
    sget-object p0, Lcom/google/android/inputmethod/pinyin/ClipboardPanelCompat;->emptyView:Landroid/widget/TextView;

    const/16 p1, 0x11

    invoke-virtual {p0, p1}, Landroid/widget/TextView;->setGravity(I)V

    .line 333
    sget-object p0, Lcom/google/android/inputmethod/pinyin/ClipboardPanelCompat;->emptyView:Landroid/widget/TextView;

    new-instance p1, Landroid/widget/LinearLayout$LayoutParams;

    invoke-direct {p1, v4, v2, v9}, Landroid/widget/LinearLayout$LayoutParams;-><init>(IIF)V

    invoke-virtual {v0, p0, p1}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    .line 335
    return-object v0
.end method

.method private static buildRow(Landroid/content/Context;Lcom/google/android/inputmethod/pinyin/ClipboardHistoryCompat$Entry;)Landroid/view/View;
    .locals 7

    .line 184
    new-instance v0, Landroid/widget/LinearLayout;

    invoke-direct {v0, p0}, Landroid/widget/LinearLayout;-><init>(Landroid/content/Context;)V

    .line 185
    const/4 v1, 0x0

    invoke-virtual {v0, v1}, Landroid/widget/LinearLayout;->setOrientation(I)V

    .line 186
    const/16 v2, 0x10

    invoke-virtual {v0, v2}, Landroid/widget/LinearLayout;->setGravity(I)V

    .line 187
    invoke-static {p0, v2}, Lcom/google/android/inputmethod/pinyin/ClipboardPanelCompat;->dp(Landroid/content/Context;I)I

    move-result v3

    const/16 v4, 0xc

    invoke-static {p0, v4}, Lcom/google/android/inputmethod/pinyin/ClipboardPanelCompat;->dp(Landroid/content/Context;I)I

    move-result v5

    invoke-static {p0, v2}, Lcom/google/android/inputmethod/pinyin/ClipboardPanelCompat;->dp(Landroid/content/Context;I)I

    move-result v2

    invoke-static {p0, v4}, Lcom/google/android/inputmethod/pinyin/ClipboardPanelCompat;->dp(Landroid/content/Context;I)I

    move-result v6

    invoke-virtual {v0, v3, v5, v2, v6}, Landroid/widget/LinearLayout;->setPadding(IIII)V

    .line 188
    new-instance v2, Landroid/util/TypedValue;

    invoke-direct {v2}, Landroid/util/TypedValue;-><init>()V

    .line 189
    invoke-virtual {p0}, Landroid/content/Context;->getTheme()Landroid/content/res/Resources$Theme;

    move-result-object v3

    const v5, 0x101030e

    const/4 v6, 0x1

    invoke-virtual {v3, v5, v2, v6}, Landroid/content/res/Resources$Theme;->resolveAttribute(ILandroid/util/TypedValue;Z)Z

    move-result v3

    if-eqz v3, :cond_0

    iget v3, v2, Landroid/util/TypedValue;->resourceId:I

    if-eqz v3, :cond_0

    .line 191
    iget v2, v2, Landroid/util/TypedValue;->resourceId:I

    invoke-virtual {v0, v2}, Landroid/widget/LinearLayout;->setBackgroundResource(I)V

    .line 193
    :cond_0
    new-instance v2, Landroid/view/View;

    invoke-direct {v2, p0}, Landroid/view/View;-><init>(Landroid/content/Context;)V

    .line 194
    iget-boolean v3, p1, Lcom/google/android/inputmethod/pinyin/ClipboardHistoryCompat$Entry;->pinned:Z

    if-eqz v3, :cond_1

    .line 195
    new-instance v3, Landroid/graphics/drawable/GradientDrawable;

    invoke-direct {v3}, Landroid/graphics/drawable/GradientDrawable;-><init>()V

    .line 196
    invoke-virtual {v3, v6}, Landroid/graphics/drawable/GradientDrawable;->setShape(I)V

    .line 197
    invoke-static {p0}, Lcom/google/android/inputmethod/pinyin/ClipboardPanelCompat;->accentColor(Landroid/content/Context;)I

    move-result v5

    invoke-virtual {v3, v5}, Landroid/graphics/drawable/GradientDrawable;->setColor(I)V

    .line 198
    invoke-virtual {v2, v3}, Landroid/view/View;->setBackground(Landroid/graphics/drawable/Drawable;)V

    .line 200
    :cond_1
    new-instance v3, Landroid/widget/LinearLayout$LayoutParams;

    .line 201
    const/4 v5, 0x6

    invoke-static {p0, v5}, Lcom/google/android/inputmethod/pinyin/ClipboardPanelCompat;->dp(Landroid/content/Context;I)I

    move-result v6

    invoke-static {p0, v5}, Lcom/google/android/inputmethod/pinyin/ClipboardPanelCompat;->dp(Landroid/content/Context;I)I

    move-result v5

    invoke-direct {v3, v6, v5}, Landroid/widget/LinearLayout$LayoutParams;-><init>(II)V

    .line 202
    invoke-static {p0, v4}, Lcom/google/android/inputmethod/pinyin/ClipboardPanelCompat;->dp(Landroid/content/Context;I)I

    move-result v4

    invoke-virtual {v3, v4}, Landroid/widget/LinearLayout$LayoutParams;->setMarginEnd(I)V

    .line 203
    invoke-virtual {v0, v2, v3}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    .line 204
    new-instance v2, Landroid/widget/TextView;

    invoke-direct {v2, p0}, Landroid/widget/TextView;-><init>(Landroid/content/Context;)V

    .line 205
    sget-boolean v3, Lcom/google/android/inputmethod/pinyin/ClipboardPanelCompat;->masked:Z

    if-eqz v3, :cond_2

    iget-object v3, p1, Lcom/google/android/inputmethod/pinyin/ClipboardHistoryCompat$Entry;->text:Ljava/lang/String;

    invoke-static {v3}, Lcom/google/android/inputmethod/pinyin/ClipboardPanelCompat;->mask(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v3

    goto :goto_0

    :cond_2
    iget-object v3, p1, Lcom/google/android/inputmethod/pinyin/ClipboardHistoryCompat$Entry;->text:Ljava/lang/String;

    :goto_0
    invoke-virtual {v2, v3}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    .line 206
    const/4 v3, 0x2

    invoke-virtual {v2, v3}, Landroid/widget/TextView;->setMaxLines(I)V

    .line 207
    sget-object v4, Landroid/text/TextUtils$TruncateAt;->END:Landroid/text/TextUtils$TruncateAt;

    invoke-virtual {v2, v4}, Landroid/widget/TextView;->setEllipsize(Landroid/text/TextUtils$TruncateAt;)V

    .line 208
    const/high16 v4, 0x41800000    # 16.0f

    invoke-virtual {v2, v3, v4}, Landroid/widget/TextView;->setTextSize(IF)V

    .line 209
    invoke-static {p0}, Lcom/google/android/inputmethod/pinyin/ClipboardPanelCompat;->textColor(Landroid/content/Context;)I

    move-result p0

    invoke-virtual {v2, p0}, Landroid/widget/TextView;->setTextColor(I)V

    .line 210
    new-instance p0, Landroid/widget/LinearLayout$LayoutParams;

    const/4 v3, -0x2

    const/high16 v4, 0x3f800000    # 1.0f

    invoke-direct {p0, v1, v3, v4}, Landroid/widget/LinearLayout$LayoutParams;-><init>(IIF)V

    invoke-virtual {v0, v2, p0}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    .line 212
    new-instance p0, Lcom/google/android/inputmethod/pinyin/ClipboardPanelCompat$2;

    invoke-direct {p0, p1}, Lcom/google/android/inputmethod/pinyin/ClipboardPanelCompat$2;-><init>(Lcom/google/android/inputmethod/pinyin/ClipboardHistoryCompat$Entry;)V

    invoke-virtual {v0, p0}, Landroid/widget/LinearLayout;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    .line 217
    new-instance p0, Lcom/google/android/inputmethod/pinyin/ClipboardPanelCompat$3;

    invoke-direct {p0, p1}, Lcom/google/android/inputmethod/pinyin/ClipboardPanelCompat$3;-><init>(Lcom/google/android/inputmethod/pinyin/ClipboardHistoryCompat$Entry;)V

    invoke-virtual {v0, p0}, Landroid/widget/LinearLayout;->setOnLongClickListener(Landroid/view/View$OnLongClickListener;)V

    .line 224
    return-object v0
.end method

.method private static candidateTextColor(Landroid/content/Context;)Ljava/lang/Integer;
    .locals 5

    .line 372
    invoke-virtual {p0}, Landroid/content/Context;->getResources()Landroid/content/res/Resources;

    move-result-object v0

    .line 373
    invoke-virtual {p0}, Landroid/content/Context;->getPackageName()Ljava/lang/String;

    move-result-object v1

    .line 372
    const-string v2, "softkey_candidate"

    const-string v3, "layout"

    invoke-virtual {v0, v2, v3, v1}, Landroid/content/res/Resources;->getIdentifier(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)I

    move-result v0

    .line 374
    invoke-virtual {p0}, Landroid/content/Context;->getResources()Landroid/content/res/Resources;

    move-result-object v1

    .line 375
    invoke-virtual {p0}, Landroid/content/Context;->getPackageName()Ljava/lang/String;

    move-result-object v2

    .line 374
    const-string v3, "label"

    const-string v4, "id"

    invoke-virtual {v1, v3, v4, v2}, Landroid/content/res/Resources;->getIdentifier(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)I

    move-result v1

    .line 376
    const/4 v2, 0x0

    if-eqz v0, :cond_2

    if-nez v1, :cond_0

    goto :goto_0

    .line 378
    :cond_0
    :try_start_0
    invoke-static {p0}, Landroid/view/LayoutInflater;->from(Landroid/content/Context;)Landroid/view/LayoutInflater;

    move-result-object p0

    const/4 v3, 0x0

    invoke-virtual {p0, v0, v2, v3}, Landroid/view/LayoutInflater;->inflate(ILandroid/view/ViewGroup;Z)Landroid/view/View;

    move-result-object p0

    .line 379
    invoke-virtual {p0, v1}, Landroid/view/View;->findViewById(I)Landroid/view/View;

    move-result-object p0

    .line 380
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

    .line 383
    :cond_1
    nop

    .line 384
    return-object v2

    .line 381
    :catchall_0
    move-exception p0

    .line 382
    return-object v2

    .line 376
    :cond_2
    :goto_0
    return-object v2
.end method

.method private static commit(Lcom/google/android/inputmethod/pinyin/ClipboardHistoryCompat$Entry;)V
    .locals 3

    .line 228
    sget-object v0, Lcom/google/android/inputmethod/pinyin/ClipboardPanelCompat;->service:Landroid/inputmethodservice/InputMethodService;

    if-nez v0, :cond_0

    return-void

    .line 229
    :cond_0
    sget-object v0, Lcom/google/android/inputmethod/pinyin/ClipboardPanelCompat;->service:Landroid/inputmethodservice/InputMethodService;

    invoke-virtual {v0}, Landroid/inputmethodservice/InputMethodService;->getCurrentInputConnection()Landroid/view/inputmethod/InputConnection;

    move-result-object v0

    .line 230
    if-nez v0, :cond_1

    return-void

    .line 231
    :cond_1
    iget-object v1, p0, Lcom/google/android/inputmethod/pinyin/ClipboardHistoryCompat$Entry;->text:Ljava/lang/String;

    const/4 v2, 0x1

    invoke-interface {v0, v1, v2}, Landroid/view/inputmethod/InputConnection;->commitText(Ljava/lang/CharSequence;I)Z

    .line 232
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

    .line 233
    invoke-static {}, Lcom/google/android/inputmethod/pinyin/ClipboardPanelCompat;->hide()Z

    .line 234
    return-void
.end method

.method private static dp(Landroid/content/Context;I)I
    .locals 0

    .line 440
    int-to-float p1, p1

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

.method private static findKeyboardArea(Landroid/view/View;)Landroid/view/View;
    .locals 4

    .line 444
    invoke-virtual {p0}, Landroid/view/View;->getResources()Landroid/content/res/Resources;

    move-result-object v0

    .line 445
    invoke-virtual {p0}, Landroid/view/View;->getContext()Landroid/content/Context;

    move-result-object v1

    invoke-virtual {v1}, Landroid/content/Context;->getPackageName()Ljava/lang/String;

    move-result-object v1

    .line 444
    const-string v2, "keyboard_area"

    const-string v3, "id"

    invoke-virtual {v0, v2, v3, v1}, Landroid/content/res/Resources;->getIdentifier(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)I

    move-result v0

    .line 446
    if-nez v0, :cond_0

    const/4 p0, 0x0

    goto :goto_0

    :cond_0
    invoke-virtual {p0, v0}, Landroid/view/View;->findViewById(I)Landroid/view/View;

    move-result-object p0

    :goto_0
    return-object p0
.end method

.method public static hide()Z
    .locals 1

    .line 123
    invoke-static {}, Lcom/google/android/inputmethod/pinyin/ClipboardPanelCompat;->isShowing()Z

    move-result v0

    if-nez v0, :cond_0

    .line 124
    invoke-static {}, Lcom/google/android/inputmethod/pinyin/ClipboardPanelCompat;->removePanel()V

    .line 125
    const/4 v0, 0x0

    return v0

    .line 127
    :cond_0
    invoke-static {}, Lcom/google/android/inputmethod/pinyin/ClipboardPanelCompat;->removePanel()V

    .line 128
    const/4 v0, 0x1

    return v0
.end method

.method private static installDebugTrigger(Landroid/content/Context;)V
    .locals 5

    .line 63
    sget-boolean v0, Lcom/google/android/inputmethod/pinyin/ClipboardPanelCompat;->triggerInstalled:Z

    if-nez v0, :cond_3

    if-nez p0, :cond_0

    goto :goto_1

    .line 64
    :cond_0
    invoke-virtual {p0}, Landroid/content/Context;->getApplicationInfo()Landroid/content/pm/ApplicationInfo;

    move-result-object v0

    iget v0, v0, Landroid/content/pm/ApplicationInfo;->flags:I

    const/4 v1, 0x2

    and-int/2addr v0, v1

    if-nez v0, :cond_1

    return-void

    .line 65
    :cond_1
    const/4 v0, 0x1

    sput-boolean v0, Lcom/google/android/inputmethod/pinyin/ClipboardPanelCompat;->triggerInstalled:Z

    .line 66
    new-instance v0, Lcom/google/android/inputmethod/pinyin/ClipboardPanelCompat$1;

    invoke-direct {v0}, Lcom/google/android/inputmethod/pinyin/ClipboardPanelCompat$1;-><init>()V

    .line 71
    new-instance v2, Landroid/content/IntentFilter;

    const-string v3, "com.google.android.inputmethod.pinyin.DEBUG_CLIPBOARD"

    invoke-direct {v2, v3}, Landroid/content/IntentFilter;-><init>(Ljava/lang/String;)V

    .line 73
    invoke-virtual {p0}, Landroid/content/Context;->getApplicationContext()Landroid/content/Context;

    move-result-object p0

    .line 74
    sget v3, Landroid/os/Build$VERSION;->SDK_INT:I

    const/16 v4, 0x21

    if-lt v3, v4, :cond_2

    .line 75
    invoke-virtual {p0, v0, v2, v1}, Landroid/content/Context;->registerReceiver(Landroid/content/BroadcastReceiver;Landroid/content/IntentFilter;I)Landroid/content/Intent;

    goto :goto_0

    .line 77
    :cond_2
    invoke-virtual {p0, v0, v2}, Landroid/content/Context;->registerReceiver(Landroid/content/BroadcastReceiver;Landroid/content/IntentFilter;)Landroid/content/Intent;

    .line 79
    :goto_0
    const-string p0, "ClipboardPanel"

    const-string v0, "debug trigger installed"

    invoke-static {p0, v0}, Landroid/util/Log;->i(Ljava/lang/String;Ljava/lang/String;)I

    .line 80
    return-void

    .line 63
    :cond_3
    :goto_1
    return-void
.end method

.method private static isPasswordEditor(Landroid/view/inputmethod/EditorInfo;)Z
    .locals 4

    .line 345
    const/4 v0, 0x0

    if-nez p0, :cond_0

    return v0

    .line 346
    :cond_0
    iget v1, p0, Landroid/view/inputmethod/EditorInfo;->inputType:I

    and-int/lit8 v1, v1, 0xf

    .line 347
    const/4 v2, 0x1

    if-ne v1, v2, :cond_3

    .line 348
    iget p0, p0, Landroid/view/inputmethod/EditorInfo;->inputType:I

    and-int/lit16 p0, p0, 0xff0

    .line 349
    const/16 v1, 0x80

    if-eq p0, v1, :cond_1

    const/16 v1, 0xe0

    if-eq p0, v1, :cond_1

    const/16 v1, 0x90

    if-ne p0, v1, :cond_2

    :cond_1
    const/4 v0, 0x1

    :cond_2
    return v0

    .line 353
    :cond_3
    const/4 v3, 0x2

    if-ne v1, v3, :cond_4

    iget p0, p0, Landroid/view/inputmethod/EditorInfo;->inputType:I

    and-int/lit16 p0, p0, 0xff0

    const/16 v1, 0x10

    if-ne p0, v1, :cond_4

    const/4 v0, 0x1

    :cond_4
    return v0
.end method

.method public static isShowing()Z
    .locals 2

    .line 91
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

    .line 92
    invoke-virtual {v0}, Landroid/view/View;->getVisibility()I

    move-result v0

    if-nez v0, :cond_0

    const/4 v0, 0x1

    goto :goto_0

    :cond_0
    const/4 v0, 0x0

    .line 91
    :goto_0
    return v0
.end method

.method private static mask(Ljava/lang/String;)Ljava/lang/String;
    .locals 3

    .line 339
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    .line 340
    const/4 v1, 0x0

    :goto_0
    invoke-virtual {p0}, Ljava/lang/String;->length()I

    move-result v2

    if-ge v1, v2, :cond_0

    const/16 v2, 0x2022

    invoke-virtual {v0, v2}, Ljava/lang/StringBuilder;->append(C)Ljava/lang/StringBuilder;

    add-int/lit8 v1, v1, 0x1

    goto :goto_0

    .line 341
    :cond_0
    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p0

    return-object p0
.end method

.method private static refresh(Landroid/content/Context;)V
    .locals 10

    .line 160
    sget-object v0, Lcom/google/android/inputmethod/pinyin/ClipboardPanelCompat;->listContainer:Landroid/widget/LinearLayout;

    if-eqz v0, :cond_7

    sget-object v0, Lcom/google/android/inputmethod/pinyin/ClipboardPanelCompat;->emptyView:Landroid/widget/TextView;

    if-nez v0, :cond_0

    goto/16 :goto_2

    .line 161
    :cond_0
    sget-object v0, Lcom/google/android/inputmethod/pinyin/ClipboardPanelCompat;->listContainer:Landroid/widget/LinearLayout;

    invoke-virtual {v0}, Landroid/widget/LinearLayout;->removeAllViews()V

    .line 162
    invoke-static {}, Lcom/google/android/inputmethod/pinyin/ClipboardHistoryCompat;->snapshot()Ljava/util/List;

    move-result-object v0

    .line 163
    invoke-interface {v0}, Ljava/util/List;->isEmpty()Z

    move-result v1

    .line 164
    sget-object v2, Lcom/google/android/inputmethod/pinyin/ClipboardPanelCompat;->listScroll:Landroid/widget/ScrollView;

    const/16 v3, 0x8

    const/4 v4, 0x0

    if-eqz v2, :cond_2

    sget-object v2, Lcom/google/android/inputmethod/pinyin/ClipboardPanelCompat;->listScroll:Landroid/widget/ScrollView;

    if-eqz v1, :cond_1

    const/16 v5, 0x8

    goto :goto_0

    :cond_1
    const/4 v5, 0x0

    :goto_0
    invoke-virtual {v2, v5}, Landroid/widget/ScrollView;->setVisibility(I)V

    .line 165
    :cond_2
    sget-object v2, Lcom/google/android/inputmethod/pinyin/ClipboardPanelCompat;->emptyView:Landroid/widget/TextView;

    if-eqz v1, :cond_3

    const/4 v3, 0x0

    :cond_3
    invoke-virtual {v2, v3}, Landroid/widget/TextView;->setVisibility(I)V

    .line 166
    nop

    :goto_1
    invoke-interface {v0}, Ljava/util/List;->size()I

    move-result v1

    if-ge v4, v1, :cond_6

    .line 167
    invoke-interface {v0, v4}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Lcom/google/android/inputmethod/pinyin/ClipboardHistoryCompat$Entry;

    .line 168
    sget-object v2, Lcom/google/android/inputmethod/pinyin/ClipboardPanelCompat;->listContainer:Landroid/widget/LinearLayout;

    invoke-static {p0, v1}, Lcom/google/android/inputmethod/pinyin/ClipboardPanelCompat;->buildRow(Landroid/content/Context;Lcom/google/android/inputmethod/pinyin/ClipboardHistoryCompat$Entry;)Landroid/view/View;

    move-result-object v3

    new-instance v5, Landroid/widget/LinearLayout$LayoutParams;

    const/4 v6, -0x1

    const/4 v7, -0x2

    invoke-direct {v5, v6, v7}, Landroid/widget/LinearLayout$LayoutParams;-><init>(II)V

    invoke-virtual {v2, v3, v5}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    .line 170
    iget-wide v2, v1, Lcom/google/android/inputmethod/pinyin/ClipboardHistoryCompat$Entry;->id:J

    sget-wide v8, Lcom/google/android/inputmethod/pinyin/ClipboardPanelCompat;->menuEntryId:J

    cmp-long v5, v2, v8

    if-nez v5, :cond_4

    .line 171
    sget-object v2, Lcom/google/android/inputmethod/pinyin/ClipboardPanelCompat;->listContainer:Landroid/widget/LinearLayout;

    invoke-static {p0, v1}, Lcom/google/android/inputmethod/pinyin/ClipboardPanelCompat;->buildActions(Landroid/content/Context;Lcom/google/android/inputmethod/pinyin/ClipboardHistoryCompat$Entry;)Landroid/view/View;

    move-result-object v1

    new-instance v3, Landroid/widget/LinearLayout$LayoutParams;

    invoke-direct {v3, v6, v7}, Landroid/widget/LinearLayout$LayoutParams;-><init>(II)V

    invoke-virtual {v2, v1, v3}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    .line 174
    :cond_4
    invoke-interface {v0}, Ljava/util/List;->size()I

    move-result v1

    const/4 v2, 0x1

    sub-int/2addr v1, v2

    if-ge v4, v1, :cond_5

    .line 175
    new-instance v1, Landroid/view/View;

    invoke-direct {v1, p0}, Landroid/view/View;-><init>(Landroid/content/Context;)V

    .line 176
    invoke-static {p0}, Lcom/google/android/inputmethod/pinyin/ClipboardPanelCompat;->separatorColor(Landroid/content/Context;)I

    move-result v3

    invoke-virtual {v1, v3}, Landroid/view/View;->setBackgroundColor(I)V

    .line 177
    sget-object v3, Lcom/google/android/inputmethod/pinyin/ClipboardPanelCompat;->listContainer:Landroid/widget/LinearLayout;

    new-instance v5, Landroid/widget/LinearLayout$LayoutParams;

    .line 178
    invoke-static {p0, v2}, Lcom/google/android/inputmethod/pinyin/ClipboardPanelCompat;->dp(Landroid/content/Context;I)I

    move-result v7

    invoke-static {v2, v7}, Ljava/lang/Math;->max(II)I

    move-result v2

    invoke-direct {v5, v6, v2}, Landroid/widget/LinearLayout$LayoutParams;-><init>(II)V

    .line 177
    invoke-virtual {v3, v1, v5}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    .line 166
    :cond_5
    add-int/lit8 v4, v4, 0x1

    goto :goto_1

    .line 181
    :cond_6
    return-void

    .line 160
    :cond_7
    :goto_2
    return-void
.end method

.method private static removePanel()V
    .locals 2

    .line 132
    sget-object v0, Lcom/google/android/inputmethod/pinyin/ClipboardPanelCompat;->panel:Landroid/view/View;

    if-eqz v0, :cond_0

    sget-object v0, Lcom/google/android/inputmethod/pinyin/ClipboardPanelCompat;->host:Landroid/view/View;

    if-eqz v0, :cond_0

    sget-object v0, Lcom/google/android/inputmethod/pinyin/ClipboardPanelCompat;->panel:Landroid/view/View;

    invoke-virtual {v0}, Landroid/view/View;->getParent()Landroid/view/ViewParent;

    move-result-object v0

    sget-object v1, Lcom/google/android/inputmethod/pinyin/ClipboardPanelCompat;->host:Landroid/view/View;

    if-ne v0, v1, :cond_0

    .line 133
    sget-object v0, Lcom/google/android/inputmethod/pinyin/ClipboardPanelCompat;->host:Landroid/view/View;

    check-cast v0, Landroid/view/ViewGroup;

    sget-object v1, Lcom/google/android/inputmethod/pinyin/ClipboardPanelCompat;->panel:Landroid/view/View;

    invoke-virtual {v0, v1}, Landroid/view/ViewGroup;->removeView(Landroid/view/View;)V

    .line 135
    :cond_0
    const/4 v0, 0x0

    sput-object v0, Lcom/google/android/inputmethod/pinyin/ClipboardPanelCompat;->panel:Landroid/view/View;

    .line 136
    sput-object v0, Lcom/google/android/inputmethod/pinyin/ClipboardPanelCompat;->host:Landroid/view/View;

    .line 137
    sput-object v0, Lcom/google/android/inputmethod/pinyin/ClipboardPanelCompat;->listContainer:Landroid/widget/LinearLayout;

    .line 138
    sput-object v0, Lcom/google/android/inputmethod/pinyin/ClipboardPanelCompat;->listScroll:Landroid/widget/ScrollView;

    .line 139
    sput-object v0, Lcom/google/android/inputmethod/pinyin/ClipboardPanelCompat;->emptyView:Landroid/widget/TextView;

    .line 140
    return-void
.end method

.method private static secondaryColor(Landroid/content/Context;)I
    .locals 1

    .line 388
    invoke-static {p0}, Lcom/google/android/inputmethod/pinyin/ClipboardPanelCompat;->textColor(Landroid/content/Context;)I

    move-result p0

    const v0, 0xffffff

    and-int/2addr p0, v0

    const/high16 v0, -0x67000000

    or-int/2addr p0, v0

    return p0
.end method

.method private static separatorColor(Landroid/content/Context;)I
    .locals 1

    .line 392
    invoke-static {p0}, Lcom/google/android/inputmethod/pinyin/ClipboardPanelCompat;->textColor(Landroid/content/Context;)I

    move-result p0

    const v0, 0xffffff

    and-int/2addr p0, v0

    const/high16 v0, 0x33000000

    or-int/2addr p0, v0

    return p0
.end method

.method public static show()Z
    .locals 7

    .line 96
    sget-object v0, Lcom/google/android/inputmethod/pinyin/ClipboardPanelCompat;->service:Landroid/inputmethodservice/InputMethodService;

    const/4 v1, 0x0

    if-nez v0, :cond_0

    return v1

    .line 97
    :cond_0
    sget-object v0, Lcom/google/android/inputmethod/pinyin/ClipboardPanelCompat;->service:Landroid/inputmethodservice/InputMethodService;

    invoke-virtual {v0}, Landroid/inputmethodservice/InputMethodService;->getWindow()Landroid/app/Dialog;

    move-result-object v0

    .line 98
    if-eqz v0, :cond_7

    invoke-virtual {v0}, Landroid/app/Dialog;->getWindow()Landroid/view/Window;

    move-result-object v2

    if-nez v2, :cond_1

    goto/16 :goto_1

    .line 99
    :cond_1
    invoke-virtual {v0}, Landroid/app/Dialog;->getWindow()Landroid/view/Window;

    move-result-object v0

    invoke-virtual {v0}, Landroid/view/Window;->getDecorView()Landroid/view/View;

    move-result-object v0

    .line 100
    if-nez v0, :cond_2

    return v1

    .line 101
    :cond_2
    invoke-static {v0}, Lcom/google/android/inputmethod/pinyin/ClipboardPanelCompat;->findKeyboardArea(Landroid/view/View;)Landroid/view/View;

    move-result-object v0

    .line 102
    if-eqz v0, :cond_6

    instance-of v2, v0, Landroid/view/ViewGroup;

    if-nez v2, :cond_3

    goto/16 :goto_0

    .line 103
    :cond_3
    sget-object v2, Lcom/google/android/inputmethod/pinyin/ClipboardPanelCompat;->service:Landroid/inputmethodservice/InputMethodService;

    invoke-virtual {v2}, Landroid/inputmethodservice/InputMethodService;->getCurrentInputConnection()Landroid/view/inputmethod/InputConnection;

    move-result-object v2

    .line 104
    sget-object v3, Lcom/google/android/inputmethod/pinyin/ClipboardPanelCompat;->service:Landroid/inputmethodservice/InputMethodService;

    invoke-virtual {v3}, Landroid/inputmethodservice/InputMethodService;->getCurrentInputEditorInfo()Landroid/view/inputmethod/EditorInfo;

    move-result-object v3

    invoke-static {v3}, Lcom/google/android/inputmethod/pinyin/ClipboardPanelCompat;->isPasswordEditor(Landroid/view/inputmethod/EditorInfo;)Z

    move-result v3

    sput-boolean v3, Lcom/google/android/inputmethod/pinyin/ClipboardPanelCompat;->masked:Z

    .line 105
    if-nez v2, :cond_4

    sget-boolean v2, Lcom/google/android/inputmethod/pinyin/ClipboardPanelCompat;->masked:Z

    if-nez v2, :cond_4

    return v1

    .line 106
    :cond_4
    invoke-static {}, Lcom/google/android/inputmethod/pinyin/ClipboardPanelCompat;->removePanel()V

    .line 107
    sget-object v2, Lcom/google/android/inputmethod/pinyin/ClipboardPanelCompat;->service:Landroid/inputmethodservice/InputMethodService;

    invoke-static {v2}, Lcom/google/android/inputmethod/pinyin/ClipboardPanelCompat;->themedContext(Landroid/content/Context;)Landroid/content/Context;

    move-result-object v2

    .line 108
    invoke-static {v2, v0}, Lcom/google/android/inputmethod/pinyin/ClipboardPanelCompat;->buildPanel(Landroid/content/Context;Landroid/view/View;)Landroid/view/View;

    move-result-object v3

    .line 109
    move-object v4, v0

    check-cast v4, Landroid/view/ViewGroup;

    .line 110
    new-instance v5, Landroid/view/ViewGroup$LayoutParams;

    const/4 v6, -0x1

    invoke-direct {v5, v6, v6}, Landroid/view/ViewGroup$LayoutParams;-><init>(II)V

    invoke-virtual {v4, v3, v5}, Landroid/view/ViewGroup;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    .line 112
    sput-object v0, Lcom/google/android/inputmethod/pinyin/ClipboardPanelCompat;->host:Landroid/view/View;

    .line 113
    sput-object v3, Lcom/google/android/inputmethod/pinyin/ClipboardPanelCompat;->panel:Landroid/view/View;

    .line 114
    invoke-static {v2}, Lcom/google/android/inputmethod/pinyin/ClipboardPanelCompat;->refresh(Landroid/content/Context;)V

    .line 115
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    const-string v3, "show masked="

    invoke-virtual {v0, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    sget-boolean v3, Lcom/google/android/inputmethod/pinyin/ClipboardPanelCompat;->masked:Z

    invoke-virtual {v0, v3}, Ljava/lang/StringBuilder;->append(Z)Ljava/lang/StringBuilder;

    move-result-object v0

    const-string v3, " entries="

    invoke-virtual {v0, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    .line 116
    invoke-static {}, Lcom/google/android/inputmethod/pinyin/ClipboardHistoryCompat;->snapshot()Ljava/util/List;

    move-result-object v3

    invoke-interface {v3}, Ljava/util/List;->size()I

    move-result v3

    invoke-virtual {v0, v3}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v0

    const-string v3, " themed="

    invoke-virtual {v0, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    sget-object v3, Lcom/google/android/inputmethod/pinyin/ClipboardPanelCompat;->service:Landroid/inputmethodservice/InputMethodService;

    const/4 v4, 0x1

    if-eq v2, v3, :cond_5

    const/4 v1, 0x1

    :cond_5
    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Z)Ljava/lang/StringBuilder;

    move-result-object v0

    const-string v1, " text="

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    .line 118
    invoke-static {v2}, Lcom/google/android/inputmethod/pinyin/ClipboardPanelCompat;->textColor(Landroid/content/Context;)I

    move-result v1

    invoke-static {v1}, Ljava/lang/Integer;->toHexString(I)Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    .line 115
    const-string v1, "ClipboardPanel"

    invoke-static {v1, v0}, Landroid/util/Log;->i(Ljava/lang/String;Ljava/lang/String;)I

    .line 119
    return v4

    .line 102
    :cond_6
    :goto_0
    return v1

    .line 98
    :cond_7
    :goto_1
    return v1
.end method

.method private static textColor(Landroid/content/Context;)I
    .locals 1

    .line 359
    invoke-static {p0}, Lcom/google/android/inputmethod/pinyin/ClipboardPanelCompat;->candidateTextColor(Landroid/content/Context;)Ljava/lang/Integer;

    move-result-object v0

    .line 360
    if-eqz v0, :cond_0

    invoke-virtual {v0}, Ljava/lang/Integer;->intValue()I

    move-result p0

    return p0

    .line 361
    :cond_0
    invoke-virtual {p0}, Landroid/content/Context;->getResources()Landroid/content/res/Resources;

    move-result-object p0

    invoke-virtual {p0}, Landroid/content/res/Resources;->getConfiguration()Landroid/content/res/Configuration;

    move-result-object p0

    iget p0, p0, Landroid/content/res/Configuration;->uiMode:I

    and-int/lit8 p0, p0, 0x30

    const/16 v0, 0x20

    if-ne p0, v0, :cond_1

    const/4 p0, 0x1

    goto :goto_0

    :cond_1
    const/4 p0, 0x0

    .line 364
    :goto_0
    if-eqz p0, :cond_2

    const p0, -0x121213

    goto :goto_1

    :cond_2
    const p0, -0xe0e0e1

    :goto_1
    return p0
.end method

.method private static themeColor(Landroid/content/Context;Ljava/lang/String;I)I
    .locals 3

    .line 404
    invoke-virtual {p0}, Landroid/content/Context;->getResources()Landroid/content/res/Resources;

    move-result-object v0

    .line 405
    invoke-virtual {p0}, Landroid/content/Context;->getPackageName()Ljava/lang/String;

    move-result-object v1

    .line 404
    const-string v2, "attr"

    invoke-virtual {v0, p1, v2, v1}, Landroid/content/res/Resources;->getIdentifier(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)I

    move-result p1

    .line 406
    if-nez p1, :cond_0

    return p2

    .line 407
    :cond_0
    new-instance v0, Landroid/util/TypedValue;

    invoke-direct {v0}, Landroid/util/TypedValue;-><init>()V

    .line 408
    invoke-virtual {p0}, Landroid/content/Context;->getTheme()Landroid/content/res/Resources$Theme;

    move-result-object v1

    const/4 v2, 0x1

    invoke-virtual {v1, p1, v0, v2}, Landroid/content/res/Resources$Theme;->resolveAttribute(ILandroid/util/TypedValue;Z)Z

    move-result p1

    if-nez p1, :cond_1

    return p2

    .line 409
    :cond_1
    iget p1, v0, Landroid/util/TypedValue;->type:I

    const/16 v1, 0x1c

    if-lt p1, v1, :cond_2

    iget p1, v0, Landroid/util/TypedValue;->type:I

    const/16 v1, 0x1f

    if-gt p1, v1, :cond_2

    .line 411
    iget p0, v0, Landroid/util/TypedValue;->data:I

    return p0

    .line 413
    :cond_2
    iget p1, v0, Landroid/util/TypedValue;->resourceId:I

    if-eqz p1, :cond_3

    .line 415
    :try_start_0
    invoke-virtual {p0}, Landroid/content/Context;->getResources()Landroid/content/res/Resources;

    move-result-object p0

    iget p1, v0, Landroid/util/TypedValue;->resourceId:I

    invoke-virtual {p0, p1}, Landroid/content/res/Resources;->getColorStateList(I)Landroid/content/res/ColorStateList;

    move-result-object p0

    .line 416
    invoke-virtual {p0}, Landroid/content/res/ColorStateList;->getDefaultColor()I

    move-result p0
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    .line 415
    return p0

    .line 417
    :catchall_0
    move-exception p0

    .line 418
    return p2

    .line 421
    :cond_3
    return p2
.end method

.method private static themeDrawable(Landroid/content/Context;Ljava/lang/String;)Landroid/graphics/drawable/Drawable;
    .locals 4

    .line 425
    invoke-virtual {p0}, Landroid/content/Context;->getResources()Landroid/content/res/Resources;

    move-result-object v0

    const-string v1, "attr"

    invoke-virtual {p0}, Landroid/content/Context;->getPackageName()Ljava/lang/String;

    move-result-object v2

    invoke-virtual {v0, p1, v1, v2}, Landroid/content/res/Resources;->getIdentifier(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)I

    move-result p1

    .line 426
    const/4 v0, 0x0

    if-nez p1, :cond_0

    return-object v0

    .line 427
    :cond_0
    new-instance v1, Landroid/util/TypedValue;

    invoke-direct {v1}, Landroid/util/TypedValue;-><init>()V

    .line 428
    invoke-virtual {p0}, Landroid/content/Context;->getTheme()Landroid/content/res/Resources$Theme;

    move-result-object v2

    const/4 v3, 0x1

    invoke-virtual {v2, p1, v1, v3}, Landroid/content/res/Resources$Theme;->resolveAttribute(ILandroid/util/TypedValue;Z)Z

    move-result p1

    if-nez p1, :cond_1

    return-object v0

    .line 429
    :cond_1
    iget p1, v1, Landroid/util/TypedValue;->resourceId:I

    if-eqz p1, :cond_2

    .line 431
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

    .line 432
    :catchall_0
    move-exception p0

    .line 433
    return-object v0

    .line 436
    :cond_2
    return-object v0
.end method

.method private static themedContext(Landroid/content/Context;)Landroid/content/Context;
    .locals 3

    .line 147
    instance-of v0, p0, Lcom/google/android/inputmethod/pinyin/PinyinIME;

    if-eqz v0, :cond_0

    .line 148
    move-object v0, p0

    check-cast v0, Lcom/google/android/inputmethod/pinyin/PinyinIME;

    invoke-virtual {v0}, Lcom/google/android/inputmethod/pinyin/PinyinIME;->a()Lcom/google/android/apps/inputmethod/libs/framework/keyboard/IKeyboardTheme;

    move-result-object v0

    .line 149
    if-eqz v0, :cond_0

    .line 150
    new-instance v1, Landroid/view/ContextThemeWrapper;

    const/4 v2, 0x0

    invoke-direct {v1, p0, v2}, Landroid/view/ContextThemeWrapper;-><init>(Landroid/content/Context;I)V

    .line 151
    invoke-virtual {v1}, Landroid/view/ContextThemeWrapper;->getTheme()Landroid/content/res/Resources$Theme;

    move-result-object v2

    invoke-virtual {p0}, Landroid/content/Context;->getTheme()Landroid/content/res/Resources$Theme;

    move-result-object p0

    invoke-virtual {v2, p0}, Landroid/content/res/Resources$Theme;->setTo(Landroid/content/res/Resources$Theme;)V

    .line 152
    invoke-interface {v0, v1}, Lcom/google/android/apps/inputmethod/libs/framework/keyboard/IKeyboardTheme;->applyToContext(Landroid/content/Context;)V

    .line 153
    return-object v1

    .line 156
    :cond_0
    return-object p0
.end method

.method public static toggle()Z
    .locals 1

    .line 83
    invoke-static {}, Lcom/google/android/inputmethod/pinyin/ClipboardPanelCompat;->isShowing()Z

    move-result v0

    if-eqz v0, :cond_0

    .line 84
    invoke-static {}, Lcom/google/android/inputmethod/pinyin/ClipboardPanelCompat;->hide()Z

    .line 85
    const/4 v0, 0x1

    return v0

    .line 87
    :cond_0
    invoke-static {}, Lcom/google/android/inputmethod/pinyin/ClipboardPanelCompat;->show()Z

    move-result v0

    return v0
.end method
