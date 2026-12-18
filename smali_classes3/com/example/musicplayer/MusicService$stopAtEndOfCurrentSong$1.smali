.class final Lcom/example/musicplayer/MusicService$stopAtEndOfCurrentSong$1;
.super Lkotlin/coroutines/jvm/internal/SuspendLambda;
.source "MusicService.kt"

# interfaces
.implements Lkotlin/jvm/functions/Function2;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/example/musicplayer/MusicService;->stopAtEndOfCurrentSong()V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x18
    name = null
.end annotation

.annotation system Ldalvik/annotation/Signature;
    value = {
        "Lkotlin/coroutines/jvm/internal/SuspendLambda;",
        "Lkotlin/jvm/functions/Function2<",
        "Lkotlinx/coroutines/CoroutineScope;",
        "Lkotlin/coroutines/Continuation<",
        "-",
        "Lkotlin/Unit;",
        ">;",
        "Ljava/lang/Object;",
        ">;"
    }
.end annotation

.annotation runtime Lkotlin/Metadata;
    d1 = {
        "\u0000\n\n\u0000\n\u0002\u0010\u0002\n\u0002\u0018\u0002\u0010\u0000\u001a\u00020\u0001*\u00020\u0002H\n"
    }
    d2 = {
        "<anonymous>",
        "",
        "Lkotlinx/coroutines/CoroutineScope;"
    }
    k = 0x3
    mv = {
        0x2,
        0x2,
        0x0
    }
    xi = 0x30
.end annotation

.annotation runtime Lkotlin/coroutines/jvm/internal/DebugMetadata;
    c = "com.example.musicplayer.MusicService$stopAtEndOfCurrentSong$1"
    f = "MusicService.kt"
    i = {
        0x1,
        0x1
    }
    l = {
        0x105,
        0x10f
    }
    m = "invokeSuspend"
    n = {
        "dur",
        "pos"
    }
    s = {
        "J$0",
        "J$1"
    }
.end annotation


# instance fields
.field final synthetic $player:Landroidx/media3/exoplayer/ExoPlayer;

.field J$0:J

.field J$1:J

.field label:I

.field final synthetic this$0:Lcom/example/musicplayer/MusicService;


# direct methods
.method constructor <init>(Lcom/example/musicplayer/MusicService;Landroidx/media3/exoplayer/ExoPlayer;Lkotlin/coroutines/Continuation;)V
    .registers 4
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Lcom/example/musicplayer/MusicService;",
            "Landroidx/media3/exoplayer/ExoPlayer;",
            "Lkotlin/coroutines/Continuation<",
            "-",
            "Lcom/example/musicplayer/MusicService$stopAtEndOfCurrentSong$1;",
            ">;)V"
        }
    .end annotation

    iput-object p1, p0, Lcom/example/musicplayer/MusicService$stopAtEndOfCurrentSong$1;->this$0:Lcom/example/musicplayer/MusicService;

    iput-object p2, p0, Lcom/example/musicplayer/MusicService$stopAtEndOfCurrentSong$1;->$player:Landroidx/media3/exoplayer/ExoPlayer;

    const/4 p1, 0x2

    invoke-direct {p0, p1, p3}, Lkotlin/coroutines/jvm/internal/SuspendLambda;-><init>(ILkotlin/coroutines/Continuation;)V

    return-void
.end method


# virtual methods
.method public final create(Ljava/lang/Object;Lkotlin/coroutines/Continuation;)Lkotlin/coroutines/Continuation;
    .registers 5
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/lang/Object;",
            "Lkotlin/coroutines/Continuation<",
            "*>;)",
            "Lkotlin/coroutines/Continuation<",
            "Lkotlin/Unit;",
            ">;"
        }
    .end annotation

    new-instance p1, Lcom/example/musicplayer/MusicService$stopAtEndOfCurrentSong$1;

    iget-object v0, p0, Lcom/example/musicplayer/MusicService$stopAtEndOfCurrentSong$1;->this$0:Lcom/example/musicplayer/MusicService;

    iget-object v1, p0, Lcom/example/musicplayer/MusicService$stopAtEndOfCurrentSong$1;->$player:Landroidx/media3/exoplayer/ExoPlayer;

    invoke-direct {p1, v0, v1, p2}, Lcom/example/musicplayer/MusicService$stopAtEndOfCurrentSong$1;-><init>(Lcom/example/musicplayer/MusicService;Landroidx/media3/exoplayer/ExoPlayer;Lkotlin/coroutines/Continuation;)V

    check-cast p1, Lkotlin/coroutines/Continuation;

    return-object p1
.end method

.method public bridge synthetic invoke(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;
    .registers 3

    check-cast p1, Lkotlinx/coroutines/CoroutineScope;

    check-cast p2, Lkotlin/coroutines/Continuation;

    invoke-virtual {p0, p1, p2}, Lcom/example/musicplayer/MusicService$stopAtEndOfCurrentSong$1;->invoke(Lkotlinx/coroutines/CoroutineScope;Lkotlin/coroutines/Continuation;)Ljava/lang/Object;

    move-result-object p1

    return-object p1
.end method

.method public final invoke(Lkotlinx/coroutines/CoroutineScope;Lkotlin/coroutines/Continuation;)Ljava/lang/Object;
    .registers 3
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Lkotlinx/coroutines/CoroutineScope;",
            "Lkotlin/coroutines/Continuation<",
            "-",
            "Lkotlin/Unit;",
            ">;)",
            "Ljava/lang/Object;"
        }
    .end annotation

    invoke-virtual {p0, p1, p2}, Lcom/example/musicplayer/MusicService$stopAtEndOfCurrentSong$1;->create(Ljava/lang/Object;Lkotlin/coroutines/Continuation;)Lkotlin/coroutines/Continuation;

    move-result-object p1

    check-cast p1, Lcom/example/musicplayer/MusicService$stopAtEndOfCurrentSong$1;

    sget-object p2, Lkotlin/Unit;->INSTANCE:Lkotlin/Unit;

    invoke-virtual {p1, p2}, Lcom/example/musicplayer/MusicService$stopAtEndOfCurrentSong$1;->invokeSuspend(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object p1

    return-object p1
.end method

.method public final invokeSuspend(Ljava/lang/Object;)Ljava/lang/Object;
    .registers 14

    invoke-static {}, Lkotlin/coroutines/intrinsics/IntrinsicsKt;->getCOROUTINE_SUSPENDED()Ljava/lang/Object;

    move-result-object v0

    .line 258
    iget v1, p0, Lcom/example/musicplayer/MusicService$stopAtEndOfCurrentSong$1;->label:I

    const/4 v2, 0x2

    const/4 v3, 0x1

    if-eqz v1, :cond_17

    if-eq v1, v3, :cond_17

    if-ne v1, v2, :cond_f

    goto :goto_17

    :cond_f
    new-instance p1, Ljava/lang/IllegalStateException;

    const-string v0, "call to \'resume\' before \'invoke\' with coroutine"

    invoke-direct {p1, v0}, Ljava/lang/IllegalStateException;-><init>(Ljava/lang/String;)V

    throw p1

    :cond_17
    :goto_17
    invoke-static {p1}, Lkotlin/ResultKt;->throwOnFailure(Ljava/lang/Object;)V

    .line 259
    :cond_1a
    iget-object p1, p0, Lcom/example/musicplayer/MusicService$stopAtEndOfCurrentSong$1;->this$0:Lcom/example/musicplayer/MusicService;

    # getter for: Lcom/example/musicplayer/MusicService;->sleepStopRequested:Z
    invoke-static {p1}, Lcom/example/musicplayer/MusicService;->access$getSleepStopRequested$p(Lcom/example/musicplayer/MusicService;)Z

    move-result p1

    if-eqz p1, :cond_7e

    .line 260
    iget-object p1, p0, Lcom/example/musicplayer/MusicService$stopAtEndOfCurrentSong$1;->$player:Landroidx/media3/exoplayer/ExoPlayer;

    invoke-interface {p1}, Landroidx/media3/exoplayer/ExoPlayer;->isPlaying()Z

    move-result p1

    if-nez p1, :cond_38

    .line 261
    move-object p1, p0

    check-cast p1, Lkotlin/coroutines/Continuation;

    iput v3, p0, Lcom/example/musicplayer/MusicService$stopAtEndOfCurrentSong$1;->label:I

    const-wide/16 v4, 0xfa

    invoke-static {v4, v5, p1}, Lkotlinx/coroutines/DelayKt;->delay(JLkotlin/coroutines/Continuation;)Ljava/lang/Object;

    move-result-object p1

    if-ne p1, v0, :cond_1a

    goto :goto_7d

    .line 264
    :cond_38
    iget-object p1, p0, Lcom/example/musicplayer/MusicService$stopAtEndOfCurrentSong$1;->$player:Landroidx/media3/exoplayer/ExoPlayer;

    invoke-interface {p1}, Landroidx/media3/exoplayer/ExoPlayer;->getDuration()J

    move-result-wide v4

    .line 265
    iget-object p1, p0, Lcom/example/musicplayer/MusicService$stopAtEndOfCurrentSong$1;->$player:Landroidx/media3/exoplayer/ExoPlayer;

    invoke-interface {p1}, Landroidx/media3/exoplayer/ExoPlayer;->getCurrentPosition()J

    move-result-wide v6

    const-wide/16 v8, 0x0

    cmp-long p1, v4, v8

    if-lez p1, :cond_6c

    const-wide v10, -0x7fffffffffffffffL    # -4.9E-324

    cmp-long p1, v4, v10

    if-eqz p1, :cond_6c

    cmp-long p1, v6, v8

    if-lez p1, :cond_6c

    const/16 p1, 0xc8

    int-to-long v8, p1

    sub-long v8, v4, v8

    cmp-long p1, v6, v8

    if-ltz p1, :cond_6c

    .line 267
    iget-object p1, p0, Lcom/example/musicplayer/MusicService$stopAtEndOfCurrentSong$1;->$player:Landroidx/media3/exoplayer/ExoPlayer;

    invoke-interface {p1}, Landroidx/media3/exoplayer/ExoPlayer;->pause()V

    .line 268
    iget-object p1, p0, Lcom/example/musicplayer/MusicService$stopAtEndOfCurrentSong$1;->this$0:Lcom/example/musicplayer/MusicService;

    const/4 v0, 0x0

    invoke-static {p1, v0}, Lcom/example/musicplayer/MusicService;->access$setSleepStopRequested$p(Lcom/example/musicplayer/MusicService;Z)V

    goto :goto_7e

    .line 271
    :cond_6c
    move-object p1, p0

    check-cast p1, Lkotlin/coroutines/Continuation;

    iput-wide v4, p0, Lcom/example/musicplayer/MusicService$stopAtEndOfCurrentSong$1;->J$0:J

    iput-wide v6, p0, Lcom/example/musicplayer/MusicService$stopAtEndOfCurrentSong$1;->J$1:J

    iput v2, p0, Lcom/example/musicplayer/MusicService$stopAtEndOfCurrentSong$1;->label:I

    const-wide/16 v4, 0x64

    invoke-static {v4, v5, p1}, Lkotlinx/coroutines/DelayKt;->delay(JLkotlin/coroutines/Continuation;)Ljava/lang/Object;

    move-result-object p1

    if-ne p1, v0, :cond_1a

    :goto_7d
    return-object v0

    .line 273
    :cond_7e
    :goto_7e
    sget-object p1, Lkotlin/Unit;->INSTANCE:Lkotlin/Unit;

    return-object p1
.end method
