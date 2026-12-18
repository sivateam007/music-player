.class final Landroidx/media3/effect/DefaultFrameDroppingShaderProgram;
.super Landroidx/media3/effect/FrameCacheGlShaderProgram;
.source "DefaultFrameDroppingShaderProgram.java"


# instance fields
.field private framesReceived:I

.field private lastQueuedPresentationTimeUs:J

.field private previousPresentationTimeUs:J

.field private previousTexture:Landroidx/media3/common/GlTextureInfo;

.field private final targetFrameDeltaUs:J

.field private final useHdr:Z


# direct methods
.method public constructor <init>(Landroid/content/Context;ZF)V
    .registers 5
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Landroidx/media3/common/VideoFrameProcessingException;
        }
    .end annotation

    const/4 v0, 0x1

    .line 66
    invoke-direct {p0, p1, v0, p2}, Landroidx/media3/effect/FrameCacheGlShaderProgram;-><init>(Landroid/content/Context;IZ)V

    .line 67
    iput-boolean p2, p0, Landroidx/media3/effect/DefaultFrameDroppingShaderProgram;->useHdr:Z

    const p1, 0x49742400    # 1000000.0f

    div-float/2addr p1, p3

    float-to-long p1, p1

    .line 68
    iput-wide p1, p0, Landroidx/media3/effect/DefaultFrameDroppingShaderProgram;->targetFrameDeltaUs:J

    const-wide p1, -0x7fffffffffffffffL    # -4.9E-324

    .line 69
    iput-wide p1, p0, Landroidx/media3/effect/DefaultFrameDroppingShaderProgram;->lastQueuedPresentationTimeUs:J

    .line 70
    iput-wide p1, p0, Landroidx/media3/effect/DefaultFrameDroppingShaderProgram;->previousPresentationTimeUs:J

    return-void
.end method

.method private copyTextureToPreviousFrame(Landroidx/media3/common/GlObjectsProvider;Landroidx/media3/common/GlTextureInfo;J)V
    .registers 8

    .line 136
    :try_start_0
    iget-object v0, p0, Landroidx/media3/effect/DefaultFrameDroppingShaderProgram;->previousTexture:Landroidx/media3/common/GlTextureInfo;

    if-nez v0, :cond_18

    .line 137
    iget v0, p2, Landroidx/media3/common/GlTextureInfo;->width:I

    iget v1, p2, Landroidx/media3/common/GlTextureInfo;->height:I

    iget-boolean v2, p0, Landroidx/media3/effect/DefaultFrameDroppingShaderProgram;->useHdr:Z

    invoke-static {v0, v1, v2}, Landroidx/media3/common/util/GlUtil;->createTexture(IIZ)I

    move-result v0

    .line 138
    iget v1, p2, Landroidx/media3/common/GlTextureInfo;->width:I

    iget v2, p2, Landroidx/media3/common/GlTextureInfo;->height:I

    .line 139
    invoke-interface {p1, v0, v1, v2}, Landroidx/media3/common/GlObjectsProvider;->createBuffersForTexture(III)Landroidx/media3/common/GlTextureInfo;

    move-result-object v0

    iput-object v0, p0, Landroidx/media3/effect/DefaultFrameDroppingShaderProgram;->previousTexture:Landroidx/media3/common/GlTextureInfo;

    .line 141
    :cond_18
    iget-object v0, p0, Landroidx/media3/effect/DefaultFrameDroppingShaderProgram;->previousTexture:Landroidx/media3/common/GlTextureInfo;

    invoke-static {v0}, Landroidx/media3/common/util/Assertions;->checkNotNull(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Landroidx/media3/common/GlTextureInfo;

    .line 142
    iget v1, v0, Landroidx/media3/common/GlTextureInfo;->height:I

    iget v2, p2, Landroidx/media3/common/GlTextureInfo;->height:I

    if-ne v1, v2, :cond_2c

    iget v1, v0, Landroidx/media3/common/GlTextureInfo;->width:I

    iget v2, p2, Landroidx/media3/common/GlTextureInfo;->width:I

    if-eq v1, v2, :cond_41

    .line 144
    :cond_2c
    invoke-virtual {v0}, Landroidx/media3/common/GlTextureInfo;->release()V

    .line 145
    iget v0, p2, Landroidx/media3/common/GlTextureInfo;->width:I

    iget v1, p2, Landroidx/media3/common/GlTextureInfo;->height:I

    iget-boolean v2, p0, Landroidx/media3/effect/DefaultFrameDroppingShaderProgram;->useHdr:Z

    invoke-static {v0, v1, v2}, Landroidx/media3/common/util/GlUtil;->createTexture(IIZ)I

    move-result v0

    .line 146
    iget v1, p2, Landroidx/media3/common/GlTextureInfo;->width:I

    iget v2, p2, Landroidx/media3/common/GlTextureInfo;->height:I

    .line 147
    invoke-interface {p1, v0, v1, v2}, Landroidx/media3/common/GlObjectsProvider;->createBuffersForTexture(III)Landroidx/media3/common/GlTextureInfo;

    move-result-object v0

    .line 150
    :cond_41
    iget p1, v0, Landroidx/media3/common/GlTextureInfo;->fboId:I

    iget v1, v0, Landroidx/media3/common/GlTextureInfo;->width:I

    iget v2, v0, Landroidx/media3/common/GlTextureInfo;->height:I

    invoke-static {p1, v1, v2}, Landroidx/media3/common/util/GlUtil;->focusFramebufferUsingCurrentContext(III)V

    .line 152
    invoke-static {}, Landroidx/media3/common/util/GlUtil;->clearFocusedBuffers()V

    .line 153
    iget p1, p2, Landroidx/media3/common/GlTextureInfo;->texId:I

    invoke-virtual {p0, p1, p3, p4}, Landroidx/media3/effect/DefaultFrameDroppingShaderProgram;->drawFrame(IJ)V

    .line 154
    iput-wide p3, p0, Landroidx/media3/effect/DefaultFrameDroppingShaderProgram;->previousPresentationTimeUs:J

    .line 155
    iput-object v0, p0, Landroidx/media3/effect/DefaultFrameDroppingShaderProgram;->previousTexture:Landroidx/media3/common/GlTextureInfo;
    :try_end_56
    .catch Landroidx/media3/common/VideoFrameProcessingException; {:try_start_0 .. :try_end_56} :catch_59
    .catch Landroidx/media3/common/util/GlUtil$GlException; {:try_start_0 .. :try_end_56} :catch_57

    return-void

    :catch_57
    move-exception p1

    goto :goto_5a

    :catch_59
    move-exception p1

    .line 157
    :goto_5a
    invoke-virtual {p0, p1}, Landroidx/media3/effect/DefaultFrameDroppingShaderProgram;->onError(Ljava/lang/Exception;)V

    return-void
.end method

.method private queuePreviousFrame(Landroidx/media3/common/GlObjectsProvider;)V
    .registers 6

    .line 176
    :try_start_0
    iget-object v0, p0, Landroidx/media3/effect/DefaultFrameDroppingShaderProgram;->previousTexture:Landroidx/media3/common/GlTextureInfo;

    invoke-static {v0}, Landroidx/media3/common/util/Assertions;->checkNotNull(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Landroidx/media3/common/GlTextureInfo;

    .line 177
    iget v1, v0, Landroidx/media3/common/GlTextureInfo;->width:I

    iget v2, v0, Landroidx/media3/common/GlTextureInfo;->height:I

    invoke-virtual {p0, v1, v2}, Landroidx/media3/effect/DefaultFrameDroppingShaderProgram;->configure(II)Landroidx/media3/common/util/Size;

    move-result-object v1

    .line 178
    iget-object v2, p0, Landroidx/media3/effect/DefaultFrameDroppingShaderProgram;->outputTexturePool:Landroidx/media3/effect/TexturePool;

    .line 179
    invoke-virtual {v1}, Landroidx/media3/common/util/Size;->getWidth()I

    move-result v3

    invoke-virtual {v1}, Landroidx/media3/common/util/Size;->getHeight()I

    move-result v1

    .line 178
    invoke-virtual {v2, p1, v3, v1}, Landroidx/media3/effect/TexturePool;->ensureConfigured(Landroidx/media3/common/GlObjectsProvider;II)V

    .line 182
    iget-object p1, p0, Landroidx/media3/effect/DefaultFrameDroppingShaderProgram;->outputTexturePool:Landroidx/media3/effect/TexturePool;

    invoke-virtual {p1}, Landroidx/media3/effect/TexturePool;->useTexture()Landroidx/media3/common/GlTextureInfo;

    move-result-object p1

    .line 185
    iget v1, p1, Landroidx/media3/common/GlTextureInfo;->fboId:I

    iget v2, p1, Landroidx/media3/common/GlTextureInfo;->width:I

    iget v3, p1, Landroidx/media3/common/GlTextureInfo;->height:I

    invoke-static {v1, v2, v3}, Landroidx/media3/common/util/GlUtil;->focusFramebufferUsingCurrentContext(III)V

    .line 187
    invoke-static {}, Landroidx/media3/common/util/GlUtil;->clearFocusedBuffers()V

    .line 189
    iget v0, v0, Landroidx/media3/common/GlTextureInfo;->texId:I

    iget-wide v1, p0, Landroidx/media3/effect/DefaultFrameDroppingShaderProgram;->previousPresentationTimeUs:J

    invoke-virtual {p0, v0, v1, v2}, Landroidx/media3/effect/DefaultFrameDroppingShaderProgram;->drawFrame(IJ)V

    .line 190
    invoke-virtual {p0}, Landroidx/media3/effect/DefaultFrameDroppingShaderProgram;->getOutputListener()Landroidx/media3/effect/GlShaderProgram$OutputListener;

    move-result-object v0

    iget-wide v1, p0, Landroidx/media3/effect/DefaultFrameDroppingShaderProgram;->previousPresentationTimeUs:J

    invoke-interface {v0, p1, v1, v2}, Landroidx/media3/effect/GlShaderProgram$OutputListener;->onOutputFrameAvailable(Landroidx/media3/common/GlTextureInfo;J)V

    .line 191
    iget-wide v0, p0, Landroidx/media3/effect/DefaultFrameDroppingShaderProgram;->previousPresentationTimeUs:J

    iput-wide v0, p0, Landroidx/media3/effect/DefaultFrameDroppingShaderProgram;->lastQueuedPresentationTimeUs:J
    :try_end_43
    .catch Landroidx/media3/common/VideoFrameProcessingException; {:try_start_0 .. :try_end_43} :catch_46
    .catch Landroidx/media3/common/util/GlUtil$GlException; {:try_start_0 .. :try_end_43} :catch_44

    return-void

    :catch_44
    move-exception p1

    goto :goto_47

    :catch_46
    move-exception p1

    .line 193
    :goto_47
    invoke-virtual {p0, p1}, Landroidx/media3/effect/DefaultFrameDroppingShaderProgram;->onError(Ljava/lang/Exception;)V

    return-void
.end method

.method private reset()V
    .registers 3

    .line 122
    :try_start_0
    iget-object v0, p0, Landroidx/media3/effect/DefaultFrameDroppingShaderProgram;->previousTexture:Landroidx/media3/common/GlTextureInfo;

    if-eqz v0, :cond_c

    .line 123
    invoke-virtual {v0}, Landroidx/media3/common/GlTextureInfo;->release()V
    :try_end_7
    .catch Landroidx/media3/common/util/GlUtil$GlException; {:try_start_0 .. :try_end_7} :catch_8

    goto :goto_c

    :catch_8
    move-exception v0

    .line 126
    invoke-virtual {p0, v0}, Landroidx/media3/effect/DefaultFrameDroppingShaderProgram;->onError(Ljava/lang/Exception;)V

    :cond_c
    :goto_c
    const-wide v0, -0x7fffffffffffffffL    # -4.9E-324

    .line 128
    iput-wide v0, p0, Landroidx/media3/effect/DefaultFrameDroppingShaderProgram;->lastQueuedPresentationTimeUs:J

    .line 129
    iput-wide v0, p0, Landroidx/media3/effect/DefaultFrameDroppingShaderProgram;->previousPresentationTimeUs:J

    const/4 v0, 0x0

    .line 130
    iput v0, p0, Landroidx/media3/effect/DefaultFrameDroppingShaderProgram;->framesReceived:I

    return-void
.end method

.method private shouldQueuePreviousFrame(J)Z
    .registers 8

    .line 162
    iget v0, p0, Landroidx/media3/effect/DefaultFrameDroppingShaderProgram;->framesReceived:I

    const/4 v1, 0x2

    const/4 v2, 0x0

    if-ne v0, v1, :cond_7

    return v2

    .line 167
    :cond_7
    iget-wide v0, p0, Landroidx/media3/effect/DefaultFrameDroppingShaderProgram;->previousPresentationTimeUs:J

    iget-wide v3, p0, Landroidx/media3/effect/DefaultFrameDroppingShaderProgram;->lastQueuedPresentationTimeUs:J

    sub-long/2addr v0, v3

    sub-long/2addr p1, v3

    .line 170
    iget-wide v3, p0, Landroidx/media3/effect/DefaultFrameDroppingShaderProgram;->targetFrameDeltaUs:J

    sub-long/2addr v0, v3

    invoke-static {v0, v1}, Ljava/lang/Math;->abs(J)J

    move-result-wide v0

    iget-wide v3, p0, Landroidx/media3/effect/DefaultFrameDroppingShaderProgram;->targetFrameDeltaUs:J

    sub-long/2addr p1, v3

    .line 171
    invoke-static {p1, p2}, Ljava/lang/Math;->abs(J)J

    move-result-wide p1

    cmp-long p1, v0, p1

    if-gez p1, :cond_21

    const/4 p1, 0x1

    return p1

    :cond_21
    return v2
.end method


# virtual methods
.method public flush()V
    .registers 1

    .line 104
    invoke-super {p0}, Landroidx/media3/effect/FrameCacheGlShaderProgram;->flush()V

    .line 105
    invoke-direct {p0}, Landroidx/media3/effect/DefaultFrameDroppingShaderProgram;->reset()V

    return-void
.end method

.method public queueInputFrame(Landroidx/media3/common/GlObjectsProvider;Landroidx/media3/common/GlTextureInfo;J)V
    .registers 7

    .line 76
    iget v0, p0, Landroidx/media3/effect/DefaultFrameDroppingShaderProgram;->framesReceived:I

    const/4 v1, 0x1

    add-int/2addr v0, v1

    iput v0, p0, Landroidx/media3/effect/DefaultFrameDroppingShaderProgram;->framesReceived:I

    if-ne v0, v1, :cond_1d

    .line 78
    invoke-direct {p0, p1, p2, p3, p4}, Landroidx/media3/effect/DefaultFrameDroppingShaderProgram;->copyTextureToPreviousFrame(Landroidx/media3/common/GlObjectsProvider;Landroidx/media3/common/GlTextureInfo;J)V

    .line 79
    invoke-direct {p0, p1}, Landroidx/media3/effect/DefaultFrameDroppingShaderProgram;->queuePreviousFrame(Landroidx/media3/common/GlObjectsProvider;)V

    .line 80
    invoke-virtual {p0}, Landroidx/media3/effect/DefaultFrameDroppingShaderProgram;->getInputListener()Landroidx/media3/effect/GlShaderProgram$InputListener;

    move-result-object p1

    invoke-interface {p1, p2}, Landroidx/media3/effect/GlShaderProgram$InputListener;->onInputFrameProcessed(Landroidx/media3/common/GlTextureInfo;)V

    .line 81
    invoke-virtual {p0}, Landroidx/media3/effect/DefaultFrameDroppingShaderProgram;->getInputListener()Landroidx/media3/effect/GlShaderProgram$InputListener;

    move-result-object p1

    invoke-interface {p1}, Landroidx/media3/effect/GlShaderProgram$InputListener;->onReadyToAcceptInputFrame()V

    return-void

    .line 85
    :cond_1d
    invoke-direct {p0, p3, p4}, Landroidx/media3/effect/DefaultFrameDroppingShaderProgram;->shouldQueuePreviousFrame(J)Z

    move-result v0

    if-eqz v0, :cond_26

    .line 86
    invoke-direct {p0, p1}, Landroidx/media3/effect/DefaultFrameDroppingShaderProgram;->queuePreviousFrame(Landroidx/media3/common/GlObjectsProvider;)V

    .line 89
    :cond_26
    invoke-direct {p0, p1, p2, p3, p4}, Landroidx/media3/effect/DefaultFrameDroppingShaderProgram;->copyTextureToPreviousFrame(Landroidx/media3/common/GlObjectsProvider;Landroidx/media3/common/GlTextureInfo;J)V

    .line 90
    invoke-virtual {p0}, Landroidx/media3/effect/DefaultFrameDroppingShaderProgram;->getInputListener()Landroidx/media3/effect/GlShaderProgram$InputListener;

    move-result-object p1

    invoke-interface {p1, p2}, Landroidx/media3/effect/GlShaderProgram$InputListener;->onInputFrameProcessed(Landroidx/media3/common/GlTextureInfo;)V

    .line 91
    iget-object p1, p0, Landroidx/media3/effect/DefaultFrameDroppingShaderProgram;->outputTexturePool:Landroidx/media3/effect/TexturePool;

    invoke-virtual {p1}, Landroidx/media3/effect/TexturePool;->freeTextureCount()I

    move-result p1

    if-lez p1, :cond_3f

    .line 92
    invoke-virtual {p0}, Landroidx/media3/effect/DefaultFrameDroppingShaderProgram;->getInputListener()Landroidx/media3/effect/GlShaderProgram$InputListener;

    move-result-object p1

    invoke-interface {p1}, Landroidx/media3/effect/GlShaderProgram$InputListener;->onReadyToAcceptInputFrame()V

    :cond_3f
    return-void
.end method

.method public release()V
    .registers 3
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Landroidx/media3/common/VideoFrameProcessingException;
        }
    .end annotation

    .line 110
    invoke-super {p0}, Landroidx/media3/effect/FrameCacheGlShaderProgram;->release()V

    .line 112
    :try_start_3
    iget-object v0, p0, Landroidx/media3/effect/DefaultFrameDroppingShaderProgram;->previousTexture:Landroidx/media3/common/GlTextureInfo;

    if-eqz v0, :cond_a

    .line 113
    invoke-virtual {v0}, Landroidx/media3/common/GlTextureInfo;->release()V
    :try_end_a
    .catch Landroidx/media3/common/util/GlUtil$GlException; {:try_start_3 .. :try_end_a} :catch_b

    :cond_a
    return-void

    :catch_b
    move-exception v0

    .line 116
    new-instance v1, Landroidx/media3/common/VideoFrameProcessingException;

    invoke-direct {v1, v0}, Landroidx/media3/common/VideoFrameProcessingException;-><init>(Ljava/lang/Throwable;)V

    throw v1
.end method

.method public signalEndOfCurrentInputStream()V
    .registers 1

    .line 98
    invoke-super {p0}, Landroidx/media3/effect/FrameCacheGlShaderProgram;->signalEndOfCurrentInputStream()V

    .line 99
    invoke-direct {p0}, Landroidx/media3/effect/DefaultFrameDroppingShaderProgram;->reset()V

    return-void
.end method
