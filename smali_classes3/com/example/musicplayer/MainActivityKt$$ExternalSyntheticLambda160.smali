.class public final synthetic Lcom/example/musicplayer/MainActivityKt$$ExternalSyntheticLambda160;
.super Ljava/lang/Object;
.source "D8$$SyntheticClass"

# interfaces
.implements Lkotlin/jvm/functions/Function3;


# instance fields
.field public final synthetic f$0:Z

.field public final synthetic f$1:Lkotlin/jvm/functions/Function0;

.field public final synthetic f$2:I


# direct methods
.method public synthetic constructor <init>(ZLkotlin/jvm/functions/Function0;I)V
    .registers 4

    .line 0
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-boolean p1, p0, Lcom/example/musicplayer/MainActivityKt$$ExternalSyntheticLambda160;->f$0:Z

    iput-object p2, p0, Lcom/example/musicplayer/MainActivityKt$$ExternalSyntheticLambda160;->f$1:Lkotlin/jvm/functions/Function0;

    iput p3, p0, Lcom/example/musicplayer/MainActivityKt$$ExternalSyntheticLambda160;->f$2:I

    return-void
.end method


# virtual methods
.method public final invoke(Ljava/lang/Object;Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;
    .registers 10

    .line 0
    iget-boolean v0, p0, Lcom/example/musicplayer/MainActivityKt$$ExternalSyntheticLambda160;->f$0:Z

    iget-object v1, p0, Lcom/example/musicplayer/MainActivityKt$$ExternalSyntheticLambda160;->f$1:Lkotlin/jvm/functions/Function0;

    iget v2, p0, Lcom/example/musicplayer/MainActivityKt$$ExternalSyntheticLambda160;->f$2:I

    move-object v3, p1

    check-cast v3, Landroidx/compose/foundation/lazy/LazyItemScope;

    move-object v4, p2

    check-cast v4, Landroidx/compose/runtime/Composer;

    check-cast p3, Ljava/lang/Integer;

    invoke-virtual {p3}, Ljava/lang/Integer;->intValue()I

    move-result v5

    invoke-static/range {v0 .. v5}, Lcom/example/musicplayer/MainActivityKt;->PlaylistList$lambda$722$lambda$721$lambda$713(ZLkotlin/jvm/functions/Function0;ILandroidx/compose/foundation/lazy/LazyItemScope;Landroidx/compose/runtime/Composer;I)Lkotlin/Unit;

    move-result-object p1

    return-object p1
.end method
