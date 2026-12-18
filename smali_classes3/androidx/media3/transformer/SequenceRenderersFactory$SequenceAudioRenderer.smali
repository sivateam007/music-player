.class final Landroidx/media3/transformer/SequenceRenderersFactory$SequenceAudioRenderer;
.super Landroidx/media3/exoplayer/audio/MediaCodecAudioRenderer;
.source "SequenceRenderersFactory.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Landroidx/media3/transformer/SequenceRenderersFactory;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x1a
    name = "SequenceAudioRenderer"
.end annotation


# instance fields
.field private final audioSink:Landroidx/media3/transformer/AudioGraphInputAudioSink;

.field private pendingEditedMediaItem:Landroidx/media3/transformer/EditedMediaItem;

.field private pendingOffsetToCompositionTimeUs:J

.field private final playbackAudioGraphWrapper:Landroidx/media3/transformer/PlaybackAudioGraphWrapper;

.field private final sequence:Landroidx/media3/transformer/EditedMediaItemSequence;


# direct methods
.method public constructor <init>(Landroid/content/Context;Landroid/os/Handler;Landroidx/media3/exoplayer/audio/AudioRendererEventListener;Landroidx/media3/transformer/EditedMediaItemSequence;Landroidx/media3/transformer/AudioGraphInputAudioSink;Landroidx/media3/transformer/PlaybackAudioGraphWrapper;)V
    .registers 13

    .line 195
    sget-object v2, Landroidx/media3/exoplayer/mediacodec/MediaCodecSelector;->DEFAULT:Landroidx/media3/exoplayer/mediacodec/MediaCodecSelector;

    move-object v0, p0

    move-object v1, p1

    move-object v3, p2

    move-object v4, p3

    move-object v5, p5

    invoke-direct/range {v0 .. v5}, Landroidx/media3/exoplayer/audio/MediaCodecAudioRenderer;-><init>(Landroid/content/Context;Landroidx/media3/exoplayer/mediacodec/MediaCodecSelector;Landroid/os/Handler;Landroidx/media3/exoplayer/audio/AudioRendererEventListener;Landroidx/media3/exoplayer/audio/AudioSink;)V

    .line 196
    iput-object p4, v0, Landroidx/media3/transformer/SequenceRenderersFactory$SequenceAudioRenderer;->sequence:Landroidx/media3/transformer/EditedMediaItemSequence;

    .line 197
    iput-object v5, v0, Landroidx/media3/transformer/SequenceRenderersFactory$SequenceAudioRenderer;->audioSink:Landroidx/media3/transformer/AudioGraphInputAudioSink;

    .line 198
    iput-object p6, v0, Landroidx/media3/transformer/SequenceRenderersFactory$SequenceAudioRenderer;->playbackAudioGraphWrapper:Landroidx/media3/transformer/PlaybackAudioGraphWrapper;

    return-void
.end method

.method private onMediaItemChanged()V
    .registers 6

    .line 253
    iget-object v0, p0, Landroidx/media3/transformer/SequenceRenderersFactory$SequenceAudioRenderer;->pendingEditedMediaItem:Landroidx/media3/transformer/EditedMediaItem;

    invoke-static {v0}, Landroidx/media3/common/util/Assertions;->checkStateNotNull(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Landroidx/media3/transformer/EditedMediaItem;

    .line 255
    invoke-virtual {p0}, Landroidx/media3/transformer/SequenceRenderersFactory$SequenceAudioRenderer;->getTimeline()Landroidx/media3/common/Timeline;

    move-result-object v1

    invoke-virtual {v1}, Landroidx/media3/common/Timeline;->getPeriodCount()I

    move-result v1

    const/4 v2, 0x1

    sub-int/2addr v1, v2

    .line 256
    iget-object v3, p0, Landroidx/media3/transformer/SequenceRenderersFactory$SequenceAudioRenderer;->sequence:Landroidx/media3/transformer/EditedMediaItemSequence;

    .line 257
    # invokes: Landroidx/media3/transformer/SequenceRenderersFactory;->getRepeatedEditedMediaItem(Landroidx/media3/transformer/EditedMediaItemSequence;I)Landroidx/media3/transformer/EditedMediaItem;
    invoke-static {v3, v1}, Landroidx/media3/transformer/SequenceRenderersFactory;->access$000(Landroidx/media3/transformer/EditedMediaItemSequence;I)Landroidx/media3/transformer/EditedMediaItem;

    move-result-object v1

    if-ne v0, v1, :cond_1b

    goto :goto_1c

    :cond_1b
    const/4 v2, 0x0

    .line 258
    :goto_1c
    iget-object v1, p0, Landroidx/media3/transformer/SequenceRenderersFactory$SequenceAudioRenderer;->audioSink:Landroidx/media3/transformer/AudioGraphInputAudioSink;

    iget-wide v3, p0, Landroidx/media3/transformer/SequenceRenderersFactory$SequenceAudioRenderer;->pendingOffsetToCompositionTimeUs:J

    invoke-virtual {v1, v0, v3, v4, v2}, Landroidx/media3/transformer/AudioGraphInputAudioSink;->onMediaItemChanged(Landroidx/media3/transformer/EditedMediaItem;JZ)V

    return-void
.end method


# virtual methods
.method protected onPositionReset(JZ)V
    .registers 4
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Landroidx/media3/exoplayer/ExoPlaybackException;
        }
    .end annotation

    .line 246
    invoke-super {p0, p1, p2, p3}, Landroidx/media3/exoplayer/audio/MediaCodecAudioRenderer;->onPositionReset(JZ)V

    .line 247
    invoke-direct {p0}, Landroidx/media3/transformer/SequenceRenderersFactory$SequenceAudioRenderer;->onMediaItemChanged()V

    return-void
.end method

.method protected onProcessedStreamChange()V
    .registers 1

    .line 240
    invoke-super {p0}, Landroidx/media3/exoplayer/audio/MediaCodecAudioRenderer;->onProcessedStreamChange()V

    .line 241
    invoke-direct {p0}, Landroidx/media3/transformer/SequenceRenderersFactory$SequenceAudioRenderer;->onMediaItemChanged()V

    return-void
.end method

.method protected onStreamChanged([Landroidx/media3/common/Format;JJLandroidx/media3/exoplayer/source/MediaSource$MediaPeriodId;)V
    .registers 9
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Landroidx/media3/exoplayer/ExoPlaybackException;
        }
    .end annotation

    .line 224
    invoke-virtual {p0}, Landroidx/media3/transformer/SequenceRenderersFactory$SequenceAudioRenderer;->getTimeline()Landroidx/media3/common/Timeline;

    move-result-object v0

    invoke-virtual {v0}, Landroidx/media3/common/Timeline;->getWindowCount()I

    move-result v0

    const/4 v1, 0x1

    if-ne v0, v1, :cond_c

    goto :goto_d

    :cond_c
    const/4 v1, 0x0

    :goto_d
    invoke-static {v1}, Landroidx/media3/common/util/Assertions;->checkState(Z)V

    .line 229
    invoke-virtual {p0}, Landroidx/media3/transformer/SequenceRenderersFactory$SequenceAudioRenderer;->getTimeline()Landroidx/media3/common/Timeline;

    move-result-object v0

    iget-object v1, p6, Landroidx/media3/exoplayer/source/MediaSource$MediaPeriodId;->periodUid:Ljava/lang/Object;

    invoke-virtual {v0, v1}, Landroidx/media3/common/Timeline;->getIndexOfPeriod(Ljava/lang/Object;)I

    move-result v0

    .line 232
    iget-object v1, p0, Landroidx/media3/transformer/SequenceRenderersFactory$SequenceAudioRenderer;->sequence:Landroidx/media3/transformer/EditedMediaItemSequence;

    # invokes: Landroidx/media3/transformer/SequenceRenderersFactory;->getRepeatedEditedMediaItem(Landroidx/media3/transformer/EditedMediaItemSequence;I)Landroidx/media3/transformer/EditedMediaItem;
    invoke-static {v1, v0}, Landroidx/media3/transformer/SequenceRenderersFactory;->access$000(Landroidx/media3/transformer/EditedMediaItemSequence;I)Landroidx/media3/transformer/EditedMediaItem;

    move-result-object v1

    iput-object v1, p0, Landroidx/media3/transformer/SequenceRenderersFactory$SequenceAudioRenderer;->pendingEditedMediaItem:Landroidx/media3/transformer/EditedMediaItem;

    .line 233
    iget-object v1, p0, Landroidx/media3/transformer/SequenceRenderersFactory$SequenceAudioRenderer;->sequence:Landroidx/media3/transformer/EditedMediaItemSequence;

    .line 234
    # invokes: Landroidx/media3/transformer/SequenceRenderersFactory;->getOffsetToCompositionTimeUs(Landroidx/media3/transformer/EditedMediaItemSequence;IJ)J
    invoke-static {v1, v0, p4, p5}, Landroidx/media3/transformer/SequenceRenderersFactory;->access$100(Landroidx/media3/transformer/EditedMediaItemSequence;IJ)J

    move-result-wide v0

    iput-wide v0, p0, Landroidx/media3/transformer/SequenceRenderersFactory$SequenceAudioRenderer;->pendingOffsetToCompositionTimeUs:J

    .line 235
    invoke-super/range {p0 .. p6}, Landroidx/media3/exoplayer/audio/MediaCodecAudioRenderer;->onStreamChanged([Landroidx/media3/common/Format;JJLandroidx/media3/exoplayer/source/MediaSource$MediaPeriodId;)V

    return-void
.end method

.method public render(JJ)V
    .registers 5
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Landroidx/media3/exoplayer/ExoPlaybackException;
        }
    .end annotation

    .line 205
    invoke-super {p0, p1, p2, p3, p4}, Landroidx/media3/exoplayer/audio/MediaCodecAudioRenderer;->render(JJ)V

    .line 207
    :goto_3
    :try_start_3
    iget-object p1, p0, Landroidx/media3/transformer/SequenceRenderersFactory$SequenceAudioRenderer;->playbackAudioGraphWrapper:Landroidx/media3/transformer/PlaybackAudioGraphWrapper;

    invoke-virtual {p1}, Landroidx/media3/transformer/PlaybackAudioGraphWrapper;->processData()Z

    move-result p1
    :try_end_9
    .catch Landroidx/media3/transformer/ExportException; {:try_start_3 .. :try_end_9} :catch_13
    .catch Landroidx/media3/exoplayer/audio/AudioSink$WriteException; {:try_start_3 .. :try_end_9} :catch_11
    .catch Landroidx/media3/exoplayer/audio/AudioSink$InitializationException; {:try_start_3 .. :try_end_9} :catch_f
    .catch Landroidx/media3/exoplayer/audio/AudioSink$ConfigurationException; {:try_start_3 .. :try_end_9} :catch_d

    if-eqz p1, :cond_c

    goto :goto_3

    :cond_c
    return-void

    :catch_d
    move-exception p1

    goto :goto_14

    :catch_f
    move-exception p1

    goto :goto_14

    :catch_11
    move-exception p1

    goto :goto_14

    :catch_13
    move-exception p1

    :goto_14
    const/4 p2, 0x0

    const/16 p3, 0x138a

    .line 212
    invoke-virtual {p0, p1, p2, p3}, Landroidx/media3/transformer/SequenceRenderersFactory$SequenceAudioRenderer;->createRendererException(Ljava/lang/Throwable;Landroidx/media3/common/Format;I)Landroidx/media3/exoplayer/ExoPlaybackException;

    move-result-object p1

    throw p1
.end method
