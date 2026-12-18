.class public Landroidx/media3/muxer/FragmentedMp4Writer$SampleMetadata;
.super Ljava/lang/Object;
.source "FragmentedMp4Writer.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Landroidx/media3/muxer/FragmentedMp4Writer;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x9
    name = "SampleMetadata"
.end annotation


# instance fields
.field public final compositionTimeOffsetVu:I

.field public final durationVu:I

.field public final flags:I

.field public final size:I


# direct methods
.method public constructor <init>(IIII)V
    .registers 5

    .line 58
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 59
    iput p1, p0, Landroidx/media3/muxer/FragmentedMp4Writer$SampleMetadata;->durationVu:I

    .line 60
    iput p2, p0, Landroidx/media3/muxer/FragmentedMp4Writer$SampleMetadata;->size:I

    .line 61
    iput p3, p0, Landroidx/media3/muxer/FragmentedMp4Writer$SampleMetadata;->flags:I

    .line 62
    iput p4, p0, Landroidx/media3/muxer/FragmentedMp4Writer$SampleMetadata;->compositionTimeOffsetVu:I

    return-void
.end method
