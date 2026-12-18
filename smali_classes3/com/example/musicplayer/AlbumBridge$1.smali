.class Lcom/example/musicplayer/AlbumBridge$1;
.super Ljava/lang/Object;
.source "AlbumBridge.java"

# interfaces
.implements Ljava/lang/Runnable;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/example/musicplayer/AlbumBridge;->play(Landroid/content/Context;Ljava/util/List;IJ)V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# direct methods
.method constructor <init>()V
    .registers 1

    .line 72
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public run()V
    .registers 6

    const/4 v0, 0x0

    .line 77
    :try_start_1
    # getter for: Lcom/example/musicplayer/AlbumBridge;->future:Lcom/google/common/util/concurrent/ListenableFuture;
    invoke-static {}, Lcom/example/musicplayer/AlbumBridge;->access$000()Lcom/google/common/util/concurrent/ListenableFuture;

    move-result-object v1

    invoke-interface {v1}, Lcom/google/common/util/concurrent/ListenableFuture;->get()Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Landroidx/media3/session/MediaController;
    :try_end_b
    .catchall {:try_start_1 .. :try_end_b} :catchall_c

    goto :goto_d

    :catchall_c
    move-object v1, v0

    :goto_d
    if-nez v1, :cond_13

    .line 81
    # setter for: Lcom/example/musicplayer/AlbumBridge;->future:Lcom/google/common/util/concurrent/ListenableFuture;
    invoke-static {v0}, Lcom/example/musicplayer/AlbumBridge;->access$002(Lcom/google/common/util/concurrent/ListenableFuture;)Lcom/google/common/util/concurrent/ListenableFuture;

    return-void

    .line 84
    :cond_13
    # setter for: Lcom/example/musicplayer/AlbumBridge;->controller:Landroidx/media3/session/MediaController;
    invoke-static {v1}, Lcom/example/musicplayer/AlbumBridge;->access$102(Landroidx/media3/session/MediaController;)Landroidx/media3/session/MediaController;

    .line 85
    # getter for: Lcom/example/musicplayer/AlbumBridge;->pendingItems:Ljava/util/List;
    invoke-static {}, Lcom/example/musicplayer/AlbumBridge;->access$200()Ljava/util/List;

    move-result-object v1

    .line 86
    # getter for: Lcom/example/musicplayer/AlbumBridge;->pendingIndex:I
    invoke-static {}, Lcom/example/musicplayer/AlbumBridge;->access$300()I

    move-result v2

    .line 87
    # getter for: Lcom/example/musicplayer/AlbumBridge;->pendingPosition:J
    invoke-static {}, Lcom/example/musicplayer/AlbumBridge;->access$400()J

    move-result-wide v3

    .line 88
    # setter for: Lcom/example/musicplayer/AlbumBridge;->pendingItems:Ljava/util/List;
    invoke-static {v0}, Lcom/example/musicplayer/AlbumBridge;->access$202(Ljava/util/List;)Ljava/util/List;

    if-eqz v1, :cond_2e

    .line 90
    # getter for: Lcom/example/musicplayer/AlbumBridge;->controller:Landroidx/media3/session/MediaController;
    invoke-static {}, Lcom/example/musicplayer/AlbumBridge;->access$100()Landroidx/media3/session/MediaController;

    move-result-object v0

    # invokes: Lcom/example/musicplayer/AlbumBridge;->start(Landroidx/media3/session/MediaController;Ljava/util/List;IJ)V
    invoke-static {v0, v1, v2, v3, v4}, Lcom/example/musicplayer/AlbumBridge;->access$500(Landroidx/media3/session/MediaController;Ljava/util/List;IJ)V

    :cond_2e
    return-void
.end method
