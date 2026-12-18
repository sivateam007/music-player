.class Landroidx/media3/ui/PlayerView$Api34;
.super Ljava/lang/Object;
.source "PlayerView.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Landroidx/media3/ui/PlayerView;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0xa
    name = "Api34"
.end annotation


# direct methods
.method private constructor <init>()V
    .registers 1

    .line 1968
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method

.method public static setSurfaceLifecycleToFollowsAttachment(Landroid/view/SurfaceView;)V
    .registers 2

    const/4 v0, 0x2

    .line 1971
    invoke-virtual {p0, v0}, Landroid/view/SurfaceView;->setSurfaceLifecycle(I)V

    return-void
.end method
