.class public final synthetic Lcom/example/musicplayer/MainActivityKt$$ExternalSyntheticLambda11;
.super Ljava/lang/Object;
.source "D8$$SyntheticClass"

# interfaces
.implements Lkotlin/jvm/functions/Function2;


# instance fields
.field public final synthetic f$0:Ljava/lang/Long;

.field public final synthetic f$1:Lkotlinx/coroutines/CoroutineScope;

.field public final synthetic f$10:Landroidx/compose/runtime/MutableState;

.field public final synthetic f$2:Landroid/content/Context;

.field public final synthetic f$3:Lcom/example/musicplayer/Song;

.field public final synthetic f$4:J

.field public final synthetic f$5:Landroidx/activity/compose/ManagedActivityResultLauncher;

.field public final synthetic f$6:Lkotlin/jvm/functions/Function0;

.field public final synthetic f$7:Landroidx/compose/runtime/MutableState;

.field public final synthetic f$8:Landroidx/compose/runtime/MutableState;

.field public final synthetic f$9:Landroidx/compose/runtime/MutableFloatState;


# direct methods
.method public synthetic constructor <init>(Ljava/lang/Long;Lkotlinx/coroutines/CoroutineScope;Landroid/content/Context;Lcom/example/musicplayer/Song;JLandroidx/activity/compose/ManagedActivityResultLauncher;Lkotlin/jvm/functions/Function0;Landroidx/compose/runtime/MutableState;Landroidx/compose/runtime/MutableState;Landroidx/compose/runtime/MutableFloatState;Landroidx/compose/runtime/MutableState;)V
    .registers 13

    .line 0
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-object p1, p0, Lcom/example/musicplayer/MainActivityKt$$ExternalSyntheticLambda11;->f$0:Ljava/lang/Long;

    iput-object p2, p0, Lcom/example/musicplayer/MainActivityKt$$ExternalSyntheticLambda11;->f$1:Lkotlinx/coroutines/CoroutineScope;

    iput-object p3, p0, Lcom/example/musicplayer/MainActivityKt$$ExternalSyntheticLambda11;->f$2:Landroid/content/Context;

    iput-object p4, p0, Lcom/example/musicplayer/MainActivityKt$$ExternalSyntheticLambda11;->f$3:Lcom/example/musicplayer/Song;

    iput-wide p5, p0, Lcom/example/musicplayer/MainActivityKt$$ExternalSyntheticLambda11;->f$4:J

    iput-object p7, p0, Lcom/example/musicplayer/MainActivityKt$$ExternalSyntheticLambda11;->f$5:Landroidx/activity/compose/ManagedActivityResultLauncher;

    iput-object p8, p0, Lcom/example/musicplayer/MainActivityKt$$ExternalSyntheticLambda11;->f$6:Lkotlin/jvm/functions/Function0;

    iput-object p9, p0, Lcom/example/musicplayer/MainActivityKt$$ExternalSyntheticLambda11;->f$7:Landroidx/compose/runtime/MutableState;

    iput-object p10, p0, Lcom/example/musicplayer/MainActivityKt$$ExternalSyntheticLambda11;->f$8:Landroidx/compose/runtime/MutableState;

    iput-object p11, p0, Lcom/example/musicplayer/MainActivityKt$$ExternalSyntheticLambda11;->f$9:Landroidx/compose/runtime/MutableFloatState;

    iput-object p12, p0, Lcom/example/musicplayer/MainActivityKt$$ExternalSyntheticLambda11;->f$10:Landroidx/compose/runtime/MutableState;

    return-void
.end method


# virtual methods
.method public final invoke(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;
    .registers 17

    .line 0
    iget-object v0, p0, Lcom/example/musicplayer/MainActivityKt$$ExternalSyntheticLambda11;->f$0:Ljava/lang/Long;

    iget-object v1, p0, Lcom/example/musicplayer/MainActivityKt$$ExternalSyntheticLambda11;->f$1:Lkotlinx/coroutines/CoroutineScope;

    iget-object v2, p0, Lcom/example/musicplayer/MainActivityKt$$ExternalSyntheticLambda11;->f$2:Landroid/content/Context;

    iget-object v3, p0, Lcom/example/musicplayer/MainActivityKt$$ExternalSyntheticLambda11;->f$3:Lcom/example/musicplayer/Song;

    iget-wide v4, p0, Lcom/example/musicplayer/MainActivityKt$$ExternalSyntheticLambda11;->f$4:J

    iget-object v6, p0, Lcom/example/musicplayer/MainActivityKt$$ExternalSyntheticLambda11;->f$5:Landroidx/activity/compose/ManagedActivityResultLauncher;

    iget-object v7, p0, Lcom/example/musicplayer/MainActivityKt$$ExternalSyntheticLambda11;->f$6:Lkotlin/jvm/functions/Function0;

    iget-object v8, p0, Lcom/example/musicplayer/MainActivityKt$$ExternalSyntheticLambda11;->f$7:Landroidx/compose/runtime/MutableState;

    iget-object v9, p0, Lcom/example/musicplayer/MainActivityKt$$ExternalSyntheticLambda11;->f$8:Landroidx/compose/runtime/MutableState;

    iget-object v10, p0, Lcom/example/musicplayer/MainActivityKt$$ExternalSyntheticLambda11;->f$9:Landroidx/compose/runtime/MutableFloatState;

    iget-object v11, p0, Lcom/example/musicplayer/MainActivityKt$$ExternalSyntheticLambda11;->f$10:Landroidx/compose/runtime/MutableState;

    move-object v12, p1

    check-cast v12, Landroidx/compose/runtime/Composer;

    move-object/from16 p1, p2

    check-cast p1, Ljava/lang/Integer;

    invoke-virtual {p1}, Ljava/lang/Integer;->intValue()I

    move-result v13

    invoke-static/range {v0 .. v13}, Lcom/example/musicplayer/MainActivityKt;->TrimLivePanel$lambda$592(Ljava/lang/Long;Lkotlinx/coroutines/CoroutineScope;Landroid/content/Context;Lcom/example/musicplayer/Song;JLandroidx/activity/compose/ManagedActivityResultLauncher;Lkotlin/jvm/functions/Function0;Landroidx/compose/runtime/MutableState;Landroidx/compose/runtime/MutableState;Landroidx/compose/runtime/MutableFloatState;Landroidx/compose/runtime/MutableState;Landroidx/compose/runtime/Composer;I)Lkotlin/Unit;

    move-result-object p1

    return-object p1
.end method
