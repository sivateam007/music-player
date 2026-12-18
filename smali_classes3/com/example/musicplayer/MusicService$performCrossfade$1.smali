.class final Lcom/example/musicplayer/MusicService$performCrossfade$1;
.super Lkotlin/coroutines/jvm/internal/SuspendLambda;
.source "MusicService.kt"

# interfaces
.implements Lkotlin/jvm/functions/Function2;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/example/musicplayer/MusicService;->performCrossfade()V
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
    c = "com.example.musicplayer.MusicService$performCrossfade$1"
    f = "MusicService.kt"
    i = {}
    l = {
        0x9a
    }
    m = "invokeSuspend"
    n = {}
    s = {}
.end annotation


# instance fields
.field final synthetic $cf:I

.field final synthetic $player:Landroidx/media3/exoplayer/ExoPlayer;

.field label:I


# direct methods
.method constructor <init>(Landroidx/media3/exoplayer/ExoPlayer;ILkotlin/coroutines/Continuation;)V
    .registers 4
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Landroidx/media3/exoplayer/ExoPlayer;",
            "I",
            "Lkotlin/coroutines/Continuation<",
            "-",
            "Lcom/example/musicplayer/MusicService$performCrossfade$1;",
            ">;)V"
        }
    .end annotation

    iput-object p1, p0, Lcom/example/musicplayer/MusicService$performCrossfade$1;->$player:Landroidx/media3/exoplayer/ExoPlayer;

    iput p2, p0, Lcom/example/musicplayer/MusicService$performCrossfade$1;->$cf:I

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

    new-instance p1, Lcom/example/musicplayer/MusicService$performCrossfade$1;

    iget-object v0, p0, Lcom/example/musicplayer/MusicService$performCrossfade$1;->$player:Landroidx/media3/exoplayer/ExoPlayer;

    iget v1, p0, Lcom/example/musicplayer/MusicService$performCrossfade$1;->$cf:I

    invoke-direct {p1, v0, v1, p2}, Lcom/example/musicplayer/MusicService$performCrossfade$1;-><init>(Landroidx/media3/exoplayer/ExoPlayer;ILkotlin/coroutines/Continuation;)V

    check-cast p1, Lkotlin/coroutines/Continuation;

    return-object p1
.end method

.method public bridge synthetic invoke(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;
    .registers 3

    check-cast p1, Lkotlinx/coroutines/CoroutineScope;

    check-cast p2, Lkotlin/coroutines/Continuation;

    invoke-virtual {p0, p1, p2}, Lcom/example/musicplayer/MusicService$performCrossfade$1;->invoke(Lkotlinx/coroutines/CoroutineScope;Lkotlin/coroutines/Continuation;)Ljava/lang/Object;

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

    invoke-virtual {p0, p1, p2}, Lcom/example/musicplayer/MusicService$performCrossfade$1;->create(Ljava/lang/Object;Lkotlin/coroutines/Continuation;)Lkotlin/coroutines/Continuation;

    move-result-object p1

    check-cast p1, Lcom/example/musicplayer/MusicService$performCrossfade$1;

    sget-object p2, Lkotlin/Unit;->INSTANCE:Lkotlin/Unit;

    invoke-virtual {p1, p2}, Lcom/example/musicplayer/MusicService$performCrossfade$1;->invokeSuspend(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object p1

    return-object p1
.end method

.method public final invokeSuspend(Ljava/lang/Object;)Ljava/lang/Object;
    .registers 13

    invoke-static {}, Lkotlin/coroutines/intrinsics/IntrinsicsKt;->getCOROUTINE_SUSPENDED()Ljava/lang/Object;

    move-result-object v0

    .line 152
    iget v1, p0, Lcom/example/musicplayer/MusicService$performCrossfade$1;->label:I

    const/4 v2, 0x1

    if-eqz v1, :cond_17

    if-ne v1, v2, :cond_f

    invoke-static {p1}, Lkotlin/ResultKt;->throwOnFailure(Ljava/lang/Object;)V

    goto :goto_30

    :cond_f
    new-instance p1, Ljava/lang/IllegalStateException;

    const-string v0, "call to \'resume\' before \'invoke\' with coroutine"

    invoke-direct {p1, v0}, Ljava/lang/IllegalStateException;-><init>(Ljava/lang/String;)V

    throw p1

    :cond_17
    invoke-static {p1}, Lkotlin/ResultKt;->throwOnFailure(Ljava/lang/Object;)V

    .line 153
    :catch_1a
    :goto_1a
    iget-object p1, p0, Lcom/example/musicplayer/MusicService$performCrossfade$1;->$player:Landroidx/media3/exoplayer/ExoPlayer;

    invoke-interface {p1}, Landroidx/media3/exoplayer/ExoPlayer;->isPlaying()Z

    move-result p1

    if-eqz p1, :cond_72

    .line 154
    move-object p1, p0

    check-cast p1, Lkotlin/coroutines/Continuation;

    iput v2, p0, Lcom/example/musicplayer/MusicService$performCrossfade$1;->label:I

    const-wide/16 v3, 0x32

    invoke-static {v3, v4, p1}, Lkotlinx/coroutines/DelayKt;->delay(JLkotlin/coroutines/Continuation;)Ljava/lang/Object;

    move-result-object p1

    if-ne p1, v0, :cond_30

    return-object v0

    .line 155
    :cond_30
    :goto_30
    iget-object p1, p0, Lcom/example/musicplayer/MusicService$performCrossfade$1;->$player:Landroidx/media3/exoplayer/ExoPlayer;

    invoke-interface {p1}, Landroidx/media3/exoplayer/ExoPlayer;->getDuration()J

    move-result-wide v3

    .line 156
    iget-object p1, p0, Lcom/example/musicplayer/MusicService$performCrossfade$1;->$player:Landroidx/media3/exoplayer/ExoPlayer;

    invoke-interface {p1}, Landroidx/media3/exoplayer/ExoPlayer;->getCurrentPosition()J

    move-result-wide v5

    const-wide/16 v7, 0x0

    cmp-long p1, v3, v7

    if-lez p1, :cond_72

    const-wide v9, -0x7fffffffffffffffL    # -4.9E-324

    cmp-long p1, v3, v9

    if-eqz p1, :cond_72

    sub-long/2addr v3, v5

    .line 159
    iget p1, p0, Lcom/example/musicplayer/MusicService$performCrossfade$1;->$cf:I

    int-to-long v5, p1

    const-wide/16 v9, 0x3e8

    mul-long/2addr v5, v9

    cmp-long v1, v3, v5

    const/high16 v5, 0x3f800000    # 1.0f

    if-gtz v1, :cond_6d

    cmp-long v1, v3, v7

    if-lez v1, :cond_6d

    long-to-float v1, v3

    int-to-float p1, p1

    const/high16 v3, 0x447a0000    # 1000.0f

    mul-float/2addr p1, v3

    div-float/2addr v1, p1

    .line 161
    :try_start_62
    iget-object p1, p0, Lcom/example/musicplayer/MusicService$performCrossfade$1;->$player:Landroidx/media3/exoplayer/ExoPlayer;

    const/4 v3, 0x0

    invoke-static {v1, v3, v5}, Lkotlin/ranges/RangesKt;->coerceIn(FFF)F

    move-result v1

    invoke-interface {p1, v1}, Landroidx/media3/exoplayer/ExoPlayer;->setVolume(F)V
    :try_end_6c
    .catch Ljava/lang/Exception; {:try_start_62 .. :try_end_6c} :catch_1a

    goto :goto_1a

    .line 163
    :cond_6d
    :try_start_6d
    iget-object p1, p0, Lcom/example/musicplayer/MusicService$performCrossfade$1;->$player:Landroidx/media3/exoplayer/ExoPlayer;

    invoke-interface {p1, v5}, Landroidx/media3/exoplayer/ExoPlayer;->setVolume(F)V
    :try_end_72
    .catch Ljava/lang/Exception; {:try_start_6d .. :try_end_72} :catch_72

    .line 168
    :catch_72
    :cond_72
    sget-object p1, Lkotlin/Unit;->INSTANCE:Lkotlin/Unit;

    return-object p1
.end method
