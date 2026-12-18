.class final Landroidx/media3/effect/SimpleFrameDroppingShaderProgram;
.super Landroidx/media3/effect/PassthroughShaderProgram;
.source "SimpleFrameDroppingShaderProgram.java"


# instance fields
.field private framesReceived:I

.field private final n:I


# direct methods
.method public constructor <init>(FF)V
    .registers 3

    .line 46
    invoke-direct {p0}, Landroidx/media3/effect/PassthroughShaderProgram;-><init>()V

    div-float/2addr p1, p2

    .line 47
    invoke-static {p1}, Ljava/lang/Math;->round(F)I

    move-result p1

    iput p1, p0, Landroidx/media3/effect/SimpleFrameDroppingShaderProgram;->n:I

    const/4 p2, 0x1

    if-lt p1, p2, :cond_e

    goto :goto_f

    :cond_e
    const/4 p2, 0x0

    .line 48
    :goto_f
    const-string p1, "The input frame rate should be greater than the target frame rate."

    invoke-static {p2, p1}, Landroidx/media3/common/util/Assertions;->checkArgument(ZLjava/lang/Object;)V

    return-void
.end method


# virtual methods
.method public flush()V
    .registers 2

    .line 71
    invoke-super {p0}, Landroidx/media3/effect/PassthroughShaderProgram;->flush()V

    const/4 v0, 0x0

    .line 72
    iput v0, p0, Landroidx/media3/effect/SimpleFrameDroppingShaderProgram;->framesReceived:I

    return-void
.end method

.method public queueInputFrame(Landroidx/media3/common/GlObjectsProvider;Landroidx/media3/common/GlTextureInfo;J)V
    .registers 7

    .line 54
    iget v0, p0, Landroidx/media3/effect/SimpleFrameDroppingShaderProgram;->framesReceived:I

    iget v1, p0, Landroidx/media3/effect/SimpleFrameDroppingShaderProgram;->n:I

    rem-int/2addr v0, v1

    if-nez v0, :cond_b

    .line 55
    invoke-super {p0, p1, p2, p3, p4}, Landroidx/media3/effect/PassthroughShaderProgram;->queueInputFrame(Landroidx/media3/common/GlObjectsProvider;Landroidx/media3/common/GlTextureInfo;J)V

    goto :goto_19

    .line 57
    :cond_b
    invoke-virtual {p0}, Landroidx/media3/effect/SimpleFrameDroppingShaderProgram;->getInputListener()Landroidx/media3/effect/GlShaderProgram$InputListener;

    move-result-object p1

    invoke-interface {p1, p2}, Landroidx/media3/effect/GlShaderProgram$InputListener;->onInputFrameProcessed(Landroidx/media3/common/GlTextureInfo;)V

    .line 58
    invoke-virtual {p0}, Landroidx/media3/effect/SimpleFrameDroppingShaderProgram;->getInputListener()Landroidx/media3/effect/GlShaderProgram$InputListener;

    move-result-object p1

    invoke-interface {p1}, Landroidx/media3/effect/GlShaderProgram$InputListener;->onReadyToAcceptInputFrame()V

    .line 60
    :goto_19
    iget p1, p0, Landroidx/media3/effect/SimpleFrameDroppingShaderProgram;->framesReceived:I

    add-int/lit8 p1, p1, 0x1

    iput p1, p0, Landroidx/media3/effect/SimpleFrameDroppingShaderProgram;->framesReceived:I

    return-void
.end method

.method public release()V
    .registers 2
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Landroidx/media3/common/VideoFrameProcessingException;
        }
    .end annotation

    .line 77
    invoke-super {p0}, Landroidx/media3/effect/PassthroughShaderProgram;->release()V

    const/4 v0, 0x0

    .line 78
    iput v0, p0, Landroidx/media3/effect/SimpleFrameDroppingShaderProgram;->framesReceived:I

    return-void
.end method

.method public signalEndOfCurrentInputStream()V
    .registers 2

    .line 65
    invoke-super {p0}, Landroidx/media3/effect/PassthroughShaderProgram;->signalEndOfCurrentInputStream()V

    const/4 v0, 0x0

    .line 66
    iput v0, p0, Landroidx/media3/effect/SimpleFrameDroppingShaderProgram;->framesReceived:I

    return-void
.end method
