.class Lcom/example/musicplayer/AlbumOverlay$13$1;
.super Ljava/lang/Object;
.source "AlbumOverlay.java"

# interfaces
.implements Ljava/lang/Runnable;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/example/musicplayer/AlbumOverlay$13;->run()V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic this$1:Lcom/example/musicplayer/AlbumOverlay$13;


# direct methods
.method constructor <init>(Lcom/example/musicplayer/AlbumOverlay$13;)V
    .registers 2

    .line 920
    iput-object p1, p0, Lcom/example/musicplayer/AlbumOverlay$13$1;->this$1:Lcom/example/musicplayer/AlbumOverlay$13;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public run()V
    .registers 2

    .line 923
    iget-object v0, p0, Lcom/example/musicplayer/AlbumOverlay$13$1;->this$1:Lcom/example/musicplayer/AlbumOverlay$13;

    iget-object v0, v0, Lcom/example/musicplayer/AlbumOverlay$13;->this$0:Lcom/example/musicplayer/AlbumOverlay;

    # getter for: Lcom/example/musicplayer/AlbumOverlay;->list:Landroid/widget/ListView;
    invoke-static {v0}, Lcom/example/musicplayer/AlbumOverlay;->access$2600(Lcom/example/musicplayer/AlbumOverlay;)Landroid/widget/ListView;

    move-result-object v0

    if-eqz v0, :cond_23

    iget-object v0, p0, Lcom/example/musicplayer/AlbumOverlay$13$1;->this$1:Lcom/example/musicplayer/AlbumOverlay$13;

    iget-object v0, v0, Lcom/example/musicplayer/AlbumOverlay$13;->this$0:Lcom/example/musicplayer/AlbumOverlay;

    # getter for: Lcom/example/musicplayer/AlbumOverlay;->list:Landroid/widget/ListView;
    invoke-static {v0}, Lcom/example/musicplayer/AlbumOverlay;->access$2600(Lcom/example/musicplayer/AlbumOverlay;)Landroid/widget/ListView;

    move-result-object v0

    invoke-virtual {v0}, Landroid/widget/ListView;->getAdapter()Landroid/widget/ListAdapter;

    move-result-object v0

    if-eqz v0, :cond_23

    .line 924
    iget-object v0, p0, Lcom/example/musicplayer/AlbumOverlay$13$1;->this$1:Lcom/example/musicplayer/AlbumOverlay$13;

    iget-object v0, v0, Lcom/example/musicplayer/AlbumOverlay$13;->this$0:Lcom/example/musicplayer/AlbumOverlay;

    # getter for: Lcom/example/musicplayer/AlbumOverlay;->list:Landroid/widget/ListView;
    invoke-static {v0}, Lcom/example/musicplayer/AlbumOverlay;->access$2600(Lcom/example/musicplayer/AlbumOverlay;)Landroid/widget/ListView;

    move-result-object v0

    invoke-virtual {v0}, Landroid/widget/ListView;->invalidateViews()V

    :cond_23
    return-void
.end method
