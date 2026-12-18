.class Lcom/example/musicplayer/AlbumOverlay$2;
.super Ljava/lang/Object;
.source "AlbumOverlay.java"

# interfaces
.implements Landroid/view/View$OnClickListener;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/example/musicplayer/AlbumOverlay;->buildUi()V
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

    .line 311
    iput-object p1, p0, Lcom/example/musicplayer/AlbumOverlay$2;->this$0:Lcom/example/musicplayer/AlbumOverlay;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public onClick(Landroid/view/View;)V
    .registers 3

    .line 314
    iget-object p1, p0, Lcom/example/musicplayer/AlbumOverlay$2;->this$0:Lcom/example/musicplayer/AlbumOverlay;

    const/4 v0, 0x0

    # setter for: Lcom/example/musicplayer/AlbumOverlay;->currentAlbum:Lcom/example/musicplayer/AlbumOverlay$Album;
    invoke-static {p1, v0}, Lcom/example/musicplayer/AlbumOverlay;->access$102(Lcom/example/musicplayer/AlbumOverlay;Lcom/example/musicplayer/AlbumOverlay$Album;)Lcom/example/musicplayer/AlbumOverlay$Album;

    .line 315
    iget-object p1, p0, Lcom/example/musicplayer/AlbumOverlay$2;->this$0:Lcom/example/musicplayer/AlbumOverlay;

    # getter for: Lcom/example/musicplayer/AlbumOverlay;->detailParent:I
    invoke-static {p1}, Lcom/example/musicplayer/AlbumOverlay;->access$200(Lcom/example/musicplayer/AlbumOverlay;)I

    move-result p1

    const/4 v0, 0x3

    if-ne p1, v0, :cond_15

    .line 316
    iget-object p1, p0, Lcom/example/musicplayer/AlbumOverlay$2;->this$0:Lcom/example/musicplayer/AlbumOverlay;

    # invokes: Lcom/example/musicplayer/AlbumOverlay;->showArtists()V
    invoke-static {p1}, Lcom/example/musicplayer/AlbumOverlay;->access$300(Lcom/example/musicplayer/AlbumOverlay;)V

    return-void

    .line 317
    :cond_15
    iget-object p1, p0, Lcom/example/musicplayer/AlbumOverlay$2;->this$0:Lcom/example/musicplayer/AlbumOverlay;

    # getter for: Lcom/example/musicplayer/AlbumOverlay;->detailParent:I
    invoke-static {p1}, Lcom/example/musicplayer/AlbumOverlay;->access$200(Lcom/example/musicplayer/AlbumOverlay;)I

    move-result p1

    const/4 v0, 0x4

    if-ne p1, v0, :cond_24

    .line 318
    iget-object p1, p0, Lcom/example/musicplayer/AlbumOverlay$2;->this$0:Lcom/example/musicplayer/AlbumOverlay;

    # invokes: Lcom/example/musicplayer/AlbumOverlay;->showFolders()V
    invoke-static {p1}, Lcom/example/musicplayer/AlbumOverlay;->access$400(Lcom/example/musicplayer/AlbumOverlay;)V

    return-void

    .line 320
    :cond_24
    iget-object p1, p0, Lcom/example/musicplayer/AlbumOverlay$2;->this$0:Lcom/example/musicplayer/AlbumOverlay;

    # invokes: Lcom/example/musicplayer/AlbumOverlay;->showAlbums()V
    invoke-static {p1}, Lcom/example/musicplayer/AlbumOverlay;->access$500(Lcom/example/musicplayer/AlbumOverlay;)V

    return-void
.end method
