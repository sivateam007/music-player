.class public final synthetic Lcom/example/musicplayer/MainActivityKt$$ExternalSyntheticLambda258;
.super Ljava/lang/Object;
.source "D8$$SyntheticClass"

# interfaces
.implements Lkotlin/jvm/functions/Function1;


# instance fields
.field public final synthetic f$0:Ljava/util/List;

.field public final synthetic f$1:I

.field public final synthetic f$2:Lkotlin/jvm/functions/Function1;

.field public final synthetic f$3:Lkotlin/jvm/functions/Function1;


# direct methods
.method public synthetic constructor <init>(Ljava/util/List;ILkotlin/jvm/functions/Function1;Lkotlin/jvm/functions/Function1;)V
    .registers 5

    .line 0
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-object p1, p0, Lcom/example/musicplayer/MainActivityKt$$ExternalSyntheticLambda258;->f$0:Ljava/util/List;

    iput p2, p0, Lcom/example/musicplayer/MainActivityKt$$ExternalSyntheticLambda258;->f$1:I

    iput-object p3, p0, Lcom/example/musicplayer/MainActivityKt$$ExternalSyntheticLambda258;->f$2:Lkotlin/jvm/functions/Function1;

    iput-object p4, p0, Lcom/example/musicplayer/MainActivityKt$$ExternalSyntheticLambda258;->f$3:Lkotlin/jvm/functions/Function1;

    return-void
.end method


# virtual methods
.method public final invoke(Ljava/lang/Object;)Ljava/lang/Object;
    .registers 6

    .line 0
    iget-object v0, p0, Lcom/example/musicplayer/MainActivityKt$$ExternalSyntheticLambda258;->f$0:Ljava/util/List;

    iget v1, p0, Lcom/example/musicplayer/MainActivityKt$$ExternalSyntheticLambda258;->f$1:I

    iget-object v2, p0, Lcom/example/musicplayer/MainActivityKt$$ExternalSyntheticLambda258;->f$2:Lkotlin/jvm/functions/Function1;

    iget-object v3, p0, Lcom/example/musicplayer/MainActivityKt$$ExternalSyntheticLambda258;->f$3:Lkotlin/jvm/functions/Function1;

    check-cast p1, Landroidx/compose/foundation/lazy/LazyListScope;

    invoke-static {v0, v1, v2, v3, p1}, Lcom/example/musicplayer/MainActivityKt;->QueueSheet$lambda$603$lambda$602$lambda$601$lambda$600(Ljava/util/List;ILkotlin/jvm/functions/Function1;Lkotlin/jvm/functions/Function1;Landroidx/compose/foundation/lazy/LazyListScope;)Lkotlin/Unit;

    move-result-object p1

    return-object p1
.end method
