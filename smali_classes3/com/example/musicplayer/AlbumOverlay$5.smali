.class Lcom/example/musicplayer/AlbumOverlay$5;
.super Ljava/lang/Object;
.source "AlbumOverlay.java"

# interfaces
.implements Landroid/view/View$OnClickListener;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/example/musicplayer/AlbumOverlay;->makeTabLabel(Landroid/widget/LinearLayout;Ljava/lang/String;I)Landroid/widget/TextView;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic this$0:Lcom/example/musicplayer/AlbumOverlay;

.field final synthetic val$tabMode:I


# direct methods
.method constructor <init>(Lcom/example/musicplayer/AlbumOverlay;I)V
    .registers 3
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()V"
        }
    .end annotation

    .line 422
    iput-object p1, p0, Lcom/example/musicplayer/AlbumOverlay$5;->this$0:Lcom/example/musicplayer/AlbumOverlay;

    iput p2, p0, Lcom/example/musicplayer/AlbumOverlay$5;->val$tabMode:I

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public onClick(Landroid/view/View;)V
    .registers 3

    .line 425
    iget-object p1, p0, Lcom/example/musicplayer/AlbumOverlay$5;->this$0:Lcom/example/musicplayer/AlbumOverlay;

    const/4 v0, 0x0

    # setter for: Lcom/example/musicplayer/AlbumOverlay;->currentAlbum:Lcom/example/musicplayer/AlbumOverlay$Album;
    invoke-static {p1, v0}, Lcom/example/musicplayer/AlbumOverlay;->access$102(Lcom/example/musicplayer/AlbumOverlay;Lcom/example/musicplayer/AlbumOverlay$Album;)Lcom/example/musicplayer/AlbumOverlay$Album;

    .line 426
    iget p1, p0, Lcom/example/musicplayer/AlbumOverlay$5;->val$tabMode:I

    const/4 v0, 0x2

    if-ne p1, v0, :cond_11

    .line 427
    iget-object p1, p0, Lcom/example/musicplayer/AlbumOverlay$5;->this$0:Lcom/example/musicplayer/AlbumOverlay;

    # invokes: Lcom/example/musicplayer/AlbumOverlay;->showBookmarks()V
    invoke-static {p1}, Lcom/example/musicplayer/AlbumOverlay;->access$900(Lcom/example/musicplayer/AlbumOverlay;)V

    return-void

    :cond_11
    const/4 v0, 0x3

    if-ne p1, v0, :cond_1a

    .line 429
    iget-object p1, p0, Lcom/example/musicplayer/AlbumOverlay$5;->this$0:Lcom/example/musicplayer/AlbumOverlay;

    # invokes: Lcom/example/musicplayer/AlbumOverlay;->showArtists()V
    invoke-static {p1}, Lcom/example/musicplayer/AlbumOverlay;->access$300(Lcom/example/musicplayer/AlbumOverlay;)V

    return-void

    :cond_1a
    const/4 v0, 0x4

    if-ne p1, v0, :cond_23

    .line 431
    iget-object p1, p0, Lcom/example/musicplayer/AlbumOverlay$5;->this$0:Lcom/example/musicplayer/AlbumOverlay;

    # invokes: Lcom/example/musicplayer/AlbumOverlay;->showFolders()V
    invoke-static {p1}, Lcom/example/musicplayer/AlbumOverlay;->access$400(Lcom/example/musicplayer/AlbumOverlay;)V

    return-void

    .line 433
    :cond_23
    iget-object p1, p0, Lcom/example/musicplayer/AlbumOverlay$5;->this$0:Lcom/example/musicplayer/AlbumOverlay;

    # invokes: Lcom/example/musicplayer/AlbumOverlay;->showAlbums()V
    invoke-static {p1}, Lcom/example/musicplayer/AlbumOverlay;->access$500(Lcom/example/musicplayer/AlbumOverlay;)V

    return-void
.end method
