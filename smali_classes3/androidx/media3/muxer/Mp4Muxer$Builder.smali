.class public final Landroidx/media3/muxer/Mp4Muxer$Builder;
.super Ljava/lang/Object;
.source "Mp4Muxer.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Landroidx/media3/muxer/Mp4Muxer;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x19
    name = "Builder"
.end annotation


# instance fields
.field private annexBToAvccConverter:Landroidx/media3/muxer/AnnexBToAvccConverter;

.field private attemptStreamableOutputEnabled:Z

.field private editableVideoParameters:Landroidx/media3/muxer/Mp4Muxer$EditableVideoParameters;

.field private lastSampleDurationBehavior:I

.field private outputFileFormat:I

.field private final outputStream:Ljava/io/FileOutputStream;

.field private sampleBatchingEnabled:Z

.field private sampleCopyEnabled:Z


# direct methods
.method public constructor <init>(Ljava/io/FileOutputStream;)V
    .registers 2

    .line 213
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 214
    iput-object p1, p0, Landroidx/media3/muxer/Mp4Muxer$Builder;->outputStream:Ljava/io/FileOutputStream;

    const/4 p1, 0x1

    .line 215
    iput p1, p0, Landroidx/media3/muxer/Mp4Muxer$Builder;->lastSampleDurationBehavior:I

    .line 217
    iput-boolean p1, p0, Landroidx/media3/muxer/Mp4Muxer$Builder;->sampleCopyEnabled:Z

    .line 218
    iput-boolean p1, p0, Landroidx/media3/muxer/Mp4Muxer$Builder;->sampleBatchingEnabled:Z

    .line 219
    iput-boolean p1, p0, Landroidx/media3/muxer/Mp4Muxer$Builder;->attemptStreamableOutputEnabled:Z

    const/4 p1, 0x0

    .line 220
    iput p1, p0, Landroidx/media3/muxer/Mp4Muxer$Builder;->outputFileFormat:I

    return-void
.end method


# virtual methods
.method public build()Landroidx/media3/muxer/Mp4Muxer;
    .registers 14

    .line 320
    iget v0, p0, Landroidx/media3/muxer/Mp4Muxer$Builder;->outputFileFormat:I

    .line 322
    iget-object v1, p0, Landroidx/media3/muxer/Mp4Muxer$Builder;->editableVideoParameters:Landroidx/media3/muxer/Mp4Muxer$EditableVideoParameters;

    const/4 v2, 0x0

    const/4 v3, 0x1

    if-ne v0, v3, :cond_b

    if-eqz v1, :cond_e

    goto :goto_d

    :cond_b
    if-nez v1, :cond_e

    :goto_d
    move v2, v3

    :cond_e
    const-string v0, "EditablevideoParameters must be set for FILE_FORMAT_EDITABLE_VIDEO"

    .line 319
    invoke-static {v2, v0}, Landroidx/media3/common/util/Assertions;->checkArgument(ZLjava/lang/Object;)V

    .line 324
    new-instance v3, Landroidx/media3/muxer/Mp4Muxer;

    iget-object v4, p0, Landroidx/media3/muxer/Mp4Muxer$Builder;->outputStream:Ljava/io/FileOutputStream;

    iget v5, p0, Landroidx/media3/muxer/Mp4Muxer$Builder;->lastSampleDurationBehavior:I

    .line 327
    iget-object v0, p0, Landroidx/media3/muxer/Mp4Muxer$Builder;->annexBToAvccConverter:Landroidx/media3/muxer/AnnexBToAvccConverter;

    if-nez v0, :cond_1f

    sget-object v0, Landroidx/media3/muxer/AnnexBToAvccConverter;->DEFAULT:Landroidx/media3/muxer/AnnexBToAvccConverter;

    :cond_1f
    move-object v6, v0

    iget-boolean v7, p0, Landroidx/media3/muxer/Mp4Muxer$Builder;->sampleCopyEnabled:Z

    iget-boolean v8, p0, Landroidx/media3/muxer/Mp4Muxer$Builder;->sampleBatchingEnabled:Z

    iget-boolean v9, p0, Landroidx/media3/muxer/Mp4Muxer$Builder;->attemptStreamableOutputEnabled:Z

    iget v10, p0, Landroidx/media3/muxer/Mp4Muxer$Builder;->outputFileFormat:I

    iget-object v11, p0, Landroidx/media3/muxer/Mp4Muxer$Builder;->editableVideoParameters:Landroidx/media3/muxer/Mp4Muxer$EditableVideoParameters;

    const/4 v12, 0x0

    invoke-direct/range {v3 .. v12}, Landroidx/media3/muxer/Mp4Muxer;-><init>(Ljava/io/FileOutputStream;ILandroidx/media3/muxer/AnnexBToAvccConverter;ZZZILandroidx/media3/muxer/Mp4Muxer$EditableVideoParameters;Landroidx/media3/muxer/Mp4Muxer$1;)V

    return-object v3
.end method

.method public setAnnexBToAvccConverter(Landroidx/media3/muxer/AnnexBToAvccConverter;)Landroidx/media3/muxer/Mp4Muxer$Builder;
    .registers 2

    .line 245
    iput-object p1, p0, Landroidx/media3/muxer/Mp4Muxer$Builder;->annexBToAvccConverter:Landroidx/media3/muxer/AnnexBToAvccConverter;

    return-object p0
.end method

.method public setAttemptStreamableOutputEnabled(Z)Landroidx/media3/muxer/Mp4Muxer$Builder;
    .registers 2

    .line 291
    iput-boolean p1, p0, Landroidx/media3/muxer/Mp4Muxer$Builder;->attemptStreamableOutputEnabled:Z

    return-object p0
.end method

.method public setEditableVideoParameters(Landroidx/media3/muxer/Mp4Muxer$EditableVideoParameters;)Landroidx/media3/muxer/Mp4Muxer$Builder;
    .registers 2

    .line 313
    iput-object p1, p0, Landroidx/media3/muxer/Mp4Muxer$Builder;->editableVideoParameters:Landroidx/media3/muxer/Mp4Muxer$EditableVideoParameters;

    return-object p0
.end method

.method public setLastSampleDurationBehavior(I)Landroidx/media3/muxer/Mp4Muxer$Builder;
    .registers 2

    .line 232
    iput p1, p0, Landroidx/media3/muxer/Mp4Muxer$Builder;->lastSampleDurationBehavior:I

    return-object p0
.end method

.method public setOutputFileFormat(I)Landroidx/media3/muxer/Mp4Muxer$Builder;
    .registers 2

    .line 305
    iput p1, p0, Landroidx/media3/muxer/Mp4Muxer$Builder;->outputFileFormat:I

    return-object p0
.end method

.method public setSampleBatchingEnabled(Z)Landroidx/media3/muxer/Mp4Muxer$Builder;
    .registers 2

    .line 276
    iput-boolean p1, p0, Landroidx/media3/muxer/Mp4Muxer$Builder;->sampleBatchingEnabled:Z

    return-object p0
.end method

.method public setSampleCopyEnabled(Z)Landroidx/media3/muxer/Mp4Muxer$Builder;
    .registers 2

    .line 261
    iput-boolean p1, p0, Landroidx/media3/muxer/Mp4Muxer$Builder;->sampleCopyEnabled:Z

    return-object p0
.end method
