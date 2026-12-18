.class public final Landroidx/media3/transformer/TransformerUtil;
.super Ljava/lang/Object;
.source "TransformerUtil.java"


# direct methods
.method private constructor <init>()V
    .registers 1

    .line 53
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method

.method private static containsSlowMotionData(Landroidx/media3/common/Format;)Z
    .registers 4

    .line 126
    iget-object p0, p0, Landroidx/media3/common/Format;->metadata:Landroidx/media3/common/Metadata;

    const/4 v0, 0x0

    if-nez p0, :cond_6

    return v0

    :cond_6
    move v1, v0

    .line 130
    :goto_7
    invoke-virtual {p0}, Landroidx/media3/common/Metadata;->length()I

    move-result v2

    if-ge v1, v2, :cond_1a

    .line 131
    invoke-virtual {p0, v1}, Landroidx/media3/common/Metadata;->get(I)Landroidx/media3/common/Metadata$Entry;

    move-result-object v2

    instance-of v2, v2, Landroidx/media3/extractor/metadata/mp4/SlowMotionData;

    if-eqz v2, :cond_17

    const/4 p0, 0x1

    return p0

    :cond_17
    add-int/lit8 v1, v1, 0x1

    goto :goto_7

    :cond_1a
    return v0
.end method

.method private static getCommonImageMimeTypeFromExtension(Ljava/lang/String;)Ljava/lang/String;
    .registers 3

    .line 331
    invoke-virtual {p0}, Ljava/lang/String;->hashCode()I

    invoke-virtual {p0}, Ljava/lang/String;->hashCode()I

    move-result v0

    const/4 v1, -0x1

    sparse-switch v0, :sswitch_data_160

    goto/16 :goto_136

    :sswitch_d
    const-string v0, "webp"

    invoke-virtual {p0, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result p0

    if-nez p0, :cond_17

    goto/16 :goto_136

    :cond_17
    const/16 v1, 0x16

    goto/16 :goto_136

    :sswitch_1b
    const-string v0, "tiff"

    invoke-virtual {p0, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result p0

    if-nez p0, :cond_25

    goto/16 :goto_136

    :cond_25
    const/16 v1, 0x15

    goto/16 :goto_136

    :sswitch_29
    const-string v0, "svgz"

    invoke-virtual {p0, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result p0

    if-nez p0, :cond_33

    goto/16 :goto_136

    :cond_33
    const/16 v1, 0x14

    goto/16 :goto_136

    :sswitch_37
    const-string v0, "jpeg"

    invoke-virtual {p0, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result p0

    if-nez p0, :cond_41

    goto/16 :goto_136

    :cond_41
    const/16 v1, 0x13

    goto/16 :goto_136

    :sswitch_45
    const-string v0, "jfif"

    invoke-virtual {p0, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result p0

    if-nez p0, :cond_4f

    goto/16 :goto_136

    :cond_4f
    const/16 v1, 0x12

    goto/16 :goto_136

    :sswitch_53
    const-string v0, "heif"

    invoke-virtual {p0, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result p0

    if-nez p0, :cond_5d

    goto/16 :goto_136

    :cond_5d
    const/16 v1, 0x11

    goto/16 :goto_136

    :sswitch_61
    const-string v0, "heic"

    invoke-virtual {p0, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result p0

    if-nez p0, :cond_6b

    goto/16 :goto_136

    :cond_6b
    const/16 v1, 0x10

    goto/16 :goto_136

    :sswitch_6f
    const-string v0, "avif"

    invoke-virtual {p0, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result p0

    if-nez p0, :cond_79

    goto/16 :goto_136

    :cond_79
    const/16 v1, 0xf

    goto/16 :goto_136

    :sswitch_7d
    const-string v0, "tif"

    invoke-virtual {p0, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result p0

    if-nez p0, :cond_87

    goto/16 :goto_136

    :cond_87
    const/16 v1, 0xe

    goto/16 :goto_136

    :sswitch_8b
    const-string v0, "svg"

    invoke-virtual {p0, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result p0

    if-nez p0, :cond_95

    goto/16 :goto_136

    :cond_95
    const/16 v1, 0xd

    goto/16 :goto_136

    :sswitch_99
    const-string v0, "raw"

    invoke-virtual {p0, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result p0

    if-nez p0, :cond_a3

    goto/16 :goto_136

    :cond_a3
    const/16 v1, 0xc

    goto/16 :goto_136

    :sswitch_a7
    const-string v0, "png"

    invoke-virtual {p0, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result p0

    if-nez p0, :cond_b1

    goto/16 :goto_136

    :cond_b1
    const/16 v1, 0xb

    goto/16 :goto_136

    :sswitch_b5
    const-string v0, "jpg"

    invoke-virtual {p0, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result p0

    if-nez p0, :cond_bf

    goto/16 :goto_136

    :cond_bf
    const/16 v1, 0xa

    goto/16 :goto_136

    :sswitch_c3
    const-string v0, "jpe"

    invoke-virtual {p0, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result p0

    if-nez p0, :cond_cd

    goto/16 :goto_136

    :cond_cd
    const/16 v1, 0x9

    goto/16 :goto_136

    :sswitch_d1
    const-string v0, "jif"

    invoke-virtual {p0, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result p0

    if-nez p0, :cond_db

    goto/16 :goto_136

    :cond_db
    const/16 v1, 0x8

    goto/16 :goto_136

    :sswitch_df
    const-string v0, "jfi"

    invoke-virtual {p0, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result p0

    if-nez p0, :cond_e8

    goto :goto_136

    :cond_e8
    const/4 v1, 0x7

    goto :goto_136

    :sswitch_ea
    const-string v0, "k25"

    invoke-virtual {p0, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result p0

    if-nez p0, :cond_f3

    goto :goto_136

    :cond_f3
    const/4 v1, 0x6

    goto :goto_136

    :sswitch_f5
    const-string v0, "ico"

    invoke-virtual {p0, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result p0

    if-nez p0, :cond_fe

    goto :goto_136

    :cond_fe
    const/4 v1, 0x5

    goto :goto_136

    :sswitch_100
    const-string v0, "gif"

    invoke-virtual {p0, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result p0

    if-nez p0, :cond_109

    goto :goto_136

    :cond_109
    const/4 v1, 0x4

    goto :goto_136

    :sswitch_10b
    const-string v0, "dib"

    invoke-virtual {p0, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result p0

    if-nez p0, :cond_114

    goto :goto_136

    :cond_114
    const/4 v1, 0x3

    goto :goto_136

    :sswitch_116
    const-string v0, "cr2"

    invoke-virtual {p0, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result p0

    if-nez p0, :cond_11f

    goto :goto_136

    :cond_11f
    const/4 v1, 0x2

    goto :goto_136

    :sswitch_121
    const-string v0, "bmp"

    invoke-virtual {p0, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result p0

    if-nez p0, :cond_12a

    goto :goto_136

    :cond_12a
    const/4 v1, 0x1

    goto :goto_136

    :sswitch_12c
    const-string v0, "arw"

    invoke-virtual {p0, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result p0

    if-nez p0, :cond_135

    goto :goto_136

    :cond_135
    const/4 v1, 0x0

    :goto_136
    packed-switch v1, :pswitch_data_1be

    const/4 p0, 0x0

    return-object p0

    .line 349
    :pswitch_13b
    const-string p0, "image/webp"

    return-object p0

    .line 336
    :pswitch_13e
    const-string p0, "image/heif"

    return-object p0

    .line 338
    :pswitch_141
    const-string p0, "image/heic"

    return-object p0

    .line 366
    :pswitch_144
    const-string p0, "image/avif"

    return-object p0

    .line 354
    :pswitch_147
    const-string p0, "image/tiff"

    return-object p0

    .line 362
    :pswitch_14a
    const-string p0, "image/svg+xml"

    return-object p0

    .line 347
    :pswitch_14d
    const-string p0, "image/png"

    return-object p0

    .line 345
    :pswitch_150
    const-string p0, "image/jpeg"

    return-object p0

    .line 364
    :pswitch_153
    const-string p0, "image/x-icon"

    return-object p0

    .line 351
    :pswitch_156
    const-string p0, "image/gif"

    return-object p0

    .line 334
    :pswitch_159
    const-string p0, "image/bmp"

    return-object p0

    .line 359
    :pswitch_15c
    const-string p0, "image/raw"

    return-object p0

    nop

    :sswitch_data_160
    .sparse-switch
        0x17a66 -> :sswitch_12c
        0x17d85 -> :sswitch_121
        0x181a3 -> :sswitch_116
        0x1847d -> :sswitch_10b
        0x18fc4 -> :sswitch_100
        0x19695 -> :sswitch_f5
        0x197ee -> :sswitch_ea
        0x19aad -> :sswitch_df
        0x19b07 -> :sswitch_d1
        0x19bdf -> :sswitch_c3
        0x19be1 -> :sswitch_b5
        0x1b229 -> :sswitch_a7
        0x1b828 -> :sswitch_99
        0x1be64 -> :sswitch_8b
        0x1c091 -> :sswitch_7d
        0x2de012 -> :sswitch_6f
        0x30ced7 -> :sswitch_61
        0x30ceda -> :sswitch_53
        0x31bb59 -> :sswitch_45
        0x31e068 -> :sswitch_37
        0x360e96 -> :sswitch_29
        0x3651f5 -> :sswitch_1b
        0x379f9c -> :sswitch_d
    .end sparse-switch

    :pswitch_data_1be
    .packed-switch 0x0
        :pswitch_15c
        :pswitch_159
        :pswitch_15c
        :pswitch_159
        :pswitch_156
        :pswitch_153
        :pswitch_15c
        :pswitch_150
        :pswitch_150
        :pswitch_150
        :pswitch_150
        :pswitch_14d
        :pswitch_15c
        :pswitch_14a
        :pswitch_147
        :pswitch_144
        :pswitch_141
        :pswitch_13e
        :pswitch_150
        :pswitch_150
        :pswitch_14a
        :pswitch_147
        :pswitch_13b
    .end packed-switch
.end method

.method public static getDecoderOutputColor(Landroidx/media3/common/ColorInfo;Z)Landroidx/media3/common/ColorInfo;
    .registers 2

    if-eqz p1, :cond_a

    .line 253
    invoke-static {p0}, Landroidx/media3/common/ColorInfo;->isTransferHdr(Landroidx/media3/common/ColorInfo;)Z

    move-result p1

    if-eqz p1, :cond_a

    .line 254
    sget-object p0, Landroidx/media3/common/ColorInfo;->SDR_BT709_LIMITED:Landroidx/media3/common/ColorInfo;

    :cond_a
    return-object p0
.end method

.method public static getImageMimeType(Landroid/content/Context;Landroidx/media3/common/MediaItem;)Ljava/lang/String;
    .registers 6

    .line 305
    iget-object v0, p1, Landroidx/media3/common/MediaItem;->localConfiguration:Landroidx/media3/common/MediaItem$LocalConfiguration;

    const/4 v1, 0x0

    if-nez v0, :cond_6

    return-object v1

    .line 308
    :cond_6
    iget-object p1, p1, Landroidx/media3/common/MediaItem;->localConfiguration:Landroidx/media3/common/MediaItem$LocalConfiguration;

    .line 309
    iget-object v0, p1, Landroidx/media3/common/MediaItem$LocalConfiguration;->mimeType:Ljava/lang/String;

    if-nez v0, :cond_4d

    .line 311
    iget-object v2, p1, Landroidx/media3/common/MediaItem$LocalConfiguration;->uri:Landroid/net/Uri;

    invoke-virtual {v2}, Landroid/net/Uri;->getScheme()Ljava/lang/String;

    move-result-object v2

    const-string v3, "content"

    invoke-static {v2, v3}, Ljava/util/Objects;->equals(Ljava/lang/Object;Ljava/lang/Object;)Z

    move-result v2

    if-eqz v2, :cond_25

    .line 312
    invoke-virtual {p0}, Landroid/content/Context;->getContentResolver()Landroid/content/ContentResolver;

    move-result-object p0

    .line 313
    iget-object p1, p1, Landroidx/media3/common/MediaItem$LocalConfiguration;->uri:Landroid/net/Uri;

    invoke-virtual {p0, p1}, Landroid/content/ContentResolver;->getType(Landroid/net/Uri;)Ljava/lang/String;

    move-result-object p0

    return-object p0

    .line 315
    :cond_25
    iget-object p0, p1, Landroidx/media3/common/MediaItem$LocalConfiguration;->uri:Landroid/net/Uri;

    invoke-virtual {p0}, Landroid/net/Uri;->getPath()Ljava/lang/String;

    move-result-object p0

    if-nez p0, :cond_2e

    return-object v1

    .line 319
    :cond_2e
    const-string p1, "."

    invoke-virtual {p0, p1}, Ljava/lang/String;->lastIndexOf(Ljava/lang/String;)I

    move-result p1

    if-ltz p1, :cond_4d

    .line 320
    invoke-virtual {p0}, Ljava/lang/String;->length()I

    move-result v1

    add-int/lit8 v1, v1, -0x1

    if-ge p1, v1, :cond_4d

    add-int/lit8 p1, p1, 0x1

    .line 321
    invoke-virtual {p0, p1}, Ljava/lang/String;->substring(I)Ljava/lang/String;

    move-result-object p0

    invoke-static {p0}, Lcom/google/common/base/Ascii;->toLowerCase(Ljava/lang/String;)Ljava/lang/String;

    move-result-object p0

    .line 322
    invoke-static {p0}, Landroidx/media3/transformer/TransformerUtil;->getCommonImageMimeTypeFromExtension(Ljava/lang/String;)Ljava/lang/String;

    move-result-object p0

    return-object p0

    :cond_4d
    return-object v0
.end method

.method public static getMediaCodecFlags(I)I
    .registers 3

    and-int/lit8 v0, p0, 0x1

    const/4 v1, 0x1

    if-ne v0, v1, :cond_6

    goto :goto_7

    :cond_6
    const/4 v1, 0x0

    :goto_7
    const/4 v0, 0x4

    and-int/2addr p0, v0

    if-ne p0, v0, :cond_e

    or-int/lit8 p0, v1, 0x4

    return p0

    :cond_e
    return v1
.end method

.method public static getOutputMimeTypeAndHdrModeAfterFallback(ILjava/lang/String;Landroidx/media3/common/ColorInfo;)Landroid/util/Pair;
    .registers 4
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(I",
            "Ljava/lang/String;",
            "Landroidx/media3/common/ColorInfo;",
            ")",
            "Landroid/util/Pair<",
            "Ljava/lang/String;",
            "Ljava/lang/Integer;",
            ">;"
        }
    .end annotation

    if-nez p0, :cond_21

    .line 272
    invoke-static {p2}, Landroidx/media3/common/ColorInfo;->isTransferHdr(Landroidx/media3/common/ColorInfo;)Z

    move-result v0

    if-eqz v0, :cond_21

    .line 274
    invoke-static {p1, p2}, Landroidx/media3/transformer/EncoderUtil;->getSupportedEncodersForHdrEditing(Ljava/lang/String;Landroidx/media3/common/ColorInfo;)Lcom/google/common/collect/ImmutableList;

    move-result-object v0

    .line 275
    invoke-virtual {v0}, Lcom/google/common/collect/ImmutableList;->isEmpty()Z

    move-result v0

    if-eqz v0, :cond_21

    .line 277
    const-string v0, "video/hevc"

    invoke-static {v0, p2}, Landroidx/media3/transformer/EncoderUtil;->getSupportedEncodersForHdrEditing(Ljava/lang/String;Landroidx/media3/common/ColorInfo;)Lcom/google/common/collect/ImmutableList;

    move-result-object p2

    .line 278
    invoke-virtual {p2}, Lcom/google/common/collect/ImmutableList;->isEmpty()Z

    move-result p2

    if-nez p2, :cond_20

    move-object p1, v0

    goto :goto_21

    :cond_20
    const/4 p0, 0x2

    .line 285
    :cond_21
    :goto_21
    invoke-static {p0}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object p0

    invoke-static {p1, p0}, Landroid/util/Pair;->create(Ljava/lang/Object;Ljava/lang/Object;)Landroid/util/Pair;

    move-result-object p0

    return-object p0
.end method

.method public static getProcessedTrackType(Ljava/lang/String;)I
    .registers 2

    .line 64
    invoke-static {p0}, Landroidx/media3/common/MimeTypes;->getTrackType(Ljava/lang/String;)I

    move-result p0

    const/4 v0, 0x4

    if-ne p0, v0, :cond_8

    const/4 p0, 0x2

    :cond_8
    return p0
.end method

.method public static getValidColor(Landroidx/media3/common/ColorInfo;)Landroidx/media3/common/ColorInfo;
    .registers 2

    if-eqz p0, :cond_a

    .line 244
    invoke-virtual {p0}, Landroidx/media3/common/ColorInfo;->isDataSpaceValid()Z

    move-result v0

    if-nez v0, :cond_9

    goto :goto_a

    :cond_9
    return-object p0

    .line 245
    :cond_a
    :goto_a
    sget-object p0, Landroidx/media3/common/ColorInfo;->SDR_BT709_LIMITED:Landroidx/media3/common/ColorInfo;

    return-object p0
.end method

.method public static isImage(Landroid/content/Context;Landroidx/media3/common/MediaItem;)Z
    .registers 2

    .line 290
    invoke-static {p0, p1}, Landroidx/media3/transformer/TransformerUtil;->getImageMimeType(Landroid/content/Context;Landroidx/media3/common/MediaItem;)Ljava/lang/String;

    move-result-object p0

    if-eqz p0, :cond_e

    .line 291
    invoke-static {p0}, Landroidx/media3/common/MimeTypes;->isImage(Ljava/lang/String;)Z

    move-result p0

    if-eqz p0, :cond_e

    const/4 p0, 0x1

    return p0

    :cond_e
    const/4 p0, 0x0

    return p0
.end method

.method private static maybeCalculateTotalRotationDegreesAppliedInEffects(Lcom/google/common/collect/ImmutableList;Landroidx/media3/common/Format;)F
    .registers 13
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Lcom/google/common/collect/ImmutableList<",
            "Landroidx/media3/common/Effect;",
            ">;",
            "Landroidx/media3/common/Format;",
            ")F"
        }
    .end annotation

    .line 188
    iget v0, p1, Landroidx/media3/common/Format;->rotationDegrees:I

    rem-int/lit16 v0, v0, 0xb4

    if-nez v0, :cond_9

    iget v0, p1, Landroidx/media3/common/Format;->width:I

    goto :goto_b

    :cond_9
    iget v0, p1, Landroidx/media3/common/Format;->height:I

    .line 189
    :goto_b
    iget v1, p1, Landroidx/media3/common/Format;->rotationDegrees:I

    rem-int/lit16 v1, v1, 0xb4

    if-nez v1, :cond_14

    iget v1, p1, Landroidx/media3/common/Format;->height:I

    goto :goto_16

    :cond_14
    iget v1, p1, Landroidx/media3/common/Format;->width:I

    :goto_16
    const/4 v2, 0x0

    const/4 v3, 0x0

    move v4, v2

    .line 191
    :goto_19
    invoke-virtual {p0}, Lcom/google/common/collect/ImmutableList;->size()I

    move-result v5

    const/high16 v6, 0x42b40000    # 90.0f

    const/high16 v7, -0x40800000    # -1.0f

    if-ge v3, v5, :cond_73

    .line 192
    invoke-virtual {p0, v3}, Lcom/google/common/collect/ImmutableList;->get(I)Ljava/lang/Object;

    move-result-object v5

    check-cast v5, Landroidx/media3/common/Effect;

    .line 193
    instance-of v8, v5, Landroidx/media3/effect/GlEffect;

    if-nez v8, :cond_2e

    return v7

    .line 198
    :cond_2e
    move-object v8, v5

    check-cast v8, Landroidx/media3/effect/GlEffect;

    .line 199
    instance-of v9, v5, Landroidx/media3/effect/ScaleAndRotateTransformation;

    if-eqz v9, :cond_69

    .line 200
    check-cast v5, Landroidx/media3/effect/ScaleAndRotateTransformation;

    .line 202
    iget v0, v5, Landroidx/media3/effect/ScaleAndRotateTransformation;->scaleX:F

    const/high16 v1, 0x3f800000    # 1.0f

    cmpl-float v0, v0, v1

    if-nez v0, :cond_68

    iget v0, v5, Landroidx/media3/effect/ScaleAndRotateTransformation;->scaleY:F

    cmpl-float v0, v0, v1

    if-eqz v0, :cond_46

    goto :goto_68

    .line 206
    :cond_46
    iget v0, v5, Landroidx/media3/effect/ScaleAndRotateTransformation;->rotationDegrees:F

    rem-float v1, v0, v6

    cmpl-float v1, v1, v2

    if-eqz v1, :cond_4f

    return v7

    :cond_4f
    add-float/2addr v4, v0

    const/high16 v0, 0x43340000    # 180.0f

    rem-float v0, v4, v0

    cmpl-float v0, v0, v2

    if-nez v0, :cond_5b

    .line 211
    iget v1, p1, Landroidx/media3/common/Format;->width:I

    goto :goto_5d

    :cond_5b
    iget v1, p1, Landroidx/media3/common/Format;->height:I

    :goto_5d
    if-nez v0, :cond_62

    .line 212
    iget v0, p1, Landroidx/media3/common/Format;->height:I

    goto :goto_64

    :cond_62
    iget v0, p1, Landroidx/media3/common/Format;->width:I

    :goto_64
    move v10, v1

    move v1, v0

    move v0, v10

    goto :goto_70

    :cond_68
    :goto_68
    return v7

    .line 215
    :cond_69
    invoke-interface {v8, v0, v1}, Landroidx/media3/effect/GlEffect;->isNoOp(II)Z

    move-result v5

    if-nez v5, :cond_70

    return v7

    :cond_70
    :goto_70
    add-int/lit8 v3, v3, 0x1

    goto :goto_19

    :cond_73
    const/high16 p0, 0x43b40000    # 360.0f

    rem-float/2addr v4, p0

    rem-float p0, v4, v6

    cmpl-float p0, p0, v2

    if-nez p0, :cond_7d

    return v4

    :cond_7d
    return v7
.end method

.method public static maybeSetMuxerWrapperAdditionalRotationDegrees(Landroidx/media3/transformer/MuxerWrapper;Lcom/google/common/collect/ImmutableList;Landroidx/media3/common/Format;)V
    .registers 3
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Landroidx/media3/transformer/MuxerWrapper;",
            "Lcom/google/common/collect/ImmutableList<",
            "Landroidx/media3/common/Effect;",
            ">;",
            "Landroidx/media3/common/Format;",
            ")V"
        }
    .end annotation

    .line 231
    invoke-static {p1, p2}, Landroidx/media3/transformer/TransformerUtil;->maybeCalculateTotalRotationDegreesAppliedInEffects(Lcom/google/common/collect/ImmutableList;Landroidx/media3/common/Format;)F

    move-result p1

    const/high16 p2, 0x42b40000    # 90.0f

    cmpl-float p2, p1, p2

    if-eqz p2, :cond_18

    const/high16 p2, 0x43340000    # 180.0f

    cmpl-float p2, p1, p2

    if-eqz p2, :cond_18

    const/high16 p2, 0x43870000    # 270.0f

    cmpl-float p2, p1, p2

    if-nez p2, :cond_17

    goto :goto_18

    :cond_17
    return-void

    .line 235
    :cond_18
    :goto_18
    invoke-static {p1}, Ljava/lang/Math;->round(F)I

    move-result p1

    rsub-int p1, p1, 0x168

    invoke-virtual {p0, p1}, Landroidx/media3/transformer/MuxerWrapper;->setAdditionalRotationDegrees(I)V

    return-void
.end method

.method public static shouldTranscodeAudio(Landroidx/media3/common/Format;Landroidx/media3/transformer/Composition;ILandroidx/media3/transformer/TransformationRequest;Landroidx/media3/transformer/Codec$EncoderFactory;Landroidx/media3/transformer/MuxerWrapper;)Z
    .registers 9

    .line 88
    iget-object v0, p1, Landroidx/media3/transformer/Composition;->sequences:Lcom/google/common/collect/ImmutableList;

    invoke-virtual {v0}, Lcom/google/common/collect/ImmutableList;->size()I

    move-result v0

    const/4 v1, 0x0

    const/4 v2, 0x1

    if-gt v0, v2, :cond_77

    iget-object v0, p1, Landroidx/media3/transformer/Composition;->sequences:Lcom/google/common/collect/ImmutableList;

    .line 89
    invoke-virtual {v0, p2}, Lcom/google/common/collect/ImmutableList;->get(I)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Landroidx/media3/transformer/EditedMediaItemSequence;

    iget-object v0, v0, Landroidx/media3/transformer/EditedMediaItemSequence;->editedMediaItems:Lcom/google/common/collect/ImmutableList;

    invoke-virtual {v0}, Lcom/google/common/collect/ImmutableList;->size()I

    move-result v0

    if-le v0, v2, :cond_1b

    goto :goto_77

    .line 94
    :cond_1b
    invoke-virtual {p1}, Landroidx/media3/transformer/Composition;->hasGaps()Z

    move-result v0

    if-eqz v0, :cond_22

    return v2

    .line 97
    :cond_22
    invoke-interface {p4}, Landroidx/media3/transformer/Codec$EncoderFactory;->audioNeedsEncoding()Z

    move-result p4

    if-eqz p4, :cond_29

    return v2

    .line 100
    :cond_29
    iget-object p4, p3, Landroidx/media3/transformer/TransformationRequest;->audioMimeType:Ljava/lang/String;

    if-eqz p4, :cond_38

    iget-object p4, p3, Landroidx/media3/transformer/TransformationRequest;->audioMimeType:Ljava/lang/String;

    iget-object v0, p0, Landroidx/media3/common/Format;->sampleMimeType:Ljava/lang/String;

    .line 101
    invoke-virtual {p4, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result p4

    if-nez p4, :cond_38

    return v2

    .line 104
    :cond_38
    iget-object p3, p3, Landroidx/media3/transformer/TransformationRequest;->audioMimeType:Ljava/lang/String;

    if-nez p3, :cond_45

    iget-object p3, p0, Landroidx/media3/common/Format;->sampleMimeType:Ljava/lang/String;

    .line 105
    invoke-virtual {p5, p3}, Landroidx/media3/transformer/MuxerWrapper;->supportsSampleMimeType(Ljava/lang/String;)Z

    move-result p3

    if-nez p3, :cond_45

    return v2

    .line 108
    :cond_45
    iget-object p3, p1, Landroidx/media3/transformer/Composition;->sequences:Lcom/google/common/collect/ImmutableList;

    .line 109
    invoke-virtual {p3, p2}, Lcom/google/common/collect/ImmutableList;->get(I)Ljava/lang/Object;

    move-result-object p2

    check-cast p2, Landroidx/media3/transformer/EditedMediaItemSequence;

    iget-object p2, p2, Landroidx/media3/transformer/EditedMediaItemSequence;->editedMediaItems:Lcom/google/common/collect/ImmutableList;

    invoke-virtual {p2, v1}, Lcom/google/common/collect/ImmutableList;->get(I)Ljava/lang/Object;

    move-result-object p2

    check-cast p2, Landroidx/media3/transformer/EditedMediaItem;

    .line 110
    iget-boolean p3, p2, Landroidx/media3/transformer/EditedMediaItem;->flattenForSlowMotion:Z

    if-eqz p3, :cond_60

    invoke-static {p0}, Landroidx/media3/transformer/TransformerUtil;->containsSlowMotionData(Landroidx/media3/common/Format;)Z

    move-result p0

    if-eqz p0, :cond_60

    return v2

    .line 113
    :cond_60
    iget-object p0, p2, Landroidx/media3/transformer/EditedMediaItem;->effects:Landroidx/media3/transformer/Effects;

    iget-object p0, p0, Landroidx/media3/transformer/Effects;->audioProcessors:Lcom/google/common/collect/ImmutableList;

    invoke-virtual {p0}, Lcom/google/common/collect/ImmutableList;->isEmpty()Z

    move-result p0

    if-nez p0, :cond_6b

    return v2

    .line 116
    :cond_6b
    iget-object p0, p1, Landroidx/media3/transformer/Composition;->effects:Landroidx/media3/transformer/Effects;

    iget-object p0, p0, Landroidx/media3/transformer/Effects;->audioProcessors:Lcom/google/common/collect/ImmutableList;

    invoke-virtual {p0}, Lcom/google/common/collect/ImmutableList;->isEmpty()Z

    move-result p0

    if-nez p0, :cond_76

    return v2

    :cond_76
    return v1

    .line 91
    :cond_77
    :goto_77
    invoke-virtual {p1}, Landroidx/media3/transformer/Composition;->hasGaps()Z

    move-result p0

    if-eqz p0, :cond_81

    iget-boolean p0, p1, Landroidx/media3/transformer/Composition;->transmuxAudio:Z

    if-nez p0, :cond_82

    :cond_81
    move v1, v2

    :cond_82
    const-string p0, "Gaps can not be transmuxed."

    .line 90
    invoke-static {v1, p0}, Landroidx/media3/common/util/Assertions;->checkArgument(ZLjava/lang/Object;)V

    .line 92
    iget-boolean p0, p1, Landroidx/media3/transformer/Composition;->transmuxAudio:Z

    xor-int/2addr p0, v2

    return p0
.end method

.method public static shouldTranscodeVideo(Landroidx/media3/common/Format;Landroidx/media3/transformer/Composition;ILandroidx/media3/transformer/TransformationRequest;Landroidx/media3/transformer/Codec$EncoderFactory;Landroidx/media3/transformer/MuxerWrapper;)Z
    .registers 8

    .line 146
    iget-object v0, p1, Landroidx/media3/transformer/Composition;->sequences:Lcom/google/common/collect/ImmutableList;

    invoke-virtual {v0}, Lcom/google/common/collect/ImmutableList;->size()I

    move-result v0

    const/4 v1, 0x1

    if-gt v0, v1, :cond_87

    iget-object v0, p1, Landroidx/media3/transformer/Composition;->sequences:Lcom/google/common/collect/ImmutableList;

    .line 147
    invoke-virtual {v0, p2}, Lcom/google/common/collect/ImmutableList;->get(I)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Landroidx/media3/transformer/EditedMediaItemSequence;

    iget-object v0, v0, Landroidx/media3/transformer/EditedMediaItemSequence;->editedMediaItems:Lcom/google/common/collect/ImmutableList;

    invoke-virtual {v0}, Lcom/google/common/collect/ImmutableList;->size()I

    move-result v0

    if-le v0, v1, :cond_1a

    goto :goto_87

    .line 150
    :cond_1a
    invoke-interface {p4}, Landroidx/media3/transformer/Codec$EncoderFactory;->videoNeedsEncoding()Z

    move-result p4

    if-eqz p4, :cond_21

    return v1

    .line 153
    :cond_21
    iget p4, p3, Landroidx/media3/transformer/TransformationRequest;->hdrMode:I

    if-eqz p4, :cond_26

    return v1

    .line 156
    :cond_26
    iget-object p4, p3, Landroidx/media3/transformer/TransformationRequest;->videoMimeType:Ljava/lang/String;

    if-eqz p4, :cond_35

    iget-object p4, p3, Landroidx/media3/transformer/TransformationRequest;->videoMimeType:Ljava/lang/String;

    iget-object v0, p0, Landroidx/media3/common/Format;->sampleMimeType:Ljava/lang/String;

    .line 157
    invoke-virtual {p4, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result p4

    if-nez p4, :cond_35

    return v1

    .line 160
    :cond_35
    iget-object p3, p3, Landroidx/media3/transformer/TransformationRequest;->videoMimeType:Ljava/lang/String;

    if-nez p3, :cond_42

    iget-object p3, p0, Landroidx/media3/common/Format;->sampleMimeType:Ljava/lang/String;

    .line 161
    invoke-virtual {p5, p3}, Landroidx/media3/transformer/MuxerWrapper;->supportsSampleMimeType(Ljava/lang/String;)Z

    move-result p3

    if-nez p3, :cond_42

    return v1

    .line 164
    :cond_42
    iget p3, p0, Landroidx/media3/common/Format;->pixelWidthHeightRatio:F

    const/high16 p4, 0x3f800000    # 1.0f

    cmpl-float p3, p3, p4

    if-eqz p3, :cond_4b

    return v1

    .line 167
    :cond_4b
    iget-object p3, p1, Landroidx/media3/transformer/Composition;->sequences:Lcom/google/common/collect/ImmutableList;

    .line 168
    invoke-virtual {p3, p2}, Lcom/google/common/collect/ImmutableList;->get(I)Ljava/lang/Object;

    move-result-object p2

    check-cast p2, Landroidx/media3/transformer/EditedMediaItemSequence;

    iget-object p2, p2, Landroidx/media3/transformer/EditedMediaItemSequence;->editedMediaItems:Lcom/google/common/collect/ImmutableList;

    const/4 p3, 0x0

    invoke-virtual {p2, p3}, Lcom/google/common/collect/ImmutableList;->get(I)Ljava/lang/Object;

    move-result-object p2

    check-cast p2, Landroidx/media3/transformer/EditedMediaItem;

    .line 169
    new-instance p4, Lcom/google/common/collect/ImmutableList$Builder;

    invoke-direct {p4}, Lcom/google/common/collect/ImmutableList$Builder;-><init>()V

    iget-object p2, p2, Landroidx/media3/transformer/EditedMediaItem;->effects:Landroidx/media3/transformer/Effects;

    iget-object p2, p2, Landroidx/media3/transformer/Effects;->videoEffects:Lcom/google/common/collect/ImmutableList;

    .line 171
    invoke-virtual {p4, p2}, Lcom/google/common/collect/ImmutableList$Builder;->addAll(Ljava/lang/Iterable;)Lcom/google/common/collect/ImmutableList$Builder;

    move-result-object p2

    iget-object p1, p1, Landroidx/media3/transformer/Composition;->effects:Landroidx/media3/transformer/Effects;

    iget-object p1, p1, Landroidx/media3/transformer/Effects;->videoEffects:Lcom/google/common/collect/ImmutableList;

    .line 172
    invoke-virtual {p2, p1}, Lcom/google/common/collect/ImmutableList$Builder;->addAll(Ljava/lang/Iterable;)Lcom/google/common/collect/ImmutableList$Builder;

    move-result-object p1

    .line 173
    invoke-virtual {p1}, Lcom/google/common/collect/ImmutableList$Builder;->build()Lcom/google/common/collect/ImmutableList;

    move-result-object p1

    .line 174
    invoke-virtual {p1}, Lcom/google/common/collect/ImmutableList;->isEmpty()Z

    move-result p2

    if-nez p2, :cond_86

    .line 175
    invoke-static {p1, p0}, Landroidx/media3/transformer/TransformerUtil;->maybeCalculateTotalRotationDegreesAppliedInEffects(Lcom/google/common/collect/ImmutableList;Landroidx/media3/common/Format;)F

    move-result p0

    const/high16 p1, -0x40800000    # -1.0f

    cmpl-float p0, p0, p1

    if-nez p0, :cond_86

    return v1

    :cond_86
    return p3

    .line 148
    :cond_87
    :goto_87
    iget-boolean p0, p1, Landroidx/media3/transformer/Composition;->transmuxVideo:Z

    xor-int/2addr p0, v1

    return p0
.end method
