.class final Lcom/google/android/inputmethod/pinyin/FloatingKeyboardCompat$PortraitResourcesContext;
.super Landroid/view/ContextThemeWrapper;
.source "FloatingKeyboardCompat.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lcom/google/android/inputmethod/pinyin/FloatingKeyboardCompat;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x1a
    name = "PortraitResourcesContext"
.end annotation


# instance fields
.field private final configuration:Landroid/content/res/Configuration;

.field private resources:Landroid/content/res/Resources;


# direct methods
.method constructor <init>(Landroid/content/Context;Landroid/content/res/Configuration;)V
    .locals 1

    .line 797
    const/4 v0, 0x0

    invoke-direct {p0, p1, v0}, Landroid/view/ContextThemeWrapper;-><init>(Landroid/content/Context;I)V

    .line 798
    iput-object p2, p0, Lcom/google/android/inputmethod/pinyin/FloatingKeyboardCompat$PortraitResourcesContext;->configuration:Landroid/content/res/Configuration;

    .line 799
    return-void
.end method


# virtual methods
.method public getResources()Landroid/content/res/Resources;
    .locals 2

    .line 803
    iget-object v0, p0, Lcom/google/android/inputmethod/pinyin/FloatingKeyboardCompat$PortraitResourcesContext;->resources:Landroid/content/res/Resources;

    if-nez v0, :cond_0

    .line 804
    invoke-virtual {p0}, Lcom/google/android/inputmethod/pinyin/FloatingKeyboardCompat$PortraitResourcesContext;->getBaseContext()Landroid/content/Context;

    move-result-object v0

    iget-object v1, p0, Lcom/google/android/inputmethod/pinyin/FloatingKeyboardCompat$PortraitResourcesContext;->configuration:Landroid/content/res/Configuration;

    .line 805
    invoke-virtual {v0, v1}, Landroid/content/Context;->createConfigurationContext(Landroid/content/res/Configuration;)Landroid/content/Context;

    move-result-object v0

    .line 806
    invoke-virtual {v0}, Landroid/content/Context;->getResources()Landroid/content/res/Resources;

    move-result-object v0

    iput-object v0, p0, Lcom/google/android/inputmethod/pinyin/FloatingKeyboardCompat$PortraitResourcesContext;->resources:Landroid/content/res/Resources;

    .line 808
    :cond_0
    iget-object v0, p0, Lcom/google/android/inputmethod/pinyin/FloatingKeyboardCompat$PortraitResourcesContext;->resources:Landroid/content/res/Resources;

    return-object v0
.end method
