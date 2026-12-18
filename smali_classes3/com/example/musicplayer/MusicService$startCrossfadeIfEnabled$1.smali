.class final Lcom/example/musicplayer/MusicService$startCrossfadeIfEnabled$1;
.super Lkotlin/coroutines/jvm/internal/SuspendLambda;
.source "MusicService.kt"

# interfaces
.implements Lkotlin/jvm/functions/Function2;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/example/musicplayer/MusicService;->startCrossfadeIfEnabled()V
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
    c = "com.example.musicplayer.MusicService$startCrossfadeIfEnabled$1"
    f = "MusicService.kt"
    i = {
        0x0
    }
    l = {
        0x7f
    }
    m = "invokeSuspend"
    n = {
        "player"
    }
    s = {
        "L$0"
    }
.end annotation


# instance fields
.field final synthetic $cf:I

.field L$0:Ljava/lang/Object;

.field label:I

.field final synthetic this$0:Lcom/example/musicplayer/MusicService;


# direct methods
.method constructor <init>(Lcom/example/musicplayer/MusicService;ILkotlin/coroutines/Continuation;)V
    .registers 4
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Lcom/example/musicplayer/MusicService;",
            "I",
            "Lkotlin/coroutines/Continuation<",
            "-",
            "Lcom/example/musicplayer/MusicService$startCrossfadeIfEnabled$1;",
            ">;)V"
        }
    .end annotation

    iput-object p1, p0, Lcom/example/musicplayer/MusicService$startCrossfadeIfEnabled$1;->this$0:Lcom/example/musicplayer/MusicService;

    iput p2, p0, Lcom/example/musicplayer/MusicService$startCrossfadeIfEnabled$1;->$cf:I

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

    new-instance p1, Lcom/example/musicplayer/MusicService$startCrossfadeIfEnabled$1;

    iget-object v0, p0, Lcom/example/musicplayer/MusicService$startCrossfadeIfEnabled$1;->this$0:Lcom/example/musicplayer/MusicService;

    iget v1, p0, Lcom/example/musicplayer/MusicService$startCrossfadeIfEnabled$1;->$cf:I

    invoke-direct {p1, v0, v1, p2}, Lcom/example/musicplayer/MusicService$startCrossfadeIfEnabled$1;-><init>(Lcom/example/musicplayer/MusicService;ILkotlin/coroutines/Continuation;)V

    check-cast p1, Lkotlin/coroutines/Continuation;

    return-object p1
.end method

.method public bridge synthetic invoke(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;
    .registers 3

    check-cast p1, Lkotlinx/coroutines/CoroutineScope;

    check-cast p2, Lkotlin/coroutines/Continuation;

    invoke-virtual {p0, p1, p2}, Lcom/example/musicplayer/MusicService$startCrossfadeIfEnabled$1;->invoke(Lkotlinx/coroutines/CoroutineScope;Lkotlin/coroutines/Continuation;)Ljava/lang/Object;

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

    invoke-virtual {p0, p1, p2}, Lcom/example/musicplayer/MusicService$startCrossfadeIfEnabled$1;->create(Ljava/lang/Object;Lkotlin/coroutines/Continuation;)Lkotlin/coroutines/Continuation;

    move-result-object p1

    check-cast p1, Lcom/example/musicplayer/MusicService$startCrossfadeIfEnabled$1;

    sget-object p2, Lkotlin/Unit;->INSTANCE:Lkotlin/Unit;

    invoke-virtual {p1, p2}, Lcom/example/musicplayer/MusicService$startCrossfadeIfEnabled$1;->invokeSuspend(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object p1

    return-object p1
.end method

.method public final invokeSuspend(Ljava/lang/Object;)Ljava/lang/Object;
    .registers 13

    invoke-static {}, Lkotlin/coroutines/intrinsics/IntrinsicsKt;->getCOROUTINE_SUSPENDED()Ljava/lang/Object;

    move-result-object v0

    .line 124
    iget v1, p0, Lcom/example/musicplayer/MusicService$startCrossfadeIfEnabled$1;->label:I

    const/4 v2, 0x1

    if-eqz v1, :cond_1b

    if-ne v1, v2, :cond_13

    iget-object v1, p0, Lcom/example/musicplayer/MusicService$startCrossfadeIfEnabled$1;->L$0:Ljava/lang/Object;

    check-cast v1, Landroidx/media3/exoplayer/ExoPlayer;

    invoke-static {p1}, Lkotlin/ResultKt;->throwOnFailure(Ljava/lang/Object;)V

    goto :goto_40

    :cond_13
    new-instance p1, Ljava/lang/IllegalStateException;

    const-string v0, "call to \'resume\' before \'invoke\' with coroutine"

    invoke-direct {p1, v0}, Ljava/lang/IllegalStateException;-><init>(Ljava/lang/String;)V

    throw p1

    :cond_1b
    invoke-static {p1}, Lkotlin/ResultKt;->throwOnFailure(Ljava/lang/Object;)V

    .line 125
    iget-object p1, p0, Lcom/example/musicplayer/MusicService$startCrossfadeIfEnabled$1;->this$0:Lcom/example/musicplayer/MusicService;

    # getter for: Lcom/example/musicplayer/MusicService;->exoPlayer:Landroidx/media3/exoplayer/ExoPlayer;
    invoke-static {p1}, Lcom/example/musicplayer/MusicService;->access$getExoPlayer$p(Lcom/example/musicplayer/MusicService;)Landroidx/media3/exoplayer/ExoPlayer;

    move-result-object p1

    if-nez p1, :cond_29

    sget-object p1, Lkotlin/Unit;->INSTANCE:Lkotlin/Unit;

    return-object p1

    :cond_29
    move-object v1, p1

    .line 126
    :catch_2a
    :cond_2a
    :goto_2a
    invoke-interface {v1}, Landroidx/media3/exoplayer/ExoPlayer;->isPlaying()Z

    move-result p1

    if-eqz p1, :cond_7b

    .line 127
    move-object p1, p0

    check-cast p1, Lkotlin/coroutines/Continuation;

    iput-object v1, p0, Lcom/example/musicplayer/MusicService$startCrossfadeIfEnabled$1;->L$0:Ljava/lang/Object;

    iput v2, p0, Lcom/example/musicplayer/MusicService$startCrossfadeIfEnabled$1;->label:I

    const-wide/16 v3, 0x32

    invoke-static {v3, v4, p1}, Lkotlinx/coroutines/DelayKt;->delay(JLkotlin/coroutines/Continuation;)Ljava/lang/Object;

    move-result-object p1

    if-ne p1, v0, :cond_40

    return-object v0

    .line 128
    :cond_40
    :goto_40
    invoke-interface {v1}, Landroidx/media3/exoplayer/ExoPlayer;->getDuration()J

    move-result-wide v3

    .line 129
    invoke-interface {v1}, Landroidx/media3/exoplayer/ExoPlayer;->getCurrentPosition()J

    move-result-wide v5

    const-wide/16 v7, 0x0

    cmp-long p1, v3, v7

    if-lez p1, :cond_2a

    const-wide v9, -0x7fffffffffffffffL    # -4.9E-324

    cmp-long p1, v3, v9

    if-eqz p1, :cond_2a

    sub-long/2addr v3, v5

    .line 132
    iget p1, p0, Lcom/example/musicplayer/MusicService$startCrossfadeIfEnabled$1;->$cf:I

    int-to-long v5, p1

    const-wide/16 v9, 0x3e8

    mul-long/2addr v5, v9

    cmp-long v5, v3, v5

    const/high16 v6, 0x3f800000    # 1.0f

    if-gtz v5, :cond_77

    cmp-long v5, v3, v7

    if-lez v5, :cond_77

    long-to-float v3, v3

    int-to-float p1, p1

    const/high16 v4, 0x447a0000    # 1000.0f

    mul-float/2addr p1, v4

    div-float/2addr v3, p1

    const/4 p1, 0x0

    .line 135
    :try_start_6f
    invoke-static {v3, p1, v6}, Lkotlin/ranges/RangesKt;->coerceIn(FFF)F

    move-result p1

    invoke-interface {v1, p1}, Landroidx/media3/exoplayer/ExoPlayer;->setVolume(F)V

    goto :goto_2a

    .line 139
    :cond_77
    invoke-interface {v1, v6}, Landroidx/media3/exoplayer/ExoPlayer;->setVolume(F)V
    :try_end_7a
    .catch Ljava/lang/Exception; {:try_start_6f .. :try_end_7a} :catch_2a

    goto :goto_2a

    .line 144
    :cond_7b
    sget-object p1, Lkotlin/Unit;->INSTANCE:Lkotlin/Unit;

    return-object p1
.end method
