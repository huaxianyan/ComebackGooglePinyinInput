.class Lcom/google/android/inputmethod/pinyin/DictionaryOperationsCompat$1;
.super Ljava/lang/Object;
.source "DictionaryOperationsCompat.java"

# interfaces
.implements Ljava/lang/reflect/InvocationHandler;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/google/android/inputmethod/pinyin/DictionaryOperationsCompat;->startClear(Landroid/content/Context;Lcom/google/android/inputmethod/pinyin/DictionaryOperationsCompat$ClearCallback;)Z
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic val$activeController:Ljava/lang/Object;

.field final synthetic val$controllerType:Ljava/lang/Class;


# direct methods
.method constructor <init>(Ljava/lang/Class;Ljava/lang/Object;)V
    .locals 0
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()V"
        }
    .end annotation

    .line 86
    iput-object p1, p0, Lcom/google/android/inputmethod/pinyin/DictionaryOperationsCompat$1;->val$controllerType:Ljava/lang/Class;

    iput-object p2, p0, Lcom/google/android/inputmethod/pinyin/DictionaryOperationsCompat$1;->val$activeController:Ljava/lang/Object;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public invoke(Ljava/lang/Object;Ljava/lang/reflect/Method;[Ljava/lang/Object;)Ljava/lang/Object;
    .locals 2

    .line 89
    const-string p1, "onSyncStatusUpdated"

    invoke-virtual {p2}, Ljava/lang/reflect/Method;->getName()Ljava/lang/String;

    move-result-object p2

    invoke-virtual {p1, p2}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result p1

    if-eqz p1, :cond_1

    .line 90
    const/4 p1, 0x0

    aget-object p2, p3, p1

    check-cast p2, Ljava/lang/Integer;

    invoke-virtual {p2}, Ljava/lang/Integer;->intValue()I

    move-result p2

    .line 91
    const/4 v0, 0x1

    aget-object p3, p3, v0

    check-cast p3, Ljava/lang/Boolean;

    invoke-virtual {p3}, Ljava/lang/Boolean;->booleanValue()Z

    move-result p3

    .line 92
    const/4 v0, 0x3

    if-ne p2, v0, :cond_0

    invoke-static {}, Lcom/google/android/inputmethod/pinyin/DictionaryOperationsCompat;->notifyClearStarted()V

    .line 93
    :cond_0
    const/4 v0, 0x4

    if-ne p2, v0, :cond_1

    .line 95
    :try_start_0
    iget-object p2, p0, Lcom/google/android/inputmethod/pinyin/DictionaryOperationsCompat$1;->val$controllerType:Ljava/lang/Class;

    const-string v0, "onDestroy"

    new-array v1, p1, [Ljava/lang/Class;

    invoke-virtual {p2, v0, v1}, Ljava/lang/Class;->getMethod(Ljava/lang/String;[Ljava/lang/Class;)Ljava/lang/reflect/Method;

    move-result-object p2

    iget-object v0, p0, Lcom/google/android/inputmethod/pinyin/DictionaryOperationsCompat$1;->val$activeController:Ljava/lang/Object;

    new-array p1, p1, [Ljava/lang/Object;

    invoke-virtual {p2, v0, p1}, Ljava/lang/reflect/Method;->invoke(Ljava/lang/Object;[Ljava/lang/Object;)Ljava/lang/Object;
    :try_end_0
    .catch Ljava/lang/Exception; {:try_start_0 .. :try_end_0} :catch_0

    .line 98
    goto :goto_0

    .line 96
    :catch_0
    move-exception p1

    .line 99
    :goto_0
    iget-object p1, p0, Lcom/google/android/inputmethod/pinyin/DictionaryOperationsCompat$1;->val$activeController:Ljava/lang/Object;

    invoke-static {p1, p3}, Lcom/google/android/inputmethod/pinyin/DictionaryOperationsCompat;->notifyClearFinished(Ljava/lang/Object;Z)V

    .line 102
    :cond_1
    const/4 p1, 0x0

    return-object p1
.end method
