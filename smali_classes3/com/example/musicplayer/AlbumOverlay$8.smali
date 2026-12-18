.class Lcom/example/musicplayer/AlbumOverlay$8;
.super Ljava/lang/Object;
.source "AlbumOverlay.java"

# interfaces
.implements Ljava/lang/Runnable;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/example/musicplayer/AlbumOverlay;->loadLibrary()V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic this$0:Lcom/example/musicplayer/AlbumOverlay;


# direct methods
.method constructor <init>(Lcom/example/musicplayer/AlbumOverlay;)V
    .registers 2

    .line 578
    iput-object p1, p0, Lcom/example/musicplayer/AlbumOverlay$8;->this$0:Lcom/example/musicplayer/AlbumOverlay;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public run()V
    .registers 4

    .line 581
    iget-object v0, p0, Lcom/example/musicplayer/AlbumOverlay$8;->this$0:Lcom/example/musicplayer/AlbumOverlay;

    # invokes: Lcom/example/musicplayer/AlbumOverlay;->queryAlbums()Ljava/util/List;
    invoke-static {v0}, Lcom/example/musicplayer/AlbumOverlay;->access$1700(Lcom/example/musicplayer/AlbumOverlay;)Ljava/util/List;

    move-result-object v0

    .line 582
    iget-object v1, p0, Lcom/example/musicplayer/AlbumOverlay$8;->this$0:Lcom/example/musicplayer/AlbumOverlay;

    new-instance v2, Lcom/example/musicplayer/AlbumOverlay$8$1;

    invoke-direct {v2, p0, v0}, Lcom/example/musicplayer/AlbumOverlay$8$1;-><init>(Lcom/example/musicplayer/AlbumOverlay$8;Ljava/util/List;)V

    # invokes: Lcom/example/musicplayer/AlbumOverlay;->ui(Ljava/lang/Runnable;)V
    invoke-static {v1, v2}, Lcom/example/musicplayer/AlbumOverlay;->access$2300(Lcom/example/musicplayer/AlbumOverlay;Ljava/lang/Runnable;)V

    return-void
.end method
