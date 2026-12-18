.class public final Landroidx/media3/transformer/VideoEncoderSettings$Builder;
.super Ljava/lang/Object;
.source "VideoEncoderSettings.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Landroidx/media3/transformer/VideoEncoderSettings;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x19
    name = "Builder"
.end annotation


# instance fields
.field private bitrate:I

.field private bitrateMode:I

.field private enableHighQualityTargeting:Z

.field private iFrameIntervalSeconds:F

.field private level:I

.field private operatingRate:I

.field private priority:I

.field private profile:I


# direct methods
.method public constructor <init>()V
    .registers 3

    .line 88
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    const/4 v0, -0x1

    .line 89
    iput v0, p0, Landroidx/media3/transformer/VideoEncoderSettings$Builder;->bitrate:I

    const/4 v1, 0x1

    .line 90
    iput v1, p0, Landroidx/media3/transformer/VideoEncoderSettings$Builder;->bitrateMode:I

    .line 91
    iput v0, p0, Landroidx/media3/transformer/VideoEncoderSettings$Builder;->profile:I

    .line 92
    iput v0, p0, Landroidx/media3/transformer/VideoEncoderSettings$Builder;->level:I

    const/high16 v1, 0x3f800000    # 1.0f

    .line 93
    iput v1, p0, Landroidx/media3/transformer/VideoEncoderSettings$Builder;->iFrameIntervalSeconds:F

    .line 94
    iput v0, p0, Landroidx/media3/transformer/VideoEncoderSettings$Builder;->operatingRate:I

    .line 95
    iput v0, p0, Landroidx/media3/transformer/VideoEncoderSettings$Builder;->priority:I

    return-void
.end method

.method private constructor <init>(Landroidx/media3/transformer/VideoEncoderSettings;)V
    .registers 3

    .line 98
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 99
    iget v0, p1, Landroidx/media3/transformer/VideoEncoderSettings;->bitrate:I

    iput v0, p0, Landroidx/media3/transformer/VideoEncoderSettings$Builder;->bitrate:I

    .line 100
    iget v0, p1, Landroidx/media3/transformer/VideoEncoderSettings;->bitrateMode:I

    iput v0, p0, Landroidx/media3/transformer/VideoEncoderSettings$Builder;->bitrateMode:I

    .line 101
    iget v0, p1, Landroidx/media3/transformer/VideoEncoderSettings;->profile:I

    iput v0, p0, Landroidx/media3/transformer/VideoEncoderSettings$Builder;->profile:I

    .line 102
    iget v0, p1, Landroidx/media3/transformer/VideoEncoderSettings;->level:I

    iput v0, p0, Landroidx/media3/transformer/VideoEncoderSettings$Builder;->level:I

    .line 103
    iget v0, p1, Landroidx/media3/transformer/VideoEncoderSettings;->iFrameIntervalSeconds:F

    iput v0, p0, Landroidx/media3/transformer/VideoEncoderSettings$Builder;->iFrameIntervalSeconds:F

    .line 104
    iget v0, p1, Landroidx/media3/transformer/VideoEncoderSettings;->operatingRate:I

    iput v0, p0, Landroidx/media3/transformer/VideoEncoderSettings$Builder;->operatingRate:I

    .line 105
    iget v0, p1, Landroidx/media3/transformer/VideoEncoderSettings;->priority:I

    iput v0, p0, Landroidx/media3/transformer/VideoEncoderSettings$Builder;->priority:I

    .line 106
    iget-boolean p1, p1, Landroidx/media3/transformer/VideoEncoderSettings;->enableHighQualityTargeting:Z

    iput-boolean p1, p0, Landroidx/media3/transformer/VideoEncoderSettings$Builder;->enableHighQualityTargeting:Z

    return-void
.end method

.method synthetic constructor <init>(Landroidx/media3/transformer/VideoEncoderSettings;Landroidx/media3/transformer/VideoEncoderSettings$1;)V
    .registers 3

    .line 77
    invoke-direct {p0, p1}, Landroidx/media3/transformer/VideoEncoderSettings$Builder;-><init>(Landroidx/media3/transformer/VideoEncoderSettings;)V

    return-void
.end method


# virtual methods
.method public build()Landroidx/media3/transformer/VideoEncoderSettings;
    .registers 13

    .line 213
    iget-boolean v0, p0, Landroidx/media3/transformer/VideoEncoderSettings$Builder;->enableHighQualityTargeting:Z

    const/4 v1, 0x0

    const/4 v2, 0x1

    if-eqz v0, :cond_e

    iget v0, p0, Landroidx/media3/transformer/VideoEncoderSettings$Builder;->bitrate:I

    const/4 v3, -0x1

    if-ne v0, v3, :cond_c

    goto :goto_e

    :cond_c
    move v0, v1

    goto :goto_f

    :cond_e
    :goto_e
    move v0, v2

    :goto_f
    const-string v3, "Bitrate can not be set if enabling high quality targeting."

    invoke-static {v0, v3}, Landroidx/media3/common/util/Assertions;->checkState(ZLjava/lang/Object;)V

    .line 216
    iget-boolean v0, p0, Landroidx/media3/transformer/VideoEncoderSettings$Builder;->enableHighQualityTargeting:Z

    if-eqz v0, :cond_1c

    iget v0, p0, Landroidx/media3/transformer/VideoEncoderSettings$Builder;->bitrateMode:I

    if-ne v0, v2, :cond_1d

    :cond_1c
    move v1, v2

    :cond_1d
    const-string v0, "Bitrate mode must be VBR if enabling high quality targeting."

    invoke-static {v1, v0}, Landroidx/media3/common/util/Assertions;->checkState(ZLjava/lang/Object;)V

    .line 219
    new-instance v2, Landroidx/media3/transformer/VideoEncoderSettings;

    iget v3, p0, Landroidx/media3/transformer/VideoEncoderSettings$Builder;->bitrate:I

    iget v4, p0, Landroidx/media3/transformer/VideoEncoderSettings$Builder;->bitrateMode:I

    iget v5, p0, Landroidx/media3/transformer/VideoEncoderSettings$Builder;->profile:I

    iget v6, p0, Landroidx/media3/transformer/VideoEncoderSettings$Builder;->level:I

    iget v7, p0, Landroidx/media3/transformer/VideoEncoderSettings$Builder;->iFrameIntervalSeconds:F

    iget v8, p0, Landroidx/media3/transformer/VideoEncoderSettings$Builder;->operatingRate:I

    iget v9, p0, Landroidx/media3/transformer/VideoEncoderSettings$Builder;->priority:I

    iget-boolean v10, p0, Landroidx/media3/transformer/VideoEncoderSettings$Builder;->enableHighQualityTargeting:Z

    const/4 v11, 0x0

    invoke-direct/range {v2 .. v11}, Landroidx/media3/transformer/VideoEncoderSettings;-><init>(IIIIFIIZLandroidx/media3/transformer/VideoEncoderSettings$1;)V

    return-object v2
.end method

.method public experimentalSetEnableHighQualityTargeting(Z)Landroidx/media3/transformer/VideoEncoderSettings$Builder;
    .registers 2

    .line 207
    iput-boolean p1, p0, Landroidx/media3/transformer/VideoEncoderSettings$Builder;->enableHighQualityTargeting:Z

    return-object p0
.end method

.method public setBitrate(I)Landroidx/media3/transformer/VideoEncoderSettings$Builder;
    .registers 2

    .line 119
    iput p1, p0, Landroidx/media3/transformer/VideoEncoderSettings$Builder;->bitrate:I

    return-object p0
.end method

.method public setBitrateMode(I)Landroidx/media3/transformer/VideoEncoderSettings$Builder;
    .registers 4

    const/4 v0, 0x1

    if-eq p1, v0, :cond_8

    const/4 v1, 0x2

    if-ne p1, v1, :cond_7

    goto :goto_8

    :cond_7
    const/4 v0, 0x0

    .line 134
    :cond_8
    :goto_8
    invoke-static {v0}, Landroidx/media3/common/util/Assertions;->checkArgument(Z)V

    .line 135
    iput p1, p0, Landroidx/media3/transformer/VideoEncoderSettings$Builder;->bitrateMode:I

    return-object p0
.end method

.method public setEncoderPerformanceParameters(II)Landroidx/media3/transformer/VideoEncoderSettings$Builder;
    .registers 7

    const/4 v0, 0x1

    const/4 v1, 0x0

    const/4 v2, -0x2

    if-ne p1, v2, :cond_7

    move v3, v0

    goto :goto_8

    :cond_7
    move v3, v1

    :goto_8
    if-ne p2, v2, :cond_c

    move v2, v0

    goto :goto_d

    :cond_c
    move v2, v1

    :goto_d
    if-ne v3, v2, :cond_10

    goto :goto_11

    :cond_10
    move v0, v1

    .line 188
    :goto_11
    invoke-static {v0}, Landroidx/media3/common/util/Assertions;->checkArgument(Z)V

    .line 189
    iput p1, p0, Landroidx/media3/transformer/VideoEncoderSettings$Builder;->operatingRate:I

    .line 190
    iput p2, p0, Landroidx/media3/transformer/VideoEncoderSettings$Builder;->priority:I

    return-object p0
.end method

.method public setEncodingProfileLevel(II)Landroidx/media3/transformer/VideoEncoderSettings$Builder;
    .registers 3

    .line 155
    iput p1, p0, Landroidx/media3/transformer/VideoEncoderSettings$Builder;->profile:I

    .line 156
    iput p2, p0, Landroidx/media3/transformer/VideoEncoderSettings$Builder;->level:I

    return-object p0
.end method

.method public setiFrameIntervalSeconds(F)Landroidx/media3/transformer/VideoEncoderSettings$Builder;
    .registers 2

    .line 169
    iput p1, p0, Landroidx/media3/transformer/VideoEncoderSettings$Builder;->iFrameIntervalSeconds:F

    return-object p0
.end method
