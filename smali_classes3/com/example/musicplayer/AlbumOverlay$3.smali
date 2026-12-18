.class Lcom/example/musicplayer/AlbumOverlay$3;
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

    .line 341
    iput-object p1, p0, Lcom/example/musicplayer/AlbumOverlay$3;->this$0:Lcom/example/musicplayer/AlbumOverlay;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public onClick(Landroid/view/View;)V
    .registers 4

    .line 344
    iget-object p1, p0, Lcom/example/musicplayer/AlbumOverlay$3;->this$0:Lcom/example/musicplayer/AlbumOverlay;

    # invokes: Lcom/example/musicplayer/AlbumOverlay;->currentlyShownTracks()Ljava/util/List;
    invoke-static {p1}, Lcom/example/musicplayer/AlbumOverlay;->access$600(Lcom/example/musicplayer/AlbumOverlay;)Ljava/util/List;

    move-result-object p1

    .line 345
    invoke-interface {p1}, Ljava/util/List;->isEmpty()Z

    move-result v0

    if-nez v0, :cond_16

    .line 346
    iget-object v0, p0, Lcom/example/musicplayer/AlbumOverlay$3;->this$0:Lcom/example/musicplayer/AlbumOverlay;

    invoke-virtual {v0}, Lcom/example/musicplayer/AlbumOverlay;->getContext()Landroid/content/Context;

    move-result-object v0

    const/4 v1, 0x0

    invoke-static {v0, p1, v1}, Lcom/example/musicplayer/AlbumBridge;->play(Landroid/content/Context;Ljava/util/List;I)V

    :cond_16
    return-void
.end method
