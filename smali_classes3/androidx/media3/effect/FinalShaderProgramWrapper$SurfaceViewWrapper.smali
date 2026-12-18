.class final Landroidx/media3/effect/FinalShaderProgramWrapper$SurfaceViewWrapper;
.super Ljava/lang/Object;
.source "FinalShaderProgramWrapper.java"

# interfaces
.implements Landroid/view/SurfaceHolder$Callback;


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Landroidx/media3/effect/FinalShaderProgramWrapper;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x1a
    name = "SurfaceViewWrapper"
.end annotation


# instance fields
.field private final eglContext:Landroid/opengl/EGLContext;

.field private final eglDisplay:Landroid/opengl/EGLDisplay;

.field private eglSurface:Landroid/opengl/EGLSurface;

.field private height:I

.field public final outputColorTransfer:I

.field private surface:Landroid/view/Surface;

.field private width:I


# direct methods
.method public constructor <init>(Landroid/opengl/EGLDisplay;Landroid/opengl/EGLContext;Landroid/view/SurfaceView;I)V
    .registers 5

    .line 656
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 657
    iput-object p1, p0, Landroidx/media3/effect/FinalShaderProgramWrapper$SurfaceViewWrapper;->eglDisplay:Landroid/opengl/EGLDisplay;

    .line 658
    iput-object p2, p0, Landroidx/media3/effect/FinalShaderProgramWrapper$SurfaceViewWrapper;->eglContext:Landroid/opengl/EGLContext;

    const/4 p1, 0x7

    if-ne p4, p1, :cond_11

    .line 663
    sget p1, Landroidx/media3/common/util/Util;->SDK_INT:I

    const/16 p2, 0x22

    if-ge p1, p2, :cond_11

    const/4 p4, 0x6

    .line 665
    :cond_11
    iput p4, p0, Landroidx/media3/effect/FinalShaderProgramWrapper$SurfaceViewWrapper;->outputColorTransfer:I

    .line 666
    invoke-virtual {p3}, Landroid/view/SurfaceView;->getHolder()Landroid/view/SurfaceHolder;

    move-result-object p1

    invoke-interface {p1, p0}, Landroid/view/SurfaceHolder;->addCallback(Landroid/view/SurfaceHolder$Callback;)V

    .line 667
    invoke-virtual {p3}, Landroid/view/SurfaceView;->getHolder()Landroid/view/SurfaceHolder;

    move-result-object p1

    invoke-interface {p1}, Landroid/view/SurfaceHolder;->getSurface()Landroid/view/Surface;

    move-result-object p1

    iput-object p1, p0, Landroidx/media3/effect/FinalShaderProgramWrapper$SurfaceViewWrapper;->surface:Landroid/view/Surface;

    .line 668
    invoke-virtual {p3}, Landroid/view/SurfaceView;->getWidth()I

    move-result p1

    iput p1, p0, Landroidx/media3/effect/FinalShaderProgramWrapper$SurfaceViewWrapper;->width:I

    .line 669
    invoke-virtual {p3}, Landroid/view/SurfaceView;->getHeight()I

    move-result p1

    iput p1, p0, Landroidx/media3/effect/FinalShaderProgramWrapper$SurfaceViewWrapper;->height:I

    return-void
.end method


# virtual methods
.method public declared-synchronized maybeRenderToSurfaceView(Landroidx/media3/effect/VideoFrameProcessingTaskExecutor$Task;Landroidx/media3/common/GlObjectsProvider;)V
    .registers 7
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Landroidx/media3/common/util/GlUtil$GlException;,
            Landroidx/media3/common/VideoFrameProcessingException;
        }
    .end annotation

    monitor-enter p0

    .line 705
    :try_start_1
    iget-object v0, p0, Landroidx/media3/effect/FinalShaderProgramWrapper$SurfaceViewWrapper;->surface:Landroid/view/Surface;
    :try_end_3
    .catchall {:try_start_1 .. :try_end_3} :catchall_30

    if-nez v0, :cond_7

    .line 706
    monitor-exit p0

    return-void

    .line 709
    :cond_7
    :try_start_7
    iget-object v1, p0, Landroidx/media3/effect/FinalShaderProgramWrapper$SurfaceViewWrapper;->eglSurface:Landroid/opengl/EGLSurface;

    if-nez v1, :cond_16

    .line 710
    iget-object v1, p0, Landroidx/media3/effect/FinalShaderProgramWrapper$SurfaceViewWrapper;->eglDisplay:Landroid/opengl/EGLDisplay;

    iget v2, p0, Landroidx/media3/effect/FinalShaderProgramWrapper$SurfaceViewWrapper;->outputColorTransfer:I

    const/4 v3, 0x0

    .line 711
    invoke-interface {p2, v1, v0, v2, v3}, Landroidx/media3/common/GlObjectsProvider;->createEglSurface(Landroid/opengl/EGLDisplay;Ljava/lang/Object;IZ)Landroid/opengl/EGLSurface;

    move-result-object p2

    iput-object p2, p0, Landroidx/media3/effect/FinalShaderProgramWrapper$SurfaceViewWrapper;->eglSurface:Landroid/opengl/EGLSurface;

    .line 714
    :cond_16
    iget-object p2, p0, Landroidx/media3/effect/FinalShaderProgramWrapper$SurfaceViewWrapper;->eglSurface:Landroid/opengl/EGLSurface;

    .line 715
    iget-object v0, p0, Landroidx/media3/effect/FinalShaderProgramWrapper$SurfaceViewWrapper;->eglDisplay:Landroid/opengl/EGLDisplay;

    iget-object v1, p0, Landroidx/media3/effect/FinalShaderProgramWrapper$SurfaceViewWrapper;->eglContext:Landroid/opengl/EGLContext;

    iget v2, p0, Landroidx/media3/effect/FinalShaderProgramWrapper$SurfaceViewWrapper;->width:I

    iget v3, p0, Landroidx/media3/effect/FinalShaderProgramWrapper$SurfaceViewWrapper;->height:I

    invoke-static {v0, v1, p2, v2, v3}, Landroidx/media3/common/util/GlUtil;->focusEglSurface(Landroid/opengl/EGLDisplay;Landroid/opengl/EGLContext;Landroid/opengl/EGLSurface;II)V

    .line 716
    invoke-interface {p1}, Landroidx/media3/effect/VideoFrameProcessingTaskExecutor$Task;->run()V

    .line 717
    iget-object p1, p0, Landroidx/media3/effect/FinalShaderProgramWrapper$SurfaceViewWrapper;->eglDisplay:Landroid/opengl/EGLDisplay;

    invoke-static {p1, p2}, Landroid/opengl/EGL14;->eglSwapBuffers(Landroid/opengl/EGLDisplay;Landroid/opengl/EGLSurface;)Z

    .line 719
    invoke-static {}, Landroid/opengl/GLES20;->glFinish()V
    :try_end_2e
    .catchall {:try_start_7 .. :try_end_2e} :catchall_30

    .line 720
    monitor-exit p0

    return-void

    :catchall_30
    move-exception p1

    :try_start_31
    monitor-exit p0
    :try_end_32
    .catchall {:try_start_31 .. :try_end_32} :catchall_30

    throw p1
.end method

.method public declared-synchronized surfaceChanged(Landroid/view/SurfaceHolder;III)V
    .registers 5

    monitor-enter p0

    .line 678
    :try_start_1
    iput p3, p0, Landroidx/media3/effect/FinalShaderProgramWrapper$SurfaceViewWrapper;->width:I

    .line 679
    iput p4, p0, Landroidx/media3/effect/FinalShaderProgramWrapper$SurfaceViewWrapper;->height:I

    .line 680
    invoke-interface {p1}, Landroid/view/SurfaceHolder;->getSurface()Landroid/view/Surface;

    move-result-object p1

    .line 681
    iget-object p2, p0, Landroidx/media3/effect/FinalShaderProgramWrapper$SurfaceViewWrapper;->surface:Landroid/view/Surface;

    if-eqz p2, :cond_13

    invoke-virtual {p2, p1}, Ljava/lang/Object;->equals(Ljava/lang/Object;)Z

    move-result p2

    if-nez p2, :cond_18

    .line 682
    :cond_13
    iput-object p1, p0, Landroidx/media3/effect/FinalShaderProgramWrapper$SurfaceViewWrapper;->surface:Landroid/view/Surface;

    const/4 p1, 0x0

    .line 683
    iput-object p1, p0, Landroidx/media3/effect/FinalShaderProgramWrapper$SurfaceViewWrapper;->eglSurface:Landroid/opengl/EGLSurface;
    :try_end_18
    .catchall {:try_start_1 .. :try_end_18} :catchall_1a

    .line 685
    :cond_18
    monitor-exit p0

    return-void

    :catchall_1a
    move-exception p1

    :try_start_1b
    monitor-exit p0
    :try_end_1c
    .catchall {:try_start_1b .. :try_end_1c} :catchall_1a

    throw p1
.end method

.method public surfaceCreated(Landroid/view/SurfaceHolder;)V
    .registers 2

    return-void
.end method

.method public declared-synchronized surfaceDestroyed(Landroid/view/SurfaceHolder;)V
    .registers 2

    monitor-enter p0

    const/4 p1, 0x0

    .line 689
    :try_start_2
    iput-object p1, p0, Landroidx/media3/effect/FinalShaderProgramWrapper$SurfaceViewWrapper;->surface:Landroid/view/Surface;

    .line 690
    iput-object p1, p0, Landroidx/media3/effect/FinalShaderProgramWrapper$SurfaceViewWrapper;->eglSurface:Landroid/opengl/EGLSurface;

    const/4 p1, -0x1

    .line 691
    iput p1, p0, Landroidx/media3/effect/FinalShaderProgramWrapper$SurfaceViewWrapper;->width:I

    .line 692
    iput p1, p0, Landroidx/media3/effect/FinalShaderProgramWrapper$SurfaceViewWrapper;->height:I
    :try_end_b
    .catchall {:try_start_2 .. :try_end_b} :catchall_d

    .line 693
    monitor-exit p0

    return-void

    :catchall_d
    move-exception p1

    :try_start_e
    monitor-exit p0
    :try_end_f
    .catchall {:try_start_e .. :try_end_f} :catchall_d

    throw p1
.end method
