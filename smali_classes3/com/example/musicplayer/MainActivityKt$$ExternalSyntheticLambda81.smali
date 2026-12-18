.class public final synthetic Lcom/example/musicplayer/MainActivityKt$$ExternalSyntheticLambda81;
.super Ljava/lang/Object;
.source "D8$$SyntheticClass"

# interfaces
.implements Lkotlin/jvm/functions/Function1;


# instance fields
.field public final synthetic f$0:J

.field public final synthetic f$1:F

.field public final synthetic f$2:J


# direct methods
.method public synthetic constructor <init>(JFJ)V
    .registers 6

    .line 0
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-wide p1, p0, Lcom/example/musicplayer/MainActivityKt$$ExternalSyntheticLambda81;->f$0:J

    iput p3, p0, Lcom/example/musicplayer/MainActivityKt$$ExternalSyntheticLambda81;->f$1:F

    iput-wide p4, p0, Lcom/example/musicplayer/MainActivityKt$$ExternalSyntheticLambda81;->f$2:J

    return-void
.end method


# virtual methods
.method public final invoke(Ljava/lang/Object;)Ljava/lang/Object;
    .registers 8

    .line 0
    iget-wide v0, p0, Lcom/example/musicplayer/MainActivityKt$$ExternalSyntheticLambda81;->f$0:J

    iget v2, p0, Lcom/example/musicplayer/MainActivityKt$$ExternalSyntheticLambda81;->f$1:F

    iget-wide v3, p0, Lcom/example/musicplayer/MainActivityKt$$ExternalSyntheticLambda81;->f$2:J

    move-object v5, p1

    check-cast v5, Landroidx/compose/ui/graphics/drawscope/DrawScope;

    invoke-static/range {v0 .. v5}, Lcom/example/musicplayer/MainActivityKt;->VerticalEqSlider$lambda$682$lambda$681$lambda$679$lambda$678(JFJLandroidx/compose/ui/graphics/drawscope/DrawScope;)Lkotlin/Unit;

    move-result-object p1

    return-object p1
.end method
