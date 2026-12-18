.class public final Landroidx/media3/muxer/Mp4Muxer;
.super Ljava/lang/Object;
.source "Mp4Muxer.java"

# interfaces
.implements Landroidx/media3/muxer/Muxer;


# annotations
.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Landroidx/media3/muxer/Mp4Muxer$EditableVideoParameters;,
        Landroidx/media3/muxer/Mp4Muxer$Builder;,
        Landroidx/media3/muxer/Mp4Muxer$FileFormat;,
        Landroidx/media3/muxer/Mp4Muxer$LastSampleDurationBehavior;
    }
.end annotation


# static fields
.field public static final FILE_FORMAT_DEFAULT:I = 0x0

.field public static final FILE_FORMAT_EDITABLE_VIDEO:I = 0x1

.field public static final LAST_SAMPLE_DURATION_BEHAVIOR_SET_FROM_END_OF_STREAM_BUFFER_OR_DUPLICATE_PREVIOUS:I = 0x1

.field public static final LAST_SAMPLE_DURATION_BEHAVIOR_SET_TO_ZERO:I = 0x0

.field private static final TAG:Ljava/lang/String; = "Mp4Muxer"


# instance fields
.field private final annexBToAvccConverter:Landroidx/media3/muxer/AnnexBToAvccConverter;

.field private final attemptStreamableOutputEnabled:Z

.field private cacheFileOutputStream:Ljava/io/FileOutputStream;

.field private cacheFilePath:Ljava/lang/String;

.field private editableVideoMetadataCollector:Landroidx/media3/muxer/MetadataCollector;

.field private editableVideoMp4Writer:Landroidx/media3/muxer/Mp4Writer;

.field private final editableVideoParameters:Landroidx/media3/muxer/Mp4Muxer$EditableVideoParameters;

.field private final editableVideoTracks:Ljava/util/List;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/List<",
            "Landroidx/media3/muxer/Track;",
            ">;"
        }
    .end annotation
.end field

.field private final lastSampleDurationBehavior:I

.field private final metadataCollector:Landroidx/media3/muxer/MetadataCollector;

.field private final mp4Writer:Landroidx/media3/muxer/Mp4Writer;

.field private final outputChannel:Ljava/nio/channels/FileChannel;

.field private final outputFileFormat:I

.field private final outputStream:Ljava/io/FileOutputStream;

.field private final sampleBatchingEnabled:Z

.field private final sampleCopyEnabled:Z


# direct methods
.method private constructor <init>(Ljava/io/FileOutputStream;ILandroidx/media3/muxer/AnnexBToAvccConverter;ZZZILandroidx/media3/muxer/Mp4Muxer$EditableVideoParameters;)V
    .registers 9

    .line 364
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 365
    iput-object p1, p0, Landroidx/media3/muxer/Mp4Muxer;->outputStream:Ljava/io/FileOutputStream;

    .line 366
    invoke-virtual {p1}, Ljava/io/FileOutputStream;->getChannel()Ljava/nio/channels/FileChannel;

    move-result-object p1

    iput-object p1, p0, Landroidx/media3/muxer/Mp4Muxer;->outputChannel:Ljava/nio/channels/FileChannel;

    .line 367
    iput p2, p0, Landroidx/media3/muxer/Mp4Muxer;->lastSampleDurationBehavior:I

    .line 368
    iput-object p3, p0, Landroidx/media3/muxer/Mp4Muxer;->annexBToAvccConverter:Landroidx/media3/muxer/AnnexBToAvccConverter;

    .line 369
    iput-boolean p4, p0, Landroidx/media3/muxer/Mp4Muxer;->sampleCopyEnabled:Z

    .line 370
    iput-boolean p5, p0, Landroidx/media3/muxer/Mp4Muxer;->sampleBatchingEnabled:Z

    .line 371
    iput-boolean p6, p0, Landroidx/media3/muxer/Mp4Muxer;->attemptStreamableOutputEnabled:Z

    .line 372
    iput p7, p0, Landroidx/media3/muxer/Mp4Muxer;->outputFileFormat:I

    .line 373
    iput-object p8, p0, Landroidx/media3/muxer/Mp4Muxer;->editableVideoParameters:Landroidx/media3/muxer/Mp4Muxer$EditableVideoParameters;

    move p8, p6

    move p6, p4

    move-object p4, p3

    .line 374
    new-instance p3, Landroidx/media3/muxer/MetadataCollector;

    invoke-direct {p3}, Landroidx/media3/muxer/MetadataCollector;-><init>()V

    iput-object p3, p0, Landroidx/media3/muxer/Mp4Muxer;->metadataCollector:Landroidx/media3/muxer/MetadataCollector;

    move p7, p5

    move p5, p2

    move-object p2, p1

    .line 375
    new-instance p1, Landroidx/media3/muxer/Mp4Writer;

    invoke-direct/range {p1 .. p8}, Landroidx/media3/muxer/Mp4Writer;-><init>(Ljava/nio/channels/FileChannel;Landroidx/media3/muxer/MetadataCollector;Landroidx/media3/muxer/AnnexBToAvccConverter;IZZZ)V

    iput-object p1, p0, Landroidx/media3/muxer/Mp4Muxer;->mp4Writer:Landroidx/media3/muxer/Mp4Writer;

    .line 384
    new-instance p1, Ljava/util/ArrayList;

    invoke-direct {p1}, Ljava/util/ArrayList;-><init>()V

    iput-object p1, p0, Landroidx/media3/muxer/Mp4Muxer;->editableVideoTracks:Ljava/util/List;

    return-void
.end method

.method synthetic constructor <init>(Ljava/io/FileOutputStream;ILandroidx/media3/muxer/AnnexBToAvccConverter;ZZZILandroidx/media3/muxer/Mp4Muxer$EditableVideoParameters;Landroidx/media3/muxer/Mp4Muxer$1;)V
    .registers 10

    .line 109
    invoke-direct/range {p0 .. p8}, Landroidx/media3/muxer/Mp4Muxer;-><init>(Ljava/io/FileOutputStream;ILandroidx/media3/muxer/AnnexBToAvccConverter;ZZZILandroidx/media3/muxer/Mp4Muxer$EditableVideoParameters;)V

    return-void
.end method

.method private appendEditableVideoTracksDataToTheOutputFile()V
    .registers 5
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    .line 590
    iget-object v0, p0, Landroidx/media3/muxer/Mp4Muxer;->editableVideoMp4Writer:Landroidx/media3/muxer/Mp4Writer;

    if-nez v0, :cond_5

    return-void

    .line 594
    :cond_5
    iget-object v0, p0, Landroidx/media3/muxer/Mp4Muxer;->outputChannel:Ljava/nio/channels/FileChannel;

    invoke-virtual {v0}, Ljava/nio/channels/FileChannel;->size()J

    move-result-wide v1

    invoke-virtual {v0, v1, v2}, Ljava/nio/channels/FileChannel;->position(J)Ljava/nio/channels/FileChannel;

    .line 595
    new-instance v0, Ljava/io/FileInputStream;

    iget-object v1, p0, Landroidx/media3/muxer/Mp4Muxer;->cacheFilePath:Ljava/lang/String;

    invoke-static {v1}, Landroidx/media3/common/util/Assertions;->checkNotNull(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Ljava/lang/String;

    invoke-direct {v0, v1}, Ljava/io/FileInputStream;-><init>(Ljava/lang/String;)V

    .line 596
    iget-object v1, p0, Landroidx/media3/muxer/Mp4Muxer;->outputChannel:Ljava/nio/channels/FileChannel;

    invoke-virtual {v0}, Ljava/io/FileInputStream;->getChannel()Ljava/nio/channels/FileChannel;

    move-result-object v2

    invoke-virtual {v2}, Ljava/nio/channels/FileChannel;->size()J

    move-result-wide v2

    invoke-static {v2, v3}, Landroidx/media3/muxer/Boxes;->getEdvdBoxHeader(J)Ljava/nio/ByteBuffer;

    move-result-object v2

    invoke-virtual {v1, v2}, Ljava/nio/channels/FileChannel;->write(Ljava/nio/ByteBuffer;)I

    .line 597
    iget-object v1, p0, Landroidx/media3/muxer/Mp4Muxer;->outputStream:Ljava/io/FileOutputStream;

    invoke-static {v0, v1}, Lcom/google/common/io/ByteStreams;->copy(Ljava/io/InputStream;Ljava/io/OutputStream;)J

    .line 598
    invoke-virtual {v0}, Ljava/io/FileInputStream;->close()V

    return-void
.end method

.method private ensureSetupForEditableVideoTracks()V
    .registers 10
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/FileNotFoundException;
        }
    .end annotation

    .annotation runtime Lorg/checkerframework/checker/nullness/qual/EnsuresNonNull;
        value = {
            "editableVideoMp4Writer"
        }
    .end annotation

    .line 538
    iget-object v0, p0, Landroidx/media3/muxer/Mp4Muxer;->editableVideoMp4Writer:Landroidx/media3/muxer/Mp4Writer;

    if-nez v0, :cond_4a

    .line 539
    iget-object v0, p0, Landroidx/media3/muxer/Mp4Muxer;->editableVideoParameters:Landroidx/media3/muxer/Mp4Muxer$EditableVideoParameters;

    .line 540
    invoke-static {v0}, Landroidx/media3/common/util/Assertions;->checkNotNull(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Landroidx/media3/muxer/Mp4Muxer$EditableVideoParameters;

    iget-object v0, v0, Landroidx/media3/muxer/Mp4Muxer$EditableVideoParameters;->cacheFileProvider:Landroidx/media3/muxer/Mp4Muxer$EditableVideoParameters$CacheFileProvider;

    invoke-static {v0}, Landroidx/media3/common/util/Assertions;->checkNotNull(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Landroidx/media3/muxer/Mp4Muxer$EditableVideoParameters$CacheFileProvider;

    invoke-interface {v0}, Landroidx/media3/muxer/Mp4Muxer$EditableVideoParameters$CacheFileProvider;->getCacheFilePath()Ljava/lang/String;

    move-result-object v0

    iput-object v0, p0, Landroidx/media3/muxer/Mp4Muxer;->cacheFilePath:Ljava/lang/String;

    .line 541
    new-instance v0, Ljava/io/FileOutputStream;

    iget-object v1, p0, Landroidx/media3/muxer/Mp4Muxer;->cacheFilePath:Ljava/lang/String;

    invoke-direct {v0, v1}, Ljava/io/FileOutputStream;-><init>(Ljava/lang/String;)V

    iput-object v0, p0, Landroidx/media3/muxer/Mp4Muxer;->cacheFileOutputStream:Ljava/io/FileOutputStream;

    .line 542
    new-instance v0, Landroidx/media3/muxer/MetadataCollector;

    invoke-direct {v0}, Landroidx/media3/muxer/MetadataCollector;-><init>()V

    iput-object v0, p0, Landroidx/media3/muxer/Mp4Muxer;->editableVideoMetadataCollector:Landroidx/media3/muxer/MetadataCollector;

    .line 543
    new-instance v1, Landroidx/media3/muxer/Mp4Writer;

    iget-object v0, p0, Landroidx/media3/muxer/Mp4Muxer;->cacheFileOutputStream:Ljava/io/FileOutputStream;

    .line 545
    invoke-virtual {v0}, Ljava/io/FileOutputStream;->getChannel()Ljava/nio/channels/FileChannel;

    move-result-object v2

    iget-object v0, p0, Landroidx/media3/muxer/Mp4Muxer;->editableVideoMetadataCollector:Landroidx/media3/muxer/MetadataCollector;

    .line 546
    invoke-static {v0}, Landroidx/media3/common/util/Assertions;->checkNotNull(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v0

    move-object v3, v0

    check-cast v3, Landroidx/media3/muxer/MetadataCollector;

    iget-object v4, p0, Landroidx/media3/muxer/Mp4Muxer;->annexBToAvccConverter:Landroidx/media3/muxer/AnnexBToAvccConverter;

    iget v5, p0, Landroidx/media3/muxer/Mp4Muxer;->lastSampleDurationBehavior:I

    iget-boolean v6, p0, Landroidx/media3/muxer/Mp4Muxer;->sampleCopyEnabled:Z

    iget-boolean v7, p0, Landroidx/media3/muxer/Mp4Muxer;->sampleBatchingEnabled:Z

    iget-boolean v8, p0, Landroidx/media3/muxer/Mp4Muxer;->attemptStreamableOutputEnabled:Z

    invoke-direct/range {v1 .. v8}, Landroidx/media3/muxer/Mp4Writer;-><init>(Ljava/nio/channels/FileChannel;Landroidx/media3/muxer/MetadataCollector;Landroidx/media3/muxer/AnnexBToAvccConverter;IZZZ)V

    iput-object v1, p0, Landroidx/media3/muxer/Mp4Muxer;->editableVideoMp4Writer:Landroidx/media3/muxer/Mp4Writer;

    :cond_4a
    return-void
.end method

.method private finishWritingEditableVideoTracks()V
    .registers 5
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    .line 556
    iget-object v0, p0, Landroidx/media3/muxer/Mp4Muxer;->editableVideoMp4Writer:Landroidx/media3/muxer/Mp4Writer;

    if-nez v0, :cond_5

    return-void

    .line 560
    :cond_5
    iget-object v0, p0, Landroidx/media3/muxer/Mp4Muxer;->editableVideoMetadataCollector:Landroidx/media3/muxer/MetadataCollector;

    .line 561
    invoke-static {v0}, Landroidx/media3/common/util/Assertions;->checkNotNull(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Landroidx/media3/muxer/MetadataCollector;

    iget-object v1, p0, Landroidx/media3/muxer/Mp4Muxer;->metadataCollector:Landroidx/media3/muxer/MetadataCollector;

    iget-object v1, v1, Landroidx/media3/muxer/MetadataCollector;->timestampData:Landroidx/media3/container/Mp4TimestampData;

    const/4 v2, 0x0

    iget-object v3, p0, Landroidx/media3/muxer/Mp4Muxer;->editableVideoTracks:Ljava/util/List;

    .line 560
    invoke-static {v0, v1, v2, v3}, Landroidx/media3/muxer/MuxerUtil;->populateEditableVideoTracksMetadata(Landroidx/media3/muxer/MetadataCollector;Landroidx/media3/container/Mp4TimestampData;ZLjava/util/List;)V

    .line 565
    iget-object v0, p0, Landroidx/media3/muxer/Mp4Muxer;->editableVideoMp4Writer:Landroidx/media3/muxer/Mp4Writer;

    invoke-static {v0}, Landroidx/media3/common/util/Assertions;->checkNotNull(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Landroidx/media3/muxer/Mp4Writer;

    invoke-virtual {v0}, Landroidx/media3/muxer/Mp4Writer;->finishWritingSamplesAndFinalizeMoovBox()V

    return-void
.end method

.method private finishWritingPrimaryVideoTracks()V
    .registers 6
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    const-wide/16 v0, 0x0

    .line 570
    invoke-static {v0, v1}, Landroidx/media3/muxer/MuxerUtil;->getEditableTracksOffsetMetadata(J)Landroidx/media3/container/MdtaMetadataEntry;

    move-result-object v0

    .line 571
    iget-object v1, p0, Landroidx/media3/muxer/Mp4Muxer;->editableVideoMp4Writer:Landroidx/media3/muxer/Mp4Writer;

    if-eqz v1, :cond_2b

    .line 572
    iget-object v1, p0, Landroidx/media3/muxer/Mp4Muxer;->cacheFileOutputStream:Ljava/io/FileOutputStream;

    invoke-static {v1}, Landroidx/media3/common/util/Assertions;->checkNotNull(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Ljava/io/FileOutputStream;

    invoke-virtual {v1}, Ljava/io/FileOutputStream;->getChannel()Ljava/nio/channels/FileChannel;

    move-result-object v1

    invoke-virtual {v1}, Ljava/nio/channels/FileChannel;->size()J

    move-result-wide v1

    const-wide/16 v3, 0x10

    add-long/2addr v1, v3

    .line 574
    iget-object v3, p0, Landroidx/media3/muxer/Mp4Muxer;->metadataCollector:Landroidx/media3/muxer/MetadataCollector;

    invoke-static {v1, v2}, Landroidx/media3/muxer/MuxerUtil;->getEditableTracksLengthMetadata(J)Landroidx/media3/container/MdtaMetadataEntry;

    move-result-object v1

    invoke-virtual {v3, v1}, Landroidx/media3/muxer/MetadataCollector;->addMetadata(Landroidx/media3/common/Metadata$Entry;)V

    .line 575
    iget-object v1, p0, Landroidx/media3/muxer/Mp4Muxer;->metadataCollector:Landroidx/media3/muxer/MetadataCollector;

    invoke-virtual {v1, v0}, Landroidx/media3/muxer/MetadataCollector;->addMetadata(Landroidx/media3/common/Metadata$Entry;)V

    .line 577
    :cond_2b
    iget-object v1, p0, Landroidx/media3/muxer/Mp4Muxer;->mp4Writer:Landroidx/media3/muxer/Mp4Writer;

    invoke-virtual {v1}, Landroidx/media3/muxer/Mp4Writer;->finishWritingSamplesAndFinalizeMoovBox()V

    .line 578
    iget-object v1, p0, Landroidx/media3/muxer/Mp4Muxer;->editableVideoMp4Writer:Landroidx/media3/muxer/Mp4Writer;

    if-eqz v1, :cond_5f

    .line 579
    iget-object v1, p0, Landroidx/media3/muxer/Mp4Muxer;->outputChannel:Ljava/nio/channels/FileChannel;

    invoke-virtual {v1}, Ljava/nio/channels/FileChannel;->size()J

    move-result-wide v1

    .line 580
    iget-object v3, p0, Landroidx/media3/muxer/Mp4Muxer;->metadataCollector:Landroidx/media3/muxer/MetadataCollector;

    invoke-virtual {v3, v0}, Landroidx/media3/muxer/MetadataCollector;->removeMdtaMetadataEntry(Landroidx/media3/container/MdtaMetadataEntry;)V

    .line 581
    iget-object v0, p0, Landroidx/media3/muxer/Mp4Muxer;->metadataCollector:Landroidx/media3/muxer/MetadataCollector;

    invoke-static {v1, v2}, Landroidx/media3/muxer/MuxerUtil;->getEditableTracksOffsetMetadata(J)Landroidx/media3/container/MdtaMetadataEntry;

    move-result-object v3

    invoke-virtual {v0, v3}, Landroidx/media3/muxer/MetadataCollector;->addMetadata(Landroidx/media3/common/Metadata$Entry;)V

    .line 582
    iget-object v0, p0, Landroidx/media3/muxer/Mp4Muxer;->mp4Writer:Landroidx/media3/muxer/Mp4Writer;

    invoke-virtual {v0}, Landroidx/media3/muxer/Mp4Writer;->finalizeMoovBox()V

    .line 583
    iget-object v0, p0, Landroidx/media3/muxer/Mp4Muxer;->outputChannel:Ljava/nio/channels/FileChannel;

    .line 584
    invoke-virtual {v0}, Ljava/nio/channels/FileChannel;->size()J

    move-result-wide v3

    cmp-long v0, v3, v1

    if-nez v0, :cond_59

    const/4 v0, 0x1

    goto :goto_5a

    :cond_59
    const/4 v0, 0x0

    :goto_5a
    const-string v1, "The editable tracks offset should remain the same"

    .line 583
    invoke-static {v0, v1}, Landroidx/media3/common/util/Assertions;->checkState(ZLjava/lang/Object;)V

    :cond_5f
    return-void
.end method


# virtual methods
.method public addMetadataEntry(Landroidx/media3/common/Metadata$Entry;)V
    .registers 4

    .line 497
    invoke-static {p1}, Landroidx/media3/muxer/MuxerUtil;->isMetadataSupported(Landroidx/media3/common/Metadata$Entry;)Z

    move-result v0

    const-string v1, "Unsupported metadata"

    invoke-static {v0, v1}, Landroidx/media3/common/util/Assertions;->checkArgument(ZLjava/lang/Object;)V

    .line 498
    iget-object v0, p0, Landroidx/media3/muxer/Mp4Muxer;->metadataCollector:Landroidx/media3/muxer/MetadataCollector;

    invoke-virtual {v0, p1}, Landroidx/media3/muxer/MetadataCollector;->addMetadata(Landroidx/media3/common/Metadata$Entry;)V

    return-void
.end method

.method public addTrack(ILandroidx/media3/common/Format;)Landroidx/media3/muxer/Muxer$TrackToken;
    .registers 5
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Landroidx/media3/muxer/Muxer$MuxerException;
        }
    .end annotation

    .line 420
    iget v0, p0, Landroidx/media3/muxer/Mp4Muxer;->outputFileFormat:I

    const/4 v1, 0x1

    if-ne v0, v1, :cond_36

    invoke-static {p2}, Landroidx/media3/muxer/MuxerUtil;->isEditableVideoTrack(Landroidx/media3/common/Format;)Z

    move-result v0

    if-eqz v0, :cond_36

    .line 421
    iget-object v0, p0, Landroidx/media3/muxer/Mp4Muxer;->editableVideoParameters:Landroidx/media3/muxer/Mp4Muxer$EditableVideoParameters;

    invoke-static {v0}, Landroidx/media3/common/util/Assertions;->checkNotNull(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Landroidx/media3/muxer/Mp4Muxer$EditableVideoParameters;

    iget-boolean v0, v0, Landroidx/media3/muxer/Mp4Muxer$EditableVideoParameters;->shouldInterleaveSamples:Z

    if-eqz v0, :cond_1e

    .line 423
    iget-object v0, p0, Landroidx/media3/muxer/Mp4Muxer;->mp4Writer:Landroidx/media3/muxer/Mp4Writer;

    invoke-virtual {v0, p1, p2}, Landroidx/media3/muxer/Mp4Writer;->addEditableVideoTrack(ILandroidx/media3/common/Format;)Landroidx/media3/muxer/Track;

    move-result-object p1

    return-object p1

    .line 426
    :cond_1e
    :try_start_1e
    invoke-direct {p0}, Landroidx/media3/muxer/Mp4Muxer;->ensureSetupForEditableVideoTracks()V
    :try_end_21
    .catch Ljava/io/FileNotFoundException; {:try_start_1e .. :try_end_21} :catch_2d

    .line 430
    iget-object v0, p0, Landroidx/media3/muxer/Mp4Muxer;->editableVideoMp4Writer:Landroidx/media3/muxer/Mp4Writer;

    invoke-virtual {v0, p1, p2}, Landroidx/media3/muxer/Mp4Writer;->addTrack(ILandroidx/media3/common/Format;)Landroidx/media3/muxer/Track;

    move-result-object p1

    .line 431
    iget-object p2, p0, Landroidx/media3/muxer/Mp4Muxer;->editableVideoTracks:Ljava/util/List;

    invoke-interface {p2, p1}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    return-object p1

    :catch_2d
    move-exception p1

    .line 428
    new-instance p2, Landroidx/media3/muxer/Muxer$MuxerException;

    const-string v0, "Cache file not found"

    invoke-direct {p2, v0, p1}, Landroidx/media3/muxer/Muxer$MuxerException;-><init>(Ljava/lang/String;Ljava/lang/Throwable;)V

    throw p2

    .line 434
    :cond_36
    iget-object v0, p0, Landroidx/media3/muxer/Mp4Muxer;->mp4Writer:Landroidx/media3/muxer/Mp4Writer;

    invoke-virtual {v0, p1, p2}, Landroidx/media3/muxer/Mp4Writer;->addTrack(ILandroidx/media3/common/Format;)Landroidx/media3/muxer/Track;

    move-result-object p1

    return-object p1
.end method

.method public addTrack(Landroidx/media3/common/Format;)Landroidx/media3/muxer/Muxer$TrackToken;
    .registers 3
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Landroidx/media3/muxer/Muxer$MuxerException;
        }
    .end annotation

    const/4 v0, 0x1

    .line 401
    invoke-virtual {p0, v0, p1}, Landroidx/media3/muxer/Mp4Muxer;->addTrack(ILandroidx/media3/common/Format;)Landroidx/media3/muxer/Muxer$TrackToken;

    move-result-object p1

    return-object p1
.end method

.method public close()V
    .registers 5
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Landroidx/media3/muxer/Muxer$MuxerException;
        }
    .end annotation

    .line 503
    const-string v0, "Mp4Muxer"

    .line 505
    :try_start_2
    invoke-direct {p0}, Landroidx/media3/muxer/Mp4Muxer;->finishWritingEditableVideoTracks()V

    .line 506
    invoke-direct {p0}, Landroidx/media3/muxer/Mp4Muxer;->finishWritingPrimaryVideoTracks()V

    .line 507
    invoke-direct {p0}, Landroidx/media3/muxer/Mp4Muxer;->appendEditableVideoTracksDataToTheOutputFile()V
    :try_end_b
    .catch Ljava/io/IOException; {:try_start_2 .. :try_end_b} :catch_d

    const/4 v1, 0x0

    goto :goto_16

    :catch_d
    move-exception v1

    .line 509
    new-instance v2, Landroidx/media3/muxer/Muxer$MuxerException;

    const-string v3, "Failed to finish writing data"

    invoke-direct {v2, v3, v1}, Landroidx/media3/muxer/Muxer$MuxerException;-><init>(Ljava/lang/String;Ljava/lang/Throwable;)V

    move-object v1, v2

    .line 512
    :goto_16
    :try_start_16
    iget-object v2, p0, Landroidx/media3/muxer/Mp4Muxer;->outputStream:Ljava/io/FileOutputStream;

    invoke-virtual {v2}, Ljava/io/FileOutputStream;->close()V
    :try_end_1b
    .catch Ljava/io/IOException; {:try_start_16 .. :try_end_1b} :catch_1c

    goto :goto_2a

    :catch_1c
    move-exception v2

    .line 514
    const-string v3, "Failed to close output stream"

    if-nez v1, :cond_27

    .line 515
    new-instance v1, Landroidx/media3/muxer/Muxer$MuxerException;

    invoke-direct {v1, v3, v2}, Landroidx/media3/muxer/Muxer$MuxerException;-><init>(Ljava/lang/String;Ljava/lang/Throwable;)V

    goto :goto_2a

    .line 517
    :cond_27
    invoke-static {v0, v3, v2}, Landroidx/media3/common/util/Log;->e(Ljava/lang/String;Ljava/lang/String;Ljava/lang/Throwable;)V

    .line 520
    :goto_2a
    iget-object v2, p0, Landroidx/media3/muxer/Mp4Muxer;->cacheFileOutputStream:Ljava/io/FileOutputStream;

    if-eqz v2, :cond_42

    .line 522
    :try_start_2e
    invoke-virtual {v2}, Ljava/io/FileOutputStream;->close()V
    :try_end_31
    .catch Ljava/io/IOException; {:try_start_2e .. :try_end_31} :catch_32

    goto :goto_42

    :catch_32
    move-exception v2

    if-nez v1, :cond_3d

    .line 525
    new-instance v1, Landroidx/media3/muxer/Muxer$MuxerException;

    const-string v0, "Failed to close the cache file output stream"

    invoke-direct {v1, v0, v2}, Landroidx/media3/muxer/Muxer$MuxerException;-><init>(Ljava/lang/String;Ljava/lang/Throwable;)V

    goto :goto_42

    .line 527
    :cond_3d
    const-string v3, "Failed to close cache file output stream"

    invoke-static {v0, v3, v2}, Landroidx/media3/common/util/Log;->e(Ljava/lang/String;Ljava/lang/String;Ljava/lang/Throwable;)V

    :cond_42
    :goto_42
    if-nez v1, :cond_45

    return-void

    .line 532
    :cond_45
    throw v1
.end method

.method public writeSampleData(Landroidx/media3/muxer/Muxer$TrackToken;Ljava/nio/ByteBuffer;Landroid/media/MediaCodec$BufferInfo;)V
    .registers 7
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Landroidx/media3/muxer/Muxer$MuxerException;
        }
    .end annotation

    .line 458
    instance-of v0, p1, Landroidx/media3/muxer/Track;

    invoke-static {v0}, Landroidx/media3/common/util/Assertions;->checkState(Z)V

    .line 459
    move-object v0, p1

    check-cast v0, Landroidx/media3/muxer/Track;

    .line 461
    :try_start_8
    iget-object v1, p0, Landroidx/media3/muxer/Mp4Muxer;->editableVideoTracks:Ljava/util/List;

    invoke-interface {v1, p1}, Ljava/util/List;->contains(Ljava/lang/Object;)Z

    move-result p1

    if-eqz p1, :cond_1c

    .line 462
    iget-object p1, p0, Landroidx/media3/muxer/Mp4Muxer;->editableVideoMp4Writer:Landroidx/media3/muxer/Mp4Writer;

    invoke-static {p1}, Landroidx/media3/common/util/Assertions;->checkNotNull(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object p1

    check-cast p1, Landroidx/media3/muxer/Mp4Writer;

    invoke-virtual {p1, v0, p2, p3}, Landroidx/media3/muxer/Mp4Writer;->writeSampleData(Landroidx/media3/muxer/Track;Ljava/nio/ByteBuffer;Landroid/media/MediaCodec$BufferInfo;)V

    return-void

    .line 464
    :cond_1c
    iget-object p1, p0, Landroidx/media3/muxer/Mp4Muxer;->mp4Writer:Landroidx/media3/muxer/Mp4Writer;

    invoke-virtual {p1, v0, p2, p3}, Landroidx/media3/muxer/Mp4Writer;->writeSampleData(Landroidx/media3/muxer/Track;Ljava/nio/ByteBuffer;Landroid/media/MediaCodec$BufferInfo;)V
    :try_end_21
    .catch Ljava/io/IOException; {:try_start_8 .. :try_end_21} :catch_22

    return-void

    :catch_22
    move-exception p1

    .line 467
    new-instance p2, Landroidx/media3/muxer/Muxer$MuxerException;

    new-instance v0, Ljava/lang/StringBuilder;

    const-string v1, "Failed to write sample for presentationTimeUs="

    invoke-direct {v0, v1}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    iget-wide v1, p3, Landroid/media/MediaCodec$BufferInfo;->presentationTimeUs:J

    invoke-virtual {v0, v1, v2}, Ljava/lang/StringBuilder;->append(J)Ljava/lang/StringBuilder;

    move-result-object v0

    const-string v1, ", size="

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    iget p3, p3, Landroid/media/MediaCodec$BufferInfo;->size:I

    invoke-virtual {v0, p3}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object p3

    invoke-virtual {p3}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p3

    invoke-direct {p2, p3, p1}, Landroidx/media3/muxer/Muxer$MuxerException;-><init>(Ljava/lang/String;Ljava/lang/Throwable;)V

    throw p2
.end method
