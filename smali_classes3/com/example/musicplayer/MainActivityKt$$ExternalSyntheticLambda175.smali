.class public final synthetic Lcom/example/musicplayer/MainActivityKt$$ExternalSyntheticLambda175;
.super Ljava/lang/Object;
.source "D8$$SyntheticClass"

# interfaces
.implements Lkotlin/jvm/functions/Function2;


# instance fields
.field public final synthetic f$0:Lcom/example/musicplayer/Song;

.field public final synthetic f$1:Z

.field public final synthetic f$2:J

.field public final synthetic f$3:Lkotlin/jvm/functions/Function0;

.field public final synthetic f$4:Lkotlin/jvm/functions/Function0;

.field public final synthetic f$5:Lkotlin/jvm/functions/Function0;

.field public final synthetic f$6:Lkotlin/jvm/functions/Function0;

.field public final synthetic f$7:I


# direct methods
.method public synthetic constructor <init>(Lcom/example/musicplayer/Song;ZJLkotlin/jvm/functions/Function0;Lkotlin/jvm/functions/Function0;Lkotlin/jvm/functions/Function0;Lkotlin/jvm/functions/Function0;I)V
    .registers 10

    .line 0
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-object p1, p0, Lcom/example/musicplayer/MainActivityKt$$ExternalSyntheticLambda175;->f$0:Lcom/example/musicplayer/Song;

    iput-boolean p2, p0, Lcom/example/musicplayer/MainActivityKt$$ExternalSyntheticLambda175;->f$1:Z

    iput-wide p3, p0, Lcom/example/musicplayer/MainActivityKt$$ExternalSyntheticLambda175;->f$2:J

    iput-object p5, p0, Lcom/example/musicplayer/MainActivityKt$$ExternalSyntheticLambda175;->f$3:Lkotlin/jvm/functions/Function0;

    iput-object p6, p0, Lcom/example/musicplayer/MainActivityKt$$ExternalSyntheticLambda175;->f$4:Lkotlin/jvm/functions/Function0;

    iput-object p7, p0, Lcom/example/musicplayer/MainActivityKt$$ExternalSyntheticLambda175;->f$5:Lkotlin/jvm/functions/Function0;

    iput-object p8, p0, Lcom/example/musicplayer/MainActivityKt$$ExternalSyntheticLambda175;->f$6:Lkotlin/jvm/functions/Function0;

    iput p9, p0, Lcom/example/musicplayer/MainActivityKt$$ExternalSyntheticLambda175;->f$7:I

    return-void
.end method


# virtual methods
.method public final invoke(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;
    .registers 14

    .line 0
    iget-object v0, p0, Lcom/example/musicplayer/MainActivityKt$$ExternalSyntheticLambda175;->f$0:Lcom/example/musicplayer/Song;

    iget-boolean v1, p0, Lcom/example/musicplayer/MainActivityKt$$ExternalSyntheticLambda175;->f$1:Z

    iget-wide v2, p0, Lcom/example/musicplayer/MainActivityKt$$ExternalSyntheticLambda175;->f$2:J

    iget-object v4, p0, Lcom/example/musicplayer/MainActivityKt$$ExternalSyntheticLambda175;->f$3:Lkotlin/jvm/functions/Function0;

    iget-object v5, p0, Lcom/example/musicplayer/MainActivityKt$$ExternalSyntheticLambda175;->f$4:Lkotlin/jvm/functions/Function0;

    iget-object v6, p0, Lcom/example/musicplayer/MainActivityKt$$ExternalSyntheticLambda175;->f$5:Lkotlin/jvm/functions/Function0;

    iget-object v7, p0, Lcom/example/musicplayer/MainActivityKt$$ExternalSyntheticLambda175;->f$6:Lkotlin/jvm/functions/Function0;

    iget v8, p0, Lcom/example/musicplayer/MainActivityKt$$ExternalSyntheticLambda175;->f$7:I

    move-object v9, p1

    check-cast v9, Landroidx/compose/runtime/Composer;

    check-cast p2, Ljava/lang/Integer;

    invoke-virtual {p2}, Ljava/lang/Integer;->intValue()I

    move-result v10

    invoke-static/range {v0 .. v10}, Lcom/example/musicplayer/MainActivityKt;->MiniPlayer$lambda$529(Lcom/example/musicplayer/Song;ZJLkotlin/jvm/functions/Function0;Lkotlin/jvm/functions/Function0;Lkotlin/jvm/functions/Function0;Lkotlin/jvm/functions/Function0;ILandroidx/compose/runtime/Composer;I)Lkotlin/Unit;

    move-result-object p1

    return-object p1
.end method
