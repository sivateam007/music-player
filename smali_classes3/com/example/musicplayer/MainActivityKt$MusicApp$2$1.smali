.class final Lcom/example/musicplayer/MainActivityKt$MusicApp$2$1;
.super Lkotlin/coroutines/jvm/internal/SuspendLambda;
.source "MainActivity.kt"

# interfaces
.implements Lkotlin/jvm/functions/Function2;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/example/musicplayer/MainActivityKt;->MusicApp(Lcom/example/musicplayer/MusicViewModel;ILandroidx/compose/runtime/Composer;II)V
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
    c = "com.example.musicplayer.MainActivityKt$MusicApp$2$1"
    f = "MainActivity.kt"
    i = {}
    l = {}
    m = "invokeSuspend"
    n = {}
    s = {}
.end annotation


# instance fields
.field final synthetic $currentSong$delegate:Landroidx/compose/runtime/State;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Landroidx/compose/runtime/State<",
            "Lcom/example/musicplayer/Song;",
            ">;"
        }
    .end annotation
.end field

.field final synthetic $isPlayerExpanded$delegate:Landroidx/compose/runtime/MutableState;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Landroidx/compose/runtime/MutableState<",
            "Ljava/lang/Boolean;",
            ">;"
        }
    .end annotation
.end field

.field final synthetic $openPlayerRequest:I

.field label:I


# direct methods
.method constructor <init>(ILandroidx/compose/runtime/State;Landroidx/compose/runtime/MutableState;Lkotlin/coroutines/Continuation;)V
    .registers 5
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(I",
            "Landroidx/compose/runtime/State<",
            "Lcom/example/musicplayer/Song;",
            ">;",
            "Landroidx/compose/runtime/MutableState<",
            "Ljava/lang/Boolean;",
            ">;",
            "Lkotlin/coroutines/Continuation<",
            "-",
            "Lcom/example/musicplayer/MainActivityKt$MusicApp$2$1;",
            ">;)V"
        }
    .end annotation

    iput p1, p0, Lcom/example/musicplayer/MainActivityKt$MusicApp$2$1;->$openPlayerRequest:I

    iput-object p2, p0, Lcom/example/musicplayer/MainActivityKt$MusicApp$2$1;->$currentSong$delegate:Landroidx/compose/runtime/State;

    iput-object p3, p0, Lcom/example/musicplayer/MainActivityKt$MusicApp$2$1;->$isPlayerExpanded$delegate:Landroidx/compose/runtime/MutableState;

    const/4 p1, 0x2

    invoke-direct {p0, p1, p4}, Lkotlin/coroutines/jvm/internal/SuspendLambda;-><init>(ILkotlin/coroutines/Continuation;)V

    return-void
.end method


# virtual methods
.method public final create(Ljava/lang/Object;Lkotlin/coroutines/Continuation;)Lkotlin/coroutines/Continuation;
    .registers 6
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

    new-instance p1, Lcom/example/musicplayer/MainActivityKt$MusicApp$2$1;

    iget v0, p0, Lcom/example/musicplayer/MainActivityKt$MusicApp$2$1;->$openPlayerRequest:I

    iget-object v1, p0, Lcom/example/musicplayer/MainActivityKt$MusicApp$2$1;->$currentSong$delegate:Landroidx/compose/runtime/State;

    iget-object v2, p0, Lcom/example/musicplayer/MainActivityKt$MusicApp$2$1;->$isPlayerExpanded$delegate:Landroidx/compose/runtime/MutableState;

    invoke-direct {p1, v0, v1, v2, p2}, Lcom/example/musicplayer/MainActivityKt$MusicApp$2$1;-><init>(ILandroidx/compose/runtime/State;Landroidx/compose/runtime/MutableState;Lkotlin/coroutines/Continuation;)V

    check-cast p1, Lkotlin/coroutines/Continuation;

    return-object p1
.end method

.method public bridge synthetic invoke(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;
    .registers 3

    check-cast p1, Lkotlinx/coroutines/CoroutineScope;

    check-cast p2, Lkotlin/coroutines/Continuation;

    invoke-virtual {p0, p1, p2}, Lcom/example/musicplayer/MainActivityKt$MusicApp$2$1;->invoke(Lkotlinx/coroutines/CoroutineScope;Lkotlin/coroutines/Continuation;)Ljava/lang/Object;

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

    invoke-virtual {p0, p1, p2}, Lcom/example/musicplayer/MainActivityKt$MusicApp$2$1;->create(Ljava/lang/Object;Lkotlin/coroutines/Continuation;)Lkotlin/coroutines/Continuation;

    move-result-object p1

    check-cast p1, Lcom/example/musicplayer/MainActivityKt$MusicApp$2$1;

    sget-object p2, Lkotlin/Unit;->INSTANCE:Lkotlin/Unit;

    invoke-virtual {p1, p2}, Lcom/example/musicplayer/MainActivityKt$MusicApp$2$1;->invokeSuspend(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object p1

    return-object p1
.end method

.method public final invokeSuspend(Ljava/lang/Object;)Ljava/lang/Object;
    .registers 3

    invoke-static {}, Lkotlin/coroutines/intrinsics/IntrinsicsKt;->getCOROUTINE_SUSPENDED()Ljava/lang/Object;

    .line 220
    iget v0, p0, Lcom/example/musicplayer/MainActivityKt$MusicApp$2$1;->label:I

    if-nez v0, :cond_1f

    invoke-static {p1}, Lkotlin/ResultKt;->throwOnFailure(Ljava/lang/Object;)V

    .line 221
    iget p1, p0, Lcom/example/musicplayer/MainActivityKt$MusicApp$2$1;->$openPlayerRequest:I

    if-lez p1, :cond_1c

    iget-object p1, p0, Lcom/example/musicplayer/MainActivityKt$MusicApp$2$1;->$currentSong$delegate:Landroidx/compose/runtime/State;

    # invokes: Lcom/example/musicplayer/MainActivityKt;->MusicApp$lambda$2(Landroidx/compose/runtime/State;)Lcom/example/musicplayer/Song;
    invoke-static {p1}, Lcom/example/musicplayer/MainActivityKt;->access$MusicApp$lambda$2(Landroidx/compose/runtime/State;)Lcom/example/musicplayer/Song;

    move-result-object p1

    if-eqz p1, :cond_1c

    .line 222
    iget-object p1, p0, Lcom/example/musicplayer/MainActivityKt$MusicApp$2$1;->$isPlayerExpanded$delegate:Landroidx/compose/runtime/MutableState;

    const/4 v0, 0x1

    # invokes: Lcom/example/musicplayer/MainActivityKt;->MusicApp$lambda$59(Landroidx/compose/runtime/MutableState;Z)V
    invoke-static {p1, v0}, Lcom/example/musicplayer/MainActivityKt;->access$MusicApp$lambda$59(Landroidx/compose/runtime/MutableState;Z)V

    .line 224
    :cond_1c
    sget-object p1, Lkotlin/Unit;->INSTANCE:Lkotlin/Unit;

    return-object p1

    .line 220
    :cond_1f
    new-instance p1, Ljava/lang/IllegalStateException;

    const-string v0, "call to \'resume\' before \'invoke\' with coroutine"

    invoke-direct {p1, v0}, Ljava/lang/IllegalStateException;-><init>(Ljava/lang/String;)V

    throw p1
.end method
