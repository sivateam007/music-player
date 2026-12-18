.class public final Lcom/example/musicplayer/MusicService$onCreate$1;
.super Ljava/lang/Object;
.source "MusicService.kt"

# interfaces
.implements Landroidx/media3/common/Player$Listener;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/example/musicplayer/MusicService;->onCreate()V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x19
    name = null
.end annotation

.annotation system Ldalvik/annotation/SourceDebugExtension;
    value = "SMAP\nMusicService.kt\nKotlin\n*S Kotlin\n*F\n+ 1 MusicService.kt\ncom/example/musicplayer/MusicService$onCreate$1\n+ 2 fake.kt\nkotlin/jvm/internal/FakeKt\n*L\n1#1,332:1\n1#2:333\n*E\n"
.end annotation

.annotation runtime Lkotlin/Metadata;
    d1 = {
        "\u0000)\n\u0000\n\u0002\u0018\u0002\n\u0000\n\u0002\u0010\u0002\n\u0000\n\u0002\u0010\u0008\n\u0002\u0008\u0002\n\u0002\u0010\u000b\n\u0002\u0008\u0004\n\u0002\u0018\u0002\n\u0002\u0008\u0002*\u0001\u0000\u0008\n\u0018\u00002\u00020\u0001J\u0010\u0010\u0002\u001a\u00020\u00032\u0006\u0010\u0004\u001a\u00020\u0005H\u0016J\u0010\u0010\u0006\u001a\u00020\u00032\u0006\u0010\u0007\u001a\u00020\u0008H\u0016J\u0010\u0010\t\u001a\u00020\u00032\u0006\u0010\n\u001a\u00020\u0005H\u0016J\u001a\u0010\u000b\u001a\u00020\u00032\u0008\u0010\u000c\u001a\u0004\u0018\u00010\r2\u0006\u0010\u000e\u001a\u00020\u0005H\u0016\u00a8\u0006\u000f"
    }
    d2 = {
        "com/example/musicplayer/MusicService$onCreate$1",
        "Landroidx/media3/common/Player$Listener;",
        "onAudioSessionIdChanged",
        "",
        "audioSessionId",
        "",
        "onIsPlayingChanged",
        "isPlaying",
        "",
        "onPlaybackStateChanged",
        "playbackState",
        "onMediaItemTransition",
        "mediaItem",
        "Landroidx/media3/common/MediaItem;",
        "reason",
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
.field final synthetic $manager:Lcom/example/musicplayer/AudioClarityManager;

.field final synthetic $player:Landroidx/media3/exoplayer/ExoPlayer;

.field final synthetic this$0:Lcom/example/musicplayer/MusicService;


# direct methods
.method constructor <init>(Lcom/example/musicplayer/MusicService;Lcom/example/musicplayer/AudioClarityManager;Landroidx/media3/exoplayer/ExoPlayer;)V
    .registers 4

    iput-object p1, p0, Lcom/example/musicplayer/MusicService$onCreate$1;->this$0:Lcom/example/musicplayer/MusicService;

    iput-object p2, p0, Lcom/example/musicplayer/MusicService$onCreate$1;->$manager:Lcom/example/musicplayer/AudioClarityManager;

    iput-object p3, p0, Lcom/example/musicplayer/MusicService$onCreate$1;->$player:Landroidx/media3/exoplayer/ExoPlayer;

    .line 68
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public onAudioSessionIdChanged(I)V
    .registers 4

    if-eqz p1, :cond_1e

    .line 71
    sget-object v0, Lcom/example/musicplayer/MusicService;->Companion:Lcom/example/musicplayer/MusicService$Companion;

    invoke-static {p1}, Lcom/example/musicplayer/MusicService;->access$setAudioSessionId_field$cp(I)V

    .line 72
    iget-object v0, p0, Lcom/example/musicplayer/MusicService$onCreate$1;->this$0:Lcom/example/musicplayer/MusicService;

    # invokes: Lcom/example/musicplayer/MusicService;->stopSessionPolling()V
    invoke-static {v0}, Lcom/example/musicplayer/MusicService;->access$stopSessionPolling(Lcom/example/musicplayer/MusicService;)V

    .line 73
    iget-object v0, p0, Lcom/example/musicplayer/MusicService$onCreate$1;->this$0:Lcom/example/musicplayer/MusicService;

    const/4 v1, 0x0

    invoke-static {v0, v1}, Lcom/example/musicplayer/MusicService;->access$setUsingGlobalSession$p(Lcom/example/musicplayer/MusicService;Z)V

    .line 74
    iget-object v0, p0, Lcom/example/musicplayer/MusicService$onCreate$1;->$manager:Lcom/example/musicplayer/AudioClarityManager;

    if-eqz v0, :cond_19

    invoke-virtual {v0, p1}, Lcom/example/musicplayer/AudioClarityManager;->reinitializeIfNeeded(I)V

    .line 75
    :cond_19
    iget-object p1, p0, Lcom/example/musicplayer/MusicService$onCreate$1;->this$0:Lcom/example/musicplayer/MusicService;

    # invokes: Lcom/example/musicplayer/MusicService;->maybeDisableDolby()V
    invoke-static {p1}, Lcom/example/musicplayer/MusicService;->access$maybeDisableDolby(Lcom/example/musicplayer/MusicService;)V

    :cond_1e
    return-void
.end method

.method public onIsPlayingChanged(Z)V
    .registers 3

    if-eqz p1, :cond_11

    .line 81
    iget-object p1, p0, Lcom/example/musicplayer/MusicService$onCreate$1;->$manager:Lcom/example/musicplayer/AudioClarityManager;

    if-eqz p1, :cond_b

    iget-object v0, p0, Lcom/example/musicplayer/MusicService$onCreate$1;->this$0:Lcom/example/musicplayer/MusicService;

    # invokes: Lcom/example/musicplayer/MusicService;->tryInitEffects(Lcom/example/musicplayer/AudioClarityManager;)V
    invoke-static {v0, p1}, Lcom/example/musicplayer/MusicService;->access$tryInitEffects(Lcom/example/musicplayer/MusicService;Lcom/example/musicplayer/AudioClarityManager;)V

    .line 82
    :cond_b
    iget-object p1, p0, Lcom/example/musicplayer/MusicService$onCreate$1;->this$0:Lcom/example/musicplayer/MusicService;

    # invokes: Lcom/example/musicplayer/MusicService;->startCrossfadeIfEnabled()V
    invoke-static {p1}, Lcom/example/musicplayer/MusicService;->access$startCrossfadeIfEnabled(Lcom/example/musicplayer/MusicService;)V

    return-void

    .line 84
    :cond_11
    iget-object p1, p0, Lcom/example/musicplayer/MusicService$onCreate$1;->this$0:Lcom/example/musicplayer/MusicService;

    # invokes: Lcom/example/musicplayer/MusicService;->stopSessionPolling()V
    invoke-static {p1}, Lcom/example/musicplayer/MusicService;->access$stopSessionPolling(Lcom/example/musicplayer/MusicService;)V

    .line 85
    iget-object p1, p0, Lcom/example/musicplayer/MusicService$onCreate$1;->this$0:Lcom/example/musicplayer/MusicService;

    # invokes: Lcom/example/musicplayer/MusicService;->cancelCrossfade()V
    invoke-static {p1}, Lcom/example/musicplayer/MusicService;->access$cancelCrossfade(Lcom/example/musicplayer/MusicService;)V

    return-void
.end method

.method public onMediaItemTransition(Landroidx/media3/common/MediaItem;I)V
    .registers 3

    .line 104
    iget-object p1, p0, Lcom/example/musicplayer/MusicService$onCreate$1;->this$0:Lcom/example/musicplayer/MusicService;

    # getter for: Lcom/example/musicplayer/MusicService;->sleepStopRequested:Z
    invoke-static {p1}, Lcom/example/musicplayer/MusicService;->access$getSleepStopRequested$p(Lcom/example/musicplayer/MusicService;)Z

    move-result p1

    if-eqz p1, :cond_13

    .line 105
    iget-object p1, p0, Lcom/example/musicplayer/MusicService$onCreate$1;->this$0:Lcom/example/musicplayer/MusicService;

    const/4 p2, 0x0

    invoke-static {p1, p2}, Lcom/example/musicplayer/MusicService;->access$setSleepStopRequested$p(Lcom/example/musicplayer/MusicService;Z)V

    .line 106
    iget-object p1, p0, Lcom/example/musicplayer/MusicService$onCreate$1;->$player:Landroidx/media3/exoplayer/ExoPlayer;

    invoke-interface {p1}, Landroidx/media3/exoplayer/ExoPlayer;->pause()V

    :cond_13
    return-void
.end method

.method public onPlaybackStateChanged(I)V
    .registers 10

    const/4 v0, 0x3

    if-ne p1, v0, :cond_48

    .line 91
    iget-object p1, p0, Lcom/example/musicplayer/MusicService$onCreate$1;->$player:Landroidx/media3/exoplayer/ExoPlayer;

    invoke-interface {p1}, Landroidx/media3/exoplayer/ExoPlayer;->getDuration()J

    move-result-wide v0

    .line 92
    iget-object p1, p0, Lcom/example/musicplayer/MusicService$onCreate$1;->$player:Landroidx/media3/exoplayer/ExoPlayer;

    invoke-interface {p1}, Landroidx/media3/exoplayer/ExoPlayer;->getCurrentPosition()J

    move-result-wide v2

    .line 93
    sget-object p1, Lcom/example/musicplayer/MusicService;->Companion:Lcom/example/musicplayer/MusicService$Companion;

    invoke-virtual {p1}, Lcom/example/musicplayer/MusicService$Companion;->getAudioClarityManager()Lcom/example/musicplayer/AudioClarityManager;

    move-result-object p1

    if-eqz p1, :cond_1c

    invoke-virtual {p1}, Lcom/example/musicplayer/AudioClarityManager;->getCrossfadeDuration()I

    move-result p1

    goto :goto_1d

    :cond_1c
    const/4 p1, 0x0

    :goto_1d
    if-lez p1, :cond_48

    const-wide/16 v4, 0x0

    cmp-long v6, v0, v4

    if-lez v6, :cond_48

    const-wide v6, -0x7fffffffffffffffL    # -4.9E-324

    cmp-long v6, v0, v6

    if-eqz v6, :cond_48

    sub-long/2addr v0, v2

    int-to-long v2, p1

    const-wide/16 v6, 0x3e8

    mul-long/2addr v2, v6

    cmp-long p1, v0, v2

    if-gtz p1, :cond_48

    cmp-long p1, v0, v4

    if-lez p1, :cond_48

    .line 96
    iget-object p1, p0, Lcom/example/musicplayer/MusicService$onCreate$1;->this$0:Lcom/example/musicplayer/MusicService;

    # getter for: Lcom/example/musicplayer/MusicService;->crossfadeJob:Lkotlinx/coroutines/Job;
    invoke-static {p1}, Lcom/example/musicplayer/MusicService;->access$getCrossfadeJob$p(Lcom/example/musicplayer/MusicService;)Lkotlinx/coroutines/Job;

    move-result-object p1

    if-nez p1, :cond_48

    .line 97
    iget-object p1, p0, Lcom/example/musicplayer/MusicService$onCreate$1;->this$0:Lcom/example/musicplayer/MusicService;

    # invokes: Lcom/example/musicplayer/MusicService;->performCrossfade()V
    invoke-static {p1}, Lcom/example/musicplayer/MusicService;->access$performCrossfade(Lcom/example/musicplayer/MusicService;)V

    :cond_48
    return-void
.end method
