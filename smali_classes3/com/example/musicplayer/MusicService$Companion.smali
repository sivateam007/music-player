.class public final Lcom/example/musicplayer/MusicService$Companion;
.super Ljava/lang/Object;
.source "MusicService.kt"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lcom/example/musicplayer/MusicService;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x19
    name = "Companion"
.end annotation

.annotation runtime Lkotlin/Metadata;
    d1 = {
        "\u0000R\n\u0002\u0018\u0002\n\u0002\u0010\u0000\n\u0002\u0008\u0003\n\u0002\u0010\u000e\n\u0002\u0008\u0002\n\u0002\u0018\u0002\n\u0002\u0008\u0004\n\u0002\u0018\u0002\n\u0002\u0018\u0002\n\u0000\n\u0002\u0018\u0002\n\u0002\u0008\u0003\n\u0002\u0010\u0002\n\u0000\n\u0002\u0010\t\n\u0000\n\u0002\u0010\u0008\n\u0002\u0008\u0003\n\u0002\u0018\u0002\n\u0002\u0008\u0005\n\u0002\u0018\u0002\n\u0002\u0008\u0006\u0008\u0086\u0003\u0018\u00002\u00020\u0001B\t\u0008\u0002\u00a2\u0006\u0004\u0008\u0002\u0010\u0003J\u000e\u0010\u0013\u001a\u00020\u00142\u0006\u0010\u0015\u001a\u00020\u0016J\u0006\u0010\u0017\u001a\u00020\u0014R\u000e\u0010\u0004\u001a\u00020\u0005X\u0082T\u00a2\u0006\u0002\n\u0000R\u000e\u0010\u0006\u001a\u00020\u0005X\u0086T\u00a2\u0006\u0002\n\u0000R\"\u0010\t\u001a\u0004\u0018\u00010\u00082\u0008\u0010\u0007\u001a\u0004\u0018\u00010\u0008@BX\u0086\u000e\u00a2\u0006\u0008\n\u0000\u001a\u0004\u0008\n\u0010\u000bR\u0014\u0010\u000c\u001a\u0008\u0012\u0004\u0012\u00020\u000e0\rX\u0082\u0004\u00a2\u0006\u0002\n\u0000R\u0017\u0010\u000f\u001a\u0008\u0012\u0004\u0012\u00020\u000e0\u0010\u00a2\u0006\u0008\n\u0000\u001a\u0004\u0008\u0011\u0010\u0012R\u001e\u0010\u0019\u001a\u00020\u00182\u0006\u0010\u0007\u001a\u00020\u0018@BX\u0086\u000e\u00a2\u0006\u0008\n\u0000\u001a\u0004\u0008\u001a\u0010\u001bR(\u0010\u001d\u001a\u0004\u0018\u00010\u001c2\u0008\u0010\u0007\u001a\u0004\u0018\u00010\u001c@@X\u0086\u000e\u00a2\u0006\u000e\n\u0000\u001a\u0004\u0008\u001e\u0010\u001f\"\u0004\u0008 \u0010!R(\u0010#\u001a\u0004\u0018\u00010\"2\u0008\u0010\u0007\u001a\u0004\u0018\u00010\"@@X\u0086\u000e\u00a2\u0006\u000e\n\u0000\u001a\u0004\u0008$\u0010%\"\u0004\u0008&\u0010\'\u00a8\u0006("
    }
    d2 = {
        "Lcom/example/musicplayer/MusicService$Companion;",
        "",
        "<init>",
        "()V",
        "TAG",
        "",
        "EXTRA_OPEN_PLAYER",
        "value",
        "Lcom/example/musicplayer/MusicService;",
        "instance",
        "getInstance",
        "()Lcom/example/musicplayer/MusicService;",
        "_sleepTimer",
        "Lkotlinx/coroutines/flow/MutableStateFlow;",
        "Lcom/example/musicplayer/SleepTimerState;",
        "sleepTimer",
        "Lkotlinx/coroutines/flow/StateFlow;",
        "getSleepTimer",
        "()Lkotlinx/coroutines/flow/StateFlow;",
        "startSleepTimer",
        "",
        "durationMs",
        "",
        "cancelSleepTimer",
        "",
        "audioSessionId_field",
        "getAudioSessionId_field",
        "()I",
        "Lcom/example/musicplayer/AudioClarityManager;",
        "audioClarityManager",
        "getAudioClarityManager",
        "()Lcom/example/musicplayer/AudioClarityManager;",
        "setAudioClarityManager$app",
        "(Lcom/example/musicplayer/AudioClarityManager;)V",
        "Lcom/example/musicplayer/VolumeBoosterManager;",
        "volumeBoosterManager",
        "getVolumeBoosterManager",
        "()Lcom/example/musicplayer/VolumeBoosterManager;",
        "setVolumeBoosterManager$app",
        "(Lcom/example/musicplayer/VolumeBoosterManager;)V",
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


# direct methods
.method private constructor <init>()V
    .registers 1

    .line 299
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method

.method public synthetic constructor <init>(Lkotlin/jvm/internal/DefaultConstructorMarker;)V
    .registers 2

    invoke-direct {p0}, Lcom/example/musicplayer/MusicService$Companion;-><init>()V

    return-void
.end method


# virtual methods
.method public final cancelSleepTimer()V
    .registers 2

    .line 316
    invoke-virtual {p0}, Lcom/example/musicplayer/MusicService$Companion;->getInstance()Lcom/example/musicplayer/MusicService;

    move-result-object v0

    if-eqz v0, :cond_9

    invoke-virtual {v0}, Lcom/example/musicplayer/MusicService;->cancelSleepTimerInternal()V

    :cond_9
    return-void
.end method

.method public final getAudioClarityManager()Lcom/example/musicplayer/AudioClarityManager;
    .registers 2

    .line 323
    # getter for: Lcom/example/musicplayer/MusicService;->audioClarityManager:Lcom/example/musicplayer/AudioClarityManager;
    invoke-static {}, Lcom/example/musicplayer/MusicService;->access$getAudioClarityManager$cp()Lcom/example/musicplayer/AudioClarityManager;

    move-result-object v0

    return-object v0
.end method

.method public final getAudioSessionId_field()I
    .registers 2

    .line 319
    # getter for: Lcom/example/musicplayer/MusicService;->audioSessionId_field:I
    invoke-static {}, Lcom/example/musicplayer/MusicService;->access$getAudioSessionId_field$cp()I

    move-result v0

    return v0
.end method

.method public final getInstance()Lcom/example/musicplayer/MusicService;
    .registers 2

    .line 304
    # getter for: Lcom/example/musicplayer/MusicService;->instance:Lcom/example/musicplayer/MusicService;
    invoke-static {}, Lcom/example/musicplayer/MusicService;->access$getInstance$cp()Lcom/example/musicplayer/MusicService;

    move-result-object v0

    return-object v0
.end method

.method public final getSleepTimer()Lkotlinx/coroutines/flow/StateFlow;
    .registers 2
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()",
            "Lkotlinx/coroutines/flow/StateFlow<",
            "Lcom/example/musicplayer/SleepTimerState;",
            ">;"
        }
    .end annotation

    .line 309
    # getter for: Lcom/example/musicplayer/MusicService;->sleepTimer:Lkotlinx/coroutines/flow/StateFlow;
    invoke-static {}, Lcom/example/musicplayer/MusicService;->access$getSleepTimer$cp()Lkotlinx/coroutines/flow/StateFlow;

    move-result-object v0

    return-object v0
.end method

.method public final getVolumeBoosterManager()Lcom/example/musicplayer/VolumeBoosterManager;
    .registers 2

    .line 327
    # getter for: Lcom/example/musicplayer/MusicService;->volumeBoosterManager:Lcom/example/musicplayer/VolumeBoosterManager;
    invoke-static {}, Lcom/example/musicplayer/MusicService;->access$getVolumeBoosterManager$cp()Lcom/example/musicplayer/VolumeBoosterManager;

    move-result-object v0

    return-object v0
.end method

.method public final setAudioClarityManager$app(Lcom/example/musicplayer/AudioClarityManager;)V
    .registers 2

    .line 325
    invoke-static {p1}, Lcom/example/musicplayer/MusicService;->access$setAudioClarityManager$cp(Lcom/example/musicplayer/AudioClarityManager;)V

    return-void
.end method

.method public final setVolumeBoosterManager$app(Lcom/example/musicplayer/VolumeBoosterManager;)V
    .registers 2

    .line 329
    invoke-static {p1}, Lcom/example/musicplayer/MusicService;->access$setVolumeBoosterManager$cp(Lcom/example/musicplayer/VolumeBoosterManager;)V

    return-void
.end method

.method public final startSleepTimer(J)V
    .registers 4

    .line 312
    invoke-virtual {p0}, Lcom/example/musicplayer/MusicService$Companion;->getInstance()Lcom/example/musicplayer/MusicService;

    move-result-object v0

    if-eqz v0, :cond_9

    invoke-virtual {v0, p1, p2}, Lcom/example/musicplayer/MusicService;->startSleepTimerInternal(J)V

    :cond_9
    return-void
.end method
