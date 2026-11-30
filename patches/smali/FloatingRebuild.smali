.class public final Lcom/google/android/inputmethod/pinyin/FloatingRebuild;
.super Ljava/lang/Object;
.source "FloatingRebuild.java"


# direct methods
.method public static request(Lcom/google/android/apps/inputmethod/libs/framework/core/GoogleInputMethodService;)V
    .locals 2

    if-eqz p0, :done

    new-instance v0, Lcom/google/android/inputmethod/pinyin/FloatingRebuild$Rebuild;

    invoke-direct {v0, p0}, Lcom/google/android/inputmethod/pinyin/FloatingRebuild$Rebuild;-><init>(Lcom/google/android/apps/inputmethod/libs/framework/core/GoogleInputMethodService;)V

    invoke-static {}, Landroid/os/Looper;->getMainLooper()Landroid/os/Looper;

    move-result-object v1

    invoke-static {v1}, Landroid/os/Handler;->createAsync(Landroid/os/Looper;)Landroid/os/Handler;

    move-result-object v1

    invoke-virtual {v1, v0}, Landroid/os/Handler;->post(Ljava/lang/Runnable;)Z

    :done
    return-void
.end method
