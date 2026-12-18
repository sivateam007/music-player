.class final Landroidx/media3/transformer/SequenceRenderersFactory$SequenceImageRenderer;
.super Landroidx/media3/exoplayer/image/ImageRenderer;
.source "SequenceRenderersFactory.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Landroidx/media3/transformer/SequenceRenderersFactory;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x1a
    name = "SequenceImageRenderer"
.end annotation


# instance fields
.field private editedMediaItem:Landroidx/media3/transformer/EditedMediaItem;

.field private inputStreamPending:Z

.field private mayRenderStartOfStream:Z

.field private offsetToCompositionTimeUs:J

.field private pendingExoPlaybackException:Landroidx/media3/exoplayer/ExoPlaybackException;

.field private final sequence:Landroidx/media3/transformer/EditedMediaItemSequence;

.field private streamStartPositionUs:J

.field private timestampIterator:Landroidx/media3/common/util/ConstantRateTimestampIterator;

.field private videoEffects:Lcom/google/common/collect/ImmutableList;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Lcom/google/common/collect/ImmutableList<",
            "Landroidx/media3/common/Effect;",
            ">;"
        }
    .end annotation
.end field

.field private final videoSink:Landroidx/media3/exoplayer/video/VideoSink;


# direct methods
.method public constructor <init>(Landroidx/media3/transformer/EditedMediaItemSequence;Landroidx/media3/exoplayer/image/ImageDecoder$Factory;Landroidx/media3/exoplayer/video/VideoSink;)V
    .registers 5

    .line 340
    sget-object v0, Landroidx/media3/exoplayer/image/ImageOutput;->NO_OP:Landroidx/media3/exoplayer/image/ImageOutput;

    invoke-direct {p0, p2, v0}, Landroidx/media3/exoplayer/image/ImageRenderer;-><init>(Landroidx/media3/exoplayer/image/ImageDecoder$Factory;Landroidx/media3/exoplayer/image/ImageOutput;)V

    .line 341
    iput-object p1, p0, Landroidx/media3/transformer/SequenceRenderersFactory$SequenceImageRenderer;->sequence:Landroidx/media3/transformer/EditedMediaItemSequence;

    .line 342
    iput-object p3, p0, Landroidx/media3/transformer/SequenceRenderersFactory$SequenceImageRenderer;->videoSink:Landroidx/media3/exoplayer/video/VideoSink;

    .line 343
    invoke-static {}, Lcom/google/common/collect/ImmutableList;->of()Lcom/google/common/collect/ImmutableList;

    move-result-object p1

    iput-object p1, p0, Landroidx/media3/transformer/SequenceRenderersFactory$SequenceImageRenderer;->videoEffects:Lcom/google/common/collect/ImmutableList;

    const-wide p1, -0x7fffffffffffffffL    # -4.9E-324

    .line 344
    iput-wide p1, p0, Landroidx/media3/transformer/SequenceRenderersFactory$SequenceImageRenderer;->streamStartPositionUs:J

    return-void
.end method

.method private createTimestampIterator(J)Landroidx/media3/common/util/ConstantRateTimestampIterator;
    .registers 13

    .line 481
    invoke-virtual {p0}, Landroidx/media3/transformer/SequenceRenderersFactory$SequenceImageRenderer;->getStreamOffsetUs()J

    move-result-wide v0

    .line 482
    iget-wide v2, p0, Landroidx/media3/transformer/SequenceRenderersFactory$SequenceImageRenderer;->offsetToCompositionTimeUs:J

    add-long/2addr v2, v0

    sub-long/2addr p1, v0

    add-long v5, v2, p1

    .line 485
    iget-object p1, p0, Landroidx/media3/transformer/SequenceRenderersFactory$SequenceImageRenderer;->editedMediaItem:Landroidx/media3/transformer/EditedMediaItem;

    .line 486
    invoke-static {p1}, Landroidx/media3/common/util/Assertions;->checkNotNull(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object p1

    check-cast p1, Landroidx/media3/transformer/EditedMediaItem;

    invoke-virtual {p1}, Landroidx/media3/transformer/EditedMediaItem;->getPresentationDurationUs()J

    move-result-wide p1

    add-long v7, v2, p1

    .line 487
    new-instance v4, Landroidx/media3/common/util/ConstantRateTimestampIterator;

    const/high16 v9, 0x41f00000    # 30.0f

    invoke-direct/range {v4 .. v9}, Landroidx/media3/common/util/ConstantRateTimestampIterator;-><init>(JJF)V

    return-object v4
.end method

.method static synthetic lambda$onEnabled$0(Ljava/lang/Runnable;)V
    .registers 1

    return-void
.end method


# virtual methods
.method public isEnded()Z
    .registers 2

    .line 377
    invoke-super {p0}, Landroidx/media3/exoplayer/image/ImageRenderer;->isEnded()Z

    move-result v0

    if-eqz v0, :cond_1a

    iget-object v0, p0, Landroidx/media3/transformer/SequenceRenderersFactory$SequenceImageRenderer;->videoSink:Landroidx/media3/exoplayer/video/VideoSink;

    .line 378
    invoke-interface {v0}, Landroidx/media3/exoplayer/video/VideoSink;->isEnded()Z

    move-result v0

    if-eqz v0, :cond_1a

    iget-object v0, p0, Landroidx/media3/transformer/SequenceRenderersFactory$SequenceImageRenderer;->timestampIterator:Landroidx/media3/common/util/ConstantRateTimestampIterator;

    if-eqz v0, :cond_18

    .line 379
    invoke-virtual {v0}, Landroidx/media3/common/util/ConstantRateTimestampIterator;->hasNext()Z

    move-result v0

    if-nez v0, :cond_1a

    :cond_18
    const/4 v0, 0x1

    return v0

    :cond_1a
    const/4 v0, 0x0

    return v0
.end method

.method public isReady()Z
    .registers 3

    .line 384
    iget-boolean v0, p0, Landroidx/media3/transformer/SequenceRenderersFactory$SequenceImageRenderer;->mayRenderStartOfStream:Z

    if-eqz v0, :cond_f

    .line 387
    iget-object v0, p0, Landroidx/media3/transformer/SequenceRenderersFactory$SequenceImageRenderer;->videoSink:Landroidx/media3/exoplayer/video/VideoSink;

    invoke-super {p0}, Landroidx/media3/exoplayer/image/ImageRenderer;->isReady()Z

    move-result v1

    invoke-interface {v0, v1}, Landroidx/media3/exoplayer/video/VideoSink;->isReady(Z)Z

    move-result v0

    return v0

    .line 391
    :cond_f
    invoke-super {p0}, Landroidx/media3/exoplayer/image/ImageRenderer;->isReady()Z

    move-result v0

    return v0
.end method

.method protected onDisabled()V
    .registers 2

    .line 371
    invoke-super {p0}, Landroidx/media3/exoplayer/image/ImageRenderer;->onDisabled()V

    .line 372
    iget-object v0, p0, Landroidx/media3/transformer/SequenceRenderersFactory$SequenceImageRenderer;->videoSink:Landroidx/media3/exoplayer/video/VideoSink;

    invoke-interface {v0}, Landroidx/media3/exoplayer/video/VideoSink;->onRendererDisabled()V

    return-void
.end method

.method protected onEnabled(ZZ)V
    .registers 4
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Landroidx/media3/exoplayer/ExoPlaybackException;
        }
    .end annotation

    .line 352
    invoke-super {p0, p1, p2}, Landroidx/media3/exoplayer/image/ImageRenderer;->onEnabled(ZZ)V

    .line 353
    iput-boolean p2, p0, Landroidx/media3/transformer/SequenceRenderersFactory$SequenceImageRenderer;->mayRenderStartOfStream:Z

    .line 354
    iget-object p1, p0, Landroidx/media3/transformer/SequenceRenderersFactory$SequenceImageRenderer;->videoSink:Landroidx/media3/exoplayer/video/VideoSink;

    invoke-interface {p1, p2}, Landroidx/media3/exoplayer/video/VideoSink;->onRendererEnabled(Z)V

    .line 355
    iget-object p1, p0, Landroidx/media3/transformer/SequenceRenderersFactory$SequenceImageRenderer;->videoSink:Landroidx/media3/exoplayer/video/VideoSink;

    invoke-interface {p1}, Landroidx/media3/exoplayer/video/VideoSink;->isInitialized()Z

    move-result p1

    if-nez p1, :cond_29

    .line 356
    new-instance p1, Landroidx/media3/common/Format$Builder;

    invoke-direct {p1}, Landroidx/media3/common/Format$Builder;-><init>()V

    invoke-virtual {p1}, Landroidx/media3/common/Format$Builder;->build()Landroidx/media3/common/Format;

    move-result-object p1

    .line 358
    :try_start_1b
    iget-object p2, p0, Landroidx/media3/transformer/SequenceRenderersFactory$SequenceImageRenderer;->videoSink:Landroidx/media3/exoplayer/video/VideoSink;

    invoke-interface {p2, p1}, Landroidx/media3/exoplayer/video/VideoSink;->initialize(Landroidx/media3/common/Format;)V
    :try_end_20
    .catch Landroidx/media3/exoplayer/video/VideoSink$VideoSinkException; {:try_start_1b .. :try_end_20} :catch_21

    goto :goto_29

    :catch_21
    move-exception p2

    const/16 v0, 0x1b58

    .line 360
    invoke-virtual {p0, p2, p1, v0}, Landroidx/media3/transformer/SequenceRenderersFactory$SequenceImageRenderer;->createRendererException(Ljava/lang/Throwable;Landroidx/media3/common/Format;I)Landroidx/media3/exoplayer/ExoPlaybackException;

    move-result-object p1

    throw p1

    .line 366
    :cond_29
    :goto_29
    iget-object p1, p0, Landroidx/media3/transformer/SequenceRenderersFactory$SequenceImageRenderer;->videoSink:Landroidx/media3/exoplayer/video/VideoSink;

    sget-object p2, Landroidx/media3/exoplayer/video/VideoSink$Listener;->NO_OP:Landroidx/media3/exoplayer/video/VideoSink$Listener;

    new-instance v0, Landroidx/media3/transformer/SequenceRenderersFactory$SequenceImageRenderer$$ExternalSyntheticLambda0;

    invoke-direct {v0}, Landroidx/media3/transformer/SequenceRenderersFactory$SequenceImageRenderer$$ExternalSyntheticLambda0;-><init>()V

    invoke-interface {p1, p2, v0}, Landroidx/media3/exoplayer/video/VideoSink;->setListener(Landroidx/media3/exoplayer/video/VideoSink$Listener;Ljava/util/concurrent/Executor;)V

    return-void
.end method

.method protected onPositionReset(JZ)V
    .registers 6
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Landroidx/media3/exoplayer/ExoPlaybackException;
        }
    .end annotation

    .line 403
    iget-object v0, p0, Landroidx/media3/transformer/SequenceRenderersFactory$SequenceImageRenderer;->videoSink:Landroidx/media3/exoplayer/video/VideoSink;

    const/4 v1, 0x1

    invoke-interface {v0, v1}, Landroidx/media3/exoplayer/video/VideoSink;->flush(Z)V

    .line 404
    invoke-super {p0, p1, p2, p3}, Landroidx/media3/exoplayer/image/ImageRenderer;->onPositionReset(JZ)V

    .line 405
    invoke-direct {p0, p1, p2}, Landroidx/media3/transformer/SequenceRenderersFactory$SequenceImageRenderer;->createTimestampIterator(J)Landroidx/media3/common/util/ConstantRateTimestampIterator;

    move-result-object p1

    iput-object p1, p0, Landroidx/media3/transformer/SequenceRenderersFactory$SequenceImageRenderer;->timestampIterator:Landroidx/media3/common/util/ConstantRateTimestampIterator;

    return-void
.end method

.method protected onReset()V
    .registers 2

    .line 397
    invoke-super {p0}, Landroidx/media3/exoplayer/image/ImageRenderer;->onReset()V

    const/4 v0, 0x0

    .line 398
    iput-object v0, p0, Landroidx/media3/transformer/SequenceRenderersFactory$SequenceImageRenderer;->pendingExoPlaybackException:Landroidx/media3/exoplayer/ExoPlaybackException;

    return-void
.end method

.method protected onStarted()V
    .registers 2
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Landroidx/media3/exoplayer/ExoPlaybackException;
        }
    .end annotation

    .line 410
    invoke-super {p0}, Landroidx/media3/exoplayer/image/ImageRenderer;->onStarted()V

    .line 411
    iget-object v0, p0, Landroidx/media3/transformer/SequenceRenderersFactory$SequenceImageRenderer;->videoSink:Landroidx/media3/exoplayer/video/VideoSink;

    invoke-interface {v0}, Landroidx/media3/exoplayer/video/VideoSink;->onRendererStarted()V

    return-void
.end method

.method protected onStopped()V
    .registers 2

    .line 416
    invoke-super {p0}, Landroidx/media3/exoplayer/image/ImageRenderer;->onStopped()V

    .line 417
    iget-object v0, p0, Landroidx/media3/transformer/SequenceRenderersFactory$SequenceImageRenderer;->videoSink:Landroidx/media3/exoplayer/video/VideoSink;

    invoke-interface {v0}, Landroidx/media3/exoplayer/video/VideoSink;->onRendererStopped()V

    return-void
.end method

.method protected onStreamChanged([Landroidx/media3/common/Format;JJLandroidx/media3/exoplayer/source/MediaSource$MediaPeriodId;)V
    .registers 9
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Landroidx/media3/exoplayer/ExoPlaybackException;
        }
    .end annotation

    .line 427
    invoke-virtual {p0}, Landroidx/media3/transformer/SequenceRenderersFactory$SequenceImageRenderer;->getTimeline()Landroidx/media3/common/Timeline;

    move-result-object v0

    invoke-virtual {v0}, Landroidx/media3/common/Timeline;->getWindowCount()I

    move-result v0

    const/4 v1, 0x1

    if-ne v0, v1, :cond_d

    move v0, v1

    goto :goto_e

    :cond_d
    const/4 v0, 0x0

    :goto_e
    invoke-static {v0}, Landroidx/media3/common/util/Assertions;->checkState(Z)V

    .line 428
    invoke-super/range {p0 .. p6}, Landroidx/media3/exoplayer/image/ImageRenderer;->onStreamChanged([Landroidx/media3/common/Format;JJLandroidx/media3/exoplayer/source/MediaSource$MediaPeriodId;)V

    move-object p1, p0

    .line 429
    iput-wide p2, p1, Landroidx/media3/transformer/SequenceRenderersFactory$SequenceImageRenderer;->streamStartPositionUs:J

    .line 431
    invoke-virtual {p0}, Landroidx/media3/transformer/SequenceRenderersFactory$SequenceImageRenderer;->getTimeline()Landroidx/media3/common/Timeline;

    move-result-object v0

    iget-object p6, p6, Landroidx/media3/exoplayer/source/MediaSource$MediaPeriodId;->periodUid:Ljava/lang/Object;

    invoke-virtual {v0, p6}, Landroidx/media3/common/Timeline;->getIndexOfPeriod(Ljava/lang/Object;)I

    move-result p6

    .line 432
    iget-object v0, p1, Landroidx/media3/transformer/SequenceRenderersFactory$SequenceImageRenderer;->sequence:Landroidx/media3/transformer/EditedMediaItemSequence;

    iget-object v0, v0, Landroidx/media3/transformer/EditedMediaItemSequence;->editedMediaItems:Lcom/google/common/collect/ImmutableList;

    invoke-virtual {v0, p6}, Lcom/google/common/collect/ImmutableList;->get(I)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Landroidx/media3/transformer/EditedMediaItem;

    iput-object v0, p1, Landroidx/media3/transformer/SequenceRenderersFactory$SequenceImageRenderer;->editedMediaItem:Landroidx/media3/transformer/EditedMediaItem;

    .line 433
    iget-object v0, p1, Landroidx/media3/transformer/SequenceRenderersFactory$SequenceImageRenderer;->sequence:Landroidx/media3/transformer/EditedMediaItemSequence;

    # invokes: Landroidx/media3/transformer/SequenceRenderersFactory;->getOffsetToCompositionTimeUs(Landroidx/media3/transformer/EditedMediaItemSequence;IJ)J
    invoke-static {v0, p6, p4, p5}, Landroidx/media3/transformer/SequenceRenderersFactory;->access$100(Landroidx/media3/transformer/EditedMediaItemSequence;IJ)J

    move-result-wide p4

    iput-wide p4, p1, Landroidx/media3/transformer/SequenceRenderersFactory$SequenceImageRenderer;->offsetToCompositionTimeUs:J

    .line 434
    invoke-direct {p0, p2, p3}, Landroidx/media3/transformer/SequenceRenderersFactory$SequenceImageRenderer;->createTimestampIterator(J)Landroidx/media3/common/util/ConstantRateTimestampIterator;

    move-result-object p2

    iput-object p2, p1, Landroidx/media3/transformer/SequenceRenderersFactory$SequenceImageRenderer;->timestampIterator:Landroidx/media3/common/util/ConstantRateTimestampIterator;

    .line 435
    iget-object p2, p1, Landroidx/media3/transformer/SequenceRenderersFactory$SequenceImageRenderer;->editedMediaItem:Landroidx/media3/transformer/EditedMediaItem;

    iget-object p2, p2, Landroidx/media3/transformer/EditedMediaItem;->effects:Landroidx/media3/transformer/Effects;

    iget-object p2, p2, Landroidx/media3/transformer/Effects;->videoEffects:Lcom/google/common/collect/ImmutableList;

    iput-object p2, p1, Landroidx/media3/transformer/SequenceRenderersFactory$SequenceImageRenderer;->videoEffects:Lcom/google/common/collect/ImmutableList;

    .line 436
    iput-boolean v1, p1, Landroidx/media3/transformer/SequenceRenderersFactory$SequenceImageRenderer;->inputStreamPending:Z

    return-void
.end method

.method protected processOutputBuffer(JJLandroid/graphics/Bitmap;J)Z
    .registers 18

    .line 458
    iget-boolean p1, p0, Landroidx/media3/transformer/SequenceRenderersFactory$SequenceImageRenderer;->inputStreamPending:Z

    if-eqz p1, :cond_61

    .line 459
    iget-wide p1, p0, Landroidx/media3/transformer/SequenceRenderersFactory$SequenceImageRenderer;->streamStartPositionUs:J

    const-wide v0, -0x7fffffffffffffffL    # -4.9E-324

    cmp-long p1, p1, v0

    const/4 p2, 0x0

    if-eqz p1, :cond_12

    const/4 p1, 0x1

    goto :goto_13

    :cond_12
    move p1, p2

    :goto_13
    invoke-static {p1}, Landroidx/media3/common/util/Assertions;->checkState(Z)V

    .line 460
    iget-object p1, p0, Landroidx/media3/transformer/SequenceRenderersFactory$SequenceImageRenderer;->videoSink:Landroidx/media3/exoplayer/video/VideoSink;

    iget-object v0, p0, Landroidx/media3/transformer/SequenceRenderersFactory$SequenceImageRenderer;->videoEffects:Lcom/google/common/collect/ImmutableList;

    invoke-interface {p1, v0}, Landroidx/media3/exoplayer/video/VideoSink;->setPendingVideoEffects(Ljava/util/List;)V

    .line 461
    iget-object v1, p0, Landroidx/media3/transformer/SequenceRenderersFactory$SequenceImageRenderer;->videoSink:Landroidx/media3/exoplayer/video/VideoSink;

    iget-wide v2, p0, Landroidx/media3/transformer/SequenceRenderersFactory$SequenceImageRenderer;->streamStartPositionUs:J

    .line 463
    invoke-virtual {p0}, Landroidx/media3/transformer/SequenceRenderersFactory$SequenceImageRenderer;->getStreamOffsetUs()J

    move-result-wide v4

    iget-wide v6, p0, Landroidx/media3/transformer/SequenceRenderersFactory$SequenceImageRenderer;->offsetToCompositionTimeUs:J

    .line 465
    invoke-virtual {p0}, Landroidx/media3/transformer/SequenceRenderersFactory$SequenceImageRenderer;->getLastResetPositionUs()J

    move-result-wide v8

    .line 461
    invoke-interface/range {v1 .. v9}, Landroidx/media3/exoplayer/video/VideoSink;->setStreamTimestampInfo(JJJJ)V

    .line 466
    iget-object p1, p0, Landroidx/media3/transformer/SequenceRenderersFactory$SequenceImageRenderer;->videoSink:Landroidx/media3/exoplayer/video/VideoSink;

    new-instance v0, Landroidx/media3/common/Format$Builder;

    invoke-direct {v0}, Landroidx/media3/common/Format$Builder;-><init>()V

    const-string v1, "image/raw"

    .line 469
    invoke-virtual {v0, v1}, Landroidx/media3/common/Format$Builder;->setSampleMimeType(Ljava/lang/String;)Landroidx/media3/common/Format$Builder;

    move-result-object v0

    .line 470
    invoke-virtual {p5}, Landroid/graphics/Bitmap;->getWidth()I

    move-result v1

    invoke-virtual {v0, v1}, Landroidx/media3/common/Format$Builder;->setWidth(I)Landroidx/media3/common/Format$Builder;

    move-result-object v0

    .line 471
    invoke-virtual {p5}, Landroid/graphics/Bitmap;->getHeight()I

    move-result v1

    invoke-virtual {v0, v1}, Landroidx/media3/common/Format$Builder;->setHeight(I)Landroidx/media3/common/Format$Builder;

    move-result-object v0

    sget-object v1, Landroidx/media3/common/ColorInfo;->SRGB_BT709_FULL:Landroidx/media3/common/ColorInfo;

    .line 472
    invoke-virtual {v0, v1}, Landroidx/media3/common/Format$Builder;->setColorInfo(Landroidx/media3/common/ColorInfo;)Landroidx/media3/common/Format$Builder;

    move-result-object v0

    const/high16 v1, 0x41f00000    # 30.0f

    .line 473
    invoke-virtual {v0, v1}, Landroidx/media3/common/Format$Builder;->setFrameRate(F)Landroidx/media3/common/Format$Builder;

    move-result-object v0

    .line 474
    invoke-virtual {v0}, Landroidx/media3/common/Format$Builder;->build()Landroidx/media3/common/Format;

    move-result-object v0

    const/4 v1, 0x2

    .line 466
    invoke-interface {p1, v1, v0}, Landroidx/media3/exoplayer/video/VideoSink;->onInputStreamChanged(ILandroidx/media3/common/Format;)V

    .line 475
    iput-boolean p2, p0, Landroidx/media3/transformer/SequenceRenderersFactory$SequenceImageRenderer;->inputStreamPending:Z

    .line 477
    :cond_61
    iget-object p1, p0, Landroidx/media3/transformer/SequenceRenderersFactory$SequenceImageRenderer;->videoSink:Landroidx/media3/exoplayer/video/VideoSink;

    iget-object p2, p0, Landroidx/media3/transformer/SequenceRenderersFactory$SequenceImageRenderer;->timestampIterator:Landroidx/media3/common/util/ConstantRateTimestampIterator;

    invoke-static {p2}, Landroidx/media3/common/util/Assertions;->checkStateNotNull(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object p2

    check-cast p2, Landroidx/media3/common/util/TimestampIterator;

    invoke-interface {p1, p5, p2}, Landroidx/media3/exoplayer/video/VideoSink;->handleInputBitmap(Landroid/graphics/Bitmap;Landroidx/media3/common/util/TimestampIterator;)Z

    move-result p1

    return p1
.end method

.method public render(JJ)V
    .registers 6
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Landroidx/media3/exoplayer/ExoPlaybackException;
        }
    .end annotation

    .line 441
    iget-object v0, p0, Landroidx/media3/transformer/SequenceRenderersFactory$SequenceImageRenderer;->pendingExoPlaybackException:Landroidx/media3/exoplayer/ExoPlaybackException;

    if-nez v0, :cond_17

    .line 446
    invoke-super {p0, p1, p2, p3, p4}, Landroidx/media3/exoplayer/image/ImageRenderer;->render(JJ)V

    .line 448
    :try_start_7
    iget-object v0, p0, Landroidx/media3/transformer/SequenceRenderersFactory$SequenceImageRenderer;->videoSink:Landroidx/media3/exoplayer/video/VideoSink;

    invoke-interface {v0, p1, p2, p3, p4}, Landroidx/media3/exoplayer/video/VideoSink;->render(JJ)V
    :try_end_c
    .catch Landroidx/media3/exoplayer/video/VideoSink$VideoSinkException; {:try_start_7 .. :try_end_c} :catch_d

    return-void

    :catch_d
    move-exception p1

    .line 450
    iget-object p2, p1, Landroidx/media3/exoplayer/video/VideoSink$VideoSinkException;->format:Landroidx/media3/common/Format;

    const/16 p3, 0x1b59

    invoke-virtual {p0, p1, p2, p3}, Landroidx/media3/transformer/SequenceRenderersFactory$SequenceImageRenderer;->createRendererException(Ljava/lang/Throwable;Landroidx/media3/common/Format;I)Landroidx/media3/exoplayer/ExoPlaybackException;

    move-result-object p1

    throw p1

    :cond_17
    const/4 p1, 0x0

    .line 443
    iput-object p1, p0, Landroidx/media3/transformer/SequenceRenderersFactory$SequenceImageRenderer;->pendingExoPlaybackException:Landroidx/media3/exoplayer/ExoPlaybackException;

    .line 444
    throw v0
.end method
