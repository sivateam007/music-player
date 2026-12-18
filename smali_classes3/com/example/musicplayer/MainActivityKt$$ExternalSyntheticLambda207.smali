.class public final synthetic Lcom/example/musicplayer/MainActivityKt$$ExternalSyntheticLambda207;
.super Ljava/lang/Object;
.source "D8$$SyntheticClass"

# interfaces
.implements Lkotlin/jvm/functions/Function0;


# instance fields
.field public final synthetic f$0:Lcom/example/musicplayer/MusicViewModel;

.field public final synthetic f$1:Lcom/example/musicplayer/SortMode;

.field public final synthetic f$2:Landroidx/compose/runtime/MutableState;


# direct methods
.method public synthetic constructor <init>(Lcom/example/musicplayer/MusicViewModel;Lcom/example/musicplayer/SortMode;Landroidx/compose/runtime/MutableState;)V
    .registers 4

    .line 0
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-object p1, p0, Lcom/example/musicplayer/MainActivityKt$$ExternalSyntheticLambda207;->f$0:Lcom/example/musicplayer/MusicViewModel;

    iput-object p2, p0, Lcom/example/musicplayer/MainActivityKt$$ExternalSyntheticLambda207;->f$1:Lcom/example/musicplayer/SortMode;

    iput-object p3, p0, Lcom/example/musicplayer/MainActivityKt$$ExternalSyntheticLambda207;->f$2:Landroidx/compose/runtime/MutableState;

    return-void
.end method


# virtual methods
.method public final invoke()Ljava/lang/Object;
    .registers 4

    .line 0
    iget-object v0, p0, Lcom/example/musicplayer/MainActivityKt$$ExternalSyntheticLambda207;->f$0:Lcom/example/musicplayer/MusicViewModel;

    iget-object v1, p0, Lcom/example/musicplayer/MainActivityKt$$ExternalSyntheticLambda207;->f$1:Lcom/example/musicplayer/SortMode;

    iget-object v2, p0, Lcom/example/musicplayer/MainActivityKt$$ExternalSyntheticLambda207;->f$2:Landroidx/compose/runtime/MutableState;

    invoke-static {v0, v1, v2}, Lcom/example/musicplayer/MainActivityKt;->MusicApp$lambda$362$lambda$361$lambda$360$lambda$348$lambda$347$lambda$346$lambda$345$lambda$343$lambda$342(Lcom/example/musicplayer/MusicViewModel;Lcom/example/musicplayer/SortMode;Landroidx/compose/runtime/MutableState;)Lkotlin/Unit;

    move-result-object v0

    return-object v0
.end method
