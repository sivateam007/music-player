.class public final Lcom/example/musicplayer/HeadphoneDetector$audioDeviceCallback$1;
.super Landroid/media/AudioDeviceCallback;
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
        "\u0000\u001d\n\u0000\n\u0002\u0018\u0002\n\u0000\n\u0002\u0010\u0002\n\u0000\n\u0002\u0010\u0011\n\u0002\u0018\u0002\n\u0002\u0008\u0004*\u0001\u0000\u0008\n\u0018\u00002\u00020\u0001J\u001d\u0010\u0002\u001a\u00020\u00032\u000e\u0010\u0004\u001a\n\u0012\u0006\u0008\u0001\u0012\u00020\u00060\u0005H\u0016\u00a2\u0006\u0002\u0010\u0007J\u001d\u0010\u0008\u001a\u00020\u00032\u000e\u0010\t\u001a\n\u0012\u0006\u0008\u0001\u0012\u00020\u00060\u0005H\u0016\u00a2\u0006\u0002\u0010\u0007\u00a8\u0006\n"
    }
    d2 = {
        "com/example/musicplayer/HeadphoneDetector$audioDeviceCallback$1",
        "Landroid/media/AudioDeviceCallback;",
        "onAudioDevicesAdded",
        "",
        "addedDevices",
        "",
        "Landroid/media/AudioDeviceInfo;",
        "([Landroid/media/AudioDeviceInfo;)V",
        "onAudioDevicesRemoved",
        "removedDevices",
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

    iput-object p1, p0, Lcom/example/musicplayer/HeadphoneDetector$audioDeviceCallback$1;->this$0:Lcom/example/musicplayer/HeadphoneDetector;

    .line 28
    invoke-direct {p0}, Landroid/media/AudioDeviceCallback;-><init>()V

    return-void
.end method


# virtual methods
.method public onAudioDevicesAdded([Landroid/media/AudioDeviceInfo;)V
    .registers 3

    const-string v0, "addedDevices"

    invoke-static {p1, v0}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullParameter(Ljava/lang/Object;Ljava/lang/String;)V

    .line 30
    iget-object p1, p0, Lcom/example/musicplayer/HeadphoneDetector$audioDeviceCallback$1;->this$0:Lcom/example/musicplayer/HeadphoneDetector;

    # invokes: Lcom/example/musicplayer/HeadphoneDetector;->updateHeadphoneState()V
    invoke-static {p1}, Lcom/example/musicplayer/HeadphoneDetector;->access$updateHeadphoneState(Lcom/example/musicplayer/HeadphoneDetector;)V

    return-void
.end method

.method public onAudioDevicesRemoved([Landroid/media/AudioDeviceInfo;)V
    .registers 3

    const-string v0, "removedDevices"

    invoke-static {p1, v0}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullParameter(Ljava/lang/Object;Ljava/lang/String;)V

    .line 34
    iget-object p1, p0, Lcom/example/musicplayer/HeadphoneDetector$audioDeviceCallback$1;->this$0:Lcom/example/musicplayer/HeadphoneDetector;

    # invokes: Lcom/example/musicplayer/HeadphoneDetector;->updateHeadphoneState()V
    invoke-static {p1}, Lcom/example/musicplayer/HeadphoneDetector;->access$updateHeadphoneState(Lcom/example/musicplayer/HeadphoneDetector;)V

    return-void
.end method
