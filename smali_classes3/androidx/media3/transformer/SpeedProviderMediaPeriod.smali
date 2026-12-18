.class final Landroidx/media3/transformer/SpeedProviderMediaPeriod;
.super Ljava/lang/Object;
.source "SpeedProviderMediaPeriod.java"

# interfaces
.implements Landroidx/media3/exoplayer/source/MediaPeriod;
.implements Landroidx/media3/exoplayer/source/MediaPeriod$Callback;


# annotations
.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Landroidx/media3/transformer/SpeedProviderMediaPeriod$SpeedProviderMapper;,
        Landroidx/media3/transformer/SpeedProviderMediaPeriod$SpeedProviderMapperSampleStream;
    }
.end annotation


# instance fields
.field private callback:Landroidx/media3/exoplayer/source/MediaPeriod$Callback;

.field public final mediaPeriod:Landroidx/media3/exoplayer/source/MediaPeriod;

.field private final speedProviderMapper:Landroidx/media3/transformer/SpeedProviderMediaPeriod$SpeedProviderMapper;


# direct methods
.method public constructor <init>(Landroidx/media3/exoplayer/source/MediaPeriod;Landroidx/media3/common/audio/SpeedProvider;)V
    .registers 3

    .line 53
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 54
    iput-object p1, p0, Landroidx/media3/transformer/SpeedProviderMediaPeriod;->mediaPeriod:Landroidx/media3/exoplayer/source/MediaPeriod;

    .line 55
    new-instance p1, Landroidx/media3/transformer/SpeedProviderMediaPeriod$SpeedProviderMapper;

    invoke-direct {p1, p2}, Landroidx/media3/transformer/SpeedProviderMediaPeriod$SpeedProviderMapper;-><init>(Landroidx/media3/common/audio/SpeedProvider;)V

    iput-object p1, p0, Landroidx/media3/transformer/SpeedProviderMediaPeriod;->speedProviderMapper:Landroidx/media3/transformer/SpeedProviderMediaPeriod$SpeedProviderMapper;

    return-void
.end method


# virtual methods
.method public continueLoading(Landroidx/media3/exoplayer/LoadingInfo;)Z
    .registers 7

    .line 159
    iget-object v0, p0, Landroidx/media3/transformer/SpeedProviderMediaPeriod;->mediaPeriod:Landroidx/media3/exoplayer/source/MediaPeriod;

    .line 161
    invoke-virtual {p1}, Landroidx/media3/exoplayer/LoadingInfo;->buildUpon()Landroidx/media3/exoplayer/LoadingInfo$Builder;

    move-result-object v1

    iget-object v2, p0, Landroidx/media3/transformer/SpeedProviderMediaPeriod;->speedProviderMapper:Landroidx/media3/transformer/SpeedProviderMediaPeriod$SpeedProviderMapper;

    iget-wide v3, p1, Landroidx/media3/exoplayer/LoadingInfo;->playbackPositionUs:J

    .line 163
    invoke-virtual {v2, v3, v4}, Landroidx/media3/transformer/SpeedProviderMediaPeriod$SpeedProviderMapper;->getOriginalTimeUs(J)J

    move-result-wide v2

    .line 162
    invoke-virtual {v1, v2, v3}, Landroidx/media3/exoplayer/LoadingInfo$Builder;->setPlaybackPositionUs(J)Landroidx/media3/exoplayer/LoadingInfo$Builder;

    move-result-object p1

    .line 164
    invoke-virtual {p1}, Landroidx/media3/exoplayer/LoadingInfo$Builder;->build()Landroidx/media3/exoplayer/LoadingInfo;

    move-result-object p1

    .line 159
    invoke-interface {v0, p1}, Landroidx/media3/exoplayer/source/MediaPeriod;->continueLoading(Landroidx/media3/exoplayer/LoadingInfo;)Z

    move-result p1

    return p1
.end method

.method public discardBuffer(JZ)V
    .registers 6

    .line 117
    iget-object v0, p0, Landroidx/media3/transformer/SpeedProviderMediaPeriod;->mediaPeriod:Landroidx/media3/exoplayer/source/MediaPeriod;

    iget-object v1, p0, Landroidx/media3/transformer/SpeedProviderMediaPeriod;->speedProviderMapper:Landroidx/media3/transformer/SpeedProviderMediaPeriod$SpeedProviderMapper;

    invoke-virtual {v1, p1, p2}, Landroidx/media3/transformer/SpeedProviderMediaPeriod$SpeedProviderMapper;->getOriginalTimeUs(J)J

    move-result-wide p1

    invoke-interface {v0, p1, p2, p3}, Landroidx/media3/exoplayer/source/MediaPeriod;->discardBuffer(JZ)V

    return-void
.end method

.method public getAdjustedSeekPositionUs(JLandroidx/media3/exoplayer/SeekParameters;)J
    .registers 6

    .line 136
    iget-object v0, p0, Landroidx/media3/transformer/SpeedProviderMediaPeriod;->speedProviderMapper:Landroidx/media3/transformer/SpeedProviderMediaPeriod$SpeedProviderMapper;

    iget-object v1, p0, Landroidx/media3/transformer/SpeedProviderMediaPeriod;->mediaPeriod:Landroidx/media3/exoplayer/source/MediaPeriod;

    .line 138
    invoke-virtual {v0, p1, p2}, Landroidx/media3/transformer/SpeedProviderMediaPeriod$SpeedProviderMapper;->getOriginalTimeUs(J)J

    move-result-wide p1

    .line 137
    invoke-interface {v1, p1, p2, p3}, Landroidx/media3/exoplayer/source/MediaPeriod;->getAdjustedSeekPositionUs(JLandroidx/media3/exoplayer/SeekParameters;)J

    move-result-wide p1

    .line 136
    invoke-virtual {v0, p1, p2}, Landroidx/media3/transformer/SpeedProviderMediaPeriod$SpeedProviderMapper;->getAdjustedTimeUs(J)J

    move-result-wide p1

    return-wide p1
.end method

.method public getBufferedPositionUs()J
    .registers 6

    .line 143
    iget-object v0, p0, Landroidx/media3/transformer/SpeedProviderMediaPeriod;->mediaPeriod:Landroidx/media3/exoplayer/source/MediaPeriod;

    invoke-interface {v0}, Landroidx/media3/exoplayer/source/MediaPeriod;->getBufferedPositionUs()J

    move-result-wide v0

    const-wide/high16 v2, -0x8000000000000000L

    cmp-long v4, v0, v2

    if-nez v4, :cond_d

    return-wide v2

    .line 146
    :cond_d
    iget-object v2, p0, Landroidx/media3/transformer/SpeedProviderMediaPeriod;->speedProviderMapper:Landroidx/media3/transformer/SpeedProviderMediaPeriod$SpeedProviderMapper;

    invoke-virtual {v2, v0, v1}, Landroidx/media3/transformer/SpeedProviderMediaPeriod$SpeedProviderMapper;->getAdjustedTimeUs(J)J

    move-result-wide v0

    return-wide v0
.end method

.method public getNextLoadPositionUs()J
    .registers 6

    .line 151
    iget-object v0, p0, Landroidx/media3/transformer/SpeedProviderMediaPeriod;->mediaPeriod:Landroidx/media3/exoplayer/source/MediaPeriod;

    invoke-interface {v0}, Landroidx/media3/exoplayer/source/MediaPeriod;->getNextLoadPositionUs()J

    move-result-wide v0

    const-wide/high16 v2, -0x8000000000000000L

    cmp-long v4, v0, v2

    if-nez v4, :cond_d

    return-wide v2

    .line 154
    :cond_d
    iget-object v2, p0, Landroidx/media3/transformer/SpeedProviderMediaPeriod;->speedProviderMapper:Landroidx/media3/transformer/SpeedProviderMediaPeriod$SpeedProviderMapper;

    invoke-virtual {v2, v0, v1}, Landroidx/media3/transformer/SpeedProviderMediaPeriod$SpeedProviderMapper;->getAdjustedTimeUs(J)J

    move-result-wide v0

    return-wide v0
.end method

.method public getStreamKeys(Ljava/util/List;)Ljava/util/List;
    .registers 3
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/util/List<",
            "Landroidx/media3/exoplayer/trackselection/ExoTrackSelection;",
            ">;)",
            "Ljava/util/List<",
            "Landroidx/media3/common/StreamKey;",
            ">;"
        }
    .end annotation

    .line 81
    iget-object v0, p0, Landroidx/media3/transformer/SpeedProviderMediaPeriod;->mediaPeriod:Landroidx/media3/exoplayer/source/MediaPeriod;

    invoke-interface {v0, p1}, Landroidx/media3/exoplayer/source/MediaPeriod;->getStreamKeys(Ljava/util/List;)Ljava/util/List;

    move-result-object p1

    return-object p1
.end method

.method public getTrackGroups()Landroidx/media3/exoplayer/source/TrackGroupArray;
    .registers 2

    .line 76
    iget-object v0, p0, Landroidx/media3/transformer/SpeedProviderMediaPeriod;->mediaPeriod:Landroidx/media3/exoplayer/source/MediaPeriod;

    invoke-interface {v0}, Landroidx/media3/exoplayer/source/MediaPeriod;->getTrackGroups()Landroidx/media3/exoplayer/source/TrackGroupArray;

    move-result-object v0

    return-object v0
.end method

.method public getWrappedMediaPeriod()Landroidx/media3/exoplayer/source/MediaPeriod;
    .registers 2

    .line 60
    iget-object v0, p0, Landroidx/media3/transformer/SpeedProviderMediaPeriod;->mediaPeriod:Landroidx/media3/exoplayer/source/MediaPeriod;

    return-object v0
.end method

.method public isLoading()Z
    .registers 2

    .line 169
    iget-object v0, p0, Landroidx/media3/transformer/SpeedProviderMediaPeriod;->mediaPeriod:Landroidx/media3/exoplayer/source/MediaPeriod;

    invoke-interface {v0}, Landroidx/media3/exoplayer/source/MediaPeriod;->isLoading()Z

    move-result v0

    return v0
.end method

.method public maybeThrowPrepareError()V
    .registers 2
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    .line 71
    iget-object v0, p0, Landroidx/media3/transformer/SpeedProviderMediaPeriod;->mediaPeriod:Landroidx/media3/exoplayer/source/MediaPeriod;

    invoke-interface {v0}, Landroidx/media3/exoplayer/source/MediaPeriod;->maybeThrowPrepareError()V

    return-void
.end method

.method public onContinueLoadingRequested(Landroidx/media3/exoplayer/source/MediaPeriod;)V
    .registers 2

    .line 184
    iget-object p1, p0, Landroidx/media3/transformer/SpeedProviderMediaPeriod;->callback:Landroidx/media3/exoplayer/source/MediaPeriod$Callback;

    invoke-static {p1}, Landroidx/media3/common/util/Assertions;->checkNotNull(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object p1

    check-cast p1, Landroidx/media3/exoplayer/source/MediaPeriod$Callback;

    invoke-interface {p1, p0}, Landroidx/media3/exoplayer/source/MediaPeriod$Callback;->onContinueLoadingRequested(Landroidx/media3/exoplayer/source/SequenceableLoader;)V

    return-void
.end method

.method public bridge synthetic onContinueLoadingRequested(Landroidx/media3/exoplayer/source/SequenceableLoader;)V
    .registers 2

    .line 41
    check-cast p1, Landroidx/media3/exoplayer/source/MediaPeriod;

    invoke-virtual {p0, p1}, Landroidx/media3/transformer/SpeedProviderMediaPeriod;->onContinueLoadingRequested(Landroidx/media3/exoplayer/source/MediaPeriod;)V

    return-void
.end method

.method public onPrepared(Landroidx/media3/exoplayer/source/MediaPeriod;)V
    .registers 2

    .line 179
    iget-object p1, p0, Landroidx/media3/transformer/SpeedProviderMediaPeriod;->callback:Landroidx/media3/exoplayer/source/MediaPeriod$Callback;

    invoke-static {p1}, Landroidx/media3/common/util/Assertions;->checkNotNull(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object p1

    check-cast p1, Landroidx/media3/exoplayer/source/MediaPeriod$Callback;

    invoke-interface {p1, p0}, Landroidx/media3/exoplayer/source/MediaPeriod$Callback;->onPrepared(Landroidx/media3/exoplayer/source/MediaPeriod;)V

    return-void
.end method

.method public prepare(Landroidx/media3/exoplayer/source/MediaPeriod$Callback;J)V
    .registers 5

    .line 65
    iput-object p1, p0, Landroidx/media3/transformer/SpeedProviderMediaPeriod;->callback:Landroidx/media3/exoplayer/source/MediaPeriod$Callback;

    .line 66
    iget-object p1, p0, Landroidx/media3/transformer/SpeedProviderMediaPeriod;->mediaPeriod:Landroidx/media3/exoplayer/source/MediaPeriod;

    iget-object v0, p0, Landroidx/media3/transformer/SpeedProviderMediaPeriod;->speedProviderMapper:Landroidx/media3/transformer/SpeedProviderMediaPeriod$SpeedProviderMapper;

    invoke-virtual {v0, p2, p3}, Landroidx/media3/transformer/SpeedProviderMediaPeriod$SpeedProviderMapper;->getOriginalTimeUs(J)J

    move-result-wide p2

    invoke-interface {p1, p0, p2, p3}, Landroidx/media3/exoplayer/source/MediaPeriod;->prepare(Landroidx/media3/exoplayer/source/MediaPeriod$Callback;J)V

    return-void
.end method

.method public readDiscontinuity()J
    .registers 6

    .line 122
    iget-object v0, p0, Landroidx/media3/transformer/SpeedProviderMediaPeriod;->mediaPeriod:Landroidx/media3/exoplayer/source/MediaPeriod;

    invoke-interface {v0}, Landroidx/media3/exoplayer/source/MediaPeriod;->readDiscontinuity()J

    move-result-wide v0

    const-wide v2, -0x7fffffffffffffffL    # -4.9E-324

    cmp-long v4, v0, v2

    if-nez v4, :cond_10

    return-wide v2

    .line 125
    :cond_10
    iget-object v2, p0, Landroidx/media3/transformer/SpeedProviderMediaPeriod;->speedProviderMapper:Landroidx/media3/transformer/SpeedProviderMediaPeriod$SpeedProviderMapper;

    invoke-virtual {v2, v0, v1}, Landroidx/media3/transformer/SpeedProviderMediaPeriod$SpeedProviderMapper;->getAdjustedTimeUs(J)J

    move-result-wide v0

    return-wide v0
.end method

.method public reevaluateBuffer(J)V
    .registers 5

    .line 174
    iget-object v0, p0, Landroidx/media3/transformer/SpeedProviderMediaPeriod;->mediaPeriod:Landroidx/media3/exoplayer/source/MediaPeriod;

    iget-object v1, p0, Landroidx/media3/transformer/SpeedProviderMediaPeriod;->speedProviderMapper:Landroidx/media3/transformer/SpeedProviderMediaPeriod$SpeedProviderMapper;

    invoke-virtual {v1, p1, p2}, Landroidx/media3/transformer/SpeedProviderMediaPeriod$SpeedProviderMapper;->getOriginalTimeUs(J)J

    move-result-wide p1

    invoke-interface {v0, p1, p2}, Landroidx/media3/exoplayer/source/MediaPeriod;->reevaluateBuffer(J)V

    return-void
.end method

.method public seekToUs(J)J
    .registers 5

    .line 130
    iget-object v0, p0, Landroidx/media3/transformer/SpeedProviderMediaPeriod;->speedProviderMapper:Landroidx/media3/transformer/SpeedProviderMediaPeriod$SpeedProviderMapper;

    iget-object v1, p0, Landroidx/media3/transformer/SpeedProviderMediaPeriod;->mediaPeriod:Landroidx/media3/exoplayer/source/MediaPeriod;

    .line 131
    invoke-virtual {v0, p1, p2}, Landroidx/media3/transformer/SpeedProviderMediaPeriod$SpeedProviderMapper;->getOriginalTimeUs(J)J

    move-result-wide p1

    invoke-interface {v1, p1, p2}, Landroidx/media3/exoplayer/source/MediaPeriod;->seekToUs(J)J

    move-result-wide p1

    .line 130
    invoke-virtual {v0, p1, p2}, Landroidx/media3/transformer/SpeedProviderMediaPeriod$SpeedProviderMapper;->getAdjustedTimeUs(J)J

    move-result-wide p1

    return-wide p1
.end method

.method public selectTracks([Landroidx/media3/exoplayer/trackselection/ExoTrackSelection;[Z[Landroidx/media3/exoplayer/source/SampleStream;[ZJ)J
    .registers 16

    .line 91
    array-length v0, p3

    new-array v4, v0, [Landroidx/media3/exoplayer/source/SampleStream;

    const/4 v0, 0x0

    move v1, v0

    .line 92
    :goto_5
    array-length v2, p3

    const/4 v8, 0x0

    if-ge v1, v2, :cond_18

    .line 93
    aget-object v2, p3, v1

    check-cast v2, Landroidx/media3/transformer/SpeedProviderMediaPeriod$SpeedProviderMapperSampleStream;

    if-eqz v2, :cond_13

    .line 94
    invoke-virtual {v2}, Landroidx/media3/transformer/SpeedProviderMediaPeriod$SpeedProviderMapperSampleStream;->getChildStream()Landroidx/media3/exoplayer/source/SampleStream;

    move-result-object v8

    :cond_13
    aput-object v8, v4, v1

    add-int/lit8 v1, v1, 0x1

    goto :goto_5

    .line 96
    :cond_18
    iget-object v1, p0, Landroidx/media3/transformer/SpeedProviderMediaPeriod;->mediaPeriod:Landroidx/media3/exoplayer/source/MediaPeriod;

    iget-object v2, p0, Landroidx/media3/transformer/SpeedProviderMediaPeriod;->speedProviderMapper:Landroidx/media3/transformer/SpeedProviderMediaPeriod$SpeedProviderMapper;

    .line 102
    invoke-virtual {v2, p5, p6}, Landroidx/media3/transformer/SpeedProviderMediaPeriod$SpeedProviderMapper;->getOriginalTimeUs(J)J

    move-result-wide v6

    move-object v2, p1

    move-object v3, p2

    move-object v5, p4

    .line 97
    invoke-interface/range {v1 .. v7}, Landroidx/media3/exoplayer/source/MediaPeriod;->selectTracks([Landroidx/media3/exoplayer/trackselection/ExoTrackSelection;[Z[Landroidx/media3/exoplayer/source/SampleStream;[ZJ)J

    move-result-wide p1

    .line 103
    :goto_27
    array-length p4, p3

    if-ge v0, p4, :cond_49

    .line 104
    aget-object p4, v4, v0

    if-nez p4, :cond_31

    .line 106
    aput-object v8, p3, v0

    goto :goto_46

    .line 107
    :cond_31
    aget-object p5, p3, v0

    if-eqz p5, :cond_3d

    check-cast p5, Landroidx/media3/transformer/SpeedProviderMediaPeriod$SpeedProviderMapperSampleStream;

    .line 108
    invoke-virtual {p5}, Landroidx/media3/transformer/SpeedProviderMediaPeriod$SpeedProviderMapperSampleStream;->getChildStream()Landroidx/media3/exoplayer/source/SampleStream;

    move-result-object p5

    if-eq p5, p4, :cond_46

    .line 109
    :cond_3d
    new-instance p5, Landroidx/media3/transformer/SpeedProviderMediaPeriod$SpeedProviderMapperSampleStream;

    iget-object p6, p0, Landroidx/media3/transformer/SpeedProviderMediaPeriod;->speedProviderMapper:Landroidx/media3/transformer/SpeedProviderMediaPeriod$SpeedProviderMapper;

    invoke-direct {p5, p4, p6}, Landroidx/media3/transformer/SpeedProviderMediaPeriod$SpeedProviderMapperSampleStream;-><init>(Landroidx/media3/exoplayer/source/SampleStream;Landroidx/media3/transformer/SpeedProviderMediaPeriod$SpeedProviderMapper;)V

    aput-object p5, p3, v0

    :cond_46
    :goto_46
    add-int/lit8 v0, v0, 0x1

    goto :goto_27

    .line 112
    :cond_49
    iget-object p3, p0, Landroidx/media3/transformer/SpeedProviderMediaPeriod;->speedProviderMapper:Landroidx/media3/transformer/SpeedProviderMediaPeriod$SpeedProviderMapper;

    invoke-virtual {p3, p1, p2}, Landroidx/media3/transformer/SpeedProviderMediaPeriod$SpeedProviderMapper;->getAdjustedTimeUs(J)J

    move-result-wide p1

    return-wide p1
.end method
