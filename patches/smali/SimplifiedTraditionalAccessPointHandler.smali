.class public final Lcom/google/android/inputmethod/pinyin/SimplifiedTraditionalAccessPointHandler;
.super Ljava/lang/Object;
.source "SimplifiedTraditionalAccessPointHandler.java"

# interfaces
.implements Lcom/google/android/apps/inputmethod/libs/framework/core/AccessPointsManager$IAccessPointFeatureHandler;


# static fields
.field private static final STRING_ID:Ljava/lang/String; = "id_access_point_simplified_traditional"

.field private static instance:Lcom/google/android/inputmethod/pinyin/SimplifiedTraditionalAccessPointHandler;

.field private static registeredManager:Lcom/google/android/apps/inputmethod/libs/framework/core/AccessPointsManager;


# instance fields
.field private final id:Ljava/lang/String;

.field private final manager:Lcom/google/android/apps/inputmethod/libs/framework/core/AccessPointsManager;


# direct methods
.method private constructor <init>(Ljava/lang/String;Lcom/google/android/apps/inputmethod/libs/framework/core/AccessPointsManager;)V
    .locals 0

    .line 21
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 22
    iput-object p1, p0, Lcom/google/android/inputmethod/pinyin/SimplifiedTraditionalAccessPointHandler;->id:Ljava/lang/String;

    .line 23
    iput-object p2, p0, Lcom/google/android/inputmethod/pinyin/SimplifiedTraditionalAccessPointHandler;->manager:Lcom/google/android/apps/inputmethod/libs/framework/core/AccessPointsManager;

    .line 24
    return-void
.end method

.method public static register(Landroid/content/Context;Lcom/google/android/apps/inputmethod/libs/framework/core/AccessPointsManager;)V
    .locals 1

    .line 27
    if-eqz p0, :cond_3

    if-nez p1, :cond_0

    goto :goto_0

    .line 28
    :cond_0
    sget-object v0, Lcom/google/android/inputmethod/pinyin/SimplifiedTraditionalAccessPointHandler;->registeredManager:Lcom/google/android/apps/inputmethod/libs/framework/core/AccessPointsManager;

    if-ne p1, v0, :cond_1

    return-void

    .line 29
    :cond_1
    sput-object p1, Lcom/google/android/inputmethod/pinyin/SimplifiedTraditionalAccessPointHandler;->registeredManager:Lcom/google/android/apps/inputmethod/libs/framework/core/AccessPointsManager;

    .line 30
    new-instance v0, Lcom/google/android/inputmethod/pinyin/SimplifiedTraditionalAccessPointHandler;

    invoke-static {p0}, Lcom/google/android/inputmethod/pinyin/SimplifiedTraditionalAccessPointHandler;->resolveId(Landroid/content/Context;)Ljava/lang/String;

    move-result-object p0

    invoke-direct {v0, p0, p1}, Lcom/google/android/inputmethod/pinyin/SimplifiedTraditionalAccessPointHandler;-><init>(Ljava/lang/String;Lcom/google/android/apps/inputmethod/libs/framework/core/AccessPointsManager;)V

    sput-object v0, Lcom/google/android/inputmethod/pinyin/SimplifiedTraditionalAccessPointHandler;->instance:Lcom/google/android/inputmethod/pinyin/SimplifiedTraditionalAccessPointHandler;

    .line 31
    sget-object p0, Lcom/google/android/inputmethod/pinyin/SimplifiedTraditionalAccessPointHandler;->instance:Lcom/google/android/inputmethod/pinyin/SimplifiedTraditionalAccessPointHandler;

    iget-object p0, p0, Lcom/google/android/inputmethod/pinyin/SimplifiedTraditionalAccessPointHandler;->id:Ljava/lang/String;

    if-eqz p0, :cond_2

    sget-object p0, Lcom/google/android/inputmethod/pinyin/SimplifiedTraditionalAccessPointHandler;->instance:Lcom/google/android/inputmethod/pinyin/SimplifiedTraditionalAccessPointHandler;

    invoke-virtual {p1, p0}, Lcom/google/android/apps/inputmethod/libs/framework/core/AccessPointsManager;->a(Lcom/google/android/apps/inputmethod/libs/framework/core/AccessPointsManager$IAccessPointFeatureHandler;)V

    .line 32
    :cond_2
    return-void

    .line 27
    :cond_3
    :goto_0
    return-void
.end method

.method private static resolveId(Landroid/content/Context;)Ljava/lang/String;
    .locals 4

    .line 35
    invoke-virtual {p0}, Landroid/content/Context;->getResources()Landroid/content/res/Resources;

    move-result-object v0

    .line 36
    invoke-virtual {p0}, Landroid/content/Context;->getPackageName()Ljava/lang/String;

    move-result-object v1

    .line 35
    const-string v2, "id_access_point_simplified_traditional"

    const-string v3, "string"

    invoke-virtual {v0, v2, v3, v1}, Landroid/content/res/Resources;->getIdentifier(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)I

    move-result v0

    .line 37
    if-nez v0, :cond_0

    const/4 p0, 0x0

    goto :goto_0

    :cond_0
    invoke-virtual {p0, v0}, Landroid/content/Context;->getString(I)Ljava/lang/String;

    move-result-object p0

    :goto_0
    return-object p0
.end method


# virtual methods
.method public closeFeature(Ljava/lang/String;)Z
    .locals 1

    .line 54
    iget-object v0, p0, Lcom/google/android/inputmethod/pinyin/SimplifiedTraditionalAccessPointHandler;->id:Ljava/lang/String;

    if-eqz v0, :cond_0

    iget-object v0, p0, Lcom/google/android/inputmethod/pinyin/SimplifiedTraditionalAccessPointHandler;->id:Ljava/lang/String;

    invoke-virtual {v0, p1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result p1

    if-eqz p1, :cond_0

    const/4 p1, 0x1

    goto :goto_0

    :cond_0
    const/4 p1, 0x0

    :goto_0
    return p1
.end method

.method public launchFeature(Ljava/lang/String;Ljava/util/Map;)Z
    .locals 1
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/lang/String;",
            "Ljava/util/Map<",
            "Ljava/lang/String;",
            "Ljava/lang/Object;",
            ">;)Z"
        }
    .end annotation

    .line 42
    iget-object p2, p0, Lcom/google/android/inputmethod/pinyin/SimplifiedTraditionalAccessPointHandler;->id:Ljava/lang/String;

    const/4 v0, 0x0

    if-eqz p2, :cond_2

    iget-object p2, p0, Lcom/google/android/inputmethod/pinyin/SimplifiedTraditionalAccessPointHandler;->id:Ljava/lang/String;

    invoke-virtual {p2, p1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result p1

    if-nez p1, :cond_0

    goto :goto_1

    .line 43
    :cond_0
    invoke-static {}, Lcom/google/android/inputmethod/pinyin/SimplifiedTraditionalToggleKeyView;->toggleFromAccessPoint()Z

    move-result p1

    if-nez p1, :cond_1

    return v0

    .line 45
    :cond_1
    :try_start_0
    iget-object p1, p0, Lcom/google/android/inputmethod/pinyin/SimplifiedTraditionalAccessPointHandler;->manager:Lcom/google/android/apps/inputmethod/libs/framework/core/AccessPointsManager;

    invoke-virtual {p1}, Lcom/google/android/apps/inputmethod/libs/framework/core/AccessPointsManager;->collapseAccessPoints()V
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    .line 48
    goto :goto_0

    .line 46
    :catchall_0
    move-exception p1

    .line 49
    :goto_0
    const/4 p1, 0x1

    return p1

    .line 42
    :cond_2
    :goto_1
    return v0
.end method
