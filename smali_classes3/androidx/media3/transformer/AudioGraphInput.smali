.class final Landroidx/media3/transformer/AudioGraphInput;
.super Ljava/lang/Object;
.source "AudioGraphInput.java"

# interfaces
.implements Landroidx/media3/transformer/GraphInput;


# annotations
.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Landroidx/media3/transformer/AudioGraphInput$MediaItemChange;
    }
.end annotation


# static fields
.field private static final MAX_AUDIO_DRIFT_ALLOWED_US:J = 0x7d0L

.field private static final MAX_INPUT_BUFFER_COUNT:I = 0xa


# instance fields
.field private audioProcessingPipeline:Landroidx/media3/common/audio/AudioProcessingPipeline;

.field private final availableInputBuffers:Ljava/util/Queue;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/Queue<",
            "Landroidx/media3/decoder/DecoderInputBuffer;",
            ">;"
        }
    .end annotation
.end field

.field private currentInputBufferBeingOutput:Landroidx/media3/decoder/DecoderInputBuffer;

.field private currentItemExpectedInputDurationUs:J

.field private currentItemInputBytesRead:J

.field private currentItemSilenceAppended:Z

.field private inputBlocked:Z

.field private isCurrentItemLast:Z

.field private final outputAudioFormat:Landroidx/media3/common/audio/AudioProcessor$AudioFormat;

.field private final pendingInputBuffers:Ljava/util/Queue;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/Queue<",
            "Landroidx/media3/decoder/DecoderInputBuffer;",
            ">;"
        }
    .end annotation
.end field

.field private final pendingMediaItemChanges:Ljava/util/Queue;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/Queue<",
            "Landroidx/media3/transformer/AudioGraphInput$MediaItemChange;",
            ">;"
        }
    .end annotation
.end field

.field private processedFirstMediaItemChange:Z

.field private queueEndOfStreamAfterSilence:Z

.field private receivedEndOfStreamFromInput:Z

.field private silentAudioGenerator:Landroidx/media3/transformer/SilentAudioGenerator;

.field private final startTimeUs:Ljava/util/concurrent/atomic/AtomicLong;


# direct methods
.method public constructor <init>(Landroidx/media3/common/audio/AudioProcessor$AudioFormat;Landroidx/media3/transformer/EditedMediaItem;Landroidx/media3/common/Format;)V
    .registers 10
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Landroidx/media3/common/audio/AudioProcessor$UnhandledAudioFormatException;
        }
    .end annotation

    .line 91
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 92
    new-instance v0, Landroidx/media3/common/audio/AudioProcessor$AudioFormat;

    invoke-direct {v0, p3}, Landroidx/media3/common/audio/AudioProcessor$AudioFormat;-><init>(Landroidx/media3/common/Format;)V

    .line 93
    invoke-static {v0}, Landroidx/media3/transformer/AudioGraph;->isInputAudioFormatValid(Landroidx/media3/common/audio/AudioProcessor$AudioFormat;)Z

    move-result v1

    invoke-static {v1, v0}, Landroidx/media3/common/util/Assertions;->checkArgument(ZLjava/lang/Object;)V

    .line 96
    new-instance v1, Ljava/util/concurrent/ConcurrentLinkedQueue;

    invoke-direct {v1}, Ljava/util/concurrent/ConcurrentLinkedQueue;-><init>()V

    iput-object v1, p0, Landroidx/media3/transformer/AudioGraphInput;->availableInputBuffers:Ljava/util/Queue;

    const/4 v1, 0x0

    .line 97
    invoke-static {v1}, Ljava/nio/ByteBuffer;->allocateDirect(I)Ljava/nio/ByteBuffer;

    move-result-object v2

    invoke-static {}, Ljava/nio/ByteOrder;->nativeOrder()Ljava/nio/ByteOrder;

    move-result-object v3

    invoke-virtual {v2, v3}, Ljava/nio/ByteBuffer;->order(Ljava/nio/ByteOrder;)Ljava/nio/ByteBuffer;

    move-result-object v2

    move v3, v1

    :goto_24
    const/16 v4, 0xa

    const/4 v5, 0x2

    if-ge v3, v4, :cond_38

    .line 99
    new-instance v4, Landroidx/media3/decoder/DecoderInputBuffer;

    invoke-direct {v4, v5}, Landroidx/media3/decoder/DecoderInputBuffer;-><init>(I)V

    .line 100
    iput-object v2, v4, Landroidx/media3/decoder/DecoderInputBuffer;->data:Ljava/nio/ByteBuffer;

    .line 101
    iget-object v5, p0, Landroidx/media3/transformer/AudioGraphInput;->availableInputBuffers:Ljava/util/Queue;

    invoke-interface {v5, v4}, Ljava/util/Queue;->add(Ljava/lang/Object;)Z

    add-int/lit8 v3, v3, 0x1

    goto :goto_24

    .line 103
    :cond_38
    new-instance v2, Ljava/util/concurrent/ConcurrentLinkedQueue;

    invoke-direct {v2}, Ljava/util/concurrent/ConcurrentLinkedQueue;-><init>()V

    iput-object v2, p0, Landroidx/media3/transformer/AudioGraphInput;->pendingInputBuffers:Ljava/util/Queue;

    .line 104
    new-instance v2, Ljava/util/concurrent/ConcurrentLinkedQueue;

    invoke-direct {v2}, Ljava/util/concurrent/ConcurrentLinkedQueue;-><init>()V

    iput-object v2, p0, Landroidx/media3/transformer/AudioGraphInput;->pendingMediaItemChanges:Ljava/util/Queue;

    .line 105
    new-instance v2, Landroidx/media3/transformer/SilentAudioGenerator;

    invoke-direct {v2, v0}, Landroidx/media3/transformer/SilentAudioGenerator;-><init>(Landroidx/media3/common/audio/AudioProcessor$AudioFormat;)V

    iput-object v2, p0, Landroidx/media3/transformer/AudioGraphInput;->silentAudioGenerator:Landroidx/media3/transformer/SilentAudioGenerator;

    .line 107
    invoke-static {p2, p3, v0, p1}, Landroidx/media3/transformer/AudioGraphInput;->configureProcessing(Landroidx/media3/transformer/EditedMediaItem;Landroidx/media3/common/Format;Landroidx/media3/common/audio/AudioProcessor$AudioFormat;Landroidx/media3/common/audio/AudioProcessor$AudioFormat;)Landroidx/media3/common/audio/AudioProcessingPipeline;

    move-result-object p1

    iput-object p1, p0, Landroidx/media3/transformer/AudioGraphInput;->audioProcessingPipeline:Landroidx/media3/common/audio/AudioProcessingPipeline;

    .line 110
    invoke-virtual {p1}, Landroidx/media3/common/audio/AudioProcessingPipeline;->flush()V

    .line 111
    iget-object p1, p0, Landroidx/media3/transformer/AudioGraphInput;->audioProcessingPipeline:Landroidx/media3/common/audio/AudioProcessingPipeline;

    invoke-virtual {p1}, Landroidx/media3/common/audio/AudioProcessingPipeline;->getOutputAudioFormat()Landroidx/media3/common/audio/AudioProcessor$AudioFormat;

    move-result-object p1

    iput-object p1, p0, Landroidx/media3/transformer/AudioGraphInput;->outputAudioFormat:Landroidx/media3/common/audio/AudioProcessor$AudioFormat;

    .line 112
    iget p2, p1, Landroidx/media3/common/audio/AudioProcessor$AudioFormat;->encoding:I

    if-ne p2, v5, :cond_63

    const/4 v1, 0x1

    :cond_63
    invoke-static {v1, p1}, Landroidx/media3/common/util/Assertions;->checkArgument(ZLjava/lang/Object;)V

    .line 114
    new-instance p1, Ljava/util/concurrent/atomic/AtomicLong;

    const-wide p2, -0x7fffffffffffffffL    # -4.9E-324

    invoke-direct {p1, p2, p3}, Ljava/util/concurrent/atomic/AtomicLong;-><init>(J)V

    iput-object p1, p0, Landroidx/media3/transformer/AudioGraphInput;->startTimeUs:Ljava/util/concurrent/atomic/AtomicLong;

    .line 115
    iput-wide p2, p0, Landroidx/media3/transformer/AudioGraphInput;->currentItemExpectedInputDurationUs:J

    return-void
.end method

.method private appendSilence()V
    .registers 6

    .line 489
    iget-object v0, p0, Landroidx/media3/transformer/AudioGraphInput;->silentAudioGenerator:Landroidx/media3/transformer/SilentAudioGenerator;

    iget-wide v1, p0, Landroidx/media3/transformer/AudioGraphInput;->currentItemExpectedInputDurationUs:J

    .line 490
    invoke-direct {p0}, Landroidx/media3/transformer/AudioGraphInput;->currentItemActualInputDurationUs()J

    move-result-wide v3

    sub-long/2addr v1, v3

    .line 489
    invoke-virtual {v0, v1, v2}, Landroidx/media3/transformer/SilentAudioGenerator;->addSilence(J)V

    const/4 v0, 0x1

    .line 491
    iput-boolean v0, p0, Landroidx/media3/transformer/AudioGraphInput;->currentItemSilenceAppended:Z

    .line 492
    iget-boolean v1, p0, Landroidx/media3/transformer/AudioGraphInput;->isCurrentItemLast:Z

    if-eqz v1, :cond_15

    .line 493
    iput-boolean v0, p0, Landroidx/media3/transformer/AudioGraphInput;->queueEndOfStreamAfterSilence:Z

    :cond_15
    return-void
.end method

.method private clearAndAddToAvailableBuffers(Landroidx/media3/decoder/DecoderInputBuffer;)V
    .registers 4

    .line 428
    invoke-virtual {p1}, Landroidx/media3/decoder/DecoderInputBuffer;->clear()V

    const-wide/16 v0, 0x0

    .line 429
    iput-wide v0, p1, Landroidx/media3/decoder/DecoderInputBuffer;->timeUs:J

    .line 430
    iget-object v0, p0, Landroidx/media3/transformer/AudioGraphInput;->availableInputBuffers:Ljava/util/Queue;

    invoke-interface {v0, p1}, Ljava/util/Queue;->add(Ljava/lang/Object;)Z

    return-void
.end method

.method private configureForPendingMediaItemChange()V
    .registers 9
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Landroidx/media3/common/audio/AudioProcessor$UnhandledAudioFormatException;
        }
    .end annotation

    .line 440
    iget-object v0, p0, Landroidx/media3/transformer/AudioGraphInput;->pendingMediaItemChanges:Ljava/util/Queue;

    invoke-interface {v0}, Ljava/util/Queue;->poll()Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Landroidx/media3/transformer/AudioGraphInput$MediaItemChange;

    invoke-static {v0}, Landroidx/media3/common/util/Assertions;->checkStateNotNull(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Landroidx/media3/transformer/AudioGraphInput$MediaItemChange;

    const-wide/16 v1, 0x0

    .line 442
    iput-wide v1, p0, Landroidx/media3/transformer/AudioGraphInput;->currentItemInputBytesRead:J

    .line 443
    iget-boolean v3, v0, Landroidx/media3/transformer/AudioGraphInput$MediaItemChange;->isLast:Z

    iput-boolean v3, p0, Landroidx/media3/transformer/AudioGraphInput;->isCurrentItemLast:Z

    const/4 v3, 0x0

    .line 444
    iput-boolean v3, p0, Landroidx/media3/transformer/AudioGraphInput;->currentItemSilenceAppended:Z

    .line 446
    iget-object v4, v0, Landroidx/media3/transformer/AudioGraphInput$MediaItemChange;->format:Landroidx/media3/common/Format;

    if-eqz v4, :cond_30

    .line 447
    iget-wide v1, v0, Landroidx/media3/transformer/AudioGraphInput$MediaItemChange;->durationUs:J

    iput-wide v1, p0, Landroidx/media3/transformer/AudioGraphInput;->currentItemExpectedInputDurationUs:J

    .line 448
    new-instance v1, Landroidx/media3/common/audio/AudioProcessor$AudioFormat;

    iget-object v2, v0, Landroidx/media3/transformer/AudioGraphInput$MediaItemChange;->format:Landroidx/media3/common/Format;

    invoke-direct {v1, v2}, Landroidx/media3/common/audio/AudioProcessor$AudioFormat;-><init>(Landroidx/media3/common/Format;)V

    .line 449
    new-instance v2, Landroidx/media3/transformer/SilentAudioGenerator;

    invoke-direct {v2, v1}, Landroidx/media3/transformer/SilentAudioGenerator;-><init>(Landroidx/media3/common/audio/AudioProcessor$AudioFormat;)V

    iput-object v2, p0, Landroidx/media3/transformer/AudioGraphInput;->silentAudioGenerator:Landroidx/media3/transformer/SilentAudioGenerator;

    goto :goto_5d

    .line 452
    :cond_30
    iget-object v4, v0, Landroidx/media3/transformer/AudioGraphInput$MediaItemChange;->editedMediaItem:Landroidx/media3/transformer/EditedMediaItem;

    iget-object v4, v4, Landroidx/media3/transformer/EditedMediaItem;->effects:Landroidx/media3/transformer/Effects;

    iget-object v4, v4, Landroidx/media3/transformer/Effects;->audioProcessors:Lcom/google/common/collect/ImmutableList;

    invoke-virtual {v4}, Lcom/google/common/collect/ImmutableList;->isEmpty()Z

    move-result v4

    if-eqz v4, :cond_47

    .line 455
    iget-object v4, v0, Landroidx/media3/transformer/AudioGraphInput$MediaItemChange;->editedMediaItem:Landroidx/media3/transformer/EditedMediaItem;

    iget-wide v5, v0, Landroidx/media3/transformer/AudioGraphInput$MediaItemChange;->durationUs:J

    .line 456
    invoke-virtual {v4, v5, v6}, Landroidx/media3/transformer/EditedMediaItem;->getDurationAfterEffectsApplied(J)J

    move-result-wide v4

    iput-wide v4, p0, Landroidx/media3/transformer/AudioGraphInput;->currentItemExpectedInputDurationUs:J

    goto :goto_4b

    .line 460
    :cond_47
    iget-wide v4, v0, Landroidx/media3/transformer/AudioGraphInput$MediaItemChange;->durationUs:J

    iput-wide v4, p0, Landroidx/media3/transformer/AudioGraphInput;->currentItemExpectedInputDurationUs:J

    .line 462
    :goto_4b
    iget-object v4, p0, Landroidx/media3/transformer/AudioGraphInput;->silentAudioGenerator:Landroidx/media3/transformer/SilentAudioGenerator;

    iget-object v4, v4, Landroidx/media3/transformer/SilentAudioGenerator;->audioFormat:Landroidx/media3/common/audio/AudioProcessor$AudioFormat;

    .line 463
    iget-object v5, p0, Landroidx/media3/transformer/AudioGraphInput;->startTimeUs:Ljava/util/concurrent/atomic/AtomicLong;

    const-wide v6, -0x7fffffffffffffffL    # -4.9E-324

    invoke-virtual {v5, v6, v7, v1, v2}, Ljava/util/concurrent/atomic/AtomicLong;->compareAndSet(JJ)Z

    .line 464
    invoke-direct {p0}, Landroidx/media3/transformer/AudioGraphInput;->appendSilence()V

    move-object v1, v4

    .line 467
    :goto_5d
    iget-boolean v2, p0, Landroidx/media3/transformer/AudioGraphInput;->processedFirstMediaItemChange:Z

    if-eqz v2, :cond_6d

    .line 469
    iget-object v2, v0, Landroidx/media3/transformer/AudioGraphInput$MediaItemChange;->editedMediaItem:Landroidx/media3/transformer/EditedMediaItem;

    iget-object v0, v0, Landroidx/media3/transformer/AudioGraphInput$MediaItemChange;->format:Landroidx/media3/common/Format;

    iget-object v4, p0, Landroidx/media3/transformer/AudioGraphInput;->outputAudioFormat:Landroidx/media3/common/audio/AudioProcessor$AudioFormat;

    .line 470
    invoke-static {v2, v0, v1, v4}, Landroidx/media3/transformer/AudioGraphInput;->configureProcessing(Landroidx/media3/transformer/EditedMediaItem;Landroidx/media3/common/Format;Landroidx/media3/common/audio/AudioProcessor$AudioFormat;Landroidx/media3/common/audio/AudioProcessor$AudioFormat;)Landroidx/media3/common/audio/AudioProcessingPipeline;

    move-result-object v0

    iput-object v0, p0, Landroidx/media3/transformer/AudioGraphInput;->audioProcessingPipeline:Landroidx/media3/common/audio/AudioProcessingPipeline;

    .line 476
    :cond_6d
    iget-object v0, p0, Landroidx/media3/transformer/AudioGraphInput;->audioProcessingPipeline:Landroidx/media3/common/audio/AudioProcessingPipeline;

    invoke-virtual {v0}, Landroidx/media3/common/audio/AudioProcessingPipeline;->flush()V

    .line 477
    iput-boolean v3, p0, Landroidx/media3/transformer/AudioGraphInput;->receivedEndOfStreamFromInput:Z

    const/4 v0, 0x1

    .line 478
    iput-boolean v0, p0, Landroidx/media3/transformer/AudioGraphInput;->processedFirstMediaItemChange:Z

    return-void
.end method

.method private static configureProcessing(Landroidx/media3/transformer/EditedMediaItem;Landroidx/media3/common/Format;Landroidx/media3/common/audio/AudioProcessor$AudioFormat;Landroidx/media3/common/audio/AudioProcessor$AudioFormat;)Landroidx/media3/common/audio/AudioProcessingPipeline;
    .registers 8
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Landroidx/media3/common/audio/AudioProcessor$UnhandledAudioFormatException;
        }
    .end annotation

    .line 518
    new-instance v0, Lcom/google/common/collect/ImmutableList$Builder;

    invoke-direct {v0}, Lcom/google/common/collect/ImmutableList$Builder;-><init>()V

    .line 519
    iget-boolean v1, p0, Landroidx/media3/transformer/EditedMediaItem;->flattenForSlowMotion:Z

    if-eqz v1, :cond_1e

    if-eqz p1, :cond_1e

    iget-object v1, p1, Landroidx/media3/common/Format;->metadata:Landroidx/media3/common/Metadata;

    if-eqz v1, :cond_1e

    .line 522
    new-instance v1, Landroidx/media3/common/audio/SpeedChangingAudioProcessor;

    new-instance v2, Landroidx/media3/transformer/SegmentSpeedProvider;

    iget-object p1, p1, Landroidx/media3/common/Format;->metadata:Landroidx/media3/common/Metadata;

    invoke-direct {v2, p1}, Landroidx/media3/transformer/SegmentSpeedProvider;-><init>(Landroidx/media3/common/Metadata;)V

    invoke-direct {v1, v2}, Landroidx/media3/common/audio/SpeedChangingAudioProcessor;-><init>(Landroidx/media3/common/audio/SpeedProvider;)V

    invoke-virtual {v0, v1}, Lcom/google/common/collect/ImmutableList$Builder;->add(Ljava/lang/Object;)Lcom/google/common/collect/ImmutableList$Builder;

    .line 525
    :cond_1e
    iget-object p0, p0, Landroidx/media3/transformer/EditedMediaItem;->effects:Landroidx/media3/transformer/Effects;

    iget-object p0, p0, Landroidx/media3/transformer/Effects;->audioProcessors:Lcom/google/common/collect/ImmutableList;

    invoke-virtual {v0, p0}, Lcom/google/common/collect/ImmutableList$Builder;->addAll(Ljava/lang/Iterable;)Lcom/google/common/collect/ImmutableList$Builder;

    .line 527
    iget p0, p3, Landroidx/media3/common/audio/AudioProcessor$AudioFormat;->sampleRate:I

    const/4 p1, -0x1

    if-eq p0, p1, :cond_37

    .line 528
    new-instance p0, Landroidx/media3/common/audio/SonicAudioProcessor;

    invoke-direct {p0}, Landroidx/media3/common/audio/SonicAudioProcessor;-><init>()V

    .line 529
    iget v1, p3, Landroidx/media3/common/audio/AudioProcessor$AudioFormat;->sampleRate:I

    invoke-virtual {p0, v1}, Landroidx/media3/common/audio/SonicAudioProcessor;->setOutputSampleRateHz(I)V

    .line 530
    invoke-virtual {v0, p0}, Lcom/google/common/collect/ImmutableList$Builder;->add(Ljava/lang/Object;)Lcom/google/common/collect/ImmutableList$Builder;

    .line 535
    :cond_37
    iget p0, p3, Landroidx/media3/common/audio/AudioProcessor$AudioFormat;->channelCount:I

    const/4 v1, 0x2

    const/4 v2, 0x1

    if-eq p0, v2, :cond_41

    iget p0, p3, Landroidx/media3/common/audio/AudioProcessor$AudioFormat;->channelCount:I

    if-ne p0, v1, :cond_5b

    .line 537
    :cond_41
    new-instance p0, Landroidx/media3/common/audio/ChannelMixingAudioProcessor;

    invoke-direct {p0}, Landroidx/media3/common/audio/ChannelMixingAudioProcessor;-><init>()V

    .line 538
    iget v3, p3, Landroidx/media3/common/audio/AudioProcessor$AudioFormat;->channelCount:I

    .line 539
    invoke-static {v2, v3}, Landroidx/media3/common/audio/ChannelMixingMatrix;->create(II)Landroidx/media3/common/audio/ChannelMixingMatrix;

    move-result-object v2

    .line 538
    invoke-virtual {p0, v2}, Landroidx/media3/common/audio/ChannelMixingAudioProcessor;->putChannelMixingMatrix(Landroidx/media3/common/audio/ChannelMixingMatrix;)V

    .line 541
    iget v2, p3, Landroidx/media3/common/audio/AudioProcessor$AudioFormat;->channelCount:I

    .line 542
    invoke-static {v1, v2}, Landroidx/media3/common/audio/ChannelMixingMatrix;->create(II)Landroidx/media3/common/audio/ChannelMixingMatrix;

    move-result-object v1

    .line 541
    invoke-virtual {p0, v1}, Landroidx/media3/common/audio/ChannelMixingAudioProcessor;->putChannelMixingMatrix(Landroidx/media3/common/audio/ChannelMixingMatrix;)V

    .line 544
    invoke-virtual {v0, p0}, Lcom/google/common/collect/ImmutableList$Builder;->add(Ljava/lang/Object;)Lcom/google/common/collect/ImmutableList$Builder;

    .line 547
    :cond_5b
    new-instance p0, Landroidx/media3/common/audio/AudioProcessingPipeline;

    .line 548
    invoke-virtual {v0}, Lcom/google/common/collect/ImmutableList$Builder;->build()Lcom/google/common/collect/ImmutableList;

    move-result-object v0

    invoke-direct {p0, v0}, Landroidx/media3/common/audio/AudioProcessingPipeline;-><init>(Lcom/google/common/collect/ImmutableList;)V

    .line 549
    invoke-virtual {p0, p2}, Landroidx/media3/common/audio/AudioProcessingPipeline;->configure(Landroidx/media3/common/audio/AudioProcessor$AudioFormat;)Landroidx/media3/common/audio/AudioProcessor$AudioFormat;

    move-result-object v0

    .line 550
    iget v1, p3, Landroidx/media3/common/audio/AudioProcessor$AudioFormat;->sampleRate:I

    if-eq v1, p1, :cond_72

    iget v1, p3, Landroidx/media3/common/audio/AudioProcessor$AudioFormat;->sampleRate:I

    iget v2, v0, Landroidx/media3/common/audio/AudioProcessor$AudioFormat;->sampleRate:I

    if-ne v1, v2, :cond_87

    :cond_72
    iget v1, p3, Landroidx/media3/common/audio/AudioProcessor$AudioFormat;->channelCount:I

    if-eq v1, p1, :cond_7c

    iget v1, p3, Landroidx/media3/common/audio/AudioProcessor$AudioFormat;->channelCount:I

    iget v2, v0, Landroidx/media3/common/audio/AudioProcessor$AudioFormat;->channelCount:I

    if-ne v1, v2, :cond_87

    :cond_7c
    iget v1, p3, Landroidx/media3/common/audio/AudioProcessor$AudioFormat;->encoding:I

    if-eq v1, p1, :cond_8f

    iget p1, p3, Landroidx/media3/common/audio/AudioProcessor$AudioFormat;->encoding:I

    iget p3, v0, Landroidx/media3/common/audio/AudioProcessor$AudioFormat;->encoding:I

    if-ne p1, p3, :cond_87

    goto :goto_8f

    .line 556
    :cond_87
    new-instance p0, Landroidx/media3/common/audio/AudioProcessor$UnhandledAudioFormatException;

    const-string p1, "Audio can not be modified to match downstream format"

    invoke-direct {p0, p1, p2}, Landroidx/media3/common/audio/AudioProcessor$UnhandledAudioFormatException;-><init>(Ljava/lang/String;Landroidx/media3/common/audio/AudioProcessor$AudioFormat;)V

    throw p0

    :cond_8f
    :goto_8f
    return-object p0
.end method

.method private currentItemActualInputDurationUs()J
    .registers 5

    .line 498
    iget-wide v0, p0, Landroidx/media3/transformer/AudioGraphInput;->currentItemInputBytesRead:J

    iget-object v2, p0, Landroidx/media3/transformer/AudioGraphInput;->silentAudioGenerator:Landroidx/media3/transformer/SilentAudioGenerator;

    iget-object v2, v2, Landroidx/media3/transformer/SilentAudioGenerator;->audioFormat:Landroidx/media3/common/audio/AudioProcessor$AudioFormat;

    iget v2, v2, Landroidx/media3/common/audio/AudioProcessor$AudioFormat;->bytesPerFrame:I

    int-to-long v2, v2

    div-long/2addr v0, v2

    .line 499
    iget-object v2, p0, Landroidx/media3/transformer/AudioGraphInput;->silentAudioGenerator:Landroidx/media3/transformer/SilentAudioGenerator;

    iget-object v2, v2, Landroidx/media3/transformer/SilentAudioGenerator;->audioFormat:Landroidx/media3/common/audio/AudioProcessor$AudioFormat;

    iget v2, v2, Landroidx/media3/common/audio/AudioProcessor$AudioFormat;->sampleRate:I

    invoke-static {v0, v1, v2}, Landroidx/media3/common/util/Util;->sampleCountToDurationUs(JI)J

    move-result-wide v0

    return-wide v0
.end method

.method private feedOutputFromInput()Ljava/nio/ByteBuffer;
    .registers 7

    .line 359
    iget-object v0, p0, Landroidx/media3/transformer/AudioGraphInput;->silentAudioGenerator:Landroidx/media3/transformer/SilentAudioGenerator;

    invoke-virtual {v0}, Landroidx/media3/transformer/SilentAudioGenerator;->hasRemaining()Z

    move-result v0

    if-eqz v0, :cond_f

    .line 360
    iget-object v0, p0, Landroidx/media3/transformer/AudioGraphInput;->silentAudioGenerator:Landroidx/media3/transformer/SilentAudioGenerator;

    invoke-virtual {v0}, Landroidx/media3/transformer/SilentAudioGenerator;->getBuffer()Ljava/nio/ByteBuffer;

    move-result-object v0

    return-object v0

    .line 366
    :cond_f
    iget-object v0, p0, Landroidx/media3/transformer/AudioGraphInput;->currentInputBufferBeingOutput:Landroidx/media3/decoder/DecoderInputBuffer;

    if-eqz v0, :cond_30

    .line 367
    iget-object v0, v0, Landroidx/media3/decoder/DecoderInputBuffer;->data:Ljava/nio/ByteBuffer;

    invoke-static {v0}, Landroidx/media3/common/util/Assertions;->checkStateNotNull(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Ljava/nio/ByteBuffer;

    .line 368
    invoke-virtual {v0}, Ljava/nio/ByteBuffer;->hasRemaining()Z

    move-result v1

    if-eqz v1, :cond_22

    return-object v0

    .line 372
    :cond_22
    iget-object v0, p0, Landroidx/media3/transformer/AudioGraphInput;->currentInputBufferBeingOutput:Landroidx/media3/decoder/DecoderInputBuffer;

    invoke-static {v0}, Landroidx/media3/common/util/Assertions;->checkStateNotNull(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Landroidx/media3/decoder/DecoderInputBuffer;

    invoke-direct {p0, v0}, Landroidx/media3/transformer/AudioGraphInput;->clearAndAddToAvailableBuffers(Landroidx/media3/decoder/DecoderInputBuffer;)V

    const/4 v0, 0x0

    .line 373
    iput-object v0, p0, Landroidx/media3/transformer/AudioGraphInput;->currentInputBufferBeingOutput:Landroidx/media3/decoder/DecoderInputBuffer;

    .line 376
    :cond_30
    iget-object v0, p0, Landroidx/media3/transformer/AudioGraphInput;->pendingInputBuffers:Ljava/util/Queue;

    invoke-interface {v0}, Ljava/util/Queue;->poll()Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Landroidx/media3/decoder/DecoderInputBuffer;

    if-nez v0, :cond_4e

    .line 378
    iget-object v0, p0, Landroidx/media3/transformer/AudioGraphInput;->pendingMediaItemChanges:Ljava/util/Queue;

    invoke-interface {v0}, Ljava/util/Queue;->isEmpty()Z

    move-result v0

    if-nez v0, :cond_4b

    invoke-direct {p0}, Landroidx/media3/transformer/AudioGraphInput;->shouldAppendSilence()Z

    move-result v0

    if-eqz v0, :cond_4b

    .line 379
    invoke-direct {p0}, Landroidx/media3/transformer/AudioGraphInput;->appendSilence()V

    .line 381
    :cond_4b
    sget-object v0, Landroidx/media3/common/audio/AudioProcessor;->EMPTY_BUFFER:Ljava/nio/ByteBuffer;

    return-object v0

    .line 383
    :cond_4e
    iget-object v1, v0, Landroidx/media3/decoder/DecoderInputBuffer;->data:Ljava/nio/ByteBuffer;

    .line 384
    invoke-virtual {v0}, Landroidx/media3/decoder/DecoderInputBuffer;->isEndOfStream()Z

    move-result v2

    iput-boolean v2, p0, Landroidx/media3/transformer/AudioGraphInput;->receivedEndOfStreamFromInput:Z

    if-eqz v1, :cond_70

    .line 389
    invoke-virtual {v1}, Ljava/nio/ByteBuffer;->hasRemaining()Z

    move-result v2

    if-eqz v2, :cond_70

    iget-boolean v2, p0, Landroidx/media3/transformer/AudioGraphInput;->receivedEndOfStreamFromInput:Z

    if-eqz v2, :cond_63

    goto :goto_70

    .line 398
    :cond_63
    iput-object v0, p0, Landroidx/media3/transformer/AudioGraphInput;->currentInputBufferBeingOutput:Landroidx/media3/decoder/DecoderInputBuffer;

    .line 401
    iget-wide v2, p0, Landroidx/media3/transformer/AudioGraphInput;->currentItemInputBytesRead:J

    invoke-virtual {v1}, Ljava/nio/ByteBuffer;->remaining()I

    move-result v0

    int-to-long v4, v0

    add-long/2addr v2, v4

    iput-wide v2, p0, Landroidx/media3/transformer/AudioGraphInput;->currentItemInputBytesRead:J

    return-object v1

    .line 391
    :cond_70
    :goto_70
    invoke-direct {p0, v0}, Landroidx/media3/transformer/AudioGraphInput;->clearAndAddToAvailableBuffers(Landroidx/media3/decoder/DecoderInputBuffer;)V

    .line 392
    iget-boolean v0, p0, Landroidx/media3/transformer/AudioGraphInput;->receivedEndOfStreamFromInput:Z

    if-eqz v0, :cond_80

    invoke-direct {p0}, Landroidx/media3/transformer/AudioGraphInput;->shouldAppendSilence()Z

    move-result v0

    if-eqz v0, :cond_80

    .line 393
    invoke-direct {p0}, Landroidx/media3/transformer/AudioGraphInput;->appendSilence()V

    .line 395
    :cond_80
    sget-object v0, Landroidx/media3/common/audio/AudioProcessor;->EMPTY_BUFFER:Ljava/nio/ByteBuffer;

    return-object v0
.end method

.method private feedProcessingPipelineFromInput()Z
    .registers 8

    .line 309
    iget-object v0, p0, Landroidx/media3/transformer/AudioGraphInput;->silentAudioGenerator:Landroidx/media3/transformer/SilentAudioGenerator;

    invoke-virtual {v0}, Landroidx/media3/transformer/SilentAudioGenerator;->hasRemaining()Z

    move-result v0

    const/4 v1, 0x1

    const/4 v2, 0x0

    if-eqz v0, :cond_2b

    .line 310
    iget-object v0, p0, Landroidx/media3/transformer/AudioGraphInput;->silentAudioGenerator:Landroidx/media3/transformer/SilentAudioGenerator;

    invoke-virtual {v0}, Landroidx/media3/transformer/SilentAudioGenerator;->getBuffer()Ljava/nio/ByteBuffer;

    move-result-object v0

    .line 311
    iget-object v3, p0, Landroidx/media3/transformer/AudioGraphInput;->audioProcessingPipeline:Landroidx/media3/common/audio/AudioProcessingPipeline;

    invoke-virtual {v3, v0}, Landroidx/media3/common/audio/AudioProcessingPipeline;->queueInput(Ljava/nio/ByteBuffer;)V

    .line 312
    invoke-virtual {v0}, Ljava/nio/ByteBuffer;->hasRemaining()Z

    move-result v0

    if-eqz v0, :cond_1c

    return v2

    .line 315
    :cond_1c
    iget-object v0, p0, Landroidx/media3/transformer/AudioGraphInput;->silentAudioGenerator:Landroidx/media3/transformer/SilentAudioGenerator;

    invoke-virtual {v0}, Landroidx/media3/transformer/SilentAudioGenerator;->hasRemaining()Z

    move-result v0

    if-nez v0, :cond_2a

    .line 316
    iget-object v0, p0, Landroidx/media3/transformer/AudioGraphInput;->audioProcessingPipeline:Landroidx/media3/common/audio/AudioProcessingPipeline;

    invoke-virtual {v0}, Landroidx/media3/common/audio/AudioProcessingPipeline;->queueEndOfStream()V

    return v2

    :cond_2a
    return v1

    .line 322
    :cond_2b
    iget-object v0, p0, Landroidx/media3/transformer/AudioGraphInput;->pendingInputBuffers:Ljava/util/Queue;

    invoke-interface {v0}, Ljava/util/Queue;->peek()Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Landroidx/media3/decoder/DecoderInputBuffer;

    if-nez v0, :cond_4d

    .line 324
    iget-object v0, p0, Landroidx/media3/transformer/AudioGraphInput;->pendingMediaItemChanges:Ljava/util/Queue;

    invoke-interface {v0}, Ljava/util/Queue;->isEmpty()Z

    move-result v0

    if-nez v0, :cond_4c

    .line 325
    invoke-direct {p0}, Landroidx/media3/transformer/AudioGraphInput;->shouldAppendSilence()Z

    move-result v0

    if-eqz v0, :cond_47

    .line 326
    invoke-direct {p0}, Landroidx/media3/transformer/AudioGraphInput;->appendSilence()V

    return v1

    .line 329
    :cond_47
    iget-object v0, p0, Landroidx/media3/transformer/AudioGraphInput;->audioProcessingPipeline:Landroidx/media3/common/audio/AudioProcessingPipeline;

    invoke-virtual {v0}, Landroidx/media3/common/audio/AudioProcessingPipeline;->queueEndOfStream()V

    :cond_4c
    return v2

    .line 334
    :cond_4d
    invoke-virtual {v0}, Landroidx/media3/decoder/DecoderInputBuffer;->isEndOfStream()Z

    move-result v3

    if-eqz v3, :cond_7b

    .line 335
    invoke-direct {p0}, Landroidx/media3/transformer/AudioGraphInput;->shouldAppendSilence()Z

    move-result v0

    if-eqz v0, :cond_68

    .line 336
    invoke-direct {p0}, Landroidx/media3/transformer/AudioGraphInput;->appendSilence()V

    .line 337
    iget-object v0, p0, Landroidx/media3/transformer/AudioGraphInput;->pendingInputBuffers:Ljava/util/Queue;

    invoke-interface {v0}, Ljava/util/Queue;->remove()Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Landroidx/media3/decoder/DecoderInputBuffer;

    invoke-direct {p0, v0}, Landroidx/media3/transformer/AudioGraphInput;->clearAndAddToAvailableBuffers(Landroidx/media3/decoder/DecoderInputBuffer;)V

    return v1

    .line 340
    :cond_68
    iget-object v0, p0, Landroidx/media3/transformer/AudioGraphInput;->audioProcessingPipeline:Landroidx/media3/common/audio/AudioProcessingPipeline;

    invoke-virtual {v0}, Landroidx/media3/common/audio/AudioProcessingPipeline;->queueEndOfStream()V

    .line 341
    iput-boolean v1, p0, Landroidx/media3/transformer/AudioGraphInput;->receivedEndOfStreamFromInput:Z

    .line 342
    iget-object v0, p0, Landroidx/media3/transformer/AudioGraphInput;->pendingInputBuffers:Ljava/util/Queue;

    invoke-interface {v0}, Ljava/util/Queue;->remove()Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Landroidx/media3/decoder/DecoderInputBuffer;

    invoke-direct {p0, v0}, Landroidx/media3/transformer/AudioGraphInput;->clearAndAddToAvailableBuffers(Landroidx/media3/decoder/DecoderInputBuffer;)V

    return v2

    .line 346
    :cond_7b
    iget-object v0, v0, Landroidx/media3/decoder/DecoderInputBuffer;->data:Ljava/nio/ByteBuffer;

    invoke-static {v0}, Landroidx/media3/common/util/Assertions;->checkNotNull(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Ljava/nio/ByteBuffer;

    .line 347
    invoke-virtual {v0}, Ljava/nio/ByteBuffer;->remaining()I

    move-result v3

    int-to-long v3, v3

    .line 348
    iget-object v5, p0, Landroidx/media3/transformer/AudioGraphInput;->audioProcessingPipeline:Landroidx/media3/common/audio/AudioProcessingPipeline;

    invoke-virtual {v5, v0}, Landroidx/media3/common/audio/AudioProcessingPipeline;->queueInput(Ljava/nio/ByteBuffer;)V

    .line 349
    invoke-virtual {v0}, Ljava/nio/ByteBuffer;->remaining()I

    move-result v5

    int-to-long v5, v5

    sub-long/2addr v3, v5

    .line 350
    iget-wide v5, p0, Landroidx/media3/transformer/AudioGraphInput;->currentItemInputBytesRead:J

    add-long/2addr v5, v3

    iput-wide v5, p0, Landroidx/media3/transformer/AudioGraphInput;->currentItemInputBytesRead:J

    .line 351
    invoke-virtual {v0}, Ljava/nio/ByteBuffer;->hasRemaining()Z

    move-result v0

    if-eqz v0, :cond_9f

    return v2

    .line 354
    :cond_9f
    iget-object v0, p0, Landroidx/media3/transformer/AudioGraphInput;->pendingInputBuffers:Ljava/util/Queue;

    invoke-interface {v0}, Ljava/util/Queue;->remove()Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Landroidx/media3/decoder/DecoderInputBuffer;

    invoke-direct {p0, v0}, Landroidx/media3/transformer/AudioGraphInput;->clearAndAddToAvailableBuffers(Landroidx/media3/decoder/DecoderInputBuffer;)V

    return v1
.end method

.method private getOutputInternal()Ljava/nio/ByteBuffer;
    .registers 2

    .line 295
    iget-boolean v0, p0, Landroidx/media3/transformer/AudioGraphInput;->processedFirstMediaItemChange:Z

    if-nez v0, :cond_7

    .line 296
    sget-object v0, Landroidx/media3/common/audio/AudioProcessor;->EMPTY_BUFFER:Ljava/nio/ByteBuffer;

    return-object v0

    .line 299
    :cond_7
    iget-object v0, p0, Landroidx/media3/transformer/AudioGraphInput;->audioProcessingPipeline:Landroidx/media3/common/audio/AudioProcessingPipeline;

    invoke-virtual {v0}, Landroidx/media3/common/audio/AudioProcessingPipeline;->isOperational()Z

    move-result v0

    if-nez v0, :cond_14

    .line 300
    invoke-direct {p0}, Landroidx/media3/transformer/AudioGraphInput;->feedOutputFromInput()Ljava/nio/ByteBuffer;

    move-result-object v0

    return-object v0

    .line 304
    :cond_14
    :goto_14
    invoke-direct {p0}, Landroidx/media3/transformer/AudioGraphInput;->feedProcessingPipelineFromInput()Z

    move-result v0

    if-eqz v0, :cond_1b

    goto :goto_14

    .line 305
    :cond_1b
    iget-object v0, p0, Landroidx/media3/transformer/AudioGraphInput;->audioProcessingPipeline:Landroidx/media3/common/audio/AudioProcessingPipeline;

    invoke-virtual {v0}, Landroidx/media3/common/audio/AudioProcessingPipeline;->getOutput()Ljava/nio/ByteBuffer;

    move-result-object v0

    return-object v0
.end method

.method private hasDataToOutput()Z
    .registers 4

    .line 406
    iget-boolean v0, p0, Landroidx/media3/transformer/AudioGraphInput;->processedFirstMediaItemChange:Z

    const/4 v1, 0x0

    if-nez v0, :cond_6

    return v1

    .line 410
    :cond_6
    iget-object v0, p0, Landroidx/media3/transformer/AudioGraphInput;->currentInputBufferBeingOutput:Landroidx/media3/decoder/DecoderInputBuffer;

    const/4 v2, 0x1

    if-eqz v0, :cond_1a

    iget-object v0, v0, Landroidx/media3/decoder/DecoderInputBuffer;->data:Ljava/nio/ByteBuffer;

    if-eqz v0, :cond_1a

    iget-object v0, p0, Landroidx/media3/transformer/AudioGraphInput;->currentInputBufferBeingOutput:Landroidx/media3/decoder/DecoderInputBuffer;

    iget-object v0, v0, Landroidx/media3/decoder/DecoderInputBuffer;->data:Ljava/nio/ByteBuffer;

    .line 412
    invoke-virtual {v0}, Ljava/nio/ByteBuffer;->hasRemaining()Z

    move-result v0

    if-eqz v0, :cond_1a

    return v2

    .line 415
    :cond_1a
    iget-object v0, p0, Landroidx/media3/transformer/AudioGraphInput;->silentAudioGenerator:Landroidx/media3/transformer/SilentAudioGenerator;

    invoke-virtual {v0}, Landroidx/media3/transformer/SilentAudioGenerator;->hasRemaining()Z

    move-result v0

    if-eqz v0, :cond_23

    return v2

    .line 418
    :cond_23
    iget-object v0, p0, Landroidx/media3/transformer/AudioGraphInput;->pendingInputBuffers:Ljava/util/Queue;

    invoke-interface {v0}, Ljava/util/Queue;->isEmpty()Z

    move-result v0

    if-nez v0, :cond_2c

    return v2

    .line 421
    :cond_2c
    iget-object v0, p0, Landroidx/media3/transformer/AudioGraphInput;->audioProcessingPipeline:Landroidx/media3/common/audio/AudioProcessingPipeline;

    invoke-virtual {v0}, Landroidx/media3/common/audio/AudioProcessingPipeline;->isOperational()Z

    move-result v0

    if-eqz v0, :cond_3d

    iget-object v0, p0, Landroidx/media3/transformer/AudioGraphInput;->audioProcessingPipeline:Landroidx/media3/common/audio/AudioProcessingPipeline;

    invoke-virtual {v0}, Landroidx/media3/common/audio/AudioProcessingPipeline;->isEnded()Z

    move-result v0

    if-nez v0, :cond_3d

    return v2

    :cond_3d
    return v1
.end method

.method private shouldAppendSilence()Z
    .registers 5

    .line 482
    iget-boolean v0, p0, Landroidx/media3/transformer/AudioGraphInput;->currentItemSilenceAppended:Z

    if-nez v0, :cond_1c

    iget-wide v0, p0, Landroidx/media3/transformer/AudioGraphInput;->currentItemExpectedInputDurationUs:J

    const-wide v2, -0x7fffffffffffffffL    # -4.9E-324

    cmp-long v2, v0, v2

    if-eqz v2, :cond_1c

    .line 484
    invoke-direct {p0}, Landroidx/media3/transformer/AudioGraphInput;->currentItemActualInputDurationUs()J

    move-result-wide v2

    sub-long/2addr v0, v2

    const-wide/16 v2, 0x7d0

    cmp-long v0, v0, v2

    if-lez v0, :cond_1c

    const/4 v0, 0x1

    return v0

    :cond_1c
    const/4 v0, 0x0

    return v0
.end method


# virtual methods
.method public blockInput()V
    .registers 2

    const/4 v0, 0x1

    .line 215
    iput-boolean v0, p0, Landroidx/media3/transformer/AudioGraphInput;->inputBlocked:Z

    return-void
.end method

.method public flush()V
    .registers 5

    .line 236
    iget-object v0, p0, Landroidx/media3/transformer/AudioGraphInput;->pendingMediaItemChanges:Ljava/util/Queue;

    invoke-interface {v0}, Ljava/util/Queue;->clear()V

    const/4 v0, 0x1

    .line 237
    iput-boolean v0, p0, Landroidx/media3/transformer/AudioGraphInput;->processedFirstMediaItemChange:Z

    .line 238
    iget-object v1, p0, Landroidx/media3/transformer/AudioGraphInput;->availableInputBuffers:Ljava/util/Queue;

    invoke-interface {v1}, Ljava/util/Queue;->isEmpty()Z

    move-result v1

    if-nez v1, :cond_1b

    .line 241
    iget-object v1, p0, Landroidx/media3/transformer/AudioGraphInput;->availableInputBuffers:Ljava/util/Queue;

    invoke-interface {v1}, Ljava/util/Queue;->remove()Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Landroidx/media3/decoder/DecoderInputBuffer;

    invoke-direct {p0, v1}, Landroidx/media3/transformer/AudioGraphInput;->clearAndAddToAvailableBuffers(Landroidx/media3/decoder/DecoderInputBuffer;)V

    .line 243
    :cond_1b
    iget-object v1, p0, Landroidx/media3/transformer/AudioGraphInput;->currentInputBufferBeingOutput:Landroidx/media3/decoder/DecoderInputBuffer;

    if-eqz v1, :cond_25

    .line 244
    invoke-direct {p0, v1}, Landroidx/media3/transformer/AudioGraphInput;->clearAndAddToAvailableBuffers(Landroidx/media3/decoder/DecoderInputBuffer;)V

    const/4 v1, 0x0

    .line 245
    iput-object v1, p0, Landroidx/media3/transformer/AudioGraphInput;->currentInputBufferBeingOutput:Landroidx/media3/decoder/DecoderInputBuffer;

    .line 247
    :cond_25
    :goto_25
    iget-object v1, p0, Landroidx/media3/transformer/AudioGraphInput;->pendingInputBuffers:Ljava/util/Queue;

    invoke-interface {v1}, Ljava/util/Queue;->isEmpty()Z

    move-result v1

    if-nez v1, :cond_39

    .line 248
    iget-object v1, p0, Landroidx/media3/transformer/AudioGraphInput;->pendingInputBuffers:Ljava/util/Queue;

    invoke-interface {v1}, Ljava/util/Queue;->remove()Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Landroidx/media3/decoder/DecoderInputBuffer;

    invoke-direct {p0, v1}, Landroidx/media3/transformer/AudioGraphInput;->clearAndAddToAvailableBuffers(Landroidx/media3/decoder/DecoderInputBuffer;)V

    goto :goto_25

    .line 250
    :cond_39
    iget-object v1, p0, Landroidx/media3/transformer/AudioGraphInput;->availableInputBuffers:Ljava/util/Queue;

    invoke-interface {v1}, Ljava/util/Queue;->size()I

    move-result v1

    const/16 v2, 0xa

    const/4 v3, 0x0

    if-ne v1, v2, :cond_45

    goto :goto_46

    :cond_45
    move v0, v3

    :goto_46
    invoke-static {v0}, Landroidx/media3/common/util/Assertions;->checkState(Z)V

    .line 251
    iget-object v0, p0, Landroidx/media3/transformer/AudioGraphInput;->silentAudioGenerator:Landroidx/media3/transformer/SilentAudioGenerator;

    invoke-virtual {v0}, Landroidx/media3/transformer/SilentAudioGenerator;->flush()V

    .line 252
    iget-object v0, p0, Landroidx/media3/transformer/AudioGraphInput;->audioProcessingPipeline:Landroidx/media3/common/audio/AudioProcessingPipeline;

    invoke-virtual {v0}, Landroidx/media3/common/audio/AudioProcessingPipeline;->flush()V

    .line 253
    iput-boolean v3, p0, Landroidx/media3/transformer/AudioGraphInput;->receivedEndOfStreamFromInput:Z

    .line 254
    iput-boolean v3, p0, Landroidx/media3/transformer/AudioGraphInput;->queueEndOfStreamAfterSilence:Z

    .line 255
    iget-object v0, p0, Landroidx/media3/transformer/AudioGraphInput;->startTimeUs:Ljava/util/concurrent/atomic/AtomicLong;

    const-wide v1, -0x7fffffffffffffffL    # -4.9E-324

    invoke-virtual {v0, v1, v2}, Ljava/util/concurrent/atomic/AtomicLong;->set(J)V

    .line 256
    iput-wide v1, p0, Landroidx/media3/transformer/AudioGraphInput;->currentItemExpectedInputDurationUs:J

    const-wide/16 v0, 0x0

    .line 257
    iput-wide v0, p0, Landroidx/media3/transformer/AudioGraphInput;->currentItemInputBytesRead:J

    .line 258
    iput-boolean v3, p0, Landroidx/media3/transformer/AudioGraphInput;->currentItemSilenceAppended:Z

    .line 259
    iput-boolean v3, p0, Landroidx/media3/transformer/AudioGraphInput;->isCurrentItemLast:Z

    return-void
.end method

.method public getInputBuffer()Landroidx/media3/decoder/DecoderInputBuffer;
    .registers 2

    .line 180
    iget-boolean v0, p0, Landroidx/media3/transformer/AudioGraphInput;->inputBlocked:Z

    if-nez v0, :cond_16

    iget-object v0, p0, Landroidx/media3/transformer/AudioGraphInput;->pendingMediaItemChanges:Ljava/util/Queue;

    invoke-interface {v0}, Ljava/util/Queue;->isEmpty()Z

    move-result v0

    if-nez v0, :cond_d

    goto :goto_16

    .line 183
    :cond_d
    iget-object v0, p0, Landroidx/media3/transformer/AudioGraphInput;->availableInputBuffers:Ljava/util/Queue;

    invoke-interface {v0}, Ljava/util/Queue;->peek()Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Landroidx/media3/decoder/DecoderInputBuffer;

    return-object v0

    :cond_16
    :goto_16
    const/4 v0, 0x0

    return-object v0
.end method

.method public getOutput()Ljava/nio/ByteBuffer;
    .registers 3
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Landroidx/media3/common/audio/AudioProcessor$UnhandledAudioFormatException;
        }
    .end annotation

    .line 133
    invoke-direct {p0}, Landroidx/media3/transformer/AudioGraphInput;->getOutputInternal()Ljava/nio/ByteBuffer;

    move-result-object v0

    .line 135
    invoke-virtual {v0}, Ljava/nio/ByteBuffer;->hasRemaining()Z

    move-result v1

    if-eqz v1, :cond_b

    return-object v0

    .line 139
    :cond_b
    invoke-direct {p0}, Landroidx/media3/transformer/AudioGraphInput;->hasDataToOutput()Z

    move-result v0

    if-nez v0, :cond_1c

    iget-object v0, p0, Landroidx/media3/transformer/AudioGraphInput;->pendingMediaItemChanges:Ljava/util/Queue;

    invoke-interface {v0}, Ljava/util/Queue;->isEmpty()Z

    move-result v0

    if-nez v0, :cond_1c

    .line 140
    invoke-direct {p0}, Landroidx/media3/transformer/AudioGraphInput;->configureForPendingMediaItemChange()V

    .line 143
    :cond_1c
    sget-object v0, Landroidx/media3/common/audio/AudioProcessor;->EMPTY_BUFFER:Ljava/nio/ByteBuffer;

    return-object v0
.end method

.method public getOutputAudioFormat()Landroidx/media3/common/audio/AudioProcessor$AudioFormat;
    .registers 2

    .line 120
    iget-object v0, p0, Landroidx/media3/transformer/AudioGraphInput;->outputAudioFormat:Landroidx/media3/common/audio/AudioProcessor$AudioFormat;

    return-object v0
.end method

.method public getStartTimeUs()J
    .registers 3

    .line 206
    iget-object v0, p0, Landroidx/media3/transformer/AudioGraphInput;->startTimeUs:Ljava/util/concurrent/atomic/AtomicLong;

    invoke-virtual {v0}, Ljava/util/concurrent/atomic/AtomicLong;->get()J

    move-result-wide v0

    return-wide v0
.end method

.method public isEnded()Z
    .registers 7

    .line 277
    invoke-direct {p0}, Landroidx/media3/transformer/AudioGraphInput;->hasDataToOutput()Z

    move-result v0

    const/4 v1, 0x0

    if-eqz v0, :cond_8

    return v1

    .line 280
    :cond_8
    iget-object v0, p0, Landroidx/media3/transformer/AudioGraphInput;->pendingMediaItemChanges:Ljava/util/Queue;

    invoke-interface {v0}, Ljava/util/Queue;->isEmpty()Z

    move-result v0

    if-nez v0, :cond_11

    return v1

    .line 283
    :cond_11
    iget-wide v2, p0, Landroidx/media3/transformer/AudioGraphInput;->currentItemExpectedInputDurationUs:J

    const-wide v4, -0x7fffffffffffffffL    # -4.9E-324

    cmp-long v0, v2, v4

    const/4 v2, 0x1

    if-eqz v0, :cond_2b

    .line 287
    iget-boolean v0, p0, Landroidx/media3/transformer/AudioGraphInput;->isCurrentItemLast:Z

    if-eqz v0, :cond_2a

    iget-boolean v0, p0, Landroidx/media3/transformer/AudioGraphInput;->receivedEndOfStreamFromInput:Z

    if-nez v0, :cond_29

    iget-boolean v0, p0, Landroidx/media3/transformer/AudioGraphInput;->queueEndOfStreamAfterSilence:Z

    if-eqz v0, :cond_2a

    :cond_29
    return v2

    :cond_2a
    return v1

    .line 291
    :cond_2b
    iget-boolean v0, p0, Landroidx/media3/transformer/AudioGraphInput;->receivedEndOfStreamFromInput:Z

    if-nez v0, :cond_35

    iget-boolean v0, p0, Landroidx/media3/transformer/AudioGraphInput;->queueEndOfStreamAfterSilence:Z

    if-eqz v0, :cond_34

    goto :goto_35

    :cond_34
    return v1

    :cond_35
    :goto_35
    return v2
.end method

.method public onMediaItemChanged(Landroidx/media3/transformer/EditedMediaItem;JLandroidx/media3/common/Format;Z)V
    .registers 13

    if-nez p4, :cond_14

    const-wide v0, -0x7fffffffffffffffL    # -4.9E-324

    cmp-long v0, p2, v0

    if-eqz v0, :cond_d

    const/4 v0, 0x1

    goto :goto_e

    :cond_d
    const/4 v0, 0x0

    .line 160
    :goto_e
    const-string v1, "Could not generate silent audio because duration is unknown."

    invoke-static {v0, v1}, Landroidx/media3/common/util/Assertions;->checkState(ZLjava/lang/Object;)V

    goto :goto_29

    .line 164
    :cond_14
    iget-object v0, p4, Landroidx/media3/common/Format;->sampleMimeType:Ljava/lang/String;

    invoke-static {v0}, Landroidx/media3/common/MimeTypes;->isAudio(Ljava/lang/String;)Z

    move-result v0

    invoke-static {v0}, Landroidx/media3/common/util/Assertions;->checkState(Z)V

    .line 165
    new-instance v0, Landroidx/media3/common/audio/AudioProcessor$AudioFormat;

    invoke-direct {v0, p4}, Landroidx/media3/common/audio/AudioProcessor$AudioFormat;-><init>(Landroidx/media3/common/Format;)V

    .line 166
    invoke-static {v0}, Landroidx/media3/transformer/AudioGraph;->isInputAudioFormatValid(Landroidx/media3/common/audio/AudioProcessor$AudioFormat;)Z

    move-result v1

    invoke-static {v1, v0}, Landroidx/media3/common/util/Assertions;->checkState(ZLjava/lang/Object;)V

    .line 168
    :goto_29
    iget-object v0, p0, Landroidx/media3/transformer/AudioGraphInput;->pendingMediaItemChanges:Ljava/util/Queue;

    new-instance v1, Landroidx/media3/transformer/AudioGraphInput$MediaItemChange;

    move-object v2, p1

    move-wide v3, p2

    move-object v5, p4

    move v6, p5

    invoke-direct/range {v1 .. v6}, Landroidx/media3/transformer/AudioGraphInput$MediaItemChange;-><init>(Landroidx/media3/transformer/EditedMediaItem;JLandroidx/media3/common/Format;Z)V

    invoke-interface {v0, v1}, Ljava/util/Queue;->add(Ljava/lang/Object;)Z

    return-void
.end method

.method public queueInputBuffer()Z
    .registers 7

    .line 193
    iget-boolean v0, p0, Landroidx/media3/transformer/AudioGraphInput;->inputBlocked:Z

    if-eqz v0, :cond_6

    const/4 v0, 0x0

    return v0

    .line 196
    :cond_6
    iget-object v0, p0, Landroidx/media3/transformer/AudioGraphInput;->pendingMediaItemChanges:Ljava/util/Queue;

    invoke-interface {v0}, Ljava/util/Queue;->isEmpty()Z

    move-result v0

    invoke-static {v0}, Landroidx/media3/common/util/Assertions;->checkState(Z)V

    .line 197
    iget-object v0, p0, Landroidx/media3/transformer/AudioGraphInput;->availableInputBuffers:Ljava/util/Queue;

    invoke-interface {v0}, Ljava/util/Queue;->remove()Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Landroidx/media3/decoder/DecoderInputBuffer;

    .line 198
    iget-object v1, p0, Landroidx/media3/transformer/AudioGraphInput;->pendingInputBuffers:Ljava/util/Queue;

    invoke-interface {v1, v0}, Ljava/util/Queue;->add(Ljava/lang/Object;)Z

    .line 199
    iget-object v1, p0, Landroidx/media3/transformer/AudioGraphInput;->startTimeUs:Ljava/util/concurrent/atomic/AtomicLong;

    const-wide v2, -0x7fffffffffffffffL    # -4.9E-324

    iget-wide v4, v0, Landroidx/media3/decoder/DecoderInputBuffer;->timeUs:J

    invoke-virtual {v1, v2, v3, v4, v5}, Ljava/util/concurrent/atomic/AtomicLong;->compareAndSet(JJ)Z

    const/4 v0, 0x1

    return v0
.end method

.method public release()V
    .registers 2

    .line 268
    iget-object v0, p0, Landroidx/media3/transformer/AudioGraphInput;->audioProcessingPipeline:Landroidx/media3/common/audio/AudioProcessingPipeline;

    invoke-virtual {v0}, Landroidx/media3/common/audio/AudioProcessingPipeline;->reset()V

    return-void
.end method

.method public unblockInput()V
    .registers 2

    const/4 v0, 0x0

    .line 224
    iput-boolean v0, p0, Landroidx/media3/transformer/AudioGraphInput;->inputBlocked:Z

    return-void
.end method
