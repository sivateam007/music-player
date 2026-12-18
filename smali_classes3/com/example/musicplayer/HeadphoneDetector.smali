.class public final Lcom/example/musicplayer/HeadphoneDetector;
.super Ljava/lang/Object;
.source "HeadphoneDetector.kt"


# annotations
.annotation system Ldalvik/annotation/SourceDebugExtension;
    value = "SMAP\nHeadphoneDetector.kt\nKotlin\n*S Kotlin\n*F\n+ 1 HeadphoneDetector.kt\ncom/example/musicplayer/HeadphoneDetector\n+ 2 _Arrays.kt\nkotlin/collections/ArraysKt___ArraysKt\n*L\n1#1,113:1\n3829#2:114\n4344#2,2:115\n3829#2:117\n4344#2,2:118\n*S KotlinDebug\n*F\n+ 1 HeadphoneDetector.kt\ncom/example/musicplayer/HeadphoneDetector\n*L\n75#1:114\n75#1:115,2\n90#1:117\n90#1:118,2\n*E\n"
.end annotation

.annotation runtime Lkotlin/Metadata;
    d1 = {
        "\u0000@\n\u0002\u0018\u0002\n\u0002\u0010\u0000\n\u0000\n\u0002\u0018\u0002\n\u0002\u0008\u0003\n\u0002\u0018\u0002\n\u0000\n\u0002\u0018\u0002\n\u0002\u0008\u0003\n\u0002\u0010\u000e\n\u0002\u0008\u0004\n\u0002\u0018\u0002\n\u0002\u0010\u0002\n\u0002\u0008\u0005\n\u0002\u0008\u0003\n\u0002\u0008\u0006*\u0002\u0019\u001c\u0008\u0007\u0018\u00002\u00020\u0001B\u000f\u0012\u0006\u0010\u0002\u001a\u00020\u0003\u00a2\u0006\u0004\u0008\u0004\u0010\u0005J\u0006\u0010\u001e\u001a\u00020\u0013J\u0006\u0010\u001f\u001a\u00020\u0013J\u0008\u0010 \u001a\u00020\u0013H\u0002R\u000e\u0010\u0002\u001a\u00020\u0003X\u0082\u0004\u00a2\u0006\u0002\n\u0000R\u000e\u0010\u0006\u001a\u00020\u0007X\u0082\u0004\u00a2\u0006\u0002\n\u0000R\u001e\u0010\n\u001a\u00020\t2\u0006\u0010\u0008\u001a\u00020\t@BX\u0086\u000e\u00a2\u0006\u0008\n\u0000\u001a\u0004\u0008\u000b\u0010\u000cR\u001e\u0010\u000e\u001a\u00020\r2\u0006\u0010\u0008\u001a\u00020\r@BX\u0086\u000e\u00a2\u0006\u0008\n\u0000\u001a\u0004\u0008\u000f\u0010\u0010R.\u0010\u0011\u001a\u0016\u0012\u0004\u0012\u00020\t\u0012\u0004\u0012\u00020\r\u0012\u0004\u0012\u00020\u0013\u0018\u00010\u0012X\u0086\u000e\u00a2\u0006\u000e\n\u0000\u001a\u0004\u0008\u0014\u0010\u0015\"\u0004\u0008\u0016\u0010\u0017R\u0010\u0010\u0018\u001a\u00020\u0019X\u0082\u0004\u00a2\u0006\u0004\n\u0002\u0010\u001aR\u0010\u0010\u001b\u001a\u00020\u001cX\u0082\u0004\u00a2\u0006\u0004\n\u0002\u0010\u001d\u00a8\u0006!"
    }
    d2 = {
        "Lcom/example/musicplayer/HeadphoneDetector;",
        "",
        "context",
        "Landroid/content/Context;",
        "<init>",
        "(Landroid/content/Context;)V",
        "audioManager",
        "Landroid/media/AudioManager;",
        "value",
        "Lcom/example/musicplayer/HeadphoneType;",
        "currentType",
        "getCurrentType",
        "()Lcom/example/musicplayer/HeadphoneType;",
        "",
        "deviceName",
        "getDeviceName",
        "()Ljava/lang/String;",
        "onHeadphoneChanged",
        "Lkotlin/Function2;",
        "",
        "getOnHeadphoneChanged",
        "()Lkotlin/jvm/functions/Function2;",
        "setOnHeadphoneChanged",
        "(Lkotlin/jvm/functions/Function2;)V",
        "audioDeviceCallback",
        "com/example/musicplayer/HeadphoneDetector$audioDeviceCallback$1",
        "Lcom/example/musicplayer/HeadphoneDetector$audioDeviceCallback$1;",
        "btReceiver",
        "com/example/musicplayer/HeadphoneDetector$btReceiver$1",
        "Lcom/example/musicplayer/HeadphoneDetector$btReceiver$1;",
        "start",
        "stop",
        "updateHeadphoneState",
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


# static fields
.field public static final $stable:I = 0x8


# instance fields
.field private final audioDeviceCallback:Lcom/example/musicplayer/HeadphoneDetector$audioDeviceCallback$1;

.field private final audioManager:Landroid/media/AudioManager;

.field private final btReceiver:Lcom/example/musicplayer/HeadphoneDetector$btReceiver$1;

.field private final context:Landroid/content/Context;

.field private currentType:Lcom/example/musicplayer/HeadphoneType;

.field private deviceName:Ljava/lang/String;

.field private onHeadphoneChanged:Lkotlin/jvm/functions/Function2;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Lkotlin/jvm/functions/Function2<",
            "-",
            "Lcom/example/musicplayer/HeadphoneType;",
            "-",
            "Ljava/lang/String;",
            "Lkotlin/Unit;",
            ">;"
        }
    .end annotation
.end field


# direct methods
.method static constructor <clinit>()V
    .registers 0

    return-void
.end method

.method public constructor <init>(Landroid/content/Context;)V
    .registers 3

    const-string v0, "context"

    invoke-static {p1, v0}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullParameter(Ljava/lang/Object;Ljava/lang/String;)V

    .line 19
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-object p1, p0, Lcom/example/musicplayer/HeadphoneDetector;->context:Landroid/content/Context;

    .line 21
    const-string v0, "audio"

    invoke-virtual {p1, v0}, Landroid/content/Context;->getSystemService(Ljava/lang/String;)Ljava/lang/Object;

    move-result-object p1

    const-string v0, "null cannot be cast to non-null type android.media.AudioManager"

    invoke-static {p1, v0}, Lkotlin/jvm/internal/Intrinsics;->checkNotNull(Ljava/lang/Object;Ljava/lang/String;)V

    check-cast p1, Landroid/media/AudioManager;

    iput-object p1, p0, Lcom/example/musicplayer/HeadphoneDetector;->audioManager:Landroid/media/AudioManager;

    .line 22
    sget-object p1, Lcom/example/musicplayer/HeadphoneType;->NONE:Lcom/example/musicplayer/HeadphoneType;

    iput-object p1, p0, Lcom/example/musicplayer/HeadphoneDetector;->currentType:Lcom/example/musicplayer/HeadphoneType;

    .line 24
    const-string p1, ""

    iput-object p1, p0, Lcom/example/musicplayer/HeadphoneDetector;->deviceName:Ljava/lang/String;

    .line 28
    new-instance p1, Lcom/example/musicplayer/HeadphoneDetector$audioDeviceCallback$1;

    invoke-direct {p1, p0}, Lcom/example/musicplayer/HeadphoneDetector$audioDeviceCallback$1;-><init>(Lcom/example/musicplayer/HeadphoneDetector;)V

    iput-object p1, p0, Lcom/example/musicplayer/HeadphoneDetector;->audioDeviceCallback:Lcom/example/musicplayer/HeadphoneDetector$audioDeviceCallback$1;

    .line 38
    new-instance p1, Lcom/example/musicplayer/HeadphoneDetector$btReceiver$1;

    invoke-direct {p1, p0}, Lcom/example/musicplayer/HeadphoneDetector$btReceiver$1;-><init>(Lcom/example/musicplayer/HeadphoneDetector;)V

    iput-object p1, p0, Lcom/example/musicplayer/HeadphoneDetector;->btReceiver:Lcom/example/musicplayer/HeadphoneDetector$btReceiver$1;

    return-void
.end method

.method public static final synthetic access$updateHeadphoneState(Lcom/example/musicplayer/HeadphoneDetector;)V
    .registers 1

    .line 19
    invoke-direct {p0}, Lcom/example/musicplayer/HeadphoneDetector;->updateHeadphoneState()V

    return-void
.end method

.method private final updateHeadphoneState()V
    .registers 13

    .line 73
    iget-object v0, p0, Lcom/example/musicplayer/HeadphoneDetector;->currentType:Lcom/example/musicplayer/HeadphoneType;

    .line 75
    iget-object v1, p0, Lcom/example/musicplayer/HeadphoneDetector;->audioManager:Landroid/media/AudioManager;

    const/4 v2, 0x2

    invoke-virtual {v1, v2}, Landroid/media/AudioManager;->getDevices(I)[Landroid/media/AudioDeviceInfo;

    move-result-object v1

    const-string v3, "getDevices(...)"

    invoke-static {v1, v3}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullExpressionValue(Ljava/lang/Object;Ljava/lang/String;)V

    check-cast v1, [Ljava/lang/Object;

    .line 114
    new-instance v4, Ljava/util/ArrayList;

    invoke-direct {v4}, Ljava/util/ArrayList;-><init>()V

    check-cast v4, Ljava/util/Collection;

    .line 115
    array-length v5, v1

    const/4 v6, 0x0

    move v7, v6

    :goto_1a
    if-ge v7, v5, :cond_3d

    aget-object v8, v1, v7

    move-object v9, v8

    check-cast v9, Landroid/media/AudioDeviceInfo;

    .line 76
    invoke-virtual {v9}, Landroid/media/AudioDeviceInfo;->getType()I

    move-result v10

    const/4 v11, 0x3

    if-eq v10, v11, :cond_37

    .line 77
    invoke-virtual {v9}, Landroid/media/AudioDeviceInfo;->getType()I

    move-result v10

    const/4 v11, 0x4

    if-eq v10, v11, :cond_37

    .line 78
    invoke-virtual {v9}, Landroid/media/AudioDeviceInfo;->getType()I

    move-result v9

    const/16 v10, 0x16

    if-ne v9, v10, :cond_3a

    .line 115
    :cond_37
    invoke-interface {v4, v8}, Ljava/util/Collection;->add(Ljava/lang/Object;)Z

    :cond_3a
    add-int/lit8 v7, v7, 0x1

    goto :goto_1a

    .line 116
    :cond_3d
    check-cast v4, Ljava/util/List;

    .line 81
    move-object v1, v4

    check-cast v1, Ljava/util/Collection;

    invoke-interface {v1}, Ljava/util/Collection;->isEmpty()Z

    move-result v1

    if-nez v1, :cond_6e

    .line 82
    sget-object v1, Lcom/example/musicplayer/HeadphoneType;->WIRED:Lcom/example/musicplayer/HeadphoneType;

    iput-object v1, p0, Lcom/example/musicplayer/HeadphoneDetector;->currentType:Lcom/example/musicplayer/HeadphoneType;

    .line 83
    invoke-static {v4}, Lkotlin/collections/CollectionsKt;->first(Ljava/util/List;)Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Landroid/media/AudioDeviceInfo;

    invoke-virtual {v1}, Landroid/media/AudioDeviceInfo;->getProductName()Ljava/lang/CharSequence;

    move-result-object v1

    if-eqz v1, :cond_5e

    invoke-virtual {v1}, Ljava/lang/Object;->toString()Ljava/lang/String;

    move-result-object v1

    if-nez v1, :cond_60

    :cond_5e
    const-string v1, "Wired Headphones"

    :cond_60
    iput-object v1, p0, Lcom/example/musicplayer/HeadphoneDetector;->deviceName:Ljava/lang/String;

    .line 84
    iget-object v2, p0, Lcom/example/musicplayer/HeadphoneDetector;->currentType:Lcom/example/musicplayer/HeadphoneType;

    if-eq v0, v2, :cond_f5

    .line 85
    iget-object v0, p0, Lcom/example/musicplayer/HeadphoneDetector;->onHeadphoneChanged:Lkotlin/jvm/functions/Function2;

    if-eqz v0, :cond_f5

    invoke-interface {v0, v2, v1}, Lkotlin/jvm/functions/Function2;->invoke(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    return-void

    .line 90
    :cond_6e
    iget-object v1, p0, Lcom/example/musicplayer/HeadphoneDetector;->audioManager:Landroid/media/AudioManager;

    invoke-virtual {v1, v2}, Landroid/media/AudioManager;->getDevices(I)[Landroid/media/AudioDeviceInfo;

    move-result-object v1

    invoke-static {v1, v3}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullExpressionValue(Ljava/lang/Object;Ljava/lang/String;)V

    check-cast v1, [Ljava/lang/Object;

    .line 117
    new-instance v2, Ljava/util/ArrayList;

    invoke-direct {v2}, Ljava/util/ArrayList;-><init>()V

    check-cast v2, Ljava/util/Collection;

    .line 118
    array-length v3, v1

    :goto_81
    if-ge v6, v3, :cond_ad

    aget-object v4, v1, v6

    move-object v5, v4

    check-cast v5, Landroid/media/AudioDeviceInfo;

    .line 91
    invoke-virtual {v5}, Landroid/media/AudioDeviceInfo;->getType()I

    move-result v7

    const/16 v8, 0x8

    if-eq v7, v8, :cond_a7

    .line 92
    invoke-virtual {v5}, Landroid/media/AudioDeviceInfo;->getType()I

    move-result v7

    const/4 v8, 0x7

    if-eq v7, v8, :cond_a7

    .line 93
    invoke-virtual {v5}, Landroid/media/AudioDeviceInfo;->getType()I

    move-result v7

    const/16 v8, 0x1a

    if-eq v7, v8, :cond_a7

    .line 94
    invoke-virtual {v5}, Landroid/media/AudioDeviceInfo;->getType()I

    move-result v5

    const/16 v7, 0x1b

    if-ne v5, v7, :cond_aa

    .line 118
    :cond_a7
    invoke-interface {v2, v4}, Ljava/util/Collection;->add(Ljava/lang/Object;)Z

    :cond_aa
    add-int/lit8 v6, v6, 0x1

    goto :goto_81

    .line 119
    :cond_ad
    check-cast v2, Ljava/util/List;

    .line 97
    move-object v1, v2

    check-cast v1, Ljava/util/Collection;

    invoke-interface {v1}, Ljava/util/Collection;->isEmpty()Z

    move-result v1

    if-nez v1, :cond_de

    .line 98
    sget-object v1, Lcom/example/musicplayer/HeadphoneType;->BLUETOOTH:Lcom/example/musicplayer/HeadphoneType;

    iput-object v1, p0, Lcom/example/musicplayer/HeadphoneDetector;->currentType:Lcom/example/musicplayer/HeadphoneType;

    .line 99
    invoke-static {v2}, Lkotlin/collections/CollectionsKt;->first(Ljava/util/List;)Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Landroid/media/AudioDeviceInfo;

    invoke-virtual {v1}, Landroid/media/AudioDeviceInfo;->getProductName()Ljava/lang/CharSequence;

    move-result-object v1

    if-eqz v1, :cond_ce

    invoke-virtual {v1}, Ljava/lang/Object;->toString()Ljava/lang/String;

    move-result-object v1

    if-nez v1, :cond_d0

    :cond_ce
    const-string v1, "Bluetooth Device"

    :cond_d0
    iput-object v1, p0, Lcom/example/musicplayer/HeadphoneDetector;->deviceName:Ljava/lang/String;

    .line 100
    iget-object v2, p0, Lcom/example/musicplayer/HeadphoneDetector;->currentType:Lcom/example/musicplayer/HeadphoneType;

    if-eq v0, v2, :cond_f5

    .line 101
    iget-object v0, p0, Lcom/example/musicplayer/HeadphoneDetector;->onHeadphoneChanged:Lkotlin/jvm/functions/Function2;

    if-eqz v0, :cond_f5

    invoke-interface {v0, v2, v1}, Lkotlin/jvm/functions/Function2;->invoke(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    return-void

    .line 106
    :cond_de
    sget-object v1, Lcom/example/musicplayer/HeadphoneType;->NONE:Lcom/example/musicplayer/HeadphoneType;

    iput-object v1, p0, Lcom/example/musicplayer/HeadphoneDetector;->currentType:Lcom/example/musicplayer/HeadphoneType;

    .line 107
    const-string v1, ""

    iput-object v1, p0, Lcom/example/musicplayer/HeadphoneDetector;->deviceName:Ljava/lang/String;

    .line 108
    sget-object v1, Lcom/example/musicplayer/HeadphoneType;->NONE:Lcom/example/musicplayer/HeadphoneType;

    if-eq v0, v1, :cond_f5

    .line 109
    iget-object v0, p0, Lcom/example/musicplayer/HeadphoneDetector;->onHeadphoneChanged:Lkotlin/jvm/functions/Function2;

    if-eqz v0, :cond_f5

    iget-object v1, p0, Lcom/example/musicplayer/HeadphoneDetector;->currentType:Lcom/example/musicplayer/HeadphoneType;

    iget-object v2, p0, Lcom/example/musicplayer/HeadphoneDetector;->deviceName:Ljava/lang/String;

    invoke-interface {v0, v1, v2}, Lkotlin/jvm/functions/Function2;->invoke(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    :cond_f5
    return-void
.end method


# virtual methods
.method public final getCurrentType()Lcom/example/musicplayer/HeadphoneType;
    .registers 2

    .line 22
    iget-object v0, p0, Lcom/example/musicplayer/HeadphoneDetector;->currentType:Lcom/example/musicplayer/HeadphoneType;

    return-object v0
.end method

.method public final getDeviceName()Ljava/lang/String;
    .registers 2

    .line 24
    iget-object v0, p0, Lcom/example/musicplayer/HeadphoneDetector;->deviceName:Ljava/lang/String;

    return-object v0
.end method

.method public final getOnHeadphoneChanged()Lkotlin/jvm/functions/Function2;
    .registers 2
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()",
            "Lkotlin/jvm/functions/Function2<",
            "Lcom/example/musicplayer/HeadphoneType;",
            "Ljava/lang/String;",
            "Lkotlin/Unit;",
            ">;"
        }
    .end annotation

    .line 26
    iget-object v0, p0, Lcom/example/musicplayer/HeadphoneDetector;->onHeadphoneChanged:Lkotlin/jvm/functions/Function2;

    return-object v0
.end method

.method public final setOnHeadphoneChanged(Lkotlin/jvm/functions/Function2;)V
    .registers 2
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Lkotlin/jvm/functions/Function2<",
            "-",
            "Lcom/example/musicplayer/HeadphoneType;",
            "-",
            "Ljava/lang/String;",
            "Lkotlin/Unit;",
            ">;)V"
        }
    .end annotation

    .line 26
    iput-object p1, p0, Lcom/example/musicplayer/HeadphoneDetector;->onHeadphoneChanged:Lkotlin/jvm/functions/Function2;

    return-void
.end method

.method public final start()V
    .registers 4

    .line 52
    iget-object v0, p0, Lcom/example/musicplayer/HeadphoneDetector;->audioManager:Landroid/media/AudioManager;

    iget-object v1, p0, Lcom/example/musicplayer/HeadphoneDetector;->audioDeviceCallback:Lcom/example/musicplayer/HeadphoneDetector$audioDeviceCallback$1;

    check-cast v1, Landroid/media/AudioDeviceCallback;

    const/4 v2, 0x0

    invoke-virtual {v0, v1, v2}, Landroid/media/AudioManager;->registerAudioDeviceCallback(Landroid/media/AudioDeviceCallback;Landroid/os/Handler;)V

    .line 54
    new-instance v0, Landroid/content/IntentFilter;

    invoke-direct {v0}, Landroid/content/IntentFilter;-><init>()V

    .line 55
    const-string v1, "android.bluetooth.adapter.action.CONNECTION_STATE_CHANGED"

    invoke-virtual {v0, v1}, Landroid/content/IntentFilter;->addAction(Ljava/lang/String;)V

    .line 56
    const-string v1, "android.bluetooth.adapter.action.STATE_CHANGED"

    invoke-virtual {v0, v1}, Landroid/content/IntentFilter;->addAction(Ljava/lang/String;)V

    .line 58
    iget-object v1, p0, Lcom/example/musicplayer/HeadphoneDetector;->context:Landroid/content/Context;

    iget-object v2, p0, Lcom/example/musicplayer/HeadphoneDetector;->btReceiver:Lcom/example/musicplayer/HeadphoneDetector$btReceiver$1;

    check-cast v2, Landroid/content/BroadcastReceiver;

    invoke-virtual {v1, v2, v0}, Landroid/content/Context;->registerReceiver(Landroid/content/BroadcastReceiver;Landroid/content/IntentFilter;)Landroid/content/Intent;

    .line 60
    invoke-direct {p0}, Lcom/example/musicplayer/HeadphoneDetector;->updateHeadphoneState()V

    return-void
.end method

.method public final stop()V
    .registers 3

    .line 65
    :try_start_0
    iget-object v0, p0, Lcom/example/musicplayer/HeadphoneDetector;->audioManager:Landroid/media/AudioManager;

    iget-object v1, p0, Lcom/example/musicplayer/HeadphoneDetector;->audioDeviceCallback:Lcom/example/musicplayer/HeadphoneDetector$audioDeviceCallback$1;

    check-cast v1, Landroid/media/AudioDeviceCallback;

    invoke-virtual {v0, v1}, Landroid/media/AudioManager;->unregisterAudioDeviceCallback(Landroid/media/AudioDeviceCallback;)V
    :try_end_9
    .catch Ljava/lang/Exception; {:try_start_0 .. :try_end_9} :catch_9

    .line 68
    :catch_9
    :try_start_9
    iget-object v0, p0, Lcom/example/musicplayer/HeadphoneDetector;->context:Landroid/content/Context;

    iget-object v1, p0, Lcom/example/musicplayer/HeadphoneDetector;->btReceiver:Lcom/example/musicplayer/HeadphoneDetector$btReceiver$1;

    check-cast v1, Landroid/content/BroadcastReceiver;

    invoke-virtual {v0, v1}, Landroid/content/Context;->unregisterReceiver(Landroid/content/BroadcastReceiver;)V
    :try_end_12
    .catch Ljava/lang/Exception; {:try_start_9 .. :try_end_12} :catch_12

    :catch_12
    return-void
.end method
