.class final Landroidx/media3/transformer/TransformerInternal$AssetLoaderInputTracker;
.super Ljava/lang/Object;
.source "TransformerInternal.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Landroidx/media3/transformer/TransformerInternal;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x1a
    name = "AssetLoaderInputTracker"
.end annotation

.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Landroidx/media3/transformer/TransformerInternal$AssetLoaderInputTracker$SequenceMetadata;
    }
.end annotation


# instance fields
.field private final sequencesMetadata:Ljava/util/List;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/List<",
            "Landroidx/media3/transformer/TransformerInternal$AssetLoaderInputTracker$SequenceMetadata;",
            ">;"
        }
    .end annotation
.end field

.field private final trackTypeToNumberOfRegisteredGraphInput:Landroid/util/SparseArray;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Landroid/util/SparseArray<",
            "Ljava/lang/Integer;",
            ">;"
        }
    .end annotation
.end field

.field private final trackTypeToSampleExporter:Landroid/util/SparseArray;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Landroid/util/SparseArray<",
            "Landroidx/media3/transformer/SampleExporter;",
            ">;"
        }
    .end annotation
.end field

.field private final trackTypeToShouldTranscode:Landroid/util/SparseArray;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Landroid/util/SparseArray<",
            "Ljava/lang/Boolean;",
            ">;"
        }
    .end annotation
.end field


# direct methods
.method public constructor <init>(Landroidx/media3/transformer/Composition;)V
    .registers 5

    .line 871
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 872
    new-instance v0, Ljava/util/ArrayList;

    invoke-direct {v0}, Ljava/util/ArrayList;-><init>()V

    iput-object v0, p0, Landroidx/media3/transformer/TransformerInternal$AssetLoaderInputTracker;->sequencesMetadata:Ljava/util/List;

    const/4 v0, 0x0

    .line 873
    :goto_b
    iget-object v1, p1, Landroidx/media3/transformer/Composition;->sequences:Lcom/google/common/collect/ImmutableList;

    invoke-virtual {v1}, Lcom/google/common/collect/ImmutableList;->size()I

    move-result v1

    if-ge v0, v1, :cond_20

    .line 874
    iget-object v1, p0, Landroidx/media3/transformer/TransformerInternal$AssetLoaderInputTracker;->sequencesMetadata:Ljava/util/List;

    new-instance v2, Landroidx/media3/transformer/TransformerInternal$AssetLoaderInputTracker$SequenceMetadata;

    invoke-direct {v2}, Landroidx/media3/transformer/TransformerInternal$AssetLoaderInputTracker$SequenceMetadata;-><init>()V

    invoke-interface {v1, v2}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    add-int/lit8 v0, v0, 0x1

    goto :goto_b

    .line 876
    :cond_20
    new-instance p1, Landroid/util/SparseArray;

    invoke-direct {p1}, Landroid/util/SparseArray;-><init>()V

    iput-object p1, p0, Landroidx/media3/transformer/TransformerInternal$AssetLoaderInputTracker;->trackTypeToSampleExporter:Landroid/util/SparseArray;

    .line 877
    new-instance p1, Landroid/util/SparseArray;

    invoke-direct {p1}, Landroid/util/SparseArray;-><init>()V

    iput-object p1, p0, Landroidx/media3/transformer/TransformerInternal$AssetLoaderInputTracker;->trackTypeToShouldTranscode:Landroid/util/SparseArray;

    .line 878
    new-instance p1, Landroid/util/SparseArray;

    invoke-direct {p1}, Landroid/util/SparseArray;-><init>()V

    iput-object p1, p0, Landroidx/media3/transformer/TransformerInternal$AssetLoaderInputTracker;->trackTypeToNumberOfRegisteredGraphInput:Landroid/util/SparseArray;

    return-void
.end method


# virtual methods
.method public getAssetLoaderInputFormat(II)Landroidx/media3/common/Format;
    .registers 4

    .line 886
    iget-object v0, p0, Landroidx/media3/transformer/TransformerInternal$AssetLoaderInputTracker;->sequencesMetadata:Ljava/util/List;

    .line 887
    invoke-interface {v0, p1}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object p1

    check-cast p1, Landroidx/media3/transformer/TransformerInternal$AssetLoaderInputTracker$SequenceMetadata;

    iget-object p1, p1, Landroidx/media3/transformer/TransformerInternal$AssetLoaderInputTracker$SequenceMetadata;->trackTypeToFirstAssetLoaderInputFormat:Landroid/util/SparseArray;

    .line 888
    invoke-static {p1, p2}, Landroidx/media3/common/util/Util;->contains(Landroid/util/SparseArray;I)Z

    move-result v0

    invoke-static {v0}, Landroidx/media3/common/util/Assertions;->checkState(Z)V

    .line 889
    invoke-virtual {p1, p2}, Landroid/util/SparseArray;->get(I)Ljava/lang/Object;

    move-result-object p1

    check-cast p1, Landroidx/media3/common/Format;

    return-object p1
.end method

.method public getIndexForPrimarySequence(I)I
    .registers 4

    .line 941
    invoke-virtual {p0}, Landroidx/media3/transformer/TransformerInternal$AssetLoaderInputTracker;->hasRegisteredAllTracks()Z

    move-result v0

    const-string v1, "Primary track can only be queried after all tracks are added."

    .line 940
    invoke-static {v0, v1}, Landroidx/media3/common/util/Assertions;->checkState(ZLjava/lang/Object;)V

    const/4 v0, 0x0

    .line 943
    :goto_a
    iget-object v1, p0, Landroidx/media3/transformer/TransformerInternal$AssetLoaderInputTracker;->sequencesMetadata:Ljava/util/List;

    invoke-interface {v1}, Ljava/util/List;->size()I

    move-result v1

    if-ge v0, v1, :cond_26

    .line 944
    iget-object v1, p0, Landroidx/media3/transformer/TransformerInternal$AssetLoaderInputTracker;->sequencesMetadata:Ljava/util/List;

    .line 945
    invoke-interface {v1, v0}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Landroidx/media3/transformer/TransformerInternal$AssetLoaderInputTracker$SequenceMetadata;

    iget-object v1, v1, Landroidx/media3/transformer/TransformerInternal$AssetLoaderInputTracker$SequenceMetadata;->trackTypeToFirstAssetLoaderInputFormat:Landroid/util/SparseArray;

    .line 946
    invoke-static {v1, p1}, Landroidx/media3/common/util/Util;->contains(Landroid/util/SparseArray;I)Z

    move-result v1

    if-eqz v1, :cond_23

    return v0

    :cond_23
    add-int/lit8 v0, v0, 0x1

    goto :goto_a

    :cond_26
    const/4 p1, -0x1

    return p1
.end method

.method public getOutputTrackCount()I
    .registers 7

    const/4 v0, 0x0

    move v1, v0

    move v2, v1

    .line 1001
    :goto_3
    iget-object v3, p0, Landroidx/media3/transformer/TransformerInternal$AssetLoaderInputTracker;->sequencesMetadata:Ljava/util/List;

    invoke-interface {v3}, Ljava/util/List;->size()I

    move-result v3

    if-ge v0, v3, :cond_28

    .line 1002
    iget-object v3, p0, Landroidx/media3/transformer/TransformerInternal$AssetLoaderInputTracker;->sequencesMetadata:Ljava/util/List;

    .line 1003
    invoke-interface {v3, v0}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object v3

    check-cast v3, Landroidx/media3/transformer/TransformerInternal$AssetLoaderInputTracker$SequenceMetadata;

    iget-object v3, v3, Landroidx/media3/transformer/TransformerInternal$AssetLoaderInputTracker$SequenceMetadata;->trackTypeToFirstAssetLoaderInputFormat:Landroid/util/SparseArray;

    const/4 v4, 0x1

    .line 1004
    invoke-static {v3, v4}, Landroidx/media3/common/util/Util;->contains(Landroid/util/SparseArray;I)Z

    move-result v5

    if-eqz v5, :cond_1d

    move v1, v4

    :cond_1d
    const/4 v5, 0x2

    .line 1007
    invoke-static {v3, v5}, Landroidx/media3/common/util/Util;->contains(Landroid/util/SparseArray;I)Z

    move-result v3

    if-eqz v3, :cond_25

    move v2, v4

    :cond_25
    add-int/lit8 v0, v0, 0x1

    goto :goto_3

    :cond_28
    add-int/2addr v1, v2

    return v1
.end method

.method public getSampleExporter(I)Landroidx/media3/transformer/SampleExporter;
    .registers 3

    .line 1063
    iget-object v0, p0, Landroidx/media3/transformer/TransformerInternal$AssetLoaderInputTracker;->trackTypeToSampleExporter:Landroid/util/SparseArray;

    invoke-virtual {v0, p1}, Landroid/util/SparseArray;->get(I)Ljava/lang/Object;

    move-result-object p1

    check-cast p1, Landroidx/media3/transformer/SampleExporter;

    return-object p1
.end method

.method public hasAllTrackCounts()Z
    .registers 5

    const/4 v0, 0x0

    move v1, v0

    .line 913
    :goto_2
    iget-object v2, p0, Landroidx/media3/transformer/TransformerInternal$AssetLoaderInputTracker;->sequencesMetadata:Ljava/util/List;

    invoke-interface {v2}, Ljava/util/List;->size()I

    move-result v2

    if-ge v1, v2, :cond_1b

    .line 914
    iget-object v2, p0, Landroidx/media3/transformer/TransformerInternal$AssetLoaderInputTracker;->sequencesMetadata:Ljava/util/List;

    invoke-interface {v2, v1}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Landroidx/media3/transformer/TransformerInternal$AssetLoaderInputTracker$SequenceMetadata;

    iget v2, v2, Landroidx/media3/transformer/TransformerInternal$AssetLoaderInputTracker$SequenceMetadata;->requiredTrackCount:I

    const/4 v3, -0x1

    if-ne v2, v3, :cond_18

    return v0

    :cond_18
    add-int/lit8 v1, v1, 0x1

    goto :goto_2

    :cond_1b
    const/4 v0, 0x1

    return v0
.end method

.method public hasAssociatedAllTracksWithGraphInput(I)Z
    .registers 6

    const/4 v0, 0x0

    move v1, v0

    move v2, v1

    .line 989
    :goto_3
    iget-object v3, p0, Landroidx/media3/transformer/TransformerInternal$AssetLoaderInputTracker;->sequencesMetadata:Ljava/util/List;

    invoke-interface {v3}, Ljava/util/List;->size()I

    move-result v3

    if-ge v1, v3, :cond_20

    .line 990
    iget-object v3, p0, Landroidx/media3/transformer/TransformerInternal$AssetLoaderInputTracker;->sequencesMetadata:Ljava/util/List;

    invoke-interface {v3, v1}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object v3

    check-cast v3, Landroidx/media3/transformer/TransformerInternal$AssetLoaderInputTracker$SequenceMetadata;

    iget-object v3, v3, Landroidx/media3/transformer/TransformerInternal$AssetLoaderInputTracker$SequenceMetadata;->trackTypeToFirstAssetLoaderInputFormat:Landroid/util/SparseArray;

    invoke-static {v3, p1}, Landroidx/media3/common/util/Util;->contains(Landroid/util/SparseArray;I)Z

    move-result v3

    if-eqz v3, :cond_1d

    add-int/lit8 v2, v2, 0x1

    :cond_1d
    add-int/lit8 v1, v1, 0x1

    goto :goto_3

    .line 994
    :cond_20
    iget-object v1, p0, Landroidx/media3/transformer/TransformerInternal$AssetLoaderInputTracker;->trackTypeToNumberOfRegisteredGraphInput:Landroid/util/SparseArray;

    invoke-virtual {v1, p1}, Landroid/util/SparseArray;->get(I)Ljava/lang/Object;

    move-result-object p1

    check-cast p1, Ljava/lang/Integer;

    invoke-virtual {p1}, Ljava/lang/Integer;->intValue()I

    move-result p1

    if-ne p1, v2, :cond_30

    const/4 p1, 0x1

    return p1

    :cond_30
    return v0
.end method

.method public hasMultipleConcurrentVideoTracks()Z
    .registers 6

    .line 1019
    iget-object v0, p0, Landroidx/media3/transformer/TransformerInternal$AssetLoaderInputTracker;->sequencesMetadata:Ljava/util/List;

    invoke-interface {v0}, Ljava/util/List;->size()I

    move-result v0

    const/4 v1, 0x0

    const/4 v2, 0x2

    if-ge v0, v2, :cond_b

    return v1

    :cond_b
    move v0, v1

    move v3, v0

    .line 1024
    :goto_d
    iget-object v4, p0, Landroidx/media3/transformer/TransformerInternal$AssetLoaderInputTracker;->sequencesMetadata:Ljava/util/List;

    invoke-interface {v4}, Ljava/util/List;->size()I

    move-result v4

    if-ge v0, v4, :cond_2a

    .line 1025
    iget-object v4, p0, Landroidx/media3/transformer/TransformerInternal$AssetLoaderInputTracker;->sequencesMetadata:Ljava/util/List;

    .line 1026
    invoke-interface {v4, v0}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object v4

    check-cast v4, Landroidx/media3/transformer/TransformerInternal$AssetLoaderInputTracker$SequenceMetadata;

    iget-object v4, v4, Landroidx/media3/transformer/TransformerInternal$AssetLoaderInputTracker$SequenceMetadata;->trackTypeToFirstAssetLoaderInputFormat:Landroid/util/SparseArray;

    .line 1025
    invoke-static {v4, v2}, Landroidx/media3/common/util/Util;->contains(Landroid/util/SparseArray;I)Z

    move-result v4

    if-eqz v4, :cond_27

    add-int/lit8 v3, v3, 0x1

    :cond_27
    add-int/lit8 v0, v0, 0x1

    goto :goto_d

    :cond_2a
    const/4 v0, 0x1

    if-le v3, v0, :cond_2e

    return v0

    :cond_2e
    return v1
.end method

.method public hasRegisteredAllTracks()Z
    .registers 5

    .line 958
    invoke-virtual {p0}, Landroidx/media3/transformer/TransformerInternal$AssetLoaderInputTracker;->hasAllTrackCounts()Z

    move-result v0

    const/4 v1, 0x0

    if-nez v0, :cond_8

    return v1

    :cond_8
    move v0, v1

    .line 961
    :goto_9
    iget-object v2, p0, Landroidx/media3/transformer/TransformerInternal$AssetLoaderInputTracker;->sequencesMetadata:Ljava/util/List;

    invoke-interface {v2}, Ljava/util/List;->size()I

    move-result v2

    if-ge v0, v2, :cond_27

    .line 962
    iget-object v2, p0, Landroidx/media3/transformer/TransformerInternal$AssetLoaderInputTracker;->sequencesMetadata:Ljava/util/List;

    invoke-interface {v2, v0}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Landroidx/media3/transformer/TransformerInternal$AssetLoaderInputTracker$SequenceMetadata;

    .line 963
    iget v3, v2, Landroidx/media3/transformer/TransformerInternal$AssetLoaderInputTracker$SequenceMetadata;->requiredTrackCount:I

    iget-object v2, v2, Landroidx/media3/transformer/TransformerInternal$AssetLoaderInputTracker$SequenceMetadata;->trackTypeToFirstAssetLoaderInputFormat:Landroid/util/SparseArray;

    .line 964
    invoke-virtual {v2}, Landroid/util/SparseArray;->size()I

    move-result v2

    if-eq v3, v2, :cond_24

    return v1

    :cond_24
    add-int/lit8 v0, v0, 0x1

    goto :goto_9

    :cond_27
    const/4 v0, 0x1

    return v0
.end method

.method public registerGraphInput(I)V
    .registers 4

    .line 977
    iget-object v0, p0, Landroidx/media3/transformer/TransformerInternal$AssetLoaderInputTracker;->trackTypeToNumberOfRegisteredGraphInput:Landroid/util/SparseArray;

    invoke-static {v0, p1}, Landroidx/media3/common/util/Util;->contains(Landroid/util/SparseArray;I)Z

    move-result v0

    const/4 v1, 0x1

    if-eqz v0, :cond_16

    .line 978
    iget-object v0, p0, Landroidx/media3/transformer/TransformerInternal$AssetLoaderInputTracker;->trackTypeToNumberOfRegisteredGraphInput:Landroid/util/SparseArray;

    invoke-virtual {v0, p1}, Landroid/util/SparseArray;->get(I)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Ljava/lang/Integer;

    invoke-virtual {v0}, Ljava/lang/Integer;->intValue()I

    move-result v0

    add-int/2addr v1, v0

    .line 980
    :cond_16
    iget-object v0, p0, Landroidx/media3/transformer/TransformerInternal$AssetLoaderInputTracker;->trackTypeToNumberOfRegisteredGraphInput:Landroid/util/SparseArray;

    invoke-static {v1}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v1

    invoke-virtual {v0, p1, v1}, Landroid/util/SparseArray;->put(ILjava/lang/Object;)V

    return-void
.end method

.method public registerSampleExporter(ILandroidx/media3/transformer/SampleExporter;)V
    .registers 5

    .line 1035
    iget-object v0, p0, Landroidx/media3/transformer/TransformerInternal$AssetLoaderInputTracker;->trackTypeToSampleExporter:Landroid/util/SparseArray;

    .line 1036
    invoke-static {v0, p1}, Landroidx/media3/common/util/Util;->contains(Landroid/util/SparseArray;I)Z

    move-result v0

    xor-int/lit8 v0, v0, 0x1

    const-string v1, "Exactly one SampleExporter can be added for each track type."

    .line 1035
    invoke-static {v0, v1}, Landroidx/media3/common/util/Assertions;->checkState(ZLjava/lang/Object;)V

    .line 1038
    iget-object v0, p0, Landroidx/media3/transformer/TransformerInternal$AssetLoaderInputTracker;->trackTypeToSampleExporter:Landroid/util/SparseArray;

    invoke-virtual {v0, p1, p2}, Landroid/util/SparseArray;->put(ILjava/lang/Object;)V

    return-void
.end method

.method public registerTrack(ILandroidx/media3/common/Format;)V
    .registers 5

    .line 926
    iget-object v0, p2, Landroidx/media3/common/Format;->sampleMimeType:Ljava/lang/String;

    invoke-static {v0}, Landroidx/media3/transformer/TransformerUtil;->getProcessedTrackType(Ljava/lang/String;)I

    move-result v0

    .line 927
    iget-object v1, p0, Landroidx/media3/transformer/TransformerInternal$AssetLoaderInputTracker;->sequencesMetadata:Ljava/util/List;

    .line 928
    invoke-interface {v1, p1}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object p1

    check-cast p1, Landroidx/media3/transformer/TransformerInternal$AssetLoaderInputTracker$SequenceMetadata;

    iget-object p1, p1, Landroidx/media3/transformer/TransformerInternal$AssetLoaderInputTracker$SequenceMetadata;->trackTypeToFirstAssetLoaderInputFormat:Landroid/util/SparseArray;

    .line 929
    invoke-static {p1, v0}, Landroidx/media3/common/util/Util;->contains(Landroid/util/SparseArray;I)Z

    move-result v1

    xor-int/lit8 v1, v1, 0x1

    invoke-static {v1}, Landroidx/media3/common/util/Assertions;->checkState(Z)V

    .line 930
    invoke-virtual {p1, v0, p2}, Landroid/util/SparseArray;->put(ILjava/lang/Object;)V

    return-void
.end method

.method public sequenceHasMultipleTracks(I)Z
    .registers 3

    .line 897
    iget-object v0, p0, Landroidx/media3/transformer/TransformerInternal$AssetLoaderInputTracker;->sequencesMetadata:Ljava/util/List;

    invoke-interface {v0, p1}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object p1

    check-cast p1, Landroidx/media3/transformer/TransformerInternal$AssetLoaderInputTracker$SequenceMetadata;

    iget-object p1, p1, Landroidx/media3/transformer/TransformerInternal$AssetLoaderInputTracker$SequenceMetadata;->trackTypeToFirstAssetLoaderInputFormat:Landroid/util/SparseArray;

    invoke-virtual {p1}, Landroid/util/SparseArray;->size()I

    move-result p1

    const/4 v0, 0x1

    if-le p1, v0, :cond_12

    return v0

    :cond_12
    const/4 p1, 0x0

    return p1
.end method

.method public setShouldTranscode(IZ)V
    .registers 5

    .line 1043
    iget-object v0, p0, Landroidx/media3/transformer/TransformerInternal$AssetLoaderInputTracker;->trackTypeToShouldTranscode:Landroid/util/SparseArray;

    invoke-static {v0, p1}, Landroidx/media3/common/util/Util;->contains(Landroid/util/SparseArray;I)Z

    move-result v0

    .line 1047
    iget-object v1, p0, Landroidx/media3/transformer/TransformerInternal$AssetLoaderInputTracker;->trackTypeToShouldTranscode:Landroid/util/SparseArray;

    if-eqz v0, :cond_1d

    .line 1044
    invoke-virtual {v1, p1}, Landroid/util/SparseArray;->get(I)Ljava/lang/Object;

    move-result-object p1

    check-cast p1, Ljava/lang/Boolean;

    invoke-virtual {p1}, Ljava/lang/Boolean;->booleanValue()Z

    move-result p1

    if-ne p2, p1, :cond_18

    const/4 p1, 0x1

    goto :goto_19

    :cond_18
    const/4 p1, 0x0

    :goto_19
    invoke-static {p1}, Landroidx/media3/common/util/Assertions;->checkState(Z)V

    return-void

    .line 1047
    :cond_1d
    invoke-static {p2}, Ljava/lang/Boolean;->valueOf(Z)Ljava/lang/Boolean;

    move-result-object p2

    invoke-virtual {v1, p1, p2}, Landroid/util/SparseArray;->put(ILjava/lang/Object;)V

    return-void
.end method

.method public setTrackCount(II)V
    .registers 4

    .line 905
    iget-object v0, p0, Landroidx/media3/transformer/TransformerInternal$AssetLoaderInputTracker;->sequencesMetadata:Ljava/util/List;

    invoke-interface {v0, p1}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object p1

    check-cast p1, Landroidx/media3/transformer/TransformerInternal$AssetLoaderInputTracker$SequenceMetadata;

    iput p2, p1, Landroidx/media3/transformer/TransformerInternal$AssetLoaderInputTracker$SequenceMetadata;->requiredTrackCount:I

    return-void
.end method

.method public shouldTranscode(I)Z
    .registers 3

    .line 1052
    iget-object v0, p0, Landroidx/media3/transformer/TransformerInternal$AssetLoaderInputTracker;->trackTypeToShouldTranscode:Landroid/util/SparseArray;

    invoke-static {v0, p1}, Landroidx/media3/common/util/Util;->contains(Landroid/util/SparseArray;I)Z

    move-result v0

    invoke-static {v0}, Landroidx/media3/common/util/Assertions;->checkState(Z)V

    .line 1053
    iget-object v0, p0, Landroidx/media3/transformer/TransformerInternal$AssetLoaderInputTracker;->trackTypeToShouldTranscode:Landroid/util/SparseArray;

    invoke-virtual {v0, p1}, Landroid/util/SparseArray;->get(I)Ljava/lang/Object;

    move-result-object p1

    check-cast p1, Ljava/lang/Boolean;

    invoke-virtual {p1}, Ljava/lang/Boolean;->booleanValue()Z

    move-result p1

    return p1
.end method
