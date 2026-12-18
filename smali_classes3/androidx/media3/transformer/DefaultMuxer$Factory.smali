.class public final Landroidx/media3/transformer/DefaultMuxer$Factory;
.super Ljava/lang/Object;
.source "DefaultMuxer.java"

# interfaces
.implements Landroidx/media3/muxer/Muxer$Factory;


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Landroidx/media3/transformer/DefaultMuxer;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x19
    name = "Factory"
.end annotation


# instance fields
.field private final muxerFactory:Landroidx/media3/transformer/FrameworkMuxer$Factory;


# direct methods
.method public constructor <init>()V
    .registers 2

    .line 38
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 39
    new-instance v0, Landroidx/media3/transformer/FrameworkMuxer$Factory;

    invoke-direct {v0}, Landroidx/media3/transformer/FrameworkMuxer$Factory;-><init>()V

    iput-object v0, p0, Landroidx/media3/transformer/DefaultMuxer$Factory;->muxerFactory:Landroidx/media3/transformer/FrameworkMuxer$Factory;

    return-void
.end method

.method public constructor <init>(J)V
    .registers 4
    .annotation runtime Ljava/lang/Deprecated;
    .end annotation

    .line 47
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 48
    new-instance v0, Landroidx/media3/transformer/FrameworkMuxer$Factory;

    invoke-direct {v0}, Landroidx/media3/transformer/FrameworkMuxer$Factory;-><init>()V

    .line 49
    invoke-static {p1, p2}, Landroidx/media3/common/util/Util;->msToUs(J)J

    move-result-wide p1

    invoke-virtual {v0, p1, p2}, Landroidx/media3/transformer/FrameworkMuxer$Factory;->setVideoDurationUs(J)Landroidx/media3/transformer/FrameworkMuxer$Factory;

    move-result-object p1

    iput-object p1, p0, Landroidx/media3/transformer/DefaultMuxer$Factory;->muxerFactory:Landroidx/media3/transformer/FrameworkMuxer$Factory;

    return-void
.end method


# virtual methods
.method public create(Ljava/lang/String;)Landroidx/media3/muxer/Muxer;
    .registers 4
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Landroidx/media3/muxer/Muxer$MuxerException;
        }
    .end annotation

    .line 70
    new-instance v0, Landroidx/media3/transformer/DefaultMuxer;

    iget-object v1, p0, Landroidx/media3/transformer/DefaultMuxer$Factory;->muxerFactory:Landroidx/media3/transformer/FrameworkMuxer$Factory;

    invoke-virtual {v1, p1}, Landroidx/media3/transformer/FrameworkMuxer$Factory;->create(Ljava/lang/String;)Landroidx/media3/transformer/FrameworkMuxer;

    move-result-object p1

    const/4 v1, 0x0

    invoke-direct {v0, p1, v1}, Landroidx/media3/transformer/DefaultMuxer;-><init>(Landroidx/media3/muxer/Muxer;Landroidx/media3/transformer/DefaultMuxer$1;)V

    return-object v0
.end method

.method public getSupportedSampleMimeTypes(I)Lcom/google/common/collect/ImmutableList;
    .registers 3
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(I)",
            "Lcom/google/common/collect/ImmutableList<",
            "Ljava/lang/String;",
            ">;"
        }
    .end annotation

    .line 75
    iget-object v0, p0, Landroidx/media3/transformer/DefaultMuxer$Factory;->muxerFactory:Landroidx/media3/transformer/FrameworkMuxer$Factory;

    invoke-virtual {v0, p1}, Landroidx/media3/transformer/FrameworkMuxer$Factory;->getSupportedSampleMimeTypes(I)Lcom/google/common/collect/ImmutableList;

    move-result-object p1

    return-object p1
.end method

.method public setVideoDurationUs(J)Landroidx/media3/transformer/DefaultMuxer$Factory;
    .registers 4

    .line 64
    iget-object v0, p0, Landroidx/media3/transformer/DefaultMuxer$Factory;->muxerFactory:Landroidx/media3/transformer/FrameworkMuxer$Factory;

    invoke-virtual {v0, p1, p2}, Landroidx/media3/transformer/FrameworkMuxer$Factory;->setVideoDurationUs(J)Landroidx/media3/transformer/FrameworkMuxer$Factory;

    return-object p0
.end method
