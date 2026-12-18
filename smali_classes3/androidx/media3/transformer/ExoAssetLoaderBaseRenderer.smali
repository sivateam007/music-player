.class abstract Landroidx/media3/transformer/ExoAssetLoaderBaseRenderer;
.super Landroidx/media3/exoplayer/BaseRenderer;
.source "ExoAssetLoaderBaseRenderer.java"


# instance fields
.field private final assetLoaderListener:Landroidx/media3/transformer/AssetLoader$Listener;

.field protected decoder:Landroidx/media3/transformer/Codec;

.field private final decoderInputBuffer:Landroidx/media3/decoder/DecoderInputBuffer;

.field private hasPendingConsumerInput:Z

.field private inputFormat:Landroidx/media3/common/Format;

.field protected isEnded:Z

.field private isRunning:Z

.field private final mediaClock:Landroidx/media3/transformer/TransformerMediaClock;

.field private outputFormat:Landroidx/media3/common/Format;

.field protected sampleConsumer:Landroidx/media3/transformer/SampleConsumer;

.field private shouldInitDecoder:Z

.field protected streamStartPositionUs:J


# direct methods
.method public constructor <init>(ILandroidx/media3/transformer/TransformerMediaClock;Landroidx/media3/transformer/AssetLoader$Listener;)V
    .registers 4

    .line 63
    invoke-direct {p0, p1}, Landroidx/media3/exoplayer/BaseRenderer;-><init>(I)V

    .line 64
    iput-object p2, p0, Landroidx/media3/transformer/ExoAssetLoaderBaseRenderer;->mediaClock:Landroidx/media3/transformer/TransformerMediaClock;

    .line 65
    iput-object p3, p0, Landroidx/media3/transformer/ExoAssetLoaderBaseRenderer;->assetLoaderListener:Landroidx/media3/transformer/AssetLoader$Listener;

    .line 66
    new-instance p1, Landroidx/media3/decoder/DecoderInputBuffer;

    const/4 p2, 0x0

    invoke-direct {p1, p2}, Landroidx/media3/decoder/DecoderInputBuffer;-><init>(I)V

    iput-object p1, p0, Landroidx/media3/transformer/ExoAssetLoaderBaseRenderer;->decoderInputBuffer:Landroidx/media3/decoder/DecoderInputBuffer;

    return-void
.end method

.method private ensureSampleConsumerInitialized()Z
    .registers 5
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Landroidx/media3/transformer/ExportException;
        }
    .end annotation

    .annotation runtime Lorg/checkerframework/checker/nullness/qual/EnsuresNonNullIf;
        expression = {
            "sampleConsumer"
        }
        result = true
    .end annotation

    .annotation runtime Lorg/checkerframework/checker/nullness/qual/RequiresNonNull;
        value = {
            "inputFormat"
        }
    .end annotation

    .line 253
    iget-object v0, p0, Landroidx/media3/transformer/ExoAssetLoaderBaseRenderer;->sampleConsumer:Landroidx/media3/transformer/SampleConsumer;

    const/4 v1, 0x1

    if-eqz v0, :cond_6

    return v1

    .line 257
    :cond_6
    iget-object v0, p0, Landroidx/media3/transformer/ExoAssetLoaderBaseRenderer;->outputFormat:Landroidx/media3/common/Format;

    const/4 v2, 0x0

    if-nez v0, :cond_31

    .line 258
    iget-object v0, p0, Landroidx/media3/transformer/ExoAssetLoaderBaseRenderer;->decoder:Landroidx/media3/transformer/Codec;

    if-eqz v0, :cond_29

    iget-object v0, p0, Landroidx/media3/transformer/ExoAssetLoaderBaseRenderer;->inputFormat:Landroidx/media3/common/Format;

    iget-object v0, v0, Landroidx/media3/common/Format;->sampleMimeType:Ljava/lang/String;

    .line 259
    invoke-static {v0}, Landroidx/media3/transformer/TransformerUtil;->getProcessedTrackType(Ljava/lang/String;)I

    move-result v0

    if-ne v0, v1, :cond_29

    .line 260
    iget-object v0, p0, Landroidx/media3/transformer/ExoAssetLoaderBaseRenderer;->decoder:Landroidx/media3/transformer/Codec;

    invoke-interface {v0}, Landroidx/media3/transformer/Codec;->getOutputFormat()Landroidx/media3/common/Format;

    move-result-object v0

    if-nez v0, :cond_22

    return v2

    .line 264
    :cond_22
    invoke-virtual {p0, v0}, Landroidx/media3/transformer/ExoAssetLoaderBaseRenderer;->overrideOutputFormat(Landroidx/media3/common/Format;)Landroidx/media3/common/Format;

    move-result-object v0

    iput-object v0, p0, Landroidx/media3/transformer/ExoAssetLoaderBaseRenderer;->outputFormat:Landroidx/media3/common/Format;

    goto :goto_31

    .line 268
    :cond_29
    iget-object v0, p0, Landroidx/media3/transformer/ExoAssetLoaderBaseRenderer;->inputFormat:Landroidx/media3/common/Format;

    invoke-virtual {p0, v0}, Landroidx/media3/transformer/ExoAssetLoaderBaseRenderer;->overrideOutputFormat(Landroidx/media3/common/Format;)Landroidx/media3/common/Format;

    move-result-object v0

    iput-object v0, p0, Landroidx/media3/transformer/ExoAssetLoaderBaseRenderer;->outputFormat:Landroidx/media3/common/Format;

    .line 272
    :cond_31
    :goto_31
    iget-object v0, p0, Landroidx/media3/transformer/ExoAssetLoaderBaseRenderer;->assetLoaderListener:Landroidx/media3/transformer/AssetLoader$Listener;

    iget-object v3, p0, Landroidx/media3/transformer/ExoAssetLoaderBaseRenderer;->outputFormat:Landroidx/media3/common/Format;

    invoke-interface {v0, v3}, Landroidx/media3/transformer/AssetLoader$Listener;->onOutputFormat(Landroidx/media3/common/Format;)Landroidx/media3/transformer/SampleConsumer;

    move-result-object v0

    if-nez v0, :cond_3c

    return v2

    .line 276
    :cond_3c
    iput-object v0, p0, Landroidx/media3/transformer/ExoAssetLoaderBaseRenderer;->sampleConsumer:Landroidx/media3/transformer/SampleConsumer;

    return v1
.end method

.method private feedConsumerFromInput()Z
    .registers 5
    .annotation runtime Lorg/checkerframework/checker/nullness/qual/RequiresNonNull;
        value = {
            "sampleConsumer"
        }
    .end annotation

    .line 312
    iget-object v0, p0, Landroidx/media3/transformer/ExoAssetLoaderBaseRenderer;->sampleConsumer:Landroidx/media3/transformer/SampleConsumer;

    invoke-interface {v0}, Landroidx/media3/transformer/SampleConsumer;->getInputBuffer()Landroidx/media3/decoder/DecoderInputBuffer;

    move-result-object v0

    const/4 v1, 0x0

    if-nez v0, :cond_a

    return v1

    .line 317
    :cond_a
    iget-boolean v2, p0, Landroidx/media3/transformer/ExoAssetLoaderBaseRenderer;->hasPendingConsumerInput:Z

    const/4 v3, 0x1

    if-nez v2, :cond_1f

    .line 318
    invoke-direct {p0, v0}, Landroidx/media3/transformer/ExoAssetLoaderBaseRenderer;->readInput(Landroidx/media3/decoder/DecoderInputBuffer;)Z

    move-result v2

    if-nez v2, :cond_16

    return v1

    .line 321
    :cond_16
    invoke-virtual {p0, v0}, Landroidx/media3/transformer/ExoAssetLoaderBaseRenderer;->shouldDropInputBuffer(Landroidx/media3/decoder/DecoderInputBuffer;)Z

    move-result v2

    if-eqz v2, :cond_1d

    return v3

    .line 324
    :cond_1d
    iput-boolean v3, p0, Landroidx/media3/transformer/ExoAssetLoaderBaseRenderer;->hasPendingConsumerInput:Z

    .line 327
    :cond_1f
    invoke-virtual {v0}, Landroidx/media3/decoder/DecoderInputBuffer;->isEndOfStream()Z

    move-result v0

    .line 328
    iget-object v2, p0, Landroidx/media3/transformer/ExoAssetLoaderBaseRenderer;->sampleConsumer:Landroidx/media3/transformer/SampleConsumer;

    invoke-interface {v2}, Landroidx/media3/transformer/SampleConsumer;->queueInputBuffer()Z

    move-result v2

    if-nez v2, :cond_2c

    return v1

    .line 332
    :cond_2c
    iput-boolean v1, p0, Landroidx/media3/transformer/ExoAssetLoaderBaseRenderer;->hasPendingConsumerInput:Z

    .line 333
    iput-boolean v0, p0, Landroidx/media3/transformer/ExoAssetLoaderBaseRenderer;->isEnded:Z

    xor-int/2addr v0, v3

    return v0
.end method

.method private feedDecoderFromInput()Z
    .registers 4
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Landroidx/media3/transformer/ExportException;
        }
    .end annotation

    .annotation runtime Lorg/checkerframework/checker/nullness/qual/RequiresNonNull;
        value = {
            "decoder"
        }
    .end annotation

    .line 288
    iget-object v0, p0, Landroidx/media3/transformer/ExoAssetLoaderBaseRenderer;->decoder:Landroidx/media3/transformer/Codec;

    iget-object v1, p0, Landroidx/media3/transformer/ExoAssetLoaderBaseRenderer;->decoderInputBuffer:Landroidx/media3/decoder/DecoderInputBuffer;

    invoke-interface {v0, v1}, Landroidx/media3/transformer/Codec;->maybeDequeueInputBuffer(Landroidx/media3/decoder/DecoderInputBuffer;)Z

    move-result v0

    const/4 v1, 0x0

    if-nez v0, :cond_c

    return v1

    .line 292
    :cond_c
    iget-object v0, p0, Landroidx/media3/transformer/ExoAssetLoaderBaseRenderer;->decoderInputBuffer:Landroidx/media3/decoder/DecoderInputBuffer;

    invoke-direct {p0, v0}, Landroidx/media3/transformer/ExoAssetLoaderBaseRenderer;->readInput(Landroidx/media3/decoder/DecoderInputBuffer;)Z

    move-result v0

    if-nez v0, :cond_15

    return v1

    .line 296
    :cond_15
    iget-object v0, p0, Landroidx/media3/transformer/ExoAssetLoaderBaseRenderer;->decoderInputBuffer:Landroidx/media3/decoder/DecoderInputBuffer;

    invoke-virtual {p0, v0}, Landroidx/media3/transformer/ExoAssetLoaderBaseRenderer;->shouldDropInputBuffer(Landroidx/media3/decoder/DecoderInputBuffer;)Z

    move-result v0

    const/4 v1, 0x1

    if-eqz v0, :cond_1f

    return v1

    .line 300
    :cond_1f
    iget-object v0, p0, Landroidx/media3/transformer/ExoAssetLoaderBaseRenderer;->decoderInputBuffer:Landroidx/media3/decoder/DecoderInputBuffer;

    invoke-virtual {p0, v0}, Landroidx/media3/transformer/ExoAssetLoaderBaseRenderer;->onDecoderInputReady(Landroidx/media3/decoder/DecoderInputBuffer;)V

    .line 301
    iget-object v0, p0, Landroidx/media3/transformer/ExoAssetLoaderBaseRenderer;->decoder:Landroidx/media3/transformer/Codec;

    iget-object v2, p0, Landroidx/media3/transformer/ExoAssetLoaderBaseRenderer;->decoderInputBuffer:Landroidx/media3/decoder/DecoderInputBuffer;

    invoke-interface {v0, v2}, Landroidx/media3/transformer/Codec;->queueInputBuffer(Landroidx/media3/decoder/DecoderInputBuffer;)V

    return v1
.end method

.method private readInput(Landroidx/media3/decoder/DecoderInputBuffer;)Z
    .registers 6

    .line 344
    invoke-virtual {p0}, Landroidx/media3/transformer/ExoAssetLoaderBaseRenderer;->getFormatHolder()Landroidx/media3/exoplayer/FormatHolder;

    move-result-object v0

    const/4 v1, 0x0

    invoke-virtual {p0, v0, p1, v1}, Landroidx/media3/transformer/ExoAssetLoaderBaseRenderer;->readSource(Landroidx/media3/exoplayer/FormatHolder;Landroidx/media3/decoder/DecoderInputBuffer;I)I

    move-result v0

    const/4 v2, -0x5

    if-eq v0, v2, :cond_26

    const/4 v2, -0x4

    if-eq v0, v2, :cond_10

    return v1

    .line 347
    :cond_10
    invoke-virtual {p1}, Landroidx/media3/decoder/DecoderInputBuffer;->flip()V

    .line 348
    invoke-virtual {p1}, Landroidx/media3/decoder/DecoderInputBuffer;->isEndOfStream()Z

    move-result v0

    if-nez v0, :cond_24

    .line 349
    iget-object v0, p0, Landroidx/media3/transformer/ExoAssetLoaderBaseRenderer;->mediaClock:Landroidx/media3/transformer/TransformerMediaClock;

    invoke-virtual {p0}, Landroidx/media3/transformer/ExoAssetLoaderBaseRenderer;->getTrackType()I

    move-result v1

    iget-wide v2, p1, Landroidx/media3/decoder/DecoderInputBuffer;->timeUs:J

    invoke-virtual {v0, v1, v2, v3}, Landroidx/media3/transformer/TransformerMediaClock;->updateTimeForTrackType(IJ)V

    :cond_24
    const/4 p1, 0x1

    return p1

    .line 353
    :cond_26
    new-instance p1, Ljava/lang/IllegalStateException;

    const-string v0, "Format changes are not supported."

    invoke-direct {p1, v0}, Ljava/lang/IllegalStateException;-><init>(Ljava/lang/String;)V

    throw p1
.end method

.method private readInputFormatAndInitDecoderIfNeeded()Z
    .registers 7
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Landroidx/media3/transformer/ExportException;
        }
    .end annotation

    .annotation runtime Lorg/checkerframework/checker/nullness/qual/EnsuresNonNullIf;
        expression = {
            "inputFormat"
        }
        result = true
    .end annotation

    .line 206
    iget-object v0, p0, Landroidx/media3/transformer/ExoAssetLoaderBaseRenderer;->inputFormat:Landroidx/media3/common/Format;

    const/4 v1, 0x1

    if-eqz v0, :cond_a

    iget-boolean v2, p0, Landroidx/media3/transformer/ExoAssetLoaderBaseRenderer;->shouldInitDecoder:Z

    if-nez v2, :cond_a

    return v1

    :cond_a
    const/4 v2, 0x2

    const/4 v3, 0x0

    if-nez v0, :cond_38

    .line 211
    invoke-virtual {p0}, Landroidx/media3/transformer/ExoAssetLoaderBaseRenderer;->getFormatHolder()Landroidx/media3/exoplayer/FormatHolder;

    move-result-object v0

    .line 213
    iget-object v4, p0, Landroidx/media3/transformer/ExoAssetLoaderBaseRenderer;->decoderInputBuffer:Landroidx/media3/decoder/DecoderInputBuffer;

    .line 214
    invoke-virtual {p0, v0, v4, v2}, Landroidx/media3/transformer/ExoAssetLoaderBaseRenderer;->readSource(Landroidx/media3/exoplayer/FormatHolder;Landroidx/media3/decoder/DecoderInputBuffer;I)I

    move-result v4

    const/4 v5, -0x5

    if-eq v4, v5, :cond_1c

    return v3

    .line 218
    :cond_1c
    iget-object v0, v0, Landroidx/media3/exoplayer/FormatHolder;->format:Landroidx/media3/common/Format;

    invoke-static {v0}, Landroidx/media3/common/util/Assertions;->checkNotNull(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Landroidx/media3/common/Format;

    invoke-virtual {p0, v0}, Landroidx/media3/transformer/ExoAssetLoaderBaseRenderer;->overrideInputFormat(Landroidx/media3/common/Format;)Landroidx/media3/common/Format;

    move-result-object v0

    iput-object v0, p0, Landroidx/media3/transformer/ExoAssetLoaderBaseRenderer;->inputFormat:Landroidx/media3/common/Format;

    .line 219
    invoke-virtual {p0, v0}, Landroidx/media3/transformer/ExoAssetLoaderBaseRenderer;->onInputFormatRead(Landroidx/media3/common/Format;)V

    .line 221
    iget-object v0, p0, Landroidx/media3/transformer/ExoAssetLoaderBaseRenderer;->assetLoaderListener:Landroidx/media3/transformer/AssetLoader$Listener;

    iget-object v4, p0, Landroidx/media3/transformer/ExoAssetLoaderBaseRenderer;->inputFormat:Landroidx/media3/common/Format;

    const/4 v5, 0x3

    .line 222
    invoke-interface {v0, v4, v5}, Landroidx/media3/transformer/AssetLoader$Listener;->onTrackAdded(Landroidx/media3/common/Format;I)Z

    move-result v0

    iput-boolean v0, p0, Landroidx/media3/transformer/ExoAssetLoaderBaseRenderer;->shouldInitDecoder:Z

    .line 226
    :cond_38
    iget-boolean v0, p0, Landroidx/media3/transformer/ExoAssetLoaderBaseRenderer;->shouldInitDecoder:Z

    if-eqz v0, :cond_54

    .line 227
    iget-object v0, p0, Landroidx/media3/transformer/ExoAssetLoaderBaseRenderer;->inputFormat:Landroidx/media3/common/Format;

    iget-object v0, v0, Landroidx/media3/common/Format;->sampleMimeType:Ljava/lang/String;

    invoke-static {v0}, Landroidx/media3/transformer/TransformerUtil;->getProcessedTrackType(Ljava/lang/String;)I

    move-result v0

    if-ne v0, v2, :cond_4d

    .line 230
    invoke-direct {p0}, Landroidx/media3/transformer/ExoAssetLoaderBaseRenderer;->ensureSampleConsumerInitialized()Z

    move-result v0

    if-nez v0, :cond_4d

    return v3

    .line 234
    :cond_4d
    iget-object v0, p0, Landroidx/media3/transformer/ExoAssetLoaderBaseRenderer;->inputFormat:Landroidx/media3/common/Format;

    invoke-virtual {p0, v0}, Landroidx/media3/transformer/ExoAssetLoaderBaseRenderer;->initDecoder(Landroidx/media3/common/Format;)V

    .line 235
    iput-boolean v3, p0, Landroidx/media3/transformer/ExoAssetLoaderBaseRenderer;->shouldInitDecoder:Z

    :cond_54
    return v1
.end method


# virtual methods
.method protected abstract feedConsumerFromDecoder()Z
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Landroidx/media3/transformer/ExportException;
        }
    .end annotation

    .annotation runtime Lorg/checkerframework/checker/nullness/qual/RequiresNonNull;
        value = {
            "sampleConsumer",
            "decoder"
        }
    .end annotation
.end method

.method public getMediaClock()Landroidx/media3/exoplayer/MediaClock;
    .registers 2

    .line 85
    iget-object v0, p0, Landroidx/media3/transformer/ExoAssetLoaderBaseRenderer;->mediaClock:Landroidx/media3/transformer/TransformerMediaClock;

    return-object v0
.end method

.method protected abstract initDecoder(Landroidx/media3/common/Format;)V
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Landroidx/media3/transformer/ExportException;
        }
    .end annotation

    .annotation runtime Lorg/checkerframework/checker/nullness/qual/EnsuresNonNull;
        value = {
            "decoder"
        }
    .end annotation
.end method

.method public isEnded()Z
    .registers 2

    .line 95
    iget-boolean v0, p0, Landroidx/media3/transformer/ExoAssetLoaderBaseRenderer;->isEnded:Z

    return v0
.end method

.method public isReady()Z
    .registers 2

    const/4 v0, 0x1

    return v0
.end method

.method protected onDecoderInputReady(Landroidx/media3/decoder/DecoderInputBuffer;)V
    .registers 2

    return-void
.end method

.method protected onEnabled(ZZ)V
    .registers 5

    .line 137
    iget-object p1, p0, Landroidx/media3/transformer/ExoAssetLoaderBaseRenderer;->mediaClock:Landroidx/media3/transformer/TransformerMediaClock;

    invoke-virtual {p0}, Landroidx/media3/transformer/ExoAssetLoaderBaseRenderer;->getTrackType()I

    move-result p2

    const-wide/16 v0, 0x0

    invoke-virtual {p1, p2, v0, v1}, Landroidx/media3/transformer/TransformerMediaClock;->updateTimeForTrackType(IJ)V

    return-void
.end method

.method protected onInputFormatRead(Landroidx/media3/common/Format;)V
    .registers 2

    return-void
.end method

.method protected onReset()V
    .registers 2

    .line 152
    iget-object v0, p0, Landroidx/media3/transformer/ExoAssetLoaderBaseRenderer;->decoder:Landroidx/media3/transformer/Codec;

    if-eqz v0, :cond_7

    .line 153
    invoke-interface {v0}, Landroidx/media3/transformer/Codec;->release()V

    :cond_7
    return-void
.end method

.method protected onStarted()V
    .registers 2

    const/4 v0, 0x1

    .line 142
    iput-boolean v0, p0, Landroidx/media3/transformer/ExoAssetLoaderBaseRenderer;->isRunning:Z

    return-void
.end method

.method protected onStopped()V
    .registers 2

    const/4 v0, 0x0

    .line 147
    iput-boolean v0, p0, Landroidx/media3/transformer/ExoAssetLoaderBaseRenderer;->isRunning:Z

    return-void
.end method

.method protected onStreamChanged([Landroidx/media3/common/Format;JJLandroidx/media3/exoplayer/source/MediaSource$MediaPeriodId;)V
    .registers 7

    .line 132
    iput-wide p2, p0, Landroidx/media3/transformer/ExoAssetLoaderBaseRenderer;->streamStartPositionUs:J

    return-void
.end method

.method protected overrideInputFormat(Landroidx/media3/common/Format;)Landroidx/media3/common/Format;
    .registers 2

    return-object p1
.end method

.method protected overrideOutputFormat(Landroidx/media3/common/Format;)Landroidx/media3/common/Format;
    .registers 2

    return-object p1
.end method

.method public render(JJ)V
    .registers 5

    const/4 p1, 0x0

    .line 101
    :try_start_1
    iget-boolean p2, p0, Landroidx/media3/transformer/ExoAssetLoaderBaseRenderer;->isRunning:Z

    if-eqz p2, :cond_37

    invoke-virtual {p0}, Landroidx/media3/transformer/ExoAssetLoaderBaseRenderer;->isEnded()Z

    move-result p2

    if-nez p2, :cond_37

    invoke-direct {p0}, Landroidx/media3/transformer/ExoAssetLoaderBaseRenderer;->readInputFormatAndInitDecoderIfNeeded()Z

    move-result p2

    if-nez p2, :cond_12

    goto :goto_37

    .line 105
    :cond_12
    iget-object p2, p0, Landroidx/media3/transformer/ExoAssetLoaderBaseRenderer;->decoder:Landroidx/media3/transformer/Codec;

    if-eqz p2, :cond_2a

    .line 109
    :cond_16
    invoke-direct {p0}, Landroidx/media3/transformer/ExoAssetLoaderBaseRenderer;->ensureSampleConsumerInitialized()Z

    move-result p2

    if-eqz p2, :cond_21

    .line 110
    invoke-virtual {p0}, Landroidx/media3/transformer/ExoAssetLoaderBaseRenderer;->feedConsumerFromDecoder()Z

    move-result p2

    goto :goto_22

    :cond_21
    move p2, p1

    .line 112
    :goto_22
    invoke-direct {p0}, Landroidx/media3/transformer/ExoAssetLoaderBaseRenderer;->feedDecoderFromInput()Z

    move-result p3

    or-int/2addr p2, p3

    if-nez p2, :cond_16

    goto :goto_37

    .line 115
    :cond_2a
    invoke-direct {p0}, Landroidx/media3/transformer/ExoAssetLoaderBaseRenderer;->ensureSampleConsumerInitialized()Z

    move-result p2

    if-eqz p2, :cond_37

    .line 116
    :goto_30
    invoke-direct {p0}, Landroidx/media3/transformer/ExoAssetLoaderBaseRenderer;->feedConsumerFromInput()Z

    move-result p2
    :try_end_34
    .catch Landroidx/media3/transformer/ExportException; {:try_start_1 .. :try_end_34} :catch_38

    if-eqz p2, :cond_37

    goto :goto_30

    :cond_37
    :goto_37
    return-void

    :catch_38
    move-exception p2

    .line 121
    iput-boolean p1, p0, Landroidx/media3/transformer/ExoAssetLoaderBaseRenderer;->isRunning:Z

    .line 122
    iget-object p1, p0, Landroidx/media3/transformer/ExoAssetLoaderBaseRenderer;->assetLoaderListener:Landroidx/media3/transformer/AssetLoader$Listener;

    invoke-interface {p1, p2}, Landroidx/media3/transformer/AssetLoader$Listener;->onError(Landroidx/media3/transformer/ExportException;)V

    return-void
.end method

.method protected abstract shouldDropInputBuffer(Landroidx/media3/decoder/DecoderInputBuffer;)Z
.end method

.method public supportsFormat(Landroidx/media3/common/Format;)I
    .registers 3

    .line 78
    iget-object p1, p1, Landroidx/media3/common/Format;->sampleMimeType:Ljava/lang/String;

    invoke-static {p1}, Landroidx/media3/common/MimeTypes;->getTrackType(Ljava/lang/String;)I

    move-result p1

    invoke-virtual {p0}, Landroidx/media3/transformer/ExoAssetLoaderBaseRenderer;->getTrackType()I

    move-result v0

    if-ne p1, v0, :cond_e

    const/4 p1, 0x4

    goto :goto_f

    :cond_e
    const/4 p1, 0x0

    .line 77
    :goto_f
    invoke-static {p1}, Landroidx/media3/exoplayer/RendererCapabilities;->create(I)I

    move-result p1

    return p1
.end method
