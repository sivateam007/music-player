.class public final synthetic Lcom/example/musicplayer/MainActivityKt$$ExternalSyntheticLambda242;
.super Ljava/lang/Object;
.source "D8$$SyntheticClass"

# interfaces
.implements Lkotlin/jvm/functions/Function1;


# instance fields
.field public final synthetic f$0:Lcom/example/musicplayer/MusicViewModel;

.field public final synthetic f$1:Lcom/example/musicplayer/Playlist;


# direct methods
.method public synthetic constructor <init>(Lcom/example/musicplayer/MusicViewModel;Lcom/example/musicplayer/Playlist;)V
    .registers 3

    .line 0
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-object p1, p0, Lcom/example/musicplayer/MainActivityKt$$ExternalSyntheticLambda242;->f$0:Lcom/example/musicplayer/MusicViewModel;

    iput-object p2, p0, Lcom/example/musicplayer/MainActivityKt$$ExternalSyntheticLambda242;->f$1:Lcom/example/musicplayer/Playlist;

    return-void
.end method


# virtual methods
.method public final invoke(Ljava/lang/Object;)Ljava/lang/Object;
    .registers 4

    .line 0
    iget-object v0, p0, Lcom/example/musicplayer/MainActivityKt$$ExternalSyntheticLambda242;->f$0:Lcom/example/musicplayer/MusicViewModel;

    iget-object v1, p0, Lcom/example/musicplayer/MainActivityKt$$ExternalSyntheticLambda242;->f$1:Lcom/example/musicplayer/Playlist;

    check-cast p1, Lcom/example/musicplayer/Song;

    invoke-static {v0, v1, p1}, Lcom/example/musicplayer/MainActivityKt;->MusicApp$lambda$519$lambda$518$lambda$426$lambda$425(Lcom/example/musicplayer/MusicViewModel;Lcom/example/musicplayer/Playlist;Lcom/example/musicplayer/Song;)Lkotlin/Unit;

    move-result-object p1

    return-object p1
.end method
