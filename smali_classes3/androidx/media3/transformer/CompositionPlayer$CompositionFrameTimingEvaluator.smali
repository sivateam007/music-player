.class final Landroidx/media3/transformer/CompositionPlayer$CompositionFrameTimingEvaluator;
.super Ljava/lang/Object;
.source "CompositionPlayer.java"

# interfaces
.implements Landroidx/media3/exoplayer/video/VideoFrameReleaseControl$FrameTimingEvaluator;


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Landroidx/media3/transformer/CompositionPlayer;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x1a
    name = "CompositionFrameTimingEvaluator"
.end annotation


# static fields
.field private static final FRAME_LATE_THRESHOLD_US:J = -0x7530L

.field private static final FRAME_RELEASE_THRESHOLD_US:J = 0x186a0L


# direct methods
.method private constructor <init>()V
    .registers 1

    .line 1017
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method

.method synthetic constructor <init>(Landroidx/media3/transformer/CompositionPlayer$1;)V
    .registers 2

    .line 1017
    invoke-direct {p0}, Landroidx/media3/transformer/CompositionPlayer$CompositionFrameTimingEvaluator;-><init>()V

    return-void
.end method


# virtual methods
.method public shouldDropFrame(JJZ)Z
    .registers 6

    const-wide/16 p3, -0x7530

    cmp-long p1, p1, p3

    if-gez p1, :cond_a

    if-nez p5, :cond_a

    const/4 p1, 0x1

    return p1

    :cond_a
    const/4 p1, 0x0

    return p1
.end method

.method public shouldForceReleaseFrame(JJ)Z
    .registers 7

    const-wide/16 v0, -0x7530

    cmp-long p1, p1, v0

    if-gez p1, :cond_f

    const-wide/32 p1, 0x186a0

    cmp-long p1, p3, p1

    if-lez p1, :cond_f

    const/4 p1, 0x1

    return p1

    :cond_f
    const/4 p1, 0x0

    return p1
.end method

.method public shouldIgnoreFrame(JJJZZ)Z
    .registers 9

    const/4 p1, 0x0

    return p1
.end method
