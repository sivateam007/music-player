.class public final Lcom/example/musicplayer/AlbumBridge;
.super Ljava/lang/Object;
.source "AlbumBridge.java"


# static fields
.field private static controller:Landroidx/media3/session/MediaController;

.field private static future:Lcom/google/common/util/concurrent/ListenableFuture;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Lcom/google/common/util/concurrent/ListenableFuture<",
            "Landroidx/media3/session/MediaController;",
            ">;"
        }
    .end annotation
.end field

.field private static pendingIndex:I

.field private static pendingItems:Ljava/util/List;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/List<",
            "Landroidx/media3/common/MediaItem;",
            ">;"
        }
    .end annotation
.end field

.field private static pendingPosition:J


# direct methods
.method private constructor <init>()V
    .registers 1

    .line 25
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method

.method static synthetic access$000()Lcom/google/common/util/concurrent/ListenableFuture;
    .registers 1

    .line 17
    sget-object v0, Lcom/example/musicplayer/AlbumBridge;->future:Lcom/google/common/util/concurrent/ListenableFuture;

    return-object v0
.end method

.method static synthetic access$002(Lcom/google/common/util/concurrent/ListenableFuture;)Lcom/google/common/util/concurrent/ListenableFuture;
    .registers 1

    .line 17
    sput-object p0, Lcom/example/musicplayer/AlbumBridge;->future:Lcom/google/common/util/concurrent/ListenableFuture;

    return-object p0
.end method

.method static synthetic access$100()Landroidx/media3/session/MediaController;
    .registers 1

    .line 17
    sget-object v0, Lcom/example/musicplayer/AlbumBridge;->controller:Landroidx/media3/session/MediaController;

    return-object v0
.end method

.method static synthetic access$102(Landroidx/media3/session/MediaController;)Landroidx/media3/session/MediaController;
    .registers 1

    .line 17
    sput-object p0, Lcom/example/musicplayer/AlbumBridge;->controller:Landroidx/media3/session/MediaController;

    return-object p0
.end method

.method static synthetic access$200()Ljava/util/List;
    .registers 1

    .line 17
    sget-object v0, Lcom/example/musicplayer/AlbumBridge;->pendingItems:Ljava/util/List;

    return-object v0
.end method

.method static synthetic access$202(Ljava/util/List;)Ljava/util/List;
    .registers 1

    .line 17
    sput-object p0, Lcom/example/musicplayer/AlbumBridge;->pendingItems:Ljava/util/List;

    return-object p0
.end method

.method static synthetic access$300()I
    .registers 1

    .line 17
    sget v0, Lcom/example/musicplayer/AlbumBridge;->pendingIndex:I

    return v0
.end method

.method static synthetic access$400()J
    .registers 2

    .line 17
    sget-wide v0, Lcom/example/musicplayer/AlbumBridge;->pendingPosition:J

    return-wide v0
.end method

.method static synthetic access$500(Landroidx/media3/session/MediaController;Ljava/util/List;IJ)V
    .registers 5

    .line 17
    invoke-static {p0, p1, p2, p3, p4}, Lcom/example/musicplayer/AlbumBridge;->start(Landroidx/media3/session/MediaController;Ljava/util/List;IJ)V

    return-void
.end method

.method public static play(Landroid/content/Context;Ljava/util/List;I)V
    .registers 5
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Landroid/content/Context;",
            "Ljava/util/List<",
            "Lcom/example/musicplayer/AlbumOverlay$Track;",
            ">;I)V"
        }
    .end annotation

    const-wide/16 v0, 0x0

    .line 29
    invoke-static {p0, p1, p2, v0, v1}, Lcom/example/musicplayer/AlbumBridge;->play(Landroid/content/Context;Ljava/util/List;IJ)V

    return-void
.end method

.method public static play(Landroid/content/Context;Ljava/util/List;IJ)V
    .registers 10
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Landroid/content/Context;",
            "Ljava/util/List<",
            "Lcom/example/musicplayer/AlbumOverlay$Track;",
            ">;IJ)V"
        }
    .end annotation

    if-eqz p1, :cond_99

    .line 33
    invoke-interface {p1}, Ljava/util/List;->isEmpty()Z

    move-result v0

    if-eqz v0, :cond_a

    goto/16 :goto_99

    :cond_a
    if-gez p2, :cond_e

    const/4 p2, 0x0

    goto :goto_1a

    .line 36
    :cond_e
    invoke-interface {p1}, Ljava/util/List;->size()I

    move-result v0

    if-lt p2, v0, :cond_1a

    invoke-interface {p1}, Ljava/util/List;->size()I

    move-result p2

    add-int/lit8 p2, p2, -0x1

    :cond_1a
    :goto_1a
    const-wide/16 v0, 0x0

    cmp-long v2, p3, v0

    if-gez v2, :cond_21

    move-wide p3, v0

    .line 39
    :cond_21
    new-instance v0, Ljava/util/ArrayList;

    invoke-interface {p1}, Ljava/util/List;->size()I

    move-result v1

    invoke-direct {v0, v1}, Ljava/util/ArrayList;-><init>(I)V

    .line 40
    invoke-interface {p1}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object p1

    :goto_2e
    invoke-interface {p1}, Ljava/util/Iterator;->hasNext()Z

    move-result v1

    if-eqz v1, :cond_57

    invoke-interface {p1}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Lcom/example/musicplayer/AlbumOverlay$Track;

    .line 41
    new-instance v2, Landroidx/media3/common/MediaItem$Builder;

    invoke-direct {v2}, Landroidx/media3/common/MediaItem$Builder;-><init>()V

    iget-wide v3, v1, Lcom/example/musicplayer/AlbumOverlay$Track;->id:J

    .line 42
    invoke-static {v3, v4}, Ljava/lang/String;->valueOf(J)Ljava/lang/String;

    move-result-object v3

    invoke-virtual {v2, v3}, Landroidx/media3/common/MediaItem$Builder;->setMediaId(Ljava/lang/String;)Landroidx/media3/common/MediaItem$Builder;

    move-result-object v2

    iget-object v1, v1, Lcom/example/musicplayer/AlbumOverlay$Track;->uri:Landroid/net/Uri;

    .line 43
    invoke-virtual {v2, v1}, Landroidx/media3/common/MediaItem$Builder;->setUri(Landroid/net/Uri;)Landroidx/media3/common/MediaItem$Builder;

    move-result-object v1

    .line 44
    invoke-virtual {v1}, Landroidx/media3/common/MediaItem$Builder;->build()Landroidx/media3/common/MediaItem;

    move-result-object v1

    .line 41
    invoke-interface {v0, v1}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    goto :goto_2e

    .line 47
    :cond_57
    sget-object p1, Lcom/example/musicplayer/AlbumBridge;->controller:Landroidx/media3/session/MediaController;

    if-eqz p1, :cond_5f

    .line 48
    invoke-static {p1, v0, p2, p3, p4}, Lcom/example/musicplayer/AlbumBridge;->start(Landroidx/media3/session/MediaController;Ljava/util/List;IJ)V

    return-void

    .line 52
    :cond_5f
    sput-object v0, Lcom/example/musicplayer/AlbumBridge;->pendingItems:Ljava/util/List;

    .line 53
    sput p2, Lcom/example/musicplayer/AlbumBridge;->pendingIndex:I

    .line 54
    sput-wide p3, Lcom/example/musicplayer/AlbumBridge;->pendingPosition:J

    .line 55
    sget-object p1, Lcom/example/musicplayer/AlbumBridge;->future:Lcom/google/common/util/concurrent/ListenableFuture;

    if-eqz p1, :cond_6a

    goto :goto_99

    .line 59
    :cond_6a
    invoke-virtual {p0}, Landroid/content/Context;->getApplicationContext()Landroid/content/Context;

    move-result-object p1

    if-nez p1, :cond_71

    goto :goto_72

    :cond_71
    move-object p0, p1

    .line 64
    :goto_72
    :try_start_72
    new-instance p1, Landroidx/media3/session/SessionToken;

    new-instance p2, Landroid/content/ComponentName;

    const-string p3, "com.example.musicplayer.MusicService"

    invoke-direct {p2, p0, p3}, Landroid/content/ComponentName;-><init>(Landroid/content/Context;Ljava/lang/String;)V

    invoke-direct {p1, p0, p2}, Landroidx/media3/session/SessionToken;-><init>(Landroid/content/Context;Landroid/content/ComponentName;)V

    .line 66
    new-instance p2, Landroidx/media3/session/MediaController$Builder;

    invoke-direct {p2, p0, p1}, Landroidx/media3/session/MediaController$Builder;-><init>(Landroid/content/Context;Landroidx/media3/session/SessionToken;)V

    invoke-virtual {p2}, Landroidx/media3/session/MediaController$Builder;->buildAsync()Lcom/google/common/util/concurrent/ListenableFuture;

    move-result-object p0

    sput-object p0, Lcom/example/musicplayer/AlbumBridge;->future:Lcom/google/common/util/concurrent/ListenableFuture;
    :try_end_89
    .catchall {:try_start_72 .. :try_end_89} :catchall_96

    .line 72
    new-instance p1, Lcom/example/musicplayer/AlbumBridge$1;

    invoke-direct {p1}, Lcom/example/musicplayer/AlbumBridge$1;-><init>()V

    .line 93
    invoke-static {}, Lcom/google/common/util/concurrent/MoreExecutors;->directExecutor()Ljava/util/concurrent/Executor;

    move-result-object p2

    .line 72
    invoke-interface {p0, p1, p2}, Lcom/google/common/util/concurrent/ListenableFuture;->addListener(Ljava/lang/Runnable;Ljava/util/concurrent/Executor;)V

    return-void

    :catchall_96
    const/4 p0, 0x0

    .line 68
    sput-object p0, Lcom/example/musicplayer/AlbumBridge;->future:Lcom/google/common/util/concurrent/ListenableFuture;

    :cond_99
    :goto_99
    return-void
.end method

.method private static start(Landroidx/media3/session/MediaController;Ljava/util/List;IJ)V
    .registers 5
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Landroidx/media3/session/MediaController;",
            "Ljava/util/List<",
            "Landroidx/media3/common/MediaItem;",
            ">;IJ)V"
        }
    .end annotation

    .line 98
    :try_start_0
    invoke-virtual {p0, p1, p2, p3, p4}, Landroidx/media3/session/MediaController;->setMediaItems(Ljava/util/List;IJ)V

    .line 99
    invoke-virtual {p0}, Landroidx/media3/session/MediaController;->prepare()V

    .line 100
    invoke-virtual {p0}, Landroidx/media3/session/MediaController;->play()V
    :try_end_9
    .catchall {:try_start_0 .. :try_end_9} :catchall_9

    :catchall_9
    return-void
.end method
