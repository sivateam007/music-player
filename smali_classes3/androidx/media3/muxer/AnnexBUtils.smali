.class final Landroidx/media3/muxer/AnnexBUtils;
.super Ljava/lang/Object;
.source "AnnexBUtils.java"


# static fields
.field private static final THREE_BYTE_NAL_START_CODE_SIZE:I = 0x3


# direct methods
.method private constructor <init>()V
    .registers 1

    .line 28
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method

.method public static doesSampleContainAnnexBNalUnits(Ljava/lang/String;)Z
    .registers 2

    .line 107
    const-string v0, "video/avc"

    invoke-virtual {p0, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-nez v0, :cond_13

    const-string v0, "video/hevc"

    .line 108
    invoke-virtual {p0, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result p0

    if-eqz p0, :cond_11

    goto :goto_13

    :cond_11
    const/4 p0, 0x0

    return p0

    :cond_13
    :goto_13
    const/4 p0, 0x1

    return p0
.end method

.method private static findNalEndIndex(Ljava/nio/ByteBuffer;I)I
    .registers 6

    .line 127
    :goto_0
    invoke-virtual {p0}, Ljava/nio/ByteBuffer;->limit()I

    move-result v0

    add-int/lit8 v0, v0, -0x4

    const/4 v1, 0x1

    if-gt p1, v0, :cond_34

    .line 128
    invoke-virtual {p0, p1}, Ljava/nio/ByteBuffer;->getInt(I)I

    move-result v0

    and-int/lit16 v2, v0, -0x100

    if-eqz v2, :cond_4c

    const/16 v3, 0x100

    if-ne v2, v3, :cond_16

    goto :goto_4c

    :cond_16
    const v2, 0xffffff

    and-int/2addr v2, v0

    if-eqz v2, :cond_32

    if-ne v2, v1, :cond_1f

    goto :goto_32

    :cond_1f
    const v1, 0xffff

    and-int/2addr v1, v0

    if-nez v1, :cond_28

    add-int/lit8 p1, p1, 0x2

    goto :goto_0

    :cond_28
    and-int/lit16 v0, v0, 0xff

    if-nez v0, :cond_2f

    add-int/lit8 p1, p1, 0x3

    goto :goto_0

    :cond_2f
    add-int/lit8 p1, p1, 0x4

    goto :goto_0

    :cond_32
    :goto_32
    add-int/2addr p1, v1

    return p1

    .line 152
    :cond_34
    invoke-virtual {p0}, Ljava/nio/ByteBuffer;->limit()I

    move-result v0

    add-int/lit8 v0, v0, -0x3

    if-ne p1, v0, :cond_4d

    .line 153
    invoke-virtual {p0, p1}, Ljava/nio/ByteBuffer;->getShort(I)S

    move-result v0

    add-int/lit8 v2, p1, 0x2

    .line 154
    invoke-virtual {p0, v2}, Ljava/nio/ByteBuffer;->get(I)B

    move-result v2

    if-nez v0, :cond_4d

    if-eqz v2, :cond_4c

    if-ne v2, v1, :cond_4d

    :cond_4c
    :goto_4c
    return p1

    .line 159
    :cond_4d
    invoke-virtual {p0}, Ljava/nio/ByteBuffer;->limit()I

    move-result p0

    return p0
.end method

.method public static findNalUnits(Ljava/nio/ByteBuffer;)Lcom/google/common/collect/ImmutableList;
    .registers 8
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/nio/ByteBuffer;",
            ")",
            "Lcom/google/common/collect/ImmutableList<",
            "Ljava/nio/ByteBuffer;",
            ">;"
        }
    .end annotation

    .line 40
    invoke-virtual {p0}, Ljava/nio/ByteBuffer;->remaining()I

    move-result v0

    if-nez v0, :cond_b

    .line 41
    invoke-static {}, Lcom/google/common/collect/ImmutableList;->of()Lcom/google/common/collect/ImmutableList;

    move-result-object p0

    return-object p0

    :cond_b
    const/4 v0, 0x0

    .line 47
    invoke-static {p0, v0}, Landroidx/media3/muxer/AnnexBUtils;->skipLeadingZerosAndFindNalStartCodeIndex(Ljava/nio/ByteBuffer;I)I

    move-result v1

    add-int/lit8 v1, v1, 0x3

    .line 52
    new-instance v2, Lcom/google/common/collect/ImmutableList$Builder;

    invoke-direct {v2}, Lcom/google/common/collect/ImmutableList$Builder;-><init>()V

    const/4 v3, 0x1

    move v4, v1

    move v5, v3

    .line 54
    :goto_1a
    invoke-virtual {p0}, Ljava/nio/ByteBuffer;->limit()I

    move-result v6

    if-ge v1, v6, :cond_40

    if-eqz v5, :cond_31

    .line 56
    invoke-static {p0, v1}, Landroidx/media3/muxer/AnnexBUtils;->findNalEndIndex(Ljava/nio/ByteBuffer;I)I

    move-result v1

    sub-int v5, v1, v4

    .line 57
    invoke-static {p0, v4, v5}, Landroidx/media3/muxer/AnnexBUtils;->getBytes(Ljava/nio/ByteBuffer;II)Ljava/nio/ByteBuffer;

    move-result-object v5

    invoke-virtual {v2, v5}, Lcom/google/common/collect/ImmutableList$Builder;->add(Ljava/lang/Object;)Lcom/google/common/collect/ImmutableList$Builder;

    move v5, v0

    goto :goto_1a

    .line 61
    :cond_31
    invoke-static {p0, v1}, Landroidx/media3/muxer/AnnexBUtils;->skipLeadingZerosAndFindNalStartCodeIndex(Ljava/nio/ByteBuffer;I)I

    move-result v1

    .line 62
    invoke-virtual {p0}, Ljava/nio/ByteBuffer;->limit()I

    move-result v4

    if-eq v1, v4, :cond_40

    add-int/lit8 v4, v1, 0x3

    move v5, v3

    move v1, v4

    goto :goto_1a

    .line 72
    :cond_40
    invoke-virtual {p0}, Ljava/nio/ByteBuffer;->rewind()Ljava/nio/Buffer;

    .line 73
    invoke-virtual {v2}, Lcom/google/common/collect/ImmutableList$Builder;->build()Lcom/google/common/collect/ImmutableList;

    move-result-object p0

    return-object p0
.end method

.method private static getBytes(Ljava/nio/ByteBuffer;II)Ljava/nio/ByteBuffer;
    .registers 3

    .line 215
    invoke-virtual {p0}, Ljava/nio/ByteBuffer;->duplicate()Ljava/nio/ByteBuffer;

    move-result-object p0

    .line 216
    invoke-virtual {p0, p1}, Ljava/nio/ByteBuffer;->position(I)Ljava/nio/Buffer;

    add-int/2addr p1, p2

    .line 217
    invoke-virtual {p0, p1}, Ljava/nio/ByteBuffer;->limit(I)Ljava/nio/Buffer;

    .line 218
    invoke-virtual {p0}, Ljava/nio/ByteBuffer;->slice()Ljava/nio/ByteBuffer;

    move-result-object p0

    return-object p0
.end method

.method private static skipLeadingZerosAndFindNalStartCodeIndex(Ljava/nio/ByteBuffer;I)I
    .registers 7

    .line 171
    :goto_0
    invoke-virtual {p0}, Ljava/nio/ByteBuffer;->limit()I

    move-result v0

    add-int/lit8 v0, v0, -0x4

    const/4 v1, 0x0

    const/4 v2, 0x1

    if-gt p1, v0, :cond_2e

    .line 172
    invoke-virtual {p0, p1}, Ljava/nio/ByteBuffer;->getInt(I)I

    move-result v0

    and-int/lit16 v3, v0, -0x100

    const/16 v4, 0x100

    if-ne v3, v4, :cond_15

    goto :goto_4c

    :cond_15
    if-nez v3, :cond_19

    move v3, v2

    goto :goto_1a

    :cond_19
    move v3, v1

    .line 180
    :goto_1a
    const-string v4, "Invalid Nal units"

    invoke-static {v3, v4}, Landroidx/media3/common/util/Assertions;->checkState(ZLjava/lang/Object;)V

    and-int/lit16 v0, v0, 0xff

    if-ne v0, v2, :cond_25

    add-int/2addr p1, v2

    return p1

    :cond_25
    if-nez v0, :cond_28

    move v1, v2

    .line 188
    :cond_28
    invoke-static {v1, v4}, Landroidx/media3/common/util/Assertions;->checkState(ZLjava/lang/Object;)V

    add-int/lit8 p1, p1, 0x1

    goto :goto_0

    .line 196
    :cond_2e
    invoke-virtual {p0}, Ljava/nio/ByteBuffer;->limit()I

    move-result v0

    add-int/lit8 v0, v0, -0x3

    const-string v3, "Invalid NAL units"

    if-gt p1, v0, :cond_54

    .line 197
    invoke-virtual {p0, p1}, Ljava/nio/ByteBuffer;->getShort(I)S

    move-result v0

    if-nez v0, :cond_40

    move v0, v2

    goto :goto_41

    :cond_40
    move v0, v1

    .line 198
    :goto_41
    invoke-static {v0, v3}, Landroidx/media3/common/util/Assertions;->checkState(ZLjava/lang/Object;)V

    add-int/lit8 v0, p1, 0x2

    .line 199
    invoke-virtual {p0, v0}, Ljava/nio/ByteBuffer;->get(I)B

    move-result v0

    if-ne v0, v2, :cond_4d

    :goto_4c
    return p1

    :cond_4d
    if-nez v0, :cond_50

    move v1, v2

    .line 203
    :cond_50
    invoke-static {v1, v3}, Landroidx/media3/common/util/Assertions;->checkState(ZLjava/lang/Object;)V

    goto :goto_69

    .line 206
    :cond_54
    :goto_54
    invoke-virtual {p0}, Ljava/nio/ByteBuffer;->limit()I

    move-result v0

    if-ge p1, v0, :cond_69

    .line 207
    invoke-virtual {p0, p1}, Ljava/nio/ByteBuffer;->get(I)B

    move-result v0

    if-nez v0, :cond_62

    move v0, v2

    goto :goto_63

    :cond_62
    move v0, v1

    :goto_63
    invoke-static {v0, v3}, Landroidx/media3/common/util/Assertions;->checkState(ZLjava/lang/Object;)V

    add-int/lit8 p1, p1, 0x1

    goto :goto_54

    .line 211
    :cond_69
    :goto_69
    invoke-virtual {p0}, Ljava/nio/ByteBuffer;->limit()I

    move-result p0

    return p0
.end method

.method public static stripEmulationPrevention(Ljava/nio/ByteBuffer;)Ljava/nio/ByteBuffer;
    .registers 7

    .line 80
    invoke-virtual {p0}, Ljava/nio/ByteBuffer;->limit()I

    move-result v0

    invoke-static {v0}, Ljava/nio/ByteBuffer;->allocate(I)Ljava/nio/ByteBuffer;

    move-result-object v0

    const/4 v1, 0x0

    move v2, v1

    move v3, v2

    .line 82
    :goto_b
    invoke-virtual {p0}, Ljava/nio/ByteBuffer;->limit()I

    move-result v4

    if-ge v2, v4, :cond_30

    .line 83
    invoke-virtual {p0, v2}, Ljava/nio/ByteBuffer;->get(I)B

    move-result v4

    const/4 v5, 0x3

    if-ne v4, v5, :cond_1c

    const/4 v4, 0x2

    if-lt v3, v4, :cond_1c

    goto :goto_23

    .line 87
    :cond_1c
    invoke-virtual {p0, v2}, Ljava/nio/ByteBuffer;->get(I)B

    move-result v4

    invoke-virtual {v0, v4}, Ljava/nio/ByteBuffer;->put(B)Ljava/nio/ByteBuffer;

    .line 90
    :goto_23
    invoke-virtual {p0, v2}, Ljava/nio/ByteBuffer;->get(I)B

    move-result v4

    if-nez v4, :cond_2c

    add-int/lit8 v3, v3, 0x1

    goto :goto_2d

    :cond_2c
    move v3, v1

    :goto_2d
    add-int/lit8 v2, v2, 0x1

    goto :goto_b

    .line 97
    :cond_30
    invoke-virtual {v0}, Ljava/nio/ByteBuffer;->flip()Ljava/nio/Buffer;

    return-object v0
.end method
