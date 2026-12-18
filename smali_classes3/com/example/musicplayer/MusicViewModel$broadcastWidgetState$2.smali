.class final Lcom/example/musicplayer/MusicViewModel$broadcastWidgetState$2;
.super Lkotlin/coroutines/jvm/internal/SuspendLambda;
.source "MusicViewModel.kt"

# interfaces
.implements Lkotlin/jvm/functions/Function2;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/example/musicplayer/MusicViewModel;->broadcastWidgetState()V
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
    c = "com.example.musicplayer.MusicViewModel$broadcastWidgetState$2"
    f = "MusicViewModel.kt"
    i = {
        0x0,
        0x0,
        0x0,
        0x1,
        0x1,
        0x1,
        0x2,
        0x2,
        0x2
    }
    l = {
        0x221,
        0x222,
        0x223
    }
    m = "invokeSuspend"
    n = {
        "$this$launch",
        "$this$invokeSuspend_u24lambda_u240",
        "$i$a$-runCatching-MusicViewModel$broadcastWidgetState$2$1",
        "$this$launch",
        "$this$invokeSuspend_u24lambda_u240",
        "$i$a$-runCatching-MusicViewModel$broadcastWidgetState$2$1",
        "$this$launch",
        "$this$invokeSuspend_u24lambda_u240",
        "$i$a$-runCatching-MusicViewModel$broadcastWidgetState$2$1"
    }
    s = {
        "L$0",
        "L$2",
        "I$0",
        "L$0",
        "L$2",
        "I$0",
        "L$0",
        "L$1",
        "I$0"
    }
.end annotation


# instance fields
.field I$0:I

.field private synthetic L$0:Ljava/lang/Object;

.field L$1:Ljava/lang/Object;

.field L$2:Ljava/lang/Object;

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
            "Lcom/example/musicplayer/MusicViewModel$broadcastWidgetState$2;",
            ">;)V"
        }
    .end annotation

    iput-object p1, p0, Lcom/example/musicplayer/MusicViewModel$broadcastWidgetState$2;->this$0:Lcom/example/musicplayer/MusicViewModel;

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

    new-instance v0, Lcom/example/musicplayer/MusicViewModel$broadcastWidgetState$2;

    iget-object v1, p0, Lcom/example/musicplayer/MusicViewModel$broadcastWidgetState$2;->this$0:Lcom/example/musicplayer/MusicViewModel;

    invoke-direct {v0, v1, p2}, Lcom/example/musicplayer/MusicViewModel$broadcastWidgetState$2;-><init>(Lcom/example/musicplayer/MusicViewModel;Lkotlin/coroutines/Continuation;)V

    iput-object p1, v0, Lcom/example/musicplayer/MusicViewModel$broadcastWidgetState$2;->L$0:Ljava/lang/Object;

    check-cast v0, Lkotlin/coroutines/Continuation;

    return-object v0
.end method

.method public bridge synthetic invoke(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;
    .registers 3

    check-cast p1, Lkotlinx/coroutines/CoroutineScope;

    check-cast p2, Lkotlin/coroutines/Continuation;

    invoke-virtual {p0, p1, p2}, Lcom/example/musicplayer/MusicViewModel$broadcastWidgetState$2;->invoke(Lkotlinx/coroutines/CoroutineScope;Lkotlin/coroutines/Continuation;)Ljava/lang/Object;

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

    invoke-virtual {p0, p1, p2}, Lcom/example/musicplayer/MusicViewModel$broadcastWidgetState$2;->create(Ljava/lang/Object;Lkotlin/coroutines/Continuation;)Lkotlin/coroutines/Continuation;

    move-result-object p1

    check-cast p1, Lcom/example/musicplayer/MusicViewModel$broadcastWidgetState$2;

    sget-object p2, Lkotlin/Unit;->INSTANCE:Lkotlin/Unit;

    invoke-virtual {p1, p2}, Lcom/example/musicplayer/MusicViewModel$broadcastWidgetState$2;->invokeSuspend(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object p1

    return-object p1
.end method

.method public final invokeSuspend(Ljava/lang/Object;)Ljava/lang/Object;
    .registers 11

    iget-object v0, p0, Lcom/example/musicplayer/MusicViewModel$broadcastWidgetState$2;->L$0:Ljava/lang/Object;

    check-cast v0, Lkotlinx/coroutines/CoroutineScope;

    invoke-static {}, Lkotlin/coroutines/intrinsics/IntrinsicsKt;->getCOROUTINE_SUSPENDED()Ljava/lang/Object;

    move-result-object v1

    .line 543
    iget v2, p0, Lcom/example/musicplayer/MusicViewModel$broadcastWidgetState$2;->label:I

    const/4 v3, 0x3

    const/4 v4, 0x2

    const/4 v5, 0x1

    if-eqz v2, :cond_43

    if-eq v2, v5, :cond_34

    if-eq v2, v4, :cond_26

    if-ne v2, v3, :cond_1e

    iget-object v0, p0, Lcom/example/musicplayer/MusicViewModel$broadcastWidgetState$2;->L$1:Ljava/lang/Object;

    check-cast v0, Lkotlinx/coroutines/CoroutineScope;

    :try_start_19
    invoke-static {p1}, Lkotlin/ResultKt;->throwOnFailure(Ljava/lang/Object;)V
    :try_end_1c
    .catchall {:try_start_19 .. :try_end_1c} :catchall_c8

    goto/16 :goto_c2

    :cond_1e
    new-instance p1, Ljava/lang/IllegalStateException;

    const-string v0, "call to \'resume\' before \'invoke\' with coroutine"

    invoke-direct {p1, v0}, Ljava/lang/IllegalStateException;-><init>(Ljava/lang/String;)V

    throw p1

    :cond_26
    iget v2, p0, Lcom/example/musicplayer/MusicViewModel$broadcastWidgetState$2;->I$0:I

    iget-object v4, p0, Lcom/example/musicplayer/MusicViewModel$broadcastWidgetState$2;->L$2:Ljava/lang/Object;

    check-cast v4, Lkotlinx/coroutines/CoroutineScope;

    iget-object v5, p0, Lcom/example/musicplayer/MusicViewModel$broadcastWidgetState$2;->L$1:Ljava/lang/Object;

    check-cast v5, Lcom/example/musicplayer/MusicViewModel;

    :try_start_30
    invoke-static {p1}, Lkotlin/ResultKt;->throwOnFailure(Ljava/lang/Object;)V
    :try_end_33
    .catchall {:try_start_30 .. :try_end_33} :catchall_c8

    goto :goto_9b

    :cond_34
    iget v2, p0, Lcom/example/musicplayer/MusicViewModel$broadcastWidgetState$2;->I$0:I

    iget-object v5, p0, Lcom/example/musicplayer/MusicViewModel$broadcastWidgetState$2;->L$2:Ljava/lang/Object;

    check-cast v5, Lkotlinx/coroutines/CoroutineScope;

    iget-object v6, p0, Lcom/example/musicplayer/MusicViewModel$broadcastWidgetState$2;->L$1:Ljava/lang/Object;

    check-cast v6, Lcom/example/musicplayer/MusicViewModel;

    :try_start_3e
    invoke-static {p1}, Lkotlin/ResultKt;->throwOnFailure(Ljava/lang/Object;)V
    :try_end_41
    .catchall {:try_start_3e .. :try_end_41} :catchall_c8

    move-object p1, v6

    goto :goto_73

    :cond_43
    invoke-static {p1}, Lkotlin/ResultKt;->throwOnFailure(Ljava/lang/Object;)V

    .line 544
    iget-object p1, p0, Lcom/example/musicplayer/MusicViewModel$broadcastWidgetState$2;->this$0:Lcom/example/musicplayer/MusicViewModel;

    :try_start_48
    sget-object v2, Lkotlin/Result;->Companion:Lkotlin/Result$Companion;

    .line 545
    new-instance v2, Lcom/example/musicplayer/MusicWidgetCompact;

    invoke-direct {v2}, Lcom/example/musicplayer/MusicWidgetCompact;-><init>()V

    check-cast v2, Landroidx/glance/appwidget/GlanceAppWidget;

    invoke-virtual {p1}, Lcom/example/musicplayer/MusicViewModel;->getApplication()Landroid/app/Application;

    move-result-object v6

    check-cast v6, Landroid/content/Context;

    invoke-static {v0}, Lkotlin/coroutines/jvm/internal/SpillingKt;->nullOutSpilledVariable(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v7

    iput-object v7, p0, Lcom/example/musicplayer/MusicViewModel$broadcastWidgetState$2;->L$0:Ljava/lang/Object;

    iput-object p1, p0, Lcom/example/musicplayer/MusicViewModel$broadcastWidgetState$2;->L$1:Ljava/lang/Object;

    invoke-static {v0}, Lkotlin/coroutines/jvm/internal/SpillingKt;->nullOutSpilledVariable(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v7

    iput-object v7, p0, Lcom/example/musicplayer/MusicViewModel$broadcastWidgetState$2;->L$2:Ljava/lang/Object;

    const/4 v7, 0x0

    iput v7, p0, Lcom/example/musicplayer/MusicViewModel$broadcastWidgetState$2;->I$0:I

    iput v5, p0, Lcom/example/musicplayer/MusicViewModel$broadcastWidgetState$2;->label:I

    invoke-static {v2, v6, p0}, Landroidx/glance/appwidget/GlanceAppWidgetKt;->updateAll(Landroidx/glance/appwidget/GlanceAppWidget;Landroid/content/Context;Lkotlin/coroutines/Continuation;)Ljava/lang/Object;

    move-result-object v2

    if-ne v2, v1, :cond_71

    goto :goto_c1

    :cond_71
    move-object v5, v0

    move v2, v7

    .line 546
    :goto_73
    new-instance v6, Lcom/example/musicplayer/MusicWidgetMedium;

    invoke-direct {v6}, Lcom/example/musicplayer/MusicWidgetMedium;-><init>()V

    check-cast v6, Landroidx/glance/appwidget/GlanceAppWidget;

    invoke-virtual {p1}, Lcom/example/musicplayer/MusicViewModel;->getApplication()Landroid/app/Application;

    move-result-object v7

    check-cast v7, Landroid/content/Context;

    invoke-static {v0}, Lkotlin/coroutines/jvm/internal/SpillingKt;->nullOutSpilledVariable(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v8

    iput-object v8, p0, Lcom/example/musicplayer/MusicViewModel$broadcastWidgetState$2;->L$0:Ljava/lang/Object;

    iput-object p1, p0, Lcom/example/musicplayer/MusicViewModel$broadcastWidgetState$2;->L$1:Ljava/lang/Object;

    invoke-static {v5}, Lkotlin/coroutines/jvm/internal/SpillingKt;->nullOutSpilledVariable(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v8

    iput-object v8, p0, Lcom/example/musicplayer/MusicViewModel$broadcastWidgetState$2;->L$2:Ljava/lang/Object;

    iput v2, p0, Lcom/example/musicplayer/MusicViewModel$broadcastWidgetState$2;->I$0:I

    iput v4, p0, Lcom/example/musicplayer/MusicViewModel$broadcastWidgetState$2;->label:I

    invoke-static {v6, v7, p0}, Landroidx/glance/appwidget/GlanceAppWidgetKt;->updateAll(Landroidx/glance/appwidget/GlanceAppWidget;Landroid/content/Context;Lkotlin/coroutines/Continuation;)Ljava/lang/Object;

    move-result-object v4

    if-ne v4, v1, :cond_99

    goto :goto_c1

    :cond_99
    move-object v4, v5

    move-object v5, p1

    .line 547
    :goto_9b
    new-instance p1, Lcom/example/musicplayer/MusicWidgetLarge;

    invoke-direct {p1}, Lcom/example/musicplayer/MusicWidgetLarge;-><init>()V

    check-cast p1, Landroidx/glance/appwidget/GlanceAppWidget;

    invoke-virtual {v5}, Lcom/example/musicplayer/MusicViewModel;->getApplication()Landroid/app/Application;

    move-result-object v5

    check-cast v5, Landroid/content/Context;

    invoke-static {v0}, Lkotlin/coroutines/jvm/internal/SpillingKt;->nullOutSpilledVariable(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v0

    iput-object v0, p0, Lcom/example/musicplayer/MusicViewModel$broadcastWidgetState$2;->L$0:Ljava/lang/Object;

    invoke-static {v4}, Lkotlin/coroutines/jvm/internal/SpillingKt;->nullOutSpilledVariable(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v0

    iput-object v0, p0, Lcom/example/musicplayer/MusicViewModel$broadcastWidgetState$2;->L$1:Ljava/lang/Object;

    const/4 v0, 0x0

    iput-object v0, p0, Lcom/example/musicplayer/MusicViewModel$broadcastWidgetState$2;->L$2:Ljava/lang/Object;

    iput v2, p0, Lcom/example/musicplayer/MusicViewModel$broadcastWidgetState$2;->I$0:I

    iput v3, p0, Lcom/example/musicplayer/MusicViewModel$broadcastWidgetState$2;->label:I

    invoke-static {p1, v5, p0}, Landroidx/glance/appwidget/GlanceAppWidgetKt;->updateAll(Landroidx/glance/appwidget/GlanceAppWidget;Landroid/content/Context;Lkotlin/coroutines/Continuation;)Ljava/lang/Object;

    move-result-object p1

    if-ne p1, v1, :cond_c2

    :goto_c1
    return-object v1

    .line 548
    :cond_c2
    :goto_c2
    sget-object p1, Lkotlin/Unit;->INSTANCE:Lkotlin/Unit;

    .line 544
    invoke-static {p1}, Lkotlin/Result;->constructor-impl(Ljava/lang/Object;)Ljava/lang/Object;
    :try_end_c7
    .catchall {:try_start_48 .. :try_end_c7} :catchall_c8

    goto :goto_d2

    :catchall_c8
    move-exception p1

    sget-object v0, Lkotlin/Result;->Companion:Lkotlin/Result$Companion;

    invoke-static {p1}, Lkotlin/ResultKt;->createFailure(Ljava/lang/Throwable;)Ljava/lang/Object;

    move-result-object p1

    invoke-static {p1}, Lkotlin/Result;->constructor-impl(Ljava/lang/Object;)Ljava/lang/Object;

    .line 549
    :goto_d2
    sget-object p1, Lkotlin/Unit;->INSTANCE:Lkotlin/Unit;

    return-object p1
.end method
