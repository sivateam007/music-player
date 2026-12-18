.class final Lcom/example/musicplayer/MainActivityKt$MusicApp$3$1;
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
    c = "com.example.musicplayer.MainActivityKt$MusicApp$3$1"
    f = "MainActivity.kt"
    i = {}
    l = {}
    m = "invokeSuspend"
    n = {}
    s = {}
.end annotation


# instance fields
.field final synthetic $context:Landroid/content/Context;

.field final synthetic $notificationPermissionLauncher:Landroidx/activity/compose/ManagedActivityResultLauncher;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Landroidx/activity/compose/ManagedActivityResultLauncher<",
            "Ljava/lang/String;",
            "Ljava/lang/Boolean;",
            ">;"
        }
    .end annotation
.end field

.field final synthetic $permission:Ljava/lang/String;

.field final synthetic $permissionLauncher:Landroidx/activity/compose/ManagedActivityResultLauncher;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Landroidx/activity/compose/ManagedActivityResultLauncher<",
            "Ljava/lang/String;",
            "Ljava/lang/Boolean;",
            ">;"
        }
    .end annotation
.end field

.field final synthetic $songsLoadedOnce$delegate:Landroidx/compose/runtime/MutableState;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Landroidx/compose/runtime/MutableState<",
            "Ljava/lang/Boolean;",
            ">;"
        }
    .end annotation
.end field

.field final synthetic $viewModel:Lcom/example/musicplayer/MusicViewModel;

.field label:I


# direct methods
.method constructor <init>(Landroid/content/Context;Ljava/lang/String;Lcom/example/musicplayer/MusicViewModel;Landroidx/activity/compose/ManagedActivityResultLauncher;Landroidx/activity/compose/ManagedActivityResultLauncher;Landroidx/compose/runtime/MutableState;Lkotlin/coroutines/Continuation;)V
    .registers 8
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Landroid/content/Context;",
            "Ljava/lang/String;",
            "Lcom/example/musicplayer/MusicViewModel;",
            "Landroidx/activity/compose/ManagedActivityResultLauncher<",
            "Ljava/lang/String;",
            "Ljava/lang/Boolean;",
            ">;",
            "Landroidx/activity/compose/ManagedActivityResultLauncher<",
            "Ljava/lang/String;",
            "Ljava/lang/Boolean;",
            ">;",
            "Landroidx/compose/runtime/MutableState<",
            "Ljava/lang/Boolean;",
            ">;",
            "Lkotlin/coroutines/Continuation<",
            "-",
            "Lcom/example/musicplayer/MainActivityKt$MusicApp$3$1;",
            ">;)V"
        }
    .end annotation

    iput-object p1, p0, Lcom/example/musicplayer/MainActivityKt$MusicApp$3$1;->$context:Landroid/content/Context;

    iput-object p2, p0, Lcom/example/musicplayer/MainActivityKt$MusicApp$3$1;->$permission:Ljava/lang/String;

    iput-object p3, p0, Lcom/example/musicplayer/MainActivityKt$MusicApp$3$1;->$viewModel:Lcom/example/musicplayer/MusicViewModel;

    iput-object p4, p0, Lcom/example/musicplayer/MainActivityKt$MusicApp$3$1;->$permissionLauncher:Landroidx/activity/compose/ManagedActivityResultLauncher;

    iput-object p5, p0, Lcom/example/musicplayer/MainActivityKt$MusicApp$3$1;->$notificationPermissionLauncher:Landroidx/activity/compose/ManagedActivityResultLauncher;

    iput-object p6, p0, Lcom/example/musicplayer/MainActivityKt$MusicApp$3$1;->$songsLoadedOnce$delegate:Landroidx/compose/runtime/MutableState;

    const/4 p1, 0x2

    invoke-direct {p0, p1, p7}, Lkotlin/coroutines/jvm/internal/SuspendLambda;-><init>(ILkotlin/coroutines/Continuation;)V

    return-void
.end method


# virtual methods
.method public final create(Ljava/lang/Object;Lkotlin/coroutines/Continuation;)Lkotlin/coroutines/Continuation;
    .registers 11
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

    new-instance v0, Lcom/example/musicplayer/MainActivityKt$MusicApp$3$1;

    iget-object v1, p0, Lcom/example/musicplayer/MainActivityKt$MusicApp$3$1;->$context:Landroid/content/Context;

    iget-object v2, p0, Lcom/example/musicplayer/MainActivityKt$MusicApp$3$1;->$permission:Ljava/lang/String;

    iget-object v3, p0, Lcom/example/musicplayer/MainActivityKt$MusicApp$3$1;->$viewModel:Lcom/example/musicplayer/MusicViewModel;

    iget-object v4, p0, Lcom/example/musicplayer/MainActivityKt$MusicApp$3$1;->$permissionLauncher:Landroidx/activity/compose/ManagedActivityResultLauncher;

    iget-object v5, p0, Lcom/example/musicplayer/MainActivityKt$MusicApp$3$1;->$notificationPermissionLauncher:Landroidx/activity/compose/ManagedActivityResultLauncher;

    iget-object v6, p0, Lcom/example/musicplayer/MainActivityKt$MusicApp$3$1;->$songsLoadedOnce$delegate:Landroidx/compose/runtime/MutableState;

    move-object v7, p2

    invoke-direct/range {v0 .. v7}, Lcom/example/musicplayer/MainActivityKt$MusicApp$3$1;-><init>(Landroid/content/Context;Ljava/lang/String;Lcom/example/musicplayer/MusicViewModel;Landroidx/activity/compose/ManagedActivityResultLauncher;Landroidx/activity/compose/ManagedActivityResultLauncher;Landroidx/compose/runtime/MutableState;Lkotlin/coroutines/Continuation;)V

    check-cast v0, Lkotlin/coroutines/Continuation;

    return-object v0
.end method

.method public bridge synthetic invoke(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;
    .registers 3

    check-cast p1, Lkotlinx/coroutines/CoroutineScope;

    check-cast p2, Lkotlin/coroutines/Continuation;

    invoke-virtual {p0, p1, p2}, Lcom/example/musicplayer/MainActivityKt$MusicApp$3$1;->invoke(Lkotlinx/coroutines/CoroutineScope;Lkotlin/coroutines/Continuation;)Ljava/lang/Object;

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

    invoke-virtual {p0, p1, p2}, Lcom/example/musicplayer/MainActivityKt$MusicApp$3$1;->create(Ljava/lang/Object;Lkotlin/coroutines/Continuation;)Lkotlin/coroutines/Continuation;

    move-result-object p1

    check-cast p1, Lcom/example/musicplayer/MainActivityKt$MusicApp$3$1;

    sget-object p2, Lkotlin/Unit;->INSTANCE:Lkotlin/Unit;

    invoke-virtual {p1, p2}, Lcom/example/musicplayer/MainActivityKt$MusicApp$3$1;->invokeSuspend(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object p1

    return-object p1
.end method

.method public final invokeSuspend(Ljava/lang/Object;)Ljava/lang/Object;
    .registers 3

    invoke-static {}, Lkotlin/coroutines/intrinsics/IntrinsicsKt;->getCOROUTINE_SUSPENDED()Ljava/lang/Object;

    .line 228
    iget v0, p0, Lcom/example/musicplayer/MainActivityKt$MusicApp$3$1;->label:I

    if-nez v0, :cond_3f

    invoke-static {p1}, Lkotlin/ResultKt;->throwOnFailure(Ljava/lang/Object;)V

    .line 229
    iget-object p1, p0, Lcom/example/musicplayer/MainActivityKt$MusicApp$3$1;->$context:Landroid/content/Context;

    iget-object v0, p0, Lcom/example/musicplayer/MainActivityKt$MusicApp$3$1;->$permission:Ljava/lang/String;

    invoke-static {p1, v0}, Landroidx/core/content/ContextCompat;->checkSelfPermission(Landroid/content/Context;Ljava/lang/String;)I

    move-result p1

    if-nez p1, :cond_1a

    .line 230
    iget-object p1, p0, Lcom/example/musicplayer/MainActivityKt$MusicApp$3$1;->$viewModel:Lcom/example/musicplayer/MusicViewModel;

    invoke-virtual {p1}, Lcom/example/musicplayer/MusicViewModel;->loadSongs()V

    goto :goto_21

    .line 232
    :cond_1a
    iget-object p1, p0, Lcom/example/musicplayer/MainActivityKt$MusicApp$3$1;->$permissionLauncher:Landroidx/activity/compose/ManagedActivityResultLauncher;

    iget-object v0, p0, Lcom/example/musicplayer/MainActivityKt$MusicApp$3$1;->$permission:Ljava/lang/String;

    invoke-virtual {p1, v0}, Landroidx/activity/compose/ManagedActivityResultLauncher;->launch(Ljava/lang/Object;)V

    .line 234
    :goto_21
    iget-object p1, p0, Lcom/example/musicplayer/MainActivityKt$MusicApp$3$1;->$songsLoadedOnce$delegate:Landroidx/compose/runtime/MutableState;

    const/4 v0, 0x1

    # invokes: Lcom/example/musicplayer/MainActivityKt;->MusicApp$lambda$139(Landroidx/compose/runtime/MutableState;Z)V
    invoke-static {p1, v0}, Lcom/example/musicplayer/MainActivityKt;->access$MusicApp$lambda$139(Landroidx/compose/runtime/MutableState;Z)V

    .line 235
    sget p1, Landroid/os/Build$VERSION;->SDK_INT:I

    const/16 v0, 0x21

    if-lt p1, v0, :cond_3c

    .line 236
    iget-object p1, p0, Lcom/example/musicplayer/MainActivityKt$MusicApp$3$1;->$context:Landroid/content/Context;

    const-string v0, "android.permission.POST_NOTIFICATIONS"

    invoke-static {p1, v0}, Landroidx/core/content/ContextCompat;->checkSelfPermission(Landroid/content/Context;Ljava/lang/String;)I

    move-result p1

    if-eqz p1, :cond_3c

    .line 238
    iget-object p1, p0, Lcom/example/musicplayer/MainActivityKt$MusicApp$3$1;->$notificationPermissionLauncher:Landroidx/activity/compose/ManagedActivityResultLauncher;

    invoke-virtual {p1, v0}, Landroidx/activity/compose/ManagedActivityResultLauncher;->launch(Ljava/lang/Object;)V

    .line 240
    :cond_3c
    sget-object p1, Lkotlin/Unit;->INSTANCE:Lkotlin/Unit;

    return-object p1

    .line 228
    :cond_3f
    new-instance p1, Ljava/lang/IllegalStateException;

    const-string v0, "call to \'resume\' before \'invoke\' with coroutine"

    invoke-direct {p1, v0}, Ljava/lang/IllegalStateException;-><init>(Ljava/lang/String;)V

    throw p1
.end method
