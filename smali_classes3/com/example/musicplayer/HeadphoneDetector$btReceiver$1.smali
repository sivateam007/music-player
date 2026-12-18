.class public final Lcom/example/musicplayer/HeadphoneDetector$btReceiver$1;
.super Landroid/content/BroadcastReceiver;
.source "HeadphoneDetector.kt"


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/example/musicplayer/HeadphoneDetector;-><init>(Landroid/content/Context;)V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x19
    name = null
.end annotation

.annotation runtime Lkotlin/Metadata;
    d1 = {
        "\u0000\u001d\n\u0000\n\u0002\u0018\u0002\n\u0000\n\u0002\u0010\u0002\n\u0000\n\u0002\u0018\u0002\n\u0000\n\u0002\u0018\u0002\n\u0000*\u0001\u0000\u0008\n\u0018\u00002\u00020\u0001J\u0018\u0010\u0002\u001a\u00020\u00032\u0006\u0010\u0004\u001a\u00020\u00052\u0006\u0010\u0006\u001a\u00020\u0007H\u0016\u00a8\u0006\u0008"
    }
    d2 = {
        "com/example/musicplayer/HeadphoneDetector$btReceiver$1",
        "Landroid/content/BroadcastReceiver;",
        "onReceive",
        "",
        "context",
        "Landroid/content/Context;",
        "intent",
        "Landroid/content/Intent;",
        "app"
    }
    k = 0x1
    mv = {
        0x2,
        0x2,
        0x0
    }
    xi = 0x30
.end annotation


# instance fields
.field final synthetic this$0:Lcom/example/musicplayer/HeadphoneDetector;


# direct methods
.method constructor <init>(Lcom/example/musicplayer/HeadphoneDetector;)V
    .registers 2

    iput-object p1, p0, Lcom/example/musicplayer/HeadphoneDetector$btReceiver$1;->this$0:Lcom/example/musicplayer/HeadphoneDetector;

    .line 38
    invoke-direct {p0}, Landroid/content/BroadcastReceiver;-><init>()V

    return-void
.end method


# virtual methods
.method public onReceive(Landroid/content/Context;Landroid/content/Intent;)V
    .registers 4

    const-string v0, "context"

    invoke-static {p1, v0}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullParameter(Ljava/lang/Object;Ljava/lang/String;)V

    const-string p1, "intent"

    invoke-static {p2, p1}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullParameter(Ljava/lang/Object;Ljava/lang/String;)V

    .line 40
    invoke-virtual {p2}, Landroid/content/Intent;->getAction()Ljava/lang/String;

    move-result-object p1

    if-eqz p1, :cond_3b

    invoke-virtual {p1}, Ljava/lang/String;->hashCode()I

    move-result p2

    const v0, -0x5b36f014

    if-eq p2, v0, :cond_2d

    const v0, 0x42f3be3f

    if-eq p2, v0, :cond_1f

    goto :goto_3b

    :cond_1f
    const-string p2, "android.bluetooth.adapter.action.CONNECTION_STATE_CHANGED"

    invoke-virtual {p1, p2}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result p1

    if-eqz p1, :cond_3b

    .line 42
    iget-object p1, p0, Lcom/example/musicplayer/HeadphoneDetector$btReceiver$1;->this$0:Lcom/example/musicplayer/HeadphoneDetector;

    # invokes: Lcom/example/musicplayer/HeadphoneDetector;->updateHeadphoneState()V
    invoke-static {p1}, Lcom/example/musicplayer/HeadphoneDetector;->access$updateHeadphoneState(Lcom/example/musicplayer/HeadphoneDetector;)V

    return-void

    .line 40
    :cond_2d
    const-string p2, "android.bluetooth.adapter.action.STATE_CHANGED"

    invoke-virtual {p1, p2}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result p1

    if-nez p1, :cond_36

    goto :goto_3b

    .line 45
    :cond_36
    iget-object p1, p0, Lcom/example/musicplayer/HeadphoneDetector$btReceiver$1;->this$0:Lcom/example/musicplayer/HeadphoneDetector;

    # invokes: Lcom/example/musicplayer/HeadphoneDetector;->updateHeadphoneState()V
    invoke-static {p1}, Lcom/example/musicplayer/HeadphoneDetector;->access$updateHeadphoneState(Lcom/example/musicplayer/HeadphoneDetector;)V

    :cond_3b
    :goto_3b
    return-void
.end method
