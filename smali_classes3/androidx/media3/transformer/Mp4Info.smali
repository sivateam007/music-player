.class final Landroidx/media3/transformer/Mp4Info;
.super Ljava/lang/Object;
.source "Mp4Info.java"


# annotations
.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Landroidx/media3/transformer/Mp4Info$ExtractorOutputImpl;
    }
.end annotation


# instance fields
.field public final audioFormat:Landroidx/media3/common/Format;

.field public final durationUs:J

.field public final firstSyncSampleTimestampUsAfterTimeUs:J

.field public final isFirstVideoSampleAfterTimeUsSyncSample:Z

.field public final lastSyncSampleTimestampUs:J

.field public final videoFormat:Landroidx/media3/common/Format;


# direct methods
.method private constructor <init>(JJJZLandroidx/media3/common/Format;Landroidx/media3/common/Format;)V
    .registers 10

    .line 84
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 85
    iput-wide p1, p0, Landroidx/media3/transformer/Mp4Info;->durationUs:J

    .line 86
    iput-wide p3, p0, Landroidx/media3/transformer/Mp4Info;->lastSyncSampleTimestampUs:J

    .line 87
    iput-wide p5, p0, Landroidx/media3/transformer/Mp4Info;->firstSyncSampleTimestampUsAfterTimeUs:J

    .line 88
    iput-boolean p7, p0, Landroidx/media3/transformer/Mp4Info;->isFirstVideoSampleAfterTimeUsSyncSample:Z

    .line 89
    iput-object p8, p0, Landroidx/media3/transformer/Mp4Info;->videoFormat:Landroidx/media3/common/Format;

    .line 90
    iput-object p9, p0, Landroidx/media3/transformer/Mp4Info;->audioFormat:Landroidx/media3/common/Format;

    return-void
.end method

.method public static create(Landroid/content/Context;Ljava/lang/String;)Landroidx/media3/transformer/Mp4Info;
    .registers 4
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    const-wide v0, -0x7fffffffffffffffL    # -4.9E-324

    .line 101
    invoke-static {p0, p1, v0, v1}, Landroidx/media3/transformer/Mp4Info;->create(Landroid/content/Context;Ljava/lang/String;J)Landroidx/media3/transformer/Mp4Info;

    move-result-object p0

    return-object p0
.end method

.method public static create(Landroid/content/Context;Ljava/lang/String;J)Landroidx/media3/transformer/Mp4Info;
    .registers 25
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    move-object/from16 v0, p1

    move-wide/from16 v1, p2

    .line 114
    const-string v3, "The MP4 file is invalid"

    new-instance v4, Landroidx/media3/extractor/mp4/Mp4Extractor;

    sget-object v5, Landroidx/media3/extractor/text/SubtitleParser$Factory;->UNSUPPORTED:Landroidx/media3/extractor/text/SubtitleParser$Factory;

    const/16 v6, 0x10

    invoke-direct {v4, v5, v6}, Landroidx/media3/extractor/mp4/Mp4Extractor;-><init>(Landroidx/media3/extractor/text/SubtitleParser$Factory;I)V

    .line 117
    new-instance v5, Landroidx/media3/transformer/Mp4Info$ExtractorOutputImpl;

    invoke-direct {v5}, Landroidx/media3/transformer/Mp4Info$ExtractorOutputImpl;-><init>()V

    .line 118
    new-instance v7, Landroidx/media3/datasource/DefaultDataSource;

    const/4 v12, 0x0

    move-object/from16 v6, p0

    invoke-direct {v7, v6, v12}, Landroidx/media3/datasource/DefaultDataSource;-><init>(Landroid/content/Context;Z)V

    .line 120
    new-instance v6, Landroidx/media3/datasource/DataSpec$Builder;

    invoke-direct {v6}, Landroidx/media3/datasource/DataSpec$Builder;-><init>()V

    invoke-virtual {v6, v0}, Landroidx/media3/datasource/DataSpec$Builder;->setUri(Ljava/lang/String;)Landroidx/media3/datasource/DataSpec$Builder;

    move-result-object v6

    invoke-virtual {v6}, Landroidx/media3/datasource/DataSpec$Builder;->build()Landroidx/media3/datasource/DataSpec;

    move-result-object v6

    .line 122
    :try_start_29
    invoke-virtual {v7, v6}, Landroidx/media3/datasource/DefaultDataSource;->open(Landroidx/media3/datasource/DataSpec;)J

    move-result-wide v10

    const-wide/16 v8, 0x0

    cmp-long v6, v10, v8

    const/4 v13, 0x1

    if-eqz v6, :cond_36

    move v6, v13

    goto :goto_37

    :cond_36
    move v6, v12

    .line 123
    :goto_37
    invoke-static {v6}, Landroidx/media3/common/util/Assertions;->checkState(Z)V

    .line 124
    new-instance v6, Landroidx/media3/extractor/DefaultExtractorInput;

    const-wide/16 v8, 0x0

    invoke-direct/range {v6 .. v11}, Landroidx/media3/extractor/DefaultExtractorInput;-><init>(Landroidx/media3/common/DataReader;JJ)V

    .line 126
    invoke-virtual {v4, v6}, Landroidx/media3/extractor/mp4/Mp4Extractor;->sniff(Landroidx/media3/extractor/ExtractorInput;)Z

    move-result v8

    invoke-static {v8, v3}, Landroidx/media3/common/util/Assertions;->checkState(ZLjava/lang/Object;)V

    .line 128
    invoke-virtual {v4, v5}, Landroidx/media3/extractor/mp4/Mp4Extractor;->init(Landroidx/media3/extractor/ExtractorOutput;)V

    .line 129
    new-instance v14, Landroidx/media3/extractor/PositionHolder;

    invoke-direct {v14}, Landroidx/media3/extractor/PositionHolder;-><init>()V

    .line 130
    :cond_50
    :goto_50
    iget-boolean v8, v5, Landroidx/media3/transformer/Mp4Info$ExtractorOutputImpl;->seekMapInitialized:Z

    const/4 v9, -0x1

    if-nez v8, :cond_94

    .line 131
    invoke-virtual {v4, v6, v14}, Landroidx/media3/extractor/mp4/Mp4Extractor;->read(Landroidx/media3/extractor/ExtractorInput;Landroidx/media3/extractor/PositionHolder;)I

    move-result v8

    if-ne v8, v13, :cond_87

    .line 133
    invoke-virtual {v7}, Landroidx/media3/datasource/DefaultDataSource;->close()V

    .line 134
    new-instance v6, Landroidx/media3/datasource/DataSpec$Builder;

    invoke-direct {v6}, Landroidx/media3/datasource/DataSpec$Builder;-><init>()V

    .line 137
    invoke-virtual {v6, v0}, Landroidx/media3/datasource/DataSpec$Builder;->setUri(Ljava/lang/String;)Landroidx/media3/datasource/DataSpec$Builder;

    move-result-object v6

    iget-wide v8, v14, Landroidx/media3/extractor/PositionHolder;->position:J

    .line 138
    invoke-virtual {v6, v8, v9}, Landroidx/media3/datasource/DataSpec$Builder;->setPosition(J)Landroidx/media3/datasource/DataSpec$Builder;

    move-result-object v6

    .line 139
    invoke-virtual {v6}, Landroidx/media3/datasource/DataSpec$Builder;->build()Landroidx/media3/datasource/DataSpec;

    move-result-object v6

    .line 135
    invoke-virtual {v7, v6}, Landroidx/media3/datasource/DefaultDataSource;->open(Landroidx/media3/datasource/DataSpec;)J

    move-result-wide v8

    const-wide/16 v10, -0x1

    cmp-long v6, v8, v10

    if-eqz v6, :cond_7e

    .line 141
    iget-wide v10, v14, Landroidx/media3/extractor/PositionHolder;->position:J

    add-long/2addr v8, v10

    :cond_7e
    move-wide v10, v8

    .line 143
    new-instance v6, Landroidx/media3/extractor/DefaultExtractorInput;

    iget-wide v8, v14, Landroidx/media3/extractor/PositionHolder;->position:J

    invoke-direct/range {v6 .. v11}, Landroidx/media3/extractor/DefaultExtractorInput;-><init>(Landroidx/media3/common/DataReader;JJ)V

    goto :goto_50

    :cond_87
    if-ne v8, v9, :cond_50

    .line 144
    iget-boolean v8, v5, Landroidx/media3/transformer/Mp4Info$ExtractorOutputImpl;->seekMapInitialized:Z

    if-eqz v8, :cond_8e

    goto :goto_50

    .line 145
    :cond_8e
    new-instance v0, Ljava/lang/IllegalStateException;

    invoke-direct {v0, v3}, Ljava/lang/IllegalStateException;-><init>(Ljava/lang/String;)V

    throw v0

    .line 149
    :cond_94
    invoke-virtual {v4}, Landroidx/media3/extractor/mp4/Mp4Extractor;->getDurationUs()J

    move-result-wide v10

    .line 154
    iget v0, v5, Landroidx/media3/transformer/Mp4Info$ExtractorOutputImpl;->videoTrackId:I

    const/4 v3, 0x0

    const-wide v14, -0x7fffffffffffffffL    # -4.9E-324

    if-eq v0, v9, :cond_126

    .line 155
    iget-object v0, v5, Landroidx/media3/transformer/Mp4Info$ExtractorOutputImpl;->trackTypeToTrackOutput:Ljava/util/Map;

    const/4 v6, 0x2

    .line 156
    invoke-static {v6}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v6

    invoke-interface {v0, v6}, Ljava/util/Map;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Landroidx/media3/transformer/Mp4Info$ExtractorOutputImpl$TrackOutputImpl;

    invoke-static {v0}, Landroidx/media3/common/util/Assertions;->checkNotNull(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Landroidx/media3/transformer/Mp4Info$ExtractorOutputImpl$TrackOutputImpl;

    .line 157
    iget-object v0, v0, Landroidx/media3/transformer/Mp4Info$ExtractorOutputImpl$TrackOutputImpl;->format:Landroidx/media3/common/Format;

    invoke-static {v0}, Landroidx/media3/common/util/Assertions;->checkNotNull(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Landroidx/media3/common/Format;

    cmp-long v6, v10, v14

    if-eqz v6, :cond_c3

    move v6, v13

    goto :goto_c4

    :cond_c3
    move v6, v12

    .line 159
    :goto_c4
    invoke-static {v6}, Landroidx/media3/common/util/Assertions;->checkState(Z)V

    .line 160
    iget v6, v5, Landroidx/media3/transformer/Mp4Info$ExtractorOutputImpl;->videoTrackId:I

    .line 161
    invoke-virtual {v4, v10, v11, v6}, Landroidx/media3/extractor/mp4/Mp4Extractor;->getSeekPoints(JI)Landroidx/media3/extractor/SeekMap$SeekPoints;

    move-result-object v6

    .line 162
    iget-object v6, v6, Landroidx/media3/extractor/SeekMap$SeekPoints;->first:Landroidx/media3/extractor/SeekPoint;

    move-wide/from16 p0, v14

    iget-wide v14, v6, Landroidx/media3/extractor/SeekPoint;->timeUs:J

    cmp-long v6, v1, p0

    if-eqz v6, :cond_11b

    .line 165
    iget v6, v5, Landroidx/media3/transformer/Mp4Info$ExtractorOutputImpl;->videoTrackId:I

    .line 166
    invoke-virtual {v4, v1, v2, v6}, Landroidx/media3/extractor/mp4/Mp4Extractor;->getSeekPoints(JI)Landroidx/media3/extractor/SeekMap$SeekPoints;

    move-result-object v6

    .line 167
    iget-object v8, v6, Landroidx/media3/extractor/SeekMap$SeekPoints;->first:Landroidx/media3/extractor/SeekPoint;

    move-wide/from16 v17, v10

    iget-wide v9, v8, Landroidx/media3/extractor/SeekPoint;->timeUs:J

    cmp-long v8, v1, v9

    if-nez v8, :cond_ec

    .line 168
    iget-object v6, v6, Landroidx/media3/extractor/SeekMap$SeekPoints;->first:Landroidx/media3/extractor/SeekPoint;

    iget-wide v8, v6, Landroidx/media3/extractor/SeekPoint;->timeUs:J

    goto :goto_fb

    .line 169
    :cond_ec
    iget-object v8, v6, Landroidx/media3/extractor/SeekMap$SeekPoints;->second:Landroidx/media3/extractor/SeekPoint;

    iget-wide v8, v8, Landroidx/media3/extractor/SeekPoint;->timeUs:J

    cmp-long v8, v1, v8

    if-gtz v8, :cond_f9

    .line 170
    iget-object v6, v6, Landroidx/media3/extractor/SeekMap$SeekPoints;->second:Landroidx/media3/extractor/SeekPoint;

    iget-wide v8, v6, Landroidx/media3/extractor/SeekPoint;->timeUs:J

    goto :goto_fb

    :cond_f9
    const-wide/high16 v8, -0x8000000000000000L

    .line 175
    :goto_fb
    iget v6, v5, Landroidx/media3/transformer/Mp4Info$ExtractorOutputImpl;->videoTrackId:I

    .line 176
    invoke-virtual {v4, v6}, Landroidx/media3/extractor/mp4/Mp4Extractor;->getSampleTimestampsUs(I)[J

    move-result-object v6

    .line 179
    invoke-static {v6, v1, v2, v13, v12}, Landroidx/media3/common/util/Util;->binarySearchCeil([JJZZ)I

    move-result v1

    .line 181
    array-length v2, v6

    if-ge v1, v2, :cond_113

    .line 183
    aget-wide v1, v6, v1

    cmp-long v1, v1, v8

    if-nez v1, :cond_113

    move v1, v13

    move-wide v11, v14

    move-wide v13, v8

    move v15, v1

    goto :goto_130

    :cond_113
    move-wide/from16 v19, v14

    move v15, v12

    move-wide/from16 v11, v19

    move v1, v13

    move-wide v13, v8

    goto :goto_130

    :cond_11b
    move-wide/from16 v17, v10

    move-wide/from16 v19, v14

    move v15, v12

    move-wide/from16 v11, v19

    move v1, v13

    move-wide/from16 v13, p0

    goto :goto_130

    :cond_126
    move-wide/from16 v17, v10

    move-wide/from16 p0, v14

    move-object v0, v3

    move v15, v12

    move v1, v13

    move-wide/from16 v11, p0

    move-wide v13, v11

    .line 193
    :goto_130
    iget v2, v5, Landroidx/media3/transformer/Mp4Info$ExtractorOutputImpl;->audioTrackId:I

    const/4 v6, -0x1

    if-eq v2, v6, :cond_150

    .line 194
    iget-object v2, v5, Landroidx/media3/transformer/Mp4Info$ExtractorOutputImpl;->trackTypeToTrackOutput:Ljava/util/Map;

    .line 195
    invoke-static {v1}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v1

    invoke-interface {v2, v1}, Ljava/util/Map;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Landroidx/media3/transformer/Mp4Info$ExtractorOutputImpl$TrackOutputImpl;

    invoke-static {v1}, Landroidx/media3/common/util/Assertions;->checkNotNull(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Landroidx/media3/transformer/Mp4Info$ExtractorOutputImpl$TrackOutputImpl;

    .line 196
    iget-object v1, v1, Landroidx/media3/transformer/Mp4Info$ExtractorOutputImpl$TrackOutputImpl;->format:Landroidx/media3/common/Format;

    invoke-static {v1}, Landroidx/media3/common/util/Assertions;->checkNotNull(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v1

    move-object v3, v1

    check-cast v3, Landroidx/media3/common/Format;

    .line 199
    :cond_150
    new-instance v8, Landroidx/media3/transformer/Mp4Info;

    move-object/from16 v16, v0

    move-wide/from16 v9, v17

    move-object/from16 v17, v3

    invoke-direct/range {v8 .. v17}, Landroidx/media3/transformer/Mp4Info;-><init>(JJJZLandroidx/media3/common/Format;Landroidx/media3/common/Format;)V
    :try_end_15b
    .catchall {:try_start_29 .. :try_end_15b} :catchall_162

    .line 207
    invoke-static {v7}, Landroidx/media3/datasource/DataSourceUtil;->closeQuietly(Landroidx/media3/datasource/DataSource;)V

    .line 208
    invoke-virtual {v4}, Landroidx/media3/extractor/mp4/Mp4Extractor;->release()V

    return-object v8

    :catchall_162
    move-exception v0

    .line 207
    invoke-static {v7}, Landroidx/media3/datasource/DataSourceUtil;->closeQuietly(Landroidx/media3/datasource/DataSource;)V

    .line 208
    invoke-virtual {v4}, Landroidx/media3/extractor/mp4/Mp4Extractor;->release()V

    .line 209
    throw v0
.end method
