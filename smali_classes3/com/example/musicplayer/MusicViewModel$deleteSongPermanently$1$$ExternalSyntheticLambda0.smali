.class public final synthetic Lcom/example/musicplayer/MusicViewModel$deleteSongPermanently$1$$ExternalSyntheticLambda0;
.super Ljava/lang/Object;
.source "D8$$SyntheticClass"

# interfaces
.implements Lkotlin/jvm/functions/Function1;


# instance fields
.field public final synthetic f$0:Lcom/example/musicplayer/Song;


# direct methods
.method public synthetic constructor <init>(Lcom/example/musicplayer/Song;)V
    .registers 2

    .line 0
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-object p1, p0, Lcom/example/musicplayer/MusicViewModel$deleteSongPermanently$1$$ExternalSyntheticLambda0;->f$0:Lcom/example/musicplayer/Song;

    return-void
.end method


# virtual methods
.method public final invoke(Ljava/lang/Object;)Ljava/lang/Object;
    .registers 3

    .line 0
    iget-object v0, p0, Lcom/example/musicplayer/MusicViewModel$deleteSongPermanently$1$$ExternalSyntheticLambda0;->f$0:Lcom/example/musicplayer/Song;

    check-cast p1, Lcom/example/musicplayer/Song;

    invoke-static {v0, p1}, Lcom/example/musicplayer/MusicViewModel$deleteSongPermanently$1;->invokeSuspend$lambda$0(Lcom/example/musicplayer/Song;Lcom/example/musicplayer/Song;)Z

    move-result p1

    invoke-static {p1}, Ljava/lang/Boolean;->valueOf(Z)Ljava/lang/Boolean;

    move-result-object p1

    return-object p1
.end method
