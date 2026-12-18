.class final Lcom/example/musicplayer/MusicService$startSessionPolling$1;
.super Lkotlin/coroutines/jvm/internal/SuspendLambda;
.source "MusicService.kt"

# interfaces
.implements Lkotlin/jvm/functions/Function2;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/example/musicplayer/MusicService;->startSessionPolling(Lcom/example/musicplayer/AudioClarityManager;)V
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
    c = "com.example.musicplayer.MusicService$startSessionPolling$1"
    f = "MusicService.kt"
    i = {
        0x0,
        0x0
    }
    l = {
        0xd4
    }
    m = "invokeSuspend"
    n = {
        "it",
        "$i$a$-repeat-MusicService$startSessionPolling$1$1"
    }
    s = {
        "I$2",
        "I$3"
    }
.end annotation


# instance fields
.field final synthetic $manager:Lcom/example/musicplayer/AudioClarityManager;

.field I$0:I

.field I$1:I

.field I$2:I

.field I$3:I

.field L$0:Ljava/lang/Object;

.field L$1:Ljava/lang/Object;

.field label:I

.field final synthetic this$0:Lcom/example/musicplayer/MusicService;


# direct methods
.method constructor <init>(Lcom/example/musicplayer/MusicService;Lcom/example/musicplayer/AudioClarityManager;Lkotlin/coroutines/Continuation;)V
    .registers 4
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Lcom/example/musicplayer/MusicService;",
            "Lcom/example/musicplayer/AudioClarityManager;",
            "Lkotlin/coroutines/Continuation<",
            "-",
            "Lcom/example/musicplayer/MusicService$startSessionPolling$1;",
            ">;)V"
        }
    .end annotation

    iput-object p1, p0, Lcom/example/musicplayer/MusicService$startSessionPolling$1;->this$0:Lcom/example/musicplayer/MusicService;

    iput-object p2, p0, Lcom/example/musicplayer/MusicService$startSessionPolling$1;->$manager:Lcom/example/musicplayer/AudioClarityManager;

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

    new-instance p1, Lcom/example/musicplayer/MusicService$startSessionPolling$1;

    iget-object v0, p0, Lcom/example/musicplayer/MusicService$startSessionPolling$1;->this$0:Lcom/example/musicplayer/MusicService;

    iget-object v1, p0, Lcom/example/musicplayer/MusicService$startSessionPolling$1;->$manager:Lcom/example/musicplayer/AudioClarityManager;

    invoke-direct {p1, v0, v1, p2}, Lcom/example/musicplayer/MusicService$startSessionPolling$1;-><init>(Lcom/example/musicplayer/MusicService;Lcom/example/musicplayer/AudioClarityManager;Lkotlin/coroutines/Continuation;)V

    check-cast p1, Lkotlin/coroutines/Continuation;

    return-object p1
.end method

.method public bridge synthetic invoke(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;
    .registers 3

    check-cast p1, Lkotlinx/coroutines/CoroutineScope;

    check-cast p2, Lkotlin/coroutines/Continuation;

    invoke-virtual {p0, p1, p2}, Lcom/example/musicplayer/MusicService$startSessionPolling$1;->invoke(Lkotlinx/coroutines/CoroutineScope;Lkotlin/coroutines/Continuation;)Ljava/lang/Object;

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

    invoke-virtual {p0, p1, p2}, Lcom/example/musicplayer/MusicService$startSessionPolling$1;->create(Ljava/lang/Object;Lkotlin/coroutines/Continuation;)Lkotlin/coroutines/Continuation;

    move-result-object p1

    check-cast p1, Lcom/example/musicplayer/MusicService$startSessionPolling$1;

    sget-object p2, Lkotlin/Unit;->INSTANCE:Lkotlin/Unit;

    invoke-virtual {p1, p2}, Lcom/example/musicplayer/MusicService$startSessionPolling$1;->invokeSuspend(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object p1

    return-object p1
.end method

.method public final invokeSuspend(Ljava/lang/Object;)Ljava/lang/Object;
    .registers 11

    invoke-static {}, Lkotlin/coroutines/intrinsics/IntrinsicsKt;->getCOROUTINE_SUSPENDED()Ljava/lang/Object;

    move-result-object v0

    .line 210
    iget v1, p0, Lcom/example/musicplayer/MusicService$startSessionPolling$1;->label:I

    const/4 v2, 0x1

    const/4 v3, 0x0

    if-eqz v1, :cond_24

    if-ne v1, v2, :cond_1c

    iget v1, p0, Lcom/example/musicplayer/MusicService$startSessionPolling$1;->I$1:I

    iget v4, p0, Lcom/example/musicplayer/MusicService$startSessionPolling$1;->I$0:I

    iget-object v5, p0, Lcom/example/musicplayer/MusicService$startSessionPolling$1;->L$1:Ljava/lang/Object;

    check-cast v5, Lcom/example/musicplayer/AudioClarityManager;

    iget-object v6, p0, Lcom/example/musicplayer/MusicService$startSessionPolling$1;->L$0:Ljava/lang/Object;

    check-cast v6, Lcom/example/musicplayer/MusicService;

    invoke-static {p1}, Lkotlin/ResultKt;->throwOnFailure(Ljava/lang/Object;)V

    goto :goto_49

    :cond_1c
    new-instance p1, Ljava/lang/IllegalStateException;

    const-string v0, "call to \'resume\' before \'invoke\' with coroutine"

    invoke-direct {p1, v0}, Ljava/lang/IllegalStateException;-><init>(Ljava/lang/String;)V

    throw p1

    :cond_24
    invoke-static {p1}, Lkotlin/ResultKt;->throwOnFailure(Ljava/lang/Object;)V

    .line 211
    iget-object p1, p0, Lcom/example/musicplayer/MusicService$startSessionPolling$1;->this$0:Lcom/example/musicplayer/MusicService;

    iget-object v1, p0, Lcom/example/musicplayer/MusicService$startSessionPolling$1;->$manager:Lcom/example/musicplayer/AudioClarityManager;

    const/16 v4, 0x64

    move-object v6, p1

    move-object v5, v1

    move v1, v3

    :goto_30
    if-ge v1, v4, :cond_67

    .line 212
    iput-object v6, p0, Lcom/example/musicplayer/MusicService$startSessionPolling$1;->L$0:Ljava/lang/Object;

    iput-object v5, p0, Lcom/example/musicplayer/MusicService$startSessionPolling$1;->L$1:Ljava/lang/Object;

    iput v4, p0, Lcom/example/musicplayer/MusicService$startSessionPolling$1;->I$0:I

    iput v1, p0, Lcom/example/musicplayer/MusicService$startSessionPolling$1;->I$1:I

    iput v1, p0, Lcom/example/musicplayer/MusicService$startSessionPolling$1;->I$2:I

    iput v3, p0, Lcom/example/musicplayer/MusicService$startSessionPolling$1;->I$3:I

    iput v2, p0, Lcom/example/musicplayer/MusicService$startSessionPolling$1;->label:I

    const-wide/16 v7, 0xc8

    invoke-static {v7, v8, p0}, Lkotlinx/coroutines/DelayKt;->delay(JLkotlin/coroutines/Continuation;)Ljava/lang/Object;

    move-result-object p1

    if-ne p1, v0, :cond_49

    return-object v0

    .line 213
    :cond_49
    :goto_49
    # getter for: Lcom/example/musicplayer/MusicService;->exoPlayer:Landroidx/media3/exoplayer/ExoPlayer;
    invoke-static {v6}, Lcom/example/musicplayer/MusicService;->access$getExoPlayer$p(Lcom/example/musicplayer/MusicService;)Landroidx/media3/exoplayer/ExoPlayer;

    move-result-object p1

    if-eqz p1, :cond_54

    invoke-interface {p1}, Landroidx/media3/exoplayer/ExoPlayer;->getAudioSessionId()I

    move-result p1

    goto :goto_55

    :cond_54
    move p1, v3

    :goto_55
    if-eqz p1, :cond_65

    .line 215
    sget-object v0, Lcom/example/musicplayer/MusicService;->Companion:Lcom/example/musicplayer/MusicService$Companion;

    invoke-static {p1}, Lcom/example/musicplayer/MusicService;->access$setAudioSessionId_field$cp(I)V

    .line 216
    invoke-static {v6, v3}, Lcom/example/musicplayer/MusicService;->access$setUsingGlobalSession$p(Lcom/example/musicplayer/MusicService;Z)V

    .line 217
    invoke-virtual {v5, p1}, Lcom/example/musicplayer/AudioClarityManager;->reinitializeIfNeeded(I)V

    .line 218
    sget-object p1, Lkotlin/Unit;->INSTANCE:Lkotlin/Unit;

    return-object p1

    :cond_65
    add-int/2addr v1, v2

    goto :goto_30

    .line 221
    :cond_67
    const-string p1, "MusicService"

    const-string v0, "Session polling timed out after 20 seconds"

    invoke-static {p1, v0}, Landroid/util/Log;->w(Ljava/lang/String;Ljava/lang/String;)I

    .line 222
    sget-object p1, Lkotlin/Unit;->INSTANCE:Lkotlin/Unit;

    return-object p1
.end method
