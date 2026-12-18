.class final Landroidx/media3/effect/ExternalTextureManager;
.super Landroidx/media3/effect/TextureManager;
.source "ExternalTextureManager.java"


# static fields
.field private static final ADDITIONAL_CANDIDATE_BUFFER_SIZE_GUESSES:[I

.field private static final EPSILON:F = 1.0E-9f

.field private static final SURFACE_TEXTURE_TIMEOUT_MS:J

.field private static final TAG:Ljava/lang/String; = "ExtTexMgr"

.field private static final TIMER_THREAD_NAME:Ljava/lang/String; = "ExtTexMgr:Timer"

.field private static final TRANSFORMATION_MATRIX_EXPECTED_ZERO_INDICES:[I


# instance fields
.field private availableFrameCount:I

.field private currentFrame:Landroidx/media3/common/FrameInfo;

.field private currentInputStreamEnded:Z

.field private final experimentalAdjustSurfaceTextureTransformationMatrix:Z

.field private externalShaderProgram:Landroidx/media3/effect/ExternalShaderProgram;

.field private externalShaderProgramInputCapacity:I

.field private final externalTexId:I

.field private forceSignalEndOfStreamFuture:Ljava/util/concurrent/Future;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/concurrent/Future<",
            "*>;"
        }
    .end annotation
.end field

.field private final glObjectsProvider:Landroidx/media3/common/GlObjectsProvider;

.field private lastRegisteredFrame:Landroidx/media3/common/FrameInfo;

.field private final pendingFrames:Ljava/util/Queue;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/Queue<",
            "Landroidx/media3/common/FrameInfo;",
            ">;"
        }
    .end annotation
.end field

.field private volatile releaseAllFramesException:Ljava/lang/RuntimeException;

.field private releaseAllFramesLatch:Ljava/util/concurrent/CountDownLatch;

.field private repeatLastRegisteredFrame:Z

.field private final scheduledExecutorService:Ljava/util/concurrent/ScheduledExecutorService;

.field private volatile shouldRejectIncomingFrames:Z

.field private final surface:Landroid/view/Surface;

.field private final surfaceTexture:Landroid/graphics/SurfaceTexture;

.field private final textureTransformMatrix:[F


# direct methods
.method public static synthetic $r8$lambda$daS_IgoJCW5LtHDQQdUHycCOIhc(Landroidx/media3/effect/ExternalTextureManager;)V
    .registers 1

    invoke-direct {p0}, Landroidx/media3/effect/ExternalTextureManager;->forceSignalEndOfStream()V

    return-void
.end method

.method static constructor <clinit>()V
    .registers 2

    const/16 v0, 0x8

    .line 57
    new-array v0, v0, [I

    fill-array-data v0, :array_22

    sput-object v0, Landroidx/media3/effect/ExternalTextureManager;->TRANSFORMATION_MATRIX_EXPECTED_ZERO_INDICES:[I

    const/16 v0, 0x780

    const/16 v1, 0x440

    .line 63
    filled-new-array {v0, v1}, [I

    move-result-object v0

    sput-object v0, Landroidx/media3/effect/ExternalTextureManager;->ADDITIONAL_CANDIDATE_BUFFER_SIZE_GUESSES:[I

    .line 78
    invoke-static {}, Landroidx/media3/common/util/Util;->isRunningOnEmulator()Z

    move-result v0

    if-eqz v0, :cond_1c

    const-wide/16 v0, 0x4e20

    goto :goto_1e

    :cond_1c
    const-wide/16 v0, 0x1f4

    :goto_1e
    sput-wide v0, Landroidx/media3/effect/ExternalTextureManager;->SURFACE_TEXTURE_TIMEOUT_MS:J

    return-void

    nop

    :array_22
    .array-data 4
        0x2
        0x3
        0x6
        0x7
        0x8
        0x9
        0xb
        0xe
    .end array-data
.end method

.method public constructor <init>(Landroidx/media3/common/GlObjectsProvider;Landroidx/media3/effect/VideoFrameProcessingTaskExecutor;ZZ)V
    .registers 5
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Landroidx/media3/common/VideoFrameProcessingException;
        }
    .end annotation

    .line 130
    invoke-direct {p0, p2}, Landroidx/media3/effect/TextureManager;-><init>(Landroidx/media3/effect/VideoFrameProcessingTaskExecutor;)V

    .line 131
    iput-object p1, p0, Landroidx/media3/effect/ExternalTextureManager;->glObjectsProvider:Landroidx/media3/common/GlObjectsProvider;

    .line 132
    iput-boolean p3, p0, Landroidx/media3/effect/ExternalTextureManager;->repeatLastRegisteredFrame:Z

    .line 133
    iput-boolean p4, p0, Landroidx/media3/effect/ExternalTextureManager;->experimentalAdjustSurfaceTextureTransformationMatrix:Z

    .line 136
    :try_start_9
    invoke-static {}, Landroidx/media3/common/util/GlUtil;->createExternalTexture()I

    move-result p1

    iput p1, p0, Landroidx/media3/effect/ExternalTextureManager;->externalTexId:I
    :try_end_f
    .catch Landroidx/media3/common/util/GlUtil$GlException; {:try_start_9 .. :try_end_f} :catch_3b

    .line 140
    new-instance p3, Landroid/graphics/SurfaceTexture;

    invoke-direct {p3, p1}, Landroid/graphics/SurfaceTexture;-><init>(I)V

    iput-object p3, p0, Landroidx/media3/effect/ExternalTextureManager;->surfaceTexture:Landroid/graphics/SurfaceTexture;

    const/16 p1, 0x10

    .line 141
    new-array p1, p1, [F

    iput-object p1, p0, Landroidx/media3/effect/ExternalTextureManager;->textureTransformMatrix:[F

    .line 142
    new-instance p1, Ljava/util/concurrent/ConcurrentLinkedQueue;

    invoke-direct {p1}, Ljava/util/concurrent/ConcurrentLinkedQueue;-><init>()V

    iput-object p1, p0, Landroidx/media3/effect/ExternalTextureManager;->pendingFrames:Ljava/util/Queue;

    .line 143
    const-string p1, "ExtTexMgr:Timer"

    invoke-static {p1}, Landroidx/media3/common/util/Util;->newSingleThreadScheduledExecutor(Ljava/lang/String;)Ljava/util/concurrent/ScheduledExecutorService;

    move-result-object p1

    iput-object p1, p0, Landroidx/media3/effect/ExternalTextureManager;->scheduledExecutorService:Ljava/util/concurrent/ScheduledExecutorService;

    .line 144
    new-instance p1, Landroidx/media3/effect/ExternalTextureManager$$ExternalSyntheticLambda3;

    invoke-direct {p1, p0, p2}, Landroidx/media3/effect/ExternalTextureManager$$ExternalSyntheticLambda3;-><init>(Landroidx/media3/effect/ExternalTextureManager;Landroidx/media3/effect/VideoFrameProcessingTaskExecutor;)V

    invoke-virtual {p3, p1}, Landroid/graphics/SurfaceTexture;->setOnFrameAvailableListener(Landroid/graphics/SurfaceTexture$OnFrameAvailableListener;)V

    .line 171
    new-instance p1, Landroid/view/Surface;

    invoke-direct {p1, p3}, Landroid/view/Surface;-><init>(Landroid/graphics/SurfaceTexture;)V

    iput-object p1, p0, Landroidx/media3/effect/ExternalTextureManager;->surface:Landroid/view/Surface;

    return-void

    :catch_3b
    move-exception p1

    .line 138
    new-instance p2, Landroidx/media3/common/VideoFrameProcessingException;

    invoke-direct {p2, p1}, Landroidx/media3/common/VideoFrameProcessingException;-><init>(Ljava/lang/Throwable;)V

    throw p2
.end method

.method private cancelForceSignalEndOfStreamTimer()V
    .registers 3

    .line 347
    iget-object v0, p0, Landroidx/media3/effect/ExternalTextureManager;->forceSignalEndOfStreamFuture:Ljava/util/concurrent/Future;

    if-eqz v0, :cond_8

    const/4 v1, 0x0

    .line 348
    invoke-interface {v0, v1}, Ljava/util/concurrent/Future;->cancel(Z)Z

    :cond_8
    const/4 v0, 0x0

    .line 350
    iput-object v0, p0, Landroidx/media3/effect/ExternalTextureManager;->forceSignalEndOfStreamFuture:Ljava/util/concurrent/Future;

    return-void
.end method

.method private forceSignalEndOfStream()V
    .registers 4

    .line 354
    iget v0, p0, Landroidx/media3/effect/ExternalTextureManager;->availableFrameCount:I

    iget-object v1, p0, Landroidx/media3/effect/ExternalTextureManager;->pendingFrames:Ljava/util/Queue;

    invoke-interface {v1}, Ljava/util/Queue;->size()I

    move-result v1

    if-ne v0, v1, :cond_b

    return-void

    .line 358
    :cond_b
    iget-object v0, p0, Landroidx/media3/effect/ExternalTextureManager;->pendingFrames:Ljava/util/Queue;

    .line 362
    invoke-interface {v0}, Ljava/util/Queue;->size()I

    move-result v0

    invoke-static {v0}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v0

    sget-wide v1, Landroidx/media3/effect/ExternalTextureManager;->SURFACE_TEXTURE_TIMEOUT_MS:J

    invoke-static {v1, v2}, Ljava/lang/Long;->valueOf(J)Ljava/lang/Long;

    move-result-object v1

    iget v2, p0, Landroidx/media3/effect/ExternalTextureManager;->availableFrameCount:I

    invoke-static {v2}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v2

    filled-new-array {v0, v1, v2}, [Ljava/lang/Object;

    move-result-object v0

    .line 360
    const-string v1, "Forcing EOS after missing %d frames for %d ms, with available frame count: %d"

    invoke-static {v1, v0}, Landroidx/media3/common/util/Util;->formatInvariant(Ljava/lang/String;[Ljava/lang/Object;)Ljava/lang/String;

    move-result-object v0

    .line 358
    const-string v1, "ExtTexMgr"

    invoke-static {v1, v0}, Landroidx/media3/common/util/Log;->w(Ljava/lang/String;Ljava/lang/String;)V

    const/4 v0, 0x0

    .line 364
    iput-boolean v0, p0, Landroidx/media3/effect/ExternalTextureManager;->currentInputStreamEnded:Z

    const/4 v0, 0x0

    .line 365
    iput-object v0, p0, Landroidx/media3/effect/ExternalTextureManager;->currentFrame:Landroidx/media3/common/FrameInfo;

    const/4 v0, 0x1

    .line 366
    iput-boolean v0, p0, Landroidx/media3/effect/ExternalTextureManager;->shouldRejectIncomingFrames:Z

    .line 372
    invoke-direct {p0}, Landroidx/media3/effect/ExternalTextureManager;->removeAllSurfaceTextureFrames()V

    .line 373
    iget-object v0, p0, Landroidx/media3/effect/ExternalTextureManager;->pendingFrames:Ljava/util/Queue;

    invoke-interface {v0}, Ljava/util/Queue;->clear()V

    .line 374
    invoke-virtual {p0}, Landroidx/media3/effect/ExternalTextureManager;->signalEndOfCurrentInputStream()V

    return-void
.end method

.method private static guessScaleWithoutSurfaceTextureTrim(FI)F
    .registers 9

    const/4 v0, 0x2

    move v1, p1

    :goto_2
    const/16 v2, 0x100

    if-gt v0, v2, :cond_1c

    add-int v2, p1, v0

    add-int/lit8 v2, v2, -0x1

    .line 564
    div-int/2addr v2, v0

    mul-int/2addr v2, v0

    .line 565
    invoke-static {v2, p0, p1}, Landroidx/media3/effect/ExternalTextureManager;->scoreForCandidateBufferSize(IFI)F

    move-result v3

    .line 566
    invoke-static {v1, p0, p1}, Landroidx/media3/effect/ExternalTextureManager;->scoreForCandidateBufferSize(IFI)F

    move-result v4

    cmpg-float v3, v3, v4

    if-gez v3, :cond_19

    move v1, v2

    :cond_19
    mul-int/lit8 v0, v0, 0x2

    goto :goto_2

    .line 571
    :cond_1c
    sget-object v0, Landroidx/media3/effect/ExternalTextureManager;->ADDITIONAL_CANDIDATE_BUFFER_SIZE_GUESSES:[I

    array-length v2, v0

    const/4 v3, 0x0

    :goto_20
    if-ge v3, v2, :cond_37

    aget v4, v0, v3

    if-ge v4, p1, :cond_27

    goto :goto_34

    .line 575
    :cond_27
    invoke-static {v4, p0, p1}, Landroidx/media3/effect/ExternalTextureManager;->scoreForCandidateBufferSize(IFI)F

    move-result v5

    .line 576
    invoke-static {v1, p0, p1}, Landroidx/media3/effect/ExternalTextureManager;->scoreForCandidateBufferSize(IFI)F

    move-result v6

    cmpg-float v5, v5, v6

    if-gez v5, :cond_34

    move v1, v4

    :cond_34
    :goto_34
    add-int/lit8 v3, v3, 0x1

    goto :goto_20

    .line 581
    :cond_37
    invoke-static {v1, p0, p1}, Landroidx/media3/effect/ExternalTextureManager;->scoreForCandidateBufferSize(IFI)F

    move-result v0

    const v2, 0x3089705f    # 1.0E-9f

    cmpl-float v0, v0, v2

    if-lez v0, :cond_43

    return p0

    :cond_43
    int-to-float p0, p1

    int-to-float p1, v1

    div-float/2addr p0, p1

    return p0
.end method

.method private maybeQueueFrameToExternalShaderProgram()V
    .registers 12

    .line 389
    iget v0, p0, Landroidx/media3/effect/ExternalTextureManager;->externalShaderProgramInputCapacity:I

    if-eqz v0, :cond_91

    iget v0, p0, Landroidx/media3/effect/ExternalTextureManager;->availableFrameCount:I

    if-eqz v0, :cond_91

    iget-object v0, p0, Landroidx/media3/effect/ExternalTextureManager;->currentFrame:Landroidx/media3/common/FrameInfo;

    if-eqz v0, :cond_e

    goto/16 :goto_91

    .line 395
    :cond_e
    iget-object v0, p0, Landroidx/media3/effect/ExternalTextureManager;->surfaceTexture:Landroid/graphics/SurfaceTexture;

    invoke-virtual {v0}, Landroid/graphics/SurfaceTexture;->updateTexImage()V

    .line 396
    iget v0, p0, Landroidx/media3/effect/ExternalTextureManager;->availableFrameCount:I

    add-int/lit8 v0, v0, -0x1

    iput v0, p0, Landroidx/media3/effect/ExternalTextureManager;->availableFrameCount:I

    .line 399
    iget-boolean v0, p0, Landroidx/media3/effect/ExternalTextureManager;->repeatLastRegisteredFrame:Z

    if-eqz v0, :cond_24

    iget-object v0, p0, Landroidx/media3/effect/ExternalTextureManager;->lastRegisteredFrame:Landroidx/media3/common/FrameInfo;

    invoke-static {v0}, Landroidx/media3/common/util/Assertions;->checkNotNull(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v0

    goto :goto_2a

    :cond_24
    iget-object v0, p0, Landroidx/media3/effect/ExternalTextureManager;->pendingFrames:Ljava/util/Queue;

    invoke-interface {v0}, Ljava/util/Queue;->element()Ljava/lang/Object;

    move-result-object v0

    :goto_2a
    check-cast v0, Landroidx/media3/common/FrameInfo;

    .line 400
    iput-object v0, p0, Landroidx/media3/effect/ExternalTextureManager;->currentFrame:Landroidx/media3/common/FrameInfo;

    .line 402
    iget v1, p0, Landroidx/media3/effect/ExternalTextureManager;->externalShaderProgramInputCapacity:I

    add-int/lit8 v1, v1, -0x1

    iput v1, p0, Landroidx/media3/effect/ExternalTextureManager;->externalShaderProgramInputCapacity:I

    .line 403
    iget-object v1, p0, Landroidx/media3/effect/ExternalTextureManager;->surfaceTexture:Landroid/graphics/SurfaceTexture;

    iget-object v2, p0, Landroidx/media3/effect/ExternalTextureManager;->textureTransformMatrix:[F

    invoke-virtual {v1, v2}, Landroid/graphics/SurfaceTexture;->getTransformMatrix([F)V

    .line 404
    iget-object v1, p0, Landroidx/media3/effect/ExternalTextureManager;->surfaceTexture:Landroid/graphics/SurfaceTexture;

    invoke-virtual {v1}, Landroid/graphics/SurfaceTexture;->getTimestamp()J

    move-result-wide v1

    .line 405
    iget-wide v3, v0, Landroidx/media3/common/FrameInfo;->offsetToAddUs:J

    const-wide/16 v5, 0x3e8

    .line 407
    div-long/2addr v1, v5

    add-long/2addr v1, v3

    .line 408
    iget-boolean v3, p0, Landroidx/media3/effect/ExternalTextureManager;->experimentalAdjustSurfaceTextureTransformationMatrix:Z

    if-eqz v3, :cond_54

    .line 409
    iget-object v3, p0, Landroidx/media3/effect/ExternalTextureManager;->textureTransformMatrix:[F

    iget v4, v0, Landroidx/media3/common/FrameInfo;->width:I

    iget v5, v0, Landroidx/media3/common/FrameInfo;->height:I

    invoke-static {v3, v1, v2, v4, v5}, Landroidx/media3/effect/ExternalTextureManager;->removeSurfaceTextureScaleFromTransformMatrix([FJII)V

    .line 413
    :cond_54
    iget-object v3, p0, Landroidx/media3/effect/ExternalTextureManager;->externalShaderProgram:Landroidx/media3/effect/ExternalShaderProgram;

    invoke-static {v3}, Landroidx/media3/common/util/Assertions;->checkNotNull(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v3

    check-cast v3, Landroidx/media3/effect/ExternalShaderProgram;

    iget-object v4, p0, Landroidx/media3/effect/ExternalTextureManager;->textureTransformMatrix:[F

    invoke-interface {v3, v4}, Landroidx/media3/effect/ExternalShaderProgram;->setTextureTransformMatrix([F)V

    .line 414
    iget-object v3, p0, Landroidx/media3/effect/ExternalTextureManager;->externalShaderProgram:Landroidx/media3/effect/ExternalShaderProgram;

    invoke-static {v3}, Landroidx/media3/common/util/Assertions;->checkNotNull(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v3

    check-cast v3, Landroidx/media3/effect/ExternalShaderProgram;

    iget-object v4, p0, Landroidx/media3/effect/ExternalTextureManager;->glObjectsProvider:Landroidx/media3/common/GlObjectsProvider;

    new-instance v5, Landroidx/media3/common/GlTextureInfo;

    iget v6, p0, Landroidx/media3/effect/ExternalTextureManager;->externalTexId:I

    iget v9, v0, Landroidx/media3/common/FrameInfo;->width:I

    iget v10, v0, Landroidx/media3/common/FrameInfo;->height:I

    const/4 v7, -0x1

    const/4 v8, -0x1

    invoke-direct/range {v5 .. v10}, Landroidx/media3/common/GlTextureInfo;-><init>(IIIII)V

    .line 415
    invoke-interface {v3, v4, v5, v1, v2}, Landroidx/media3/effect/ExternalShaderProgram;->queueInputFrame(Landroidx/media3/common/GlObjectsProvider;Landroidx/media3/common/GlTextureInfo;J)V

    .line 424
    iget-boolean v0, p0, Landroidx/media3/effect/ExternalTextureManager;->repeatLastRegisteredFrame:Z

    if-nez v0, :cond_8a

    .line 425
    iget-object v0, p0, Landroidx/media3/effect/ExternalTextureManager;->pendingFrames:Ljava/util/Queue;

    invoke-interface {v0}, Ljava/util/Queue;->remove()Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Landroidx/media3/common/FrameInfo;

    invoke-static {v0}, Landroidx/media3/common/util/Assertions;->checkStateNotNull(Ljava/lang/Object;)Ljava/lang/Object;

    .line 427
    :cond_8a
    const-string v0, "VFP"

    const-string v3, "QueueFrame"

    invoke-static {v0, v3, v1, v2}, Landroidx/media3/effect/DebugTraceUtil;->logEvent(Ljava/lang/String;Ljava/lang/String;J)V

    :cond_91
    :goto_91
    return-void
.end method

.method private removeAllSurfaceTextureFrames()V
    .registers 2

    .line 378
    :goto_0
    iget v0, p0, Landroidx/media3/effect/ExternalTextureManager;->availableFrameCount:I

    if-lez v0, :cond_13

    add-int/lit8 v0, v0, -0x1

    .line 379
    iput v0, p0, Landroidx/media3/effect/ExternalTextureManager;->availableFrameCount:I

    .line 380
    iget-object v0, p0, Landroidx/media3/effect/ExternalTextureManager;->surfaceTexture:Landroid/graphics/SurfaceTexture;

    invoke-virtual {v0}, Landroid/graphics/SurfaceTexture;->updateTexImage()V

    .line 381
    iget-object v0, p0, Landroidx/media3/effect/ExternalTextureManager;->pendingFrames:Ljava/util/Queue;

    invoke-interface {v0}, Ljava/util/Queue;->remove()Ljava/lang/Object;

    goto :goto_0

    .line 383
    :cond_13
    iget-object v0, p0, Landroidx/media3/effect/ExternalTextureManager;->releaseAllFramesLatch:Ljava/util/concurrent/CountDownLatch;

    if-eqz v0, :cond_24

    iget-object v0, p0, Landroidx/media3/effect/ExternalTextureManager;->pendingFrames:Ljava/util/Queue;

    invoke-interface {v0}, Ljava/util/Queue;->isEmpty()Z

    move-result v0

    if-eqz v0, :cond_24

    .line 384
    iget-object v0, p0, Landroidx/media3/effect/ExternalTextureManager;->releaseAllFramesLatch:Ljava/util/concurrent/CountDownLatch;

    invoke-virtual {v0}, Ljava/util/concurrent/CountDownLatch;->countDown()V

    :cond_24
    return-void
.end method

.method private static removeSurfaceTextureScaleFromTransformMatrix([FJII)V
    .registers 28

    move-object/from16 v0, p0

    .line 449
    array-length v1, v0

    const/16 v2, 0x10

    const/4 v3, 0x1

    const/4 v4, 0x0

    if-eq v1, v2, :cond_b

    move v1, v3

    goto :goto_c

    :cond_b
    move v1, v4

    .line 450
    :goto_c
    sget-object v2, Landroidx/media3/effect/ExternalTextureManager;->TRANSFORMATION_MATRIX_EXPECTED_ZERO_INDICES:[I

    array-length v5, v2

    move v6, v4

    :goto_10
    const v7, 0x3089705f    # 1.0E-9f

    if-ge v6, v5, :cond_28

    aget v8, v2, v6

    .line 451
    aget v8, v0, v8

    invoke-static {v8}, Ljava/lang/Math;->abs(F)F

    move-result v8

    cmpl-float v7, v8, v7

    if-lez v7, :cond_23

    move v7, v3

    goto :goto_24

    :cond_23
    move v7, v4

    :goto_24
    or-int/2addr v1, v7

    add-int/lit8 v6, v6, 0x1

    goto :goto_10

    :cond_28
    const/16 v2, 0xa

    .line 453
    aget v2, v0, v2

    const/high16 v5, 0x3f800000    # 1.0f

    sub-float/2addr v2, v5

    invoke-static {v2}, Ljava/lang/Math;->abs(F)F

    move-result v2

    cmpl-float v2, v2, v7

    if-lez v2, :cond_39

    move v2, v3

    goto :goto_3a

    :cond_39
    move v2, v4

    :goto_3a
    or-int/2addr v1, v2

    const/16 v2, 0xf

    .line 454
    aget v2, v0, v2

    sub-float/2addr v2, v5

    invoke-static {v2}, Ljava/lang/Math;->abs(F)F

    move-result v2

    cmpl-float v2, v2, v7

    if-lez v2, :cond_4a

    move v2, v3

    goto :goto_4b

    :cond_4a
    move v2, v4

    :goto_4b
    or-int/2addr v1, v2

    .line 460
    aget v2, v0, v4

    invoke-static {v2}, Ljava/lang/Math;->abs(F)F

    move-result v2

    cmpl-float v2, v2, v7

    const/16 v6, 0xd

    const/16 v8, 0xc

    const/4 v9, 0x4

    const/4 v10, 0x5

    if-lez v2, :cond_85

    aget v2, v0, v10

    invoke-static {v2}, Ljava/lang/Math;->abs(F)F

    move-result v2

    cmpl-float v2, v2, v7

    if-lez v2, :cond_85

    .line 466
    aget v2, v0, v3

    invoke-static {v2}, Ljava/lang/Math;->abs(F)F

    move-result v2

    cmpl-float v2, v2, v7

    if-lez v2, :cond_72

    move v2, v3

    goto :goto_73

    :cond_72
    move v2, v4

    :goto_73
    or-int/2addr v1, v2

    .line 467
    aget v2, v0, v9

    invoke-static {v2}, Ljava/lang/Math;->abs(F)F

    move-result v2

    cmpl-float v2, v2, v7

    if-lez v2, :cond_7f

    goto :goto_80

    :cond_7f
    move v3, v4

    :goto_80
    or-int/2addr v3, v1

    move v1, v6

    move v9, v10

    move v6, v4

    goto :goto_c1

    .line 468
    :cond_85
    aget v2, v0, v3

    invoke-static {v2}, Ljava/lang/Math;->abs(F)F

    move-result v2

    cmpl-float v2, v2, v7

    if-lez v2, :cond_bd

    aget v2, v0, v9

    .line 469
    invoke-static {v2}, Ljava/lang/Math;->abs(F)F

    move-result v2

    cmpl-float v2, v2, v7

    if-lez v2, :cond_bd

    .line 475
    aget v2, v0, v4

    invoke-static {v2}, Ljava/lang/Math;->abs(F)F

    move-result v2

    cmpl-float v2, v2, v7

    if-lez v2, :cond_a5

    move v2, v3

    goto :goto_a6

    :cond_a5
    move v2, v4

    :goto_a6
    or-int/2addr v1, v2

    .line 476
    aget v2, v0, v10

    invoke-static {v2}, Ljava/lang/Math;->abs(F)F

    move-result v2

    cmpl-float v2, v2, v7

    if-lez v2, :cond_b3

    move v2, v3

    goto :goto_b4

    :cond_b3
    move v2, v4

    :goto_b4
    or-int/2addr v1, v2

    move/from16 v22, v3

    move v3, v1

    move v1, v8

    move v8, v6

    move/from16 v6, v22

    goto :goto_c1

    :cond_bd
    const/4 v6, -0x1

    move v1, v6

    move v8, v1

    move v9, v8

    :goto_c1
    if-eqz v3, :cond_d1

    .line 481
    const-string v14, "Unable to apply SurfaceTexture fix"

    new-array v15, v4, [Ljava/lang/Object;

    const-string v10, "ExternalTextureManager"

    const-string v11, "SurfaceTextureTransformFix"

    move-wide/from16 v12, p1

    invoke-static/range {v10 .. v15}, Landroidx/media3/effect/DebugTraceUtil;->logEvent(Ljava/lang/String;Ljava/lang/String;JLjava/lang/String;[Ljava/lang/Object;)V

    return-void

    .line 488
    :cond_d1
    aget v2, v0, v6

    .line 489
    aget v3, v0, v8

    .line 490
    invoke-static {v2}, Ljava/lang/Math;->abs(F)F

    move-result v10

    add-float/2addr v10, v7

    cmpg-float v10, v10, v5

    const/high16 v11, 0x3f000000    # 0.5f

    if-gez v10, :cond_104

    .line 496
    invoke-static {v2}, Ljava/lang/Math;->abs(F)F

    move-result v10

    move/from16 v12, p3

    invoke-static {v10, v12}, Landroidx/media3/effect/ExternalTextureManager;->guessScaleWithoutSurfaceTextureTrim(FI)F

    move-result v10

    .line 495
    invoke-static {v10, v2}, Ljava/lang/Math;->copySign(FF)F

    move-result v10

    sub-float/2addr v2, v10

    mul-float/2addr v2, v11

    add-float/2addr v2, v3

    .line 498
    const-string v20, "Width scale adjusted."

    new-array v3, v4, [Ljava/lang/Object;

    const-string v16, "ExternalTextureManager"

    const-string v17, "SurfaceTextureTransformFix"

    move-wide/from16 v18, p1

    move-object/from16 v21, v3

    invoke-static/range {v16 .. v21}, Landroidx/media3/effect/DebugTraceUtil;->logEvent(Ljava/lang/String;Ljava/lang/String;JLjava/lang/String;[Ljava/lang/Object;)V

    .line 503
    aput v10, v0, v6

    .line 505
    aput v2, v0, v8

    .line 508
    :cond_104
    aget v2, v0, v9

    .line 509
    aget v3, v0, v1

    .line 510
    invoke-static {v2}, Ljava/lang/Math;->abs(F)F

    move-result v6

    add-float/2addr v6, v7

    cmpg-float v5, v6, v5

    if-gez v5, :cond_134

    .line 516
    invoke-static {v2}, Ljava/lang/Math;->abs(F)F

    move-result v5

    move/from16 v6, p4

    invoke-static {v5, v6}, Landroidx/media3/effect/ExternalTextureManager;->guessScaleWithoutSurfaceTextureTrim(FI)F

    move-result v5

    .line 515
    invoke-static {v5, v2}, Ljava/lang/Math;->copySign(FF)F

    move-result v8

    sub-float/2addr v2, v8

    mul-float/2addr v2, v11

    add-float v10, v2, v3

    .line 519
    const-string v6, "Height scale adjusted."

    new-array v7, v4, [Ljava/lang/Object;

    const-string v2, "ExternalTextureManager"

    const-string v3, "SurfaceTextureTransformFix"

    move-wide/from16 v4, p1

    invoke-static/range {v2 .. v7}, Landroidx/media3/effect/DebugTraceUtil;->logEvent(Ljava/lang/String;Ljava/lang/String;JLjava/lang/String;[Ljava/lang/Object;)V

    .line 524
    aput v8, v0, v9

    .line 526
    aput v10, v0, v1

    :cond_134
    return-void
.end method

.method private restartForceSignalEndOfStreamTimer()V
    .registers 6

    .line 338
    invoke-direct {p0}, Landroidx/media3/effect/ExternalTextureManager;->cancelForceSignalEndOfStreamTimer()V

    .line 339
    iget-object v0, p0, Landroidx/media3/effect/ExternalTextureManager;->scheduledExecutorService:Ljava/util/concurrent/ScheduledExecutorService;

    new-instance v1, Landroidx/media3/effect/ExternalTextureManager$$ExternalSyntheticLambda4;

    invoke-direct {v1, p0}, Landroidx/media3/effect/ExternalTextureManager$$ExternalSyntheticLambda4;-><init>(Landroidx/media3/effect/ExternalTextureManager;)V

    sget-wide v2, Landroidx/media3/effect/ExternalTextureManager;->SURFACE_TEXTURE_TIMEOUT_MS:J

    sget-object v4, Ljava/util/concurrent/TimeUnit;->MILLISECONDS:Ljava/util/concurrent/TimeUnit;

    .line 340
    invoke-interface {v0, v1, v2, v3, v4}, Ljava/util/concurrent/ScheduledExecutorService;->schedule(Ljava/lang/Runnable;JLjava/util/concurrent/TimeUnit;)Ljava/util/concurrent/ScheduledFuture;

    move-result-object v0

    iput-object v0, p0, Landroidx/media3/effect/ExternalTextureManager;->forceSignalEndOfStreamFuture:Ljava/util/concurrent/Future;

    return-void
.end method

.method private static scoreForCandidateBufferSize(IFI)F
    .registers 7

    const/high16 v0, 0x3f800000    # 1.0f

    const/4 v1, 0x0

    :goto_3
    const/4 v2, 0x2

    if-gt v1, v2, :cond_1b

    int-to-float v2, p2

    int-to-float v3, v1

    sub-float/2addr v2, v3

    int-to-float v3, p0

    div-float/2addr v2, v3

    sub-float/2addr v2, p1

    .line 594
    invoke-static {v2}, Ljava/lang/Math;->abs(F)F

    move-result v3

    cmpg-float v3, v3, v0

    if-gez v3, :cond_18

    .line 595
    invoke-static {v2}, Ljava/lang/Math;->abs(F)F

    move-result v0

    :cond_18
    add-int/lit8 v1, v1, 0x1

    goto :goto_3

    :cond_1b
    return v0
.end method


# virtual methods
.method public dropIncomingRegisteredFrames()V
    .registers 2

    const/4 v0, 0x1

    .line 301
    iput-boolean v0, p0, Landroidx/media3/effect/ExternalTextureManager;->shouldRejectIncomingFrames:Z

    return-void
.end method

.method protected flush()V
    .registers 3
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Landroidx/media3/common/VideoFrameProcessingException;
        }
    .end annotation

    const/4 v0, 0x0

    .line 292
    iput v0, p0, Landroidx/media3/effect/ExternalTextureManager;->externalShaderProgramInputCapacity:I

    const/4 v0, 0x0

    .line 293
    iput-object v0, p0, Landroidx/media3/effect/ExternalTextureManager;->currentFrame:Landroidx/media3/common/FrameInfo;

    .line 294
    iget-object v1, p0, Landroidx/media3/effect/ExternalTextureManager;->pendingFrames:Ljava/util/Queue;

    invoke-interface {v1}, Ljava/util/Queue;->clear()V

    .line 295
    iput-object v0, p0, Landroidx/media3/effect/ExternalTextureManager;->lastRegisteredFrame:Landroidx/media3/common/FrameInfo;

    .line 296
    invoke-super {p0}, Landroidx/media3/effect/TextureManager;->flush()V

    return-void
.end method

.method public getInputSurface()Landroid/view/Surface;
    .registers 2

    .line 196
    iget-object v0, p0, Landroidx/media3/effect/ExternalTextureManager;->surface:Landroid/view/Surface;

    return-object v0
.end method

.method public getPendingFrameCount()I
    .registers 2

    .line 264
    iget-object v0, p0, Landroidx/media3/effect/ExternalTextureManager;->pendingFrames:Ljava/util/Queue;

    invoke-interface {v0}, Ljava/util/Queue;->size()I

    move-result v0

    return v0
.end method

.method synthetic lambda$new$0$androidx-media3-effect-ExternalTextureManager()V
    .registers 6
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Landroidx/media3/common/VideoFrameProcessingException;,
            Landroidx/media3/common/util/GlUtil$GlException;
        }
    .end annotation

    .line 148
    const-string v0, "SurfaceTextureInput"

    const-wide v1, -0x7fffffffffffffffL    # -4.9E-324

    const-string v3, "VFP"

    invoke-static {v3, v0, v1, v2}, Landroidx/media3/effect/DebugTraceUtil;->logEvent(Ljava/lang/String;Ljava/lang/String;J)V

    .line 149
    iget-boolean v0, p0, Landroidx/media3/effect/ExternalTextureManager;->shouldRejectIncomingFrames:Z

    if-eqz v0, :cond_49

    .line 150
    iget-object v0, p0, Landroidx/media3/effect/ExternalTextureManager;->surfaceTexture:Landroid/graphics/SurfaceTexture;

    invoke-virtual {v0}, Landroid/graphics/SurfaceTexture;->updateTexImage()V

    .line 151
    iget-object v0, p0, Landroidx/media3/effect/ExternalTextureManager;->pendingFrames:Ljava/util/Queue;

    invoke-interface {v0}, Ljava/util/Queue;->poll()Ljava/lang/Object;

    .line 152
    iget-object v0, p0, Landroidx/media3/effect/ExternalTextureManager;->releaseAllFramesLatch:Ljava/util/concurrent/CountDownLatch;

    if-eqz v0, :cond_2b

    iget-object v0, p0, Landroidx/media3/effect/ExternalTextureManager;->pendingFrames:Ljava/util/Queue;

    invoke-interface {v0}, Ljava/util/Queue;->isEmpty()Z

    move-result v0

    if-eqz v0, :cond_2b

    .line 153
    iget-object v0, p0, Landroidx/media3/effect/ExternalTextureManager;->releaseAllFramesLatch:Ljava/util/concurrent/CountDownLatch;

    invoke-virtual {v0}, Ljava/util/concurrent/CountDownLatch;->countDown()V

    .line 155
    :cond_2b
    new-instance v0, Ljava/lang/StringBuilder;

    const-string v1, "Dropping frame received on SurfaceTexture: "

    invoke-direct {v0, v1}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    iget-object v1, p0, Landroidx/media3/effect/ExternalTextureManager;->surfaceTexture:Landroid/graphics/SurfaceTexture;

    .line 158
    invoke-virtual {v1}, Landroid/graphics/SurfaceTexture;->getTimestamp()J

    move-result-wide v1

    const-wide/16 v3, 0x3e8

    div-long/2addr v1, v3

    invoke-virtual {v0, v1, v2}, Ljava/lang/StringBuilder;->append(J)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    .line 155
    const-string v1, "ExtTexMgr"

    invoke-static {v1, v0}, Landroidx/media3/common/util/Log;->w(Ljava/lang/String;Ljava/lang/String;)V

    return-void

    .line 162
    :cond_49
    iget-boolean v0, p0, Landroidx/media3/effect/ExternalTextureManager;->currentInputStreamEnded:Z

    if-eqz v0, :cond_50

    .line 163
    invoke-direct {p0}, Landroidx/media3/effect/ExternalTextureManager;->restartForceSignalEndOfStreamTimer()V

    .line 165
    :cond_50
    iget v0, p0, Landroidx/media3/effect/ExternalTextureManager;->availableFrameCount:I

    add-int/lit8 v0, v0, 0x1

    iput v0, p0, Landroidx/media3/effect/ExternalTextureManager;->availableFrameCount:I

    .line 166
    invoke-direct {p0}, Landroidx/media3/effect/ExternalTextureManager;->maybeQueueFrameToExternalShaderProgram()V

    return-void
.end method

.method synthetic lambda$new$1$androidx-media3-effect-ExternalTextureManager(Landroidx/media3/effect/VideoFrameProcessingTaskExecutor;Landroid/graphics/SurfaceTexture;)V
    .registers 4

    .line 146
    new-instance p2, Landroidx/media3/effect/ExternalTextureManager$$ExternalSyntheticLambda8;

    invoke-direct {p2, p0}, Landroidx/media3/effect/ExternalTextureManager$$ExternalSyntheticLambda8;-><init>(Landroidx/media3/effect/ExternalTextureManager;)V

    const/4 v0, 0x0

    invoke-virtual {p1, p2, v0}, Landroidx/media3/effect/VideoFrameProcessingTaskExecutor;->submit(Landroidx/media3/effect/VideoFrameProcessingTaskExecutor$Task;Z)V

    return-void
.end method

.method synthetic lambda$onInputFrameProcessed$4$androidx-media3-effect-ExternalTextureManager()V
    .registers 5
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Landroidx/media3/common/VideoFrameProcessingException;,
            Landroidx/media3/common/util/GlUtil$GlException;
        }
    .end annotation

    .line 0
    const/4 v0, 0x0

    .line 212
    iput-object v0, p0, Landroidx/media3/effect/ExternalTextureManager;->currentFrame:Landroidx/media3/common/FrameInfo;

    .line 213
    iget-boolean v0, p0, Landroidx/media3/effect/ExternalTextureManager;->currentInputStreamEnded:Z

    if-eqz v0, :cond_2a

    iget-object v0, p0, Landroidx/media3/effect/ExternalTextureManager;->pendingFrames:Ljava/util/Queue;

    invoke-interface {v0}, Ljava/util/Queue;->isEmpty()Z

    move-result v0

    if-eqz v0, :cond_2a

    const/4 v0, 0x0

    .line 215
    iput-boolean v0, p0, Landroidx/media3/effect/ExternalTextureManager;->currentInputStreamEnded:Z

    .line 216
    iget-object v0, p0, Landroidx/media3/effect/ExternalTextureManager;->externalShaderProgram:Landroidx/media3/effect/ExternalShaderProgram;

    invoke-static {v0}, Landroidx/media3/common/util/Assertions;->checkNotNull(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Landroidx/media3/effect/ExternalShaderProgram;

    invoke-interface {v0}, Landroidx/media3/effect/ExternalShaderProgram;->signalEndOfCurrentInputStream()V

    .line 217
    const-string v0, "SignalEOS"

    const-wide/high16 v1, -0x8000000000000000L

    const-string v3, "ExternalTextureManager"

    invoke-static {v3, v0, v1, v2}, Landroidx/media3/effect/DebugTraceUtil;->logEvent(Ljava/lang/String;Ljava/lang/String;J)V

    .line 219
    invoke-direct {p0}, Landroidx/media3/effect/ExternalTextureManager;->cancelForceSignalEndOfStreamTimer()V

    return-void

    .line 221
    :cond_2a
    invoke-direct {p0}, Landroidx/media3/effect/ExternalTextureManager;->maybeQueueFrameToExternalShaderProgram()V

    return-void
.end method

.method synthetic lambda$onReadyToAcceptInputFrame$3$androidx-media3-effect-ExternalTextureManager()V
    .registers 2
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Landroidx/media3/common/VideoFrameProcessingException;,
            Landroidx/media3/common/util/GlUtil$GlException;
        }
    .end annotation

    .line 203
    iget v0, p0, Landroidx/media3/effect/ExternalTextureManager;->externalShaderProgramInputCapacity:I

    add-int/lit8 v0, v0, 0x1

    iput v0, p0, Landroidx/media3/effect/ExternalTextureManager;->externalShaderProgramInputCapacity:I

    .line 204
    invoke-direct {p0}, Landroidx/media3/effect/ExternalTextureManager;->maybeQueueFrameToExternalShaderProgram()V

    return-void
.end method

.method synthetic lambda$registerInputFrame$5$androidx-media3-effect-ExternalTextureManager()V
    .registers 2
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Landroidx/media3/common/VideoFrameProcessingException;,
            Landroidx/media3/common/util/GlUtil$GlException;
        }
    .end annotation

    .line 0
    const/4 v0, 0x0

    .line 250
    iput-boolean v0, p0, Landroidx/media3/effect/ExternalTextureManager;->shouldRejectIncomingFrames:Z

    return-void
.end method

.method synthetic lambda$releaseAllRegisteredFrames$7$androidx-media3-effect-ExternalTextureManager()V
    .registers 4
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Landroidx/media3/common/VideoFrameProcessingException;,
            Landroidx/media3/common/util/GlUtil$GlException;
        }
    .end annotation

    .line 312
    :try_start_0
    invoke-direct {p0}, Landroidx/media3/effect/ExternalTextureManager;->removeAllSurfaceTextureFrames()V
    :try_end_3
    .catch Ljava/lang/RuntimeException; {:try_start_0 .. :try_end_3} :catch_4

    return-void

    :catch_4
    move-exception v0

    .line 314
    iput-object v0, p0, Landroidx/media3/effect/ExternalTextureManager;->releaseAllFramesException:Ljava/lang/RuntimeException;

    .line 315
    const-string v1, "ExtTexMgr"

    const-string v2, "Failed to remove texture frames"

    invoke-static {v1, v2, v0}, Landroidx/media3/common/util/Log;->e(Ljava/lang/String;Ljava/lang/String;Ljava/lang/Throwable;)V

    .line 316
    iget-object v0, p0, Landroidx/media3/effect/ExternalTextureManager;->releaseAllFramesLatch:Ljava/util/concurrent/CountDownLatch;

    if-eqz v0, :cond_17

    .line 317
    iget-object v0, p0, Landroidx/media3/effect/ExternalTextureManager;->releaseAllFramesLatch:Ljava/util/concurrent/CountDownLatch;

    invoke-virtual {v0}, Ljava/util/concurrent/CountDownLatch;->countDown()V

    :cond_17
    return-void
.end method

.method synthetic lambda$restartForceSignalEndOfStreamTimer$8$androidx-media3-effect-ExternalTextureManager()V
    .registers 3

    .line 341
    iget-object v0, p0, Landroidx/media3/effect/ExternalTextureManager;->videoFrameProcessingTaskExecutor:Landroidx/media3/effect/VideoFrameProcessingTaskExecutor;

    new-instance v1, Landroidx/media3/effect/ExternalTextureManager$$ExternalSyntheticLambda7;

    invoke-direct {v1, p0}, Landroidx/media3/effect/ExternalTextureManager$$ExternalSyntheticLambda7;-><init>(Landroidx/media3/effect/ExternalTextureManager;)V

    invoke-virtual {v0, v1}, Landroidx/media3/effect/VideoFrameProcessingTaskExecutor;->submit(Landroidx/media3/effect/VideoFrameProcessingTaskExecutor$Task;)V

    return-void
.end method

.method synthetic lambda$setSamplingGlShaderProgram$2$androidx-media3-effect-ExternalTextureManager(Landroidx/media3/effect/GlShaderProgram;)V
    .registers 3
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Landroidx/media3/common/VideoFrameProcessingException;,
            Landroidx/media3/common/util/GlUtil$GlException;
        }
    .end annotation

    .line 0
    const/4 v0, 0x0

    .line 184
    iput v0, p0, Landroidx/media3/effect/ExternalTextureManager;->externalShaderProgramInputCapacity:I

    .line 185
    check-cast p1, Landroidx/media3/effect/ExternalShaderProgram;

    iput-object p1, p0, Landroidx/media3/effect/ExternalTextureManager;->externalShaderProgram:Landroidx/media3/effect/ExternalShaderProgram;

    return-void
.end method

.method synthetic lambda$signalEndOfCurrentInputStream$6$androidx-media3-effect-ExternalTextureManager()V
    .registers 5
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Landroidx/media3/common/VideoFrameProcessingException;,
            Landroidx/media3/common/util/GlUtil$GlException;
        }
    .end annotation

    .line 271
    iget-object v0, p0, Landroidx/media3/effect/ExternalTextureManager;->pendingFrames:Ljava/util/Queue;

    invoke-interface {v0}, Ljava/util/Queue;->isEmpty()Z

    move-result v0

    if-eqz v0, :cond_24

    iget-object v0, p0, Landroidx/media3/effect/ExternalTextureManager;->currentFrame:Landroidx/media3/common/FrameInfo;

    if-nez v0, :cond_24

    .line 272
    iget-object v0, p0, Landroidx/media3/effect/ExternalTextureManager;->externalShaderProgram:Landroidx/media3/effect/ExternalShaderProgram;

    invoke-static {v0}, Landroidx/media3/common/util/Assertions;->checkNotNull(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Landroidx/media3/effect/ExternalShaderProgram;

    invoke-interface {v0}, Landroidx/media3/effect/ExternalShaderProgram;->signalEndOfCurrentInputStream()V

    .line 273
    const-string v0, "SignalEOS"

    const-wide/high16 v1, -0x8000000000000000L

    const-string v3, "ExternalTextureManager"

    invoke-static {v3, v0, v1, v2}, Landroidx/media3/effect/DebugTraceUtil;->logEvent(Ljava/lang/String;Ljava/lang/String;J)V

    .line 275
    invoke-direct {p0}, Landroidx/media3/effect/ExternalTextureManager;->cancelForceSignalEndOfStreamTimer()V

    return-void

    :cond_24
    const/4 v0, 0x1

    .line 277
    iput-boolean v0, p0, Landroidx/media3/effect/ExternalTextureManager;->currentInputStreamEnded:Z

    .line 278
    invoke-direct {p0}, Landroidx/media3/effect/ExternalTextureManager;->restartForceSignalEndOfStreamTimer()V

    return-void
.end method

.method public onInputFrameProcessed(Landroidx/media3/common/GlTextureInfo;)V
    .registers 3

    .line 210
    iget-object p1, p0, Landroidx/media3/effect/ExternalTextureManager;->videoFrameProcessingTaskExecutor:Landroidx/media3/effect/VideoFrameProcessingTaskExecutor;

    new-instance v0, Landroidx/media3/effect/ExternalTextureManager$$ExternalSyntheticLambda6;

    invoke-direct {v0, p0}, Landroidx/media3/effect/ExternalTextureManager$$ExternalSyntheticLambda6;-><init>(Landroidx/media3/effect/ExternalTextureManager;)V

    invoke-virtual {p1, v0}, Landroidx/media3/effect/VideoFrameProcessingTaskExecutor;->submit(Landroidx/media3/effect/VideoFrameProcessingTaskExecutor$Task;)V

    return-void
.end method

.method public onReadyToAcceptInputFrame()V
    .registers 3

    .line 201
    iget-object v0, p0, Landroidx/media3/effect/ExternalTextureManager;->videoFrameProcessingTaskExecutor:Landroidx/media3/effect/VideoFrameProcessingTaskExecutor;

    new-instance v1, Landroidx/media3/effect/ExternalTextureManager$$ExternalSyntheticLambda9;

    invoke-direct {v1, p0}, Landroidx/media3/effect/ExternalTextureManager$$ExternalSyntheticLambda9;-><init>(Landroidx/media3/effect/ExternalTextureManager;)V

    invoke-virtual {v0, v1}, Landroidx/media3/effect/VideoFrameProcessingTaskExecutor;->submit(Landroidx/media3/effect/VideoFrameProcessingTaskExecutor$Task;)V

    return-void
.end method

.method public registerInputFrame(Landroidx/media3/common/FrameInfo;)V
    .registers 3

    .line 246
    iput-object p1, p0, Landroidx/media3/effect/ExternalTextureManager;->lastRegisteredFrame:Landroidx/media3/common/FrameInfo;

    .line 247
    iget-boolean v0, p0, Landroidx/media3/effect/ExternalTextureManager;->repeatLastRegisteredFrame:Z

    if-nez v0, :cond_b

    .line 248
    iget-object v0, p0, Landroidx/media3/effect/ExternalTextureManager;->pendingFrames:Ljava/util/Queue;

    invoke-interface {v0, p1}, Ljava/util/Queue;->add(Ljava/lang/Object;)Z

    .line 250
    :cond_b
    iget-object p1, p0, Landroidx/media3/effect/ExternalTextureManager;->videoFrameProcessingTaskExecutor:Landroidx/media3/effect/VideoFrameProcessingTaskExecutor;

    new-instance v0, Landroidx/media3/effect/ExternalTextureManager$$ExternalSyntheticLambda2;

    invoke-direct {v0, p0}, Landroidx/media3/effect/ExternalTextureManager$$ExternalSyntheticLambda2;-><init>(Landroidx/media3/effect/ExternalTextureManager;)V

    invoke-virtual {p1, v0}, Landroidx/media3/effect/VideoFrameProcessingTaskExecutor;->submit(Landroidx/media3/effect/VideoFrameProcessingTaskExecutor$Task;)V

    return-void
.end method

.method public release()V
    .registers 2

    .line 285
    iget-object v0, p0, Landroidx/media3/effect/ExternalTextureManager;->surfaceTexture:Landroid/graphics/SurfaceTexture;

    invoke-virtual {v0}, Landroid/graphics/SurfaceTexture;->release()V

    .line 286
    iget-object v0, p0, Landroidx/media3/effect/ExternalTextureManager;->surface:Landroid/view/Surface;

    invoke-virtual {v0}, Landroid/view/Surface;->release()V

    .line 287
    iget-object v0, p0, Landroidx/media3/effect/ExternalTextureManager;->scheduledExecutorService:Ljava/util/concurrent/ScheduledExecutorService;

    invoke-interface {v0}, Ljava/util/concurrent/ScheduledExecutorService;->shutdownNow()Ljava/util/List;

    return-void
.end method

.method public releaseAllRegisteredFrames()V
    .registers 6

    .line 307
    const-string v0, "ExtTexMgr"

    new-instance v1, Ljava/util/concurrent/CountDownLatch;

    const/4 v2, 0x1

    invoke-direct {v1, v2}, Ljava/util/concurrent/CountDownLatch;-><init>(I)V

    .line 308
    iput-object v1, p0, Landroidx/media3/effect/ExternalTextureManager;->releaseAllFramesLatch:Ljava/util/concurrent/CountDownLatch;

    .line 309
    iget-object v2, p0, Landroidx/media3/effect/ExternalTextureManager;->videoFrameProcessingTaskExecutor:Landroidx/media3/effect/VideoFrameProcessingTaskExecutor;

    new-instance v3, Landroidx/media3/effect/ExternalTextureManager$$ExternalSyntheticLambda5;

    invoke-direct {v3, p0}, Landroidx/media3/effect/ExternalTextureManager$$ExternalSyntheticLambda5;-><init>(Landroidx/media3/effect/ExternalTextureManager;)V

    invoke-virtual {v2, v3}, Landroidx/media3/effect/VideoFrameProcessingTaskExecutor;->submit(Landroidx/media3/effect/VideoFrameProcessingTaskExecutor$Task;)V

    .line 322
    :try_start_14
    sget-wide v2, Landroidx/media3/effect/ExternalTextureManager;->SURFACE_TEXTURE_TIMEOUT_MS:J

    sget-object v4, Ljava/util/concurrent/TimeUnit;->MILLISECONDS:Ljava/util/concurrent/TimeUnit;

    invoke-virtual {v1, v2, v3, v4}, Ljava/util/concurrent/CountDownLatch;->await(JLjava/util/concurrent/TimeUnit;)Z

    move-result v1

    if-nez v1, :cond_30

    .line 323
    const-string v1, "Timeout reached while waiting for latch to be unblocked."

    invoke-static {v0, v1}, Landroidx/media3/common/util/Log;->w(Ljava/lang/String;Ljava/lang/String;)V
    :try_end_23
    .catch Ljava/lang/InterruptedException; {:try_start_14 .. :try_end_23} :catch_24

    goto :goto_30

    .line 328
    :catch_24
    invoke-static {}, Ljava/lang/Thread;->currentThread()Ljava/lang/Thread;

    move-result-object v1

    invoke-virtual {v1}, Ljava/lang/Thread;->interrupt()V

    .line 329
    const-string v1, "Interrupted when waiting for MediaCodec frames to arrive."

    invoke-static {v0, v1}, Landroidx/media3/common/util/Log;->w(Ljava/lang/String;Ljava/lang/String;)V

    :cond_30
    :goto_30
    const/4 v0, 0x0

    .line 331
    iput-object v0, p0, Landroidx/media3/effect/ExternalTextureManager;->releaseAllFramesLatch:Ljava/util/concurrent/CountDownLatch;

    .line 332
    iget-object v0, p0, Landroidx/media3/effect/ExternalTextureManager;->releaseAllFramesException:Ljava/lang/RuntimeException;

    if-nez v0, :cond_38

    return-void

    .line 333
    :cond_38
    iget-object v0, p0, Landroidx/media3/effect/ExternalTextureManager;->releaseAllFramesException:Ljava/lang/RuntimeException;

    throw v0
.end method

.method public setDefaultBufferSize(II)V
    .registers 4

    .line 191
    iget-object v0, p0, Landroidx/media3/effect/ExternalTextureManager;->surfaceTexture:Landroid/graphics/SurfaceTexture;

    invoke-virtual {v0, p1, p2}, Landroid/graphics/SurfaceTexture;->setDefaultBufferSize(II)V

    return-void
.end method

.method public setInputFrameInfo(Landroidx/media3/common/FrameInfo;Z)V
    .registers 4

    .line 230
    iput-boolean p2, p0, Landroidx/media3/effect/ExternalTextureManager;->repeatLastRegisteredFrame:Z

    if-eqz p2, :cond_f

    .line 232
    iput-object p1, p0, Landroidx/media3/effect/ExternalTextureManager;->lastRegisteredFrame:Landroidx/media3/common/FrameInfo;

    .line 233
    iget-object p2, p0, Landroidx/media3/effect/ExternalTextureManager;->surfaceTexture:Landroid/graphics/SurfaceTexture;

    iget v0, p1, Landroidx/media3/common/FrameInfo;->width:I

    iget p1, p1, Landroidx/media3/common/FrameInfo;->height:I

    invoke-virtual {p2, v0, p1}, Landroid/graphics/SurfaceTexture;->setDefaultBufferSize(II)V

    :cond_f
    return-void
.end method

.method public setSamplingGlShaderProgram(Landroidx/media3/effect/GlShaderProgram;)V
    .registers 4

    .line 181
    instance-of v0, p1, Landroidx/media3/effect/ExternalShaderProgram;

    invoke-static {v0}, Landroidx/media3/common/util/Assertions;->checkState(Z)V

    .line 182
    iget-object v0, p0, Landroidx/media3/effect/ExternalTextureManager;->videoFrameProcessingTaskExecutor:Landroidx/media3/effect/VideoFrameProcessingTaskExecutor;

    new-instance v1, Landroidx/media3/effect/ExternalTextureManager$$ExternalSyntheticLambda0;

    invoke-direct {v1, p0, p1}, Landroidx/media3/effect/ExternalTextureManager$$ExternalSyntheticLambda0;-><init>(Landroidx/media3/effect/ExternalTextureManager;Landroidx/media3/effect/GlShaderProgram;)V

    invoke-virtual {v0, v1}, Landroidx/media3/effect/VideoFrameProcessingTaskExecutor;->submit(Landroidx/media3/effect/VideoFrameProcessingTaskExecutor$Task;)V

    return-void
.end method

.method public signalEndOfCurrentInputStream()V
    .registers 3

    .line 269
    iget-object v0, p0, Landroidx/media3/effect/ExternalTextureManager;->videoFrameProcessingTaskExecutor:Landroidx/media3/effect/VideoFrameProcessingTaskExecutor;

    new-instance v1, Landroidx/media3/effect/ExternalTextureManager$$ExternalSyntheticLambda1;

    invoke-direct {v1, p0}, Landroidx/media3/effect/ExternalTextureManager$$ExternalSyntheticLambda1;-><init>(Landroidx/media3/effect/ExternalTextureManager;)V

    invoke-virtual {v0, v1}, Landroidx/media3/effect/VideoFrameProcessingTaskExecutor;->submit(Landroidx/media3/effect/VideoFrameProcessingTaskExecutor$Task;)V

    return-void
.end method
