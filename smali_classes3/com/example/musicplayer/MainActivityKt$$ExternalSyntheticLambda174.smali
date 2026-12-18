.class public final synthetic Lcom/example/musicplayer/MainActivityKt$$ExternalSyntheticLambda174;
.super Ljava/lang/Object;
.source "D8$$SyntheticClass"

# interfaces
.implements Lkotlin/jvm/functions/Function2;


# instance fields
.field public final synthetic f$0:J

.field public final synthetic f$1:Lcom/example/musicplayer/Song;

.field public final synthetic f$2:Lkotlin/jvm/functions/Function0;

.field public final synthetic f$3:Lkotlin/jvm/functions/Function0;

.field public final synthetic f$4:Lkotlin/jvm/functions/Function0;

.field public final synthetic f$5:Z


# direct methods
.method public synthetic constructor <init>(JLcom/example/musicplayer/Song;Lkotlin/jvm/functions/Function0;Lkotlin/jvm/functions/Function0;Lkotlin/jvm/functions/Function0;Z)V
    .registers 8

    .line 0
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-wide p1, p0, Lcom/example/musicplayer/MainActivityKt$$ExternalSyntheticLambda174;->f$0:J

    iput-object p3, p0, Lcom/example/musicplayer/MainActivityKt$$ExternalSyntheticLambda174;->f$1:Lcom/example/musicplayer/Song;

    iput-object p4, p0, Lcom/example/musicplayer/MainActivityKt$$ExternalSyntheticLambda174;->f$2:Lkotlin/jvm/functions/Function0;

    iput-object p5, p0, Lcom/example/musicplayer/MainActivityKt$$ExternalSyntheticLambda174;->f$3:Lkotlin/jvm/functions/Function0;

    iput-object p6, p0, Lcom/example/musicplayer/MainActivityKt$$ExternalSyntheticLambda174;->f$4:Lkotlin/jvm/functions/Function0;

    iput-boolean p7, p0, Lcom/example/musicplayer/MainActivityKt$$ExternalSyntheticLambda174;->f$5:Z

    return-void
.end method


# virtual methods
.method public final invoke(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;
    .registers 12

    .line 0
    iget-wide v0, p0, Lcom/example/musicplayer/MainActivityKt$$ExternalSyntheticLambda174;->f$0:J

    iget-object v2, p0, Lcom/example/musicplayer/MainActivityKt$$ExternalSyntheticLambda174;->f$1:Lcom/example/musicplayer/Song;

    iget-object v3, p0, Lcom/example/musicplayer/MainActivityKt$$ExternalSyntheticLambda174;->f$2:Lkotlin/jvm/functions/Function0;

    iget-object v4, p0, Lcom/example/musicplayer/MainActivityKt$$ExternalSyntheticLambda174;->f$3:Lkotlin/jvm/functions/Function0;

    iget-object v5, p0, Lcom/example/musicplayer/MainActivityKt$$ExternalSyntheticLambda174;->f$4:Lkotlin/jvm/functions/Function0;

    iget-boolean v6, p0, Lcom/example/musicplayer/MainActivityKt$$ExternalSyntheticLambda174;->f$5:Z

    move-object v7, p1

    check-cast v7, Landroidx/compose/runtime/Composer;

    check-cast p2, Ljava/lang/Integer;

    invoke-virtual {p2}, Ljava/lang/Integer;->intValue()I

    move-result v8

    invoke-static/range {v0 .. v8}, Lcom/example/musicplayer/MainActivityKt;->MiniPlayer$lambda$528(JLcom/example/musicplayer/Song;Lkotlin/jvm/functions/Function0;Lkotlin/jvm/functions/Function0;Lkotlin/jvm/functions/Function0;ZLandroidx/compose/runtime/Composer;I)Lkotlin/Unit;

    move-result-object p1

    return-object p1
.end method
