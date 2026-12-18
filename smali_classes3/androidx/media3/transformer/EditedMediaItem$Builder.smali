.class public final Landroidx/media3/transformer/EditedMediaItem$Builder;
.super Ljava/lang/Object;
.source "EditedMediaItem.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Landroidx/media3/transformer/EditedMediaItem;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x19
    name = "Builder"
.end annotation


# instance fields
.field private durationUs:J

.field private effects:Landroidx/media3/transformer/Effects;

.field private flattenForSlowMotion:Z

.field private frameRate:I

.field private mediaItem:Landroidx/media3/common/MediaItem;

.field private removeAudio:Z

.field private removeVideo:Z


# direct methods
.method public constructor <init>(Landroidx/media3/common/MediaItem;)V
    .registers 4

    .line 66
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 67
    iput-object p1, p0, Landroidx/media3/transformer/EditedMediaItem$Builder;->mediaItem:Landroidx/media3/common/MediaItem;

    .line 69
    iget-object v0, p1, Landroidx/media3/common/MediaItem;->localConfiguration:Landroidx/media3/common/MediaItem$LocalConfiguration;

    if-nez v0, :cond_f

    const-wide v0, -0x7fffffffffffffffL    # -4.9E-324

    goto :goto_17

    .line 71
    :cond_f
    iget-object p1, p1, Landroidx/media3/common/MediaItem;->localConfiguration:Landroidx/media3/common/MediaItem$LocalConfiguration;

    iget-wide v0, p1, Landroidx/media3/common/MediaItem$LocalConfiguration;->imageDurationMs:J

    invoke-static {v0, v1}, Landroidx/media3/common/util/Util;->msToUs(J)J

    move-result-wide v0

    :goto_17
    iput-wide v0, p0, Landroidx/media3/transformer/EditedMediaItem$Builder;->durationUs:J

    const p1, -0x7fffffff

    .line 72
    iput p1, p0, Landroidx/media3/transformer/EditedMediaItem$Builder;->frameRate:I

    .line 73
    sget-object p1, Landroidx/media3/transformer/Effects;->EMPTY:Landroidx/media3/transformer/Effects;

    iput-object p1, p0, Landroidx/media3/transformer/EditedMediaItem$Builder;->effects:Landroidx/media3/transformer/Effects;

    return-void
.end method

.method private constructor <init>(Landroidx/media3/transformer/EditedMediaItem;)V
    .registers 4

    .line 76
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 77
    iget-object v0, p1, Landroidx/media3/transformer/EditedMediaItem;->mediaItem:Landroidx/media3/common/MediaItem;

    iput-object v0, p0, Landroidx/media3/transformer/EditedMediaItem$Builder;->mediaItem:Landroidx/media3/common/MediaItem;

    .line 78
    iget-boolean v0, p1, Landroidx/media3/transformer/EditedMediaItem;->removeAudio:Z

    iput-boolean v0, p0, Landroidx/media3/transformer/EditedMediaItem$Builder;->removeAudio:Z

    .line 79
    iget-boolean v0, p1, Landroidx/media3/transformer/EditedMediaItem;->removeVideo:Z

    iput-boolean v0, p0, Landroidx/media3/transformer/EditedMediaItem$Builder;->removeVideo:Z

    .line 80
    iget-boolean v0, p1, Landroidx/media3/transformer/EditedMediaItem;->flattenForSlowMotion:Z

    iput-boolean v0, p0, Landroidx/media3/transformer/EditedMediaItem$Builder;->flattenForSlowMotion:Z

    .line 81
    iget-wide v0, p1, Landroidx/media3/transformer/EditedMediaItem;->durationUs:J

    iput-wide v0, p0, Landroidx/media3/transformer/EditedMediaItem$Builder;->durationUs:J

    .line 82
    iget v0, p1, Landroidx/media3/transformer/EditedMediaItem;->frameRate:I

    iput v0, p0, Landroidx/media3/transformer/EditedMediaItem$Builder;->frameRate:I

    .line 83
    iget-object p1, p1, Landroidx/media3/transformer/EditedMediaItem;->effects:Landroidx/media3/transformer/Effects;

    iput-object p1, p0, Landroidx/media3/transformer/EditedMediaItem$Builder;->effects:Landroidx/media3/transformer/Effects;

    return-void
.end method

.method synthetic constructor <init>(Landroidx/media3/transformer/EditedMediaItem;Landroidx/media3/transformer/EditedMediaItem$1;)V
    .registers 3

    .line 40
    invoke-direct {p0, p1}, Landroidx/media3/transformer/EditedMediaItem$Builder;-><init>(Landroidx/media3/transformer/EditedMediaItem;)V

    return-void
.end method


# virtual methods
.method public build()Landroidx/media3/transformer/EditedMediaItem;
    .registers 11

    .line 220
    new-instance v0, Landroidx/media3/transformer/EditedMediaItem;

    iget-object v1, p0, Landroidx/media3/transformer/EditedMediaItem$Builder;->mediaItem:Landroidx/media3/common/MediaItem;

    iget-boolean v2, p0, Landroidx/media3/transformer/EditedMediaItem$Builder;->removeAudio:Z

    iget-boolean v3, p0, Landroidx/media3/transformer/EditedMediaItem$Builder;->removeVideo:Z

    iget-boolean v4, p0, Landroidx/media3/transformer/EditedMediaItem$Builder;->flattenForSlowMotion:Z

    iget-wide v5, p0, Landroidx/media3/transformer/EditedMediaItem$Builder;->durationUs:J

    iget v7, p0, Landroidx/media3/transformer/EditedMediaItem$Builder;->frameRate:I

    iget-object v8, p0, Landroidx/media3/transformer/EditedMediaItem$Builder;->effects:Landroidx/media3/transformer/Effects;

    const/4 v9, 0x0

    invoke-direct/range {v0 .. v9}, Landroidx/media3/transformer/EditedMediaItem;-><init>(Landroidx/media3/common/MediaItem;ZZZJILandroidx/media3/transformer/Effects;Landroidx/media3/transformer/EditedMediaItem$1;)V

    return-object v0
.end method

.method public setDurationUs(J)Landroidx/media3/transformer/EditedMediaItem$Builder;
    .registers 5

    const-wide/16 v0, 0x0

    cmp-long v0, p1, v0

    if-lez v0, :cond_8

    const/4 v0, 0x1

    goto :goto_9

    :cond_8
    const/4 v0, 0x0

    .line 173
    :goto_9
    invoke-static {v0}, Landroidx/media3/common/util/Assertions;->checkArgument(Z)V

    .line 174
    iput-wide p1, p0, Landroidx/media3/transformer/EditedMediaItem$Builder;->durationUs:J

    return-object p0
.end method

.method public setEffects(Landroidx/media3/transformer/Effects;)Landroidx/media3/transformer/EditedMediaItem$Builder;
    .registers 2

    .line 214
    iput-object p1, p0, Landroidx/media3/transformer/EditedMediaItem$Builder;->effects:Landroidx/media3/transformer/Effects;

    return-object p0
.end method

.method public setFlattenForSlowMotion(Z)Landroidx/media3/transformer/EditedMediaItem$Builder;
    .registers 4

    .line 144
    iget-object v0, p0, Landroidx/media3/transformer/EditedMediaItem$Builder;->mediaItem:Landroidx/media3/common/MediaItem;

    iget-object v0, v0, Landroidx/media3/common/MediaItem;->clippingConfiguration:Landroidx/media3/common/MediaItem$ClippingConfiguration;

    sget-object v1, Landroidx/media3/common/MediaItem$ClippingConfiguration;->UNSET:Landroidx/media3/common/MediaItem$ClippingConfiguration;

    .line 145
    invoke-virtual {v0, v1}, Landroidx/media3/common/MediaItem$ClippingConfiguration;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-nez v0, :cond_11

    if-nez p1, :cond_f

    goto :goto_11

    :cond_f
    const/4 v0, 0x0

    goto :goto_12

    :cond_11
    :goto_11
    const/4 v0, 0x1

    :goto_12
    const-string v1, "Slow motion flattening is not supported when clipping is requested"

    .line 144
    invoke-static {v0, v1}, Landroidx/media3/common/util/Assertions;->checkArgument(ZLjava/lang/Object;)V

    .line 148
    iput-boolean p1, p0, Landroidx/media3/transformer/EditedMediaItem$Builder;->flattenForSlowMotion:Z

    return-object p0
.end method

.method public setFrameRate(I)Landroidx/media3/transformer/EditedMediaItem$Builder;
    .registers 3

    if-lez p1, :cond_4

    const/4 v0, 0x1

    goto :goto_5

    :cond_4
    const/4 v0, 0x0

    .line 197
    :goto_5
    invoke-static {v0}, Landroidx/media3/common/util/Assertions;->checkArgument(Z)V

    .line 198
    iput p1, p0, Landroidx/media3/transformer/EditedMediaItem$Builder;->frameRate:I

    return-object p0
.end method

.method setMediaItem(Landroidx/media3/common/MediaItem;)Landroidx/media3/transformer/EditedMediaItem$Builder;
    .registers 2

    .line 238
    iput-object p1, p0, Landroidx/media3/transformer/EditedMediaItem$Builder;->mediaItem:Landroidx/media3/common/MediaItem;

    return-object p0
.end method

.method public setRemoveAudio(Z)Landroidx/media3/transformer/EditedMediaItem$Builder;
    .registers 2

    .line 99
    iput-boolean p1, p0, Landroidx/media3/transformer/EditedMediaItem$Builder;->removeAudio:Z

    return-object p0
.end method

.method public setRemoveVideo(Z)Landroidx/media3/transformer/EditedMediaItem$Builder;
    .registers 2

    .line 116
    iput-boolean p1, p0, Landroidx/media3/transformer/EditedMediaItem$Builder;->removeVideo:Z

    return-object p0
.end method
