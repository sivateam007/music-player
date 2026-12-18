.class final Landroidx/media3/transformer/ExoPlayerAssetLoader$PlayerListener;
.super Ljava/lang/Object;
.source "ExoPlayerAssetLoader.java"

# interfaces
.implements Landroidx/media3/common/Player$Listener;


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Landroidx/media3/transformer/ExoPlayerAssetLoader;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x12
    name = "PlayerListener"
.end annotation


# instance fields
.field private final assetLoaderListener:Landroidx/media3/transformer/AssetLoader$Listener;

.field final synthetic this$0:Landroidx/media3/transformer/ExoPlayerAssetLoader;


# direct methods
.method public constructor <init>(Landroidx/media3/transformer/ExoPlayerAssetLoader;Landroidx/media3/transformer/AssetLoader$Listener;)V
    .registers 3

    .line 302
    iput-object p1, p0, Landroidx/media3/transformer/ExoPlayerAssetLoader$PlayerListener;->this$0:Landroidx/media3/transformer/ExoPlayerAssetLoader;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 303
    iput-object p2, p0, Landroidx/media3/transformer/ExoPlayerAssetLoader$PlayerListener;->assetLoaderListener:Landroidx/media3/transformer/AssetLoader$Listener;

    return-void
.end method


# virtual methods
.method public onPlayerError(Landroidx/media3/common/PlaybackException;)V
    .registers 5

    .line 366
    sget-object v0, Landroidx/media3/transformer/ExportException;->NAME_TO_ERROR_CODE:Lcom/google/common/collect/ImmutableBiMap;

    .line 369
    invoke-virtual {p1}, Landroidx/media3/common/PlaybackException;->getErrorCodeName()Ljava/lang/String;

    move-result-object v1

    const/16 v2, 0x3e8

    invoke-static {v2}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v2

    .line 368
    invoke-virtual {v0, v1, v2}, Lcom/google/common/collect/ImmutableBiMap;->getOrDefault(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Ljava/lang/Integer;

    .line 367
    invoke-static {v0}, Landroidx/media3/common/util/Assertions;->checkNotNull(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Ljava/lang/Integer;

    invoke-virtual {v0}, Ljava/lang/Integer;->intValue()I

    move-result v0

    .line 370
    iget-object v1, p0, Landroidx/media3/transformer/ExoPlayerAssetLoader$PlayerListener;->assetLoaderListener:Landroidx/media3/transformer/AssetLoader$Listener;

    invoke-static {p1, v0}, Landroidx/media3/transformer/ExportException;->createForAssetLoader(Ljava/lang/Throwable;I)Landroidx/media3/transformer/ExportException;

    move-result-object p1

    invoke-interface {v1, p1}, Landroidx/media3/transformer/AssetLoader$Listener;->onError(Landroidx/media3/transformer/ExportException;)V

    return-void
.end method

.method public onTimelineChanged(Landroidx/media3/common/Timeline;I)V
    .registers 7

    .line 309
    :try_start_0
    iget-object p2, p0, Landroidx/media3/transformer/ExoPlayerAssetLoader$PlayerListener;->this$0:Landroidx/media3/transformer/ExoPlayerAssetLoader;

    # getter for: Landroidx/media3/transformer/ExoPlayerAssetLoader;->progressState:I
    invoke-static {p2}, Landroidx/media3/transformer/ExoPlayerAssetLoader;->access$100(Landroidx/media3/transformer/ExoPlayerAssetLoader;)I

    move-result p2

    const/4 v0, 0x1

    if-eq p2, v0, :cond_a

    goto :goto_38

    .line 312
    :cond_a
    new-instance p2, Landroidx/media3/common/Timeline$Window;

    invoke-direct {p2}, Landroidx/media3/common/Timeline$Window;-><init>()V

    const/4 v0, 0x0

    .line 313
    invoke-virtual {p1, v0, p2}, Landroidx/media3/common/Timeline;->getWindow(ILandroidx/media3/common/Timeline$Window;)Landroidx/media3/common/Timeline$Window;

    .line 314
    iget-boolean p1, p2, Landroidx/media3/common/Timeline$Window;->isPlaceholder:Z

    if-nez p1, :cond_38

    .line 315
    iget-wide v0, p2, Landroidx/media3/common/Timeline$Window;->durationUs:J

    .line 319
    iget-object p1, p0, Landroidx/media3/transformer/ExoPlayerAssetLoader$PlayerListener;->this$0:Landroidx/media3/transformer/ExoPlayerAssetLoader;

    const-wide/16 v2, 0x0

    cmp-long v2, v0, v2

    if-lez v2, :cond_2d

    const-wide v2, -0x7fffffffffffffffL    # -4.9E-324

    cmp-long v0, v0, v2

    if-nez v0, :cond_2b

    goto :goto_2d

    :cond_2b
    const/4 v0, 0x2

    goto :goto_2e

    :cond_2d
    :goto_2d
    const/4 v0, 0x3

    :goto_2e
    # setter for: Landroidx/media3/transformer/ExoPlayerAssetLoader;->progressState:I
    invoke-static {p1, v0}, Landroidx/media3/transformer/ExoPlayerAssetLoader;->access$102(Landroidx/media3/transformer/ExoPlayerAssetLoader;I)I

    .line 323
    iget-object p1, p0, Landroidx/media3/transformer/ExoPlayerAssetLoader$PlayerListener;->assetLoaderListener:Landroidx/media3/transformer/AssetLoader$Listener;

    iget-wide v0, p2, Landroidx/media3/common/Timeline$Window;->durationUs:J

    invoke-interface {p1, v0, v1}, Landroidx/media3/transformer/AssetLoader$Listener;->onDurationUs(J)V
    :try_end_38
    .catch Ljava/lang/RuntimeException; {:try_start_0 .. :try_end_38} :catch_39

    :cond_38
    :goto_38
    return-void

    :catch_39
    move-exception p1

    .line 326
    iget-object p2, p0, Landroidx/media3/transformer/ExoPlayerAssetLoader$PlayerListener;->assetLoaderListener:Landroidx/media3/transformer/AssetLoader$Listener;

    const/16 v0, 0x3e8

    .line 327
    invoke-static {p1, v0}, Landroidx/media3/transformer/ExportException;->createForAssetLoader(Ljava/lang/Throwable;I)Landroidx/media3/transformer/ExportException;

    move-result-object p1

    .line 326
    invoke-interface {p2, p1}, Landroidx/media3/transformer/AssetLoader$Listener;->onError(Landroidx/media3/transformer/ExportException;)V

    return-void
.end method

.method public onTracksChanged(Landroidx/media3/common/Tracks;)V
    .registers 4

    const/4 v0, 0x1

    .line 335
    :try_start_1
    invoke-virtual {p1, v0}, Landroidx/media3/common/Tracks;->isTypeSelected(I)Z

    move-result v0

    const/4 v1, 0x2

    .line 338
    invoke-virtual {p1, v1}, Landroidx/media3/common/Tracks;->isTypeSelected(I)Z

    move-result v1

    if-eqz v1, :cond_e

    add-int/lit8 v0, v0, 0x1

    .line 342
    :cond_e
    # invokes: Landroidx/media3/transformer/ExoPlayerAssetLoader;->maybeWarnUnsupportedTrackTypes(Landroidx/media3/common/Tracks;)V
    invoke-static {p1}, Landroidx/media3/transformer/ExoPlayerAssetLoader;->access$200(Landroidx/media3/common/Tracks;)V

    if-lez v0, :cond_22

    .line 344
    iget-object p1, p0, Landroidx/media3/transformer/ExoPlayerAssetLoader$PlayerListener;->assetLoaderListener:Landroidx/media3/transformer/AssetLoader$Listener;

    invoke-interface {p1, v0}, Landroidx/media3/transformer/AssetLoader$Listener;->onTrackCount(I)V

    .line 347
    iget-object p1, p0, Landroidx/media3/transformer/ExoPlayerAssetLoader$PlayerListener;->this$0:Landroidx/media3/transformer/ExoPlayerAssetLoader;

    # getter for: Landroidx/media3/transformer/ExoPlayerAssetLoader;->player:Landroidx/media3/exoplayer/ExoPlayer;
    invoke-static {p1}, Landroidx/media3/transformer/ExoPlayerAssetLoader;->access$300(Landroidx/media3/transformer/ExoPlayerAssetLoader;)Landroidx/media3/exoplayer/ExoPlayer;

    move-result-object p1

    invoke-interface {p1}, Landroidx/media3/exoplayer/ExoPlayer;->play()V

    return-void

    .line 349
    :cond_22
    const-string p1, "The asset loader has no audio or video track to output."

    .line 350
    iget-object v0, p0, Landroidx/media3/transformer/ExoPlayerAssetLoader$PlayerListener;->this$0:Landroidx/media3/transformer/ExoPlayerAssetLoader;

    # getter for: Landroidx/media3/transformer/ExoPlayerAssetLoader;->context:Landroid/content/Context;
    invoke-static {v0}, Landroidx/media3/transformer/ExoPlayerAssetLoader;->access$400(Landroidx/media3/transformer/ExoPlayerAssetLoader;)Landroid/content/Context;

    move-result-object v0

    iget-object v1, p0, Landroidx/media3/transformer/ExoPlayerAssetLoader$PlayerListener;->this$0:Landroidx/media3/transformer/ExoPlayerAssetLoader;

    # getter for: Landroidx/media3/transformer/ExoPlayerAssetLoader;->editedMediaItem:Landroidx/media3/transformer/EditedMediaItem;
    invoke-static {v1}, Landroidx/media3/transformer/ExoPlayerAssetLoader;->access$500(Landroidx/media3/transformer/ExoPlayerAssetLoader;)Landroidx/media3/transformer/EditedMediaItem;

    move-result-object v1

    iget-object v1, v1, Landroidx/media3/transformer/EditedMediaItem;->mediaItem:Landroidx/media3/common/MediaItem;

    invoke-static {v0, v1}, Landroidx/media3/transformer/TransformerUtil;->isImage(Landroid/content/Context;Landroidx/media3/common/MediaItem;)Z

    move-result v0

    if-eqz v0, :cond_3a

    .line 351
    const-string p1, "The asset loader has no audio or video track to output. Try setting an image duration on input image MediaItems."

    .line 353
    :cond_3a
    iget-object v0, p0, Landroidx/media3/transformer/ExoPlayerAssetLoader$PlayerListener;->assetLoaderListener:Landroidx/media3/transformer/AssetLoader$Listener;

    new-instance v1, Ljava/lang/IllegalStateException;

    invoke-direct {v1, p1}, Ljava/lang/IllegalStateException;-><init>(Ljava/lang/String;)V

    const/16 p1, 0x3e9

    .line 354
    invoke-static {v1, p1}, Landroidx/media3/transformer/ExportException;->createForAssetLoader(Ljava/lang/Throwable;I)Landroidx/media3/transformer/ExportException;

    move-result-object p1

    .line 353
    invoke-interface {v0, p1}, Landroidx/media3/transformer/AssetLoader$Listener;->onError(Landroidx/media3/transformer/ExportException;)V
    :try_end_4a
    .catch Ljava/lang/RuntimeException; {:try_start_1 .. :try_end_4a} :catch_4b

    return-void

    :catch_4b
    move-exception p1

    .line 358
    iget-object v0, p0, Landroidx/media3/transformer/ExoPlayerAssetLoader$PlayerListener;->assetLoaderListener:Landroidx/media3/transformer/AssetLoader$Listener;

    const/16 v1, 0x3e8

    .line 359
    invoke-static {p1, v1}, Landroidx/media3/transformer/ExportException;->createForAssetLoader(Ljava/lang/Throwable;I)Landroidx/media3/transformer/ExportException;

    move-result-object p1

    .line 358
    invoke-interface {v0, p1}, Landroidx/media3/transformer/AssetLoader$Listener;->onError(Landroidx/media3/transformer/ExportException;)V

    return-void
.end method
