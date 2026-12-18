.class final Landroidx/media3/transformer/ExoAssetLoaderVideoRenderer;
.super Landroidx/media3/transformer/ExoAssetLoaderBaseRenderer;
.source "ExoAssetLoaderVideoRenderer.java"


# static fields
.field private static final TAG:Ljava/lang/String; = "ExoAssetLoaderVideoRenderer"


# instance fields
.field private final decodeOnlyPresentationTimestamps:Ljava/util/List;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/List<",
            "Ljava/lang/Long;",
            ">;"
        }
    .end annotation
.end field

.field private final decoderFactory:Landroidx/media3/transformer/Codec$DecoderFactory;

.field private final flattenForSlowMotion:Z

.field private final hdrMode:I

.field private maxDecoderPendingFrameCount:I

.field private sefVideoSlowMotionFlattener:Landroidx/media3/transformer/SefSlowMotionFlattener;


# direct methods
.method public constructor <init>(ZLandroidx/media3/transformer/Codec$DecoderFactory;ILandroidx/media3/transformer/TransformerMediaClock;Landroidx/media3/transformer/AssetLoader$Listener;)V
    .registers 7

    const/4 v0, 0x2

    .line 52
    invoke-direct {p0, v0, p4, p5}, Landroidx/media3/transformer/ExoAssetLoaderBaseRenderer;-><init>(ILandroidx/media3/transformer/TransformerMediaClock;Landroidx/media3/transformer/AssetLoader$Listener;)V

    .line 53
    iput-boolean p1, p0, Landroidx/media3/transformer/ExoAssetLoaderVideoRenderer;->flattenForSlowMotion:Z

    .line 54
    iput-object p2, p0, Landroidx/media3/transformer/ExoAssetLoaderVideoRenderer;->decoderFactory:Landroidx/media3/transformer/Codec$DecoderFactory;

    .line 55
    iput p3, p0, Landroidx/media3/transformer/ExoAssetLoaderVideoRenderer;->hdrMode:I

    .line 56
    new-instance p1, Ljava/util/ArrayList;

    invoke-direct {p1}, Ljava/util/ArrayList;-><init>()V

    iput-object p1, p0, Landroidx/media3/transformer/ExoAssetLoaderVideoRenderer;->decodeOnlyPresentationTimestamps:Ljava/util/List;

    const/4 p1, -0x1

    .line 57
    iput p1, p0, Landroidx/media3/transformer/ExoAssetLoaderVideoRenderer;->maxDecoderPendingFrameCount:I

    return-void
.end method

.method private isDecodeOnlyBuffer(J)Z
    .registers 8

    .line 194
    iget-object v0, p0, Landroidx/media3/transformer/ExoAssetLoaderVideoRenderer;->decodeOnlyPresentationTimestamps:Ljava/util/List;

    invoke-interface {v0}, Ljava/util/List;->size()I

    move-result v0

    const/4 v1, 0x0

    move v2, v1

    :goto_8
    if-ge v2, v0, :cond_24

    .line 196
    iget-object v3, p0, Landroidx/media3/transformer/ExoAssetLoaderVideoRenderer;->decodeOnlyPresentationTimestamps:Ljava/util/List;

    invoke-interface {v3, v2}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object v3

    check-cast v3, Ljava/lang/Long;

    invoke-virtual {v3}, Ljava/lang/Long;->longValue()J

    move-result-wide v3

    cmp-long v3, v3, p1

    if-nez v3, :cond_21

    .line 197
    iget-object p1, p0, Landroidx/media3/transformer/ExoAssetLoaderVideoRenderer;->decodeOnlyPresentationTimestamps:Ljava/util/List;

    invoke-interface {p1, v2}, Ljava/util/List;->remove(I)Ljava/lang/Object;

    const/4 p1, 0x1

    return p1

    :cond_21
    add-int/lit8 v2, v2, 0x1

    goto :goto_8

    :cond_24
    return v1
.end method


# virtual methods
.method protected feedConsumerFromDecoder()Z
    .registers 8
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

    .line 161
    iget-object v0, p0, Landroidx/media3/transformer/ExoAssetLoaderVideoRenderer;->decoder:Landroidx/media3/transformer/Codec;

    invoke-interface {v0}, Landroidx/media3/transformer/Codec;->isEnded()Z

    move-result v0

    const/4 v1, 0x1

    const/4 v2, 0x0

    if-eqz v0, :cond_12

    .line 162
    iget-object v0, p0, Landroidx/media3/transformer/ExoAssetLoaderVideoRenderer;->sampleConsumer:Landroidx/media3/transformer/SampleConsumer;

    invoke-interface {v0}, Landroidx/media3/transformer/SampleConsumer;->signalEndOfVideoInput()V

    .line 163
    iput-boolean v1, p0, Landroidx/media3/transformer/ExoAssetLoaderVideoRenderer;->isEnded:Z

    return v2

    .line 167
    :cond_12
    iget-object v0, p0, Landroidx/media3/transformer/ExoAssetLoaderVideoRenderer;->decoder:Landroidx/media3/transformer/Codec;

    invoke-interface {v0}, Landroidx/media3/transformer/Codec;->getOutputBufferInfo()Landroid/media/MediaCodec$BufferInfo;

    move-result-object v0

    if-nez v0, :cond_1b

    return v2

    .line 172
    :cond_1b
    iget-wide v3, v0, Landroid/media/MediaCodec$BufferInfo;->presentationTimeUs:J

    iget-wide v5, p0, Landroidx/media3/transformer/ExoAssetLoaderVideoRenderer;->streamStartPositionUs:J

    sub-long/2addr v3, v5

    const-wide/16 v5, 0x0

    cmp-long v5, v3, v5

    if-ltz v5, :cond_49

    .line 174
    iget-wide v5, v0, Landroid/media/MediaCodec$BufferInfo;->presentationTimeUs:J

    invoke-direct {p0, v5, v6}, Landroidx/media3/transformer/ExoAssetLoaderVideoRenderer;->isDecodeOnlyBuffer(J)Z

    move-result v0

    if-eqz v0, :cond_2f

    goto :goto_49

    .line 179
    :cond_2f
    iget-object v0, p0, Landroidx/media3/transformer/ExoAssetLoaderVideoRenderer;->sampleConsumer:Landroidx/media3/transformer/SampleConsumer;

    invoke-interface {v0}, Landroidx/media3/transformer/SampleConsumer;->getPendingVideoFrameCount()I

    move-result v0

    iget v5, p0, Landroidx/media3/transformer/ExoAssetLoaderVideoRenderer;->maxDecoderPendingFrameCount:I

    if-ne v0, v5, :cond_3a

    return v2

    .line 183
    :cond_3a
    iget-object v0, p0, Landroidx/media3/transformer/ExoAssetLoaderVideoRenderer;->sampleConsumer:Landroidx/media3/transformer/SampleConsumer;

    invoke-interface {v0, v3, v4}, Landroidx/media3/transformer/SampleConsumer;->registerVideoFrame(J)Z

    move-result v0

    if-nez v0, :cond_43

    return v2

    .line 187
    :cond_43
    iget-object v0, p0, Landroidx/media3/transformer/ExoAssetLoaderVideoRenderer;->decoder:Landroidx/media3/transformer/Codec;

    invoke-interface {v0, v3, v4}, Landroidx/media3/transformer/Codec;->releaseOutputBuffer(J)V

    return v1

    .line 175
    :cond_49
    :goto_49
    iget-object v0, p0, Landroidx/media3/transformer/ExoAssetLoaderVideoRenderer;->decoder:Landroidx/media3/transformer/Codec;

    invoke-interface {v0, v2}, Landroidx/media3/transformer/Codec;->releaseOutputBuffer(Z)V

    return v1
.end method

.method public getDurationToProgressUs(JJ)J
    .registers 5

    .line 73
    iget p1, p0, Landroidx/media3/transformer/ExoAssetLoaderVideoRenderer;->maxDecoderPendingFrameCount:I

    const/4 p2, -0x1

    if-ne p1, p2, :cond_8

    const-wide/16 p1, 0x2710

    return-wide p1

    :cond_8
    int-to-long p1, p1

    const-wide/16 p3, 0x7d0

    mul-long/2addr p1, p3

    return-wide p1
.end method

.method public getName()Ljava/lang/String;
    .registers 2

    .line 62
    const-string v0, "ExoAssetLoaderVideoRenderer"

    return-object v0
.end method

.method protected initDecoder(Landroidx/media3/common/Format;)V
    .registers 5
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Landroidx/media3/transformer/ExportException;
        }
    .end annotation

    .line 113
    iget-object v0, p0, Landroidx/media3/transformer/ExoAssetLoaderVideoRenderer;->sampleConsumer:Landroidx/media3/transformer/SampleConsumer;

    invoke-static {v0}, Landroidx/media3/common/util/Assertions;->checkStateNotNull(Ljava/lang/Object;)Ljava/lang/Object;

    .line 114
    iget-object v0, p1, Landroidx/media3/common/Format;->colorInfo:Landroidx/media3/common/ColorInfo;

    .line 115
    invoke-static {v0}, Landroidx/media3/common/ColorInfo;->isTransferHdr(Landroidx/media3/common/ColorInfo;)Z

    move-result v0

    if-eqz v0, :cond_13

    iget v0, p0, Landroidx/media3/transformer/ExoAssetLoaderVideoRenderer;->hdrMode:I

    const/4 v1, 0x1

    if-ne v0, v1, :cond_13

    goto :goto_14

    :cond_13
    const/4 v1, 0x0

    .line 117
    :goto_14
    iget-object v0, p0, Landroidx/media3/transformer/ExoAssetLoaderVideoRenderer;->decoderFactory:Landroidx/media3/transformer/Codec$DecoderFactory;

    iget-object v2, p0, Landroidx/media3/transformer/ExoAssetLoaderVideoRenderer;->sampleConsumer:Landroidx/media3/transformer/SampleConsumer;

    .line 120
    invoke-interface {v2}, Landroidx/media3/transformer/SampleConsumer;->getInputSurface()Landroid/view/Surface;

    move-result-object v2

    invoke-static {v2}, Landroidx/media3/common/util/Assertions;->checkNotNull(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Landroid/view/Surface;

    .line 118
    invoke-interface {v0, p1, v2, v1}, Landroidx/media3/transformer/Codec$DecoderFactory;->createForVideoDecoding(Landroidx/media3/common/Format;Landroid/view/Surface;Z)Landroidx/media3/transformer/Codec;

    move-result-object p1

    iput-object p1, p0, Landroidx/media3/transformer/ExoAssetLoaderVideoRenderer;->decoder:Landroidx/media3/transformer/Codec;

    .line 122
    iget-object p1, p0, Landroidx/media3/transformer/ExoAssetLoaderVideoRenderer;->decoder:Landroidx/media3/transformer/Codec;

    invoke-interface {p1}, Landroidx/media3/transformer/Codec;->getMaxPendingFrameCount()I

    move-result p1

    iput p1, p0, Landroidx/media3/transformer/ExoAssetLoaderVideoRenderer;->maxDecoderPendingFrameCount:I

    return-void
.end method

.method protected onDecoderInputReady(Landroidx/media3/decoder/DecoderInputBuffer;)V
    .registers 6

    .line 153
    iget-wide v0, p1, Landroidx/media3/decoder/DecoderInputBuffer;->timeUs:J

    invoke-virtual {p0}, Landroidx/media3/transformer/ExoAssetLoaderVideoRenderer;->getLastResetPositionUs()J

    move-result-wide v2

    cmp-long v0, v0, v2

    if-gez v0, :cond_15

    .line 154
    iget-object v0, p0, Landroidx/media3/transformer/ExoAssetLoaderVideoRenderer;->decodeOnlyPresentationTimestamps:Ljava/util/List;

    iget-wide v1, p1, Landroidx/media3/decoder/DecoderInputBuffer;->timeUs:J

    invoke-static {v1, v2}, Ljava/lang/Long;->valueOf(J)Ljava/lang/Long;

    move-result-object p1

    invoke-interface {v0, p1}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    :cond_15
    return-void
.end method

.method protected onInputFormatRead(Landroidx/media3/common/Format;)V
    .registers 3

    .line 104
    iget-boolean v0, p0, Landroidx/media3/transformer/ExoAssetLoaderVideoRenderer;->flattenForSlowMotion:Z

    if-eqz v0, :cond_b

    .line 105
    new-instance v0, Landroidx/media3/transformer/SefSlowMotionFlattener;

    invoke-direct {v0, p1}, Landroidx/media3/transformer/SefSlowMotionFlattener;-><init>(Landroidx/media3/common/Format;)V

    iput-object v0, p0, Landroidx/media3/transformer/ExoAssetLoaderVideoRenderer;->sefVideoSlowMotionFlattener:Landroidx/media3/transformer/SefSlowMotionFlattener;

    :cond_b
    return-void
.end method

.method protected overrideInputFormat(Landroidx/media3/common/Format;)Landroidx/media3/common/Format;
    .registers 4

    .line 83
    iget v0, p0, Landroidx/media3/transformer/ExoAssetLoaderVideoRenderer;->hdrMode:I

    const/4 v1, 0x3

    if-ne v0, v1, :cond_1b

    iget-object v0, p1, Landroidx/media3/common/Format;->colorInfo:Landroidx/media3/common/ColorInfo;

    .line 84
    invoke-static {v0}, Landroidx/media3/common/ColorInfo;->isTransferHdr(Landroidx/media3/common/ColorInfo;)Z

    move-result v0

    if-eqz v0, :cond_1b

    .line 85
    invoke-virtual {p1}, Landroidx/media3/common/Format;->buildUpon()Landroidx/media3/common/Format$Builder;

    move-result-object p1

    sget-object v0, Landroidx/media3/common/ColorInfo;->SDR_BT709_LIMITED:Landroidx/media3/common/ColorInfo;

    invoke-virtual {p1, v0}, Landroidx/media3/common/Format$Builder;->setColorInfo(Landroidx/media3/common/ColorInfo;)Landroidx/media3/common/Format$Builder;

    move-result-object p1

    invoke-virtual {p1}, Landroidx/media3/common/Format$Builder;->build()Landroidx/media3/common/Format;

    move-result-object p1

    :cond_1b
    return-object p1
.end method

.method protected overrideOutputFormat(Landroidx/media3/common/Format;)Landroidx/media3/common/Format;
    .registers 5

    .line 94
    iget-object v0, p1, Landroidx/media3/common/Format;->colorInfo:Landroidx/media3/common/ColorInfo;

    invoke-static {v0}, Landroidx/media3/transformer/TransformerUtil;->getValidColor(Landroidx/media3/common/ColorInfo;)Landroidx/media3/common/ColorInfo;

    move-result-object v0

    .line 95
    iget v1, p0, Landroidx/media3/transformer/ExoAssetLoaderVideoRenderer;->hdrMode:I

    const/4 v2, 0x1

    if-ne v1, v2, :cond_c

    goto :goto_d

    :cond_c
    const/4 v2, 0x0

    .line 97
    :goto_d
    invoke-static {v0, v2}, Landroidx/media3/transformer/TransformerUtil;->getDecoderOutputColor(Landroidx/media3/common/ColorInfo;Z)Landroidx/media3/common/ColorInfo;

    move-result-object v0

    .line 99
    invoke-virtual {p1}, Landroidx/media3/common/Format;->buildUpon()Landroidx/media3/common/Format$Builder;

    move-result-object p1

    invoke-virtual {p1, v0}, Landroidx/media3/common/Format$Builder;->setColorInfo(Landroidx/media3/common/ColorInfo;)Landroidx/media3/common/Format$Builder;

    move-result-object p1

    invoke-virtual {p1}, Landroidx/media3/common/Format$Builder;->build()Landroidx/media3/common/Format;

    move-result-object p1

    return-object p1
.end method

.method protected shouldDropInputBuffer(Landroidx/media3/decoder/DecoderInputBuffer;)Z
    .registers 9

    .line 127
    invoke-virtual {p1}, Landroidx/media3/decoder/DecoderInputBuffer;->isEndOfStream()Z

    move-result v0

    const/4 v1, 0x0

    if-eqz v0, :cond_8

    return v1

    .line 131
    :cond_8
    iget-object v0, p1, Landroidx/media3/decoder/DecoderInputBuffer;->data:Ljava/nio/ByteBuffer;

    invoke-static {v0}, Landroidx/media3/common/util/Assertions;->checkNotNull(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Ljava/nio/ByteBuffer;

    .line 132
    iget-object v2, p0, Landroidx/media3/transformer/ExoAssetLoaderVideoRenderer;->sefVideoSlowMotionFlattener:Landroidx/media3/transformer/SefSlowMotionFlattener;

    if-eqz v2, :cond_31

    .line 133
    invoke-virtual {p0}, Landroidx/media3/transformer/ExoAssetLoaderVideoRenderer;->getStreamOffsetUs()J

    move-result-wide v2

    .line 134
    iget-wide v4, p1, Landroidx/media3/decoder/DecoderInputBuffer;->timeUs:J

    sub-long/2addr v4, v2

    .line 135
    iget-object v6, p0, Landroidx/media3/transformer/ExoAssetLoaderVideoRenderer;->sefVideoSlowMotionFlattener:Landroidx/media3/transformer/SefSlowMotionFlattener;

    .line 136
    invoke-virtual {v6, v0, v4, v5}, Landroidx/media3/transformer/SefSlowMotionFlattener;->dropOrTransformSample(Ljava/nio/ByteBuffer;J)Z

    move-result v4

    if-eqz v4, :cond_28

    .line 138
    invoke-virtual {v0}, Ljava/nio/ByteBuffer;->clear()Ljava/nio/Buffer;

    const/4 p1, 0x1

    return p1

    .line 141
    :cond_28
    iget-object v0, p0, Landroidx/media3/transformer/ExoAssetLoaderVideoRenderer;->sefVideoSlowMotionFlattener:Landroidx/media3/transformer/SefSlowMotionFlattener;

    .line 142
    invoke-virtual {v0}, Landroidx/media3/transformer/SefSlowMotionFlattener;->getSamplePresentationTimeUs()J

    move-result-wide v4

    add-long/2addr v2, v4

    iput-wide v2, p1, Landroidx/media3/decoder/DecoderInputBuffer;->timeUs:J

    .line 145
    :cond_31
    iget-object v0, p0, Landroidx/media3/transformer/ExoAssetLoaderVideoRenderer;->decoder:Landroidx/media3/transformer/Codec;

    if-nez v0, :cond_3c

    .line 146
    iget-wide v2, p1, Landroidx/media3/decoder/DecoderInputBuffer;->timeUs:J

    iget-wide v4, p0, Landroidx/media3/transformer/ExoAssetLoaderVideoRenderer;->streamStartPositionUs:J

    sub-long/2addr v2, v4

    iput-wide v2, p1, Landroidx/media3/decoder/DecoderInputBuffer;->timeUs:J

    :cond_3c
    return v1
.end method
