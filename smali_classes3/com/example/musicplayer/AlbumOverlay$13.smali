.class Lcom/example/musicplayer/AlbumOverlay$13;
.super Ljava/lang/Object;
.source "AlbumOverlay.java"

# interfaces
.implements Ljava/lang/Runnable;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/example/musicplayer/AlbumOverlay;->requestArt(J)V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic this$0:Lcom/example/musicplayer/AlbumOverlay;

.field final synthetic val$key:J


# direct methods
.method constructor <init>(Lcom/example/musicplayer/AlbumOverlay;J)V
    .registers 4
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()V"
        }
    .end annotation

    .line 899
    iput-object p1, p0, Lcom/example/musicplayer/AlbumOverlay$13;->this$0:Lcom/example/musicplayer/AlbumOverlay;

    iput-wide p2, p0, Lcom/example/musicplayer/AlbumOverlay$13;->val$key:J

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public run()V
    .registers 6

    const/4 v0, 0x0

    .line 904
    :try_start_1
    iget-object v1, p0, Lcom/example/musicplayer/AlbumOverlay$13;->this$0:Lcom/example/musicplayer/AlbumOverlay;

    invoke-virtual {v1}, Lcom/example/musicplayer/AlbumOverlay;->getContext()Landroid/content/Context;

    move-result-object v1

    invoke-virtual {v1}, Landroid/content/Context;->getContentResolver()Landroid/content/ContentResolver;

    move-result-object v1

    .line 905
    const-string v2, "content://media/external/audio/albumart"

    .line 906
    invoke-static {v2}, Landroid/net/Uri;->parse(Ljava/lang/String;)Landroid/net/Uri;

    move-result-object v2

    iget-wide v3, p0, Lcom/example/musicplayer/AlbumOverlay$13;->val$key:J

    .line 905
    invoke-static {v2, v3, v4}, Landroid/content/ContentUris;->withAppendedId(Landroid/net/Uri;J)Landroid/net/Uri;

    move-result-object v2

    .line 907
    sget v3, Landroid/os/Build$VERSION;->SDK_INT:I

    const/16 v4, 0x1d

    if-lt v3, v4, :cond_29

    .line 908
    new-instance v3, Landroid/util/Size;

    const/16 v4, 0x100

    invoke-direct {v3, v4, v4}, Landroid/util/Size;-><init>(II)V

    invoke-virtual {v1, v2, v3, v0}, Landroid/content/ContentResolver;->loadThumbnail(Landroid/net/Uri;Landroid/util/Size;Landroid/os/CancellationSignal;)Landroid/graphics/Bitmap;

    move-result-object v0

    goto :goto_2d

    .line 910
    :cond_29
    invoke-static {v1, v2}, Landroid/provider/MediaStore$Images$Media;->getBitmap(Landroid/content/ContentResolver;Landroid/net/Uri;)Landroid/graphics/Bitmap;

    move-result-object v0
    :try_end_2d
    .catchall {:try_start_1 .. :try_end_2d} :catchall_2d

    .line 915
    :catchall_2d
    :goto_2d
    iget-object v1, p0, Lcom/example/musicplayer/AlbumOverlay$13;->this$0:Lcom/example/musicplayer/AlbumOverlay;

    # getter for: Lcom/example/musicplayer/AlbumOverlay;->artCache:Ljava/util/HashMap;
    invoke-static {v1}, Lcom/example/musicplayer/AlbumOverlay;->access$2400(Lcom/example/musicplayer/AlbumOverlay;)Ljava/util/HashMap;

    move-result-object v1

    monitor-enter v1

    .line 916
    :try_start_34
    iget-object v2, p0, Lcom/example/musicplayer/AlbumOverlay$13;->this$0:Lcom/example/musicplayer/AlbumOverlay;

    # getter for: Lcom/example/musicplayer/AlbumOverlay;->artPending:Ljava/util/HashSet;
    invoke-static {v2}, Lcom/example/musicplayer/AlbumOverlay;->access$2500(Lcom/example/musicplayer/AlbumOverlay;)Ljava/util/HashSet;

    move-result-object v2

    iget-wide v3, p0, Lcom/example/musicplayer/AlbumOverlay$13;->val$key:J

    invoke-static {v3, v4}, Ljava/lang/Long;->valueOf(J)Ljava/lang/Long;

    move-result-object v3

    invoke-virtual {v2, v3}, Ljava/util/HashSet;->remove(Ljava/lang/Object;)Z

    .line 917
    iget-object v2, p0, Lcom/example/musicplayer/AlbumOverlay$13;->this$0:Lcom/example/musicplayer/AlbumOverlay;

    # getter for: Lcom/example/musicplayer/AlbumOverlay;->artCache:Ljava/util/HashMap;
    invoke-static {v2}, Lcom/example/musicplayer/AlbumOverlay;->access$2400(Lcom/example/musicplayer/AlbumOverlay;)Ljava/util/HashMap;

    move-result-object v2

    iget-wide v3, p0, Lcom/example/musicplayer/AlbumOverlay$13;->val$key:J

    invoke-static {v3, v4}, Ljava/lang/Long;->valueOf(J)Ljava/lang/Long;

    move-result-object v3

    invoke-virtual {v2, v3, v0}, Ljava/util/HashMap;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 918
    monitor-exit v1
    :try_end_53
    .catchall {:try_start_34 .. :try_end_53} :catchall_60

    if-eqz v0, :cond_5f

    .line 920
    iget-object v0, p0, Lcom/example/musicplayer/AlbumOverlay$13;->this$0:Lcom/example/musicplayer/AlbumOverlay;

    new-instance v1, Lcom/example/musicplayer/AlbumOverlay$13$1;

    invoke-direct {v1, p0}, Lcom/example/musicplayer/AlbumOverlay$13$1;-><init>(Lcom/example/musicplayer/AlbumOverlay$13;)V

    # invokes: Lcom/example/musicplayer/AlbumOverlay;->ui(Ljava/lang/Runnable;)V
    invoke-static {v0, v1}, Lcom/example/musicplayer/AlbumOverlay;->access$2300(Lcom/example/musicplayer/AlbumOverlay;Ljava/lang/Runnable;)V

    :cond_5f
    return-void

    :catchall_60
    move-exception v0

    .line 918
    :try_start_61
    monitor-exit v1
    :try_end_62
    .catchall {:try_start_61 .. :try_end_62} :catchall_60

    throw v0
.end method
