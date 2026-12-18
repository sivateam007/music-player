.class public final Landroidx/media3/muxer/FragmentedMp4Muxer$Builder;
.super Ljava/lang/Object;
.source "FragmentedMp4Muxer.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Landroidx/media3/muxer/FragmentedMp4Muxer;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x19
    name = "Builder"
.end annotation


# instance fields
.field private final fileOutputStream:Ljava/io/FileOutputStream;

.field private fragmentDurationMs:J

.field private sampleCopyEnabled:Z


# direct methods
.method public constructor <init>(Ljava/io/FileOutputStream;)V
    .registers 4

    .line 99
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 100
    iput-object p1, p0, Landroidx/media3/muxer/FragmentedMp4Muxer$Builder;->fileOutputStream:Ljava/io/FileOutputStream;

    const-wide/16 v0, 0x7d0

    .line 101
    iput-wide v0, p0, Landroidx/media3/muxer/FragmentedMp4Muxer$Builder;->fragmentDurationMs:J

    const/4 p1, 0x1

    .line 102
    iput-boolean p1, p0, Landroidx/media3/muxer/FragmentedMp4Muxer$Builder;->sampleCopyEnabled:Z

    return-void
.end method


# virtual methods
.method public build()Landroidx/media3/muxer/FragmentedMp4Muxer;
    .registers 7

    .line 137
    new-instance v0, Landroidx/media3/muxer/FragmentedMp4Muxer;

    iget-object v1, p0, Landroidx/media3/muxer/FragmentedMp4Muxer$Builder;->fileOutputStream:Ljava/io/FileOutputStream;

    iget-wide v2, p0, Landroidx/media3/muxer/FragmentedMp4Muxer$Builder;->fragmentDurationMs:J

    iget-boolean v4, p0, Landroidx/media3/muxer/FragmentedMp4Muxer$Builder;->sampleCopyEnabled:Z

    const/4 v5, 0x0

    invoke-direct/range {v0 .. v5}, Landroidx/media3/muxer/FragmentedMp4Muxer;-><init>(Ljava/io/FileOutputStream;JZLandroidx/media3/muxer/FragmentedMp4Muxer$1;)V

    return-object v0
.end method

.method public setFragmentDurationMs(J)Landroidx/media3/muxer/FragmentedMp4Muxer$Builder;
    .registers 3

    .line 115
    iput-wide p1, p0, Landroidx/media3/muxer/FragmentedMp4Muxer$Builder;->fragmentDurationMs:J

    return-object p0
.end method

.method public setSampleCopyEnabled(Z)Landroidx/media3/muxer/FragmentedMp4Muxer$Builder;
    .registers 2

    .line 131
    iput-boolean p1, p0, Landroidx/media3/muxer/FragmentedMp4Muxer$Builder;->sampleCopyEnabled:Z

    return-object p0
.end method
