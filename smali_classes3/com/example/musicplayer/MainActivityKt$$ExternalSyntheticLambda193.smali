.class public final synthetic Lcom/example/musicplayer/MainActivityKt$$ExternalSyntheticLambda193;
.super Ljava/lang/Object;
.source "D8$$SyntheticClass"

# interfaces
.implements Lkotlin/jvm/functions/Function2;


# instance fields
.field public final synthetic f$0:Ljava/lang/String;

.field public final synthetic f$1:Lcom/example/musicplayer/Playlist;

.field public final synthetic f$2:Landroidx/compose/runtime/MutableState;

.field public final synthetic f$3:Landroidx/compose/runtime/MutableState;


# direct methods
.method public synthetic constructor <init>(Ljava/lang/String;Lcom/example/musicplayer/Playlist;Landroidx/compose/runtime/MutableState;Landroidx/compose/runtime/MutableState;)V
    .registers 5

    .line 0
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-object p1, p0, Lcom/example/musicplayer/MainActivityKt$$ExternalSyntheticLambda193;->f$0:Ljava/lang/String;

    iput-object p2, p0, Lcom/example/musicplayer/MainActivityKt$$ExternalSyntheticLambda193;->f$1:Lcom/example/musicplayer/Playlist;

    iput-object p3, p0, Lcom/example/musicplayer/MainActivityKt$$ExternalSyntheticLambda193;->f$2:Landroidx/compose/runtime/MutableState;

    iput-object p4, p0, Lcom/example/musicplayer/MainActivityKt$$ExternalSyntheticLambda193;->f$3:Landroidx/compose/runtime/MutableState;

    return-void
.end method


# virtual methods
.method public final invoke(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;
    .registers 9

    .line 0
    iget-object v0, p0, Lcom/example/musicplayer/MainActivityKt$$ExternalSyntheticLambda193;->f$0:Ljava/lang/String;

    iget-object v1, p0, Lcom/example/musicplayer/MainActivityKt$$ExternalSyntheticLambda193;->f$1:Lcom/example/musicplayer/Playlist;

    iget-object v2, p0, Lcom/example/musicplayer/MainActivityKt$$ExternalSyntheticLambda193;->f$2:Landroidx/compose/runtime/MutableState;

    iget-object v3, p0, Lcom/example/musicplayer/MainActivityKt$$ExternalSyntheticLambda193;->f$3:Landroidx/compose/runtime/MutableState;

    move-object v4, p1

    check-cast v4, Landroidx/compose/runtime/Composer;

    check-cast p2, Ljava/lang/Integer;

    invoke-virtual {p2}, Ljava/lang/Integer;->intValue()I

    move-result v5

    invoke-static/range {v0 .. v5}, Lcom/example/musicplayer/MainActivityKt;->MusicApp$lambda$362$lambda$361$lambda$360$lambda$354(Ljava/lang/String;Lcom/example/musicplayer/Playlist;Landroidx/compose/runtime/MutableState;Landroidx/compose/runtime/MutableState;Landroidx/compose/runtime/Composer;I)Lkotlin/Unit;

    move-result-object p1

    return-object p1
.end method
