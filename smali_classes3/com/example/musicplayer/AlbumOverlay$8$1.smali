.class Lcom/example/musicplayer/AlbumOverlay$8$1;
.super Ljava/lang/Object;
.source "AlbumOverlay.java"

# interfaces
.implements Ljava/lang/Runnable;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/example/musicplayer/AlbumOverlay$8;->run()V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic this$1:Lcom/example/musicplayer/AlbumOverlay$8;

.field final synthetic val$loaded:Ljava/util/List;


# direct methods
.method constructor <init>(Lcom/example/musicplayer/AlbumOverlay$8;Ljava/util/List;)V
    .registers 3
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()V"
        }
    .end annotation

    .line 582
    iput-object p1, p0, Lcom/example/musicplayer/AlbumOverlay$8$1;->this$1:Lcom/example/musicplayer/AlbumOverlay$8;

    iput-object p2, p0, Lcom/example/musicplayer/AlbumOverlay$8$1;->val$loaded:Ljava/util/List;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public run()V
    .registers 4

    .line 585
    iget-object v0, p0, Lcom/example/musicplayer/AlbumOverlay$8$1;->this$1:Lcom/example/musicplayer/AlbumOverlay$8;

    iget-object v0, v0, Lcom/example/musicplayer/AlbumOverlay$8;->this$0:Lcom/example/musicplayer/AlbumOverlay;

    # getter for: Lcom/example/musicplayer/AlbumOverlay;->albums:Ljava/util/List;
    invoke-static {v0}, Lcom/example/musicplayer/AlbumOverlay;->access$1800(Lcom/example/musicplayer/AlbumOverlay;)Ljava/util/List;

    move-result-object v0

    invoke-interface {v0}, Ljava/util/List;->clear()V

    .line 586
    iget-object v0, p0, Lcom/example/musicplayer/AlbumOverlay$8$1;->this$1:Lcom/example/musicplayer/AlbumOverlay$8;

    iget-object v0, v0, Lcom/example/musicplayer/AlbumOverlay$8;->this$0:Lcom/example/musicplayer/AlbumOverlay;

    # getter for: Lcom/example/musicplayer/AlbumOverlay;->albums:Ljava/util/List;
    invoke-static {v0}, Lcom/example/musicplayer/AlbumOverlay;->access$1800(Lcom/example/musicplayer/AlbumOverlay;)Ljava/util/List;

    move-result-object v0

    iget-object v1, p0, Lcom/example/musicplayer/AlbumOverlay$8$1;->val$loaded:Ljava/util/List;

    invoke-interface {v0, v1}, Ljava/util/List;->addAll(Ljava/util/Collection;)Z

    .line 587
    iget-object v0, p0, Lcom/example/musicplayer/AlbumOverlay$8$1;->this$1:Lcom/example/musicplayer/AlbumOverlay$8;

    iget-object v0, v0, Lcom/example/musicplayer/AlbumOverlay$8;->this$0:Lcom/example/musicplayer/AlbumOverlay;

    # getter for: Lcom/example/musicplayer/AlbumOverlay;->tracks:Ljava/util/List;
    invoke-static {v0}, Lcom/example/musicplayer/AlbumOverlay;->access$1900(Lcom/example/musicplayer/AlbumOverlay;)Ljava/util/List;

    move-result-object v0

    invoke-interface {v0}, Ljava/util/List;->clear()V

    .line 588
    iget-object v0, p0, Lcom/example/musicplayer/AlbumOverlay$8$1;->this$1:Lcom/example/musicplayer/AlbumOverlay$8;

    iget-object v0, v0, Lcom/example/musicplayer/AlbumOverlay$8;->this$0:Lcom/example/musicplayer/AlbumOverlay;

    # getter for: Lcom/example/musicplayer/AlbumOverlay;->albums:Ljava/util/List;
    invoke-static {v0}, Lcom/example/musicplayer/AlbumOverlay;->access$1800(Lcom/example/musicplayer/AlbumOverlay;)Ljava/util/List;

    move-result-object v0

    invoke-interface {v0}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object v0

    :goto_2f
    invoke-interface {v0}, Ljava/util/Iterator;->hasNext()Z

    move-result v1

    if-eqz v1, :cond_49

    invoke-interface {v0}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Lcom/example/musicplayer/AlbumOverlay$Album;

    .line 589
    iget-object v2, p0, Lcom/example/musicplayer/AlbumOverlay$8$1;->this$1:Lcom/example/musicplayer/AlbumOverlay$8;

    iget-object v2, v2, Lcom/example/musicplayer/AlbumOverlay$8;->this$0:Lcom/example/musicplayer/AlbumOverlay;

    # getter for: Lcom/example/musicplayer/AlbumOverlay;->tracks:Ljava/util/List;
    invoke-static {v2}, Lcom/example/musicplayer/AlbumOverlay;->access$1900(Lcom/example/musicplayer/AlbumOverlay;)Ljava/util/List;

    move-result-object v2

    iget-object v1, v1, Lcom/example/musicplayer/AlbumOverlay$Album;->tracks:Ljava/util/List;

    invoke-interface {v2, v1}, Ljava/util/List;->addAll(Ljava/util/Collection;)Z

    goto :goto_2f

    .line 591
    :cond_49
    iget-object v0, p0, Lcom/example/musicplayer/AlbumOverlay$8$1;->this$1:Lcom/example/musicplayer/AlbumOverlay$8;

    iget-object v0, v0, Lcom/example/musicplayer/AlbumOverlay$8;->this$0:Lcom/example/musicplayer/AlbumOverlay;

    # invokes: Lcom/example/musicplayer/AlbumOverlay;->buildArtists()V
    invoke-static {v0}, Lcom/example/musicplayer/AlbumOverlay;->access$2000(Lcom/example/musicplayer/AlbumOverlay;)V

    .line 592
    iget-object v0, p0, Lcom/example/musicplayer/AlbumOverlay$8$1;->this$1:Lcom/example/musicplayer/AlbumOverlay$8;

    iget-object v0, v0, Lcom/example/musicplayer/AlbumOverlay$8;->this$0:Lcom/example/musicplayer/AlbumOverlay;

    # invokes: Lcom/example/musicplayer/AlbumOverlay;->buildFolders()V
    invoke-static {v0}, Lcom/example/musicplayer/AlbumOverlay;->access$2100(Lcom/example/musicplayer/AlbumOverlay;)V

    .line 593
    iget-object v0, p0, Lcom/example/musicplayer/AlbumOverlay$8$1;->this$1:Lcom/example/musicplayer/AlbumOverlay$8;

    iget-object v0, v0, Lcom/example/musicplayer/AlbumOverlay$8;->this$0:Lcom/example/musicplayer/AlbumOverlay;

    # invokes: Lcom/example/musicplayer/AlbumOverlay;->readBookmarks()V
    invoke-static {v0}, Lcom/example/musicplayer/AlbumOverlay;->access$2200(Lcom/example/musicplayer/AlbumOverlay;)V

    .line 594
    iget-object v0, p0, Lcom/example/musicplayer/AlbumOverlay$8$1;->this$1:Lcom/example/musicplayer/AlbumOverlay$8;

    iget-object v0, v0, Lcom/example/musicplayer/AlbumOverlay$8;->this$0:Lcom/example/musicplayer/AlbumOverlay;

    # invokes: Lcom/example/musicplayer/AlbumOverlay;->showAlbums()V
    invoke-static {v0}, Lcom/example/musicplayer/AlbumOverlay;->access$500(Lcom/example/musicplayer/AlbumOverlay;)V

    return-void
.end method
