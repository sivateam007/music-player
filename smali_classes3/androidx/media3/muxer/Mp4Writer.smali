.class final Landroidx/media3/muxer/Mp4Writer;
.super Ljava/lang/Object;
.source "Mp4Writer.java"


# static fields
.field private static final DEFAULT_MOOV_BOX_SIZE_BYTES:I = 0x61a80

.field private static final FREE_BOX_TYPE:Ljava/lang/String; = "free"

.field private static final INTERLEAVE_DURATION_US:J = 0xf4240L

.field private static final MOOV_BOX_UPDATE_INTERVAL_US:J = 0xf4240L


# instance fields
.field private final annexBToAvccConverter:Landroidx/media3/muxer/AnnexBToAvccConverter;

.field private canWriteMoovAtStart:Z

.field private final editableVideoTracks:Ljava/util/List;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/List<",
            "Landroidx/media3/muxer/Track;",
            ">;"
        }
    .end annotation
.end field

.field private final hasWrittenSamples:Ljava/util/concurrent/atomic/AtomicBoolean;

.field private lastMoovWritten:Lcom/google/common/collect/Range;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Lcom/google/common/collect/Range<",
            "Ljava/lang/Long;",
            ">;"
        }
    .end annotation
.end field

.field private lastMoovWrittenAtSampleTimestampUs:J

.field private final lastSampleDurationBehavior:I

.field private mdatDataEnd:J

.field private mdatEnd:J

.field private mdatStart:J

.field private final metadataCollector:Landroidx/media3/muxer/MetadataCollector;

.field private final outputFileChannel:Ljava/nio/channels/FileChannel;

.field private reservedMoovSpaceEnd:J

.field private reservedMoovSpaceStart:J

.field private final sampleBatchingEnabled:Z

.field private final sampleCopyEnabled:Z

.field private final tracks:Ljava/util/List;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/List<",
            "Landroidx/media3/muxer/Track;",
            ">;"
        }
    .end annotation
.end field


# direct methods
.method public constructor <init>(Ljava/nio/channels/FileChannel;Landroidx/media3/muxer/MetadataCollector;Landroidx/media3/muxer/AnnexBToAvccConverter;IZZZ)V
    .registers 8

    .line 96
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 97
    iput-object p1, p0, Landroidx/media3/muxer/Mp4Writer;->outputFileChannel:Ljava/nio/channels/FileChannel;

    .line 98
    iput-object p2, p0, Landroidx/media3/muxer/Mp4Writer;->metadataCollector:Landroidx/media3/muxer/MetadataCollector;

    .line 99
    iput-object p3, p0, Landroidx/media3/muxer/Mp4Writer;->annexBToAvccConverter:Landroidx/media3/muxer/AnnexBToAvccConverter;

    .line 100
    iput p4, p0, Landroidx/media3/muxer/Mp4Writer;->lastSampleDurationBehavior:I

    .line 101
    iput-boolean p5, p0, Landroidx/media3/muxer/Mp4Writer;->sampleCopyEnabled:Z

    .line 102
    iput-boolean p6, p0, Landroidx/media3/muxer/Mp4Writer;->sampleBatchingEnabled:Z

    .line 103
    new-instance p1, Ljava/util/ArrayList;

    invoke-direct {p1}, Ljava/util/ArrayList;-><init>()V

    iput-object p1, p0, Landroidx/media3/muxer/Mp4Writer;->tracks:Ljava/util/List;

    .line 104
    new-instance p1, Ljava/util/ArrayList;

    invoke-direct {p1}, Ljava/util/ArrayList;-><init>()V

    iput-object p1, p0, Landroidx/media3/muxer/Mp4Writer;->editableVideoTracks:Ljava/util/List;

    .line 105
    new-instance p1, Ljava/util/concurrent/atomic/AtomicBoolean;

    const/4 p2, 0x0

    invoke-direct {p1, p2}, Ljava/util/concurrent/atomic/AtomicBoolean;-><init>(Z)V

    iput-object p1, p0, Landroidx/media3/muxer/Mp4Writer;->hasWrittenSamples:Ljava/util/concurrent/atomic/AtomicBoolean;

    .line 106
    iput-boolean p7, p0, Landroidx/media3/muxer/Mp4Writer;->canWriteMoovAtStart:Z

    const-wide/16 p1, 0x0

    .line 107
    invoke-static {p1, p2}, Ljava/lang/Long;->valueOf(J)Ljava/lang/Long;

    move-result-object p3

    invoke-static {p3, p3}, Lcom/google/common/collect/Range;->closed(Ljava/lang/Comparable;Ljava/lang/Comparable;)Lcom/google/common/collect/Range;

    move-result-object p3

    iput-object p3, p0, Landroidx/media3/muxer/Mp4Writer;->lastMoovWritten:Lcom/google/common/collect/Range;

    .line 108
    iput-wide p1, p0, Landroidx/media3/muxer/Mp4Writer;->lastMoovWrittenAtSampleTimestampUs:J

    return-void
.end method

.method private assembleCurrentMoovData()Ljava/nio/ByteBuffer;
    .registers 5

    .line 324
    iget-object v0, p0, Landroidx/media3/muxer/Mp4Writer;->tracks:Ljava/util/List;

    iget-object v1, p0, Landroidx/media3/muxer/Mp4Writer;->metadataCollector:Landroidx/media3/muxer/MetadataCollector;

    const/4 v2, 0x0

    iget v3, p0, Landroidx/media3/muxer/Mp4Writer;->lastSampleDurationBehavior:I

    invoke-static {v0, v1, v2, v3}, Landroidx/media3/muxer/Boxes;->moov(Ljava/util/List;Landroidx/media3/muxer/MetadataCollector;ZI)Ljava/nio/ByteBuffer;

    move-result-object v0

    return-object v0
.end method

.method private doInterleave()V
    .registers 3
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    .line 503
    iget-object v0, p0, Landroidx/media3/muxer/Mp4Writer;->tracks:Ljava/util/List;

    invoke-direct {p0, v0}, Landroidx/media3/muxer/Mp4Writer;->maybeWritePendingTrackSamples(Ljava/util/List;)Z

    move-result v0

    .line 504
    iget-object v1, p0, Landroidx/media3/muxer/Mp4Writer;->editableVideoTracks:Ljava/util/List;

    invoke-direct {p0, v1}, Landroidx/media3/muxer/Mp4Writer;->maybeWritePendingTrackSamples(Ljava/util/List;)Z

    if-eqz v0, :cond_14

    .line 506
    iget-boolean v0, p0, Landroidx/media3/muxer/Mp4Writer;->canWriteMoovAtStart:Z

    if-eqz v0, :cond_14

    .line 507
    invoke-direct {p0}, Landroidx/media3/muxer/Mp4Writer;->maybeWriteMoovAtStart()V

    :cond_14
    return-void
.end method

.method private getEdvdBox()Ljava/nio/ByteBuffer;
    .registers 7

    .line 215
    invoke-static {}, Landroidx/media3/muxer/Boxes;->ftyp()Ljava/nio/ByteBuffer;

    move-result-object v0

    .line 216
    new-instance v1, Landroidx/media3/muxer/MetadataCollector;

    invoke-direct {v1}, Landroidx/media3/muxer/MetadataCollector;-><init>()V

    .line 217
    iget-object v2, p0, Landroidx/media3/muxer/Mp4Writer;->metadataCollector:Landroidx/media3/muxer/MetadataCollector;

    iget-object v2, v2, Landroidx/media3/muxer/MetadataCollector;->timestampData:Landroidx/media3/container/Mp4TimestampData;

    iget-object v3, p0, Landroidx/media3/muxer/Mp4Writer;->editableVideoTracks:Ljava/util/List;

    const/4 v4, 0x1

    invoke-static {v1, v2, v4, v3}, Landroidx/media3/muxer/MuxerUtil;->populateEditableVideoTracksMetadata(Landroidx/media3/muxer/MetadataCollector;Landroidx/media3/container/Mp4TimestampData;ZLjava/util/List;)V

    .line 222
    iget-object v2, p0, Landroidx/media3/muxer/Mp4Writer;->editableVideoTracks:Ljava/util/List;

    iget v3, p0, Landroidx/media3/muxer/Mp4Writer;->lastSampleDurationBehavior:I

    const/4 v5, 0x0

    .line 223
    invoke-static {v2, v1, v5, v3}, Landroidx/media3/muxer/Boxes;->moov(Ljava/util/List;Landroidx/media3/muxer/MetadataCollector;ZI)Ljava/nio/ByteBuffer;

    move-result-object v1

    .line 229
    invoke-virtual {v0}, Ljava/nio/ByteBuffer;->remaining()I

    move-result v2

    invoke-virtual {v1}, Ljava/nio/ByteBuffer;->remaining()I

    move-result v3

    add-int/2addr v2, v3

    int-to-long v2, v2

    invoke-static {v2, v3}, Landroidx/media3/muxer/Boxes;->getEdvdBoxHeader(J)Ljava/nio/ByteBuffer;

    move-result-object v2

    const/4 v3, 0x3

    .line 230
    new-array v3, v3, [Ljava/nio/ByteBuffer;

    aput-object v2, v3, v5

    aput-object v0, v3, v4

    const/4 v0, 0x2

    aput-object v1, v3, v0

    invoke-static {v3}, Landroidx/media3/muxer/BoxUtils;->concatenateBuffers([Ljava/nio/ByteBuffer;)Ljava/nio/ByteBuffer;

    move-result-object v0

    return-object v0
.end method

.method private getMdatExtensionAmount(J)J
    .registers 5

    const v0, 0x3e4ccccd    # 0.2f

    long-to-float p1, p1

    mul-float/2addr p1, v0

    float-to-long p1, p1

    const-wide/32 v0, 0x7a120

    .line 527
    invoke-static {v0, v1, p1, p2}, Ljava/lang/Math;->max(JJ)J

    move-result-wide p1

    const-wide/32 v0, 0x3b9aca00

    .line 526
    invoke-static {v0, v1, p1, p2}, Ljava/lang/Math;->min(JJ)J

    move-result-wide p1

    return-wide p1
.end method

.method static synthetic lambda$addEditableVideoTrack$1(Landroidx/media3/muxer/Track;Landroidx/media3/muxer/Track;)I
    .registers 2

    .line 137
    iget p0, p0, Landroidx/media3/muxer/Track;->sortKey:I

    iget p1, p1, Landroidx/media3/muxer/Track;->sortKey:I

    invoke-static {p0, p1}, Ljava/lang/Integer;->compare(II)I

    move-result p0

    return p0
.end method

.method static synthetic lambda$addTrack$0(Landroidx/media3/muxer/Track;Landroidx/media3/muxer/Track;)I
    .registers 2

    .line 121
    iget p0, p0, Landroidx/media3/muxer/Track;->sortKey:I

    iget p1, p1, Landroidx/media3/muxer/Track;->sortKey:I

    invoke-static {p0, p1}, Ljava/lang/Integer;->compare(II)I

    move-result p0

    return p0
.end method

.method private maybeExtendMdatAndRewriteMoov(J)V
    .registers 9
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    .line 480
    iget-boolean v0, p0, Landroidx/media3/muxer/Mp4Writer;->canWriteMoovAtStart:Z

    if-eqz v0, :cond_5

    goto :goto_17

    .line 485
    :cond_5
    iget-wide v0, p0, Landroidx/media3/muxer/Mp4Writer;->mdatDataEnd:J

    add-long v2, v0, p1

    iget-wide v4, p0, Landroidx/media3/muxer/Mp4Writer;->mdatEnd:J

    cmp-long v2, v2, v4

    if-ltz v2, :cond_17

    .line 488
    invoke-direct {p0, v0, v1}, Landroidx/media3/muxer/Mp4Writer;->getMdatExtensionAmount(J)J

    move-result-wide v0

    add-long/2addr v0, p1

    .line 487
    invoke-direct {p0, v0, v1}, Landroidx/media3/muxer/Mp4Writer;->rewriteMoovWithMdatEmptySpace(J)V

    :cond_17
    :goto_17
    return-void
.end method

.method private maybeWriteMoovAtStart()V
    .registers 9
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    .line 368
    invoke-direct {p0}, Landroidx/media3/muxer/Mp4Writer;->assembleCurrentMoovData()Ljava/nio/ByteBuffer;

    move-result-object v0

    .line 369
    invoke-virtual {v0}, Ljava/nio/ByteBuffer;->remaining()I

    move-result v1

    .line 371
    invoke-virtual {v0}, Ljava/nio/ByteBuffer;->remaining()I

    move-result v2

    add-int/lit8 v2, v2, 0x8

    int-to-long v2, v2

    iget-wide v4, p0, Landroidx/media3/muxer/Mp4Writer;->reservedMoovSpaceEnd:J

    iget-wide v6, p0, Landroidx/media3/muxer/Mp4Writer;->reservedMoovSpaceStart:J

    sub-long/2addr v4, v6

    cmp-long v2, v2, v4

    const-string v3, "free"

    const-wide/16 v4, 0x8

    if-gtz v2, :cond_3f

    .line 372
    iget-object v1, p0, Landroidx/media3/muxer/Mp4Writer;->outputFileChannel:Ljava/nio/channels/FileChannel;

    invoke-virtual {v1, v6, v7}, Ljava/nio/channels/FileChannel;->position(J)Ljava/nio/channels/FileChannel;

    .line 373
    iget-object v1, p0, Landroidx/media3/muxer/Mp4Writer;->outputFileChannel:Ljava/nio/channels/FileChannel;

    invoke-virtual {v1, v0}, Ljava/nio/channels/FileChannel;->write(Ljava/nio/ByteBuffer;)I

    .line 375
    iget-wide v0, p0, Landroidx/media3/muxer/Mp4Writer;->reservedMoovSpaceEnd:J

    iget-object v2, p0, Landroidx/media3/muxer/Mp4Writer;->outputFileChannel:Ljava/nio/channels/FileChannel;

    invoke-virtual {v2}, Ljava/nio/channels/FileChannel;->position()J

    move-result-wide v6

    sub-long/2addr v0, v6

    sub-long/2addr v0, v4

    long-to-int v0, v0

    .line 376
    iget-object v1, p0, Landroidx/media3/muxer/Mp4Writer;->outputFileChannel:Ljava/nio/channels/FileChannel;

    invoke-static {v0}, Ljava/nio/ByteBuffer;->allocate(I)Ljava/nio/ByteBuffer;

    move-result-object v0

    invoke-static {v3, v0}, Landroidx/media3/muxer/BoxUtils;->wrapIntoBox(Ljava/lang/String;Ljava/nio/ByteBuffer;)Ljava/nio/ByteBuffer;

    move-result-object v0

    invoke-virtual {v1, v0}, Ljava/nio/channels/FileChannel;->write(Ljava/nio/ByteBuffer;)I

    goto :goto_7a

    :cond_3f
    const/4 v2, 0x0

    .line 379
    iput-boolean v2, p0, Landroidx/media3/muxer/Mp4Writer;->canWriteMoovAtStart:Z

    .line 380
    iget-wide v6, p0, Landroidx/media3/muxer/Mp4Writer;->mdatDataEnd:J

    iput-wide v6, p0, Landroidx/media3/muxer/Mp4Writer;->mdatEnd:J

    .line 381
    iget-object v2, p0, Landroidx/media3/muxer/Mp4Writer;->outputFileChannel:Ljava/nio/channels/FileChannel;

    invoke-virtual {v2, v6, v7}, Ljava/nio/channels/FileChannel;->position(J)Ljava/nio/channels/FileChannel;

    .line 382
    iget-object v2, p0, Landroidx/media3/muxer/Mp4Writer;->outputFileChannel:Ljava/nio/channels/FileChannel;

    invoke-virtual {v2, v0}, Ljava/nio/channels/FileChannel;->write(Ljava/nio/ByteBuffer;)I

    .line 383
    iget-wide v6, p0, Landroidx/media3/muxer/Mp4Writer;->mdatEnd:J

    invoke-static {v6, v7}, Ljava/lang/Long;->valueOf(J)Ljava/lang/Long;

    move-result-object v0

    iget-wide v6, p0, Landroidx/media3/muxer/Mp4Writer;->mdatEnd:J

    int-to-long v1, v1

    add-long/2addr v6, v1

    invoke-static {v6, v7}, Ljava/lang/Long;->valueOf(J)Ljava/lang/Long;

    move-result-object v1

    invoke-static {v0, v1}, Lcom/google/common/collect/Range;->closed(Ljava/lang/Comparable;Ljava/lang/Comparable;)Lcom/google/common/collect/Range;

    move-result-object v0

    iput-object v0, p0, Landroidx/media3/muxer/Mp4Writer;->lastMoovWritten:Lcom/google/common/collect/Range;

    .line 385
    iget-wide v0, p0, Landroidx/media3/muxer/Mp4Writer;->reservedMoovSpaceEnd:J

    iget-wide v6, p0, Landroidx/media3/muxer/Mp4Writer;->reservedMoovSpaceStart:J

    sub-long/2addr v0, v6

    sub-long/2addr v0, v4

    long-to-int v0, v0

    .line 386
    invoke-static {v0}, Ljava/nio/ByteBuffer;->allocate(I)Ljava/nio/ByteBuffer;

    move-result-object v0

    invoke-static {v3, v0}, Landroidx/media3/muxer/BoxUtils;->wrapIntoBox(Ljava/lang/String;Ljava/nio/ByteBuffer;)Ljava/nio/ByteBuffer;

    move-result-object v0

    .line 387
    iget-object v1, p0, Landroidx/media3/muxer/Mp4Writer;->outputFileChannel:Ljava/nio/channels/FileChannel;

    iget-wide v2, p0, Landroidx/media3/muxer/Mp4Writer;->reservedMoovSpaceStart:J

    invoke-virtual {v1, v0, v2, v3}, Ljava/nio/channels/FileChannel;->write(Ljava/nio/ByteBuffer;J)I

    .line 389
    :goto_7a
    iget-wide v0, p0, Landroidx/media3/muxer/Mp4Writer;->mdatDataEnd:J

    iget-wide v2, p0, Landroidx/media3/muxer/Mp4Writer;->mdatStart:J

    sub-long/2addr v0, v2

    invoke-direct {p0, v0, v1}, Landroidx/media3/muxer/Mp4Writer;->updateMdatSize(J)V

    return-void
.end method

.method private maybeWritePendingTrackSamples(Ljava/util/List;)Z
    .registers 10
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/util/List<",
            "Landroidx/media3/muxer/Track;",
            ">;)Z"
        }
    .end annotation

    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    const/4 v0, 0x0

    move v1, v0

    .line 414
    :goto_2
    invoke-interface {p1}, Ljava/util/List;->size()I

    move-result v2

    if-ge v0, v2, :cond_46

    .line 415
    invoke-interface {p1, v0}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Landroidx/media3/muxer/Track;

    .line 417
    iget-object v3, v2, Landroidx/media3/muxer/Track;->pendingSamplesBufferInfo:Ljava/util/Deque;

    invoke-interface {v3}, Ljava/util/Deque;->size()I

    move-result v3

    const/4 v4, 0x2

    if-le v3, v4, :cond_43

    .line 418
    iget-object v3, v2, Landroidx/media3/muxer/Track;->pendingSamplesBufferInfo:Ljava/util/Deque;

    invoke-interface {v3}, Ljava/util/Deque;->peekFirst()Ljava/lang/Object;

    move-result-object v3

    check-cast v3, Landroid/media/MediaCodec$BufferInfo;

    invoke-static {v3}, Landroidx/media3/common/util/Assertions;->checkNotNull(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v3

    check-cast v3, Landroid/media/MediaCodec$BufferInfo;

    .line 419
    iget-object v4, v2, Landroidx/media3/muxer/Track;->pendingSamplesBufferInfo:Ljava/util/Deque;

    invoke-interface {v4}, Ljava/util/Deque;->peekLast()Ljava/lang/Object;

    move-result-object v4

    check-cast v4, Landroid/media/MediaCodec$BufferInfo;

    invoke-static {v4}, Landroidx/media3/common/util/Assertions;->checkNotNull(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v4

    check-cast v4, Landroid/media/MediaCodec$BufferInfo;

    .line 421
    iget-wide v4, v4, Landroid/media/MediaCodec$BufferInfo;->presentationTimeUs:J

    iget-wide v6, v3, Landroid/media/MediaCodec$BufferInfo;->presentationTimeUs:J

    sub-long/2addr v4, v6

    const-wide/32 v6, 0xf4240

    cmp-long v3, v4, v6

    if-lez v3, :cond_43

    .line 424
    invoke-direct {p0, v2}, Landroidx/media3/muxer/Mp4Writer;->writePendingTrackSamples(Landroidx/media3/muxer/Track;)V

    const/4 v1, 0x1

    :cond_43
    add-int/lit8 v0, v0, 0x1

    goto :goto_2

    :cond_46
    return v1
.end method

.method private rewriteMoovWithMdatEmptySpace(J)V
    .registers 5
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    .line 399
    iget-wide v0, p0, Landroidx/media3/muxer/Mp4Writer;->mdatEnd:J

    add-long/2addr v0, p1

    iget-object p1, p0, Landroidx/media3/muxer/Mp4Writer;->lastMoovWritten:Lcom/google/common/collect/Range;

    invoke-virtual {p1}, Lcom/google/common/collect/Range;->upperEndpoint()Ljava/lang/Comparable;

    move-result-object p1

    check-cast p1, Ljava/lang/Long;

    invoke-virtual {p1}, Ljava/lang/Long;->longValue()J

    move-result-wide p1

    invoke-static {v0, v1, p1, p2}, Ljava/lang/Math;->max(JJ)J

    move-result-wide p1

    .line 401
    invoke-direct {p0}, Landroidx/media3/muxer/Mp4Writer;->assembleCurrentMoovData()Ljava/nio/ByteBuffer;

    move-result-object v0

    .line 403
    invoke-direct {p0, p1, p2, v0}, Landroidx/media3/muxer/Mp4Writer;->safelyReplaceMoovAtEnd(JLjava/nio/ByteBuffer;)V

    return-void
.end method

.method private safelyReplaceMoovAtEnd(JLjava/nio/ByteBuffer;)V
    .registers 9
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    .line 344
    iget-object v0, p0, Landroidx/media3/muxer/Mp4Writer;->lastMoovWritten:Lcom/google/common/collect/Range;

    invoke-virtual {v0}, Lcom/google/common/collect/Range;->upperEndpoint()Ljava/lang/Comparable;

    move-result-object v0

    check-cast v0, Ljava/lang/Long;

    invoke-virtual {v0}, Ljava/lang/Long;->longValue()J

    move-result-wide v0

    cmp-long v0, p1, v0

    const/4 v1, 0x1

    const/4 v2, 0x0

    if-ltz v0, :cond_14

    move v0, v1

    goto :goto_15

    :cond_14
    move v0, v2

    :goto_15
    invoke-static {v0}, Landroidx/media3/common/util/Assertions;->checkState(Z)V

    .line 345
    iget-wide v3, p0, Landroidx/media3/muxer/Mp4Writer;->mdatEnd:J

    cmp-long v0, p1, v3

    if-ltz v0, :cond_1f

    goto :goto_20

    :cond_1f
    move v1, v2

    :goto_20
    invoke-static {v1}, Landroidx/media3/common/util/Assertions;->checkState(Z)V

    .line 348
    iget-object v0, p0, Landroidx/media3/muxer/Mp4Writer;->outputFileChannel:Ljava/nio/channels/FileChannel;

    invoke-virtual {v0, p1, p2}, Ljava/nio/channels/FileChannel;->position(J)Ljava/nio/channels/FileChannel;

    .line 349
    iget-object v0, p0, Landroidx/media3/muxer/Mp4Writer;->outputFileChannel:Ljava/nio/channels/FileChannel;

    const-string v1, "free"

    invoke-virtual {p3}, Ljava/nio/ByteBuffer;->duplicate()Ljava/nio/ByteBuffer;

    move-result-object v2

    invoke-static {v1, v2}, Landroidx/media3/muxer/BoxUtils;->wrapIntoBox(Ljava/lang/String;Ljava/nio/ByteBuffer;)Ljava/nio/ByteBuffer;

    move-result-object v1

    invoke-virtual {v0, v1}, Ljava/nio/channels/FileChannel;->write(Ljava/nio/ByteBuffer;)I

    const-wide/16 v0, 0x8

    add-long/2addr v0, p1

    .line 356
    iput-wide v0, p0, Landroidx/media3/muxer/Mp4Writer;->mdatEnd:J

    .line 357
    iget-wide v2, p0, Landroidx/media3/muxer/Mp4Writer;->mdatStart:J

    sub-long/2addr v0, v2

    invoke-direct {p0, v0, v1}, Landroidx/media3/muxer/Mp4Writer;->updateMdatSize(J)V

    .line 360
    invoke-static {p1, p2}, Ljava/lang/Long;->valueOf(J)Ljava/lang/Long;

    move-result-object v0

    invoke-virtual {p3}, Ljava/nio/ByteBuffer;->remaining()I

    move-result p3

    int-to-long v1, p3

    add-long/2addr p1, v1

    invoke-static {p1, p2}, Ljava/lang/Long;->valueOf(J)Ljava/lang/Long;

    move-result-object p1

    invoke-static {v0, p1}, Lcom/google/common/collect/Range;->closed(Ljava/lang/Comparable;Ljava/lang/Comparable;)Lcom/google/common/collect/Range;

    move-result-object p1

    iput-object p1, p0, Landroidx/media3/muxer/Mp4Writer;->lastMoovWritten:Lcom/google/common/collect/Range;

    return-void
.end method

.method private updateMdatSize(J)V
    .registers 8
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    .line 495
    iget-object v0, p0, Landroidx/media3/muxer/Mp4Writer;->outputFileChannel:Ljava/nio/channels/FileChannel;

    iget-wide v1, p0, Landroidx/media3/muxer/Mp4Writer;->mdatStart:J

    const-wide/16 v3, 0x8

    add-long/2addr v1, v3

    invoke-virtual {v0, v1, v2}, Ljava/nio/channels/FileChannel;->position(J)Ljava/nio/channels/FileChannel;

    const/16 v0, 0x8

    .line 496
    invoke-static {v0}, Ljava/nio/ByteBuffer;->allocate(I)Ljava/nio/ByteBuffer;

    move-result-object v0

    .line 497
    invoke-virtual {v0, p1, p2}, Ljava/nio/ByteBuffer;->putLong(J)Ljava/nio/ByteBuffer;

    .line 498
    invoke-virtual {v0}, Ljava/nio/ByteBuffer;->flip()Ljava/nio/Buffer;

    .line 499
    iget-object p1, p0, Landroidx/media3/muxer/Mp4Writer;->outputFileChannel:Ljava/nio/channels/FileChannel;

    invoke-virtual {p1, v0}, Ljava/nio/channels/FileChannel;->write(Ljava/nio/ByteBuffer;)I

    return-void
.end method

.method private writeEdvdBox()V
    .registers 7
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    const-wide/16 v0, 0x0

    .line 197
    invoke-static {v0, v1}, Landroidx/media3/muxer/MuxerUtil;->getEditableTracksOffsetMetadata(J)Landroidx/media3/container/MdtaMetadataEntry;

    move-result-object v0

    .line 198
    iget-object v1, p0, Landroidx/media3/muxer/Mp4Writer;->metadataCollector:Landroidx/media3/muxer/MetadataCollector;

    invoke-virtual {v1, v0}, Landroidx/media3/muxer/MetadataCollector;->addMetadata(Landroidx/media3/common/Metadata$Entry;)V

    .line 199
    invoke-direct {p0}, Landroidx/media3/muxer/Mp4Writer;->getEdvdBox()Ljava/nio/ByteBuffer;

    move-result-object v1

    .line 200
    iget-object v2, p0, Landroidx/media3/muxer/Mp4Writer;->metadataCollector:Landroidx/media3/muxer/MetadataCollector;

    invoke-virtual {v1}, Ljava/nio/ByteBuffer;->remaining()I

    move-result v3

    int-to-long v3, v3

    invoke-static {v3, v4}, Landroidx/media3/muxer/MuxerUtil;->getEditableTracksLengthMetadata(J)Landroidx/media3/container/MdtaMetadataEntry;

    move-result-object v3

    invoke-virtual {v2, v3}, Landroidx/media3/muxer/MetadataCollector;->addMetadata(Landroidx/media3/common/Metadata$Entry;)V

    .line 201
    invoke-virtual {p0}, Landroidx/media3/muxer/Mp4Writer;->finalizeMoovBox()V

    .line 203
    iget-object v2, p0, Landroidx/media3/muxer/Mp4Writer;->metadataCollector:Landroidx/media3/muxer/MetadataCollector;

    invoke-virtual {v2, v0}, Landroidx/media3/muxer/MetadataCollector;->removeMdtaMetadataEntry(Landroidx/media3/container/MdtaMetadataEntry;)V

    .line 204
    iget-object v0, p0, Landroidx/media3/muxer/Mp4Writer;->metadataCollector:Landroidx/media3/muxer/MetadataCollector;

    iget-object v2, p0, Landroidx/media3/muxer/Mp4Writer;->outputFileChannel:Ljava/nio/channels/FileChannel;

    invoke-virtual {v2}, Ljava/nio/channels/FileChannel;->size()J

    move-result-wide v2

    invoke-static {v2, v3}, Landroidx/media3/muxer/MuxerUtil;->getEditableTracksOffsetMetadata(J)Landroidx/media3/container/MdtaMetadataEntry;

    move-result-object v2

    invoke-virtual {v0, v2}, Landroidx/media3/muxer/MetadataCollector;->addMetadata(Landroidx/media3/common/Metadata$Entry;)V

    .line 205
    iget-object v0, p0, Landroidx/media3/muxer/Mp4Writer;->outputFileChannel:Ljava/nio/channels/FileChannel;

    invoke-virtual {v0}, Ljava/nio/channels/FileChannel;->size()J

    move-result-wide v2

    .line 206
    invoke-virtual {p0}, Landroidx/media3/muxer/Mp4Writer;->finalizeMoovBox()V

    .line 207
    iget-object v0, p0, Landroidx/media3/muxer/Mp4Writer;->outputFileChannel:Ljava/nio/channels/FileChannel;

    invoke-virtual {v0}, Ljava/nio/channels/FileChannel;->size()J

    move-result-wide v4

    cmp-long v0, v2, v4

    if-nez v0, :cond_49

    const/4 v0, 0x1

    goto :goto_4a

    :cond_49
    const/4 v0, 0x0

    :goto_4a
    invoke-static {v0}, Landroidx/media3/common/util/Assertions;->checkState(Z)V

    .line 209
    iget-object v0, p0, Landroidx/media3/muxer/Mp4Writer;->outputFileChannel:Ljava/nio/channels/FileChannel;

    invoke-virtual {v0}, Ljava/nio/channels/FileChannel;->size()J

    move-result-wide v2

    invoke-virtual {v0, v2, v3}, Ljava/nio/channels/FileChannel;->position(J)Ljava/nio/channels/FileChannel;

    .line 210
    iget-object v0, p0, Landroidx/media3/muxer/Mp4Writer;->outputFileChannel:Ljava/nio/channels/FileChannel;

    invoke-virtual {v0, v1}, Ljava/nio/channels/FileChannel;->write(Ljava/nio/ByteBuffer;)I

    return-void
.end method

.method private writeHeader()V
    .registers 6
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    .line 297
    iget-object v0, p0, Landroidx/media3/muxer/Mp4Writer;->outputFileChannel:Ljava/nio/channels/FileChannel;

    const-wide/16 v1, 0x0

    invoke-virtual {v0, v1, v2}, Ljava/nio/channels/FileChannel;->position(J)Ljava/nio/channels/FileChannel;

    .line 298
    iget-object v0, p0, Landroidx/media3/muxer/Mp4Writer;->outputFileChannel:Ljava/nio/channels/FileChannel;

    invoke-static {}, Landroidx/media3/muxer/Boxes;->ftyp()Ljava/nio/ByteBuffer;

    move-result-object v1

    invoke-virtual {v0, v1}, Ljava/nio/channels/FileChannel;->write(Ljava/nio/ByteBuffer;)I

    .line 300
    iget-boolean v0, p0, Landroidx/media3/muxer/Mp4Writer;->canWriteMoovAtStart:Z

    if-eqz v0, :cond_36

    .line 302
    iget-object v0, p0, Landroidx/media3/muxer/Mp4Writer;->outputFileChannel:Ljava/nio/channels/FileChannel;

    invoke-virtual {v0}, Ljava/nio/channels/FileChannel;->position()J

    move-result-wide v0

    iput-wide v0, p0, Landroidx/media3/muxer/Mp4Writer;->reservedMoovSpaceStart:J

    .line 303
    iget-object v0, p0, Landroidx/media3/muxer/Mp4Writer;->outputFileChannel:Ljava/nio/channels/FileChannel;

    const v1, 0x61a80

    .line 304
    invoke-static {v1}, Ljava/nio/ByteBuffer;->allocate(I)Ljava/nio/ByteBuffer;

    move-result-object v1

    const-string v2, "free"

    invoke-static {v2, v1}, Landroidx/media3/muxer/BoxUtils;->wrapIntoBox(Ljava/lang/String;Ljava/nio/ByteBuffer;)Ljava/nio/ByteBuffer;

    move-result-object v1

    .line 303
    invoke-virtual {v0, v1}, Ljava/nio/channels/FileChannel;->write(Ljava/nio/ByteBuffer;)I

    .line 305
    iget-object v0, p0, Landroidx/media3/muxer/Mp4Writer;->outputFileChannel:Ljava/nio/channels/FileChannel;

    invoke-virtual {v0}, Ljava/nio/channels/FileChannel;->position()J

    move-result-wide v0

    iput-wide v0, p0, Landroidx/media3/muxer/Mp4Writer;->reservedMoovSpaceEnd:J

    .line 309
    :cond_36
    iget-object v0, p0, Landroidx/media3/muxer/Mp4Writer;->outputFileChannel:Ljava/nio/channels/FileChannel;

    invoke-virtual {v0}, Ljava/nio/channels/FileChannel;->position()J

    move-result-wide v0

    iput-wide v0, p0, Landroidx/media3/muxer/Mp4Writer;->mdatStart:J

    const/16 v0, 0x10

    .line 310
    invoke-static {v0}, Ljava/nio/ByteBuffer;->allocate(I)Ljava/nio/ByteBuffer;

    move-result-object v0

    const/4 v1, 0x1

    .line 311
    invoke-virtual {v0, v1}, Ljava/nio/ByteBuffer;->putInt(I)Ljava/nio/ByteBuffer;

    .line 312
    const-string v1, "mdat"

    invoke-static {v1}, Landroidx/media3/common/util/Util;->getUtf8Bytes(Ljava/lang/String;)[B

    move-result-object v1

    invoke-virtual {v0, v1}, Ljava/nio/ByteBuffer;->put([B)Ljava/nio/ByteBuffer;

    const-wide/16 v1, 0x10

    .line 313
    invoke-virtual {v0, v1, v2}, Ljava/nio/ByteBuffer;->putLong(J)Ljava/nio/ByteBuffer;

    .line 314
    invoke-virtual {v0}, Ljava/nio/ByteBuffer;->flip()Ljava/nio/Buffer;

    .line 315
    iget-object v3, p0, Landroidx/media3/muxer/Mp4Writer;->outputFileChannel:Ljava/nio/channels/FileChannel;

    invoke-virtual {v3, v0}, Ljava/nio/channels/FileChannel;->write(Ljava/nio/ByteBuffer;)I

    .line 318
    iget-wide v3, p0, Landroidx/media3/muxer/Mp4Writer;->mdatStart:J

    add-long/2addr v3, v1

    iput-wide v3, p0, Landroidx/media3/muxer/Mp4Writer;->mdatDataEnd:J

    .line 319
    iget-boolean v0, p0, Landroidx/media3/muxer/Mp4Writer;->canWriteMoovAtStart:Z

    if-eqz v0, :cond_6c

    const-wide v3, 0x7fffffffffffffffL

    :cond_6c
    iput-wide v3, p0, Landroidx/media3/muxer/Mp4Writer;->mdatEnd:J

    return-void
.end method

.method private writePendingTrackSamples(Landroidx/media3/muxer/Track;)V
    .registers 12
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    .line 433
    iget-object v0, p1, Landroidx/media3/muxer/Track;->pendingSamplesByteBuffer:Ljava/util/Deque;

    invoke-interface {v0}, Ljava/util/Deque;->size()I

    move-result v0

    iget-object v1, p1, Landroidx/media3/muxer/Track;->pendingSamplesBufferInfo:Ljava/util/Deque;

    invoke-interface {v1}, Ljava/util/Deque;->size()I

    move-result v1

    const/4 v2, 0x0

    const/4 v3, 0x1

    if-ne v0, v1, :cond_12

    move v0, v3

    goto :goto_13

    :cond_12
    move v0, v2

    :goto_13
    invoke-static {v0}, Landroidx/media3/common/util/Assertions;->checkState(Z)V

    .line 434
    iget-object v0, p1, Landroidx/media3/muxer/Track;->pendingSamplesBufferInfo:Ljava/util/Deque;

    invoke-interface {v0}, Ljava/util/Deque;->isEmpty()Z

    move-result v0

    if-eqz v0, :cond_1f

    return-void

    .line 438
    :cond_1f
    iget-object v0, p0, Landroidx/media3/muxer/Mp4Writer;->hasWrittenSamples:Ljava/util/concurrent/atomic/AtomicBoolean;

    invoke-virtual {v0, v3}, Ljava/util/concurrent/atomic/AtomicBoolean;->getAndSet(Z)Z

    move-result v0

    if-nez v0, :cond_2a

    .line 439
    invoke-direct {p0}, Landroidx/media3/muxer/Mp4Writer;->writeHeader()V

    .line 444
    :cond_2a
    iget-object v0, p1, Landroidx/media3/muxer/Track;->pendingSamplesByteBuffer:Ljava/util/Deque;

    invoke-interface {v0}, Ljava/util/Deque;->iterator()Ljava/util/Iterator;

    move-result-object v0

    const-wide/16 v4, 0x0

    :goto_32
    invoke-interface {v0}, Ljava/util/Iterator;->hasNext()Z

    move-result v1

    if-eqz v1, :cond_45

    invoke-interface {v0}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Ljava/nio/ByteBuffer;

    .line 445
    invoke-virtual {v1}, Ljava/nio/ByteBuffer;->limit()I

    move-result v1

    int-to-long v6, v1

    add-long/2addr v4, v6

    goto :goto_32

    .line 448
    :cond_45
    invoke-direct {p0, v4, v5}, Landroidx/media3/muxer/Mp4Writer;->maybeExtendMdatAndRewriteMoov(J)V

    .line 450
    iget-object v0, p1, Landroidx/media3/muxer/Track;->writtenChunkOffsets:Ljava/util/List;

    iget-wide v4, p0, Landroidx/media3/muxer/Mp4Writer;->mdatDataEnd:J

    invoke-static {v4, v5}, Ljava/lang/Long;->valueOf(J)Ljava/lang/Long;

    move-result-object v1

    invoke-interface {v0, v1}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    .line 451
    iget-object v0, p1, Landroidx/media3/muxer/Track;->writtenChunkSampleCounts:Ljava/util/List;

    iget-object v1, p1, Landroidx/media3/muxer/Track;->pendingSamplesBufferInfo:Ljava/util/Deque;

    invoke-interface {v1}, Ljava/util/Deque;->size()I

    move-result v1

    invoke-static {v1}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v1

    invoke-interface {v0, v1}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    .line 454
    :cond_62
    iget-object v0, p1, Landroidx/media3/muxer/Track;->pendingSamplesBufferInfo:Ljava/util/Deque;

    invoke-interface {v0}, Ljava/util/Deque;->removeFirst()Ljava/lang/Object;

    move-result-object v0

    move-object v4, v0

    check-cast v4, Landroid/media/MediaCodec$BufferInfo;

    .line 455
    iget-object v0, p1, Landroidx/media3/muxer/Track;->pendingSamplesByteBuffer:Ljava/util/Deque;

    invoke-interface {v0}, Ljava/util/Deque;->removeFirst()Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Ljava/nio/ByteBuffer;

    .line 459
    iget-object v1, p1, Landroidx/media3/muxer/Track;->format:Landroidx/media3/common/Format;

    iget-object v1, v1, Landroidx/media3/common/Format;->sampleMimeType:Ljava/lang/String;

    invoke-static {v1}, Landroidx/media3/common/util/Assertions;->checkNotNull(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Ljava/lang/String;

    invoke-static {v1}, Landroidx/media3/muxer/AnnexBUtils;->doesSampleContainAnnexBNalUnits(Ljava/lang/String;)Z

    move-result v1

    if-eqz v1, :cond_98

    .line 460
    iget-object v1, p0, Landroidx/media3/muxer/Mp4Writer;->annexBToAvccConverter:Landroidx/media3/muxer/AnnexBToAvccConverter;

    invoke-interface {v1, v0}, Landroidx/media3/muxer/AnnexBToAvccConverter;->process(Ljava/nio/ByteBuffer;)Ljava/nio/ByteBuffer;

    move-result-object v0

    .line 462
    invoke-virtual {v0}, Ljava/nio/ByteBuffer;->position()I

    move-result v5

    .line 463
    invoke-virtual {v0}, Ljava/nio/ByteBuffer;->remaining()I

    move-result v6

    iget-wide v7, v4, Landroid/media/MediaCodec$BufferInfo;->presentationTimeUs:J

    iget v9, v4, Landroid/media/MediaCodec$BufferInfo;->flags:I

    .line 461
    invoke-virtual/range {v4 .. v9}, Landroid/media/MediaCodec$BufferInfo;->set(IIJI)V

    .line 470
    :cond_98
    invoke-virtual {v0}, Ljava/nio/ByteBuffer;->remaining()I

    move-result v1

    int-to-long v5, v1

    invoke-direct {p0, v5, v6}, Landroidx/media3/muxer/Mp4Writer;->maybeExtendMdatAndRewriteMoov(J)V

    .line 472
    iget-wide v5, p0, Landroidx/media3/muxer/Mp4Writer;->mdatDataEnd:J

    iget-object v1, p0, Landroidx/media3/muxer/Mp4Writer;->outputFileChannel:Ljava/nio/channels/FileChannel;

    invoke-virtual {v1, v0, v5, v6}, Ljava/nio/channels/FileChannel;->write(Ljava/nio/ByteBuffer;J)I

    move-result v0

    int-to-long v0, v0

    add-long/2addr v5, v0

    iput-wide v5, p0, Landroidx/media3/muxer/Mp4Writer;->mdatDataEnd:J

    .line 473
    iget-object v0, p1, Landroidx/media3/muxer/Track;->writtenSamples:Ljava/util/List;

    invoke-interface {v0, v4}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    .line 474
    iget-object v0, p1, Landroidx/media3/muxer/Track;->pendingSamplesBufferInfo:Ljava/util/Deque;

    invoke-interface {v0}, Ljava/util/Deque;->isEmpty()Z

    move-result v0

    if-eqz v0, :cond_62

    .line 475
    iget-wide v0, p0, Landroidx/media3/muxer/Mp4Writer;->mdatDataEnd:J

    iget-wide v4, p0, Landroidx/media3/muxer/Mp4Writer;->mdatEnd:J

    cmp-long p1, v0, v4

    if-gtz p1, :cond_c2

    move v2, v3

    :cond_c2
    invoke-static {v2}, Landroidx/media3/common/util/Assertions;->checkState(Z)V

    return-void
.end method


# virtual methods
.method public addEditableVideoTrack(ILandroidx/media3/common/Format;)Landroidx/media3/muxer/Track;
    .registers 5

    .line 135
    new-instance v0, Landroidx/media3/muxer/Track;

    iget-boolean v1, p0, Landroidx/media3/muxer/Mp4Writer;->sampleCopyEnabled:Z

    invoke-direct {v0, p2, p1, v1}, Landroidx/media3/muxer/Track;-><init>(Landroidx/media3/common/Format;IZ)V

    .line 136
    iget-object p1, p0, Landroidx/media3/muxer/Mp4Writer;->editableVideoTracks:Ljava/util/List;

    invoke-interface {p1, v0}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    .line 137
    iget-object p1, p0, Landroidx/media3/muxer/Mp4Writer;->editableVideoTracks:Ljava/util/List;

    new-instance p2, Landroidx/media3/muxer/Mp4Writer$$ExternalSyntheticLambda0;

    invoke-direct {p2}, Landroidx/media3/muxer/Mp4Writer$$ExternalSyntheticLambda0;-><init>()V

    invoke-static {p1, p2}, Ljava/util/Collections;->sort(Ljava/util/List;Ljava/util/Comparator;)V

    return-object v0
.end method

.method public addTrack(ILandroidx/media3/common/Format;)Landroidx/media3/muxer/Track;
    .registers 5

    .line 119
    new-instance v0, Landroidx/media3/muxer/Track;

    iget-boolean v1, p0, Landroidx/media3/muxer/Mp4Writer;->sampleCopyEnabled:Z

    invoke-direct {v0, p2, p1, v1}, Landroidx/media3/muxer/Track;-><init>(Landroidx/media3/common/Format;IZ)V

    .line 120
    iget-object p1, p0, Landroidx/media3/muxer/Mp4Writer;->tracks:Ljava/util/List;

    invoke-interface {p1, v0}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    .line 121
    iget-object p1, p0, Landroidx/media3/muxer/Mp4Writer;->tracks:Ljava/util/List;

    new-instance p2, Landroidx/media3/muxer/Mp4Writer$$ExternalSyntheticLambda1;

    invoke-direct {p2}, Landroidx/media3/muxer/Mp4Writer$$ExternalSyntheticLambda1;-><init>()V

    invoke-static {p1, p2}, Ljava/util/Collections;->sort(Ljava/util/List;Ljava/util/Comparator;)V

    return-object v0
.end method

.method public finalizeMoovBox()V
    .registers 12
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    .line 241
    iget-boolean v0, p0, Landroidx/media3/muxer/Mp4Writer;->canWriteMoovAtStart:Z

    if-eqz v0, :cond_8

    .line 242
    invoke-direct {p0}, Landroidx/media3/muxer/Mp4Writer;->maybeWriteMoovAtStart()V

    return-void

    .line 251
    :cond_8
    invoke-direct {p0}, Landroidx/media3/muxer/Mp4Writer;->assembleCurrentMoovData()Ljava/nio/ByteBuffer;

    move-result-object v0

    .line 253
    invoke-virtual {v0}, Ljava/nio/ByteBuffer;->remaining()I

    move-result v1

    add-int/lit8 v2, v1, 0x8

    .line 258
    iget-wide v3, p0, Landroidx/media3/muxer/Mp4Writer;->mdatEnd:J

    iget-wide v5, p0, Landroidx/media3/muxer/Mp4Writer;->mdatDataEnd:J

    sub-long/2addr v3, v5

    int-to-long v5, v2

    cmp-long v2, v3, v5

    const/4 v3, 0x1

    const/4 v4, 0x0

    if-gez v2, :cond_3d

    .line 261
    iget-object v2, p0, Landroidx/media3/muxer/Mp4Writer;->lastMoovWritten:Lcom/google/common/collect/Range;

    .line 262
    invoke-virtual {v2}, Lcom/google/common/collect/Range;->upperEndpoint()Ljava/lang/Comparable;

    move-result-object v2

    check-cast v2, Ljava/lang/Long;

    invoke-virtual {v2}, Ljava/lang/Long;->longValue()J

    move-result-wide v7

    add-long/2addr v7, v5

    .line 261
    invoke-direct {p0, v7, v8, v0}, Landroidx/media3/muxer/Mp4Writer;->safelyReplaceMoovAtEnd(JLjava/nio/ByteBuffer;)V

    .line 263
    iget-wide v7, p0, Landroidx/media3/muxer/Mp4Writer;->mdatEnd:J

    iget-wide v9, p0, Landroidx/media3/muxer/Mp4Writer;->mdatDataEnd:J

    sub-long/2addr v7, v9

    cmp-long v2, v7, v5

    if-ltz v2, :cond_39

    move v2, v3

    goto :goto_3a

    :cond_39
    move v2, v4

    :goto_3a
    invoke-static {v2}, Landroidx/media3/common/util/Assertions;->checkState(Z)V

    .line 267
    :cond_3d
    iget-wide v5, p0, Landroidx/media3/muxer/Mp4Writer;->mdatDataEnd:J

    .line 268
    iget-object v2, p0, Landroidx/media3/muxer/Mp4Writer;->outputFileChannel:Ljava/nio/channels/FileChannel;

    invoke-virtual {v2, v5, v6}, Ljava/nio/channels/FileChannel;->position(J)Ljava/nio/channels/FileChannel;

    .line 269
    iget-object v2, p0, Landroidx/media3/muxer/Mp4Writer;->outputFileChannel:Ljava/nio/channels/FileChannel;

    invoke-virtual {v2, v0}, Ljava/nio/channels/FileChannel;->write(Ljava/nio/ByteBuffer;)I

    .line 272
    iget-object v2, p0, Landroidx/media3/muxer/Mp4Writer;->lastMoovWritten:Lcom/google/common/collect/Range;

    invoke-virtual {v2}, Lcom/google/common/collect/Range;->upperEndpoint()Ljava/lang/Comparable;

    move-result-object v2

    check-cast v2, Ljava/lang/Long;

    invoke-virtual {v2}, Ljava/lang/Long;->longValue()J

    move-result-wide v7

    int-to-long v1, v1

    add-long/2addr v1, v5

    sub-long/2addr v7, v1

    const-wide/32 v9, 0x7fffffff

    cmp-long v9, v7, v9

    if-gez v9, :cond_60

    goto :goto_61

    :cond_60
    move v3, v4

    .line 275
    :goto_61
    invoke-static {v3}, Landroidx/media3/common/util/Assertions;->checkState(Z)V

    const/16 v3, 0x8

    .line 277
    invoke-static {v3}, Ljava/nio/ByteBuffer;->allocate(I)Ljava/nio/ByteBuffer;

    move-result-object v3

    long-to-int v4, v7

    .line 278
    invoke-virtual {v3, v4}, Ljava/nio/ByteBuffer;->putInt(I)Ljava/nio/ByteBuffer;

    .line 279
    const-string v4, "free"

    invoke-static {v4}, Landroidx/media3/common/util/Util;->getUtf8Bytes(Ljava/lang/String;)[B

    move-result-object v4

    invoke-virtual {v3, v4}, Ljava/nio/ByteBuffer;->put([B)Ljava/nio/ByteBuffer;

    .line 280
    invoke-virtual {v3}, Ljava/nio/ByteBuffer;->flip()Ljava/nio/Buffer;

    .line 281
    iget-object v4, p0, Landroidx/media3/muxer/Mp4Writer;->outputFileChannel:Ljava/nio/channels/FileChannel;

    invoke-virtual {v4, v3}, Ljava/nio/channels/FileChannel;->write(Ljava/nio/ByteBuffer;)I

    .line 288
    iput-wide v5, p0, Landroidx/media3/muxer/Mp4Writer;->mdatEnd:J

    .line 289
    iget-wide v3, p0, Landroidx/media3/muxer/Mp4Writer;->mdatStart:J

    sub-long v3, v5, v3

    invoke-direct {p0, v3, v4}, Landroidx/media3/muxer/Mp4Writer;->updateMdatSize(J)V

    .line 290
    invoke-static {v5, v6}, Ljava/lang/Long;->valueOf(J)Ljava/lang/Long;

    move-result-object v3

    invoke-virtual {v0}, Ljava/nio/ByteBuffer;->limit()I

    move-result v0

    int-to-long v7, v0

    add-long/2addr v5, v7

    invoke-static {v5, v6}, Ljava/lang/Long;->valueOf(J)Ljava/lang/Long;

    move-result-object v0

    invoke-static {v3, v0}, Lcom/google/common/collect/Range;->closed(Ljava/lang/Comparable;Ljava/lang/Comparable;)Lcom/google/common/collect/Range;

    move-result-object v0

    iput-object v0, p0, Landroidx/media3/muxer/Mp4Writer;->lastMoovWritten:Lcom/google/common/collect/Range;

    .line 293
    iget-object v0, p0, Landroidx/media3/muxer/Mp4Writer;->outputFileChannel:Ljava/nio/channels/FileChannel;

    invoke-virtual {v0, v1, v2}, Ljava/nio/channels/FileChannel;->truncate(J)Ljava/nio/channels/FileChannel;

    return-void
.end method

.method public finishWritingSamplesAndFinalizeMoovBox()V
    .registers 4
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    const/4 v0, 0x0

    move v1, v0

    .line 175
    :goto_2
    iget-object v2, p0, Landroidx/media3/muxer/Mp4Writer;->tracks:Ljava/util/List;

    invoke-interface {v2}, Ljava/util/List;->size()I

    move-result v2

    if-ge v1, v2, :cond_18

    .line 176
    iget-object v2, p0, Landroidx/media3/muxer/Mp4Writer;->tracks:Ljava/util/List;

    invoke-interface {v2, v1}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Landroidx/media3/muxer/Track;

    invoke-direct {p0, v2}, Landroidx/media3/muxer/Mp4Writer;->writePendingTrackSamples(Landroidx/media3/muxer/Track;)V

    add-int/lit8 v1, v1, 0x1

    goto :goto_2

    .line 178
    :cond_18
    :goto_18
    iget-object v1, p0, Landroidx/media3/muxer/Mp4Writer;->editableVideoTracks:Ljava/util/List;

    invoke-interface {v1}, Ljava/util/List;->size()I

    move-result v1

    if-ge v0, v1, :cond_2e

    .line 179
    iget-object v1, p0, Landroidx/media3/muxer/Mp4Writer;->editableVideoTracks:Ljava/util/List;

    invoke-interface {v1, v0}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Landroidx/media3/muxer/Track;

    invoke-direct {p0, v1}, Landroidx/media3/muxer/Mp4Writer;->writePendingTrackSamples(Landroidx/media3/muxer/Track;)V

    add-int/lit8 v0, v0, 0x1

    goto :goto_18

    .line 183
    :cond_2e
    iget-object v0, p0, Landroidx/media3/muxer/Mp4Writer;->hasWrittenSamples:Ljava/util/concurrent/atomic/AtomicBoolean;

    invoke-virtual {v0}, Ljava/util/concurrent/atomic/AtomicBoolean;->get()Z

    move-result v0

    if-nez v0, :cond_37

    goto :goto_45

    .line 187
    :cond_37
    invoke-virtual {p0}, Landroidx/media3/muxer/Mp4Writer;->finalizeMoovBox()V

    .line 189
    iget-object v0, p0, Landroidx/media3/muxer/Mp4Writer;->editableVideoTracks:Ljava/util/List;

    invoke-interface {v0}, Ljava/util/List;->isEmpty()Z

    move-result v0

    if-nez v0, :cond_45

    .line 190
    invoke-direct {p0}, Landroidx/media3/muxer/Mp4Writer;->writeEdvdBox()V

    :cond_45
    :goto_45
    return-void
.end method

.method public writeSampleData(Landroidx/media3/muxer/Track;Ljava/nio/ByteBuffer;Landroid/media/MediaCodec$BufferInfo;)V
    .registers 8
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    .line 151
    invoke-virtual {p1, p2, p3}, Landroidx/media3/muxer/Track;->writeSampleData(Ljava/nio/ByteBuffer;Landroid/media/MediaCodec$BufferInfo;)V

    .line 152
    iget-boolean p2, p0, Landroidx/media3/muxer/Mp4Writer;->sampleBatchingEnabled:Z

    if-eqz p2, :cond_b

    .line 153
    invoke-direct {p0}, Landroidx/media3/muxer/Mp4Writer;->doInterleave()V

    return-void

    .line 155
    :cond_b
    invoke-direct {p0, p1}, Landroidx/media3/muxer/Mp4Writer;->writePendingTrackSamples(Landroidx/media3/muxer/Track;)V

    .line 156
    iget-object p2, p0, Landroidx/media3/muxer/Mp4Writer;->tracks:Ljava/util/List;

    invoke-interface {p2, p1}, Ljava/util/List;->contains(Ljava/lang/Object;)Z

    move-result p1

    .line 157
    iget-wide p2, p3, Landroid/media/MediaCodec$BufferInfo;->presentationTimeUs:J

    if-eqz p1, :cond_2c

    .line 158
    iget-boolean p1, p0, Landroidx/media3/muxer/Mp4Writer;->canWriteMoovAtStart:Z

    if-eqz p1, :cond_2c

    iget-wide v0, p0, Landroidx/media3/muxer/Mp4Writer;->lastMoovWrittenAtSampleTimestampUs:J

    sub-long v0, p2, v0

    const-wide/32 v2, 0xf4240

    cmp-long p1, v0, v2

    if-ltz p1, :cond_2c

    .line 162
    invoke-direct {p0}, Landroidx/media3/muxer/Mp4Writer;->maybeWriteMoovAtStart()V

    .line 163
    iput-wide p2, p0, Landroidx/media3/muxer/Mp4Writer;->lastMoovWrittenAtSampleTimestampUs:J

    :cond_2c
    return-void
.end method
