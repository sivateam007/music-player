.class final Lcom/example/musicplayer/MusicViewModel$startProgressUpdate$1;
.super Lkotlin/coroutines/jvm/internal/SuspendLambda;
.source "MusicViewModel.kt"

# interfaces
.implements Lkotlin/jvm/functions/Function2;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/example/musicplayer/MusicViewModel;->startProgressUpdate()V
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
    c = "com.example.musicplayer.MusicViewModel$startProgressUpdate$1"
    f = "MusicViewModel.kt"
    i = {
        0x0,
        0x0,
        0x0,
        0x0,
        0x0,
        0x0,
        0x0
    }
    l = {
        0x34c
    }
    m = "invokeSuspend"
    n = {
        "$this$launch",
        "start",
        "end",
        "trimStart",
        "trimEnd",
        "tick",
        "pos"
    }
    s = {
        "L$0",
        "L$1",
        "L$2",
        "L$3",
        "L$4",
        "I$0",
        "J$0"
    }
.end annotation


# instance fields
.field I$0:I

.field J$0:J

.field private synthetic L$0:Ljava/lang/Object;

.field L$1:Ljava/lang/Object;

.field L$2:Ljava/lang/Object;

.field L$3:Ljava/lang/Object;

.field L$4:Ljava/lang/Object;

.field label:I

.field final synthetic this$0:Lcom/example/musicplayer/MusicViewModel;


# direct methods
.method constructor <init>(Lcom/example/musicplayer/MusicViewModel;Lkotlin/coroutines/Continuation;)V
    .registers 3
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Lcom/example/musicplayer/MusicViewModel;",
            "Lkotlin/coroutines/Continuation<",
            "-",
            "Lcom/example/musicplayer/MusicViewModel$startProgressUpdate$1;",
            ">;)V"
        }
    .end annotation

    iput-object p1, p0, Lcom/example/musicplayer/MusicViewModel$startProgressUpdate$1;->this$0:Lcom/example/musicplayer/MusicViewModel;

    const/4 p1, 0x2

    invoke-direct {p0, p1, p2}, Lkotlin/coroutines/jvm/internal/SuspendLambda;-><init>(ILkotlin/coroutines/Continuation;)V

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

    new-instance v0, Lcom/example/musicplayer/MusicViewModel$startProgressUpdate$1;

    iget-object v1, p0, Lcom/example/musicplayer/MusicViewModel$startProgressUpdate$1;->this$0:Lcom/example/musicplayer/MusicViewModel;

    invoke-direct {v0, v1, p2}, Lcom/example/musicplayer/MusicViewModel$startProgressUpdate$1;-><init>(Lcom/example/musicplayer/MusicViewModel;Lkotlin/coroutines/Continuation;)V

    iput-object p1, v0, Lcom/example/musicplayer/MusicViewModel$startProgressUpdate$1;->L$0:Ljava/lang/Object;

    check-cast v0, Lkotlin/coroutines/Continuation;

    return-object v0
.end method

.method public bridge synthetic invoke(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;
    .registers 3

    check-cast p1, Lkotlinx/coroutines/CoroutineScope;

    check-cast p2, Lkotlin/coroutines/Continuation;

    invoke-virtual {p0, p1, p2}, Lcom/example/musicplayer/MusicViewModel$startProgressUpdate$1;->invoke(Lkotlinx/coroutines/CoroutineScope;Lkotlin/coroutines/Continuation;)Ljava/lang/Object;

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

    invoke-virtual {p0, p1, p2}, Lcom/example/musicplayer/MusicViewModel$startProgressUpdate$1;->create(Ljava/lang/Object;Lkotlin/coroutines/Continuation;)Lkotlin/coroutines/Continuation;

    move-result-object p1

    check-cast p1, Lcom/example/musicplayer/MusicViewModel$startProgressUpdate$1;

    sget-object p2, Lkotlin/Unit;->INSTANCE:Lkotlin/Unit;

    invoke-virtual {p1, p2}, Lcom/example/musicplayer/MusicViewModel$startProgressUpdate$1;->invokeSuspend(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object p1

    return-object p1
.end method

.method public final invokeSuspend(Ljava/lang/Object;)Ljava/lang/Object;
    .registers 14

    iget-object v0, p0, Lcom/example/musicplayer/MusicViewModel$startProgressUpdate$1;->L$0:Ljava/lang/Object;

    check-cast v0, Lkotlinx/coroutines/CoroutineScope;

    invoke-static {}, Lkotlin/coroutines/intrinsics/IntrinsicsKt;->getCOROUTINE_SUSPENDED()Ljava/lang/Object;

    move-result-object v1

    .line 821
    iget v2, p0, Lcom/example/musicplayer/MusicViewModel$startProgressUpdate$1;->label:I

    const/4 v3, 0x1

    if-eqz v2, :cond_2e

    if-ne v2, v3, :cond_26

    iget v2, p0, Lcom/example/musicplayer/MusicViewModel$startProgressUpdate$1;->I$0:I

    iget-object v4, p0, Lcom/example/musicplayer/MusicViewModel$startProgressUpdate$1;->L$4:Ljava/lang/Object;

    check-cast v4, Ljava/lang/Long;

    iget-object v4, p0, Lcom/example/musicplayer/MusicViewModel$startProgressUpdate$1;->L$3:Ljava/lang/Object;

    check-cast v4, Ljava/lang/Long;

    iget-object v4, p0, Lcom/example/musicplayer/MusicViewModel$startProgressUpdate$1;->L$2:Ljava/lang/Object;

    check-cast v4, Ljava/lang/Long;

    iget-object v4, p0, Lcom/example/musicplayer/MusicViewModel$startProgressUpdate$1;->L$1:Ljava/lang/Object;

    check-cast v4, Ljava/lang/Long;

    invoke-static {p1}, Lkotlin/ResultKt;->throwOnFailure(Ljava/lang/Object;)V

    move p1, v2

    goto :goto_32

    :cond_26
    new-instance p1, Ljava/lang/IllegalStateException;

    const-string v0, "call to \'resume\' before \'invoke\' with coroutine"

    invoke-direct {p1, v0}, Ljava/lang/IllegalStateException;-><init>(Ljava/lang/String;)V

    throw p1

    :cond_2e
    invoke-static {p1}, Lkotlin/ResultKt;->throwOnFailure(Ljava/lang/Object;)V

    const/4 p1, 0x0

    .line 823
    :cond_32
    :goto_32
    invoke-static {v0}, Lkotlinx/coroutines/CoroutineScopeKt;->isActive(Lkotlinx/coroutines/CoroutineScope;)Z

    move-result v2

    if-eqz v2, :cond_ed

    .line 824
    iget-object v2, p0, Lcom/example/musicplayer/MusicViewModel$startProgressUpdate$1;->this$0:Lcom/example/musicplayer/MusicViewModel;

    # getter for: Lcom/example/musicplayer/MusicViewModel;->mediaController:Landroidx/media3/session/MediaController;
    invoke-static {v2}, Lcom/example/musicplayer/MusicViewModel;->access$getMediaController$p(Lcom/example/musicplayer/MusicViewModel;)Landroidx/media3/session/MediaController;

    move-result-object v2

    if-eqz v2, :cond_45

    invoke-virtual {v2}, Landroidx/media3/session/MediaController;->getCurrentPosition()J

    move-result-wide v4

    goto :goto_47

    :cond_45
    const-wide/16 v4, 0x0

    .line 825
    :goto_47
    iget-object v2, p0, Lcom/example/musicplayer/MusicViewModel$startProgressUpdate$1;->this$0:Lcom/example/musicplayer/MusicViewModel;

    # getter for: Lcom/example/musicplayer/MusicViewModel;->_currentPosition:Landroidx/compose/runtime/MutableLongState;
    invoke-static {v2}, Lcom/example/musicplayer/MusicViewModel;->access$get_currentPosition$p(Lcom/example/musicplayer/MusicViewModel;)Landroidx/compose/runtime/MutableLongState;

    move-result-object v2

    invoke-interface {v2, v4, v5}, Landroidx/compose/runtime/MutableLongState;->setLongValue(J)V

    .line 827
    iget-object v2, p0, Lcom/example/musicplayer/MusicViewModel$startProgressUpdate$1;->this$0:Lcom/example/musicplayer/MusicViewModel;

    # getter for: Lcom/example/musicplayer/MusicViewModel;->_abStart:Landroidx/compose/runtime/MutableState;
    invoke-static {v2}, Lcom/example/musicplayer/MusicViewModel;->access$get_abStart$p(Lcom/example/musicplayer/MusicViewModel;)Landroidx/compose/runtime/MutableState;

    move-result-object v2

    invoke-interface {v2}, Landroidx/compose/runtime/MutableState;->getValue()Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Ljava/lang/Long;

    .line 828
    iget-object v6, p0, Lcom/example/musicplayer/MusicViewModel$startProgressUpdate$1;->this$0:Lcom/example/musicplayer/MusicViewModel;

    # getter for: Lcom/example/musicplayer/MusicViewModel;->_abEnd:Landroidx/compose/runtime/MutableState;
    invoke-static {v6}, Lcom/example/musicplayer/MusicViewModel;->access$get_abEnd$p(Lcom/example/musicplayer/MusicViewModel;)Landroidx/compose/runtime/MutableState;

    move-result-object v6

    invoke-interface {v6}, Landroidx/compose/runtime/MutableState;->getValue()Ljava/lang/Object;

    move-result-object v6

    check-cast v6, Ljava/lang/Long;

    if-eqz v2, :cond_83

    if-eqz v6, :cond_83

    .line 829
    invoke-virtual {v6}, Ljava/lang/Long;->longValue()J

    move-result-wide v7

    cmp-long v7, v4, v7

    if-ltz v7, :cond_83

    .line 830
    iget-object v7, p0, Lcom/example/musicplayer/MusicViewModel$startProgressUpdate$1;->this$0:Lcom/example/musicplayer/MusicViewModel;

    # getter for: Lcom/example/musicplayer/MusicViewModel;->mediaController:Landroidx/media3/session/MediaController;
    invoke-static {v7}, Lcom/example/musicplayer/MusicViewModel;->access$getMediaController$p(Lcom/example/musicplayer/MusicViewModel;)Landroidx/media3/session/MediaController;

    move-result-object v7

    if-eqz v7, :cond_83

    invoke-virtual {v2}, Ljava/lang/Long;->longValue()J

    move-result-wide v8

    invoke-virtual {v7, v8, v9}, Landroidx/media3/session/MediaController;->seekTo(J)V

    .line 833
    :cond_83
    iget-object v7, p0, Lcom/example/musicplayer/MusicViewModel$startProgressUpdate$1;->this$0:Lcom/example/musicplayer/MusicViewModel;

    # getter for: Lcom/example/musicplayer/MusicViewModel;->_trimStart:Landroidx/compose/runtime/MutableState;
    invoke-static {v7}, Lcom/example/musicplayer/MusicViewModel;->access$get_trimStart$p(Lcom/example/musicplayer/MusicViewModel;)Landroidx/compose/runtime/MutableState;

    move-result-object v7

    invoke-interface {v7}, Landroidx/compose/runtime/MutableState;->getValue()Ljava/lang/Object;

    move-result-object v7

    check-cast v7, Ljava/lang/Long;

    .line 834
    iget-object v8, p0, Lcom/example/musicplayer/MusicViewModel$startProgressUpdate$1;->this$0:Lcom/example/musicplayer/MusicViewModel;

    # getter for: Lcom/example/musicplayer/MusicViewModel;->_trimEnd:Landroidx/compose/runtime/MutableState;
    invoke-static {v8}, Lcom/example/musicplayer/MusicViewModel;->access$get_trimEnd$p(Lcom/example/musicplayer/MusicViewModel;)Landroidx/compose/runtime/MutableState;

    move-result-object v8

    invoke-interface {v8}, Landroidx/compose/runtime/MutableState;->getValue()Ljava/lang/Object;

    move-result-object v8

    check-cast v8, Ljava/lang/Long;

    if-eqz v7, :cond_b6

    if-eqz v8, :cond_b6

    .line 835
    invoke-virtual {v8}, Ljava/lang/Long;->longValue()J

    move-result-wide v9

    cmp-long v9, v4, v9

    if-ltz v9, :cond_b6

    .line 836
    iget-object v9, p0, Lcom/example/musicplayer/MusicViewModel$startProgressUpdate$1;->this$0:Lcom/example/musicplayer/MusicViewModel;

    # getter for: Lcom/example/musicplayer/MusicViewModel;->mediaController:Landroidx/media3/session/MediaController;
    invoke-static {v9}, Lcom/example/musicplayer/MusicViewModel;->access$getMediaController$p(Lcom/example/musicplayer/MusicViewModel;)Landroidx/media3/session/MediaController;

    move-result-object v9

    if-eqz v9, :cond_b6

    invoke-virtual {v7}, Ljava/lang/Long;->longValue()J

    move-result-wide v10

    invoke-virtual {v9, v10, v11}, Landroidx/media3/session/MediaController;->seekTo(J)V

    .line 839
    :cond_b6
    rem-int/lit8 v9, p1, 0xa

    if-nez v9, :cond_bf

    .line 840
    iget-object v9, p0, Lcom/example/musicplayer/MusicViewModel$startProgressUpdate$1;->this$0:Lcom/example/musicplayer/MusicViewModel;

    # invokes: Lcom/example/musicplayer/MusicViewModel;->saveLastPlaybackState()V
    invoke-static {v9}, Lcom/example/musicplayer/MusicViewModel;->access$saveLastPlaybackState(Lcom/example/musicplayer/MusicViewModel;)V

    :cond_bf
    add-int/lit8 p1, p1, 0x1

    .line 844
    move-object v9, p0

    check-cast v9, Lkotlin/coroutines/Continuation;

    iput-object v0, p0, Lcom/example/musicplayer/MusicViewModel$startProgressUpdate$1;->L$0:Ljava/lang/Object;

    invoke-static {v2}, Lkotlin/coroutines/jvm/internal/SpillingKt;->nullOutSpilledVariable(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v2

    iput-object v2, p0, Lcom/example/musicplayer/MusicViewModel$startProgressUpdate$1;->L$1:Ljava/lang/Object;

    invoke-static {v6}, Lkotlin/coroutines/jvm/internal/SpillingKt;->nullOutSpilledVariable(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v2

    iput-object v2, p0, Lcom/example/musicplayer/MusicViewModel$startProgressUpdate$1;->L$2:Ljava/lang/Object;

    invoke-static {v7}, Lkotlin/coroutines/jvm/internal/SpillingKt;->nullOutSpilledVariable(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v2

    iput-object v2, p0, Lcom/example/musicplayer/MusicViewModel$startProgressUpdate$1;->L$3:Ljava/lang/Object;

    invoke-static {v8}, Lkotlin/coroutines/jvm/internal/SpillingKt;->nullOutSpilledVariable(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v2

    iput-object v2, p0, Lcom/example/musicplayer/MusicViewModel$startProgressUpdate$1;->L$4:Ljava/lang/Object;

    iput p1, p0, Lcom/example/musicplayer/MusicViewModel$startProgressUpdate$1;->I$0:I

    iput-wide v4, p0, Lcom/example/musicplayer/MusicViewModel$startProgressUpdate$1;->J$0:J

    iput v3, p0, Lcom/example/musicplayer/MusicViewModel$startProgressUpdate$1;->label:I

    const-wide/16 v4, 0x64

    invoke-static {v4, v5, v9}, Lkotlinx/coroutines/DelayKt;->delay(JLkotlin/coroutines/Continuation;)Ljava/lang/Object;

    move-result-object v2

    if-ne v2, v1, :cond_32

    return-object v1

    .line 846
    :cond_ed
    sget-object p1, Lkotlin/Unit;->INSTANCE:Lkotlin/Unit;

    return-object p1
.end method
