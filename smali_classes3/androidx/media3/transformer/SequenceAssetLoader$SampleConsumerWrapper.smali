.class final Landroidx/media3/transformer/SequenceAssetLoader$SampleConsumerWrapper;
.super Ljava/lang/Object;
.source "SequenceAssetLoader.java"

# interfaces
.implements Landroidx/media3/transformer/SampleConsumer;


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Landroidx/media3/transformer/SequenceAssetLoader;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x12
    name = "SampleConsumerWrapper"
.end annotation


# instance fields
.field private audioLoopingEnded:Z

.field private final sampleConsumer:Landroidx/media3/transformer/SampleConsumer;

.field final synthetic this$0:Landroidx/media3/transformer/SequenceAssetLoader;

.field private totalDurationUs:J

.field private final trackType:I

.field private videoLoopingEnded:Z


# direct methods
.method public constructor <init>(Landroidx/media3/transformer/SequenceAssetLoader;Landroidx/media3/transformer/SampleConsumer;I)V
    .registers 4

    .line 409
    iput-object p1, p0, Landroidx/media3/transformer/SequenceAssetLoader$SampleConsumerWrapper;->this$0:Landroidx/media3/transformer/SequenceAssetLoader;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 410
    iput-object p2, p0, Landroidx/media3/transformer/SequenceAssetLoader$SampleConsumerWrapper;->sampleConsumer:Landroidx/media3/transformer/SampleConsumer;

    .line 411
    iput p3, p0, Landroidx/media3/transformer/SequenceAssetLoader$SampleConsumerWrapper;->trackType:I

    return-void
.end method

.method static synthetic access$1600(Landroidx/media3/transformer/SequenceAssetLoader$SampleConsumerWrapper;)V
    .registers 1

    .line 400
    invoke-direct {p0}, Landroidx/media3/transformer/SequenceAssetLoader$SampleConsumerWrapper;->onGapSignalled()V

    return-void
.end method

.method private onGapSignalled()V
    .registers 3

    .line 550
    iget-object v0, p0, Landroidx/media3/transformer/SequenceAssetLoader$SampleConsumerWrapper;->this$0:Landroidx/media3/transformer/SequenceAssetLoader;

    # getter for: Landroidx/media3/transformer/SequenceAssetLoader;->nonEndedTrackCount:Ljava/util/concurrent/atomic/AtomicInteger;
    invoke-static {v0}, Landroidx/media3/transformer/SequenceAssetLoader;->access$300(Landroidx/media3/transformer/SequenceAssetLoader;)Ljava/util/concurrent/atomic/AtomicInteger;

    move-result-object v0

    invoke-virtual {v0}, Ljava/util/concurrent/atomic/AtomicInteger;->decrementAndGet()I

    .line 551
    iget-object v0, p0, Landroidx/media3/transformer/SequenceAssetLoader$SampleConsumerWrapper;->this$0:Landroidx/media3/transformer/SequenceAssetLoader;

    # getter for: Landroidx/media3/transformer/SequenceAssetLoader;->currentMediaItemIndex:I
    invoke-static {v0}, Landroidx/media3/transformer/SequenceAssetLoader;->access$400(Landroidx/media3/transformer/SequenceAssetLoader;)I

    move-result v0

    iget-object v1, p0, Landroidx/media3/transformer/SequenceAssetLoader$SampleConsumerWrapper;->this$0:Landroidx/media3/transformer/SequenceAssetLoader;

    # getter for: Landroidx/media3/transformer/SequenceAssetLoader;->editedMediaItems:Ljava/util/List;
    invoke-static {v1}, Landroidx/media3/transformer/SequenceAssetLoader;->access$500(Landroidx/media3/transformer/SequenceAssetLoader;)Ljava/util/List;

    move-result-object v1

    invoke-interface {v1}, Ljava/util/List;->size()I

    move-result v1

    add-int/lit8 v1, v1, -0x1

    if-ge v0, v1, :cond_20

    .line 552
    invoke-direct {p0}, Landroidx/media3/transformer/SequenceAssetLoader$SampleConsumerWrapper;->switchAssetLoader()V

    :cond_20
    return-void
.end method

.method private switchAssetLoader()V
    .registers 3

    .line 557
    iget-object v0, p0, Landroidx/media3/transformer/SequenceAssetLoader$SampleConsumerWrapper;->this$0:Landroidx/media3/transformer/SequenceAssetLoader;

    # getter for: Landroidx/media3/transformer/SequenceAssetLoader;->handler:Landroidx/media3/common/util/HandlerWrapper;
    invoke-static {v0}, Landroidx/media3/transformer/SequenceAssetLoader;->access$700(Landroidx/media3/transformer/SequenceAssetLoader;)Landroidx/media3/common/util/HandlerWrapper;

    move-result-object v0

    new-instance v1, Landroidx/media3/transformer/SequenceAssetLoader$SampleConsumerWrapper$$ExternalSyntheticLambda0;

    invoke-direct {v1, p0}, Landroidx/media3/transformer/SequenceAssetLoader$SampleConsumerWrapper$$ExternalSyntheticLambda0;-><init>(Landroidx/media3/transformer/SequenceAssetLoader$SampleConsumerWrapper;)V

    invoke-interface {v0, v1}, Landroidx/media3/common/util/HandlerWrapper;->post(Ljava/lang/Runnable;)Z

    return-void
.end method


# virtual methods
.method public getInputBuffer()Landroidx/media3/decoder/DecoderInputBuffer;
    .registers 2

    .line 417
    iget-object v0, p0, Landroidx/media3/transformer/SequenceAssetLoader$SampleConsumerWrapper;->sampleConsumer:Landroidx/media3/transformer/SampleConsumer;

    invoke-interface {v0}, Landroidx/media3/transformer/SampleConsumer;->getInputBuffer()Landroidx/media3/decoder/DecoderInputBuffer;

    move-result-object v0

    return-object v0
.end method

.method public getInputSurface()Landroid/view/Surface;
    .registers 2

    .line 515
    iget-object v0, p0, Landroidx/media3/transformer/SequenceAssetLoader$SampleConsumerWrapper;->sampleConsumer:Landroidx/media3/transformer/SampleConsumer;

    invoke-interface {v0}, Landroidx/media3/transformer/SampleConsumer;->getInputSurface()Landroid/view/Surface;

    move-result-object v0

    return-object v0
.end method

.method public getPendingVideoFrameCount()I
    .registers 2

    .line 520
    iget-object v0, p0, Landroidx/media3/transformer/SequenceAssetLoader$SampleConsumerWrapper;->sampleConsumer:Landroidx/media3/transformer/SampleConsumer;

    invoke-interface {v0}, Landroidx/media3/transformer/SampleConsumer;->getPendingVideoFrameCount()I

    move-result v0

    return v0
.end method

.method synthetic lambda$switchAssetLoader$0$androidx-media3-transformer-SequenceAssetLoader$SampleConsumerWrapper()V
    .registers 7

    .line 560
    :try_start_0
    iget-object v0, p0, Landroidx/media3/transformer/SequenceAssetLoader$SampleConsumerWrapper;->this$0:Landroidx/media3/transformer/SequenceAssetLoader;

    # getter for: Landroidx/media3/transformer/SequenceAssetLoader;->released:Z
    invoke-static {v0}, Landroidx/media3/transformer/SequenceAssetLoader;->access$800(Landroidx/media3/transformer/SequenceAssetLoader;)Z

    move-result v0

    if-eqz v0, :cond_9

    return-void

    .line 563
    :cond_9
    iget-object v0, p0, Landroidx/media3/transformer/SequenceAssetLoader$SampleConsumerWrapper;->this$0:Landroidx/media3/transformer/SequenceAssetLoader;

    # invokes: Landroidx/media3/transformer/SequenceAssetLoader;->addCurrentProcessedInput()V
    invoke-static {v0}, Landroidx/media3/transformer/SequenceAssetLoader;->access$900(Landroidx/media3/transformer/SequenceAssetLoader;)V

    .line 564
    iget-wide v0, p0, Landroidx/media3/transformer/SequenceAssetLoader$SampleConsumerWrapper;->totalDurationUs:J

    iget-object v2, p0, Landroidx/media3/transformer/SequenceAssetLoader$SampleConsumerWrapper;->this$0:Landroidx/media3/transformer/SequenceAssetLoader;

    # getter for: Landroidx/media3/transformer/SequenceAssetLoader;->currentAssetDurationAfterEffectsAppliedUs:J
    invoke-static {v2}, Landroidx/media3/transformer/SequenceAssetLoader;->access$1000(Landroidx/media3/transformer/SequenceAssetLoader;)J

    move-result-wide v2

    add-long/2addr v0, v2

    iput-wide v0, p0, Landroidx/media3/transformer/SequenceAssetLoader$SampleConsumerWrapper;->totalDurationUs:J

    .line 565
    iget-object v0, p0, Landroidx/media3/transformer/SequenceAssetLoader$SampleConsumerWrapper;->this$0:Landroidx/media3/transformer/SequenceAssetLoader;

    # getter for: Landroidx/media3/transformer/SequenceAssetLoader;->currentAssetLoader:Landroidx/media3/transformer/AssetLoader;
    invoke-static {v0}, Landroidx/media3/transformer/SequenceAssetLoader;->access$1100(Landroidx/media3/transformer/SequenceAssetLoader;)Landroidx/media3/transformer/AssetLoader;

    move-result-object v0

    invoke-interface {v0}, Landroidx/media3/transformer/AssetLoader;->release()V

    .line 566
    iget-object v0, p0, Landroidx/media3/transformer/SequenceAssetLoader$SampleConsumerWrapper;->this$0:Landroidx/media3/transformer/SequenceAssetLoader;

    const/4 v1, 0x0

    # setter for: Landroidx/media3/transformer/SequenceAssetLoader;->isCurrentAssetFirstAsset:Z
    invoke-static {v0, v1}, Landroidx/media3/transformer/SequenceAssetLoader;->access$1202(Landroidx/media3/transformer/SequenceAssetLoader;Z)Z

    .line 567
    iget-object v0, p0, Landroidx/media3/transformer/SequenceAssetLoader$SampleConsumerWrapper;->this$0:Landroidx/media3/transformer/SequenceAssetLoader;

    # operator++ for: Landroidx/media3/transformer/SequenceAssetLoader;->currentMediaItemIndex:I
    invoke-static {v0}, Landroidx/media3/transformer/SequenceAssetLoader;->access$408(Landroidx/media3/transformer/SequenceAssetLoader;)I

    .line 568
    iget-object v0, p0, Landroidx/media3/transformer/SequenceAssetLoader$SampleConsumerWrapper;->this$0:Landroidx/media3/transformer/SequenceAssetLoader;

    # getter for: Landroidx/media3/transformer/SequenceAssetLoader;->currentMediaItemIndex:I
    invoke-static {v0}, Landroidx/media3/transformer/SequenceAssetLoader;->access$400(Landroidx/media3/transformer/SequenceAssetLoader;)I

    move-result v0

    iget-object v2, p0, Landroidx/media3/transformer/SequenceAssetLoader$SampleConsumerWrapper;->this$0:Landroidx/media3/transformer/SequenceAssetLoader;

    # getter for: Landroidx/media3/transformer/SequenceAssetLoader;->editedMediaItems:Ljava/util/List;
    invoke-static {v2}, Landroidx/media3/transformer/SequenceAssetLoader;->access$500(Landroidx/media3/transformer/SequenceAssetLoader;)Ljava/util/List;

    move-result-object v2

    invoke-interface {v2}, Ljava/util/List;->size()I

    move-result v2

    if-ne v0, v2, :cond_49

    .line 569
    iget-object v0, p0, Landroidx/media3/transformer/SequenceAssetLoader$SampleConsumerWrapper;->this$0:Landroidx/media3/transformer/SequenceAssetLoader;

    # setter for: Landroidx/media3/transformer/SequenceAssetLoader;->currentMediaItemIndex:I
    invoke-static {v0, v1}, Landroidx/media3/transformer/SequenceAssetLoader;->access$402(Landroidx/media3/transformer/SequenceAssetLoader;I)I

    .line 570
    iget-object v0, p0, Landroidx/media3/transformer/SequenceAssetLoader$SampleConsumerWrapper;->this$0:Landroidx/media3/transformer/SequenceAssetLoader;

    # operator++ for: Landroidx/media3/transformer/SequenceAssetLoader;->sequenceLoopCount:I
    invoke-static {v0}, Landroidx/media3/transformer/SequenceAssetLoader;->access$1308(Landroidx/media3/transformer/SequenceAssetLoader;)I

    .line 572
    :cond_49
    iget-object v0, p0, Landroidx/media3/transformer/SequenceAssetLoader$SampleConsumerWrapper;->this$0:Landroidx/media3/transformer/SequenceAssetLoader;

    # getter for: Landroidx/media3/transformer/SequenceAssetLoader;->editedMediaItems:Ljava/util/List;
    invoke-static {v0}, Landroidx/media3/transformer/SequenceAssetLoader;->access$500(Landroidx/media3/transformer/SequenceAssetLoader;)Ljava/util/List;

    move-result-object v0

    iget-object v1, p0, Landroidx/media3/transformer/SequenceAssetLoader$SampleConsumerWrapper;->this$0:Landroidx/media3/transformer/SequenceAssetLoader;

    # getter for: Landroidx/media3/transformer/SequenceAssetLoader;->currentMediaItemIndex:I
    invoke-static {v1}, Landroidx/media3/transformer/SequenceAssetLoader;->access$400(Landroidx/media3/transformer/SequenceAssetLoader;)I

    move-result v1

    invoke-interface {v0, v1}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Landroidx/media3/transformer/EditedMediaItem;

    .line 573
    iget-object v1, p0, Landroidx/media3/transformer/SequenceAssetLoader$SampleConsumerWrapper;->this$0:Landroidx/media3/transformer/SequenceAssetLoader;

    .line 574
    # getter for: Landroidx/media3/transformer/SequenceAssetLoader;->assetLoaderFactory:Landroidx/media3/transformer/AssetLoader$Factory;
    invoke-static {v1}, Landroidx/media3/transformer/SequenceAssetLoader;->access$1500(Landroidx/media3/transformer/SequenceAssetLoader;)Landroidx/media3/transformer/AssetLoader$Factory;

    move-result-object v2

    .line 576
    invoke-static {}, Landroid/os/Looper;->myLooper()Landroid/os/Looper;

    move-result-object v3

    invoke-static {v3}, Landroidx/media3/common/util/Assertions;->checkNotNull(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v3

    check-cast v3, Landroid/os/Looper;

    iget-object v4, p0, Landroidx/media3/transformer/SequenceAssetLoader$SampleConsumerWrapper;->this$0:Landroidx/media3/transformer/SequenceAssetLoader;

    .line 578
    # getter for: Landroidx/media3/transformer/SequenceAssetLoader;->compositionSettings:Landroidx/media3/transformer/AssetLoader$CompositionSettings;
    invoke-static {v4}, Landroidx/media3/transformer/SequenceAssetLoader;->access$1400(Landroidx/media3/transformer/SequenceAssetLoader;)Landroidx/media3/transformer/AssetLoader$CompositionSettings;

    move-result-object v5

    .line 574
    invoke-interface {v2, v0, v3, v4, v5}, Landroidx/media3/transformer/AssetLoader$Factory;->createAssetLoader(Landroidx/media3/transformer/EditedMediaItem;Landroid/os/Looper;Landroidx/media3/transformer/AssetLoader$Listener;Landroidx/media3/transformer/AssetLoader$CompositionSettings;)Landroidx/media3/transformer/AssetLoader;

    move-result-object v0

    .line 573
    # setter for: Landroidx/media3/transformer/SequenceAssetLoader;->currentAssetLoader:Landroidx/media3/transformer/AssetLoader;
    invoke-static {v1, v0}, Landroidx/media3/transformer/SequenceAssetLoader;->access$1102(Landroidx/media3/transformer/SequenceAssetLoader;Landroidx/media3/transformer/AssetLoader;)Landroidx/media3/transformer/AssetLoader;

    .line 579
    iget-object v0, p0, Landroidx/media3/transformer/SequenceAssetLoader$SampleConsumerWrapper;->this$0:Landroidx/media3/transformer/SequenceAssetLoader;

    # getter for: Landroidx/media3/transformer/SequenceAssetLoader;->currentAssetLoader:Landroidx/media3/transformer/AssetLoader;
    invoke-static {v0}, Landroidx/media3/transformer/SequenceAssetLoader;->access$1100(Landroidx/media3/transformer/SequenceAssetLoader;)Landroidx/media3/transformer/AssetLoader;

    move-result-object v0

    invoke-interface {v0}, Landroidx/media3/transformer/AssetLoader;->start()V
    :try_end_81
    .catch Ljava/lang/RuntimeException; {:try_start_0 .. :try_end_81} :catch_82

    return-void

    :catch_82
    move-exception v0

    .line 581
    iget-object v1, p0, Landroidx/media3/transformer/SequenceAssetLoader$SampleConsumerWrapper;->this$0:Landroidx/media3/transformer/SequenceAssetLoader;

    const/16 v2, 0x3e8

    .line 582
    invoke-static {v0, v2}, Landroidx/media3/transformer/ExportException;->createForAssetLoader(Ljava/lang/Throwable;I)Landroidx/media3/transformer/ExportException;

    move-result-object v0

    .line 581
    invoke-virtual {v1, v0}, Landroidx/media3/transformer/SequenceAssetLoader;->onError(Landroidx/media3/transformer/ExportException;)V

    return-void
.end method

.method public queueInputBitmap(Landroid/graphics/Bitmap;Landroidx/media3/common/util/TimestampIterator;)I
    .registers 13

    .line 463
    iget-object v0, p0, Landroidx/media3/transformer/SequenceAssetLoader$SampleConsumerWrapper;->this$0:Landroidx/media3/transformer/SequenceAssetLoader;

    # getter for: Landroidx/media3/transformer/SequenceAssetLoader;->isLooping:Z
    invoke-static {v0}, Landroidx/media3/transformer/SequenceAssetLoader;->access$000(Landroidx/media3/transformer/SequenceAssetLoader;)Z

    move-result v0

    if-eqz v0, :cond_4f

    const-wide v0, -0x7fffffffffffffffL    # -4.9E-324

    move-wide v2, v0

    .line 465
    :goto_e
    invoke-interface {p2}, Landroidx/media3/common/util/TimestampIterator;->hasNext()Z

    move-result v4

    if-eqz v4, :cond_4f

    .line 466
    invoke-interface {p2}, Landroidx/media3/common/util/TimestampIterator;->next()J

    move-result-wide v4

    .line 467
    iget-wide v6, p0, Landroidx/media3/transformer/SequenceAssetLoader$SampleConsumerWrapper;->totalDurationUs:J

    add-long/2addr v6, v4

    iget-object v8, p0, Landroidx/media3/transformer/SequenceAssetLoader$SampleConsumerWrapper;->this$0:Landroidx/media3/transformer/SequenceAssetLoader;

    # getter for: Landroidx/media3/transformer/SequenceAssetLoader;->maxSequenceDurationUs:J
    invoke-static {v8}, Landroidx/media3/transformer/SequenceAssetLoader;->access$100(Landroidx/media3/transformer/SequenceAssetLoader;)J

    move-result-wide v8

    cmp-long v6, v6, v8

    if-lez v6, :cond_4d

    .line 468
    iget-object v4, p0, Landroidx/media3/transformer/SequenceAssetLoader$SampleConsumerWrapper;->this$0:Landroidx/media3/transformer/SequenceAssetLoader;

    # getter for: Landroidx/media3/transformer/SequenceAssetLoader;->isMaxSequenceDurationUsFinal:Z
    invoke-static {v4}, Landroidx/media3/transformer/SequenceAssetLoader;->access$200(Landroidx/media3/transformer/SequenceAssetLoader;)Z

    move-result v4

    const/4 v5, 0x2

    if-nez v4, :cond_2f

    return v5

    :cond_2f
    cmp-long v0, v2, v0

    const/4 v1, 0x1

    if-nez v0, :cond_40

    .line 472
    iget-boolean p1, p0, Landroidx/media3/transformer/SequenceAssetLoader$SampleConsumerWrapper;->videoLoopingEnded:Z

    if-nez p1, :cond_3f

    .line 473
    iput-boolean v1, p0, Landroidx/media3/transformer/SequenceAssetLoader$SampleConsumerWrapper;->videoLoopingEnded:Z

    .line 474
    invoke-virtual {p0}, Landroidx/media3/transformer/SequenceAssetLoader$SampleConsumerWrapper;->signalEndOfVideoInput()V

    const/4 p1, 0x3

    return p1

    :cond_3f
    return v5

    .line 479
    :cond_40
    new-instance v0, Landroidx/media3/transformer/SequenceAssetLoader$ClippingIterator;

    invoke-interface {p2}, Landroidx/media3/common/util/TimestampIterator;->copyOf()Landroidx/media3/common/util/TimestampIterator;

    move-result-object p2

    invoke-direct {v0, p2, v2, v3}, Landroidx/media3/transformer/SequenceAssetLoader$ClippingIterator;-><init>(Landroidx/media3/common/util/TimestampIterator;J)V

    .line 480
    iput-boolean v1, p0, Landroidx/media3/transformer/SequenceAssetLoader$SampleConsumerWrapper;->videoLoopingEnded:Z

    move-object p2, v0

    goto :goto_4f

    :cond_4d
    move-wide v2, v4

    goto :goto_e

    .line 486
    :cond_4f
    :goto_4f
    iget-object v0, p0, Landroidx/media3/transformer/SequenceAssetLoader$SampleConsumerWrapper;->sampleConsumer:Landroidx/media3/transformer/SampleConsumer;

    invoke-interface {p2}, Landroidx/media3/common/util/TimestampIterator;->copyOf()Landroidx/media3/common/util/TimestampIterator;

    move-result-object p2

    invoke-interface {v0, p1, p2}, Landroidx/media3/transformer/SampleConsumer;->queueInputBitmap(Landroid/graphics/Bitmap;Landroidx/media3/common/util/TimestampIterator;)I

    move-result p1

    return p1
.end method

.method public queueInputBuffer()Z
    .registers 8

    .line 422
    iget-object v0, p0, Landroidx/media3/transformer/SequenceAssetLoader$SampleConsumerWrapper;->sampleConsumer:Landroidx/media3/transformer/SampleConsumer;

    invoke-interface {v0}, Landroidx/media3/transformer/SampleConsumer;->getInputBuffer()Landroidx/media3/decoder/DecoderInputBuffer;

    move-result-object v0

    invoke-static {v0}, Landroidx/media3/common/util/Assertions;->checkStateNotNull(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Landroidx/media3/decoder/DecoderInputBuffer;

    .line 423
    iget-wide v1, p0, Landroidx/media3/transformer/SequenceAssetLoader$SampleConsumerWrapper;->totalDurationUs:J

    iget-wide v3, v0, Landroidx/media3/decoder/DecoderInputBuffer;->timeUs:J

    add-long/2addr v1, v3

    .line 424
    iget-object v3, p0, Landroidx/media3/transformer/SequenceAssetLoader$SampleConsumerWrapper;->this$0:Landroidx/media3/transformer/SequenceAssetLoader;

    # getter for: Landroidx/media3/transformer/SequenceAssetLoader;->isLooping:Z
    invoke-static {v3}, Landroidx/media3/transformer/SequenceAssetLoader;->access$000(Landroidx/media3/transformer/SequenceAssetLoader;)Z

    move-result v3

    const/4 v4, 0x1

    if-eqz v3, :cond_59

    iget-object v3, p0, Landroidx/media3/transformer/SequenceAssetLoader$SampleConsumerWrapper;->this$0:Landroidx/media3/transformer/SequenceAssetLoader;

    # getter for: Landroidx/media3/transformer/SequenceAssetLoader;->maxSequenceDurationUs:J
    invoke-static {v3}, Landroidx/media3/transformer/SequenceAssetLoader;->access$100(Landroidx/media3/transformer/SequenceAssetLoader;)J

    move-result-wide v5

    cmp-long v1, v1, v5

    if-gez v1, :cond_28

    iget-boolean v1, p0, Landroidx/media3/transformer/SequenceAssetLoader$SampleConsumerWrapper;->audioLoopingEnded:Z

    if-eqz v1, :cond_59

    .line 425
    :cond_28
    iget-object v1, p0, Landroidx/media3/transformer/SequenceAssetLoader$SampleConsumerWrapper;->this$0:Landroidx/media3/transformer/SequenceAssetLoader;

    # getter for: Landroidx/media3/transformer/SequenceAssetLoader;->isMaxSequenceDurationUsFinal:Z
    invoke-static {v1}, Landroidx/media3/transformer/SequenceAssetLoader;->access$200(Landroidx/media3/transformer/SequenceAssetLoader;)Z

    move-result v1

    const/4 v2, 0x0

    if-eqz v1, :cond_58

    iget-boolean v1, p0, Landroidx/media3/transformer/SequenceAssetLoader$SampleConsumerWrapper;->audioLoopingEnded:Z

    if-nez v1, :cond_58

    .line 426
    iget-object v1, v0, Landroidx/media3/decoder/DecoderInputBuffer;->data:Ljava/nio/ByteBuffer;

    invoke-static {v1}, Landroidx/media3/common/util/Assertions;->checkNotNull(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Ljava/nio/ByteBuffer;

    invoke-virtual {v1, v2}, Ljava/nio/ByteBuffer;->limit(I)Ljava/nio/Buffer;

    const/4 v1, 0x4

    .line 427
    invoke-virtual {v0, v1}, Landroidx/media3/decoder/DecoderInputBuffer;->setFlags(I)V

    .line 430
    iget-object v0, p0, Landroidx/media3/transformer/SequenceAssetLoader$SampleConsumerWrapper;->sampleConsumer:Landroidx/media3/transformer/SampleConsumer;

    invoke-interface {v0}, Landroidx/media3/transformer/SampleConsumer;->queueInputBuffer()Z

    move-result v0

    invoke-static {v0}, Landroidx/media3/common/util/Assertions;->checkState(Z)V

    .line 431
    iput-boolean v4, p0, Landroidx/media3/transformer/SequenceAssetLoader$SampleConsumerWrapper;->audioLoopingEnded:Z

    .line 432
    iget-object v0, p0, Landroidx/media3/transformer/SequenceAssetLoader$SampleConsumerWrapper;->this$0:Landroidx/media3/transformer/SequenceAssetLoader;

    # getter for: Landroidx/media3/transformer/SequenceAssetLoader;->nonEndedTrackCount:Ljava/util/concurrent/atomic/AtomicInteger;
    invoke-static {v0}, Landroidx/media3/transformer/SequenceAssetLoader;->access$300(Landroidx/media3/transformer/SequenceAssetLoader;)Ljava/util/concurrent/atomic/AtomicInteger;

    move-result-object v0

    invoke-virtual {v0}, Ljava/util/concurrent/atomic/AtomicInteger;->decrementAndGet()I

    :cond_58
    return v2

    .line 437
    :cond_59
    invoke-virtual {v0}, Landroidx/media3/decoder/DecoderInputBuffer;->isEndOfStream()Z

    move-result v1

    if-eqz v1, :cond_b8

    .line 438
    iget-object v1, p0, Landroidx/media3/transformer/SequenceAssetLoader$SampleConsumerWrapper;->this$0:Landroidx/media3/transformer/SequenceAssetLoader;

    # getter for: Landroidx/media3/transformer/SequenceAssetLoader;->nonEndedTrackCount:Ljava/util/concurrent/atomic/AtomicInteger;
    invoke-static {v1}, Landroidx/media3/transformer/SequenceAssetLoader;->access$300(Landroidx/media3/transformer/SequenceAssetLoader;)Ljava/util/concurrent/atomic/AtomicInteger;

    move-result-object v1

    invoke-virtual {v1}, Ljava/util/concurrent/atomic/AtomicInteger;->decrementAndGet()I

    .line 439
    iget-object v1, p0, Landroidx/media3/transformer/SequenceAssetLoader$SampleConsumerWrapper;->this$0:Landroidx/media3/transformer/SequenceAssetLoader;

    # getter for: Landroidx/media3/transformer/SequenceAssetLoader;->currentMediaItemIndex:I
    invoke-static {v1}, Landroidx/media3/transformer/SequenceAssetLoader;->access$400(Landroidx/media3/transformer/SequenceAssetLoader;)I

    move-result v1

    iget-object v2, p0, Landroidx/media3/transformer/SequenceAssetLoader$SampleConsumerWrapper;->this$0:Landroidx/media3/transformer/SequenceAssetLoader;

    # getter for: Landroidx/media3/transformer/SequenceAssetLoader;->editedMediaItems:Ljava/util/List;
    invoke-static {v2}, Landroidx/media3/transformer/SequenceAssetLoader;->access$500(Landroidx/media3/transformer/SequenceAssetLoader;)Ljava/util/List;

    move-result-object v2

    invoke-interface {v2}, Ljava/util/List;->size()I

    move-result v2

    sub-int/2addr v2, v4

    if-lt v1, v2, :cond_83

    iget-object v1, p0, Landroidx/media3/transformer/SequenceAssetLoader$SampleConsumerWrapper;->this$0:Landroidx/media3/transformer/SequenceAssetLoader;

    # getter for: Landroidx/media3/transformer/SequenceAssetLoader;->isLooping:Z
    invoke-static {v1}, Landroidx/media3/transformer/SequenceAssetLoader;->access$000(Landroidx/media3/transformer/SequenceAssetLoader;)Z

    move-result v1

    if-eqz v1, :cond_b8

    .line 440
    :cond_83
    iget v1, p0, Landroidx/media3/transformer/SequenceAssetLoader$SampleConsumerWrapper;->trackType:I

    if-ne v1, v4, :cond_a1

    iget-object v1, p0, Landroidx/media3/transformer/SequenceAssetLoader$SampleConsumerWrapper;->this$0:Landroidx/media3/transformer/SequenceAssetLoader;

    # getter for: Landroidx/media3/transformer/SequenceAssetLoader;->isLooping:Z
    invoke-static {v1}, Landroidx/media3/transformer/SequenceAssetLoader;->access$000(Landroidx/media3/transformer/SequenceAssetLoader;)Z

    move-result v1

    if-nez v1, :cond_a1

    iget-object v1, p0, Landroidx/media3/transformer/SequenceAssetLoader$SampleConsumerWrapper;->this$0:Landroidx/media3/transformer/SequenceAssetLoader;

    # getter for: Landroidx/media3/transformer/SequenceAssetLoader;->decodeAudio:Z
    invoke-static {v1}, Landroidx/media3/transformer/SequenceAssetLoader;->access$600(Landroidx/media3/transformer/SequenceAssetLoader;)Z

    move-result v1

    if-eqz v1, :cond_a1

    .line 444
    iget-object v0, p0, Landroidx/media3/transformer/SequenceAssetLoader$SampleConsumerWrapper;->sampleConsumer:Landroidx/media3/transformer/SampleConsumer;

    invoke-interface {v0}, Landroidx/media3/transformer/SampleConsumer;->queueInputBuffer()Z

    move-result v0

    invoke-static {v0}, Landroidx/media3/common/util/Assertions;->checkState(Z)V

    goto :goto_a8

    .line 446
    :cond_a1
    invoke-virtual {v0}, Landroidx/media3/decoder/DecoderInputBuffer;->clear()V

    const-wide/16 v1, 0x0

    .line 447
    iput-wide v1, v0, Landroidx/media3/decoder/DecoderInputBuffer;->timeUs:J

    .line 449
    :goto_a8
    iget-object v0, p0, Landroidx/media3/transformer/SequenceAssetLoader$SampleConsumerWrapper;->this$0:Landroidx/media3/transformer/SequenceAssetLoader;

    # getter for: Landroidx/media3/transformer/SequenceAssetLoader;->nonEndedTrackCount:Ljava/util/concurrent/atomic/AtomicInteger;
    invoke-static {v0}, Landroidx/media3/transformer/SequenceAssetLoader;->access$300(Landroidx/media3/transformer/SequenceAssetLoader;)Ljava/util/concurrent/atomic/AtomicInteger;

    move-result-object v0

    invoke-virtual {v0}, Ljava/util/concurrent/atomic/AtomicInteger;->get()I

    move-result v0

    if-nez v0, :cond_b7

    .line 450
    invoke-direct {p0}, Landroidx/media3/transformer/SequenceAssetLoader$SampleConsumerWrapper;->switchAssetLoader()V

    :cond_b7
    return v4

    .line 456
    :cond_b8
    iget-object v0, p0, Landroidx/media3/transformer/SequenceAssetLoader$SampleConsumerWrapper;->sampleConsumer:Landroidx/media3/transformer/SampleConsumer;

    invoke-interface {v0}, Landroidx/media3/transformer/SampleConsumer;->queueInputBuffer()Z

    move-result v0

    invoke-static {v0}, Landroidx/media3/common/util/Assertions;->checkState(Z)V

    return v4
.end method

.method public queueInputTexture(IJ)I
    .registers 8

    .line 501
    iget-wide v0, p0, Landroidx/media3/transformer/SequenceAssetLoader$SampleConsumerWrapper;->totalDurationUs:J

    add-long/2addr v0, p2

    .line 502
    iget-object v2, p0, Landroidx/media3/transformer/SequenceAssetLoader$SampleConsumerWrapper;->this$0:Landroidx/media3/transformer/SequenceAssetLoader;

    # getter for: Landroidx/media3/transformer/SequenceAssetLoader;->isLooping:Z
    invoke-static {v2}, Landroidx/media3/transformer/SequenceAssetLoader;->access$000(Landroidx/media3/transformer/SequenceAssetLoader;)Z

    move-result v2

    if-eqz v2, :cond_2b

    iget-object v2, p0, Landroidx/media3/transformer/SequenceAssetLoader$SampleConsumerWrapper;->this$0:Landroidx/media3/transformer/SequenceAssetLoader;

    # getter for: Landroidx/media3/transformer/SequenceAssetLoader;->maxSequenceDurationUs:J
    invoke-static {v2}, Landroidx/media3/transformer/SequenceAssetLoader;->access$100(Landroidx/media3/transformer/SequenceAssetLoader;)J

    move-result-wide v2

    cmp-long v0, v0, v2

    if-ltz v0, :cond_2b

    .line 503
    iget-object p1, p0, Landroidx/media3/transformer/SequenceAssetLoader$SampleConsumerWrapper;->this$0:Landroidx/media3/transformer/SequenceAssetLoader;

    # getter for: Landroidx/media3/transformer/SequenceAssetLoader;->isMaxSequenceDurationUsFinal:Z
    invoke-static {p1}, Landroidx/media3/transformer/SequenceAssetLoader;->access$200(Landroidx/media3/transformer/SequenceAssetLoader;)Z

    move-result p1

    if-eqz p1, :cond_29

    iget-boolean p1, p0, Landroidx/media3/transformer/SequenceAssetLoader$SampleConsumerWrapper;->videoLoopingEnded:Z

    if-nez p1, :cond_29

    const/4 p1, 0x1

    .line 504
    iput-boolean p1, p0, Landroidx/media3/transformer/SequenceAssetLoader$SampleConsumerWrapper;->videoLoopingEnded:Z

    .line 505
    invoke-virtual {p0}, Landroidx/media3/transformer/SequenceAssetLoader$SampleConsumerWrapper;->signalEndOfVideoInput()V

    const/4 p1, 0x3

    return p1

    :cond_29
    const/4 p1, 0x2

    return p1

    .line 510
    :cond_2b
    iget-object v0, p0, Landroidx/media3/transformer/SequenceAssetLoader$SampleConsumerWrapper;->sampleConsumer:Landroidx/media3/transformer/SampleConsumer;

    invoke-interface {v0, p1, p2, p3}, Landroidx/media3/transformer/SampleConsumer;->queueInputTexture(IJ)I

    move-result p1

    return p1
.end method

.method public registerVideoFrame(J)Z
    .registers 7

    .line 525
    iget-wide v0, p0, Landroidx/media3/transformer/SequenceAssetLoader$SampleConsumerWrapper;->totalDurationUs:J

    add-long/2addr v0, p1

    .line 526
    iget-object v2, p0, Landroidx/media3/transformer/SequenceAssetLoader$SampleConsumerWrapper;->this$0:Landroidx/media3/transformer/SequenceAssetLoader;

    # getter for: Landroidx/media3/transformer/SequenceAssetLoader;->isLooping:Z
    invoke-static {v2}, Landroidx/media3/transformer/SequenceAssetLoader;->access$000(Landroidx/media3/transformer/SequenceAssetLoader;)Z

    move-result v2

    if-eqz v2, :cond_29

    iget-object v2, p0, Landroidx/media3/transformer/SequenceAssetLoader$SampleConsumerWrapper;->this$0:Landroidx/media3/transformer/SequenceAssetLoader;

    # getter for: Landroidx/media3/transformer/SequenceAssetLoader;->maxSequenceDurationUs:J
    invoke-static {v2}, Landroidx/media3/transformer/SequenceAssetLoader;->access$100(Landroidx/media3/transformer/SequenceAssetLoader;)J

    move-result-wide v2

    cmp-long v0, v0, v2

    if-ltz v0, :cond_29

    .line 527
    iget-object p1, p0, Landroidx/media3/transformer/SequenceAssetLoader$SampleConsumerWrapper;->this$0:Landroidx/media3/transformer/SequenceAssetLoader;

    # getter for: Landroidx/media3/transformer/SequenceAssetLoader;->isMaxSequenceDurationUsFinal:Z
    invoke-static {p1}, Landroidx/media3/transformer/SequenceAssetLoader;->access$200(Landroidx/media3/transformer/SequenceAssetLoader;)Z

    move-result p1

    if-eqz p1, :cond_27

    iget-boolean p1, p0, Landroidx/media3/transformer/SequenceAssetLoader$SampleConsumerWrapper;->videoLoopingEnded:Z

    if-nez p1, :cond_27

    const/4 p1, 0x1

    .line 528
    iput-boolean p1, p0, Landroidx/media3/transformer/SequenceAssetLoader$SampleConsumerWrapper;->videoLoopingEnded:Z

    .line 529
    invoke-virtual {p0}, Landroidx/media3/transformer/SequenceAssetLoader$SampleConsumerWrapper;->signalEndOfVideoInput()V

    :cond_27
    const/4 p1, 0x0

    return p1

    .line 534
    :cond_29
    iget-object v0, p0, Landroidx/media3/transformer/SequenceAssetLoader$SampleConsumerWrapper;->sampleConsumer:Landroidx/media3/transformer/SampleConsumer;

    invoke-interface {v0, p1, p2}, Landroidx/media3/transformer/SampleConsumer;->registerVideoFrame(J)Z

    move-result p1

    return p1
.end method

.method public setOnInputFrameProcessedListener(Landroidx/media3/common/OnInputFrameProcessedListener;)V
    .registers 3

    .line 491
    iget-object v0, p0, Landroidx/media3/transformer/SequenceAssetLoader$SampleConsumerWrapper;->sampleConsumer:Landroidx/media3/transformer/SampleConsumer;

    invoke-interface {v0, p1}, Landroidx/media3/transformer/SampleConsumer;->setOnInputFrameProcessedListener(Landroidx/media3/common/OnInputFrameProcessedListener;)V

    return-void
.end method

.method public setOnInputSurfaceReadyListener(Ljava/lang/Runnable;)V
    .registers 3

    .line 496
    iget-object v0, p0, Landroidx/media3/transformer/SequenceAssetLoader$SampleConsumerWrapper;->sampleConsumer:Landroidx/media3/transformer/SampleConsumer;

    invoke-interface {v0, p1}, Landroidx/media3/transformer/SampleConsumer;->setOnInputSurfaceReadyListener(Ljava/lang/Runnable;)V

    return-void
.end method

.method public signalEndOfVideoInput()V
    .registers 4

    .line 539
    iget-object v0, p0, Landroidx/media3/transformer/SequenceAssetLoader$SampleConsumerWrapper;->this$0:Landroidx/media3/transformer/SequenceAssetLoader;

    # getter for: Landroidx/media3/transformer/SequenceAssetLoader;->nonEndedTrackCount:Ljava/util/concurrent/atomic/AtomicInteger;
    invoke-static {v0}, Landroidx/media3/transformer/SequenceAssetLoader;->access$300(Landroidx/media3/transformer/SequenceAssetLoader;)Ljava/util/concurrent/atomic/AtomicInteger;

    move-result-object v0

    invoke-virtual {v0}, Ljava/util/concurrent/atomic/AtomicInteger;->decrementAndGet()I

    .line 541
    iget-object v0, p0, Landroidx/media3/transformer/SequenceAssetLoader$SampleConsumerWrapper;->this$0:Landroidx/media3/transformer/SequenceAssetLoader;

    # getter for: Landroidx/media3/transformer/SequenceAssetLoader;->isLooping:Z
    invoke-static {v0}, Landroidx/media3/transformer/SequenceAssetLoader;->access$000(Landroidx/media3/transformer/SequenceAssetLoader;)Z

    move-result v0

    if-eqz v0, :cond_14

    iget-boolean v0, p0, Landroidx/media3/transformer/SequenceAssetLoader$SampleConsumerWrapper;->videoLoopingEnded:Z

    goto :goto_2b

    :cond_14
    iget-object v0, p0, Landroidx/media3/transformer/SequenceAssetLoader$SampleConsumerWrapper;->this$0:Landroidx/media3/transformer/SequenceAssetLoader;

    # getter for: Landroidx/media3/transformer/SequenceAssetLoader;->currentMediaItemIndex:I
    invoke-static {v0}, Landroidx/media3/transformer/SequenceAssetLoader;->access$400(Landroidx/media3/transformer/SequenceAssetLoader;)I

    move-result v0

    iget-object v1, p0, Landroidx/media3/transformer/SequenceAssetLoader$SampleConsumerWrapper;->this$0:Landroidx/media3/transformer/SequenceAssetLoader;

    # getter for: Landroidx/media3/transformer/SequenceAssetLoader;->editedMediaItems:Ljava/util/List;
    invoke-static {v1}, Landroidx/media3/transformer/SequenceAssetLoader;->access$500(Landroidx/media3/transformer/SequenceAssetLoader;)Ljava/util/List;

    move-result-object v1

    invoke-interface {v1}, Ljava/util/List;->size()I

    move-result v1

    const/4 v2, 0x1

    sub-int/2addr v1, v2

    if-ne v0, v1, :cond_2a

    move v0, v2

    goto :goto_2b

    :cond_2a
    const/4 v0, 0x0

    :goto_2b
    if-eqz v0, :cond_33

    .line 543
    iget-object v0, p0, Landroidx/media3/transformer/SequenceAssetLoader$SampleConsumerWrapper;->sampleConsumer:Landroidx/media3/transformer/SampleConsumer;

    invoke-interface {v0}, Landroidx/media3/transformer/SampleConsumer;->signalEndOfVideoInput()V

    return-void

    .line 544
    :cond_33
    iget-object v0, p0, Landroidx/media3/transformer/SequenceAssetLoader$SampleConsumerWrapper;->this$0:Landroidx/media3/transformer/SequenceAssetLoader;

    # getter for: Landroidx/media3/transformer/SequenceAssetLoader;->nonEndedTrackCount:Ljava/util/concurrent/atomic/AtomicInteger;
    invoke-static {v0}, Landroidx/media3/transformer/SequenceAssetLoader;->access$300(Landroidx/media3/transformer/SequenceAssetLoader;)Ljava/util/concurrent/atomic/AtomicInteger;

    move-result-object v0

    invoke-virtual {v0}, Ljava/util/concurrent/atomic/AtomicInteger;->get()I

    move-result v0

    if-nez v0, :cond_42

    .line 545
    invoke-direct {p0}, Landroidx/media3/transformer/SequenceAssetLoader$SampleConsumerWrapper;->switchAssetLoader()V

    :cond_42
    return-void
.end method
