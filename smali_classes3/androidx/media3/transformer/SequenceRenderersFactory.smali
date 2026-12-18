.class final Landroidx/media3/transformer/SequenceRenderersFactory;
.super Ljava/lang/Object;
.source "SequenceRenderersFactory.java"

# interfaces
.implements Landroidx/media3/exoplayer/RenderersFactory;


# annotations
.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Landroidx/media3/transformer/SequenceRenderersFactory$SequenceAudioRenderer;,
        Landroidx/media3/transformer/SequenceRenderersFactory$SequenceVideoRenderer;,
        Landroidx/media3/transformer/SequenceRenderersFactory$SequenceImageRenderer;
    }
.end annotation


# static fields
.field private static final DEFAULT_FRAME_RATE:I = 0x1e


# instance fields
.field private final context:Landroid/content/Context;

.field private final imageDecoderFactory:Landroidx/media3/exoplayer/image/ImageDecoder$Factory;

.field private final inputIndex:I

.field private final playbackAudioGraphWrapper:Landroidx/media3/transformer/PlaybackAudioGraphWrapper;

.field private final sequence:Landroidx/media3/transformer/EditedMediaItemSequence;

.field private final videoSink:Landroidx/media3/exoplayer/video/VideoSink;


# direct methods
.method private constructor <init>(Landroid/content/Context;Landroidx/media3/transformer/EditedMediaItemSequence;Landroidx/media3/transformer/PlaybackAudioGraphWrapper;Landroidx/media3/exoplayer/video/VideoSink;Landroidx/media3/exoplayer/image/ImageDecoder$Factory;I)V
    .registers 7

    .line 102
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 103
    iput-object p1, p0, Landroidx/media3/transformer/SequenceRenderersFactory;->context:Landroid/content/Context;

    .line 104
    iput-object p2, p0, Landroidx/media3/transformer/SequenceRenderersFactory;->sequence:Landroidx/media3/transformer/EditedMediaItemSequence;

    .line 105
    iput-object p3, p0, Landroidx/media3/transformer/SequenceRenderersFactory;->playbackAudioGraphWrapper:Landroidx/media3/transformer/PlaybackAudioGraphWrapper;

    .line 106
    iput-object p4, p0, Landroidx/media3/transformer/SequenceRenderersFactory;->videoSink:Landroidx/media3/exoplayer/video/VideoSink;

    .line 107
    iput-object p5, p0, Landroidx/media3/transformer/SequenceRenderersFactory;->imageDecoderFactory:Landroidx/media3/exoplayer/image/ImageDecoder$Factory;

    .line 108
    iput p6, p0, Landroidx/media3/transformer/SequenceRenderersFactory;->inputIndex:I

    return-void
.end method

.method static synthetic access$000(Landroidx/media3/transformer/EditedMediaItemSequence;I)Landroidx/media3/transformer/EditedMediaItem;
    .registers 2

    .line 58
    invoke-static {p0, p1}, Landroidx/media3/transformer/SequenceRenderersFactory;->getRepeatedEditedMediaItem(Landroidx/media3/transformer/EditedMediaItemSequence;I)Landroidx/media3/transformer/EditedMediaItem;

    move-result-object p0

    return-object p0
.end method

.method static synthetic access$100(Landroidx/media3/transformer/EditedMediaItemSequence;IJ)J
    .registers 4

    .line 58
    invoke-static {p0, p1, p2, p3}, Landroidx/media3/transformer/SequenceRenderersFactory;->getOffsetToCompositionTimeUs(Landroidx/media3/transformer/EditedMediaItemSequence;IJ)J

    move-result-wide p0

    return-wide p0
.end method

.method public static create(Landroid/content/Context;Landroidx/media3/transformer/EditedMediaItemSequence;Landroidx/media3/transformer/PlaybackAudioGraphWrapper;Landroidx/media3/exoplayer/video/VideoSink;Landroidx/media3/exoplayer/image/ImageDecoder$Factory;I)Landroidx/media3/transformer/SequenceRenderersFactory;
    .registers 13

    .line 77
    new-instance v0, Landroidx/media3/transformer/SequenceRenderersFactory;

    move-object v1, p0

    move-object v2, p1

    move-object v3, p2

    move-object v4, p3

    move-object v5, p4

    move v6, p5

    invoke-direct/range {v0 .. v6}, Landroidx/media3/transformer/SequenceRenderersFactory;-><init>(Landroid/content/Context;Landroidx/media3/transformer/EditedMediaItemSequence;Landroidx/media3/transformer/PlaybackAudioGraphWrapper;Landroidx/media3/exoplayer/video/VideoSink;Landroidx/media3/exoplayer/image/ImageDecoder$Factory;I)V

    return-object v0
.end method

.method public static createForAudio(Landroid/content/Context;Landroidx/media3/transformer/EditedMediaItemSequence;Landroidx/media3/transformer/PlaybackAudioGraphWrapper;I)Landroidx/media3/transformer/SequenceRenderersFactory;
    .registers 11

    .line 87
    new-instance v0, Landroidx/media3/transformer/SequenceRenderersFactory;

    const/4 v4, 0x0

    const/4 v5, 0x0

    move-object v1, p0

    move-object v2, p1

    move-object v3, p2

    move v6, p3

    invoke-direct/range {v0 .. v6}, Landroidx/media3/transformer/SequenceRenderersFactory;-><init>(Landroid/content/Context;Landroidx/media3/transformer/EditedMediaItemSequence;Landroidx/media3/transformer/PlaybackAudioGraphWrapper;Landroidx/media3/exoplayer/video/VideoSink;Landroidx/media3/exoplayer/image/ImageDecoder$Factory;I)V

    return-object v0
.end method

.method private static getOffsetToCompositionTimeUs(Landroidx/media3/transformer/EditedMediaItemSequence;IJ)J
    .registers 7

    neg-long p2, p2

    const/4 v0, 0x0

    if-nez p1, :cond_13

    .line 154
    iget-object v1, p0, Landroidx/media3/transformer/EditedMediaItemSequence;->editedMediaItems:Lcom/google/common/collect/ImmutableList;

    .line 155
    invoke-virtual {v1, v0}, Lcom/google/common/collect/ImmutableList;->get(I)Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Landroidx/media3/transformer/EditedMediaItem;

    iget-object v1, v1, Landroidx/media3/transformer/EditedMediaItem;->mediaItem:Landroidx/media3/common/MediaItem;

    iget-object v1, v1, Landroidx/media3/common/MediaItem;->clippingConfiguration:Landroidx/media3/common/MediaItem$ClippingConfiguration;

    iget-wide v1, v1, Landroidx/media3/common/MediaItem$ClippingConfiguration;->startPositionUs:J

    sub-long/2addr p2, v1

    :cond_13
    :goto_13
    if-ge v0, p1, :cond_21

    .line 159
    invoke-static {p0, v0}, Landroidx/media3/transformer/SequenceRenderersFactory;->getRepeatedEditedMediaItem(Landroidx/media3/transformer/EditedMediaItemSequence;I)Landroidx/media3/transformer/EditedMediaItem;

    move-result-object v1

    invoke-virtual {v1}, Landroidx/media3/transformer/EditedMediaItem;->getPresentationDurationUs()J

    move-result-wide v1

    add-long/2addr p2, v1

    add-int/lit8 v0, v0, 0x1

    goto :goto_13

    :cond_21
    return-wide p2
.end method

.method private static getRepeatedEditedMediaItem(Landroidx/media3/transformer/EditedMediaItemSequence;I)Landroidx/media3/transformer/EditedMediaItem;
    .registers 3

    .line 172
    iget-boolean v0, p0, Landroidx/media3/transformer/EditedMediaItemSequence;->isLooping:Z

    if-eqz v0, :cond_b

    .line 173
    iget-object v0, p0, Landroidx/media3/transformer/EditedMediaItemSequence;->editedMediaItems:Lcom/google/common/collect/ImmutableList;

    invoke-virtual {v0}, Lcom/google/common/collect/ImmutableList;->size()I

    move-result v0

    rem-int/2addr p1, v0

    .line 175
    :cond_b
    iget-object p0, p0, Landroidx/media3/transformer/EditedMediaItemSequence;->editedMediaItems:Lcom/google/common/collect/ImmutableList;

    invoke-virtual {p0, p1}, Lcom/google/common/collect/ImmutableList;->get(I)Ljava/lang/Object;

    move-result-object p0

    check-cast p0, Landroidx/media3/transformer/EditedMediaItem;

    return-object p0
.end method


# virtual methods
.method public createRenderers(Landroid/os/Handler;Landroidx/media3/exoplayer/video/VideoRendererEventListener;Landroidx/media3/exoplayer/audio/AudioRendererEventListener;Landroidx/media3/exoplayer/text/TextOutput;Landroidx/media3/exoplayer/metadata/MetadataOutput;)[Landroidx/media3/exoplayer/Renderer;
    .registers 20

    .line 118
    new-instance v0, Ljava/util/ArrayList;

    invoke-direct {v0}, Ljava/util/ArrayList;-><init>()V

    .line 119
    new-instance v1, Landroidx/media3/transformer/SequenceRenderersFactory$SequenceAudioRenderer;

    iget-object v2, p0, Landroidx/media3/transformer/SequenceRenderersFactory;->context:Landroid/content/Context;

    iget-object v5, p0, Landroidx/media3/transformer/SequenceRenderersFactory;->sequence:Landroidx/media3/transformer/EditedMediaItemSequence;

    iget-object v3, p0, Landroidx/media3/transformer/SequenceRenderersFactory;->playbackAudioGraphWrapper:Landroidx/media3/transformer/PlaybackAudioGraphWrapper;

    iget v4, p0, Landroidx/media3/transformer/SequenceRenderersFactory;->inputIndex:I

    .line 125
    invoke-virtual {v3, v4}, Landroidx/media3/transformer/PlaybackAudioGraphWrapper;->createInput(I)Landroidx/media3/transformer/AudioGraphInputAudioSink;

    move-result-object v6

    iget-object v7, p0, Landroidx/media3/transformer/SequenceRenderersFactory;->playbackAudioGraphWrapper:Landroidx/media3/transformer/PlaybackAudioGraphWrapper;

    move-object v3, p1

    move-object/from16 v4, p3

    invoke-direct/range {v1 .. v7}, Landroidx/media3/transformer/SequenceRenderersFactory$SequenceAudioRenderer;-><init>(Landroid/content/Context;Landroid/os/Handler;Landroidx/media3/exoplayer/audio/AudioRendererEventListener;Landroidx/media3/transformer/EditedMediaItemSequence;Landroidx/media3/transformer/AudioGraphInputAudioSink;Landroidx/media3/transformer/PlaybackAudioGraphWrapper;)V

    .line 119
    invoke-interface {v0, v1}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    .line 128
    iget-object v1, p0, Landroidx/media3/transformer/SequenceRenderersFactory;->videoSink:Landroidx/media3/exoplayer/video/VideoSink;

    if-eqz v1, :cond_4e

    .line 129
    new-instance v8, Landroidx/media3/transformer/SequenceRenderersFactory$SequenceVideoRenderer;

    iget-object v1, p0, Landroidx/media3/transformer/SequenceRenderersFactory;->context:Landroid/content/Context;

    .line 131
    invoke-static {v1}, Landroidx/media3/common/util/Assertions;->checkStateNotNull(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v1

    move-object v9, v1

    check-cast v9, Landroid/content/Context;

    iget-object v12, p0, Landroidx/media3/transformer/SequenceRenderersFactory;->sequence:Landroidx/media3/transformer/EditedMediaItemSequence;

    iget-object v13, p0, Landroidx/media3/transformer/SequenceRenderersFactory;->videoSink:Landroidx/media3/exoplayer/video/VideoSink;

    move-object v10, p1

    move-object/from16 v11, p2

    invoke-direct/range {v8 .. v13}, Landroidx/media3/transformer/SequenceRenderersFactory$SequenceVideoRenderer;-><init>(Landroid/content/Context;Landroid/os/Handler;Landroidx/media3/exoplayer/video/VideoRendererEventListener;Landroidx/media3/transformer/EditedMediaItemSequence;Landroidx/media3/exoplayer/video/VideoSink;)V

    .line 129
    invoke-interface {v0, v8}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    .line 136
    new-instance p1, Landroidx/media3/transformer/SequenceRenderersFactory$SequenceImageRenderer;

    iget-object v1, p0, Landroidx/media3/transformer/SequenceRenderersFactory;->sequence:Landroidx/media3/transformer/EditedMediaItemSequence;

    iget-object v2, p0, Landroidx/media3/transformer/SequenceRenderersFactory;->imageDecoderFactory:Landroidx/media3/exoplayer/image/ImageDecoder$Factory;

    .line 137
    invoke-static {v2}, Landroidx/media3/common/util/Assertions;->checkStateNotNull(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Landroidx/media3/exoplayer/image/ImageDecoder$Factory;

    iget-object v3, p0, Landroidx/media3/transformer/SequenceRenderersFactory;->videoSink:Landroidx/media3/exoplayer/video/VideoSink;

    invoke-direct {p1, v1, v2, v3}, Landroidx/media3/transformer/SequenceRenderersFactory$SequenceImageRenderer;-><init>(Landroidx/media3/transformer/EditedMediaItemSequence;Landroidx/media3/exoplayer/image/ImageDecoder$Factory;Landroidx/media3/exoplayer/video/VideoSink;)V

    .line 136
    invoke-interface {v0, p1}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    :cond_4e
    const/4 p1, 0x0

    .line 140
    new-array p1, p1, [Landroidx/media3/exoplayer/Renderer;

    invoke-interface {v0, p1}, Ljava/util/List;->toArray([Ljava/lang/Object;)[Ljava/lang/Object;

    move-result-object p1

    check-cast p1, [Landroidx/media3/exoplayer/Renderer;

    return-object p1
.end method
