.class final Lcom/example/musicplayer/MusicViewModel$loadSongs$1;
.super Lkotlin/coroutines/jvm/internal/SuspendLambda;
.source "MusicViewModel.kt"

# interfaces
.implements Lkotlin/jvm/functions/Function2;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/example/musicplayer/MusicViewModel;->loadSongs()V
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
    c = "com.example.musicplayer.MusicViewModel$loadSongs$1"
    f = "MusicViewModel.kt"
    i = {}
    l = {
        0x383
    }
    m = "invokeSuspend"
    n = {}
    s = {}
.end annotation


# instance fields
.field final synthetic $folderUris:Ljava/util/Set;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/Set<",
            "Ljava/lang/String;",
            ">;"
        }
    .end annotation
.end field

.field label:I

.field final synthetic this$0:Lcom/example/musicplayer/MusicViewModel;


# direct methods
.method constructor <init>(Lcom/example/musicplayer/MusicViewModel;Ljava/util/Set;Lkotlin/coroutines/Continuation;)V
    .registers 4
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Lcom/example/musicplayer/MusicViewModel;",
            "Ljava/util/Set<",
            "Ljava/lang/String;",
            ">;",
            "Lkotlin/coroutines/Continuation<",
            "-",
            "Lcom/example/musicplayer/MusicViewModel$loadSongs$1;",
            ">;)V"
        }
    .end annotation

    iput-object p1, p0, Lcom/example/musicplayer/MusicViewModel$loadSongs$1;->this$0:Lcom/example/musicplayer/MusicViewModel;

    iput-object p2, p0, Lcom/example/musicplayer/MusicViewModel$loadSongs$1;->$folderUris:Ljava/util/Set;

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

    new-instance p1, Lcom/example/musicplayer/MusicViewModel$loadSongs$1;

    iget-object v0, p0, Lcom/example/musicplayer/MusicViewModel$loadSongs$1;->this$0:Lcom/example/musicplayer/MusicViewModel;

    iget-object v1, p0, Lcom/example/musicplayer/MusicViewModel$loadSongs$1;->$folderUris:Ljava/util/Set;

    invoke-direct {p1, v0, v1, p2}, Lcom/example/musicplayer/MusicViewModel$loadSongs$1;-><init>(Lcom/example/musicplayer/MusicViewModel;Ljava/util/Set;Lkotlin/coroutines/Continuation;)V

    check-cast p1, Lkotlin/coroutines/Continuation;

    return-object p1
.end method

.method public bridge synthetic invoke(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;
    .registers 3

    check-cast p1, Lkotlinx/coroutines/CoroutineScope;

    check-cast p2, Lkotlin/coroutines/Continuation;

    invoke-virtual {p0, p1, p2}, Lcom/example/musicplayer/MusicViewModel$loadSongs$1;->invoke(Lkotlinx/coroutines/CoroutineScope;Lkotlin/coroutines/Continuation;)Ljava/lang/Object;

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

    invoke-virtual {p0, p1, p2}, Lcom/example/musicplayer/MusicViewModel$loadSongs$1;->create(Ljava/lang/Object;Lkotlin/coroutines/Continuation;)Lkotlin/coroutines/Continuation;

    move-result-object p1

    check-cast p1, Lcom/example/musicplayer/MusicViewModel$loadSongs$1;

    sget-object p2, Lkotlin/Unit;->INSTANCE:Lkotlin/Unit;

    invoke-virtual {p1, p2}, Lcom/example/musicplayer/MusicViewModel$loadSongs$1;->invokeSuspend(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object p1

    return-object p1
.end method

.method public final invokeSuspend(Ljava/lang/Object;)Ljava/lang/Object;
    .registers 8

    invoke-static {}, Lkotlin/coroutines/intrinsics/IntrinsicsKt;->getCOROUTINE_SUSPENDED()Ljava/lang/Object;

    move-result-object v0

    .line 898
    iget v1, p0, Lcom/example/musicplayer/MusicViewModel$loadSongs$1;->label:I

    const/4 v2, 0x1

    if-eqz v1, :cond_17

    if-ne v1, v2, :cond_f

    invoke-static {p1}, Lkotlin/ResultKt;->throwOnFailure(Ljava/lang/Object;)V

    goto :goto_38

    :cond_f
    new-instance p1, Ljava/lang/IllegalStateException;

    const-string v0, "call to \'resume\' before \'invoke\' with coroutine"

    invoke-direct {p1, v0}, Ljava/lang/IllegalStateException;-><init>(Ljava/lang/String;)V

    throw p1

    :cond_17
    invoke-static {p1}, Lkotlin/ResultKt;->throwOnFailure(Ljava/lang/Object;)V

    .line 899
    invoke-static {}, Lkotlinx/coroutines/Dispatchers;->getIO()Lkotlinx/coroutines/CoroutineDispatcher;

    move-result-object p1

    check-cast p1, Lkotlin/coroutines/CoroutineContext;

    new-instance v1, Lcom/example/musicplayer/MusicViewModel$loadSongs$1$songList$1;

    iget-object v3, p0, Lcom/example/musicplayer/MusicViewModel$loadSongs$1;->this$0:Lcom/example/musicplayer/MusicViewModel;

    iget-object v4, p0, Lcom/example/musicplayer/MusicViewModel$loadSongs$1;->$folderUris:Ljava/util/Set;

    const/4 v5, 0x0

    invoke-direct {v1, v3, v4, v5}, Lcom/example/musicplayer/MusicViewModel$loadSongs$1$songList$1;-><init>(Lcom/example/musicplayer/MusicViewModel;Ljava/util/Set;Lkotlin/coroutines/Continuation;)V

    check-cast v1, Lkotlin/jvm/functions/Function2;

    move-object v3, p0

    check-cast v3, Lkotlin/coroutines/Continuation;

    iput v2, p0, Lcom/example/musicplayer/MusicViewModel$loadSongs$1;->label:I

    invoke-static {p1, v1, v3}, Lkotlinx/coroutines/BuildersKt;->withContext(Lkotlin/coroutines/CoroutineContext;Lkotlin/jvm/functions/Function2;Lkotlin/coroutines/Continuation;)Ljava/lang/Object;

    move-result-object p1

    if-ne p1, v0, :cond_38

    return-object v0

    .line 898
    :cond_38
    :goto_38
    check-cast p1, Ljava/util/List;

    .line 902
    iget-object v0, p0, Lcom/example/musicplayer/MusicViewModel$loadSongs$1;->this$0:Lcom/example/musicplayer/MusicViewModel;

    # getter for: Lcom/example/musicplayer/MusicViewModel;->_songs:Landroidx/compose/runtime/MutableState;
    invoke-static {v0}, Lcom/example/musicplayer/MusicViewModel;->access$get_songs$p(Lcom/example/musicplayer/MusicViewModel;)Landroidx/compose/runtime/MutableState;

    move-result-object v0

    invoke-interface {v0, p1}, Landroidx/compose/runtime/MutableState;->setValue(Ljava/lang/Object;)V

    .line 903
    iget-object p1, p0, Lcom/example/musicplayer/MusicViewModel$loadSongs$1;->this$0:Lcom/example/musicplayer/MusicViewModel;

    # invokes: Lcom/example/musicplayer/MusicViewModel;->syncFolderPlaylists()V
    invoke-static {p1}, Lcom/example/musicplayer/MusicViewModel;->access$syncFolderPlaylists(Lcom/example/musicplayer/MusicViewModel;)V

    .line 904
    iget-object p1, p0, Lcom/example/musicplayer/MusicViewModel$loadSongs$1;->this$0:Lcom/example/musicplayer/MusicViewModel;

    # invokes: Lcom/example/musicplayer/MusicViewModel;->maybeRestoreLastPlayback()V
    invoke-static {p1}, Lcom/example/musicplayer/MusicViewModel;->access$maybeRestoreLastPlayback(Lcom/example/musicplayer/MusicViewModel;)V

    .line 905
    iget-object p1, p0, Lcom/example/musicplayer/MusicViewModel$loadSongs$1;->this$0:Lcom/example/musicplayer/MusicViewModel;

    # invokes: Lcom/example/musicplayer/MusicViewModel;->syncFromController()V
    invoke-static {p1}, Lcom/example/musicplayer/MusicViewModel;->access$syncFromController(Lcom/example/musicplayer/MusicViewModel;)V

    .line 906
    iget-object p1, p0, Lcom/example/musicplayer/MusicViewModel$loadSongs$1;->this$0:Lcom/example/musicplayer/MusicViewModel;

    invoke-virtual {p1}, Lcom/example/musicplayer/MusicViewModel;->broadcastWidgetState()V

    .line 907
    sget-object p1, Lkotlin/Unit;->INSTANCE:Lkotlin/Unit;

    return-object p1
.end method
