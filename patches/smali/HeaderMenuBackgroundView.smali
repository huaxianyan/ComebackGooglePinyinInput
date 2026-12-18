.class public final Lcom/google/android/inputmethod/pinyin/HeaderMenuBackgroundView;
.super Landroid/widget/ImageView;
.source "HeaderMenuBackgroundView.java"

# interfaces
.implements Landroid/content/SharedPreferences$OnSharedPreferenceChangeListener;


# instance fields
.field private final borderKey:Ljava/lang/String;

.field private final borderedAlpha:F

.field private preferences:Landroid/content/SharedPreferences;


# direct methods
.method public constructor <init>(Landroid/content/Context;Landroid/util/AttributeSet;)V
    .locals 3

    .line 18
    invoke-direct {p0, p1, p2}, Landroid/widget/ImageView;-><init>(Landroid/content/Context;Landroid/util/AttributeSet;)V

    .line 19
    invoke-virtual {p0}, Lcom/google/android/inputmethod/pinyin/HeaderMenuBackgroundView;->getAlpha()F

    move-result p2

    iput p2, p0, Lcom/google/android/inputmethod/pinyin/HeaderMenuBackgroundView;->borderedAlpha:F

    .line 20
    invoke-virtual {p1}, Landroid/content/Context;->getResources()Landroid/content/res/Resources;

    move-result-object p2

    .line 21
    invoke-virtual {p1}, Landroid/content/Context;->getPackageName()Ljava/lang/String;

    move-result-object v0

    .line 20
    const-string v1, "pref_key_enable_key_border"

    const-string v2, "string"

    invoke-virtual {p2, v1, v2, v0}, Landroid/content/res/Resources;->getIdentifier(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)I

    move-result p2

    invoke-virtual {p1, p2}, Landroid/content/Context;->getString(I)Ljava/lang/String;

    move-result-object p1

    iput-object p1, p0, Lcom/google/android/inputmethod/pinyin/HeaderMenuBackgroundView;->borderKey:Ljava/lang/String;

    .line 22
    return-void
.end method

.method private ensurePreferencesBound()V
    .locals 1

    .line 50
    iget-object v0, p0, Lcom/google/android/inputmethod/pinyin/HeaderMenuBackgroundView;->preferences:Landroid/content/SharedPreferences;

    if-nez v0, :cond_1

    invoke-virtual {p0}, Lcom/google/android/inputmethod/pinyin/HeaderMenuBackgroundView;->getContext()Landroid/content/Context;

    move-result-object v0

    invoke-static {v0}, Lcom/google/android/inputmethod/pinyin/HeaderMenuBackgroundView;->isUserLocked(Landroid/content/Context;)Z

    move-result v0

    if-eqz v0, :cond_0

    goto :goto_0

    .line 51
    :cond_0
    invoke-virtual {p0}, Lcom/google/android/inputmethod/pinyin/HeaderMenuBackgroundView;->getContext()Landroid/content/Context;

    move-result-object v0

    invoke-static {v0}, Landroid/preference/PreferenceManager;->getDefaultSharedPreferences(Landroid/content/Context;)Landroid/content/SharedPreferences;

    move-result-object v0

    iput-object v0, p0, Lcom/google/android/inputmethod/pinyin/HeaderMenuBackgroundView;->preferences:Landroid/content/SharedPreferences;

    .line 52
    iget-object v0, p0, Lcom/google/android/inputmethod/pinyin/HeaderMenuBackgroundView;->preferences:Landroid/content/SharedPreferences;

    invoke-interface {v0, p0}, Landroid/content/SharedPreferences;->registerOnSharedPreferenceChangeListener(Landroid/content/SharedPreferences$OnSharedPreferenceChangeListener;)V

    .line 53
    invoke-direct {p0}, Lcom/google/android/inputmethod/pinyin/HeaderMenuBackgroundView;->updateOpacity()V

    .line 54
    return-void

    .line 50
    :cond_1
    :goto_0
    return-void
.end method

.method private static isUserLocked(Landroid/content/Context;)Z
    .locals 3

    .line 25
    const/4 v0, 0x0

    if-eqz p0, :cond_2

    sget v1, Landroid/os/Build$VERSION;->SDK_INT:I

    const/16 v2, 0x18

    if-ge v1, v2, :cond_0

    goto :goto_0

    .line 28
    :cond_0
    const-class v1, Landroid/os/UserManager;

    .line 29
    invoke-virtual {p0, v1}, Landroid/content/Context;->getSystemService(Ljava/lang/Class;)Ljava/lang/Object;

    move-result-object p0

    check-cast p0, Landroid/os/UserManager;

    .line 30
    if-eqz p0, :cond_1

    invoke-virtual {p0}, Landroid/os/UserManager;->isUserUnlocked()Z

    move-result p0

    if-nez p0, :cond_1

    const/4 v0, 0x1

    :cond_1
    return v0

    .line 26
    :cond_2
    :goto_0
    return v0
.end method

.method private updateOpacity()V
    .locals 4

    .line 69
    iget-object v0, p0, Lcom/google/android/inputmethod/pinyin/HeaderMenuBackgroundView;->preferences:Landroid/content/SharedPreferences;

    const/high16 v1, 0x3f800000    # 1.0f

    if-nez v0, :cond_0

    .line 70
    invoke-virtual {p0, v1}, Lcom/google/android/inputmethod/pinyin/HeaderMenuBackgroundView;->setAlpha(F)V

    .line 71
    return-void

    .line 73
    :cond_0
    iget-object v0, p0, Lcom/google/android/inputmethod/pinyin/HeaderMenuBackgroundView;->preferences:Landroid/content/SharedPreferences;

    iget-object v2, p0, Lcom/google/android/inputmethod/pinyin/HeaderMenuBackgroundView;->borderKey:Ljava/lang/String;

    const/4 v3, 0x0

    invoke-interface {v0, v2, v3}, Landroid/content/SharedPreferences;->getBoolean(Ljava/lang/String;Z)Z

    move-result v0

    if-eqz v0, :cond_1

    iget v1, p0, Lcom/google/android/inputmethod/pinyin/HeaderMenuBackgroundView;->borderedAlpha:F

    :cond_1
    invoke-virtual {p0, v1}, Lcom/google/android/inputmethod/pinyin/HeaderMenuBackgroundView;->setAlpha(F)V

    .line 74
    return-void
.end method


# virtual methods
.method protected onAttachedToWindow()V
    .locals 1

    .line 34
    invoke-super {p0}, Landroid/widget/ImageView;->onAttachedToWindow()V

    .line 35
    invoke-virtual {p0}, Lcom/google/android/inputmethod/pinyin/HeaderMenuBackgroundView;->getContext()Landroid/content/Context;

    move-result-object v0

    invoke-static {v0}, Lcom/google/android/inputmethod/pinyin/HeaderMenuBackgroundView;->isUserLocked(Landroid/content/Context;)Z

    move-result v0

    if-eqz v0, :cond_0

    .line 36
    const/high16 v0, 0x3f800000    # 1.0f

    invoke-virtual {p0, v0}, Lcom/google/android/inputmethod/pinyin/HeaderMenuBackgroundView;->setAlpha(F)V

    .line 37
    return-void

    .line 39
    :cond_0
    invoke-virtual {p0}, Lcom/google/android/inputmethod/pinyin/HeaderMenuBackgroundView;->getContext()Landroid/content/Context;

    move-result-object v0

    invoke-static {v0}, Landroid/preference/PreferenceManager;->getDefaultSharedPreferences(Landroid/content/Context;)Landroid/content/SharedPreferences;

    move-result-object v0

    iput-object v0, p0, Lcom/google/android/inputmethod/pinyin/HeaderMenuBackgroundView;->preferences:Landroid/content/SharedPreferences;

    .line 40
    iget-object v0, p0, Lcom/google/android/inputmethod/pinyin/HeaderMenuBackgroundView;->preferences:Landroid/content/SharedPreferences;

    invoke-interface {v0, p0}, Landroid/content/SharedPreferences;->registerOnSharedPreferenceChangeListener(Landroid/content/SharedPreferences$OnSharedPreferenceChangeListener;)V

    .line 41
    invoke-direct {p0}, Lcom/google/android/inputmethod/pinyin/HeaderMenuBackgroundView;->updateOpacity()V

    .line 42
    return-void
.end method

.method protected onDetachedFromWindow()V
    .locals 1

    .line 57
    iget-object v0, p0, Lcom/google/android/inputmethod/pinyin/HeaderMenuBackgroundView;->preferences:Landroid/content/SharedPreferences;

    if-eqz v0, :cond_0

    .line 58
    iget-object v0, p0, Lcom/google/android/inputmethod/pinyin/HeaderMenuBackgroundView;->preferences:Landroid/content/SharedPreferences;

    invoke-interface {v0, p0}, Landroid/content/SharedPreferences;->unregisterOnSharedPreferenceChangeListener(Landroid/content/SharedPreferences$OnSharedPreferenceChangeListener;)V

    .line 59
    const/4 v0, 0x0

    iput-object v0, p0, Lcom/google/android/inputmethod/pinyin/HeaderMenuBackgroundView;->preferences:Landroid/content/SharedPreferences;

    .line 61
    :cond_0
    invoke-super {p0}, Landroid/widget/ImageView;->onDetachedFromWindow()V

    .line 62
    return-void
.end method

.method protected onDraw(Landroid/graphics/Canvas;)V
    .locals 0

    .line 45
    invoke-direct {p0}, Lcom/google/android/inputmethod/pinyin/HeaderMenuBackgroundView;->ensurePreferencesBound()V

    .line 46
    invoke-super {p0, p1}, Landroid/widget/ImageView;->onDraw(Landroid/graphics/Canvas;)V

    .line 47
    return-void
.end method

.method public onSharedPreferenceChanged(Landroid/content/SharedPreferences;Ljava/lang/String;)V
    .locals 0

    .line 65
    iget-object p1, p0, Lcom/google/android/inputmethod/pinyin/HeaderMenuBackgroundView;->borderKey:Ljava/lang/String;

    invoke-virtual {p1, p2}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result p1

    if-eqz p1, :cond_0

    invoke-direct {p0}, Lcom/google/android/inputmethod/pinyin/HeaderMenuBackgroundView;->updateOpacity()V

    .line 66
    :cond_0
    return-void
.end method
