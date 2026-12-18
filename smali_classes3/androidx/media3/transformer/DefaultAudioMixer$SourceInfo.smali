.class final Landroidx/media3/transformer/DefaultAudioMixer$SourceInfo;
.super Ljava/lang/Object;
.source "DefaultAudioMixer.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Landroidx/media3/transformer/DefaultAudioMixer;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x12
    name = "SourceInfo"
.end annotation


# instance fields
.field private final audioFormat:Landroidx/media3/common/audio/AudioProcessor$AudioFormat;

.field private final baseChannelMixingMatrix:Landroidx/media3/common/audio/ChannelMixingMatrix;

.field private channelMixingMatrix:Landroidx/media3/common/audio/ChannelMixingMatrix;

.field public position:J

.field final synthetic this$0:Landroidx/media3/transformer/DefaultAudioMixer;


# direct methods
.method public constructor <init>(Landroidx/media3/transformer/DefaultAudioMixer;Landroidx/media3/common/audio/AudioProcessor$AudioFormat;Landroidx/media3/common/audio/ChannelMixingMatrix;J)V
    .registers 6

    .line 401
    iput-object p1, p0, Landroidx/media3/transformer/DefaultAudioMixer$SourceInfo;->this$0:Landroidx/media3/transformer/DefaultAudioMixer;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 402
    iput-object p2, p0, Landroidx/media3/transformer/DefaultAudioMixer$SourceInfo;->audioFormat:Landroidx/media3/common/audio/AudioProcessor$AudioFormat;

    .line 403
    iput-object p3, p0, Landroidx/media3/transformer/DefaultAudioMixer$SourceInfo;->baseChannelMixingMatrix:Landroidx/media3/common/audio/ChannelMixingMatrix;

    .line 404
    iput-wide p4, p0, Landroidx/media3/transformer/DefaultAudioMixer$SourceInfo;->position:J

    .line 405
    iput-object p3, p0, Landroidx/media3/transformer/DefaultAudioMixer$SourceInfo;->channelMixingMatrix:Landroidx/media3/common/audio/ChannelMixingMatrix;

    return-void
.end method


# virtual methods
.method public discardTo(Ljava/nio/ByteBuffer;J)V
    .registers 7

    .line 424
    iget-wide v0, p0, Landroidx/media3/transformer/DefaultAudioMixer$SourceInfo;->position:J

    cmp-long v0, p2, v0

    if-ltz v0, :cond_8

    const/4 v0, 0x1

    goto :goto_9

    :cond_8
    const/4 v0, 0x0

    :goto_9
    invoke-static {v0}, Landroidx/media3/common/util/Assertions;->checkArgument(Z)V

    .line 425
    iget-wide v0, p0, Landroidx/media3/transformer/DefaultAudioMixer$SourceInfo;->position:J

    sub-long v0, p2, v0

    long-to-int v0, v0

    .line 426
    invoke-virtual {p1}, Ljava/nio/ByteBuffer;->position()I

    move-result v1

    iget-object v2, p0, Landroidx/media3/transformer/DefaultAudioMixer$SourceInfo;->audioFormat:Landroidx/media3/common/audio/AudioProcessor$AudioFormat;

    iget v2, v2, Landroidx/media3/common/audio/AudioProcessor$AudioFormat;->bytesPerFrame:I

    mul-int/2addr v0, v2

    add-int/2addr v1, v0

    invoke-virtual {p1, v1}, Ljava/nio/ByteBuffer;->position(I)Ljava/nio/Buffer;

    .line 427
    iput-wide p2, p0, Landroidx/media3/transformer/DefaultAudioMixer$SourceInfo;->position:J

    return-void
.end method

.method public getChannelMixingMatrix()Landroidx/media3/common/audio/ChannelMixingMatrix;
    .registers 2

    .line 409
    iget-object v0, p0, Landroidx/media3/transformer/DefaultAudioMixer$SourceInfo;->channelMixingMatrix:Landroidx/media3/common/audio/ChannelMixingMatrix;

    return-object v0
.end method

.method public getPositionAfterBuffer(Ljava/nio/ByteBuffer;)J
    .registers 6

    .line 418
    invoke-virtual {p1}, Ljava/nio/ByteBuffer;->remaining()I

    move-result p1

    iget-object v0, p0, Landroidx/media3/transformer/DefaultAudioMixer$SourceInfo;->audioFormat:Landroidx/media3/common/audio/AudioProcessor$AudioFormat;

    iget v0, v0, Landroidx/media3/common/audio/AudioProcessor$AudioFormat;->bytesPerFrame:I

    div-int/2addr p1, v0

    .line 419
    iget-wide v0, p0, Landroidx/media3/transformer/DefaultAudioMixer$SourceInfo;->position:J

    int-to-long v2, p1

    add-long/2addr v0, v2

    return-wide v0
.end method

.method public mixTo(Ljava/nio/ByteBuffer;JLjava/nio/ByteBuffer;Landroidx/media3/common/audio/AudioProcessor$AudioFormat;)V
    .registers 16

    .line 436
    iget-wide v0, p0, Landroidx/media3/transformer/DefaultAudioMixer$SourceInfo;->position:J

    cmp-long v0, p2, v0

    if-ltz v0, :cond_8

    const/4 v0, 0x1

    goto :goto_9

    :cond_8
    const/4 v0, 0x0

    :goto_9
    invoke-static {v0}, Landroidx/media3/common/util/Assertions;->checkArgument(Z)V

    .line 437
    iget-wide v0, p0, Landroidx/media3/transformer/DefaultAudioMixer$SourceInfo;->position:J

    sub-long v0, p2, v0

    long-to-int v7, v0

    .line 438
    iget-object v3, p0, Landroidx/media3/transformer/DefaultAudioMixer$SourceInfo;->audioFormat:Landroidx/media3/common/audio/AudioProcessor$AudioFormat;

    iget-object v6, p0, Landroidx/media3/transformer/DefaultAudioMixer$SourceInfo;->channelMixingMatrix:Landroidx/media3/common/audio/ChannelMixingMatrix;

    iget-object v0, p0, Landroidx/media3/transformer/DefaultAudioMixer$SourceInfo;->this$0:Landroidx/media3/transformer/DefaultAudioMixer;

    .line 446
    # getter for: Landroidx/media3/transformer/DefaultAudioMixer;->clipFloatOutput:Z
    invoke-static {v0}, Landroidx/media3/transformer/DefaultAudioMixer;->access$100(Landroidx/media3/transformer/DefaultAudioMixer;)Z

    move-result v9

    const/4 v8, 0x1

    move-object v2, p1

    move-object v4, p4

    move-object v5, p5

    .line 438
    invoke-static/range {v2 .. v9}, Landroidx/media3/common/audio/AudioMixingUtil;->mix(Ljava/nio/ByteBuffer;Landroidx/media3/common/audio/AudioProcessor$AudioFormat;Ljava/nio/ByteBuffer;Landroidx/media3/common/audio/AudioProcessor$AudioFormat;Landroidx/media3/common/audio/ChannelMixingMatrix;IZZ)Ljava/nio/ByteBuffer;

    .line 447
    iput-wide p2, p0, Landroidx/media3/transformer/DefaultAudioMixer$SourceInfo;->position:J

    return-void
.end method

.method public setVolume(F)V
    .registers 3

    .line 413
    iget-object v0, p0, Landroidx/media3/transformer/DefaultAudioMixer$SourceInfo;->baseChannelMixingMatrix:Landroidx/media3/common/audio/ChannelMixingMatrix;

    invoke-virtual {v0, p1}, Landroidx/media3/common/audio/ChannelMixingMatrix;->scaleBy(F)Landroidx/media3/common/audio/ChannelMixingMatrix;

    move-result-object p1

    iput-object p1, p0, Landroidx/media3/transformer/DefaultAudioMixer$SourceInfo;->channelMixingMatrix:Landroidx/media3/common/audio/ChannelMixingMatrix;

    return-void
.end method
