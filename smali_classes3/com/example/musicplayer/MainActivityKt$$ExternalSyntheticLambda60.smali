.class public final synthetic Lcom/example/musicplayer/MainActivityKt$$ExternalSyntheticLambda60;
.super Ljava/lang/Object;
.source "D8$$SyntheticClass"

# interfaces
.implements Lkotlin/jvm/functions/Function0;


# instance fields
.field public final synthetic f$0:J

.field public final synthetic f$1:Lcom/example/musicplayer/Song;


# direct methods
.method public synthetic constructor <init>(JLcom/example/musicplayer/Song;)V
    .registers 4

    .line 0
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-wide p1, p0, Lcom/example/musicplayer/MainActivityKt$$ExternalSyntheticLambda60;->f$0:J

    iput-object p3, p0, Lcom/example/musicplayer/MainActivityKt$$ExternalSyntheticLambda60;->f$1:Lcom/example/musicplayer/Song;

    return-void
.end method


# virtual methods
.method public final invoke()Ljava/lang/Object;
    .registers 4

    .line 0
    iget-wide v0, p0, Lcom/example/musicplayer/MainActivityKt$$ExternalSyntheticLambda60;->f$0:J

    iget-object v2, p0, Lcom/example/musicplayer/MainActivityKt$$ExternalSyntheticLambda60;->f$1:Lcom/example/musicplayer/Song;

    invoke-static {v0, v1, v2}, Lcom/example/musicplayer/MainActivityKt;->MiniPlayer$lambda$528$lambda$527$lambda$522$lambda$521(JLcom/example/musicplayer/Song;)F

    move-result v0

    invoke-static {v0}, Ljava/lang/Float;->valueOf(F)Ljava/lang/Float;

    move-result-object v0

    return-object v0
.end method
