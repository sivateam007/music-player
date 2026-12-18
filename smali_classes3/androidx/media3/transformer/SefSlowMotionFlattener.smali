.class final Landroidx/media3/transformer/SefSlowMotionFlattener;
.super Ljava/lang/Object;
.source "SefSlowMotionFlattener.java"


# annotations
.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Landroidx/media3/transformer/SefSlowMotionFlattener$MetadataInfo;,
        Landroidx/media3/transformer/SefSlowMotionFlattener$SegmentInfo;
    }
.end annotation


# static fields
.field static final INPUT_FRAME_RATE:I = 0x1e

.field private static final NAL_START_CODE_LENGTH:I

.field private static final TARGET_OUTPUT_FRAME_RATE:I = 0x1e


# instance fields
.field private final captureFrameRate:F

.field private currentSegmentInfo:Landroidx/media3/transformer/SefSlowMotionFlattener$SegmentInfo;

.field private frameTimeDeltaUs:J

.field private final inputMaxLayer:I

.field private lastSamplePresentationTimeUs:J

.field private final mimeType:Ljava/lang/String;

.field private nextSegmentInfo:Landroidx/media3/transformer/SefSlowMotionFlattener$SegmentInfo;

.field private final normalSpeedMaxLayer:I

.field private final scratch:[B

.field private final segmentIterator:Ljava/util/Iterator;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/Iterator<",
            "Landroidx/media3/extractor/metadata/mp4/SlowMotionData$Segment;",
            ">;"
        }
    .end annotation
.end field

.field private final slowMotionData:Landroidx/media3/extractor/metadata/mp4/SlowMotionData;


# direct methods
.method static constructor <clinit>()V
    .registers 1

    .line 66
    sget-object v0, Landroidx/media3/container/NalUnitUtil;->NAL_START_CODE:[B

    array-length v0, v0

    sput v0, Landroidx/media3/transformer/SefSlowMotionFlattener;->NAL_START_CODE_LENGTH:I

    return-void
.end method

.method public constructor <init>(Landroidx/media3/common/Format;)V
    .registers 7

    .line 118
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 119
    sget v0, Landroidx/media3/transformer/SefSlowMotionFlattener;->NAL_START_CODE_LENGTH:I

    new-array v0, v0, [B

    iput-object v0, p0, Landroidx/media3/transformer/SefSlowMotionFlattener;->scratch:[B

    const-wide v0, -0x7fffffffffffffffL    # -4.9E-324

    .line 120
    iput-wide v0, p0, Landroidx/media3/transformer/SefSlowMotionFlattener;->lastSamplePresentationTimeUs:J

    .line 121
    iget-object v0, p1, Landroidx/media3/common/Format;->metadata:Landroidx/media3/common/Metadata;

    invoke-static {v0}, Landroidx/media3/transformer/SefSlowMotionFlattener;->getMetadataInfo(Landroidx/media3/common/Metadata;)Landroidx/media3/transformer/SefSlowMotionFlattener$MetadataInfo;

    move-result-object v0

    .line 122
    iget-object v1, v0, Landroidx/media3/transformer/SefSlowMotionFlattener$MetadataInfo;->slowMotionData:Landroidx/media3/extractor/metadata/mp4/SlowMotionData;

    iput-object v1, p0, Landroidx/media3/transformer/SefSlowMotionFlattener;->slowMotionData:Landroidx/media3/extractor/metadata/mp4/SlowMotionData;

    .line 123
    iget-object p1, p1, Landroidx/media3/common/Format;->sampleMimeType:Ljava/lang/String;

    invoke-static {p1}, Landroidx/media3/common/util/Assertions;->checkNotNull(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object p1

    check-cast p1, Ljava/lang/String;

    iput-object p1, p0, Landroidx/media3/transformer/SefSlowMotionFlattener;->mimeType:Ljava/lang/String;

    if-eqz v1, :cond_4c

    .line 125
    const-string v2, "video/avc"

    .line 126
    invoke-virtual {p1, v2}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v2

    if-nez v2, :cond_39

    const-string v2, "video/hevc"

    invoke-virtual {p1, v2}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v2

    if-eqz v2, :cond_37

    goto :goto_39

    :cond_37
    const/4 v2, 0x0

    goto :goto_3a

    :cond_39
    :goto_39
    const/4 v2, 0x1

    :goto_3a
    new-instance v3, Ljava/lang/StringBuilder;

    const-string v4, "Unsupported MIME type for SEF slow motion video track: "

    invoke-direct {v3, v4}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v3, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p1

    invoke-virtual {p1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    .line 125
    invoke-static {v2, p1}, Landroidx/media3/common/util/Assertions;->checkArgument(ZLjava/lang/Object;)V

    :cond_4c
    if-eqz v1, :cond_51

    .line 130
    iget-object p1, v1, Landroidx/media3/extractor/metadata/mp4/SlowMotionData;->segments:Ljava/util/List;

    goto :goto_55

    :cond_51
    invoke-static {}, Lcom/google/common/collect/ImmutableList;->of()Lcom/google/common/collect/ImmutableList;

    move-result-object p1

    .line 131
    :goto_55
    invoke-interface {p1}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object p1

    iput-object p1, p0, Landroidx/media3/transformer/SefSlowMotionFlattener;->segmentIterator:Ljava/util/Iterator;

    .line 132
    iget v1, v0, Landroidx/media3/transformer/SefSlowMotionFlattener$MetadataInfo;->captureFrameRate:F

    iput v1, p0, Landroidx/media3/transformer/SefSlowMotionFlattener;->captureFrameRate:F

    .line 133
    iget v1, v0, Landroidx/media3/transformer/SefSlowMotionFlattener$MetadataInfo;->inputMaxLayer:I

    iput v1, p0, Landroidx/media3/transformer/SefSlowMotionFlattener;->inputMaxLayer:I

    .line 134
    iget v0, v0, Landroidx/media3/transformer/SefSlowMotionFlattener$MetadataInfo;->normalSpeedMaxLayer:I

    iput v0, p0, Landroidx/media3/transformer/SefSlowMotionFlattener;->normalSpeedMaxLayer:I

    .line 136
    invoke-interface {p1}, Ljava/util/Iterator;->hasNext()Z

    move-result v2

    if-eqz v2, :cond_79

    .line 137
    new-instance v2, Landroidx/media3/transformer/SefSlowMotionFlattener$SegmentInfo;

    invoke-interface {p1}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object p1

    check-cast p1, Landroidx/media3/extractor/metadata/mp4/SlowMotionData$Segment;

    invoke-direct {v2, p1, v1, v0}, Landroidx/media3/transformer/SefSlowMotionFlattener$SegmentInfo;-><init>(Landroidx/media3/extractor/metadata/mp4/SlowMotionData$Segment;II)V

    goto :goto_7a

    :cond_79
    const/4 v2, 0x0

    .line 138
    :goto_7a
    iput-object v2, p0, Landroidx/media3/transformer/SefSlowMotionFlattener;->nextSegmentInfo:Landroidx/media3/transformer/SefSlowMotionFlattener$SegmentInfo;

    return-void
.end method

.method private enterNextSegment()V
    .registers 5

    .line 220
    iget-object v0, p0, Landroidx/media3/transformer/SefSlowMotionFlattener;->currentSegmentInfo:Landroidx/media3/transformer/SefSlowMotionFlattener$SegmentInfo;

    if-eqz v0, :cond_7

    .line 221
    invoke-direct {p0}, Landroidx/media3/transformer/SefSlowMotionFlattener;->leaveCurrentSegment()V

    .line 223
    :cond_7
    iget-object v0, p0, Landroidx/media3/transformer/SefSlowMotionFlattener;->nextSegmentInfo:Landroidx/media3/transformer/SefSlowMotionFlattener$SegmentInfo;

    iput-object v0, p0, Landroidx/media3/transformer/SefSlowMotionFlattener;->currentSegmentInfo:Landroidx/media3/transformer/SefSlowMotionFlattener$SegmentInfo;

    .line 225
    iget-object v0, p0, Landroidx/media3/transformer/SefSlowMotionFlattener;->segmentIterator:Ljava/util/Iterator;

    invoke-interface {v0}, Ljava/util/Iterator;->hasNext()Z

    move-result v0

    if-eqz v0, :cond_25

    .line 226
    new-instance v0, Landroidx/media3/transformer/SefSlowMotionFlattener$SegmentInfo;

    iget-object v1, p0, Landroidx/media3/transformer/SefSlowMotionFlattener;->segmentIterator:Ljava/util/Iterator;

    invoke-interface {v1}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Landroidx/media3/extractor/metadata/mp4/SlowMotionData$Segment;

    iget v2, p0, Landroidx/media3/transformer/SefSlowMotionFlattener;->inputMaxLayer:I

    iget v3, p0, Landroidx/media3/transformer/SefSlowMotionFlattener;->normalSpeedMaxLayer:I

    invoke-direct {v0, v1, v2, v3}, Landroidx/media3/transformer/SefSlowMotionFlattener$SegmentInfo;-><init>(Landroidx/media3/extractor/metadata/mp4/SlowMotionData$Segment;II)V

    goto :goto_26

    :cond_25
    const/4 v0, 0x0

    .line 227
    :goto_26
    iput-object v0, p0, Landroidx/media3/transformer/SefSlowMotionFlattener;->nextSegmentInfo:Landroidx/media3/transformer/SefSlowMotionFlattener$SegmentInfo;

    return-void
.end method

.method private static getMetadataInfo(Landroidx/media3/common/Metadata;)Landroidx/media3/transformer/SefSlowMotionFlattener$MetadataInfo;
    .registers 7

    .line 294
    new-instance v0, Landroidx/media3/transformer/SefSlowMotionFlattener$MetadataInfo;

    invoke-direct {v0}, Landroidx/media3/transformer/SefSlowMotionFlattener$MetadataInfo;-><init>()V

    if-nez p0, :cond_9

    goto/16 :goto_ac

    :cond_9
    const/4 v1, 0x0

    move v2, v1

    .line 299
    :goto_b
    invoke-virtual {p0}, Landroidx/media3/common/Metadata;->length()I

    move-result v3

    const/4 v4, 0x1

    if-ge v2, v3, :cond_31

    .line 300
    invoke-virtual {p0, v2}, Landroidx/media3/common/Metadata;->get(I)Landroidx/media3/common/Metadata$Entry;

    move-result-object v3

    .line 301
    instance-of v5, v3, Landroidx/media3/extractor/metadata/mp4/SmtaMetadataEntry;

    if-eqz v5, :cond_26

    .line 302
    check-cast v3, Landroidx/media3/extractor/metadata/mp4/SmtaMetadataEntry;

    .line 303
    iget v5, v3, Landroidx/media3/extractor/metadata/mp4/SmtaMetadataEntry;->captureFrameRate:F

    iput v5, v0, Landroidx/media3/transformer/SefSlowMotionFlattener$MetadataInfo;->captureFrameRate:F

    .line 304
    iget v3, v3, Landroidx/media3/extractor/metadata/mp4/SmtaMetadataEntry;->svcTemporalLayerCount:I

    sub-int/2addr v3, v4

    iput v3, v0, Landroidx/media3/transformer/SefSlowMotionFlattener$MetadataInfo;->inputMaxLayer:I

    goto :goto_2e

    .line 305
    :cond_26
    instance-of v4, v3, Landroidx/media3/extractor/metadata/mp4/SlowMotionData;

    if-eqz v4, :cond_2e

    .line 306
    check-cast v3, Landroidx/media3/extractor/metadata/mp4/SlowMotionData;

    iput-object v3, v0, Landroidx/media3/transformer/SefSlowMotionFlattener$MetadataInfo;->slowMotionData:Landroidx/media3/extractor/metadata/mp4/SlowMotionData;

    :cond_2e
    :goto_2e
    add-int/lit8 v2, v2, 0x1

    goto :goto_b

    .line 310
    :cond_31
    iget-object p0, v0, Landroidx/media3/transformer/SefSlowMotionFlattener$MetadataInfo;->slowMotionData:Landroidx/media3/extractor/metadata/mp4/SlowMotionData;

    if-nez p0, :cond_37

    goto/16 :goto_ac

    .line 314
    :cond_37
    iget p0, v0, Landroidx/media3/transformer/SefSlowMotionFlattener$MetadataInfo;->inputMaxLayer:I

    const/4 v2, -0x1

    if-eq p0, v2, :cond_3e

    move p0, v4

    goto :goto_3f

    :cond_3e
    move p0, v1

    :goto_3f
    const-string v2, "SVC temporal layer count not found."

    invoke-static {p0, v2}, Landroidx/media3/common/util/Assertions;->checkState(ZLjava/lang/Object;)V

    .line 315
    iget p0, v0, Landroidx/media3/transformer/SefSlowMotionFlattener$MetadataInfo;->captureFrameRate:F

    const v2, -0x800001

    cmpl-float p0, p0, v2

    if-eqz p0, :cond_4f

    move p0, v4

    goto :goto_50

    :cond_4f
    move p0, v1

    :goto_50
    const-string v2, "Capture frame rate not found."

    invoke-static {p0, v2}, Landroidx/media3/common/util/Assertions;->checkState(ZLjava/lang/Object;)V

    .line 316
    iget p0, v0, Landroidx/media3/transformer/SefSlowMotionFlattener$MetadataInfo;->captureFrameRate:F

    const/high16 v2, 0x3f800000    # 1.0f

    rem-float/2addr p0, v2

    const/4 v2, 0x0

    cmpl-float p0, p0, v2

    if-nez p0, :cond_6a

    iget p0, v0, Landroidx/media3/transformer/SefSlowMotionFlattener$MetadataInfo;->captureFrameRate:F

    const/high16 v3, 0x41f00000    # 30.0f

    rem-float/2addr p0, v3

    cmpl-float p0, p0, v2

    if-nez p0, :cond_6a

    move p0, v4

    goto :goto_6b

    :cond_6a
    move p0, v1

    :goto_6b
    new-instance v2, Ljava/lang/StringBuilder;

    const-string v3, "Invalid capture frame rate: "

    invoke-direct {v2, v3}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    iget v3, v0, Landroidx/media3/transformer/SefSlowMotionFlattener$MetadataInfo;->captureFrameRate:F

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(F)Ljava/lang/StringBuilder;

    move-result-object v2

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v2

    invoke-static {p0, v2}, Landroidx/media3/common/util/Assertions;->checkState(ZLjava/lang/Object;)V

    .line 321
    iget p0, v0, Landroidx/media3/transformer/SefSlowMotionFlattener$MetadataInfo;->captureFrameRate:F

    float-to-int p0, p0

    div-int/lit8 p0, p0, 0x1e

    .line 322
    iget v2, v0, Landroidx/media3/transformer/SefSlowMotionFlattener$MetadataInfo;->inputMaxLayer:I

    :goto_86
    if-ltz v2, :cond_ac

    and-int/lit8 v3, p0, 0x1

    if-ne v3, v4, :cond_a7

    shr-int/2addr p0, v4

    if-nez p0, :cond_90

    move v1, v4

    .line 328
    :cond_90
    new-instance p0, Ljava/lang/StringBuilder;

    const-string v3, "Could not compute normal speed max SVC layer for capture frame rate  "

    invoke-direct {p0, v3}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    iget v3, v0, Landroidx/media3/transformer/SefSlowMotionFlattener$MetadataInfo;->captureFrameRate:F

    invoke-virtual {p0, v3}, Ljava/lang/StringBuilder;->append(F)Ljava/lang/StringBuilder;

    move-result-object p0

    invoke-virtual {p0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p0

    invoke-static {v1, p0}, Landroidx/media3/common/util/Assertions;->checkState(ZLjava/lang/Object;)V

    .line 332
    iput v2, v0, Landroidx/media3/transformer/SefSlowMotionFlattener$MetadataInfo;->normalSpeedMaxLayer:I

    return-object v0

    :cond_a7
    shr-int/lit8 p0, p0, 0x1

    add-int/lit8 v2, v2, -0x1

    goto :goto_86

    :cond_ac
    :goto_ac
    return-object v0
.end method

.method private leaveCurrentSegment()V
    .registers 7
    .annotation runtime Lorg/checkerframework/checker/nullness/qual/RequiresNonNull;
        value = {
            "currentSegmentInfo"
        }
    .end annotation

    .line 236
    iget-wide v0, p0, Landroidx/media3/transformer/SefSlowMotionFlattener;->frameTimeDeltaUs:J

    iget-object v2, p0, Landroidx/media3/transformer/SefSlowMotionFlattener;->currentSegmentInfo:Landroidx/media3/transformer/SefSlowMotionFlattener$SegmentInfo;

    iget-wide v2, v2, Landroidx/media3/transformer/SefSlowMotionFlattener$SegmentInfo;->endTimeUs:J

    iget-object v4, p0, Landroidx/media3/transformer/SefSlowMotionFlattener;->currentSegmentInfo:Landroidx/media3/transformer/SefSlowMotionFlattener$SegmentInfo;

    iget-wide v4, v4, Landroidx/media3/transformer/SefSlowMotionFlattener$SegmentInfo;->startTimeUs:J

    sub-long/2addr v2, v4

    iget-object v4, p0, Landroidx/media3/transformer/SefSlowMotionFlattener;->currentSegmentInfo:Landroidx/media3/transformer/SefSlowMotionFlattener$SegmentInfo;

    iget v4, v4, Landroidx/media3/transformer/SefSlowMotionFlattener$SegmentInfo;->speedDivisor:I

    add-int/lit8 v4, v4, -0x1

    int-to-long v4, v4

    mul-long/2addr v2, v4

    add-long/2addr v0, v2

    iput-wide v0, p0, Landroidx/media3/transformer/SefSlowMotionFlattener;->frameTimeDeltaUs:J

    const/4 v0, 0x0

    .line 239
    iput-object v0, p0, Landroidx/media3/transformer/SefSlowMotionFlattener;->currentSegmentInfo:Landroidx/media3/transformer/SefSlowMotionFlattener$SegmentInfo;

    return-void
.end method

.method private shouldKeepFrameForOutputValidity(IJ)Z
    .registers 10

    .line 251
    iget-object v0, p0, Landroidx/media3/transformer/SefSlowMotionFlattener;->nextSegmentInfo:Landroidx/media3/transformer/SefSlowMotionFlattener$SegmentInfo;

    const/4 v1, 0x0

    if-eqz v0, :cond_3f

    iget v0, v0, Landroidx/media3/transformer/SefSlowMotionFlattener$SegmentInfo;->maxLayer:I

    if-lt p1, v0, :cond_a

    goto :goto_3f

    .line 255
    :cond_a
    iget-object v0, p0, Landroidx/media3/transformer/SefSlowMotionFlattener;->nextSegmentInfo:Landroidx/media3/transformer/SefSlowMotionFlattener$SegmentInfo;

    iget-wide v2, v0, Landroidx/media3/transformer/SefSlowMotionFlattener$SegmentInfo;->startTimeUs:J

    sub-long/2addr v2, p2

    const-wide/16 p2, 0x1e

    mul-long/2addr v2, p2

    const-wide/32 p2, 0xf4240

    div-long/2addr v2, p2

    .line 258
    iget p2, p0, Landroidx/media3/transformer/SefSlowMotionFlattener;->inputMaxLayer:I

    iget-object p3, p0, Landroidx/media3/transformer/SefSlowMotionFlattener;->nextSegmentInfo:Landroidx/media3/transformer/SefSlowMotionFlattener$SegmentInfo;

    iget p3, p3, Landroidx/media3/transformer/SefSlowMotionFlattener$SegmentInfo;->maxLayer:I

    sub-int/2addr p2, p3

    const/4 p3, 0x1

    shl-int p2, p3, p2

    neg-int p2, p2

    int-to-float p2, p2

    const v0, 0x3ee66666    # 0.45f

    add-float/2addr p2, v0

    move v0, p3

    .line 260
    :goto_27
    iget-object v4, p0, Landroidx/media3/transformer/SefSlowMotionFlattener;->nextSegmentInfo:Landroidx/media3/transformer/SefSlowMotionFlattener$SegmentInfo;

    iget v4, v4, Landroidx/media3/transformer/SefSlowMotionFlattener$SegmentInfo;->maxLayer:I

    if-ge v0, v4, :cond_3f

    long-to-float v4, v2

    .line 261
    iget v5, p0, Landroidx/media3/transformer/SefSlowMotionFlattener;->inputMaxLayer:I

    sub-int/2addr v5, v0

    shl-int v5, p3, v5

    int-to-float v5, v5

    add-float/2addr v5, p2

    cmpg-float v4, v4, v5

    if-gez v4, :cond_3f

    if-gt p1, v0, :cond_3c

    return p3

    :cond_3c
    add-int/lit8 v0, v0, 0x1

    goto :goto_27

    :cond_3f
    :goto_3f
    return v1
.end method


# virtual methods
.method public dropOrTransformSample(Ljava/nio/ByteBuffer;J)Z
    .registers 10

    .line 151
    iget-object v0, p0, Landroidx/media3/transformer/SefSlowMotionFlattener;->slowMotionData:Landroidx/media3/extractor/metadata/mp4/SlowMotionData;

    const/4 v1, 0x0

    if-nez v0, :cond_8

    .line 153
    iput-wide p2, p0, Landroidx/media3/transformer/SefSlowMotionFlattener;->lastSamplePresentationTimeUs:J

    return v1

    .line 157
    :cond_8
    invoke-virtual {p1}, Ljava/nio/ByteBuffer;->position()I

    move-result v0

    .line 158
    sget v2, Landroidx/media3/transformer/SefSlowMotionFlattener;->NAL_START_CODE_LENGTH:I

    add-int/2addr v2, v0

    invoke-virtual {p1, v2}, Ljava/nio/ByteBuffer;->position(I)Ljava/nio/Buffer;

    .line 159
    iget-object v2, p0, Landroidx/media3/transformer/SefSlowMotionFlattener;->scratch:[B

    const/4 v3, 0x4

    invoke-virtual {p1, v2, v1, v3}, Ljava/nio/ByteBuffer;->get([BII)Ljava/nio/ByteBuffer;

    .line 161
    iget-object v2, p0, Landroidx/media3/transformer/SefSlowMotionFlattener;->mimeType:Ljava/lang/String;

    const-string v3, "video/avc"

    invoke-virtual {v2, v3}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v2

    const/4 v3, 0x1

    if-eqz v2, :cond_4c

    .line 162
    iget-object v2, p0, Landroidx/media3/transformer/SefSlowMotionFlattener;->scratch:[B

    aget-byte v4, v2, v1

    and-int/lit8 v4, v4, 0x1f

    .line 163
    aget-byte v2, v2, v3

    and-int/lit16 v2, v2, 0xff

    shr-int/lit8 v2, v2, 0x7

    if-ne v2, v3, :cond_33

    move v2, v3

    goto :goto_34

    :cond_33
    move v2, v1

    :goto_34
    const/16 v5, 0xe

    if-ne v4, v5, :cond_3c

    if-eqz v2, :cond_3c

    move v2, v3

    goto :goto_3d

    :cond_3c
    move v2, v1

    .line 164
    :goto_3d
    const-string v4, "Missing SVC extension prefix NAL unit."

    invoke-static {v2, v4}, Landroidx/media3/common/util/Assertions;->checkState(ZLjava/lang/Object;)V

    .line 167
    iget-object v2, p0, Landroidx/media3/transformer/SefSlowMotionFlattener;->scratch:[B

    const/4 v4, 0x3

    aget-byte v2, v2, v4

    and-int/lit16 v2, v2, 0xff

    shr-int/lit8 v2, v2, 0x5

    goto :goto_5d

    .line 168
    :cond_4c
    iget-object v2, p0, Landroidx/media3/transformer/SefSlowMotionFlattener;->mimeType:Ljava/lang/String;

    const-string v4, "video/hevc"

    invoke-virtual {v2, v4}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v2

    if-eqz v2, :cond_6e

    .line 169
    iget-object v2, p0, Landroidx/media3/transformer/SefSlowMotionFlattener;->scratch:[B

    aget-byte v2, v2, v3

    and-int/lit8 v2, v2, 0x7

    sub-int/2addr v2, v3

    .line 174
    :goto_5d
    invoke-virtual {p0, v2, p2, p3}, Landroidx/media3/transformer/SefSlowMotionFlattener;->processCurrentFrame(IJ)Z

    move-result v2

    .line 177
    invoke-virtual {p0, p2, p3}, Landroidx/media3/transformer/SefSlowMotionFlattener;->getCurrentFrameOutputTimeUs(J)J

    move-result-wide p2

    iput-wide p2, p0, Landroidx/media3/transformer/SefSlowMotionFlattener;->lastSamplePresentationTimeUs:J

    if-eqz v2, :cond_6d

    .line 179
    invoke-virtual {p1, v0}, Ljava/nio/ByteBuffer;->position(I)Ljava/nio/Buffer;

    return v1

    :cond_6d
    return v3

    .line 171
    :cond_6e
    new-instance p1, Ljava/lang/IllegalStateException;

    invoke-direct {p1}, Ljava/lang/IllegalStateException;-><init>()V

    throw p1
.end method

.method getCurrentFrameOutputTimeUs(J)J
    .registers 7

    .line 284
    iget-wide v0, p0, Landroidx/media3/transformer/SefSlowMotionFlattener;->frameTimeDeltaUs:J

    add-long/2addr v0, p1

    .line 285
    iget-object v2, p0, Landroidx/media3/transformer/SefSlowMotionFlattener;->currentSegmentInfo:Landroidx/media3/transformer/SefSlowMotionFlattener$SegmentInfo;

    if-eqz v2, :cond_13

    .line 286
    iget-wide v2, v2, Landroidx/media3/transformer/SefSlowMotionFlattener$SegmentInfo;->startTimeUs:J

    sub-long/2addr p1, v2

    iget-object v2, p0, Landroidx/media3/transformer/SefSlowMotionFlattener;->currentSegmentInfo:Landroidx/media3/transformer/SefSlowMotionFlattener$SegmentInfo;

    iget v2, v2, Landroidx/media3/transformer/SefSlowMotionFlattener$SegmentInfo;->speedDivisor:I

    add-int/lit8 v2, v2, -0x1

    int-to-long v2, v2

    mul-long/2addr p1, v2

    add-long/2addr v0, p1

    :cond_13
    const-wide/16 p1, 0x1e

    mul-long/2addr v0, p1

    long-to-float p1, v0

    .line 289
    iget p2, p0, Landroidx/media3/transformer/SefSlowMotionFlattener;->captureFrameRate:F

    div-float/2addr p1, p2

    invoke-static {p1}, Ljava/lang/Math;->round(F)I

    move-result p1

    int-to-long p1, p1

    return-wide p1
.end method

.method public getSamplePresentationTimeUs()J
    .registers 5

    .line 190
    iget-wide v0, p0, Landroidx/media3/transformer/SefSlowMotionFlattener;->lastSamplePresentationTimeUs:J

    const-wide v2, -0x7fffffffffffffffL    # -4.9E-324

    cmp-long v0, v0, v2

    if-eqz v0, :cond_d

    const/4 v0, 0x1

    goto :goto_e

    :cond_d
    const/4 v0, 0x0

    :goto_e
    invoke-static {v0}, Landroidx/media3/common/util/Assertions;->checkState(Z)V

    .line 191
    iget-wide v0, p0, Landroidx/media3/transformer/SefSlowMotionFlattener;->lastSamplePresentationTimeUs:J

    return-wide v0
.end method

.method processCurrentFrame(IJ)Z
    .registers 6

    .line 204
    :goto_0
    iget-object v0, p0, Landroidx/media3/transformer/SefSlowMotionFlattener;->nextSegmentInfo:Landroidx/media3/transformer/SefSlowMotionFlattener$SegmentInfo;

    if-eqz v0, :cond_e

    iget-wide v0, v0, Landroidx/media3/transformer/SefSlowMotionFlattener$SegmentInfo;->endTimeUs:J

    cmp-long v0, p2, v0

    if-ltz v0, :cond_e

    .line 205
    invoke-direct {p0}, Landroidx/media3/transformer/SefSlowMotionFlattener;->enterNextSegment()V

    goto :goto_0

    .line 208
    :cond_e
    iget-object v0, p0, Landroidx/media3/transformer/SefSlowMotionFlattener;->nextSegmentInfo:Landroidx/media3/transformer/SefSlowMotionFlattener$SegmentInfo;

    if-eqz v0, :cond_1c

    iget-wide v0, v0, Landroidx/media3/transformer/SefSlowMotionFlattener$SegmentInfo;->startTimeUs:J

    cmp-long v0, p2, v0

    if-ltz v0, :cond_1c

    .line 209
    invoke-direct {p0}, Landroidx/media3/transformer/SefSlowMotionFlattener;->enterNextSegment()V

    goto :goto_29

    .line 210
    :cond_1c
    iget-object v0, p0, Landroidx/media3/transformer/SefSlowMotionFlattener;->currentSegmentInfo:Landroidx/media3/transformer/SefSlowMotionFlattener$SegmentInfo;

    if-eqz v0, :cond_29

    iget-wide v0, v0, Landroidx/media3/transformer/SefSlowMotionFlattener$SegmentInfo;->endTimeUs:J

    cmp-long v0, p2, v0

    if-ltz v0, :cond_29

    .line 211
    invoke-direct {p0}, Landroidx/media3/transformer/SefSlowMotionFlattener;->leaveCurrentSegment()V

    .line 214
    :cond_29
    :goto_29
    iget-object v0, p0, Landroidx/media3/transformer/SefSlowMotionFlattener;->currentSegmentInfo:Landroidx/media3/transformer/SefSlowMotionFlattener$SegmentInfo;

    if-eqz v0, :cond_30

    iget v0, v0, Landroidx/media3/transformer/SefSlowMotionFlattener$SegmentInfo;->maxLayer:I

    goto :goto_32

    :cond_30
    iget v0, p0, Landroidx/media3/transformer/SefSlowMotionFlattener;->normalSpeedMaxLayer:I

    :goto_32
    if-le p1, v0, :cond_3d

    .line 215
    invoke-direct {p0, p1, p2, p3}, Landroidx/media3/transformer/SefSlowMotionFlattener;->shouldKeepFrameForOutputValidity(IJ)Z

    move-result p1

    if-eqz p1, :cond_3b

    goto :goto_3d

    :cond_3b
    const/4 p1, 0x0

    return p1

    :cond_3d
    :goto_3d
    const/4 p1, 0x1

    return p1
.end method
