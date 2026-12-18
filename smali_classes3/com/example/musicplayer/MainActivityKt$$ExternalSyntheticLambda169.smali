.class public final synthetic Lcom/example/musicplayer/MainActivityKt$$ExternalSyntheticLambda169;
.super Ljava/lang/Object;
.source "D8$$SyntheticClass"

# interfaces
.implements Lkotlin/jvm/functions/Function1;


# instance fields
.field public final synthetic f$0:Ljava/util/List;

.field public final synthetic f$1:Z

.field public final synthetic f$10:Landroidx/compose/runtime/MutableFloatState;

.field public final synthetic f$11:F

.field public final synthetic f$12:Lkotlin/jvm/functions/Function2;

.field public final synthetic f$2:Lkotlin/jvm/functions/Function0;

.field public final synthetic f$3:I

.field public final synthetic f$4:Ljava/util/List;

.field public final synthetic f$5:F

.field public final synthetic f$6:Lkotlin/jvm/functions/Function1;

.field public final synthetic f$7:Lkotlin/jvm/functions/Function1;

.field public final synthetic f$8:Lkotlin/jvm/functions/Function1;

.field public final synthetic f$9:Landroidx/compose/runtime/MutableState;


# direct methods
.method public synthetic constructor <init>(Ljava/util/List;ZLkotlin/jvm/functions/Function0;ILjava/util/List;FLkotlin/jvm/functions/Function1;Lkotlin/jvm/functions/Function1;Lkotlin/jvm/functions/Function1;Landroidx/compose/runtime/MutableState;Landroidx/compose/runtime/MutableFloatState;FLkotlin/jvm/functions/Function2;)V
    .registers 14

    .line 0
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-object p1, p0, Lcom/example/musicplayer/MainActivityKt$$ExternalSyntheticLambda169;->f$0:Ljava/util/List;

    iput-boolean p2, p0, Lcom/example/musicplayer/MainActivityKt$$ExternalSyntheticLambda169;->f$1:Z

    iput-object p3, p0, Lcom/example/musicplayer/MainActivityKt$$ExternalSyntheticLambda169;->f$2:Lkotlin/jvm/functions/Function0;

    iput p4, p0, Lcom/example/musicplayer/MainActivityKt$$ExternalSyntheticLambda169;->f$3:I

    iput-object p5, p0, Lcom/example/musicplayer/MainActivityKt$$ExternalSyntheticLambda169;->f$4:Ljava/util/List;

    iput p6, p0, Lcom/example/musicplayer/MainActivityKt$$ExternalSyntheticLambda169;->f$5:F

    iput-object p7, p0, Lcom/example/musicplayer/MainActivityKt$$ExternalSyntheticLambda169;->f$6:Lkotlin/jvm/functions/Function1;

    iput-object p8, p0, Lcom/example/musicplayer/MainActivityKt$$ExternalSyntheticLambda169;->f$7:Lkotlin/jvm/functions/Function1;

    iput-object p9, p0, Lcom/example/musicplayer/MainActivityKt$$ExternalSyntheticLambda169;->f$8:Lkotlin/jvm/functions/Function1;

    iput-object p10, p0, Lcom/example/musicplayer/MainActivityKt$$ExternalSyntheticLambda169;->f$9:Landroidx/compose/runtime/MutableState;

    iput-object p11, p0, Lcom/example/musicplayer/MainActivityKt$$ExternalSyntheticLambda169;->f$10:Landroidx/compose/runtime/MutableFloatState;

    iput p12, p0, Lcom/example/musicplayer/MainActivityKt$$ExternalSyntheticLambda169;->f$11:F

    iput-object p13, p0, Lcom/example/musicplayer/MainActivityKt$$ExternalSyntheticLambda169;->f$12:Lkotlin/jvm/functions/Function2;

    return-void
.end method


# virtual methods
.method public final invoke(Ljava/lang/Object;)Ljava/lang/Object;
    .registers 16

    .line 0
    iget-object v0, p0, Lcom/example/musicplayer/MainActivityKt$$ExternalSyntheticLambda169;->f$0:Ljava/util/List;

    iget-boolean v1, p0, Lcom/example/musicplayer/MainActivityKt$$ExternalSyntheticLambda169;->f$1:Z

    iget-object v2, p0, Lcom/example/musicplayer/MainActivityKt$$ExternalSyntheticLambda169;->f$2:Lkotlin/jvm/functions/Function0;

    iget v3, p0, Lcom/example/musicplayer/MainActivityKt$$ExternalSyntheticLambda169;->f$3:I

    iget-object v4, p0, Lcom/example/musicplayer/MainActivityKt$$ExternalSyntheticLambda169;->f$4:Ljava/util/List;

    iget v5, p0, Lcom/example/musicplayer/MainActivityKt$$ExternalSyntheticLambda169;->f$5:F

    iget-object v6, p0, Lcom/example/musicplayer/MainActivityKt$$ExternalSyntheticLambda169;->f$6:Lkotlin/jvm/functions/Function1;

    iget-object v7, p0, Lcom/example/musicplayer/MainActivityKt$$ExternalSyntheticLambda169;->f$7:Lkotlin/jvm/functions/Function1;

    iget-object v8, p0, Lcom/example/musicplayer/MainActivityKt$$ExternalSyntheticLambda169;->f$8:Lkotlin/jvm/functions/Function1;

    iget-object v9, p0, Lcom/example/musicplayer/MainActivityKt$$ExternalSyntheticLambda169;->f$9:Landroidx/compose/runtime/MutableState;

    iget-object v10, p0, Lcom/example/musicplayer/MainActivityKt$$ExternalSyntheticLambda169;->f$10:Landroidx/compose/runtime/MutableFloatState;

    iget v11, p0, Lcom/example/musicplayer/MainActivityKt$$ExternalSyntheticLambda169;->f$11:F

    iget-object v12, p0, Lcom/example/musicplayer/MainActivityKt$$ExternalSyntheticLambda169;->f$12:Lkotlin/jvm/functions/Function2;

    move-object v13, p1

    check-cast v13, Landroidx/compose/foundation/lazy/LazyListScope;

    invoke-static/range {v0 .. v13}, Lcom/example/musicplayer/MainActivityKt;->PlaylistList$lambda$722$lambda$721(Ljava/util/List;ZLkotlin/jvm/functions/Function0;ILjava/util/List;FLkotlin/jvm/functions/Function1;Lkotlin/jvm/functions/Function1;Lkotlin/jvm/functions/Function1;Landroidx/compose/runtime/MutableState;Landroidx/compose/runtime/MutableFloatState;FLkotlin/jvm/functions/Function2;Landroidx/compose/foundation/lazy/LazyListScope;)Lkotlin/Unit;

    move-result-object p1

    return-object p1
.end method
