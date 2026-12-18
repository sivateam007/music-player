.class final Landroidx/media3/transformer/VideoSampleExporter$EncoderWrapper;
.super Ljava/lang/Object;
.source "VideoSampleExporter.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Landroidx/media3/transformer/VideoSampleExporter;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x18
    name = "EncoderWrapper"
.end annotation


# static fields
.field private static final DEFAULT_OUTPUT_MIME_TYPE:Ljava/lang/String; = "video/hevc"


# instance fields
.field private volatile encoder:Landroidx/media3/transformer/Codec;

.field private final encoderFactory:Landroidx/media3/transformer/Codec$EncoderFactory;

.field private encoderSurfaceInfo:Landroidx/media3/common/SurfaceInfo;

.field private final fallbackListener:Landroidx/media3/transformer/FallbackListener;

.field private final hdrModeAfterFallback:I

.field private final inputFormat:Landroidx/media3/common/Format;

.field private final muxerSupportedMimeTypes:Ljava/util/List;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/List<",
            "Ljava/lang/String;",
            ">;"
        }
    .end annotation
.end field

.field private volatile outputRotationDegrees:I

.field private final portraitEncodingEnabled:Z

.field private volatile releaseEncoder:Z

.field private final requestedOutputMimeType:Ljava/lang/String;

.field private final transformationRequest:Landroidx/media3/transformer/TransformationRequest;


# direct methods
.method public constructor <init>(Landroidx/media3/transformer/Codec$EncoderFactory;Landroidx/media3/common/Format;ZLjava/util/List;Landroidx/media3/transformer/TransformationRequest;Landroidx/media3/transformer/FallbackListener;)V
    .registers 8
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Landroidx/media3/transformer/Codec$EncoderFactory;",
            "Landroidx/media3/common/Format;",
            "Z",
            "Ljava/util/List<",
            "Ljava/lang/String;",
            ">;",
            "Landroidx/media3/transformer/TransformationRequest;",
            "Landroidx/media3/transformer/FallbackListener;",
            ")V"
        }
    .end annotation

    .line 253
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 254
    iget-object v0, p2, Landroidx/media3/common/Format;->colorInfo:Landroidx/media3/common/ColorInfo;

    if-eqz v0, :cond_9

    const/4 v0, 0x1

    goto :goto_a

    :cond_9
    const/4 v0, 0x0

    :goto_a
    invoke-static {v0}, Landroidx/media3/common/util/Assertions;->checkArgument(Z)V

    .line 255
    iput-object p1, p0, Landroidx/media3/transformer/VideoSampleExporter$EncoderWrapper;->encoderFactory:Landroidx/media3/transformer/Codec$EncoderFactory;

    .line 256
    iput-object p2, p0, Landroidx/media3/transformer/VideoSampleExporter$EncoderWrapper;->inputFormat:Landroidx/media3/common/Format;

    .line 257
    iput-boolean p3, p0, Landroidx/media3/transformer/VideoSampleExporter$EncoderWrapper;->portraitEncodingEnabled:Z

    .line 258
    iput-object p4, p0, Landroidx/media3/transformer/VideoSampleExporter$EncoderWrapper;->muxerSupportedMimeTypes:Ljava/util/List;

    .line 259
    iput-object p5, p0, Landroidx/media3/transformer/VideoSampleExporter$EncoderWrapper;->transformationRequest:Landroidx/media3/transformer/TransformationRequest;

    .line 260
    iput-object p6, p0, Landroidx/media3/transformer/VideoSampleExporter$EncoderWrapper;->fallbackListener:Landroidx/media3/transformer/FallbackListener;

    .line 262
    invoke-static {p2, p5}, Landroidx/media3/transformer/VideoSampleExporter$EncoderWrapper;->getRequestedOutputMimeTypeAndHdrModeAfterFallback(Landroidx/media3/common/Format;Landroidx/media3/transformer/TransformationRequest;)Landroid/util/Pair;

    move-result-object p1

    .line 263
    iget-object p2, p1, Landroid/util/Pair;->first:Ljava/lang/Object;

    check-cast p2, Ljava/lang/String;

    iput-object p2, p0, Landroidx/media3/transformer/VideoSampleExporter$EncoderWrapper;->requestedOutputMimeType:Ljava/lang/String;

    .line 264
    iget-object p1, p1, Landroid/util/Pair;->second:Ljava/lang/Object;

    check-cast p1, Ljava/lang/Integer;

    invoke-virtual {p1}, Ljava/lang/Integer;->intValue()I

    move-result p1

    iput p1, p0, Landroidx/media3/transformer/VideoSampleExporter$EncoderWrapper;->hdrModeAfterFallback:I

    return-void
.end method

.method private static createSupportedTransformationRequest(Landroidx/media3/transformer/TransformationRequest;ZLandroidx/media3/common/Format;Landroidx/media3/common/Format;I)Landroidx/media3/transformer/TransformationRequest;
    .registers 6
    .annotation runtime Lorg/checkerframework/dataflow/qual/Pure;
    .end annotation

    .line 397
    invoke-virtual {p0}, Landroidx/media3/transformer/TransformationRequest;->buildUpon()Landroidx/media3/transformer/TransformationRequest$Builder;

    move-result-object v0

    .line 398
    iget p0, p0, Landroidx/media3/transformer/TransformationRequest;->hdrMode:I

    if-eq p0, p4, :cond_b

    .line 399
    invoke-virtual {v0, p4}, Landroidx/media3/transformer/TransformationRequest$Builder;->setHdrMode(I)Landroidx/media3/transformer/TransformationRequest$Builder;

    .line 402
    :cond_b
    iget-object p0, p2, Landroidx/media3/common/Format;->sampleMimeType:Ljava/lang/String;

    iget-object p4, p3, Landroidx/media3/common/Format;->sampleMimeType:Ljava/lang/String;

    invoke-static {p0, p4}, Landroidx/media3/common/util/Util;->areEqual(Ljava/lang/Object;Ljava/lang/Object;)Z

    move-result p0

    if-nez p0, :cond_1a

    .line 403
    iget-object p0, p3, Landroidx/media3/common/Format;->sampleMimeType:Ljava/lang/String;

    invoke-virtual {v0, p0}, Landroidx/media3/transformer/TransformationRequest$Builder;->setVideoMimeType(Ljava/lang/String;)Landroidx/media3/transformer/TransformationRequest$Builder;

    :cond_1a
    if-eqz p1, :cond_28

    .line 407
    iget p0, p2, Landroidx/media3/common/Format;->width:I

    iget p1, p3, Landroidx/media3/common/Format;->width:I

    if-eq p0, p1, :cond_33

    .line 408
    iget p0, p3, Landroidx/media3/common/Format;->width:I

    invoke-virtual {v0, p0}, Landroidx/media3/transformer/TransformationRequest$Builder;->setResolution(I)Landroidx/media3/transformer/TransformationRequest$Builder;

    goto :goto_33

    .line 410
    :cond_28
    iget p0, p2, Landroidx/media3/common/Format;->height:I

    iget p1, p3, Landroidx/media3/common/Format;->height:I

    if-eq p0, p1, :cond_33

    .line 411
    iget p0, p3, Landroidx/media3/common/Format;->height:I

    invoke-virtual {v0, p0}, Landroidx/media3/transformer/TransformationRequest$Builder;->setResolution(I)Landroidx/media3/transformer/TransformationRequest$Builder;

    .line 414
    :cond_33
    :goto_33
    invoke-virtual {v0}, Landroidx/media3/transformer/TransformationRequest$Builder;->build()Landroidx/media3/transformer/TransformationRequest;

    move-result-object p0

    return-object p0
.end method

.method private static getRequestedOutputMimeTypeAndHdrModeAfterFallback(Landroidx/media3/common/Format;Landroidx/media3/transformer/TransformationRequest;)Landroid/util/Pair;
    .registers 4
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Landroidx/media3/common/Format;",
            "Landroidx/media3/transformer/TransformationRequest;",
            ")",
            "Landroid/util/Pair<",
            "Ljava/lang/String;",
            "Ljava/lang/Integer;",
            ">;"
        }
    .end annotation

    .line 269
    iget-object v0, p0, Landroidx/media3/common/Format;->sampleMimeType:Ljava/lang/String;

    invoke-static {v0}, Landroidx/media3/common/util/Assertions;->checkNotNull(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Ljava/lang/String;

    .line 271
    iget-object v1, p1, Landroidx/media3/transformer/TransformationRequest;->videoMimeType:Ljava/lang/String;

    if-eqz v1, :cond_f

    .line 272
    iget-object v0, p1, Landroidx/media3/transformer/TransformationRequest;->videoMimeType:Ljava/lang/String;

    goto :goto_17

    .line 273
    :cond_f
    invoke-static {v0}, Landroidx/media3/common/MimeTypes;->isImage(Ljava/lang/String;)Z

    move-result v1

    if-eqz v1, :cond_17

    .line 274
    const-string v0, "video/hevc"

    .line 279
    :cond_17
    :goto_17
    iget p1, p1, Landroidx/media3/transformer/TransformationRequest;->hdrMode:I

    iget-object p0, p0, Landroidx/media3/common/Format;->colorInfo:Landroidx/media3/common/ColorInfo;

    invoke-static {p1, v0, p0}, Landroidx/media3/transformer/TransformerUtil;->getOutputMimeTypeAndHdrModeAfterFallback(ILjava/lang/String;Landroidx/media3/common/ColorInfo;)Landroid/util/Pair;

    move-result-object p0

    return-object p0
.end method

.method private getSupportedInputColor()Landroidx/media3/common/ColorInfo;
    .registers 3

    .line 363
    iget-object v0, p0, Landroidx/media3/transformer/VideoSampleExporter$EncoderWrapper;->inputFormat:Landroidx/media3/common/Format;

    iget-object v0, v0, Landroidx/media3/common/Format;->colorInfo:Landroidx/media3/common/ColorInfo;

    .line 364
    invoke-static {v0}, Landroidx/media3/common/ColorInfo;->isTransferHdr(Landroidx/media3/common/ColorInfo;)Z

    move-result v0

    if-eqz v0, :cond_11

    iget v0, p0, Landroidx/media3/transformer/VideoSampleExporter$EncoderWrapper;->hdrModeAfterFallback:I

    if-eqz v0, :cond_11

    .line 368
    sget-object v0, Landroidx/media3/common/ColorInfo;->SDR_BT709_LIMITED:Landroidx/media3/common/ColorInfo;

    return-object v0

    .line 370
    :cond_11
    sget-object v0, Landroidx/media3/common/ColorInfo;->SRGB_BT709_FULL:Landroidx/media3/common/ColorInfo;

    iget-object v1, p0, Landroidx/media3/transformer/VideoSampleExporter$EncoderWrapper;->inputFormat:Landroidx/media3/common/Format;

    iget-object v1, v1, Landroidx/media3/common/Format;->colorInfo:Landroidx/media3/common/ColorInfo;

    invoke-virtual {v0, v1}, Landroidx/media3/common/ColorInfo;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_20

    .line 371
    sget-object v0, Landroidx/media3/common/ColorInfo;->SDR_BT709_LIMITED:Landroidx/media3/common/ColorInfo;

    return-object v0

    .line 373
    :cond_20
    iget-object v0, p0, Landroidx/media3/transformer/VideoSampleExporter$EncoderWrapper;->inputFormat:Landroidx/media3/common/Format;

    iget-object v0, v0, Landroidx/media3/common/Format;->colorInfo:Landroidx/media3/common/ColorInfo;

    invoke-static {v0}, Landroidx/media3/common/util/Assertions;->checkNotNull(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Landroidx/media3/common/ColorInfo;

    return-object v0
.end method


# virtual methods
.method public getHdrModeAfterFallback()I
    .registers 2

    .line 284
    iget v0, p0, Landroidx/media3/transformer/VideoSampleExporter$EncoderWrapper;->hdrModeAfterFallback:I

    return v0
.end method

.method public getOutputBuffer()Ljava/nio/ByteBuffer;
    .registers 2
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Landroidx/media3/transformer/ExportException;
        }
    .end annotation

    .line 437
    iget-object v0, p0, Landroidx/media3/transformer/VideoSampleExporter$EncoderWrapper;->encoder:Landroidx/media3/transformer/Codec;

    if-eqz v0, :cond_b

    iget-object v0, p0, Landroidx/media3/transformer/VideoSampleExporter$EncoderWrapper;->encoder:Landroidx/media3/transformer/Codec;

    invoke-interface {v0}, Landroidx/media3/transformer/Codec;->getOutputBuffer()Ljava/nio/ByteBuffer;

    move-result-object v0

    return-object v0

    :cond_b
    const/4 v0, 0x0

    return-object v0
.end method

.method public getOutputBufferInfo()Landroid/media/MediaCodec$BufferInfo;
    .registers 2
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Landroidx/media3/transformer/ExportException;
        }
    .end annotation

    .line 442
    iget-object v0, p0, Landroidx/media3/transformer/VideoSampleExporter$EncoderWrapper;->encoder:Landroidx/media3/transformer/Codec;

    if-eqz v0, :cond_b

    iget-object v0, p0, Landroidx/media3/transformer/VideoSampleExporter$EncoderWrapper;->encoder:Landroidx/media3/transformer/Codec;

    invoke-interface {v0}, Landroidx/media3/transformer/Codec;->getOutputBufferInfo()Landroid/media/MediaCodec$BufferInfo;

    move-result-object v0

    return-object v0

    :cond_b
    const/4 v0, 0x0

    return-object v0
.end method

.method public getOutputFormat()Landroidx/media3/common/Format;
    .registers 3
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Landroidx/media3/transformer/ExportException;
        }
    .end annotation

    .line 425
    iget-object v0, p0, Landroidx/media3/transformer/VideoSampleExporter$EncoderWrapper;->encoder:Landroidx/media3/transformer/Codec;

    if-nez v0, :cond_6

    const/4 v0, 0x0

    return-object v0

    .line 428
    :cond_6
    iget-object v0, p0, Landroidx/media3/transformer/VideoSampleExporter$EncoderWrapper;->encoder:Landroidx/media3/transformer/Codec;

    invoke-interface {v0}, Landroidx/media3/transformer/Codec;->getOutputFormat()Landroidx/media3/common/Format;

    move-result-object v0

    if-eqz v0, :cond_20

    .line 429
    iget v1, p0, Landroidx/media3/transformer/VideoSampleExporter$EncoderWrapper;->outputRotationDegrees:I

    if-eqz v1, :cond_20

    .line 430
    invoke-virtual {v0}, Landroidx/media3/common/Format;->buildUpon()Landroidx/media3/common/Format$Builder;

    move-result-object v0

    iget v1, p0, Landroidx/media3/transformer/VideoSampleExporter$EncoderWrapper;->outputRotationDegrees:I

    invoke-virtual {v0, v1}, Landroidx/media3/common/Format$Builder;->setRotationDegrees(I)Landroidx/media3/common/Format$Builder;

    move-result-object v0

    invoke-virtual {v0}, Landroidx/media3/common/Format$Builder;->build()Landroidx/media3/common/Format;

    move-result-object v0

    :cond_20
    return-object v0
.end method

.method public getSurfaceInfo(II)Landroidx/media3/common/SurfaceInfo;
    .registers 12
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Landroidx/media3/transformer/ExportException;
        }
    .end annotation

    .line 290
    iget-boolean v0, p0, Landroidx/media3/transformer/VideoSampleExporter$EncoderWrapper;->releaseEncoder:Z

    if-eqz v0, :cond_6

    const/4 p1, 0x0

    return-object p1

    .line 293
    :cond_6
    iget-object v0, p0, Landroidx/media3/transformer/VideoSampleExporter$EncoderWrapper;->encoderSurfaceInfo:Landroidx/media3/common/SurfaceInfo;

    if-eqz v0, :cond_b

    return-object v0

    :cond_b
    if-ge p1, p2, :cond_18

    .line 301
    iget-boolean v0, p0, Landroidx/media3/transformer/VideoSampleExporter$EncoderWrapper;->portraitEncodingEnabled:Z

    if-nez v0, :cond_18

    const/16 v0, 0x5a

    .line 305
    iput v0, p0, Landroidx/media3/transformer/VideoSampleExporter$EncoderWrapper;->outputRotationDegrees:I

    move v8, p2

    move p2, p1

    move p1, v8

    .line 311
    :cond_18
    iget-object v0, p0, Landroidx/media3/transformer/VideoSampleExporter$EncoderWrapper;->inputFormat:Landroidx/media3/common/Format;

    iget v0, v0, Landroidx/media3/common/Format;->rotationDegrees:I

    rem-int/lit16 v0, v0, 0xb4

    iget v1, p0, Landroidx/media3/transformer/VideoSampleExporter$EncoderWrapper;->outputRotationDegrees:I

    rem-int/lit16 v1, v1, 0xb4

    if-ne v0, v1, :cond_2a

    .line 312
    iget-object v0, p0, Landroidx/media3/transformer/VideoSampleExporter$EncoderWrapper;->inputFormat:Landroidx/media3/common/Format;

    iget v0, v0, Landroidx/media3/common/Format;->rotationDegrees:I

    iput v0, p0, Landroidx/media3/transformer/VideoSampleExporter$EncoderWrapper;->outputRotationDegrees:I

    .line 316
    :cond_2a
    new-instance v0, Landroidx/media3/common/Format$Builder;

    invoke-direct {v0}, Landroidx/media3/common/Format$Builder;-><init>()V

    .line 318
    invoke-virtual {v0, p1}, Landroidx/media3/common/Format$Builder;->setWidth(I)Landroidx/media3/common/Format$Builder;

    move-result-object p1

    .line 319
    invoke-virtual {p1, p2}, Landroidx/media3/common/Format$Builder;->setHeight(I)Landroidx/media3/common/Format$Builder;

    move-result-object p1

    const/4 p2, 0x0

    .line 320
    invoke-virtual {p1, p2}, Landroidx/media3/common/Format$Builder;->setRotationDegrees(I)Landroidx/media3/common/Format$Builder;

    move-result-object p1

    iget-object v0, p0, Landroidx/media3/transformer/VideoSampleExporter$EncoderWrapper;->inputFormat:Landroidx/media3/common/Format;

    iget v0, v0, Landroidx/media3/common/Format;->frameRate:F

    .line 321
    invoke-virtual {p1, v0}, Landroidx/media3/common/Format$Builder;->setFrameRate(F)Landroidx/media3/common/Format$Builder;

    move-result-object p1

    iget-object v0, p0, Landroidx/media3/transformer/VideoSampleExporter$EncoderWrapper;->requestedOutputMimeType:Ljava/lang/String;

    .line 322
    invoke-virtual {p1, v0}, Landroidx/media3/common/Format$Builder;->setSampleMimeType(Ljava/lang/String;)Landroidx/media3/common/Format$Builder;

    move-result-object p1

    .line 323
    invoke-direct {p0}, Landroidx/media3/transformer/VideoSampleExporter$EncoderWrapper;->getSupportedInputColor()Landroidx/media3/common/ColorInfo;

    move-result-object v0

    invoke-virtual {p1, v0}, Landroidx/media3/common/Format$Builder;->setColorInfo(Landroidx/media3/common/ColorInfo;)Landroidx/media3/common/Format$Builder;

    move-result-object p1

    iget-object v0, p0, Landroidx/media3/transformer/VideoSampleExporter$EncoderWrapper;->inputFormat:Landroidx/media3/common/Format;

    iget-object v0, v0, Landroidx/media3/common/Format;->codecs:Ljava/lang/String;

    .line 324
    invoke-virtual {p1, v0}, Landroidx/media3/common/Format$Builder;->setCodecs(Ljava/lang/String;)Landroidx/media3/common/Format$Builder;

    move-result-object p1

    .line 325
    invoke-virtual {p1}, Landroidx/media3/common/Format$Builder;->build()Landroidx/media3/common/Format;

    move-result-object p1

    .line 328
    iget-object v0, p0, Landroidx/media3/transformer/VideoSampleExporter$EncoderWrapper;->encoderFactory:Landroidx/media3/transformer/Codec$EncoderFactory;

    .line 331
    invoke-virtual {p1}, Landroidx/media3/common/Format;->buildUpon()Landroidx/media3/common/Format$Builder;

    move-result-object v1

    iget-object v2, p0, Landroidx/media3/transformer/VideoSampleExporter$EncoderWrapper;->muxerSupportedMimeTypes:Ljava/util/List;

    .line 333
    invoke-static {p1, v2}, Landroidx/media3/transformer/SampleExporter;->findSupportedMimeTypeForEncoderAndMuxer(Landroidx/media3/common/Format;Ljava/util/List;)Ljava/lang/String;

    move-result-object v2

    .line 332
    invoke-virtual {v1, v2}, Landroidx/media3/common/Format$Builder;->setSampleMimeType(Ljava/lang/String;)Landroidx/media3/common/Format$Builder;

    move-result-object v1

    .line 335
    invoke-virtual {v1}, Landroidx/media3/common/Format$Builder;->build()Landroidx/media3/common/Format;

    move-result-object v1

    .line 329
    invoke-interface {v0, v1}, Landroidx/media3/transformer/Codec$EncoderFactory;->createForVideoEncoding(Landroidx/media3/common/Format;)Landroidx/media3/transformer/Codec;

    move-result-object v0

    iput-object v0, p0, Landroidx/media3/transformer/VideoSampleExporter$EncoderWrapper;->encoder:Landroidx/media3/transformer/Codec;

    .line 337
    iget-object v0, p0, Landroidx/media3/transformer/VideoSampleExporter$EncoderWrapper;->encoder:Landroidx/media3/transformer/Codec;

    invoke-interface {v0}, Landroidx/media3/transformer/Codec;->getConfigurationFormat()Landroidx/media3/common/Format;

    move-result-object v0

    .line 339
    iget-object v1, p0, Landroidx/media3/transformer/VideoSampleExporter$EncoderWrapper;->fallbackListener:Landroidx/media3/transformer/FallbackListener;

    iget-object v2, p0, Landroidx/media3/transformer/VideoSampleExporter$EncoderWrapper;->transformationRequest:Landroidx/media3/transformer/TransformationRequest;

    iget v3, p0, Landroidx/media3/transformer/VideoSampleExporter$EncoderWrapper;->outputRotationDegrees:I

    if-eqz v3, :cond_87

    const/4 p2, 0x1

    :cond_87
    iget v3, p0, Landroidx/media3/transformer/VideoSampleExporter$EncoderWrapper;->hdrModeAfterFallback:I

    .line 340
    invoke-static {v2, p2, p1, v0, v3}, Landroidx/media3/transformer/VideoSampleExporter$EncoderWrapper;->createSupportedTransformationRequest(Landroidx/media3/transformer/TransformationRequest;ZLandroidx/media3/common/Format;Landroidx/media3/common/Format;I)Landroidx/media3/transformer/TransformationRequest;

    move-result-object p1

    .line 339
    invoke-virtual {v1, p1}, Landroidx/media3/transformer/FallbackListener;->onTransformationRequestFinalized(Landroidx/media3/transformer/TransformationRequest;)V

    .line 347
    new-instance v2, Landroidx/media3/common/SurfaceInfo;

    iget-object p1, p0, Landroidx/media3/transformer/VideoSampleExporter$EncoderWrapper;->encoder:Landroidx/media3/transformer/Codec;

    .line 349
    invoke-interface {p1}, Landroidx/media3/transformer/Codec;->getInputSurface()Landroid/view/Surface;

    move-result-object v3

    iget v4, v0, Landroidx/media3/common/Format;->width:I

    iget v5, v0, Landroidx/media3/common/Format;->height:I

    iget v6, p0, Landroidx/media3/transformer/VideoSampleExporter$EncoderWrapper;->outputRotationDegrees:I

    const/4 v7, 0x1

    invoke-direct/range {v2 .. v7}, Landroidx/media3/common/SurfaceInfo;-><init>(Landroid/view/Surface;IIIZ)V

    iput-object v2, p0, Landroidx/media3/transformer/VideoSampleExporter$EncoderWrapper;->encoderSurfaceInfo:Landroidx/media3/common/SurfaceInfo;

    .line 355
    iget-boolean p1, p0, Landroidx/media3/transformer/VideoSampleExporter$EncoderWrapper;->releaseEncoder:Z

    if-eqz p1, :cond_ad

    .line 356
    iget-object p1, p0, Landroidx/media3/transformer/VideoSampleExporter$EncoderWrapper;->encoder:Landroidx/media3/transformer/Codec;

    invoke-interface {p1}, Landroidx/media3/transformer/Codec;->release()V

    .line 358
    :cond_ad
    iget-object p1, p0, Landroidx/media3/transformer/VideoSampleExporter$EncoderWrapper;->encoderSurfaceInfo:Landroidx/media3/common/SurfaceInfo;

    return-object p1
.end method

.method public isEnded()Z
    .registers 2

    .line 452
    iget-object v0, p0, Landroidx/media3/transformer/VideoSampleExporter$EncoderWrapper;->encoder:Landroidx/media3/transformer/Codec;

    if-eqz v0, :cond_e

    iget-object v0, p0, Landroidx/media3/transformer/VideoSampleExporter$EncoderWrapper;->encoder:Landroidx/media3/transformer/Codec;

    invoke-interface {v0}, Landroidx/media3/transformer/Codec;->isEnded()Z

    move-result v0

    if-eqz v0, :cond_e

    const/4 v0, 0x1

    return v0

    :cond_e
    const/4 v0, 0x0

    return v0
.end method

.method public release()V
    .registers 2

    .line 456
    iget-object v0, p0, Landroidx/media3/transformer/VideoSampleExporter$EncoderWrapper;->encoder:Landroidx/media3/transformer/Codec;

    if-eqz v0, :cond_9

    .line 457
    iget-object v0, p0, Landroidx/media3/transformer/VideoSampleExporter$EncoderWrapper;->encoder:Landroidx/media3/transformer/Codec;

    invoke-interface {v0}, Landroidx/media3/transformer/Codec;->release()V

    :cond_9
    const/4 v0, 0x1

    .line 459
    iput-boolean v0, p0, Landroidx/media3/transformer/VideoSampleExporter$EncoderWrapper;->releaseEncoder:Z

    return-void
.end method

.method public releaseOutputBuffer(Z)V
    .registers 3
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Landroidx/media3/transformer/ExportException;
        }
    .end annotation

    .line 446
    iget-object v0, p0, Landroidx/media3/transformer/VideoSampleExporter$EncoderWrapper;->encoder:Landroidx/media3/transformer/Codec;

    if-eqz v0, :cond_9

    .line 447
    iget-object v0, p0, Landroidx/media3/transformer/VideoSampleExporter$EncoderWrapper;->encoder:Landroidx/media3/transformer/Codec;

    invoke-interface {v0, p1}, Landroidx/media3/transformer/Codec;->releaseOutputBuffer(Z)V

    :cond_9
    return-void
.end method

.method public signalEndOfInputStream()V
    .registers 2
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Landroidx/media3/transformer/ExportException;
        }
    .end annotation

    .line 418
    iget-object v0, p0, Landroidx/media3/transformer/VideoSampleExporter$EncoderWrapper;->encoder:Landroidx/media3/transformer/Codec;

    if-eqz v0, :cond_9

    .line 419
    iget-object v0, p0, Landroidx/media3/transformer/VideoSampleExporter$EncoderWrapper;->encoder:Landroidx/media3/transformer/Codec;

    invoke-interface {v0}, Landroidx/media3/transformer/Codec;->signalEndOfInputStream()V

    :cond_9
    return-void
.end method
