.class final Lcom/example/musicplayer/MainActivityKt$TrimLivePanel$1$1$3$1$1;
.super Lkotlin/coroutines/jvm/internal/SuspendLambda;
.source "MainActivity.kt"

# interfaces
.implements Lkotlin/jvm/functions/Function2;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/example/musicplayer/MainActivityKt;->TrimLivePanel(Lcom/example/musicplayer/Song;JLjava/lang/Long;JLkotlin/jvm/functions/Function0;Lkotlin/jvm/functions/Function0;Landroidx/compose/runtime/Composer;I)V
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
    c = "com.example.musicplayer.MainActivityKt$TrimLivePanel$1$1$3$1$1"
    f = "MainActivity.kt"
    i = {}
    l = {
        0x3f8
    }
    m = "invokeSuspend"
    n = {}
    s = {}
.end annotation


# instance fields
.field final synthetic $context:Landroid/content/Context;

.field final synthetic $error$delegate:Landroidx/compose/runtime/MutableState;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Landroidx/compose/runtime/MutableState<",
            "Ljava/lang/String;",
            ">;"
        }
    .end annotation
.end field

.field final synthetic $isTrimming$delegate:Landroidx/compose/runtime/MutableState;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Landroidx/compose/runtime/MutableState<",
            "Ljava/lang/Boolean;",
            ">;"
        }
    .end annotation
.end field

.field final synthetic $progress$delegate:Landroidx/compose/runtime/MutableFloatState;

.field final synthetic $saveLauncher:Landroidx/activity/compose/ManagedActivityResultLauncher;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Landroidx/activity/compose/ManagedActivityResultLauncher<",
            "Ljava/lang/String;",
            "Landroid/net/Uri;",
            ">;"
        }
    .end annotation
.end field

.field final synthetic $song:Lcom/example/musicplayer/Song;

.field final synthetic $tempFilePath$delegate:Landroidx/compose/runtime/MutableState;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Landroidx/compose/runtime/MutableState<",
            "Ljava/lang/String;",
            ">;"
        }
    .end annotation
.end field

.field final synthetic $trimEnd:Ljava/lang/Long;

.field final synthetic $trimStart:J

.field label:I


# direct methods
.method constructor <init>(Landroid/content/Context;Lcom/example/musicplayer/Song;JLjava/lang/Long;Landroidx/activity/compose/ManagedActivityResultLauncher;Landroidx/compose/runtime/MutableFloatState;Landroidx/compose/runtime/MutableState;Landroidx/compose/runtime/MutableState;Landroidx/compose/runtime/MutableState;Lkotlin/coroutines/Continuation;)V
    .registers 12
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Landroid/content/Context;",
            "Lcom/example/musicplayer/Song;",
            "J",
            "Ljava/lang/Long;",
            "Landroidx/activity/compose/ManagedActivityResultLauncher<",
            "Ljava/lang/String;",
            "Landroid/net/Uri;",
            ">;",
            "Landroidx/compose/runtime/MutableFloatState;",
            "Landroidx/compose/runtime/MutableState<",
            "Ljava/lang/String;",
            ">;",
            "Landroidx/compose/runtime/MutableState<",
            "Ljava/lang/String;",
            ">;",
            "Landroidx/compose/runtime/MutableState<",
            "Ljava/lang/Boolean;",
            ">;",
            "Lkotlin/coroutines/Continuation<",
            "-",
            "Lcom/example/musicplayer/MainActivityKt$TrimLivePanel$1$1$3$1$1;",
            ">;)V"
        }
    .end annotation

    iput-object p1, p0, Lcom/example/musicplayer/MainActivityKt$TrimLivePanel$1$1$3$1$1;->$context:Landroid/content/Context;

    iput-object p2, p0, Lcom/example/musicplayer/MainActivityKt$TrimLivePanel$1$1$3$1$1;->$song:Lcom/example/musicplayer/Song;

    iput-wide p3, p0, Lcom/example/musicplayer/MainActivityKt$TrimLivePanel$1$1$3$1$1;->$trimStart:J

    iput-object p5, p0, Lcom/example/musicplayer/MainActivityKt$TrimLivePanel$1$1$3$1$1;->$trimEnd:Ljava/lang/Long;

    iput-object p6, p0, Lcom/example/musicplayer/MainActivityKt$TrimLivePanel$1$1$3$1$1;->$saveLauncher:Landroidx/activity/compose/ManagedActivityResultLauncher;

    iput-object p7, p0, Lcom/example/musicplayer/MainActivityKt$TrimLivePanel$1$1$3$1$1;->$progress$delegate:Landroidx/compose/runtime/MutableFloatState;

    iput-object p8, p0, Lcom/example/musicplayer/MainActivityKt$TrimLivePanel$1$1$3$1$1;->$tempFilePath$delegate:Landroidx/compose/runtime/MutableState;

    iput-object p9, p0, Lcom/example/musicplayer/MainActivityKt$TrimLivePanel$1$1$3$1$1;->$error$delegate:Landroidx/compose/runtime/MutableState;

    iput-object p10, p0, Lcom/example/musicplayer/MainActivityKt$TrimLivePanel$1$1$3$1$1;->$isTrimming$delegate:Landroidx/compose/runtime/MutableState;

    const/4 p1, 0x2

    invoke-direct {p0, p1, p11}, Lkotlin/coroutines/jvm/internal/SuspendLambda;-><init>(ILkotlin/coroutines/Continuation;)V

    return-void
.end method

.method static final invokeSuspend$lambda$0(Landroidx/compose/runtime/MutableFloatState;F)Lkotlin/Unit;
    .registers 2

    .line 1016
    # invokes: Lcom/example/musicplayer/MainActivityKt;->TrimLivePanel$lambda$574(Landroidx/compose/runtime/MutableFloatState;F)V
    invoke-static {p0, p1}, Lcom/example/musicplayer/MainActivityKt;->access$TrimLivePanel$lambda$574(Landroidx/compose/runtime/MutableFloatState;F)V

    sget-object p0, Lkotlin/Unit;->INSTANCE:Lkotlin/Unit;

    return-object p0
.end method


# virtual methods
.method public final create(Ljava/lang/Object;Lkotlin/coroutines/Continuation;)Lkotlin/coroutines/Continuation;
    .registers 15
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

    new-instance v0, Lcom/example/musicplayer/MainActivityKt$TrimLivePanel$1$1$3$1$1;

    iget-object v1, p0, Lcom/example/musicplayer/MainActivityKt$TrimLivePanel$1$1$3$1$1;->$context:Landroid/content/Context;

    iget-object v2, p0, Lcom/example/musicplayer/MainActivityKt$TrimLivePanel$1$1$3$1$1;->$song:Lcom/example/musicplayer/Song;

    iget-wide v3, p0, Lcom/example/musicplayer/MainActivityKt$TrimLivePanel$1$1$3$1$1;->$trimStart:J

    iget-object v5, p0, Lcom/example/musicplayer/MainActivityKt$TrimLivePanel$1$1$3$1$1;->$trimEnd:Ljava/lang/Long;

    iget-object v6, p0, Lcom/example/musicplayer/MainActivityKt$TrimLivePanel$1$1$3$1$1;->$saveLauncher:Landroidx/activity/compose/ManagedActivityResultLauncher;

    iget-object v7, p0, Lcom/example/musicplayer/MainActivityKt$TrimLivePanel$1$1$3$1$1;->$progress$delegate:Landroidx/compose/runtime/MutableFloatState;

    iget-object v8, p0, Lcom/example/musicplayer/MainActivityKt$TrimLivePanel$1$1$3$1$1;->$tempFilePath$delegate:Landroidx/compose/runtime/MutableState;

    iget-object v9, p0, Lcom/example/musicplayer/MainActivityKt$TrimLivePanel$1$1$3$1$1;->$error$delegate:Landroidx/compose/runtime/MutableState;

    iget-object v10, p0, Lcom/example/musicplayer/MainActivityKt$TrimLivePanel$1$1$3$1$1;->$isTrimming$delegate:Landroidx/compose/runtime/MutableState;

    move-object v11, p2

    invoke-direct/range {v0 .. v11}, Lcom/example/musicplayer/MainActivityKt$TrimLivePanel$1$1$3$1$1;-><init>(Landroid/content/Context;Lcom/example/musicplayer/Song;JLjava/lang/Long;Landroidx/activity/compose/ManagedActivityResultLauncher;Landroidx/compose/runtime/MutableFloatState;Landroidx/compose/runtime/MutableState;Landroidx/compose/runtime/MutableState;Landroidx/compose/runtime/MutableState;Lkotlin/coroutines/Continuation;)V

    check-cast v0, Lkotlin/coroutines/Continuation;

    return-object v0
.end method

.method public bridge synthetic invoke(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;
    .registers 3

    check-cast p1, Lkotlinx/coroutines/CoroutineScope;

    check-cast p2, Lkotlin/coroutines/Continuation;

    invoke-virtual {p0, p1, p2}, Lcom/example/musicplayer/MainActivityKt$TrimLivePanel$1$1$3$1$1;->invoke(Lkotlinx/coroutines/CoroutineScope;Lkotlin/coroutines/Continuation;)Ljava/lang/Object;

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

    invoke-virtual {p0, p1, p2}, Lcom/example/musicplayer/MainActivityKt$TrimLivePanel$1$1$3$1$1;->create(Ljava/lang/Object;Lkotlin/coroutines/Continuation;)Lkotlin/coroutines/Continuation;

    move-result-object p1

    check-cast p1, Lcom/example/musicplayer/MainActivityKt$TrimLivePanel$1$1$3$1$1;

    sget-object p2, Lkotlin/Unit;->INSTANCE:Lkotlin/Unit;

    invoke-virtual {p1, p2}, Lcom/example/musicplayer/MainActivityKt$TrimLivePanel$1$1$3$1$1;->invokeSuspend(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object p1

    return-object p1
.end method

.method public final invokeSuspend(Ljava/lang/Object;)Ljava/lang/Object;
    .registers 15

    invoke-static {}, Lkotlin/coroutines/intrinsics/IntrinsicsKt;->getCOROUTINE_SUSPENDED()Ljava/lang/Object;

    move-result-object v0

    .line 1014
    iget v1, p0, Lcom/example/musicplayer/MainActivityKt$TrimLivePanel$1$1$3$1$1;->label:I

    const/4 v2, 0x1

    const/4 v3, 0x0

    if-eqz v1, :cond_1f

    if-ne v1, v2, :cond_17

    :try_start_c
    invoke-static {p1}, Lkotlin/ResultKt;->throwOnFailure(Ljava/lang/Object;)V
    :try_end_f
    .catch Ljava/lang/Exception; {:try_start_c .. :try_end_f} :catch_14
    .catchall {:try_start_c .. :try_end_f} :catchall_10

    goto :goto_43

    :catchall_10
    move-exception v0

    move-object p1, v0

    goto/16 :goto_8c

    :catch_14
    move-exception v0

    move-object p1, v0

    goto :goto_77

    :cond_17
    new-instance p1, Ljava/lang/IllegalStateException;

    const-string v0, "call to \'resume\' before \'invoke\' with coroutine"

    invoke-direct {p1, v0}, Ljava/lang/IllegalStateException;-><init>(Ljava/lang/String;)V

    throw p1

    :cond_1f
    invoke-static {p1}, Lkotlin/ResultKt;->throwOnFailure(Ljava/lang/Object;)V

    .line 1016
    :try_start_22
    sget-object v4, Lcom/example/musicplayer/TrimExporter;->INSTANCE:Lcom/example/musicplayer/TrimExporter;

    iget-object v5, p0, Lcom/example/musicplayer/MainActivityKt$TrimLivePanel$1$1$3$1$1;->$context:Landroid/content/Context;

    iget-object v6, p0, Lcom/example/musicplayer/MainActivityKt$TrimLivePanel$1$1$3$1$1;->$song:Lcom/example/musicplayer/Song;

    iget-wide v7, p0, Lcom/example/musicplayer/MainActivityKt$TrimLivePanel$1$1$3$1$1;->$trimStart:J

    iget-object p1, p0, Lcom/example/musicplayer/MainActivityKt$TrimLivePanel$1$1$3$1$1;->$trimEnd:Ljava/lang/Long;

    invoke-virtual {p1}, Ljava/lang/Long;->longValue()J

    move-result-wide v9

    iget-object p1, p0, Lcom/example/musicplayer/MainActivityKt$TrimLivePanel$1$1$3$1$1;->$progress$delegate:Landroidx/compose/runtime/MutableFloatState;

    new-instance v11, Lcom/example/musicplayer/MainActivityKt$TrimLivePanel$1$1$3$1$1$$ExternalSyntheticLambda0;

    invoke-direct {v11, p1}, Lcom/example/musicplayer/MainActivityKt$TrimLivePanel$1$1$3$1$1$$ExternalSyntheticLambda0;-><init>(Landroidx/compose/runtime/MutableFloatState;)V

    move-object v12, p0

    check-cast v12, Lkotlin/coroutines/Continuation;

    iput v2, p0, Lcom/example/musicplayer/MainActivityKt$TrimLivePanel$1$1$3$1$1;->label:I

    invoke-virtual/range {v4 .. v12}, Lcom/example/musicplayer/TrimExporter;->export(Landroid/content/Context;Lcom/example/musicplayer/Song;JJLkotlin/jvm/functions/Function1;Lkotlin/coroutines/Continuation;)Ljava/lang/Object;

    move-result-object p1

    if-ne p1, v0, :cond_43

    return-object v0

    .line 1014
    :cond_43
    :goto_43
    check-cast p1, Ljava/io/File;

    .line 1017
    iget-object v0, p0, Lcom/example/musicplayer/MainActivityKt$TrimLivePanel$1$1$3$1$1;->$tempFilePath$delegate:Landroidx/compose/runtime/MutableState;

    invoke-virtual {p1}, Ljava/io/File;->getAbsolutePath()Ljava/lang/String;

    move-result-object p1

    # invokes: Lcom/example/musicplayer/MainActivityKt;->TrimLivePanel$lambda$580(Landroidx/compose/runtime/MutableState;Ljava/lang/String;)V
    invoke-static {v0, p1}, Lcom/example/musicplayer/MainActivityKt;->access$TrimLivePanel$lambda$580(Landroidx/compose/runtime/MutableState;Ljava/lang/String;)V

    .line 1018
    iget-object p1, p0, Lcom/example/musicplayer/MainActivityKt$TrimLivePanel$1$1$3$1$1;->$saveLauncher:Landroidx/activity/compose/ManagedActivityResultLauncher;

    iget-object v0, p0, Lcom/example/musicplayer/MainActivityKt$TrimLivePanel$1$1$3$1$1;->$song:Lcom/example/musicplayer/Song;

    invoke-virtual {v0}, Lcom/example/musicplayer/Song;->getTitle()Ljava/lang/String;

    move-result-object v0

    sget-object v1, Lcom/example/musicplayer/TrimExporter;->INSTANCE:Lcom/example/musicplayer/TrimExporter;

    invoke-virtual {v1}, Lcom/example/musicplayer/TrimExporter;->getOutputExt()Ljava/lang/String;

    move-result-object v1

    new-instance v2, Ljava/lang/StringBuilder;

    invoke-direct {v2}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v2, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    const-string v2, " (trimmed)."

    invoke-virtual {v0, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-virtual {p1, v0}, Landroidx/activity/compose/ManagedActivityResultLauncher;->launch(Ljava/lang/Object;)V
    :try_end_76
    .catch Ljava/lang/Exception; {:try_start_22 .. :try_end_76} :catch_14
    .catchall {:try_start_22 .. :try_end_76} :catchall_10

    goto :goto_84

    .line 1020
    :goto_77
    :try_start_77
    iget-object v0, p0, Lcom/example/musicplayer/MainActivityKt$TrimLivePanel$1$1$3$1$1;->$error$delegate:Landroidx/compose/runtime/MutableState;

    invoke-virtual {p1}, Ljava/lang/Exception;->getMessage()Ljava/lang/String;

    move-result-object p1

    if-nez p1, :cond_81

    const-string p1, "Trimming failed."

    :cond_81
    # invokes: Lcom/example/musicplayer/MainActivityKt;->TrimLivePanel$lambda$577(Landroidx/compose/runtime/MutableState;Ljava/lang/String;)V
    invoke-static {v0, p1}, Lcom/example/musicplayer/MainActivityKt;->access$TrimLivePanel$lambda$577(Landroidx/compose/runtime/MutableState;Ljava/lang/String;)V
    :try_end_84
    .catchall {:try_start_77 .. :try_end_84} :catchall_10

    .line 1022
    :goto_84
    iget-object p1, p0, Lcom/example/musicplayer/MainActivityKt$TrimLivePanel$1$1$3$1$1;->$isTrimming$delegate:Landroidx/compose/runtime/MutableState;

    # invokes: Lcom/example/musicplayer/MainActivityKt;->TrimLivePanel$lambda$571(Landroidx/compose/runtime/MutableState;Z)V
    invoke-static {p1, v3}, Lcom/example/musicplayer/MainActivityKt;->access$TrimLivePanel$lambda$571(Landroidx/compose/runtime/MutableState;Z)V

    .line 1024
    sget-object p1, Lkotlin/Unit;->INSTANCE:Lkotlin/Unit;

    return-object p1

    .line 1022
    :goto_8c
    iget-object v0, p0, Lcom/example/musicplayer/MainActivityKt$TrimLivePanel$1$1$3$1$1;->$isTrimming$delegate:Landroidx/compose/runtime/MutableState;

    # invokes: Lcom/example/musicplayer/MainActivityKt;->TrimLivePanel$lambda$571(Landroidx/compose/runtime/MutableState;Z)V
    invoke-static {v0, v3}, Lcom/example/musicplayer/MainActivityKt;->access$TrimLivePanel$lambda$571(Landroidx/compose/runtime/MutableState;Z)V

    throw p1
.end method
