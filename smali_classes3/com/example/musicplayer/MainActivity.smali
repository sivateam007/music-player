.class public final Lcom/example/musicplayer/MainActivity;
.super Landroidx/activity/ComponentActivity;
.source "MainActivity.kt"


# annotations
.annotation system Ldalvik/annotation/SourceDebugExtension;
    value = "SMAP\nMainActivity.kt\nKotlin\n*S Kotlin\n*F\n+ 1 MainActivity.kt\ncom/example/musicplayer/MainActivity\n+ 2 ActivityViewModelLazy.kt\nandroidx/activity/ActivityViewModelLazyKt\n+ 3 SnapshotState.kt\nandroidx/compose/runtime/SnapshotStateKt__SnapshotStateKt\n*L\n1#1,1628:1\n70#2,11:1629\n85#3:1640\n*S KotlinDebug\n*F\n+ 1 MainActivity.kt\ncom/example/musicplayer/MainActivity\n*L\n72#1:1629,11\n82#1:1640\n*E\n"
.end annotation

.annotation runtime Lkotlin/Metadata;
    d1 = {
        "\u00004\n\u0002\u0018\u0002\n\u0002\u0018\u0002\n\u0002\u0008\u0003\n\u0002\u0018\u0002\n\u0002\u0008\u0005\n\u0002\u0018\u0002\n\u0000\n\u0002\u0010\u0002\n\u0000\n\u0002\u0018\u0002\n\u0002\u0008\u0002\n\u0002\u0018\u0002\n\u0002\u0008\u0002\n\u0002\u0018\u0002\u0008\u0007\u0018\u00002\u00020\u0001B\u0007\u00a2\u0006\u0004\u0008\u0002\u0010\u0003J\u0012\u0010\u000c\u001a\u00020\r2\u0008\u0010\u000e\u001a\u0004\u0018\u00010\u000fH\u0014J\u0010\u0010\u0010\u001a\u00020\r2\u0006\u0010\u0011\u001a\u00020\u0012H\u0014R\u001b\u0010\u0004\u001a\u00020\u00058BX\u0082\u0084\u0002\u00a2\u0006\u000c\n\u0004\u0008\u0008\u0010\t\u001a\u0004\u0008\u0006\u0010\u0007R\u000e\u0010\n\u001a\u00020\u000bX\u0082\u0004\u00a2\u0006\u0002\n\u0000\u00a8\u0006\u0013\u00b2\u0006\n\u0010\u0014\u001a\u00020\u0015X\u008a\u0084\u0002"
    }
    d2 = {
        "Lcom/example/musicplayer/MainActivity;",
        "Landroidx/activity/ComponentActivity;",
        "<init>",
        "()V",
        "viewModel",
        "Lcom/example/musicplayer/MusicViewModel;",
        "getViewModel",
        "()Lcom/example/musicplayer/MusicViewModel;",
        "viewModel$delegate",
        "Lkotlin/Lazy;",
        "openPlayerRequest",
        "Landroidx/compose/runtime/MutableIntState;",
        "onCreate",
        "",
        "savedInstanceState",
        "Landroid/os/Bundle;",
        "onNewIntent",
        "intent",
        "Landroid/content/Intent;",
        "app",
        "themeMode",
        "Lcom/example/musicplayer/ui/theme/ThemeMode;"
    }
    k = 0x1
    mv = {
        0x2,
        0x2,
        0x0
    }
    xi = 0x30
.end annotation


# static fields
.field public static final $stable:I = 0x8


# instance fields
.field private final openPlayerRequest:Landroidx/compose/runtime/MutableIntState;

.field private final viewModel$delegate:Lkotlin/Lazy;


# direct methods
.method static constructor <clinit>()V
    .registers 0

    return-void
.end method

.method public constructor <init>()V
    .registers 8

    .line 71
    invoke-direct {p0}, Landroidx/activity/ComponentActivity;-><init>()V

    .line 72
    move-object v0, p0

    check-cast v0, Landroidx/activity/ComponentActivity;

    .line 1633
    new-instance v1, Lcom/example/musicplayer/MainActivity$special$$inlined$viewModels$default$1;

    invoke-direct {v1, v0}, Lcom/example/musicplayer/MainActivity$special$$inlined$viewModels$default$1;-><init>(Landroidx/activity/ComponentActivity;)V

    check-cast v1, Lkotlin/jvm/functions/Function0;

    .line 1635
    new-instance v2, Landroidx/lifecycle/ViewModelLazy;

    const-class v3, Lcom/example/musicplayer/MusicViewModel;

    invoke-static {v3}, Lkotlin/jvm/internal/Reflection;->getOrCreateKotlinClass(Ljava/lang/Class;)Lkotlin/reflect/KClass;

    move-result-object v3

    .line 1637
    new-instance v4, Lcom/example/musicplayer/MainActivity$special$$inlined$viewModels$default$2;

    invoke-direct {v4, v0}, Lcom/example/musicplayer/MainActivity$special$$inlined$viewModels$default$2;-><init>(Landroidx/activity/ComponentActivity;)V

    check-cast v4, Lkotlin/jvm/functions/Function0;

    .line 1639
    new-instance v5, Lcom/example/musicplayer/MainActivity$special$$inlined$viewModels$default$3;

    const/4 v6, 0x0

    invoke-direct {v5, v6, v0}, Lcom/example/musicplayer/MainActivity$special$$inlined$viewModels$default$3;-><init>(Lkotlin/jvm/functions/Function0;Landroidx/activity/ComponentActivity;)V

    check-cast v5, Lkotlin/jvm/functions/Function0;

    .line 1635
    invoke-direct {v2, v3, v4, v1, v5}, Landroidx/lifecycle/ViewModelLazy;-><init>(Lkotlin/reflect/KClass;Lkotlin/jvm/functions/Function0;Lkotlin/jvm/functions/Function0;Lkotlin/jvm/functions/Function0;)V

    check-cast v2, Lkotlin/Lazy;

    .line 72
    iput-object v2, p0, Lcom/example/musicplayer/MainActivity;->viewModel$delegate:Lkotlin/Lazy;

    const/4 v0, 0x0

    .line 73
    invoke-static {v0}, Landroidx/compose/runtime/SnapshotIntStateKt;->mutableIntStateOf(I)Landroidx/compose/runtime/MutableIntState;

    move-result-object v0

    iput-object v0, p0, Lcom/example/musicplayer/MainActivity;->openPlayerRequest:Landroidx/compose/runtime/MutableIntState;

    return-void
.end method

.method private final getViewModel()Lcom/example/musicplayer/MusicViewModel;
    .registers 2

    .line 72
    iget-object v0, p0, Lcom/example/musicplayer/MainActivity;->viewModel$delegate:Lkotlin/Lazy;

    invoke-interface {v0}, Lkotlin/Lazy;->getValue()Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Lcom/example/musicplayer/MusicViewModel;

    return-object v0
.end method

.method static final onCreate$lambda$2(Lcom/example/musicplayer/MainActivity;Landroidx/compose/runtime/Composer;I)Lkotlin/Unit;
    .registers 12

    const-string v0, "C82@3551L88,82@3511L128:MainActivity.kt#wq2qxh"

    invoke-static {p1, v0}, Landroidx/compose/runtime/ComposerKt;->sourceInformation(Landroidx/compose/runtime/Composer;Ljava/lang/String;)V

    and-int/lit8 v0, p2, 0x3

    const/4 v1, 0x2

    const/4 v2, 0x1

    if-eq v0, v1, :cond_d

    move v0, v2

    goto :goto_e

    :cond_d
    const/4 v0, 0x0

    :goto_e
    and-int/lit8 v1, p2, 0x1

    invoke-interface {p1, v0, v1}, Landroidx/compose/runtime/Composer;->shouldExecute(ZI)Z

    move-result v0

    if-eqz v0, :cond_54

    invoke-static {}, Landroidx/compose/runtime/ComposerKt;->isTraceInProgress()Z

    move-result v0

    if-eqz v0, :cond_25

    const/4 v0, -0x1

    const-string v1, "com.example.musicplayer.MainActivity.onCreate.<anonymous> (MainActivity.kt:81)"

    const v3, -0x70e0c95d

    invoke-static {v3, p2, v0, v1}, Landroidx/compose/runtime/ComposerKt;->traceEventStart(IIILjava/lang/String;)V

    .line 82
    :cond_25
    invoke-direct {p0}, Lcom/example/musicplayer/MainActivity;->getViewModel()Lcom/example/musicplayer/MusicViewModel;

    move-result-object p2

    invoke-virtual {p2}, Lcom/example/musicplayer/MusicViewModel;->getThemeMode()Landroidx/compose/runtime/State;

    move-result-object p2

    .line 83
    invoke-static {p2}, Lcom/example/musicplayer/MainActivity;->onCreate$lambda$2$lambda$0(Landroidx/compose/runtime/State;)Lcom/example/musicplayer/ui/theme/ThemeMode;

    move-result-object v3

    new-instance p2, Lcom/example/musicplayer/MainActivity$$ExternalSyntheticLambda0;

    invoke-direct {p2, p0}, Lcom/example/musicplayer/MainActivity$$ExternalSyntheticLambda0;-><init>(Lcom/example/musicplayer/MainActivity;)V

    const/16 p0, 0x36

    const v0, 0x3be014b1

    invoke-static {v0, v2, p2, p1, p0}, Landroidx/compose/runtime/internal/ComposableLambdaKt;->rememberComposableLambda(IZLjava/lang/Object;Landroidx/compose/runtime/Composer;I)Landroidx/compose/runtime/internal/ComposableLambda;

    move-result-object p0

    move-object v5, p0

    check-cast v5, Lkotlin/jvm/functions/Function2;

    const/16 v7, 0x180

    const/4 v8, 0x2

    const/4 v4, 0x0

    move-object v6, p1

    invoke-static/range {v3 .. v8}, Lcom/example/musicplayer/ui/theme/ThemeKt;->MusicplayerTheme(Lcom/example/musicplayer/ui/theme/ThemeMode;ZLkotlin/jvm/functions/Function2;Landroidx/compose/runtime/Composer;II)V

    invoke-static {}, Landroidx/compose/runtime/ComposerKt;->isTraceInProgress()Z

    move-result p0

    if-eqz p0, :cond_58

    invoke-static {}, Landroidx/compose/runtime/ComposerKt;->traceEventEnd()V

    goto :goto_58

    :cond_54
    move-object v6, p1

    .line 81
    invoke-interface {v6}, Landroidx/compose/runtime/Composer;->skipToGroupEnd()V

    .line 86
    :cond_58
    :goto_58
    sget-object p0, Lkotlin/Unit;->INSTANCE:Lkotlin/Unit;

    return-object p0
.end method

.method private static final onCreate$lambda$2$lambda$0(Landroidx/compose/runtime/State;)Lcom/example/musicplayer/ui/theme/ThemeMode;
    .registers 1
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Landroidx/compose/runtime/State<",
            "+",
            "Lcom/example/musicplayer/ui/theme/ThemeMode;",
            ">;)",
            "Lcom/example/musicplayer/ui/theme/ThemeMode;"
        }
    .end annotation

    .line 1640
    invoke-interface {p0}, Landroidx/compose/runtime/State;->getValue()Ljava/lang/Object;

    move-result-object p0

    check-cast p0, Lcom/example/musicplayer/ui/theme/ThemeMode;

    return-object p0
.end method

.method static final onCreate$lambda$2$lambda$1(Lcom/example/musicplayer/MainActivity;Landroidx/compose/runtime/Composer;I)Lkotlin/Unit;
    .registers 8

    const-string v0, "C83@3569L56:MainActivity.kt#wq2qxh"

    invoke-static {p1, v0}, Landroidx/compose/runtime/ComposerKt;->sourceInformation(Landroidx/compose/runtime/Composer;Ljava/lang/String;)V

    and-int/lit8 v0, p2, 0x3

    const/4 v1, 0x2

    const/4 v2, 0x0

    const/4 v3, 0x1

    if-eq v0, v1, :cond_e

    move v0, v3

    goto :goto_f

    :cond_e
    move v0, v2

    :goto_f
    and-int/lit8 v1, p2, 0x1

    invoke-interface {p1, v0, v1}, Landroidx/compose/runtime/Composer;->shouldExecute(ZI)Z

    move-result v0

    if-eqz v0, :cond_3a

    invoke-static {}, Landroidx/compose/runtime/ComposerKt;->isTraceInProgress()Z

    move-result v0

    if-eqz v0, :cond_26

    const/4 v0, -0x1

    const-string v1, "com.example.musicplayer.MainActivity.onCreate.<anonymous>.<anonymous> (MainActivity.kt:83)"

    const v4, 0x3be014b1

    invoke-static {v4, p2, v0, v1}, Landroidx/compose/runtime/ComposerKt;->traceEventStart(IIILjava/lang/String;)V

    .line 84
    :cond_26
    iget-object p0, p0, Lcom/example/musicplayer/MainActivity;->openPlayerRequest:Landroidx/compose/runtime/MutableIntState;

    invoke-interface {p0}, Landroidx/compose/runtime/MutableIntState;->getIntValue()I

    move-result p0

    const/4 p2, 0x0

    invoke-static {p2, p0, p1, v2, v3}, Lcom/example/musicplayer/MainActivityKt;->MusicApp(Lcom/example/musicplayer/MusicViewModel;ILandroidx/compose/runtime/Composer;II)V

    invoke-static {}, Landroidx/compose/runtime/ComposerKt;->isTraceInProgress()Z

    move-result p0

    if-eqz p0, :cond_3d

    invoke-static {}, Landroidx/compose/runtime/ComposerKt;->traceEventEnd()V

    goto :goto_3d

    .line 83
    :cond_3a
    invoke-interface {p1}, Landroidx/compose/runtime/Composer;->skipToGroupEnd()V

    .line 85
    :cond_3d
    :goto_3d
    sget-object p0, Lkotlin/Unit;->INSTANCE:Lkotlin/Unit;

    return-object p0
.end method


# virtual methods
.method protected onCreate(Landroid/os/Bundle;)V
    .registers 6

    .line 76
    invoke-super {p0, p1}, Landroidx/activity/ComponentActivity;->onCreate(Landroid/os/Bundle;)V

    .line 77
    move-object p1, p0

    check-cast p1, Landroidx/activity/ComponentActivity;

    const/4 v0, 0x3

    const/4 v1, 0x0

    invoke-static {p1, v1, v1, v0, v1}, Landroidx/activity/EdgeToEdge;->enable$default(Landroidx/activity/ComponentActivity;Landroidx/activity/SystemBarStyle;Landroidx/activity/SystemBarStyle;ILjava/lang/Object;)V

    .line 78
    invoke-virtual {p0}, Lcom/example/musicplayer/MainActivity;->getIntent()Landroid/content/Intent;

    move-result-object v0

    const-string v2, "open_player"

    const/4 v3, 0x0

    invoke-virtual {v0, v2, v3}, Landroid/content/Intent;->getBooleanExtra(Ljava/lang/String;Z)Z

    move-result v0

    const/4 v2, 0x1

    if-eqz v0, :cond_23

    .line 79
    iget-object v0, p0, Lcom/example/musicplayer/MainActivity;->openPlayerRequest:Landroidx/compose/runtime/MutableIntState;

    invoke-interface {v0}, Landroidx/compose/runtime/MutableIntState;->getIntValue()I

    move-result v3

    add-int/2addr v3, v2

    invoke-interface {v0, v3}, Landroidx/compose/runtime/MutableIntState;->setIntValue(I)V

    .line 81
    :cond_23
    new-instance v0, Lcom/example/musicplayer/MainActivity$$ExternalSyntheticLambda1;

    invoke-direct {v0, p0}, Lcom/example/musicplayer/MainActivity$$ExternalSyntheticLambda1;-><init>(Lcom/example/musicplayer/MainActivity;)V

    const v3, -0x70e0c95d

    invoke-static {v3, v2, v0}, Landroidx/compose/runtime/internal/ComposableLambdaKt;->composableLambdaInstance(IZLjava/lang/Object;)Landroidx/compose/runtime/internal/ComposableLambda;

    move-result-object v0

    check-cast v0, Lkotlin/jvm/functions/Function2;

    invoke-static {p1, v1, v0, v2, v1}, Landroidx/activity/compose/ComponentActivityKt;->setContent$default(Landroidx/activity/ComponentActivity;Landroidx/compose/runtime/CompositionContext;Lkotlin/jvm/functions/Function2;ILjava/lang/Object;)V

    return-void
.end method

.method protected onNewIntent(Landroid/content/Intent;)V
    .registers 4

    const-string v0, "intent"

    invoke-static {p1, v0}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullParameter(Ljava/lang/Object;Ljava/lang/String;)V

    .line 90
    invoke-super {p0, p1}, Landroidx/activity/ComponentActivity;->onNewIntent(Landroid/content/Intent;)V

    .line 91
    invoke-virtual {p0, p1}, Lcom/example/musicplayer/MainActivity;->setIntent(Landroid/content/Intent;)V

    .line 92
    const-string v0, "open_player"

    const/4 v1, 0x0

    invoke-virtual {p1, v0, v1}, Landroid/content/Intent;->getBooleanExtra(Ljava/lang/String;Z)Z

    move-result p1

    if-eqz p1, :cond_1f

    .line 93
    iget-object p1, p0, Lcom/example/musicplayer/MainActivity;->openPlayerRequest:Landroidx/compose/runtime/MutableIntState;

    invoke-interface {p1}, Landroidx/compose/runtime/MutableIntState;->getIntValue()I

    move-result v0

    add-int/lit8 v0, v0, 0x1

    invoke-interface {p1, v0}, Landroidx/compose/runtime/MutableIntState;->setIntValue(I)V

    :cond_1f
    return-void
.end method
