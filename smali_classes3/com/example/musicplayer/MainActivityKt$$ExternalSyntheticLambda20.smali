.class public final synthetic Lcom/example/musicplayer/MainActivityKt$$ExternalSyntheticLambda20;
.super Ljava/lang/Object;
.source "D8$$SyntheticClass"

# interfaces
.implements Lkotlin/jvm/functions/Function2;


# instance fields
.field public final synthetic f$0:Lcom/example/musicplayer/MusicViewModel;

.field public final synthetic f$1:Landroidx/compose/runtime/MutableState;

.field public final synthetic f$2:Landroidx/compose/runtime/State;


# direct methods
.method public synthetic constructor <init>(Lcom/example/musicplayer/MusicViewModel;Landroidx/compose/runtime/MutableState;Landroidx/compose/runtime/State;)V
    .registers 4

    .line 0
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-object p1, p0, Lcom/example/musicplayer/MainActivityKt$$ExternalSyntheticLambda20;->f$0:Lcom/example/musicplayer/MusicViewModel;

    iput-object p2, p0, Lcom/example/musicplayer/MainActivityKt$$ExternalSyntheticLambda20;->f$1:Landroidx/compose/runtime/MutableState;

    iput-object p3, p0, Lcom/example/musicplayer/MainActivityKt$$ExternalSyntheticLambda20;->f$2:Landroidx/compose/runtime/State;

    return-void
.end method


# virtual methods
.method public final invoke(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;
    .registers 6

    .line 0
    iget-object v0, p0, Lcom/example/musicplayer/MainActivityKt$$ExternalSyntheticLambda20;->f$0:Lcom/example/musicplayer/MusicViewModel;

    iget-object v1, p0, Lcom/example/musicplayer/MainActivityKt$$ExternalSyntheticLambda20;->f$1:Landroidx/compose/runtime/MutableState;

    iget-object v2, p0, Lcom/example/musicplayer/MainActivityKt$$ExternalSyntheticLambda20;->f$2:Landroidx/compose/runtime/State;

    check-cast p1, Landroidx/compose/runtime/Composer;

    check-cast p2, Ljava/lang/Integer;

    invoke-virtual {p2}, Ljava/lang/Integer;->intValue()I

    move-result p2

    invoke-static {v0, v1, v2, p1, p2}, Lcom/example/musicplayer/MainActivityKt;->MusicApp$lambda$519$lambda$518$lambda$517(Lcom/example/musicplayer/MusicViewModel;Landroidx/compose/runtime/MutableState;Landroidx/compose/runtime/State;Landroidx/compose/runtime/Composer;I)Lkotlin/Unit;

    move-result-object p1

    return-object p1
.end method
