.class public final synthetic Lcom/example/musicplayer/MainActivityKt$$ExternalSyntheticLambda213;
.super Ljava/lang/Object;
.source "D8$$SyntheticClass"

# interfaces
.implements Lkotlin/jvm/functions/Function0;


# instance fields
.field public final synthetic f$0:Z

.field public final synthetic f$1:Landroidx/compose/runtime/MutableState;


# direct methods
.method public synthetic constructor <init>(ZLandroidx/compose/runtime/MutableState;)V
    .registers 3

    .line 0
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-boolean p1, p0, Lcom/example/musicplayer/MainActivityKt$$ExternalSyntheticLambda213;->f$0:Z

    iput-object p2, p0, Lcom/example/musicplayer/MainActivityKt$$ExternalSyntheticLambda213;->f$1:Landroidx/compose/runtime/MutableState;

    return-void
.end method


# virtual methods
.method public final invoke()Ljava/lang/Object;
    .registers 3

    .line 0
    iget-boolean v0, p0, Lcom/example/musicplayer/MainActivityKt$$ExternalSyntheticLambda213;->f$0:Z

    iget-object v1, p0, Lcom/example/musicplayer/MainActivityKt$$ExternalSyntheticLambda213;->f$1:Landroidx/compose/runtime/MutableState;

    invoke-static {v0, v1}, Lcom/example/musicplayer/MainActivityKt;->ExpandedPlayer$lambda$567$lambda$566$lambda$546$lambda$545$lambda$542$lambda$541(ZLandroidx/compose/runtime/MutableState;)Lkotlin/Unit;

    move-result-object v0

    return-object v0
.end method
