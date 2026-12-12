.class public final Lcom/google/android/inputmethod/pinyin/headerplatform/HeaderPlatformHostView;
.super Landroid/widget/FrameLayout;
.source "HeaderPlatformHostView.java"

# interfaces
.implements Lcom/google/android/inputmethod/pinyin/headerplatform/HeaderRenderPlanListener;
.implements Lcom/google/android/inputmethod/pinyin/headerplatform/HeaderNativeCandidateStateListener;


# annotations
.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Lcom/google/android/inputmethod/pinyin/headerplatform/HeaderPlatformHostView$RenderedSlot;,
        Lcom/google/android/inputmethod/pinyin/headerplatform/HeaderPlatformHostView$PendingSlot;
    }
.end annotation


# instance fields
.field private appliedRenderGeneration:J

.field private boundHeaderToken:J

.field private final centerHost:Landroid/widget/FrameLayout;

.field private final centerSlot:Lcom/google/android/inputmethod/pinyin/headerplatform/HeaderPlatformHostView$RenderedSlot;

.field private chromeFactory:Lcom/google/android/inputmethod/pinyin/headerplatform/HeaderChromeFactory;

.field private controller:Lcom/google/android/inputmethod/pinyin/headerplatform/HeaderPlatformController;

.field private currentPlan:Lcom/google/android/inputmethod/pinyin/headerplatform/HeaderRenderPlan;

.field private final leadingHost:Landroid/widget/FrameLayout;

.field private final leadingSlot:Lcom/google/android/inputmethod/pinyin/headerplatform/HeaderPlatformHostView$RenderedSlot;

.field private nativeCandidateSource:Lcom/google/android/inputmethod/pinyin/headerplatform/HeaderNativeCandidateSource;

.field private nativeLayer:Landroid/view/View;

.field private final renderers:Lcom/google/android/inputmethod/pinyin/headerplatform/HeaderRendererRegistry;

.field private final trailingHost:Landroid/widget/FrameLayout;

.field private final trailingSlot:Lcom/google/android/inputmethod/pinyin/headerplatform/HeaderPlatformHostView$RenderedSlot;


# direct methods
.method public constructor <init>(Landroid/content/Context;)V
    .locals 1

    .line 31
    const/4 v0, 0x0

    invoke-direct {p0, p1, v0}, Lcom/google/android/inputmethod/pinyin/headerplatform/HeaderPlatformHostView;-><init>(Landroid/content/Context;Landroid/util/AttributeSet;)V

    .line 32
    return-void
.end method

.method public constructor <init>(Landroid/content/Context;Landroid/util/AttributeSet;)V
    .locals 2

    .line 35
    invoke-direct {p0, p1, p2}, Landroid/widget/FrameLayout;-><init>(Landroid/content/Context;Landroid/util/AttributeSet;)V

    .line 18
    new-instance p2, Lcom/google/android/inputmethod/pinyin/headerplatform/HeaderRendererRegistry;

    invoke-direct {p2}, Lcom/google/android/inputmethod/pinyin/headerplatform/HeaderRendererRegistry;-><init>()V

    iput-object p2, p0, Lcom/google/android/inputmethod/pinyin/headerplatform/HeaderPlatformHostView;->renderers:Lcom/google/android/inputmethod/pinyin/headerplatform/HeaderRendererRegistry;

    .line 27
    invoke-static {}, Lcom/google/android/inputmethod/pinyin/headerplatform/HeaderRenderPlan;->idle()Lcom/google/android/inputmethod/pinyin/headerplatform/HeaderRenderPlan;

    move-result-object p2

    iput-object p2, p0, Lcom/google/android/inputmethod/pinyin/headerplatform/HeaderPlatformHostView;->currentPlan:Lcom/google/android/inputmethod/pinyin/headerplatform/HeaderRenderPlan;

    .line 36
    const/4 p2, 0x1

    invoke-virtual {p0, p2}, Lcom/google/android/inputmethod/pinyin/headerplatform/HeaderPlatformHostView;->setClipChildren(Z)V

    .line 37
    invoke-virtual {p0, p2}, Lcom/google/android/inputmethod/pinyin/headerplatform/HeaderPlatformHostView;->setClipToPadding(Z)V

    .line 38
    const/4 v0, 0x0

    invoke-virtual {p0, v0}, Lcom/google/android/inputmethod/pinyin/headerplatform/HeaderPlatformHostView;->setSaveEnabled(Z)V

    .line 39
    const/16 v1, 0x8

    invoke-virtual {p0, v1}, Lcom/google/android/inputmethod/pinyin/headerplatform/HeaderPlatformHostView;->setVisibility(I)V

    .line 40
    invoke-static {p1}, Lcom/google/android/inputmethod/pinyin/headerplatform/HeaderPlatformHostView;->newContainer(Landroid/content/Context;)Landroid/widget/FrameLayout;

    move-result-object v1

    iput-object v1, p0, Lcom/google/android/inputmethod/pinyin/headerplatform/HeaderPlatformHostView;->leadingHost:Landroid/widget/FrameLayout;

    .line 41
    invoke-static {p1}, Lcom/google/android/inputmethod/pinyin/headerplatform/HeaderPlatformHostView;->newContainer(Landroid/content/Context;)Landroid/widget/FrameLayout;

    move-result-object v1

    iput-object v1, p0, Lcom/google/android/inputmethod/pinyin/headerplatform/HeaderPlatformHostView;->centerHost:Landroid/widget/FrameLayout;

    .line 42
    invoke-static {p1}, Lcom/google/android/inputmethod/pinyin/headerplatform/HeaderPlatformHostView;->newContainer(Landroid/content/Context;)Landroid/widget/FrameLayout;

    move-result-object p1

    iput-object p1, p0, Lcom/google/android/inputmethod/pinyin/headerplatform/HeaderPlatformHostView;->trailingHost:Landroid/widget/FrameLayout;

    .line 43
    iget-object p1, p0, Lcom/google/android/inputmethod/pinyin/headerplatform/HeaderPlatformHostView;->centerHost:Landroid/widget/FrameLayout;

    invoke-static {}, Lcom/google/android/inputmethod/pinyin/headerplatform/HeaderPlatformHostView;->matchParent()Landroid/widget/FrameLayout$LayoutParams;

    move-result-object v1

    invoke-virtual {p0, p1, v1}, Lcom/google/android/inputmethod/pinyin/headerplatform/HeaderPlatformHostView;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    .line 44
    iget-object p1, p0, Lcom/google/android/inputmethod/pinyin/headerplatform/HeaderPlatformHostView;->leadingHost:Landroid/widget/FrameLayout;

    invoke-static {}, Lcom/google/android/inputmethod/pinyin/headerplatform/HeaderPlatformHostView;->wrapContentStart()Landroid/widget/FrameLayout$LayoutParams;

    move-result-object v1

    invoke-virtual {p0, p1, v1}, Lcom/google/android/inputmethod/pinyin/headerplatform/HeaderPlatformHostView;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    .line 45
    iget-object p1, p0, Lcom/google/android/inputmethod/pinyin/headerplatform/HeaderPlatformHostView;->trailingHost:Landroid/widget/FrameLayout;

    invoke-static {}, Lcom/google/android/inputmethod/pinyin/headerplatform/HeaderPlatformHostView;->wrapContentEnd()Landroid/widget/FrameLayout$LayoutParams;

    move-result-object v1

    invoke-virtual {p0, p1, v1}, Lcom/google/android/inputmethod/pinyin/headerplatform/HeaderPlatformHostView;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    .line 46
    new-instance p1, Lcom/google/android/inputmethod/pinyin/headerplatform/HeaderPlatformHostView$RenderedSlot;

    iget-object v1, p0, Lcom/google/android/inputmethod/pinyin/headerplatform/HeaderPlatformHostView;->leadingHost:Landroid/widget/FrameLayout;

    invoke-direct {p1, v1, v0}, Lcom/google/android/inputmethod/pinyin/headerplatform/HeaderPlatformHostView$RenderedSlot;-><init>(Landroid/widget/FrameLayout;Z)V

    iput-object p1, p0, Lcom/google/android/inputmethod/pinyin/headerplatform/HeaderPlatformHostView;->leadingSlot:Lcom/google/android/inputmethod/pinyin/headerplatform/HeaderPlatformHostView$RenderedSlot;

    .line 47
    new-instance p1, Lcom/google/android/inputmethod/pinyin/headerplatform/HeaderPlatformHostView$RenderedSlot;

    iget-object v1, p0, Lcom/google/android/inputmethod/pinyin/headerplatform/HeaderPlatformHostView;->centerHost:Landroid/widget/FrameLayout;

    invoke-direct {p1, v1, p2}, Lcom/google/android/inputmethod/pinyin/headerplatform/HeaderPlatformHostView$RenderedSlot;-><init>(Landroid/widget/FrameLayout;Z)V

    iput-object p1, p0, Lcom/google/android/inputmethod/pinyin/headerplatform/HeaderPlatformHostView;->centerSlot:Lcom/google/android/inputmethod/pinyin/headerplatform/HeaderPlatformHostView$RenderedSlot;

    .line 48
    new-instance p1, Lcom/google/android/inputmethod/pinyin/headerplatform/HeaderPlatformHostView$RenderedSlot;

    iget-object p2, p0, Lcom/google/android/inputmethod/pinyin/headerplatform/HeaderPlatformHostView;->trailingHost:Landroid/widget/FrameLayout;

    invoke-direct {p1, p2, v0}, Lcom/google/android/inputmethod/pinyin/headerplatform/HeaderPlatformHostView$RenderedSlot;-><init>(Landroid/widget/FrameLayout;Z)V

    iput-object p1, p0, Lcom/google/android/inputmethod/pinyin/headerplatform/HeaderPlatformHostView;->trailingSlot:Lcom/google/android/inputmethod/pinyin/headerplatform/HeaderPlatformHostView$RenderedSlot;

    .line 49
    iget-object p1, p0, Lcom/google/android/inputmethod/pinyin/headerplatform/HeaderPlatformHostView;->renderers:Lcom/google/android/inputmethod/pinyin/headerplatform/HeaderRendererRegistry;

    new-instance p2, Lcom/google/android/inputmethod/pinyin/headerplatform/HeaderNativeActionRenderer;

    invoke-direct {p2}, Lcom/google/android/inputmethod/pinyin/headerplatform/HeaderNativeActionRenderer;-><init>()V

    invoke-virtual {p1, p2}, Lcom/google/android/inputmethod/pinyin/headerplatform/HeaderRendererRegistry;->register(Lcom/google/android/inputmethod/pinyin/headerplatform/HeaderRenderer;)V

    .line 50
    sget p1, Landroid/os/Build$VERSION;->SDK_INT:I

    const/16 p2, 0x1e

    if-lt p1, p2, :cond_0

    .line 51
    iget-object p1, p0, Lcom/google/android/inputmethod/pinyin/headerplatform/HeaderPlatformHostView;->renderers:Lcom/google/android/inputmethod/pinyin/headerplatform/HeaderRendererRegistry;

    new-instance p2, Lcom/google/android/inputmethod/pinyin/headerplatform/InlineAutofillRemoteRenderer;

    invoke-direct {p2}, Lcom/google/android/inputmethod/pinyin/headerplatform/InlineAutofillRemoteRenderer;-><init>()V

    invoke-virtual {p1, p2}, Lcom/google/android/inputmethod/pinyin/headerplatform/HeaderRendererRegistry;->register(Lcom/google/android/inputmethod/pinyin/headerplatform/HeaderRenderer;)V

    .line 53
    :cond_0
    return-void
.end method

.method static synthetic access$000(Lcom/google/android/inputmethod/pinyin/headerplatform/HeaderPlatformHostView;Lcom/google/android/inputmethod/pinyin/headerplatform/HeaderRenderPlan;)V
    .locals 0

    .line 13
    invoke-direct {p0, p1}, Lcom/google/android/inputmethod/pinyin/headerplatform/HeaderPlatformHostView;->applyPlan(Lcom/google/android/inputmethod/pinyin/headerplatform/HeaderRenderPlan;)V

    return-void
.end method

.method static synthetic access$100(Lcom/google/android/inputmethod/pinyin/headerplatform/HeaderContribution;Lcom/google/android/inputmethod/pinyin/headerplatform/HeaderContribution;)Z
    .locals 0

    .line 13
    invoke-static {p0, p1}, Lcom/google/android/inputmethod/pinyin/headerplatform/HeaderPlatformHostView;->sameContribution(Lcom/google/android/inputmethod/pinyin/headerplatform/HeaderContribution;Lcom/google/android/inputmethod/pinyin/headerplatform/HeaderContribution;)Z

    move-result p0

    return p0
.end method

.method private applyPlan(Lcom/google/android/inputmethod/pinyin/headerplatform/HeaderRenderPlan;)V
    .locals 12

    .line 154
    if-nez p1, :cond_0

    invoke-static {}, Lcom/google/android/inputmethod/pinyin/headerplatform/HeaderRenderPlan;->idle()Lcom/google/android/inputmethod/pinyin/headerplatform/HeaderRenderPlan;

    move-result-object p1

    .line 155
    :cond_0
    invoke-virtual {p1}, Lcom/google/android/inputmethod/pinyin/headerplatform/HeaderRenderPlan;->getRenderGeneration()J

    move-result-wide v0

    .line 156
    const-wide/16 v2, 0x0

    cmp-long v4, v0, v2

    if-lez v4, :cond_1

    iget-wide v4, p0, Lcom/google/android/inputmethod/pinyin/headerplatform/HeaderPlatformHostView;->appliedRenderGeneration:J

    cmp-long v6, v0, v4

    if-gez v6, :cond_1

    .line 157
    new-instance p1, Ljava/lang/StringBuilder;

    invoke-direct {p1}, Ljava/lang/StringBuilder;-><init>()V

    const-string v2, "host ignored stale plan generation="

    invoke-virtual {p1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p1

    invoke-virtual {p1, v0, v1}, Ljava/lang/StringBuilder;->append(J)Ljava/lang/StringBuilder;

    move-result-object p1

    const-string v0, " applied="

    invoke-virtual {p1, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p1

    iget-wide v0, p0, Lcom/google/android/inputmethod/pinyin/headerplatform/HeaderPlatformHostView;->appliedRenderGeneration:J

    invoke-virtual {p1, v0, v1}, Ljava/lang/StringBuilder;->append(J)Ljava/lang/StringBuilder;

    move-result-object p1

    invoke-virtual {p1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    invoke-static {p1}, Lcom/google/android/inputmethod/pinyin/headerplatform/HeaderAudit;->log(Ljava/lang/String;)V

    .line 159
    return-void

    .line 161
    :cond_1
    cmp-long v4, v0, v2

    if-lez v4, :cond_2

    iput-wide v0, p0, Lcom/google/android/inputmethod/pinyin/headerplatform/HeaderPlatformHostView;->appliedRenderGeneration:J

    .line 162
    :cond_2
    iput-object p1, p0, Lcom/google/android/inputmethod/pinyin/headerplatform/HeaderPlatformHostView;->currentPlan:Lcom/google/android/inputmethod/pinyin/headerplatform/HeaderRenderPlan;

    .line 163
    new-instance p1, Ljava/lang/StringBuilder;

    invoke-direct {p1}, Ljava/lang/StringBuilder;-><init>()V

    const-string v0, "host plan native="

    invoke-virtual {p1, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p1

    iget-object v0, p0, Lcom/google/android/inputmethod/pinyin/headerplatform/HeaderPlatformHostView;->currentPlan:Lcom/google/android/inputmethod/pinyin/headerplatform/HeaderRenderPlan;

    invoke-virtual {v0}, Lcom/google/android/inputmethod/pinyin/headerplatform/HeaderRenderPlan;->isNativeOwned()Z

    move-result v0

    invoke-virtual {p1, v0}, Ljava/lang/StringBuilder;->append(Z)Ljava/lang/StringBuilder;

    move-result-object p1

    const-string v0, " idle="

    invoke-virtual {p1, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p1

    iget-object v0, p0, Lcom/google/android/inputmethod/pinyin/headerplatform/HeaderPlatformHostView;->currentPlan:Lcom/google/android/inputmethod/pinyin/headerplatform/HeaderRenderPlan;

    .line 164
    invoke-virtual {v0}, Lcom/google/android/inputmethod/pinyin/headerplatform/HeaderRenderPlan;->isIdle()Z

    move-result v0

    invoke-virtual {p1, v0}, Ljava/lang/StringBuilder;->append(Z)Ljava/lang/StringBuilder;

    move-result-object p1

    const-string v0, " center="

    invoke-virtual {p1, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p1

    iget-object v0, p0, Lcom/google/android/inputmethod/pinyin/headerplatform/HeaderPlatformHostView;->currentPlan:Lcom/google/android/inputmethod/pinyin/headerplatform/HeaderRenderPlan;

    .line 165
    invoke-virtual {v0}, Lcom/google/android/inputmethod/pinyin/headerplatform/HeaderRenderPlan;->getCenter()Lcom/google/android/inputmethod/pinyin/headerplatform/HeaderContribution;

    move-result-object v0

    const/4 v1, 0x0

    if-eqz v0, :cond_3

    const/4 v0, 0x1

    goto :goto_0

    :cond_3
    const/4 v0, 0x0

    :goto_0
    invoke-virtual {p1, v0}, Ljava/lang/StringBuilder;->append(Z)Ljava/lang/StringBuilder;

    move-result-object p1

    invoke-virtual {p1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    .line 163
    invoke-static {p1}, Lcom/google/android/inputmethod/pinyin/headerplatform/HeaderAudit;->log(Ljava/lang/String;)V

    .line 166
    iget-object p1, p0, Lcom/google/android/inputmethod/pinyin/headerplatform/HeaderPlatformHostView;->currentPlan:Lcom/google/android/inputmethod/pinyin/headerplatform/HeaderRenderPlan;

    invoke-virtual {p1}, Lcom/google/android/inputmethod/pinyin/headerplatform/HeaderRenderPlan;->isNativeOwned()Z

    move-result p1

    const/16 v2, 0x8

    if-eqz p1, :cond_5

    .line 169
    invoke-virtual {p0, v2}, Lcom/google/android/inputmethod/pinyin/headerplatform/HeaderPlatformHostView;->setVisibility(I)V

    .line 170
    iget-object p1, p0, Lcom/google/android/inputmethod/pinyin/headerplatform/HeaderPlatformHostView;->nativeLayer:Landroid/view/View;

    if-eqz p1, :cond_4

    iget-object p1, p0, Lcom/google/android/inputmethod/pinyin/headerplatform/HeaderPlatformHostView;->nativeLayer:Landroid/view/View;

    invoke-virtual {p1, v1}, Landroid/view/View;->setVisibility(I)V

    .line 171
    :cond_4
    return-void

    .line 173
    :cond_5
    iget-object p1, p0, Lcom/google/android/inputmethod/pinyin/headerplatform/HeaderPlatformHostView;->currentPlan:Lcom/google/android/inputmethod/pinyin/headerplatform/HeaderRenderPlan;

    invoke-virtual {p1}, Lcom/google/android/inputmethod/pinyin/headerplatform/HeaderRenderPlan;->isIdle()Z

    move-result p1

    if-eqz p1, :cond_7

    .line 174
    invoke-direct {p0}, Lcom/google/android/inputmethod/pinyin/headerplatform/HeaderPlatformHostView;->clearContainers()V

    .line 175
    invoke-virtual {p0, v2}, Lcom/google/android/inputmethod/pinyin/headerplatform/HeaderPlatformHostView;->setVisibility(I)V

    .line 176
    iget-object p1, p0, Lcom/google/android/inputmethod/pinyin/headerplatform/HeaderPlatformHostView;->nativeLayer:Landroid/view/View;

    if-eqz p1, :cond_6

    iget-object p1, p0, Lcom/google/android/inputmethod/pinyin/headerplatform/HeaderPlatformHostView;->nativeLayer:Landroid/view/View;

    invoke-virtual {p1, v1}, Landroid/view/View;->setVisibility(I)V

    .line 177
    :cond_6
    return-void

    .line 179
    :cond_7
    nop

    .line 180
    nop

    .line 181
    nop

    .line 183
    const/4 p1, 0x0

    :try_start_0
    iget-object v0, p0, Lcom/google/android/inputmethod/pinyin/headerplatform/HeaderPlatformHostView;->currentPlan:Lcom/google/android/inputmethod/pinyin/headerplatform/HeaderRenderPlan;

    invoke-virtual {v0}, Lcom/google/android/inputmethod/pinyin/headerplatform/HeaderRenderPlan;->getRenderGeneration()J

    move-result-wide v6

    .line 184
    iget-object v3, p0, Lcom/google/android/inputmethod/pinyin/headerplatform/HeaderPlatformHostView;->leadingSlot:Lcom/google/android/inputmethod/pinyin/headerplatform/HeaderPlatformHostView$RenderedSlot;

    invoke-virtual {p0}, Lcom/google/android/inputmethod/pinyin/headerplatform/HeaderPlatformHostView;->getContext()Landroid/content/Context;

    move-result-object v4

    iget-object v0, p0, Lcom/google/android/inputmethod/pinyin/headerplatform/HeaderPlatformHostView;->currentPlan:Lcom/google/android/inputmethod/pinyin/headerplatform/HeaderRenderPlan;

    invoke-virtual {v0}, Lcom/google/android/inputmethod/pinyin/headerplatform/HeaderRenderPlan;->getLeading()Lcom/google/android/inputmethod/pinyin/headerplatform/HeaderContribution;

    move-result-object v5

    iget-object v8, p0, Lcom/google/android/inputmethod/pinyin/headerplatform/HeaderPlatformHostView;->renderers:Lcom/google/android/inputmethod/pinyin/headerplatform/HeaderRendererRegistry;

    iget-object v9, p0, Lcom/google/android/inputmethod/pinyin/headerplatform/HeaderPlatformHostView;->chromeFactory:Lcom/google/android/inputmethod/pinyin/headerplatform/HeaderChromeFactory;

    invoke-virtual/range {v3 .. v9}, Lcom/google/android/inputmethod/pinyin/headerplatform/HeaderPlatformHostView$RenderedSlot;->prepare(Landroid/content/Context;Lcom/google/android/inputmethod/pinyin/headerplatform/HeaderContribution;JLcom/google/android/inputmethod/pinyin/headerplatform/HeaderRendererRegistry;Lcom/google/android/inputmethod/pinyin/headerplatform/HeaderChromeFactory;)Lcom/google/android/inputmethod/pinyin/headerplatform/HeaderPlatformHostView$PendingSlot;

    move-result-object v10
    :try_end_0
    .catch Ljava/lang/RuntimeException; {:try_start_0 .. :try_end_0} :catch_2

    .line 186
    :try_start_1
    iget-object v3, p0, Lcom/google/android/inputmethod/pinyin/headerplatform/HeaderPlatformHostView;->centerSlot:Lcom/google/android/inputmethod/pinyin/headerplatform/HeaderPlatformHostView$RenderedSlot;

    invoke-virtual {p0}, Lcom/google/android/inputmethod/pinyin/headerplatform/HeaderPlatformHostView;->getContext()Landroid/content/Context;

    move-result-object v4

    iget-object v0, p0, Lcom/google/android/inputmethod/pinyin/headerplatform/HeaderPlatformHostView;->currentPlan:Lcom/google/android/inputmethod/pinyin/headerplatform/HeaderRenderPlan;

    invoke-virtual {v0}, Lcom/google/android/inputmethod/pinyin/headerplatform/HeaderRenderPlan;->getCenter()Lcom/google/android/inputmethod/pinyin/headerplatform/HeaderContribution;

    move-result-object v5

    iget-object v8, p0, Lcom/google/android/inputmethod/pinyin/headerplatform/HeaderPlatformHostView;->renderers:Lcom/google/android/inputmethod/pinyin/headerplatform/HeaderRendererRegistry;

    iget-object v9, p0, Lcom/google/android/inputmethod/pinyin/headerplatform/HeaderPlatformHostView;->chromeFactory:Lcom/google/android/inputmethod/pinyin/headerplatform/HeaderChromeFactory;

    invoke-virtual/range {v3 .. v9}, Lcom/google/android/inputmethod/pinyin/headerplatform/HeaderPlatformHostView$RenderedSlot;->prepare(Landroid/content/Context;Lcom/google/android/inputmethod/pinyin/headerplatform/HeaderContribution;JLcom/google/android/inputmethod/pinyin/headerplatform/HeaderRendererRegistry;Lcom/google/android/inputmethod/pinyin/headerplatform/HeaderChromeFactory;)Lcom/google/android/inputmethod/pinyin/headerplatform/HeaderPlatformHostView$PendingSlot;

    move-result-object v11
    :try_end_1
    .catch Ljava/lang/RuntimeException; {:try_start_1 .. :try_end_1} :catch_1

    .line 188
    :try_start_2
    iget-object v3, p0, Lcom/google/android/inputmethod/pinyin/headerplatform/HeaderPlatformHostView;->trailingSlot:Lcom/google/android/inputmethod/pinyin/headerplatform/HeaderPlatformHostView$RenderedSlot;

    invoke-virtual {p0}, Lcom/google/android/inputmethod/pinyin/headerplatform/HeaderPlatformHostView;->getContext()Landroid/content/Context;

    move-result-object v4

    iget-object v0, p0, Lcom/google/android/inputmethod/pinyin/headerplatform/HeaderPlatformHostView;->currentPlan:Lcom/google/android/inputmethod/pinyin/headerplatform/HeaderRenderPlan;

    invoke-virtual {v0}, Lcom/google/android/inputmethod/pinyin/headerplatform/HeaderRenderPlan;->getTrailing()Lcom/google/android/inputmethod/pinyin/headerplatform/HeaderContribution;

    move-result-object v5

    iget-object v8, p0, Lcom/google/android/inputmethod/pinyin/headerplatform/HeaderPlatformHostView;->renderers:Lcom/google/android/inputmethod/pinyin/headerplatform/HeaderRendererRegistry;

    iget-object v9, p0, Lcom/google/android/inputmethod/pinyin/headerplatform/HeaderPlatformHostView;->chromeFactory:Lcom/google/android/inputmethod/pinyin/headerplatform/HeaderChromeFactory;

    invoke-virtual/range {v3 .. v9}, Lcom/google/android/inputmethod/pinyin/headerplatform/HeaderPlatformHostView$RenderedSlot;->prepare(Landroid/content/Context;Lcom/google/android/inputmethod/pinyin/headerplatform/HeaderContribution;JLcom/google/android/inputmethod/pinyin/headerplatform/HeaderRendererRegistry;Lcom/google/android/inputmethod/pinyin/headerplatform/HeaderChromeFactory;)Lcom/google/android/inputmethod/pinyin/headerplatform/HeaderPlatformHostView$PendingSlot;

    move-result-object p1

    .line 190
    invoke-virtual {v10}, Lcom/google/android/inputmethod/pinyin/headerplatform/HeaderPlatformHostView$PendingSlot;->commit()V

    .line 191
    invoke-virtual {v11}, Lcom/google/android/inputmethod/pinyin/headerplatform/HeaderPlatformHostView$PendingSlot;->commit()V

    .line 192
    invoke-virtual {p1}, Lcom/google/android/inputmethod/pinyin/headerplatform/HeaderPlatformHostView$PendingSlot;->commit()V

    .line 193
    iget-object v0, p0, Lcom/google/android/inputmethod/pinyin/headerplatform/HeaderPlatformHostView;->nativeLayer:Landroid/view/View;

    if-eqz v0, :cond_8

    iget-object v0, p0, Lcom/google/android/inputmethod/pinyin/headerplatform/HeaderPlatformHostView;->nativeLayer:Landroid/view/View;

    const/4 v3, 0x4

    invoke-virtual {v0, v3}, Landroid/view/View;->setVisibility(I)V

    .line 194
    :cond_8
    invoke-virtual {p0, v1}, Lcom/google/android/inputmethod/pinyin/headerplatform/HeaderPlatformHostView;->setVisibility(I)V

    .line 195
    invoke-virtual {p0}, Lcom/google/android/inputmethod/pinyin/headerplatform/HeaderPlatformHostView;->bringToFront()V

    .line 196
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    const-string v3, "host visible child="

    invoke-virtual {v0, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {p0}, Lcom/google/android/inputmethod/pinyin/headerplatform/HeaderPlatformHostView;->getChildCount()I

    move-result v3

    invoke-virtual {v0, v3}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-static {v0}, Lcom/google/android/inputmethod/pinyin/headerplatform/HeaderAudit;->log(Ljava/lang/String;)V
    :try_end_2
    .catch Ljava/lang/RuntimeException; {:try_start_2 .. :try_end_2} :catch_0

    .line 209
    goto :goto_3

    .line 197
    :catch_0
    move-exception v0

    move-object v3, v0

    move-object v0, p1

    goto :goto_1

    :catch_1
    move-exception v0

    move-object v11, p1

    move-object v3, v0

    move-object v0, v11

    :goto_1
    move-object p1, v10

    goto :goto_2

    :catch_2
    move-exception v0

    move-object v11, p1

    move-object v3, v0

    move-object v0, v11

    .line 198
    :goto_2
    new-instance v4, Ljava/lang/StringBuilder;

    invoke-direct {v4}, Ljava/lang/StringBuilder;-><init>()V

    const-string v5, "host render failed type="

    invoke-virtual {v4, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v4

    .line 199
    invoke-virtual {v3}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    move-result-object v3

    invoke-virtual {v3}, Ljava/lang/Class;->getSimpleName()Ljava/lang/String;

    move-result-object v3

    invoke-virtual {v4, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v3

    invoke-virtual {v3}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v3

    .line 198
    invoke-static {v3}, Lcom/google/android/inputmethod/pinyin/headerplatform/HeaderAudit;->log(Ljava/lang/String;)V

    .line 200
    if-eqz p1, :cond_9

    invoke-virtual {p1}, Lcom/google/android/inputmethod/pinyin/headerplatform/HeaderPlatformHostView$PendingSlot;->cancel()V

    .line 201
    :cond_9
    if-eqz v11, :cond_a

    invoke-virtual {v11}, Lcom/google/android/inputmethod/pinyin/headerplatform/HeaderPlatformHostView$PendingSlot;->cancel()V

    .line 202
    :cond_a
    if-eqz v0, :cond_b

    invoke-virtual {v0}, Lcom/google/android/inputmethod/pinyin/headerplatform/HeaderPlatformHostView$PendingSlot;->cancel()V

    .line 206
    :cond_b
    invoke-virtual {p0, v2}, Lcom/google/android/inputmethod/pinyin/headerplatform/HeaderPlatformHostView;->setVisibility(I)V

    .line 207
    iget-object p1, p0, Lcom/google/android/inputmethod/pinyin/headerplatform/HeaderPlatformHostView;->nativeLayer:Landroid/view/View;

    if-eqz p1, :cond_c

    iget-object p1, p0, Lcom/google/android/inputmethod/pinyin/headerplatform/HeaderPlatformHostView;->nativeLayer:Landroid/view/View;

    invoke-virtual {p1, v1}, Landroid/view/View;->setVisibility(I)V

    .line 208
    :cond_c
    invoke-static {}, Lcom/google/android/inputmethod/pinyin/headerplatform/HeaderRenderPlan;->idle()Lcom/google/android/inputmethod/pinyin/headerplatform/HeaderRenderPlan;

    move-result-object p1

    iput-object p1, p0, Lcom/google/android/inputmethod/pinyin/headerplatform/HeaderPlatformHostView;->currentPlan:Lcom/google/android/inputmethod/pinyin/headerplatform/HeaderRenderPlan;

    .line 210
    :goto_3
    return-void
.end method

.method private attachToChrome()V
    .locals 4

    .line 75
    invoke-virtual {p0}, Lcom/google/android/inputmethod/pinyin/headerplatform/HeaderPlatformHostView;->getContext()Landroid/content/Context;

    move-result-object v0

    invoke-static {v0}, Lcom/google/android/inputmethod/pinyin/headerplatform/HeaderAudit;->remember(Landroid/content/Context;)V

    .line 76
    invoke-virtual {p0}, Lcom/google/android/inputmethod/pinyin/headerplatform/HeaderPlatformHostView;->getContext()Landroid/content/Context;

    move-result-object v0

    invoke-static {v0}, Lcom/google/android/inputmethod/pinyin/headerplatform/HeaderPlatformOwners;->find(Landroid/content/Context;)Lcom/google/android/inputmethod/pinyin/headerplatform/HeaderPlatformOwner;

    move-result-object v0

    .line 77
    const/16 v1, 0x8

    const-string v2, "HeaderPlatformAudit"

    if-nez v0, :cond_0

    .line 78
    const-string v0, "host attach skipped: owner missing"

    invoke-static {v2, v0}, Landroid/util/Log;->w(Ljava/lang/String;Ljava/lang/String;)I

    .line 79
    invoke-virtual {p0, v1}, Lcom/google/android/inputmethod/pinyin/headerplatform/HeaderPlatformHostView;->setVisibility(I)V

    .line 80
    return-void

    .line 82
    :cond_0
    invoke-direct {p0}, Lcom/google/android/inputmethod/pinyin/headerplatform/HeaderPlatformHostView;->findNativeLayer()Landroid/view/View;

    move-result-object v3

    iput-object v3, p0, Lcom/google/android/inputmethod/pinyin/headerplatform/HeaderPlatformHostView;->nativeLayer:Landroid/view/View;

    .line 83
    iget-object v3, p0, Lcom/google/android/inputmethod/pinyin/headerplatform/HeaderPlatformHostView;->nativeLayer:Landroid/view/View;

    if-nez v3, :cond_1

    .line 84
    const-string v0, "host attach skipped: native layer missing"

    invoke-static {v2, v0}, Landroid/util/Log;->w(Ljava/lang/String;Ljava/lang/String;)I

    .line 85
    invoke-virtual {p0, v1}, Lcom/google/android/inputmethod/pinyin/headerplatform/HeaderPlatformHostView;->setVisibility(I)V

    .line 86
    return-void

    .line 88
    :cond_1
    invoke-direct {p0}, Lcom/google/android/inputmethod/pinyin/headerplatform/HeaderPlatformHostView;->findNearestChromeFactory()Lcom/google/android/inputmethod/pinyin/headerplatform/HeaderChromeFactory;

    move-result-object v3

    iput-object v3, p0, Lcom/google/android/inputmethod/pinyin/headerplatform/HeaderPlatformHostView;->chromeFactory:Lcom/google/android/inputmethod/pinyin/headerplatform/HeaderChromeFactory;

    .line 89
    iget-object v3, p0, Lcom/google/android/inputmethod/pinyin/headerplatform/HeaderPlatformHostView;->chromeFactory:Lcom/google/android/inputmethod/pinyin/headerplatform/HeaderChromeFactory;

    if-eqz v3, :cond_4

    iget-object v3, p0, Lcom/google/android/inputmethod/pinyin/headerplatform/HeaderPlatformHostView;->chromeFactory:Lcom/google/android/inputmethod/pinyin/headerplatform/HeaderChromeFactory;

    instance-of v3, v3, Lcom/google/android/inputmethod/pinyin/headerplatform/HeaderNativeCandidateSource;

    if-nez v3, :cond_2

    goto :goto_1

    .line 94
    :cond_2
    iget-object v1, p0, Lcom/google/android/inputmethod/pinyin/headerplatform/HeaderPlatformHostView;->chromeFactory:Lcom/google/android/inputmethod/pinyin/headerplatform/HeaderChromeFactory;

    check-cast v1, Lcom/google/android/inputmethod/pinyin/headerplatform/HeaderNativeCandidateSource;

    iput-object v1, p0, Lcom/google/android/inputmethod/pinyin/headerplatform/HeaderPlatformHostView;->nativeCandidateSource:Lcom/google/android/inputmethod/pinyin/headerplatform/HeaderNativeCandidateSource;

    .line 95
    invoke-interface {v0}, Lcom/google/android/inputmethod/pinyin/headerplatform/HeaderPlatformOwner;->getHeaderPlatformController()Lcom/google/android/inputmethod/pinyin/headerplatform/HeaderPlatformController;

    move-result-object v0

    iput-object v0, p0, Lcom/google/android/inputmethod/pinyin/headerplatform/HeaderPlatformHostView;->controller:Lcom/google/android/inputmethod/pinyin/headerplatform/HeaderPlatformController;

    .line 96
    iget-object v0, p0, Lcom/google/android/inputmethod/pinyin/headerplatform/HeaderPlatformHostView;->chromeFactory:Lcom/google/android/inputmethod/pinyin/headerplatform/HeaderChromeFactory;

    invoke-interface {v0}, Lcom/google/android/inputmethod/pinyin/headerplatform/HeaderChromeFactory;->captureNativeChrome()Lcom/google/android/inputmethod/pinyin/headerplatform/HeaderNativeChromeSnapshot;

    move-result-object v0

    .line 97
    iget-object v1, p0, Lcom/google/android/inputmethod/pinyin/headerplatform/HeaderPlatformHostView;->controller:Lcom/google/android/inputmethod/pinyin/headerplatform/HeaderPlatformController;

    .line 98
    if-nez v0, :cond_3

    const/4 v0, 0x0

    goto :goto_0

    :cond_3
    invoke-virtual {v0}, Lcom/google/android/inputmethod/pinyin/headerplatform/HeaderNativeChromeSnapshot;->getCandidateTextColor()Ljava/lang/Integer;

    move-result-object v0

    .line 97
    :goto_0
    invoke-virtual {v1, p0, v0}, Lcom/google/android/inputmethod/pinyin/headerplatform/HeaderPlatformController;->bindHost(Lcom/google/android/inputmethod/pinyin/headerplatform/HeaderRenderPlanListener;Ljava/lang/Integer;)Lcom/google/android/inputmethod/pinyin/headerplatform/HeaderHandle;

    move-result-object v0

    .line 98
    invoke-virtual {v0}, Lcom/google/android/inputmethod/pinyin/headerplatform/HeaderHandle;->getToken()J

    move-result-wide v0

    iput-wide v0, p0, Lcom/google/android/inputmethod/pinyin/headerplatform/HeaderPlatformHostView;->boundHeaderToken:J

    .line 99
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    const-string v1, "host attached token="

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    iget-wide v1, p0, Lcom/google/android/inputmethod/pinyin/headerplatform/HeaderPlatformHostView;->boundHeaderToken:J

    invoke-virtual {v0, v1, v2}, Ljava/lang/StringBuilder;->append(J)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-static {v0}, Lcom/google/android/inputmethod/pinyin/headerplatform/HeaderAudit;->log(Ljava/lang/String;)V

    .line 100
    iget-object v0, p0, Lcom/google/android/inputmethod/pinyin/headerplatform/HeaderPlatformHostView;->nativeCandidateSource:Lcom/google/android/inputmethod/pinyin/headerplatform/HeaderNativeCandidateSource;

    invoke-interface {v0, p0}, Lcom/google/android/inputmethod/pinyin/headerplatform/HeaderNativeCandidateSource;->setHeaderNativeCandidateStateListener(Lcom/google/android/inputmethod/pinyin/headerplatform/HeaderNativeCandidateStateListener;)V

    .line 101
    return-void

    .line 90
    :cond_4
    :goto_1
    const-string v0, "host attach skipped: chrome contract missing"

    invoke-static {v2, v0}, Landroid/util/Log;->w(Ljava/lang/String;Ljava/lang/String;)I

    .line 91
    invoke-virtual {p0, v1}, Lcom/google/android/inputmethod/pinyin/headerplatform/HeaderPlatformHostView;->setVisibility(I)V

    .line 92
    return-void
.end method

.method private clearContainers()V
    .locals 1

    .line 220
    iget-object v0, p0, Lcom/google/android/inputmethod/pinyin/headerplatform/HeaderPlatformHostView;->leadingSlot:Lcom/google/android/inputmethod/pinyin/headerplatform/HeaderPlatformHostView$RenderedSlot;

    invoke-virtual {v0}, Lcom/google/android/inputmethod/pinyin/headerplatform/HeaderPlatformHostView$RenderedSlot;->clear()V

    .line 221
    iget-object v0, p0, Lcom/google/android/inputmethod/pinyin/headerplatform/HeaderPlatformHostView;->centerSlot:Lcom/google/android/inputmethod/pinyin/headerplatform/HeaderPlatformHostView$RenderedSlot;

    invoke-virtual {v0}, Lcom/google/android/inputmethod/pinyin/headerplatform/HeaderPlatformHostView$RenderedSlot;->clear()V

    .line 222
    iget-object v0, p0, Lcom/google/android/inputmethod/pinyin/headerplatform/HeaderPlatformHostView;->trailingSlot:Lcom/google/android/inputmethod/pinyin/headerplatform/HeaderPlatformHostView$RenderedSlot;

    invoke-virtual {v0}, Lcom/google/android/inputmethod/pinyin/headerplatform/HeaderPlatformHostView$RenderedSlot;->clear()V

    .line 223
    return-void
.end method

.method private static findChromeFactory(Landroid/view/View;)Lcom/google/android/inputmethod/pinyin/headerplatform/HeaderChromeFactory;
    .locals 3

    .line 369
    instance-of v0, p0, Lcom/google/android/inputmethod/pinyin/headerplatform/HeaderChromeFactory;

    if-eqz v0, :cond_0

    check-cast p0, Lcom/google/android/inputmethod/pinyin/headerplatform/HeaderChromeFactory;

    return-object p0

    .line 370
    :cond_0
    instance-of v0, p0, Landroid/view/ViewGroup;

    const/4 v1, 0x0

    if-nez v0, :cond_1

    return-object v1

    .line 371
    :cond_1
    check-cast p0, Landroid/view/ViewGroup;

    .line 372
    const/4 v0, 0x0

    :goto_0
    invoke-virtual {p0}, Landroid/view/ViewGroup;->getChildCount()I

    move-result v2

    if-ge v0, v2, :cond_3

    .line 373
    invoke-virtual {p0, v0}, Landroid/view/ViewGroup;->getChildAt(I)Landroid/view/View;

    move-result-object v2

    invoke-static {v2}, Lcom/google/android/inputmethod/pinyin/headerplatform/HeaderPlatformHostView;->findChromeFactory(Landroid/view/View;)Lcom/google/android/inputmethod/pinyin/headerplatform/HeaderChromeFactory;

    move-result-object v2

    .line 374
    if-eqz v2, :cond_2

    return-object v2

    .line 372
    :cond_2
    add-int/lit8 v0, v0, 0x1

    goto :goto_0

    .line 376
    :cond_3
    return-object v1
.end method

.method private findNativeLayer()Landroid/view/View;
    .locals 6

    .line 345
    invoke-virtual {p0}, Lcom/google/android/inputmethod/pinyin/headerplatform/HeaderPlatformHostView;->getParent()Landroid/view/ViewParent;

    move-result-object v0

    .line 346
    instance-of v1, v0, Landroid/view/ViewGroup;

    const/4 v2, 0x0

    if-nez v1, :cond_0

    return-object v2

    .line 347
    :cond_0
    check-cast v0, Landroid/view/ViewGroup;

    .line 348
    const/4 v1, 0x0

    :goto_0
    invoke-virtual {v0}, Landroid/view/ViewGroup;->getChildCount()I

    move-result v3

    if-ge v1, v3, :cond_2

    .line 349
    invoke-virtual {v0, v1}, Landroid/view/ViewGroup;->getChildAt(I)Landroid/view/View;

    move-result-object v3

    .line 350
    invoke-virtual {v3}, Landroid/view/View;->getTag()Ljava/lang/Object;

    move-result-object v4

    .line 351
    if-eqz v4, :cond_1

    const-string v5, "header-platform-native-layer"

    invoke-virtual {v4}, Ljava/lang/Object;->toString()Ljava/lang/String;

    move-result-object v4

    invoke-virtual {v5, v4}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v4

    if-eqz v4, :cond_1

    .line 352
    return-object v3

    .line 348
    :cond_1
    add-int/lit8 v1, v1, 0x1

    goto :goto_0

    .line 355
    :cond_2
    return-object v2
.end method

.method private findNearestChromeFactory()Lcom/google/android/inputmethod/pinyin/headerplatform/HeaderChromeFactory;
    .locals 2

    .line 359
    invoke-virtual {p0}, Lcom/google/android/inputmethod/pinyin/headerplatform/HeaderPlatformHostView;->getParent()Landroid/view/ViewParent;

    move-result-object v0

    .line 360
    :goto_0
    instance-of v1, v0, Landroid/view/View;

    if-eqz v1, :cond_1

    .line 361
    move-object v1, v0

    check-cast v1, Landroid/view/View;

    invoke-static {v1}, Lcom/google/android/inputmethod/pinyin/headerplatform/HeaderPlatformHostView;->findChromeFactory(Landroid/view/View;)Lcom/google/android/inputmethod/pinyin/headerplatform/HeaderChromeFactory;

    move-result-object v1

    .line 362
    if-eqz v1, :cond_0

    return-object v1

    .line 363
    :cond_0
    invoke-interface {v0}, Landroid/view/ViewParent;->getParent()Landroid/view/ViewParent;

    move-result-object v0

    .line 364
    goto :goto_0

    .line 365
    :cond_1
    const/4 v0, 0x0

    return-object v0
.end method

.method private static matchParent()Landroid/widget/FrameLayout$LayoutParams;
    .locals 2

    .line 233
    new-instance v0, Landroid/widget/FrameLayout$LayoutParams;

    const/4 v1, -0x1

    invoke-direct {v0, v1, v1}, Landroid/widget/FrameLayout$LayoutParams;-><init>(II)V

    return-object v0
.end method

.method private static newContainer(Landroid/content/Context;)Landroid/widget/FrameLayout;
    .locals 1

    .line 226
    new-instance v0, Landroid/widget/FrameLayout;

    invoke-direct {v0, p0}, Landroid/widget/FrameLayout;-><init>(Landroid/content/Context;)V

    .line 227
    const/4 p0, 0x1

    invoke-virtual {v0, p0}, Landroid/widget/FrameLayout;->setClipChildren(Z)V

    .line 228
    invoke-virtual {v0, p0}, Landroid/widget/FrameLayout;->setClipToPadding(Z)V

    .line 229
    return-object v0
.end method

.method private releaseHost()V
    .locals 4

    .line 111
    iget-object v0, p0, Lcom/google/android/inputmethod/pinyin/headerplatform/HeaderPlatformHostView;->nativeCandidateSource:Lcom/google/android/inputmethod/pinyin/headerplatform/HeaderNativeCandidateSource;

    const/4 v1, 0x0

    if-eqz v0, :cond_0

    .line 112
    iget-object v0, p0, Lcom/google/android/inputmethod/pinyin/headerplatform/HeaderPlatformHostView;->nativeCandidateSource:Lcom/google/android/inputmethod/pinyin/headerplatform/HeaderNativeCandidateSource;

    invoke-interface {v0, v1}, Lcom/google/android/inputmethod/pinyin/headerplatform/HeaderNativeCandidateSource;->setHeaderNativeCandidateStateListener(Lcom/google/android/inputmethod/pinyin/headerplatform/HeaderNativeCandidateStateListener;)V

    .line 114
    :cond_0
    iget-object v0, p0, Lcom/google/android/inputmethod/pinyin/headerplatform/HeaderPlatformHostView;->controller:Lcom/google/android/inputmethod/pinyin/headerplatform/HeaderPlatformController;

    if-eqz v0, :cond_1

    iget-object v0, p0, Lcom/google/android/inputmethod/pinyin/headerplatform/HeaderPlatformHostView;->controller:Lcom/google/android/inputmethod/pinyin/headerplatform/HeaderPlatformController;

    invoke-virtual {v0, p0}, Lcom/google/android/inputmethod/pinyin/headerplatform/HeaderPlatformController;->unbindHost(Lcom/google/android/inputmethod/pinyin/headerplatform/HeaderRenderPlanListener;)V

    .line 115
    :cond_1
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    const-string v2, "host released token="

    invoke-virtual {v0, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    iget-wide v2, p0, Lcom/google/android/inputmethod/pinyin/headerplatform/HeaderPlatformHostView;->boundHeaderToken:J

    invoke-virtual {v0, v2, v3}, Ljava/lang/StringBuilder;->append(J)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-static {v0}, Lcom/google/android/inputmethod/pinyin/headerplatform/HeaderAudit;->log(Ljava/lang/String;)V

    .line 116
    iget-object v0, p0, Lcom/google/android/inputmethod/pinyin/headerplatform/HeaderPlatformHostView;->nativeLayer:Landroid/view/View;

    if-eqz v0, :cond_2

    iget-object v0, p0, Lcom/google/android/inputmethod/pinyin/headerplatform/HeaderPlatformHostView;->nativeLayer:Landroid/view/View;

    const/4 v2, 0x0

    invoke-virtual {v0, v2}, Landroid/view/View;->setVisibility(I)V

    .line 117
    :cond_2
    iput-object v1, p0, Lcom/google/android/inputmethod/pinyin/headerplatform/HeaderPlatformHostView;->controller:Lcom/google/android/inputmethod/pinyin/headerplatform/HeaderPlatformController;

    .line 118
    iput-object v1, p0, Lcom/google/android/inputmethod/pinyin/headerplatform/HeaderPlatformHostView;->chromeFactory:Lcom/google/android/inputmethod/pinyin/headerplatform/HeaderChromeFactory;

    .line 119
    iput-object v1, p0, Lcom/google/android/inputmethod/pinyin/headerplatform/HeaderPlatformHostView;->nativeCandidateSource:Lcom/google/android/inputmethod/pinyin/headerplatform/HeaderNativeCandidateSource;

    .line 120
    iput-object v1, p0, Lcom/google/android/inputmethod/pinyin/headerplatform/HeaderPlatformHostView;->nativeLayer:Landroid/view/View;

    .line 121
    const-wide/16 v0, 0x0

    iput-wide v0, p0, Lcom/google/android/inputmethod/pinyin/headerplatform/HeaderPlatformHostView;->boundHeaderToken:J

    .line 122
    invoke-direct {p0}, Lcom/google/android/inputmethod/pinyin/headerplatform/HeaderPlatformHostView;->clearContainers()V

    .line 123
    invoke-static {}, Lcom/google/android/inputmethod/pinyin/headerplatform/HeaderRenderPlan;->idle()Lcom/google/android/inputmethod/pinyin/headerplatform/HeaderRenderPlan;

    move-result-object v2

    iput-object v2, p0, Lcom/google/android/inputmethod/pinyin/headerplatform/HeaderPlatformHostView;->currentPlan:Lcom/google/android/inputmethod/pinyin/headerplatform/HeaderRenderPlan;

    .line 124
    iput-wide v0, p0, Lcom/google/android/inputmethod/pinyin/headerplatform/HeaderPlatformHostView;->appliedRenderGeneration:J

    .line 125
    const/16 v0, 0x8

    invoke-virtual {p0, v0}, Lcom/google/android/inputmethod/pinyin/headerplatform/HeaderPlatformHostView;->setVisibility(I)V

    .line 126
    return-void
.end method

.method private static sameContribution(Lcom/google/android/inputmethod/pinyin/headerplatform/HeaderContribution;Lcom/google/android/inputmethod/pinyin/headerplatform/HeaderContribution;)Z
    .locals 5

    .line 252
    if-eq p0, p1, :cond_1

    if-eqz p0, :cond_0

    if-eqz p1, :cond_0

    .line 253
    invoke-virtual {p0}, Lcom/google/android/inputmethod/pinyin/headerplatform/HeaderContribution;->getSessionToken()J

    move-result-wide v0

    invoke-virtual {p1}, Lcom/google/android/inputmethod/pinyin/headerplatform/HeaderContribution;->getSessionToken()J

    move-result-wide v2

    cmp-long v4, v0, v2

    if-nez v4, :cond_0

    .line 254
    invoke-virtual {p0}, Lcom/google/android/inputmethod/pinyin/headerplatform/HeaderContribution;->getHeaderToken()J

    move-result-wide v0

    invoke-virtual {p1}, Lcom/google/android/inputmethod/pinyin/headerplatform/HeaderContribution;->getHeaderToken()J

    move-result-wide v2

    cmp-long v4, v0, v2

    if-nez v4, :cond_0

    .line 255
    invoke-virtual {p0}, Lcom/google/android/inputmethod/pinyin/headerplatform/HeaderContribution;->getModuleId()Ljava/lang/String;

    move-result-object v0

    invoke-virtual {p1}, Lcom/google/android/inputmethod/pinyin/headerplatform/HeaderContribution;->getModuleId()Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v0, v1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_0

    .line 256
    invoke-virtual {p0}, Lcom/google/android/inputmethod/pinyin/headerplatform/HeaderContribution;->getStableId()Ljava/lang/String;

    move-result-object v0

    invoke-virtual {p1}, Lcom/google/android/inputmethod/pinyin/headerplatform/HeaderContribution;->getStableId()Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v0, v1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_0

    .line 257
    invoke-virtual {p0}, Lcom/google/android/inputmethod/pinyin/headerplatform/HeaderContribution;->getPresentationKind()Lcom/google/android/inputmethod/pinyin/headerplatform/HeaderPresentationKind;

    move-result-object v0

    invoke-virtual {p1}, Lcom/google/android/inputmethod/pinyin/headerplatform/HeaderContribution;->getPresentationKind()Lcom/google/android/inputmethod/pinyin/headerplatform/HeaderPresentationKind;

    move-result-object v1

    if-ne v0, v1, :cond_0

    .line 258
    invoke-virtual {p0}, Lcom/google/android/inputmethod/pinyin/headerplatform/HeaderContribution;->getPayload()Lcom/google/android/inputmethod/pinyin/headerplatform/HeaderRendererPayload;

    move-result-object p0

    invoke-virtual {p1}, Lcom/google/android/inputmethod/pinyin/headerplatform/HeaderContribution;->getPayload()Lcom/google/android/inputmethod/pinyin/headerplatform/HeaderRendererPayload;

    move-result-object p1

    if-ne p0, p1, :cond_0

    goto :goto_0

    :cond_0
    const/4 p0, 0x0

    goto :goto_1

    :cond_1
    :goto_0
    const/4 p0, 0x1

    .line 252
    :goto_1
    return p0
.end method

.method private static wrapContentEnd()Landroid/widget/FrameLayout$LayoutParams;
    .locals 3

    .line 244
    new-instance v0, Landroid/widget/FrameLayout$LayoutParams;

    const/4 v1, -0x2

    const/4 v2, -0x1

    invoke-direct {v0, v1, v2}, Landroid/widget/FrameLayout$LayoutParams;-><init>(II)V

    .line 246
    const v1, 0x800005

    iput v1, v0, Landroid/widget/FrameLayout$LayoutParams;->gravity:I

    .line 247
    return-object v0
.end method

.method private static wrapContentStart()Landroid/widget/FrameLayout$LayoutParams;
    .locals 3

    .line 237
    new-instance v0, Landroid/widget/FrameLayout$LayoutParams;

    const/4 v1, -0x2

    const/4 v2, -0x1

    invoke-direct {v0, v1, v2}, Landroid/widget/FrameLayout$LayoutParams;-><init>(II)V

    .line 239
    const v1, 0x800003

    iput v1, v0, Landroid/widget/FrameLayout$LayoutParams;->gravity:I

    .line 240
    return-object v0
.end method


# virtual methods
.method getCenterHost()Landroid/widget/FrameLayout;
    .locals 1

    .line 215
    iget-object v0, p0, Lcom/google/android/inputmethod/pinyin/headerplatform/HeaderPlatformHostView;->centerHost:Landroid/widget/FrameLayout;

    return-object v0
.end method

.method getChromeFactory()Lcom/google/android/inputmethod/pinyin/headerplatform/HeaderChromeFactory;
    .locals 1

    .line 212
    iget-object v0, p0, Lcom/google/android/inputmethod/pinyin/headerplatform/HeaderPlatformHostView;->chromeFactory:Lcom/google/android/inputmethod/pinyin/headerplatform/HeaderChromeFactory;

    return-object v0
.end method

.method getCurrentPlan()Lcom/google/android/inputmethod/pinyin/headerplatform/HeaderRenderPlan;
    .locals 1

    .line 217
    iget-object v0, p0, Lcom/google/android/inputmethod/pinyin/headerplatform/HeaderPlatformHostView;->currentPlan:Lcom/google/android/inputmethod/pinyin/headerplatform/HeaderRenderPlan;

    return-object v0
.end method

.method getLeadingHost()Landroid/widget/FrameLayout;
    .locals 1

    .line 214
    iget-object v0, p0, Lcom/google/android/inputmethod/pinyin/headerplatform/HeaderPlatformHostView;->leadingHost:Landroid/widget/FrameLayout;

    return-object v0
.end method

.method getRendererRegistry()Lcom/google/android/inputmethod/pinyin/headerplatform/HeaderRendererRegistry;
    .locals 1

    .line 213
    iget-object v0, p0, Lcom/google/android/inputmethod/pinyin/headerplatform/HeaderPlatformHostView;->renderers:Lcom/google/android/inputmethod/pinyin/headerplatform/HeaderRendererRegistry;

    return-object v0
.end method

.method getTrailingHost()Landroid/widget/FrameLayout;
    .locals 1

    .line 216
    iget-object v0, p0, Lcom/google/android/inputmethod/pinyin/headerplatform/HeaderPlatformHostView;->trailingHost:Landroid/widget/FrameLayout;

    return-object v0
.end method

.method protected onAttachedToWindow()V
    .locals 3

    .line 65
    invoke-super {p0}, Landroid/widget/FrameLayout;->onAttachedToWindow()V

    .line 67
    :try_start_0
    invoke-direct {p0}, Lcom/google/android/inputmethod/pinyin/headerplatform/HeaderPlatformHostView;->attachToChrome()V
    :try_end_0
    .catch Ljava/lang/RuntimeException; {:try_start_0 .. :try_end_0} :catch_0

    .line 71
    goto :goto_0

    .line 68
    :catch_0
    move-exception v0

    .line 69
    const-string v1, "HeaderPlatformAudit"

    const-string v2, "host attach failed, staying hidden"

    invoke-static {v1, v2, v0}, Landroid/util/Log;->w(Ljava/lang/String;Ljava/lang/String;Ljava/lang/Throwable;)I

    .line 70
    invoke-direct {p0}, Lcom/google/android/inputmethod/pinyin/headerplatform/HeaderPlatformHostView;->releaseHost()V

    .line 72
    :goto_0
    return-void
.end method

.method protected onDetachedFromWindow()V
    .locals 0

    .line 105
    invoke-direct {p0}, Lcom/google/android/inputmethod/pinyin/headerplatform/HeaderPlatformHostView;->releaseHost()V

    .line 106
    invoke-super {p0}, Landroid/widget/FrameLayout;->onDetachedFromWindow()V

    .line 107
    return-void
.end method

.method public onHeaderRenderPlanChanged(Lcom/google/android/inputmethod/pinyin/headerplatform/HeaderRenderPlan;)V
    .locals 2

    .line 144
    invoke-static {}, Landroid/os/Looper;->myLooper()Landroid/os/Looper;

    move-result-object v0

    invoke-static {}, Landroid/os/Looper;->getMainLooper()Landroid/os/Looper;

    move-result-object v1

    if-eq v0, v1, :cond_0

    .line 145
    new-instance v0, Lcom/google/android/inputmethod/pinyin/headerplatform/HeaderPlatformHostView$1;

    invoke-direct {v0, p0, p1}, Lcom/google/android/inputmethod/pinyin/headerplatform/HeaderPlatformHostView$1;-><init>(Lcom/google/android/inputmethod/pinyin/headerplatform/HeaderPlatformHostView;Lcom/google/android/inputmethod/pinyin/headerplatform/HeaderRenderPlan;)V

    invoke-virtual {p0, v0}, Lcom/google/android/inputmethod/pinyin/headerplatform/HeaderPlatformHostView;->post(Ljava/lang/Runnable;)Z

    .line 148
    return-void

    .line 150
    :cond_0
    invoke-direct {p0, p1}, Lcom/google/android/inputmethod/pinyin/headerplatform/HeaderPlatformHostView;->applyPlan(Lcom/google/android/inputmethod/pinyin/headerplatform/HeaderRenderPlan;)V

    .line 151
    return-void
.end method

.method public onNativeCandidateStateChanged(ZZ)V
    .locals 5

    .line 136
    iget-object v0, p0, Lcom/google/android/inputmethod/pinyin/headerplatform/HeaderPlatformHostView;->controller:Lcom/google/android/inputmethod/pinyin/headerplatform/HeaderPlatformController;

    if-eqz v0, :cond_0

    iget-wide v0, p0, Lcom/google/android/inputmethod/pinyin/headerplatform/HeaderPlatformHostView;->boundHeaderToken:J

    const-wide/16 v2, 0x0

    cmp-long v4, v0, v2

    if-lez v4, :cond_0

    iget-object v0, p0, Lcom/google/android/inputmethod/pinyin/headerplatform/HeaderPlatformHostView;->controller:Lcom/google/android/inputmethod/pinyin/headerplatform/HeaderPlatformController;

    .line 137
    invoke-virtual {v0}, Lcom/google/android/inputmethod/pinyin/headerplatform/HeaderPlatformController;->getCurrentHeaderToken()J

    move-result-wide v0

    iget-wide v2, p0, Lcom/google/android/inputmethod/pinyin/headerplatform/HeaderPlatformHostView;->boundHeaderToken:J

    cmp-long v4, v0, v2

    if-nez v4, :cond_0

    .line 138
    iget-object v0, p0, Lcom/google/android/inputmethod/pinyin/headerplatform/HeaderPlatformHostView;->controller:Lcom/google/android/inputmethod/pinyin/headerplatform/HeaderPlatformController;

    invoke-virtual {v0, p1, p2}, Lcom/google/android/inputmethod/pinyin/headerplatform/HeaderPlatformController;->setNativeCandidateState(ZZ)V

    .line 140
    :cond_0
    return-void
.end method

.method protected onWindowVisibilityChanged(I)V
    .locals 0

    .line 130
    invoke-super {p0, p1}, Landroid/widget/FrameLayout;->onWindowVisibilityChanged(I)V

    .line 131
    if-eqz p1, :cond_0

    invoke-virtual {p0}, Lcom/google/android/inputmethod/pinyin/headerplatform/HeaderPlatformHostView;->getContext()Landroid/content/Context;

    move-result-object p1

    invoke-static {p1}, Lcom/google/android/inputmethod/pinyin/headerplatform/HeaderMotionCoordinator;->finishNativeMotion(Landroid/content/Context;)V

    .line 132
    :cond_0
    return-void
.end method
