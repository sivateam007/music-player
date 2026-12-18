.class public final synthetic Lcom/example/musicplayer/MusicViewModel$$ExternalSyntheticLambda2;
.super Ljava/lang/Object;
.source "D8$$SyntheticClass"

# interfaces
.implements Lkotlin/jvm/functions/Function1;


# instance fields
.field public final synthetic f$0:Lcom/example/musicplayer/Playlist;


# direct methods
.method public synthetic constructor <init>(Lcom/example/musicplayer/Playlist;)V
    .registers 2

    .line 0
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-object p1, p0, Lcom/example/musicplayer/MusicViewModel$$ExternalSyntheticLambda2;->f$0:Lcom/example/musicplayer/Playlist;

    return-void
.end method


# virtual methods
.method public final invoke(Ljava/lang/Object;)Ljava/lang/Object;
    .registers 3

    .line 0
    iget-object v0, p0, Lcom/example/musicplayer/MusicViewModel$$ExternalSyntheticLambda2;->f$0:Lcom/example/musicplayer/Playlist;

    check-cast p1, Lcom/example/musicplayer/Playlist;

    invoke-static {v0, p1}, Lcom/example/musicplayer/MusicViewModel;->deletePlaylist$lambda$18(Lcom/example/musicplayer/Playlist;Lcom/example/musicplayer/Playlist;)Z

    move-result p1

    invoke-static {p1}, Ljava/lang/Boolean;->valueOf(Z)Ljava/lang/Boolean;

    move-result-object p1

    return-object p1
.end method
