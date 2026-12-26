.class Lcom/google/android/inputmethod/pinyin/ClipboardPanelCompat$1;
.super Landroid/content/BroadcastReceiver;
.source "ClipboardPanelCompat.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/google/android/inputmethod/pinyin/ClipboardPanelCompat;->installDebugTrigger(Landroid/content/Context;)V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# direct methods
.method constructor <init>()V
    .locals 0

    .line 103
    invoke-direct {p0}, Landroid/content/BroadcastReceiver;-><init>()V

    return-void
.end method


# virtual methods
.method public onReceive(Landroid/content/Context;Landroid/content/Intent;)V
    .locals 0

    .line 105
    invoke-static {}, Lcom/google/android/inputmethod/pinyin/ClipboardPanelCompat;->toggle()Z

    .line 106
    return-void
.end method
