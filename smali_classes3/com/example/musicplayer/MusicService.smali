.class public final Lcom/example/musicplayer/MusicService;
.super Landroidx/media3/session/MediaSessionService;
.source "MusicService.kt"


# annotations
.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Lcom/example/musicplayer/MusicService$Companion;
    }
.end annotation

.annotation runtime Lkotlin/Metadata;
    d1 = {
        "\u0000N\n\u0002\u0018\u0002\n\u0002\u0018\u0002\n\u0002\u0008\u0003\n\u0002\u0018\u0002\n\u0000\n\u0002\u0018\u0002\n\u0000\n\u0002\u0018\u0002\n\u0000\n\u0002\u0018\u0002\n\u0002\u0008\u0002\n\u0002\u0010\u000b\n\u0002\u0008\u0003\n\u0002\u0010\u0002\n\u0002\u0008\u0005\n\u0002\u0018\u0002\n\u0002\u0008\u0005\n\u0002\u0010\t\n\u0002\u0008\u0004\n\u0002\u0018\u0002\n\u0002\u0008\u0003\u0008\u0007\u0018\u0000 %2\u00020\u0001:\u0001%B\u0007\u00a2\u0006\u0004\u0008\u0002\u0010\u0003J\u0008\u0010\u0011\u001a\u00020\u0012H\u0016J\u0008\u0010\u0013\u001a\u00020\u0012H\u0002J\u0008\u0010\u0014\u001a\u00020\u0012H\u0002J\u0008\u0010\u0015\u001a\u00020\u0012H\u0002J\u0010\u0010\u0016\u001a\u00020\u00122\u0006\u0010\u0017\u001a\u00020\u0018H\u0002J\u0008\u0010\u0019\u001a\u00020\u0012H\u0002J\u0010\u0010\u001a\u001a\u00020\u00122\u0006\u0010\u0017\u001a\u00020\u0018H\u0002J\u0008\u0010\u001b\u001a\u00020\u0012H\u0002J\u000e\u0010\u001c\u001a\u00020\u00122\u0006\u0010\u001d\u001a\u00020\u001eJ\u0006\u0010\u001f\u001a\u00020\u0012J\u0008\u0010 \u001a\u00020\u0012H\u0002J\u0012\u0010!\u001a\u0004\u0018\u00010\u00052\u0006\u0010\"\u001a\u00020#H\u0016J\u0008\u0010$\u001a\u00020\u0012H\u0016R\u0010\u0010\u0004\u001a\u0004\u0018\u00010\u0005X\u0082\u000e\u00a2\u0006\u0002\n\u0000R\u0010\u0010\u0006\u001a\u0004\u0018\u00010\u0007X\u0082\u000e\u00a2\u0006\u0002\n\u0000R\u000e\u0010\u0008\u001a\u00020\tX\u0082\u0004\u00a2\u0006\u0002\n\u0000R\u0010\u0010\n\u001a\u0004\u0018\u00010\u000bX\u0082\u000e\u00a2\u0006\u0002\n\u0000R\u0010\u0010\u000c\u001a\u0004\u0018\u00010\u000bX\u0082\u000e\u00a2\u0006\u0002\n\u0000R\u000e\u0010\r\u001a\u00020\u000eX\u0082\u000e\u00a2\u0006\u0002\n\u0000R\u0010\u0010\u000f\u001a\u0004\u0018\u00010\u000bX\u0082\u000e\u00a2\u0006\u0002\n\u0000R\u000e\u0010\u0010\u001a\u00020\u000eX\u0082\u000e\u00a2\u0006\u0002\n\u0000\u00a8\u0006&"
    }
    d2 = {
        "Lcom/example/musicplayer/MusicService;",
        "Landroidx/media3/session/MediaSessionService;",
        "<init>",
        "()V",
        "mediaSession",
        "Landroidx/media3/session/MediaSession;",
        "exoPlayer",
        "Landroidx/media3/exoplayer/ExoPlayer;",
        "serviceScope",
        "Lkotlinx/coroutines/CoroutineScope;",
        "sessionPollJob",
        "Lkotlinx/coroutines/Job;",
        "crossfadeJob",
        "usingGlobalSession",
        "",
        "sleepTimerJob",
        "sleepStopRequested",
        "onCreate",
        "",
        "startCrossfadeIfEnabled",
        "performCrossfade",
        "cancelCrossfade",
        "tryInitEffects",
        "manager",
        "Lcom/example/musicplayer/AudioClarityManager;",
        "maybeDisableDolby",
        "startSessionPolling",
        "stopSessionPolling",
        "startSleepTimerInternal",
        "durationMs",
        "",
        "cancelSleepTimerInternal",
        "stopAtEndOfCurrentSong",
        "onGetSession",
        "controllerInfo",
        "Landroidx/media3/session/MediaSession$ControllerInfo;",
        "onDestroy",
        "Companion",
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
.field public static final $stable:I

.field public static final Companion:Lcom/example/musicplayer/MusicService$Companion;

.field public static final EXTRA_OPEN_PLAYER:Ljava/lang/String; = "open_player"

.field private static final TAG:Ljava/lang/String; = "MusicService"

.field private static final _sleepTimer:Lkotlinx/coroutines/flow/MutableStateFlow;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Lkotlinx/coroutines/flow/MutableStateFlow<",
            "Lcom/example/musicplayer/SleepTimerState;",
            ">;"
        }
    .end annotation
.end field

.field private static volatile audioClarityManager:Lcom/example/musicplayer/AudioClarityManager;

.field private static volatile audioSessionId_field:I

.field private static volatile instance:Lcom/example/musicplayer/MusicService;

.field private static final sleepTimer:Lkotlinx/coroutines/flow/StateFlow;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Lkotlinx/coroutines/flow/StateFlow<",
            "Lcom/example/musicplayer/SleepTimerState;",
            ">;"
        }
    .end annotation
.end field

.field private static volatile volumeBoosterManager:Lcom/example/musicplayer/VolumeBoosterManager;


# instance fields
.field private crossfadeJob:Lkotlinx/coroutines/Job;

.field private exoPlayer:Landroidx/media3/exoplayer/ExoPlayer;

.field private mediaSession:Landroidx/media3/session/MediaSession;

.field private final serviceScope:Lkotlinx/coroutines/CoroutineScope;

.field private sessionPollJob:Lkotlinx/coroutines/Job;

.field private sleepStopRequested:Z

.field private sleepTimerJob:Lkotlinx/coroutines/Job;

.field private usingGlobalSession:Z


# direct methods
.method static constructor <clinit>()V
    .registers 9

    new-instance v0, Lcom/example/musicplayer/MusicService$Companion;

    const/4 v1, 0x0

    invoke-direct {v0, v1}, Lcom/example/musicplayer/MusicService$Companion;-><init>(Lkotlin/jvm/internal/DefaultConstructorMarker;)V

    sput-object v0, Lcom/example/musicplayer/MusicService;->Companion:Lcom/example/musicplayer/MusicService$Companion;

    const/16 v0, 0x8

    sput v0, Lcom/example/musicplayer/MusicService;->$stable:I

    .line 308
    new-instance v1, Lcom/example/musicplayer/SleepTimerState;

    const/4 v7, 0x7

    const/4 v8, 0x0

    const/4 v2, 0x0

    const-wide/16 v3, 0x0

    const-wide/16 v5, 0x0

    invoke-direct/range {v1 .. v8}, Lcom/example/musicplayer/SleepTimerState;-><init>(ZJJILkotlin/jvm/internal/DefaultConstructorMarker;)V

    invoke-static {v1}, Lkotlinx/coroutines/flow/StateFlowKt;->MutableStateFlow(Ljava/lang/Object;)Lkotlinx/coroutines/flow/MutableStateFlow;

    move-result-object v0

    sput-object v0, Lcom/example/musicplayer/MusicService;->_sleepTimer:Lkotlinx/coroutines/flow/MutableStateFlow;

    .line 309
    invoke-static {v0}, Lkotlinx/coroutines/flow/FlowKt;->asStateFlow(Lkotlinx/coroutines/flow/MutableStateFlow;)Lkotlinx/coroutines/flow/StateFlow;

    move-result-object v0

    sput-object v0, Lcom/example/musicplayer/MusicService;->sleepTimer:Lkotlinx/coroutines/flow/StateFlow;

    return-void
.end method

.method public constructor <init>()V
    .registers 3

    .line 32
    invoke-direct {p0}, Landroidx/media3/session/MediaSessionService;-><init>()V

    const/4 v0, 0x0

    const/4 v1, 0x1

    .line 36
    invoke-static {v0, v1, v0}, Lkotlinx/coroutines/SupervisorKt;->SupervisorJob$default(Lkotlinx/coroutines/Job;ILjava/lang/Object;)Lkotlinx/coroutines/CompletableJob;

    move-result-object v0

    invoke-static {}, Lkotlinx/coroutines/Dispatchers;->getMain()Lkotlinx/coroutines/MainCoroutineDispatcher;

    move-result-object v1

    check-cast v1, Lkotlin/coroutines/CoroutineContext;

    invoke-interface {v0, v1}, Lkotlinx/coroutines/CompletableJob;->plus(Lkotlin/coroutines/CoroutineContext;)Lkotlin/coroutines/CoroutineContext;

    move-result-object v0

    invoke-static {v0}, Lkotlinx/coroutines/CoroutineScopeKt;->CoroutineScope(Lkotlin/coroutines/CoroutineContext;)Lkotlinx/coroutines/CoroutineScope;

    move-result-object v0

    iput-object v0, p0, Lcom/example/musicplayer/MusicService;->serviceScope:Lkotlinx/coroutines/CoroutineScope;

    return-void
.end method

.method public static final synthetic access$cancelCrossfade(Lcom/example/musicplayer/MusicService;)V
    .registers 1

    .line 31
    invoke-direct {p0}, Lcom/example/musicplayer/MusicService;->cancelCrossfade()V

    return-void
.end method

.method public static final synthetic access$getAudioClarityManager$cp()Lcom/example/musicplayer/AudioClarityManager;
    .registers 1

    .line 31
    sget-object v0, Lcom/example/musicplayer/MusicService;->audioClarityManager:Lcom/example/musicplayer/AudioClarityManager;

    return-object v0
.end method

.method public static final synthetic access$getAudioSessionId_field$cp()I
    .registers 1

    .line 31
    sget v0, Lcom/example/musicplayer/MusicService;->audioSessionId_field:I

    return v0
.end method

.method public static final synthetic access$getCrossfadeJob$p(Lcom/example/musicplayer/MusicService;)Lkotlinx/coroutines/Job;
    .registers 1

    .line 31
    iget-object p0, p0, Lcom/example/musicplayer/MusicService;->crossfadeJob:Lkotlinx/coroutines/Job;

    return-object p0
.end method

.method public static final synthetic access$getExoPlayer$p(Lcom/example/musicplayer/MusicService;)Landroidx/media3/exoplayer/ExoPlayer;
    .registers 1

    .line 31
    iget-object p0, p0, Lcom/example/musicplayer/MusicService;->exoPlayer:Landroidx/media3/exoplayer/ExoPlayer;

    return-object p0
.end method

.method public static final synthetic access$getInstance$cp()Lcom/example/musicplayer/MusicService;
    .registers 1

    .line 31
    sget-object v0, Lcom/example/musicplayer/MusicService;->instance:Lcom/example/musicplayer/MusicService;

    return-object v0
.end method

.method public static final synthetic access$getSleepStopRequested$p(Lcom/example/musicplayer/MusicService;)Z
    .registers 1

    .line 31
    iget-boolean p0, p0, Lcom/example/musicplayer/MusicService;->sleepStopRequested:Z

    return p0
.end method

.method public static final synthetic access$getSleepTimer$cp()Lkotlinx/coroutines/flow/StateFlow;
    .registers 1

    .line 31
    sget-object v0, Lcom/example/musicplayer/MusicService;->sleepTimer:Lkotlinx/coroutines/flow/StateFlow;

    return-object v0
.end method

.method public static final synthetic access$getVolumeBoosterManager$cp()Lcom/example/musicplayer/VolumeBoosterManager;
    .registers 1

    .line 31
    sget-object v0, Lcom/example/musicplayer/MusicService;->volumeBoosterManager:Lcom/example/musicplayer/VolumeBoosterManager;

    return-object v0
.end method

.method public static final synthetic access$get_sleepTimer$cp()Lkotlinx/coroutines/flow/MutableStateFlow;
    .registers 1

    .line 31
    sget-object v0, Lcom/example/musicplayer/MusicService;->_sleepTimer:Lkotlinx/coroutines/flow/MutableStateFlow;

    return-object v0
.end method

.method public static final synthetic access$maybeDisableDolby(Lcom/example/musicplayer/MusicService;)V
    .registers 1

    .line 31
    invoke-direct {p0}, Lcom/example/musicplayer/MusicService;->maybeDisableDolby()V

    return-void
.end method

.method public static final synthetic access$performCrossfade(Lcom/example/musicplayer/MusicService;)V
    .registers 1

    .line 31
    invoke-direct {p0}, Lcom/example/musicplayer/MusicService;->performCrossfade()V

    return-void
.end method

.method public static final synthetic access$setAudioClarityManager$cp(Lcom/example/musicplayer/AudioClarityManager;)V
    .registers 1

    .line 31
    sput-object p0, Lcom/example/musicplayer/MusicService;->audioClarityManager:Lcom/example/musicplayer/AudioClarityManager;

    return-void
.end method

.method public static final synthetic access$setAudioSessionId_field$cp(I)V
    .registers 1

    .line 31
    sput p0, Lcom/example/musicplayer/MusicService;->audioSessionId_field:I

    return-void
.end method

.method public static final synthetic access$setSleepStopRequested$p(Lcom/example/musicplayer/MusicService;Z)V
    .registers 2

    .line 31
    iput-boolean p1, p0, Lcom/example/musicplayer/MusicService;->sleepStopRequested:Z

    return-void
.end method

.method public static final synthetic access$setUsingGlobalSession$p(Lcom/example/musicplayer/MusicService;Z)V
    .registers 2

    .line 31
    iput-boolean p1, p0, Lcom/example/musicplayer/MusicService;->usingGlobalSession:Z

    return-void
.end method

.method public static final synthetic access$setVolumeBoosterManager$cp(Lcom/example/musicplayer/VolumeBoosterManager;)V
    .registers 1

    .line 31
    sput-object p0, Lcom/example/musicplayer/MusicService;->volumeBoosterManager:Lcom/example/musicplayer/VolumeBoosterManager;

    return-void
.end method

.method public static final synthetic access$startCrossfadeIfEnabled(Lcom/example/musicplayer/MusicService;)V
    .registers 1

    .line 31
    invoke-direct {p0}, Lcom/example/musicplayer/MusicService;->startCrossfadeIfEnabled()V

    return-void
.end method

.method public static final synthetic access$stopAtEndOfCurrentSong(Lcom/example/musicplayer/MusicService;)V
    .registers 1

    .line 31
    invoke-direct {p0}, Lcom/example/musicplayer/MusicService;->stopAtEndOfCurrentSong()V

    return-void
.end method

.method public static final synthetic access$stopSessionPolling(Lcom/example/musicplayer/MusicService;)V
    .registers 1

    .line 31
    invoke-direct {p0}, Lcom/example/musicplayer/MusicService;->stopSessionPolling()V

    return-void
.end method

.method public static final synthetic access$tryInitEffects(Lcom/example/musicplayer/MusicService;Lcom/example/musicplayer/AudioClarityManager;)V
    .registers 2

    .line 31
    invoke-direct {p0, p1}, Lcom/example/musicplayer/MusicService;->tryInitEffects(Lcom/example/musicplayer/AudioClarityManager;)V

    return-void
.end method

.method private final cancelCrossfade()V
    .registers 4

    .line 172
    iget-object v0, p0, Lcom/example/musicplayer/MusicService;->crossfadeJob:Lkotlinx/coroutines/Job;

    const/4 v1, 0x0

    if-eqz v0, :cond_9

    const/4 v2, 0x1

    invoke-static {v0, v1, v2, v1}, Lkotlinx/coroutines/Job$DefaultImpls;->cancel$default(Lkotlinx/coroutines/Job;Ljava/util/concurrent/CancellationException;ILjava/lang/Object;)V

    .line 173
    :cond_9
    iput-object v1, p0, Lcom/example/musicplayer/MusicService;->crossfadeJob:Lkotlinx/coroutines/Job;

    .line 174
    :try_start_b
    iget-object v0, p0, Lcom/example/musicplayer/MusicService;->exoPlayer:Landroidx/media3/exoplayer/ExoPlayer;

    if-eqz v0, :cond_14

    const/high16 v1, 0x3f800000    # 1.0f

    invoke-interface {v0, v1}, Landroidx/media3/exoplayer/ExoPlayer;->setVolume(F)V
    :try_end_14
    .catch Ljava/lang/Exception; {:try_start_b .. :try_end_14} :catch_14

    :catch_14
    :cond_14
    return-void
.end method

.method private final maybeDisableDolby()V
    .registers 8

    .line 198
    sget-object v0, Lcom/example/musicplayer/MusicService;->audioClarityManager:Lcom/example/musicplayer/AudioClarityManager;

    if-nez v0, :cond_5

    goto :goto_b

    .line 199
    :cond_5
    invoke-virtual {v0}, Lcom/example/musicplayer/AudioClarityManager;->isEnabled()Z

    move-result v0

    if-nez v0, :cond_c

    :goto_b
    return-void

    .line 200
    :cond_c
    iget-object v1, p0, Lcom/example/musicplayer/MusicService;->serviceScope:Lkotlinx/coroutines/CoroutineScope;

    new-instance v0, Lcom/example/musicplayer/MusicService$maybeDisableDolby$1;

    const/4 v2, 0x0

    invoke-direct {v0, p0, v2}, Lcom/example/musicplayer/MusicService$maybeDisableDolby$1;-><init>(Lcom/example/musicplayer/MusicService;Lkotlin/coroutines/Continuation;)V

    move-object v4, v0

    check-cast v4, Lkotlin/jvm/functions/Function2;

    const/4 v5, 0x3

    const/4 v6, 0x0

    const/4 v3, 0x0

    invoke-static/range {v1 .. v6}, Lkotlinx/coroutines/BuildersKt;->launch$default(Lkotlinx/coroutines/CoroutineScope;Lkotlin/coroutines/CoroutineContext;Lkotlinx/coroutines/CoroutineStart;Lkotlin/jvm/functions/Function2;ILjava/lang/Object;)Lkotlinx/coroutines/Job;

    return-void
.end method

.method private final performCrossfade()V
    .registers 9

    .line 148
    iget-object v0, p0, Lcom/example/musicplayer/MusicService;->exoPlayer:Landroidx/media3/exoplayer/ExoPlayer;

    if-nez v0, :cond_5

    goto :goto_27

    .line 149
    :cond_5
    sget-object v1, Lcom/example/musicplayer/MusicService;->audioClarityManager:Lcom/example/musicplayer/AudioClarityManager;

    if-eqz v1, :cond_27

    invoke-virtual {v1}, Lcom/example/musicplayer/AudioClarityManager;->getCrossfadeDuration()I

    move-result v1

    if-gtz v1, :cond_10

    goto :goto_27

    .line 151
    :cond_10
    invoke-direct {p0}, Lcom/example/musicplayer/MusicService;->cancelCrossfade()V

    .line 152
    iget-object v2, p0, Lcom/example/musicplayer/MusicService;->serviceScope:Lkotlinx/coroutines/CoroutineScope;

    new-instance v3, Lcom/example/musicplayer/MusicService$performCrossfade$1;

    const/4 v4, 0x0

    invoke-direct {v3, v0, v1, v4}, Lcom/example/musicplayer/MusicService$performCrossfade$1;-><init>(Landroidx/media3/exoplayer/ExoPlayer;ILkotlin/coroutines/Continuation;)V

    move-object v5, v3

    check-cast v5, Lkotlin/jvm/functions/Function2;

    const/4 v6, 0x3

    const/4 v7, 0x0

    const/4 v3, 0x0

    invoke-static/range {v2 .. v7}, Lkotlinx/coroutines/BuildersKt;->launch$default(Lkotlinx/coroutines/CoroutineScope;Lkotlin/coroutines/CoroutineContext;Lkotlinx/coroutines/CoroutineStart;Lkotlin/jvm/functions/Function2;ILjava/lang/Object;)Lkotlinx/coroutines/Job;

    move-result-object v0

    iput-object v0, p0, Lcom/example/musicplayer/MusicService;->crossfadeJob:Lkotlinx/coroutines/Job;

    :cond_27
    :goto_27
    return-void
.end method

.method private final startCrossfadeIfEnabled()V
    .registers 8

    .line 121
    sget-object v0, Lcom/example/musicplayer/MusicService;->audioClarityManager:Lcom/example/musicplayer/AudioClarityManager;

    if-eqz v0, :cond_22

    invoke-virtual {v0}, Lcom/example/musicplayer/AudioClarityManager;->getCrossfadeDuration()I

    move-result v0

    if-gtz v0, :cond_b

    goto :goto_22

    .line 123
    :cond_b
    invoke-direct {p0}, Lcom/example/musicplayer/MusicService;->cancelCrossfade()V

    .line 124
    iget-object v1, p0, Lcom/example/musicplayer/MusicService;->serviceScope:Lkotlinx/coroutines/CoroutineScope;

    new-instance v2, Lcom/example/musicplayer/MusicService$startCrossfadeIfEnabled$1;

    const/4 v3, 0x0

    invoke-direct {v2, p0, v0, v3}, Lcom/example/musicplayer/MusicService$startCrossfadeIfEnabled$1;-><init>(Lcom/example/musicplayer/MusicService;ILkotlin/coroutines/Continuation;)V

    move-object v4, v2

    check-cast v4, Lkotlin/jvm/functions/Function2;

    const/4 v5, 0x3

    const/4 v6, 0x0

    const/4 v2, 0x0

    invoke-static/range {v1 .. v6}, Lkotlinx/coroutines/BuildersKt;->launch$default(Lkotlinx/coroutines/CoroutineScope;Lkotlin/coroutines/CoroutineContext;Lkotlinx/coroutines/CoroutineStart;Lkotlin/jvm/functions/Function2;ILjava/lang/Object;)Lkotlinx/coroutines/Job;

    move-result-object v0

    iput-object v0, p0, Lcom/example/musicplayer/MusicService;->crossfadeJob:Lkotlinx/coroutines/Job;

    :cond_22
    :goto_22
    return-void
.end method

.method private final startSessionPolling(Lcom/example/musicplayer/AudioClarityManager;)V
    .registers 11

    .line 209
    iget-object v0, p0, Lcom/example/musicplayer/MusicService;->sessionPollJob:Lkotlinx/coroutines/Job;

    const/4 v1, 0x0

    if-eqz v0, :cond_9

    const/4 v2, 0x1

    invoke-static {v0, v1, v2, v1}, Lkotlinx/coroutines/Job$DefaultImpls;->cancel$default(Lkotlinx/coroutines/Job;Ljava/util/concurrent/CancellationException;ILjava/lang/Object;)V

    .line 210
    :cond_9
    iget-object v3, p0, Lcom/example/musicplayer/MusicService;->serviceScope:Lkotlinx/coroutines/CoroutineScope;

    new-instance v0, Lcom/example/musicplayer/MusicService$startSessionPolling$1;

    invoke-direct {v0, p0, p1, v1}, Lcom/example/musicplayer/MusicService$startSessionPolling$1;-><init>(Lcom/example/musicplayer/MusicService;Lcom/example/musicplayer/AudioClarityManager;Lkotlin/coroutines/Continuation;)V

    move-object v6, v0

    check-cast v6, Lkotlin/jvm/functions/Function2;

    const/4 v7, 0x3

    const/4 v8, 0x0

    const/4 v4, 0x0

    const/4 v5, 0x0

    invoke-static/range {v3 .. v8}, Lkotlinx/coroutines/BuildersKt;->launch$default(Lkotlinx/coroutines/CoroutineScope;Lkotlin/coroutines/CoroutineContext;Lkotlinx/coroutines/CoroutineStart;Lkotlin/jvm/functions/Function2;ILjava/lang/Object;)Lkotlinx/coroutines/Job;

    move-result-object p1

    iput-object p1, p0, Lcom/example/musicplayer/MusicService;->sessionPollJob:Lkotlinx/coroutines/Job;

    return-void
.end method

.method private final stopAtEndOfCurrentSong()V
    .registers 9

    .line 256
    iget-object v0, p0, Lcom/example/musicplayer/MusicService;->exoPlayer:Landroidx/media3/exoplayer/ExoPlayer;

    if-nez v0, :cond_5

    return-void

    :cond_5
    const/4 v1, 0x1

    .line 257
    iput-boolean v1, p0, Lcom/example/musicplayer/MusicService;->sleepStopRequested:Z

    .line 258
    iget-object v2, p0, Lcom/example/musicplayer/MusicService;->serviceScope:Lkotlinx/coroutines/CoroutineScope;

    new-instance v1, Lcom/example/musicplayer/MusicService$stopAtEndOfCurrentSong$1;

    const/4 v3, 0x0

    invoke-direct {v1, p0, v0, v3}, Lcom/example/musicplayer/MusicService$stopAtEndOfCurrentSong$1;-><init>(Lcom/example/musicplayer/MusicService;Landroidx/media3/exoplayer/ExoPlayer;Lkotlin/coroutines/Continuation;)V

    move-object v5, v1

    check-cast v5, Lkotlin/jvm/functions/Function2;

    const/4 v6, 0x3

    const/4 v7, 0x0

    const/4 v4, 0x0

    invoke-static/range {v2 .. v7}, Lkotlinx/coroutines/BuildersKt;->launch$default(Lkotlinx/coroutines/CoroutineScope;Lkotlin/coroutines/CoroutineContext;Lkotlinx/coroutines/CoroutineStart;Lkotlin/jvm/functions/Function2;ILjava/lang/Object;)Lkotlinx/coroutines/Job;

    move-result-object v0

    iput-object v0, p0, Lcom/example/musicplayer/MusicService;->sleepTimerJob:Lkotlinx/coroutines/Job;

    return-void
.end method

.method private final stopSessionPolling()V
    .registers 4

    .line 226
    iget-object v0, p0, Lcom/example/musicplayer/MusicService;->sessionPollJob:Lkotlinx/coroutines/Job;

    const/4 v1, 0x0

    if-eqz v0, :cond_9

    const/4 v2, 0x1

    invoke-static {v0, v1, v2, v1}, Lkotlinx/coroutines/Job$DefaultImpls;->cancel$default(Lkotlinx/coroutines/Job;Ljava/util/concurrent/CancellationException;ILjava/lang/Object;)V

    .line 227
    :cond_9
    iput-object v1, p0, Lcom/example/musicplayer/MusicService;->sessionPollJob:Lkotlinx/coroutines/Job;

    return-void
.end method

.method private final tryInitEffects(Lcom/example/musicplayer/AudioClarityManager;)V
    .registers 4

    .line 178
    invoke-virtual {p1}, Lcom/example/musicplayer/AudioClarityManager;->isReady()Z

    move-result v0

    if-eqz v0, :cond_7

    goto :goto_36

    .line 180
    :cond_7
    iget-object v0, p0, Lcom/example/musicplayer/MusicService;->exoPlayer:Landroidx/media3/exoplayer/ExoPlayer;

    const/4 v1, 0x0

    if-eqz v0, :cond_11

    invoke-interface {v0}, Landroidx/media3/exoplayer/ExoPlayer;->getAudioSessionId()I

    move-result v0

    goto :goto_12

    :cond_11
    move v0, v1

    :goto_12
    if-eqz v0, :cond_22

    .line 183
    sput v0, Lcom/example/musicplayer/MusicService;->audioSessionId_field:I

    .line 184
    iput-boolean v1, p0, Lcom/example/musicplayer/MusicService;->usingGlobalSession:Z

    .line 185
    invoke-direct {p0}, Lcom/example/musicplayer/MusicService;->stopSessionPolling()V

    .line 186
    invoke-virtual {p1, v0}, Lcom/example/musicplayer/AudioClarityManager;->initialize(I)V

    .line 187
    invoke-direct {p0}, Lcom/example/musicplayer/MusicService;->maybeDisableDolby()V

    return-void

    .line 188
    :cond_22
    invoke-virtual {p1}, Lcom/example/musicplayer/AudioClarityManager;->isEnabled()Z

    move-result v0

    if-eqz v0, :cond_36

    const/4 v0, 0x1

    .line 189
    iput-boolean v0, p0, Lcom/example/musicplayer/MusicService;->usingGlobalSession:Z

    .line 190
    sput v1, Lcom/example/musicplayer/MusicService;->audioSessionId_field:I

    .line 191
    invoke-virtual {p1, v1}, Lcom/example/musicplayer/AudioClarityManager;->initialize(I)V

    .line 192
    invoke-direct {p0, p1}, Lcom/example/musicplayer/MusicService;->startSessionPolling(Lcom/example/musicplayer/AudioClarityManager;)V

    .line 193
    invoke-direct {p0}, Lcom/example/musicplayer/MusicService;->maybeDisableDolby()V

    :cond_36
    :goto_36
    return-void
.end method


# virtual methods
.method public final cancelSleepTimerInternal()V
    .registers 10

    .line 249
    iget-object v0, p0, Lcom/example/musicplayer/MusicService;->sleepTimerJob:Lkotlinx/coroutines/Job;

    const/4 v1, 0x0

    if-eqz v0, :cond_9

    const/4 v2, 0x1

    invoke-static {v0, v1, v2, v1}, Lkotlinx/coroutines/Job$DefaultImpls;->cancel$default(Lkotlinx/coroutines/Job;Ljava/util/concurrent/CancellationException;ILjava/lang/Object;)V

    .line 250
    :cond_9
    iput-object v1, p0, Lcom/example/musicplayer/MusicService;->sleepTimerJob:Lkotlinx/coroutines/Job;

    const/4 v0, 0x0

    .line 251
    iput-boolean v0, p0, Lcom/example/musicplayer/MusicService;->sleepStopRequested:Z

    .line 252
    sget-object v0, Lcom/example/musicplayer/MusicService;->_sleepTimer:Lkotlinx/coroutines/flow/MutableStateFlow;

    new-instance v1, Lcom/example/musicplayer/SleepTimerState;

    const/4 v7, 0x7

    const/4 v8, 0x0

    const/4 v2, 0x0

    const-wide/16 v3, 0x0

    const-wide/16 v5, 0x0

    invoke-direct/range {v1 .. v8}, Lcom/example/musicplayer/SleepTimerState;-><init>(ZJJILkotlin/jvm/internal/DefaultConstructorMarker;)V

    invoke-interface {v0, v1}, Lkotlinx/coroutines/flow/MutableStateFlow;->setValue(Ljava/lang/Object;)V

    return-void
.end method

.method public onCreate()V
    .registers 9

    const-string v0, "MusicService"

    .line 44
    invoke-super {p0}, Landroidx/media3/session/MediaSessionService;->onCreate()V

    .line 46
    new-instance v1, Landroidx/media3/exoplayer/ExoPlayer$Builder;

    move-object v2, p0

    check-cast v2, Landroid/content/Context;

    invoke-direct {v1, v2}, Landroidx/media3/exoplayer/ExoPlayer$Builder;-><init>(Landroid/content/Context;)V

    .line 48
    new-instance v3, Landroidx/media3/common/AudioAttributes$Builder;

    invoke-direct {v3}, Landroidx/media3/common/AudioAttributes$Builder;-><init>()V

    const/4 v4, 0x2

    .line 49
    invoke-virtual {v3, v4}, Landroidx/media3/common/AudioAttributes$Builder;->setContentType(I)Landroidx/media3/common/AudioAttributes$Builder;

    move-result-object v3

    const/4 v4, 0x1

    .line 50
    invoke-virtual {v3, v4}, Landroidx/media3/common/AudioAttributes$Builder;->setUsage(I)Landroidx/media3/common/AudioAttributes$Builder;

    move-result-object v3

    .line 51
    invoke-virtual {v3}, Landroidx/media3/common/AudioAttributes$Builder;->build()Landroidx/media3/common/AudioAttributes;

    move-result-object v3

    .line 47
    invoke-virtual {v1, v3, v4}, Landroidx/media3/exoplayer/ExoPlayer$Builder;->setAudioAttributes(Landroidx/media3/common/AudioAttributes;Z)Landroidx/media3/exoplayer/ExoPlayer$Builder;

    move-result-object v1

    .line 54
    invoke-virtual {v1, v4}, Landroidx/media3/exoplayer/ExoPlayer$Builder;->setWakeMode(I)Landroidx/media3/exoplayer/ExoPlayer$Builder;

    move-result-object v1

    .line 55
    invoke-virtual {v1, v4}, Landroidx/media3/exoplayer/ExoPlayer$Builder;->setHandleAudioBecomingNoisy(Z)Landroidx/media3/exoplayer/ExoPlayer$Builder;

    move-result-object v1

    .line 56
    invoke-virtual {v1}, Landroidx/media3/exoplayer/ExoPlayer$Builder;->build()Landroidx/media3/exoplayer/ExoPlayer;

    move-result-object v1

    const-string v3, "build(...)"

    invoke-static {v1, v3}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullExpressionValue(Ljava/lang/Object;Ljava/lang/String;)V

    .line 58
    iput-object v1, p0, Lcom/example/musicplayer/MusicService;->exoPlayer:Landroidx/media3/exoplayer/ExoPlayer;

    .line 59
    sput-object p0, Lcom/example/musicplayer/MusicService;->instance:Lcom/example/musicplayer/MusicService;

    const/4 v3, 0x0

    .line 61
    :try_start_3a
    new-instance v5, Lcom/example/musicplayer/AudioClarityManager;

    move-object v6, p0

    check-cast v6, Landroid/content/Context;

    invoke-direct {v5, v6}, Lcom/example/musicplayer/AudioClarityManager;-><init>(Landroid/content/Context;)V
    :try_end_42
    .catch Ljava/lang/Exception; {:try_start_3a .. :try_end_42} :catch_43

    goto :goto_4c

    :catch_43
    move-exception v5

    const-string v6, "Failed to create AudioClarityManager"

    check-cast v5, Ljava/lang/Throwable;

    invoke-static {v0, v6, v5}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;Ljava/lang/Throwable;)I

    move-object v5, v3

    .line 62
    :goto_4c
    sput-object v5, Lcom/example/musicplayer/MusicService;->audioClarityManager:Lcom/example/musicplayer/AudioClarityManager;

    .line 64
    :try_start_4e
    new-instance v6, Lcom/example/musicplayer/VolumeBoosterManager;

    move-object v7, p0

    check-cast v7, Landroid/content/Context;

    invoke-direct {v6, v7}, Lcom/example/musicplayer/VolumeBoosterManager;-><init>(Landroid/content/Context;)V
    :try_end_56
    .catch Ljava/lang/Exception; {:try_start_4e .. :try_end_56} :catch_58

    move-object v3, v6

    goto :goto_60

    :catch_58
    move-exception v6

    const-string v7, "Failed to create VolumeBoosterManager"

    check-cast v6, Ljava/lang/Throwable;

    invoke-static {v0, v7, v6}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;Ljava/lang/Throwable;)I

    .line 65
    :goto_60
    sput-object v3, Lcom/example/musicplayer/MusicService;->volumeBoosterManager:Lcom/example/musicplayer/VolumeBoosterManager;

    if-eqz v3, :cond_67

    .line 66
    invoke-virtual {v3}, Lcom/example/musicplayer/VolumeBoosterManager;->initialize()V

    .line 68
    :cond_67
    new-instance v0, Lcom/example/musicplayer/MusicService$onCreate$1;

    invoke-direct {v0, p0, v5, v1}, Lcom/example/musicplayer/MusicService$onCreate$1;-><init>(Lcom/example/musicplayer/MusicService;Lcom/example/musicplayer/AudioClarityManager;Landroidx/media3/exoplayer/ExoPlayer;)V

    check-cast v0, Landroidx/media3/common/Player$Listener;

    invoke-interface {v1, v0}, Landroidx/media3/exoplayer/ExoPlayer;->addListener(Landroidx/media3/common/Player$Listener;)V

    .line 114
    new-instance v0, Landroid/content/Intent;

    const-class v3, Lcom/example/musicplayer/MainActivity;

    invoke-direct {v0, v2, v3}, Landroid/content/Intent;-><init>(Landroid/content/Context;Ljava/lang/Class;)V

    const-string v3, "open_player"

    invoke-virtual {v0, v3, v4}, Landroid/content/Intent;->putExtra(Ljava/lang/String;Z)Landroid/content/Intent;

    move-result-object v0

    const/high16 v3, 0xc000000

    const/4 v4, 0x0

    .line 111
    invoke-static {v2, v4, v0, v3}, Landroid/app/PendingIntent;->getActivity(Landroid/content/Context;ILandroid/content/Intent;I)Landroid/app/PendingIntent;

    move-result-object v0

    .line 117
    new-instance v3, Landroidx/media3/session/MediaSession$Builder;

    check-cast v1, Landroidx/media3/common/Player;

    invoke-direct {v3, v2, v1}, Landroidx/media3/session/MediaSession$Builder;-><init>(Landroid/content/Context;Landroidx/media3/common/Player;)V

    invoke-virtual {v3, v0}, Landroidx/media3/session/MediaSession$Builder;->setSessionActivity(Landroid/app/PendingIntent;)Landroidx/media3/session/MediaSession$Builder;

    move-result-object v0

    invoke-virtual {v0}, Landroidx/media3/session/MediaSession$Builder;->build()Landroidx/media3/session/MediaSession;

    move-result-object v0

    iput-object v0, p0, Lcom/example/musicplayer/MusicService;->mediaSession:Landroidx/media3/session/MediaSession;

    return-void
.end method

.method public onDestroy()V
    .registers 4

    .line 281
    const-string v0, "MusicService"

    const-string v1, "=== MusicService.onDestroy ==="

    invoke-static {v0, v1}, Landroid/util/Log;->i(Ljava/lang/String;Ljava/lang/String;)I

    .line 282
    invoke-direct {p0}, Lcom/example/musicplayer/MusicService;->cancelCrossfade()V

    .line 283
    invoke-direct {p0}, Lcom/example/musicplayer/MusicService;->stopSessionPolling()V

    .line 284
    invoke-virtual {p0}, Lcom/example/musicplayer/MusicService;->cancelSleepTimerInternal()V

    .line 285
    iget-object v0, p0, Lcom/example/musicplayer/MusicService;->serviceScope:Lkotlinx/coroutines/CoroutineScope;

    const/4 v1, 0x1

    const/4 v2, 0x0

    invoke-static {v0, v2, v1, v2}, Lkotlinx/coroutines/CoroutineScopeKt;->cancel$default(Lkotlinx/coroutines/CoroutineScope;Ljava/util/concurrent/CancellationException;ILjava/lang/Object;)V

    .line 286
    sput-object v2, Lcom/example/musicplayer/MusicService;->instance:Lcom/example/musicplayer/MusicService;

    .line 287
    sget-object v0, Lcom/example/musicplayer/MusicService;->audioClarityManager:Lcom/example/musicplayer/AudioClarityManager;

    if-eqz v0, :cond_20

    invoke-virtual {v0}, Lcom/example/musicplayer/AudioClarityManager;->release()V

    .line 288
    :cond_20
    sput-object v2, Lcom/example/musicplayer/MusicService;->audioClarityManager:Lcom/example/musicplayer/AudioClarityManager;

    .line 289
    sget-object v0, Lcom/example/musicplayer/MusicService;->volumeBoosterManager:Lcom/example/musicplayer/VolumeBoosterManager;

    if-eqz v0, :cond_29

    invoke-virtual {v0}, Lcom/example/musicplayer/VolumeBoosterManager;->release()V

    .line 290
    :cond_29
    sput-object v2, Lcom/example/musicplayer/MusicService;->volumeBoosterManager:Lcom/example/musicplayer/VolumeBoosterManager;

    .line 291
    iget-object v0, p0, Lcom/example/musicplayer/MusicService;->exoPlayer:Landroidx/media3/exoplayer/ExoPlayer;

    if-eqz v0, :cond_32

    invoke-interface {v0}, Landroidx/media3/exoplayer/ExoPlayer;->release()V

    .line 292
    :cond_32
    iput-object v2, p0, Lcom/example/musicplayer/MusicService;->exoPlayer:Landroidx/media3/exoplayer/ExoPlayer;

    .line 293
    iget-object v0, p0, Lcom/example/musicplayer/MusicService;->mediaSession:Landroidx/media3/session/MediaSession;

    if-eqz v0, :cond_3b

    invoke-virtual {v0}, Landroidx/media3/session/MediaSession;->release()V

    .line 294
    :cond_3b
    iput-object v2, p0, Lcom/example/musicplayer/MusicService;->mediaSession:Landroidx/media3/session/MediaSession;

    const/4 v0, 0x0

    .line 295
    sput v0, Lcom/example/musicplayer/MusicService;->audioSessionId_field:I

    .line 296
    invoke-super {p0}, Landroidx/media3/session/MediaSessionService;->onDestroy()V

    return-void
.end method

.method public onGetSession(Landroidx/media3/session/MediaSession$ControllerInfo;)Landroidx/media3/session/MediaSession;
    .registers 3

    const-string v0, "controllerInfo"

    invoke-static {p1, v0}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullParameter(Ljava/lang/Object;Ljava/lang/String;)V

    .line 277
    iget-object p1, p0, Lcom/example/musicplayer/MusicService;->mediaSession:Landroidx/media3/session/MediaSession;

    return-object p1
.end method

.method public final startSleepTimerInternal(J)V
    .registers 12

    .line 231
    invoke-virtual {p0}, Lcom/example/musicplayer/MusicService;->cancelSleepTimerInternal()V

    .line 232
    invoke-static {}, Ljava/lang/System;->currentTimeMillis()J

    move-result-wide v0

    add-long v4, v0, p1

    .line 233
    sget-object v0, Lcom/example/musicplayer/MusicService;->_sleepTimer:Lkotlinx/coroutines/flow/MutableStateFlow;

    new-instance v2, Lcom/example/musicplayer/SleepTimerState;

    const/4 v3, 0x1

    move-wide v6, p1

    invoke-direct/range {v2 .. v7}, Lcom/example/musicplayer/SleepTimerState;-><init>(ZJJ)V

    invoke-interface {v0, v2}, Lkotlinx/coroutines/flow/MutableStateFlow;->setValue(Ljava/lang/Object;)V

    .line 234
    iget-object v3, p0, Lcom/example/musicplayer/MusicService;->serviceScope:Lkotlinx/coroutines/CoroutineScope;

    new-instance p1, Lcom/example/musicplayer/MusicService$startSleepTimerInternal$1;

    const/4 p2, 0x0

    invoke-direct {p1, p0, p2}, Lcom/example/musicplayer/MusicService$startSleepTimerInternal$1;-><init>(Lcom/example/musicplayer/MusicService;Lkotlin/coroutines/Continuation;)V

    move-object v6, p1

    check-cast v6, Lkotlin/jvm/functions/Function2;

    const/4 v7, 0x3

    const/4 v8, 0x0

    const/4 v4, 0x0

    const/4 v5, 0x0

    invoke-static/range {v3 .. v8}, Lkotlinx/coroutines/BuildersKt;->launch$default(Lkotlinx/coroutines/CoroutineScope;Lkotlin/coroutines/CoroutineContext;Lkotlinx/coroutines/CoroutineStart;Lkotlin/jvm/functions/Function2;ILjava/lang/Object;)Lkotlinx/coroutines/Job;

    move-result-object p1

    iput-object p1, p0, Lcom/example/musicplayer/MusicService;->sleepTimerJob:Lkotlinx/coroutines/Job;

    return-void
.end method
