.class Landroidx/media3/transformer/DeviceMappedEncoderBitrateProvider;
.super Ljava/lang/Object;
.source "DeviceMappedEncoderBitrateProvider.java"

# interfaces
.implements Landroidx/media3/transformer/EncoderBitrateProvider;


# direct methods
.method constructor <init>()V
    .registers 1

    .line 23
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method

.method private static getBitrateMultiplierFromMapping(Ljava/lang/String;ILjava/lang/String;Ljava/lang/String;I)D
    .registers 36

    move-object/from16 v0, p0

    move/from16 v1, p1

    move-object/from16 v2, p2

    move-object/from16 v3, p3

    move/from16 v4, p4

    .line 43
    invoke-virtual {v0}, Ljava/lang/String;->hashCode()I

    invoke-virtual {v0}, Ljava/lang/String;->hashCode()I

    move-result v5

    const/4 v11, 0x1

    const/4 v12, 0x0

    const/4 v13, -0x1

    sparse-switch v5, :sswitch_data_188a

    :goto_17
    move v0, v13

    goto/16 :goto_8b

    :sswitch_1a
    const-string v5, "c2.qti.hevc.encoder"

    invoke-virtual {v0, v5}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-nez v0, :cond_23

    goto :goto_17

    :cond_23
    const/16 v0, 0x9

    goto/16 :goto_8b

    :sswitch_27
    const-string v5, "c2.qti.avc.encoder"

    invoke-virtual {v0, v5}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-nez v0, :cond_30

    goto :goto_17

    :cond_30
    const/16 v0, 0x8

    goto/16 :goto_8b

    :sswitch_34
    const-string v5, "OMX.Exynos.HEVC.Encoder"

    invoke-virtual {v0, v5}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-nez v0, :cond_3d

    goto :goto_17

    :cond_3d
    const/4 v0, 0x7

    goto :goto_8b

    :sswitch_3f
    const-string v5, "OMX.qcom.video.encoder.avc"

    invoke-virtual {v0, v5}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-nez v0, :cond_48

    goto :goto_17

    :cond_48
    const/4 v0, 0x6

    goto :goto_8b

    :sswitch_4a
    const-string v5, "OMX.hisi.video.encoder.avc"

    invoke-virtual {v0, v5}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-nez v0, :cond_53

    goto :goto_17

    :cond_53
    const/4 v0, 0x5

    goto :goto_8b

    :sswitch_55
    const-string v5, "c2.exynos.h264.encoder"

    invoke-virtual {v0, v5}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-nez v0, :cond_5e

    goto :goto_17

    :cond_5e
    const/4 v0, 0x4

    goto :goto_8b

    :sswitch_60
    const-string v5, "OMX.qcom.video.encoder.hevc"

    invoke-virtual {v0, v5}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-nez v0, :cond_69

    goto :goto_17

    :cond_69
    const/4 v0, 0x3

    goto :goto_8b

    :sswitch_6b
    const-string v5, "OMX.MTK.VIDEO.ENCODER.AVC"

    invoke-virtual {v0, v5}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-nez v0, :cond_74

    goto :goto_17

    :cond_74
    const/4 v0, 0x2

    goto :goto_8b

    :sswitch_76
    const-string v5, "OMX.Exynos.AVC.Encoder"

    invoke-virtual {v0, v5}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-nez v0, :cond_7f

    goto :goto_17

    :cond_7f
    move v0, v11

    goto :goto_8b

    :sswitch_81
    const-string v5, "OMX.IMG.TOPAZ.VIDEO.Encoder"

    invoke-virtual {v0, v5}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-nez v0, :cond_8a

    goto :goto_17

    :cond_8a
    move v0, v12

    :goto_8b
    const-wide v14, 0x3fe0cccccccccccdL    # 0.525

    .line 1613
    const-string v5, "3840x2160"

    const-wide v16, 0x3fd9333333333333L    # 0.39375

    const/16 v6, 0x3c

    const-wide v18, 0x3fcd1eb851eb851fL    # 0.2275

    const-string v7, "1280x720"

    const-wide v20, 0x3fd6666666666666L    # 0.35

    const/16 v8, 0x1e

    const-wide v22, 0x3fcf5c28f5c28f5cL    # 0.245

    const-wide v24, 0x3fd1eb851eb851ecL    # 0.28

    const-wide v26, 0x3fe6666666666666L    # 0.7

    const-string v9, "640x480"

    const-wide v29, 0x3fcae147ae147ae1L    # 0.21

    const-string v10, "1920x1080"

    packed-switch v0, :pswitch_data_18b4

    const-wide v0, 0x3ff6666666666666L    # 1.4

    return-wide v0

    .line 1606
    :pswitch_c8
    invoke-virtual {v2}, Ljava/lang/String;->hashCode()I

    const-string v0, "Pixel 4"

    invoke-virtual {v2, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-nez v0, :cond_d9

    const-wide v0, 0x3fbae147ae147ae1L    # 0.105

    return-wide v0

    :cond_d9
    const-wide v0, 0x3fb6666666666666L    # 0.0875

    return-wide v0

    :pswitch_df
    packed-switch v1, :pswitch_data_18cc

    const-wide v0, 0x3ff6666666666666L    # 1.4

    return-wide v0

    .line 1582
    :pswitch_e8
    invoke-virtual {v2}, Ljava/lang/String;->hashCode()I

    const-string v0, "Pixel 4"

    invoke-virtual {v2, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-nez v0, :cond_111

    const-string v0, "Pixel 5"

    invoke-virtual {v2, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-nez v0, :cond_fc

    return-wide v24

    .line 1586
    :cond_fc
    invoke-virtual {v3}, Ljava/lang/String;->hashCode()I

    invoke-virtual {v3, v7}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-nez v0, :cond_110

    invoke-virtual {v3, v10}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-nez v0, :cond_10c

    return-wide v24

    :cond_10c
    if-eq v4, v8, :cond_10f

    return-wide v24

    :cond_10f
    return-wide v29

    :cond_110
    return-wide v18

    :cond_111
    return-wide v29

    .line 1543
    :pswitch_112
    invoke-virtual {v2}, Ljava/lang/String;->hashCode()I

    invoke-virtual {v2}, Ljava/lang/String;->hashCode()I

    move-result v0

    sparse-switch v0, :sswitch_data_18d8

    :goto_11c
    move v6, v13

    goto/16 :goto_1d6

    :sswitch_11f
    const-string v0, "Pixel 3 XL"

    invoke-virtual {v2, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-nez v0, :cond_128

    goto :goto_11c

    :cond_128
    const/16 v6, 0xe

    goto/16 :goto_1d6

    :sswitch_12c
    const-string v0, "Pixel 5"

    invoke-virtual {v2, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-nez v0, :cond_135

    goto :goto_11c

    :cond_135
    const/16 v6, 0xd

    goto/16 :goto_1d6

    :sswitch_139
    const-string v0, "Pixel 4"

    invoke-virtual {v2, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-nez v0, :cond_142

    goto :goto_11c

    :cond_142
    const/16 v6, 0xc

    goto/16 :goto_1d6

    :sswitch_146
    const-string v0, "Pixel 3"

    invoke-virtual {v2, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-nez v0, :cond_14f

    goto :goto_11c

    :cond_14f
    const/16 v6, 0xb

    goto/16 :goto_1d6

    :sswitch_153
    const-string v0, "SM-S908U1"

    invoke-virtual {v2, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-nez v0, :cond_15c

    goto :goto_11c

    :cond_15c
    const/16 v6, 0xa

    goto/16 :goto_1d6

    :sswitch_160
    const-string v0, "SM-G998U1"

    invoke-virtual {v2, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-nez v0, :cond_169

    goto :goto_11c

    :cond_169
    const/16 v6, 0x9

    goto/16 :goto_1d6

    :sswitch_16d
    const-string v0, "SM-G991U1"

    invoke-virtual {v2, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-nez v0, :cond_176

    goto :goto_11c

    :cond_176
    const/16 v6, 0x8

    goto/16 :goto_1d6

    :sswitch_17a
    const-string v0, "SM-F926U1"

    invoke-virtual {v2, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-nez v0, :cond_183

    goto :goto_11c

    :cond_183
    const/4 v6, 0x7

    goto :goto_1d6

    :sswitch_185
    const-string v0, "SM-F711U1"

    invoke-virtual {v2, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-nez v0, :cond_18e

    goto :goto_11c

    :cond_18e
    const/4 v6, 0x6

    goto :goto_1d6

    :sswitch_190
    const-string v0, "Pixel 5a"

    invoke-virtual {v2, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-nez v0, :cond_199

    goto :goto_11c

    :cond_199
    const/4 v6, 0x5

    goto :goto_1d6

    :sswitch_19b
    const-string v0, "Pixel 4a"

    invoke-virtual {v2, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-nez v0, :cond_1a5

    goto/16 :goto_11c

    :cond_1a5
    const/4 v6, 0x4

    goto :goto_1d6

    :sswitch_1a7
    const-string v0, "Pixel 3a"

    invoke-virtual {v2, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-nez v0, :cond_1b1

    goto/16 :goto_11c

    :cond_1b1
    const/4 v6, 0x3

    goto :goto_1d6

    :sswitch_1b3
    const-string v0, "SM-A528B"

    invoke-virtual {v2, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-nez v0, :cond_1bd

    goto/16 :goto_11c

    :cond_1bd
    const/4 v6, 0x2

    goto :goto_1d6

    :sswitch_1bf
    const-string v0, "Pixel 4a (5G)"

    invoke-virtual {v2, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-nez v0, :cond_1c9

    goto/16 :goto_11c

    :cond_1c9
    move v6, v11

    goto :goto_1d6

    :sswitch_1cb
    const-string v0, "Pixel 3a XL"

    invoke-virtual {v2, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-nez v0, :cond_1d5

    goto/16 :goto_11c

    :cond_1d5
    move v6, v12

    :goto_1d6
    packed-switch v6, :pswitch_data_1916

    return-wide v24

    .line 1561
    :pswitch_1da
    invoke-virtual {v3}, Ljava/lang/String;->hashCode()I

    invoke-virtual {v3, v7}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-nez v0, :cond_1ee

    invoke-virtual {v3, v10}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-nez v0, :cond_1ea

    return-wide v24

    :cond_1ea
    if-eq v4, v8, :cond_1ed

    return-wide v24

    :cond_1ed
    return-wide v29

    :cond_1ee
    return-wide v18

    :pswitch_1ef
    const-wide v0, 0x3fca52157689ca19L    # 0.20563

    return-wide v0

    :pswitch_1f5
    const-wide v0, 0x3fc1eb851eb851ecL    # 0.14

    return-wide v0

    :pswitch_1fb
    return-wide v29

    :pswitch_1fc
    const-wide v0, 0x3fc9c28f5c28f5c3L    # 0.20125

    return-wide v0

    :pswitch_202
    return-wide v18

    :pswitch_203
    return-wide v22

    .line 1479
    :pswitch_204
    invoke-virtual {v2}, Ljava/lang/String;->hashCode()I

    invoke-virtual {v2}, Ljava/lang/String;->hashCode()I

    move-result v0

    sparse-switch v0, :sswitch_data_1938

    :goto_20e
    move v6, v13

    goto :goto_25c

    :sswitch_210
    const-string v0, "Pixel 4 XL"

    invoke-virtual {v2, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-nez v0, :cond_219

    goto :goto_20e

    :cond_219
    const/4 v6, 0x6

    goto :goto_25c

    :sswitch_21b
    const-string v0, "Pixel 5"

    invoke-virtual {v2, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-nez v0, :cond_224

    goto :goto_20e

    :cond_224
    const/4 v6, 0x5

    goto :goto_25c

    :sswitch_226
    const-string v0, "Pixel 4"

    invoke-virtual {v2, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-nez v0, :cond_22f

    goto :goto_20e

    :cond_22f
    const/4 v6, 0x4

    goto :goto_25c

    :sswitch_231
    const-string v0, "SM-G991U1"

    invoke-virtual {v2, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-nez v0, :cond_23a

    goto :goto_20e

    :cond_23a
    const/4 v6, 0x3

    goto :goto_25c

    :sswitch_23c
    const-string v0, "SM-F926U1"

    invoke-virtual {v2, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-nez v0, :cond_245

    goto :goto_20e

    :cond_245
    const/4 v6, 0x2

    goto :goto_25c

    :sswitch_247
    const-string v0, "SM-F711U1"

    invoke-virtual {v2, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-nez v0, :cond_250

    goto :goto_20e

    :cond_250
    move v6, v11

    goto :goto_25c

    :sswitch_252
    const-string v0, "Pixel 5a"

    invoke-virtual {v2, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-nez v0, :cond_25b

    goto :goto_20e

    :cond_25b
    move v6, v12

    :goto_25c
    packed-switch v6, :pswitch_data_1956

    return-wide v26

    :pswitch_260
    return-wide v29

    .line 1490
    :pswitch_261
    invoke-virtual {v3}, Ljava/lang/String;->hashCode()I

    invoke-virtual {v3, v9}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-nez v0, :cond_272

    invoke-virtual {v3, v7}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-nez v0, :cond_271

    return-wide v24

    :cond_271
    return-wide v18

    :cond_272
    const-wide v0, 0x3fc9c28f5c28f5c3L    # 0.20125

    return-wide v0

    .line 1481
    :pswitch_278
    invoke-virtual {v3}, Ljava/lang/String;->hashCode()I

    invoke-virtual {v3, v7}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-nez v0, :cond_282

    return-wide v20

    :cond_282
    return-wide v29

    :pswitch_283
    return-wide v18

    .line 1529
    :pswitch_284
    invoke-virtual {v3}, Ljava/lang/String;->hashCode()I

    invoke-virtual {v3, v9}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-nez v0, :cond_295

    invoke-virtual {v3, v7}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-nez v0, :cond_294

    return-wide v26

    :cond_294
    return-wide v18

    :cond_295
    return-wide v29

    .line 1513
    :pswitch_296
    invoke-virtual {v3}, Ljava/lang/String;->hashCode()I

    invoke-virtual {v3}, Ljava/lang/String;->hashCode()I

    move-result v0

    sparse-switch v0, :sswitch_data_1968

    :goto_2a0
    move v10, v13

    goto :goto_2bc

    :sswitch_2a2
    invoke-virtual {v3, v10}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-nez v0, :cond_2a9

    goto :goto_2a0

    :cond_2a9
    const/4 v10, 0x2

    goto :goto_2bc

    :sswitch_2ab
    invoke-virtual {v3, v7}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-nez v0, :cond_2b2

    goto :goto_2a0

    :cond_2b2
    move v10, v11

    goto :goto_2bc

    :sswitch_2b4
    invoke-virtual {v3, v9}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-nez v0, :cond_2bb

    goto :goto_2a0

    :cond_2bb
    move v10, v12

    :goto_2bc
    packed-switch v10, :pswitch_data_1976

    return-wide v26

    :pswitch_2c0
    if-eq v4, v8, :cond_2c3

    return-wide v26

    :cond_2c3
    return-wide v22

    :pswitch_2c4
    return-wide v18

    :pswitch_2c5
    return-wide v29

    .line 1499
    :pswitch_2c6
    invoke-virtual {v3}, Ljava/lang/String;->hashCode()I

    invoke-virtual {v3, v7}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-nez v0, :cond_2da

    invoke-virtual {v3, v10}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-nez v0, :cond_2d6

    return-wide v24

    :cond_2d6
    if-eq v4, v8, :cond_2d9

    return-wide v24

    :cond_2d9
    return-wide v29

    :cond_2da
    return-wide v18

    .line 1448
    :pswitch_2db
    invoke-virtual {v2}, Ljava/lang/String;->hashCode()I

    const-string v0, "Pixel 3"

    invoke-virtual {v2, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-nez v0, :cond_341

    const-string v0, "Pixel 4"

    invoke-virtual {v2, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-nez v0, :cond_2f4

    const-wide v0, 0x3ff6666666666666L    # 1.4

    return-wide v0

    .line 1459
    :cond_2f4
    invoke-virtual {v3}, Ljava/lang/String;->hashCode()I

    invoke-virtual {v3}, Ljava/lang/String;->hashCode()I

    move-result v0

    sparse-switch v0, :sswitch_data_1980

    :goto_2fe
    move v9, v13

    goto :goto_323

    :sswitch_300
    invoke-virtual {v3, v5}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-nez v0, :cond_307

    goto :goto_2fe

    :cond_307
    const/4 v9, 0x3

    goto :goto_323

    :sswitch_309
    invoke-virtual {v3, v10}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-nez v0, :cond_310

    goto :goto_2fe

    :cond_310
    const/4 v9, 0x2

    goto :goto_323

    :sswitch_312
    invoke-virtual {v3, v7}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-nez v0, :cond_319

    goto :goto_2fe

    :cond_319
    move v9, v11

    goto :goto_323

    :sswitch_31b
    invoke-virtual {v3, v9}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-nez v0, :cond_322

    goto :goto_2fe

    :cond_322
    move v9, v12

    :goto_323
    packed-switch v9, :pswitch_data_1992

    const-wide v0, 0x3ff6666666666666L    # 1.4

    return-wide v0

    :pswitch_32c
    const-wide v0, 0x3fb64840e1719f80L    # 0.08704

    return-wide v0

    :pswitch_332
    if-eq v4, v8, :cond_33a

    const-wide v0, 0x3ff6666666666666L    # 1.4

    return-wide v0

    :cond_33a
    return-wide v29

    :pswitch_33b
    const-wide v0, 0x3fc8a3d70a3d70a4L    # 0.1925

    return-wide v0

    .line 1450
    :cond_341
    invoke-virtual {v3}, Ljava/lang/String;->hashCode()I

    invoke-virtual {v3, v9}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-nez v0, :cond_352

    invoke-virtual {v3, v7}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-nez v0, :cond_351

    return-wide v26

    :cond_351
    return-wide v22

    :cond_352
    return-wide v29

    :pswitch_353
    const/16 v0, 0x1c

    if-eq v1, v0, :cond_35d

    const-wide v0, 0x3fb1eb851eb851ecL    # 0.07

    return-wide v0

    .line 251
    :cond_35d
    invoke-virtual {v2}, Ljava/lang/String;->hashCode()I

    const-string v0, "SM-G965N"

    invoke-virtual {v2, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-nez v0, :cond_36e

    const-wide v0, 0x3fb1eb851eb851ecL    # 0.07

    return-wide v0

    :cond_36e
    const-wide v0, 0x3faae147ae147ae1L    # 0.0525

    return-wide v0

    :pswitch_374
    packed-switch v1, :pswitch_data_199e

    const-wide v0, 0x3ff0cccccccccccdL    # 1.05

    return-wide v0

    .line 1366
    :pswitch_37d
    invoke-virtual {v3}, Ljava/lang/String;->hashCode()I

    invoke-virtual {v3, v9}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-nez v0, :cond_391

    invoke-virtual {v3, v10}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-nez v0, :cond_38d

    return-wide v20

    :cond_38d
    if-eq v4, v8, :cond_390

    return-wide v20

    :cond_390
    return-wide v18

    :cond_391
    const-wide v0, 0x3fc1eb851eb851ecL    # 0.14

    return-wide v0

    :pswitch_397
    return-wide v29

    .line 1333
    :pswitch_398
    invoke-virtual {v2}, Ljava/lang/String;->hashCode()I

    invoke-virtual {v2}, Ljava/lang/String;->hashCode()I

    move-result v0

    sparse-switch v0, :sswitch_data_19b6

    :goto_3a2
    move v6, v13

    goto/16 :goto_416

    :sswitch_3a5
    const-string v0, "CPH2127"

    invoke-virtual {v2, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-nez v0, :cond_3ae

    goto :goto_3a2

    :cond_3ae
    const/16 v6, 0x9

    goto/16 :goto_416

    :sswitch_3b2
    const-string v0, "M2101K7AG"

    invoke-virtual {v2, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-nez v0, :cond_3bb

    goto :goto_3a2

    :cond_3bb
    const/16 v6, 0x8

    goto/16 :goto_416

    :sswitch_3bf
    const-string v0, "Redmi Note 9S"

    invoke-virtual {v2, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-nez v0, :cond_3c8

    goto :goto_3a2

    :cond_3c8
    const/4 v6, 0x7

    goto :goto_416

    :sswitch_3ca
    const-string v0, "SM-S115DL"

    invoke-virtual {v2, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-nez v0, :cond_3d3

    goto :goto_3a2

    :cond_3d3
    const/4 v6, 0x6

    goto :goto_416

    :sswitch_3d5
    const-string v0, "SM-F916U1"

    invoke-virtual {v2, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-nez v0, :cond_3de

    goto :goto_3a2

    :cond_3de
    const/4 v6, 0x5

    goto :goto_416

    :sswitch_3e0
    const-string v0, "SM-N986U"

    invoke-virtual {v2, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-nez v0, :cond_3e9

    goto :goto_3a2

    :cond_3e9
    const/4 v6, 0x4

    goto :goto_416

    :sswitch_3eb
    const-string v0, "SM-M115F"

    invoke-virtual {v2, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-nez v0, :cond_3f4

    goto :goto_3a2

    :cond_3f4
    const/4 v6, 0x3

    goto :goto_416

    :sswitch_3f6
    const-string v0, "SM-A715F"

    invoke-virtual {v2, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-nez v0, :cond_3ff

    goto :goto_3a2

    :cond_3ff
    const/4 v6, 0x2

    goto :goto_416

    :sswitch_401
    const-string v0, "SM-A207F"

    invoke-virtual {v2, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-nez v0, :cond_40a

    goto :goto_3a2

    :cond_40a
    move v6, v11

    goto :goto_416

    :sswitch_40c
    const-string v0, "Redmi Note 8"

    invoke-virtual {v2, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-nez v0, :cond_415

    goto :goto_3a2

    :cond_415
    move v6, v12

    :goto_416
    packed-switch v6, :pswitch_data_19e0

    return-wide v20

    .line 1345
    :pswitch_41a
    invoke-virtual {v3}, Ljava/lang/String;->hashCode()I

    invoke-virtual {v3, v9}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-nez v0, :cond_42e

    invoke-virtual {v3, v10}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-nez v0, :cond_42a

    return-wide v20

    :cond_42a
    if-eq v4, v8, :cond_42d

    return-wide v20

    :cond_42d
    return-wide v18

    :cond_42e
    const-wide v0, 0x3fc6666666666666L    # 0.175

    return-wide v0

    :pswitch_434
    const-wide v0, 0x3fc8a3d70a3d70a4L    # 0.1925

    return-wide v0

    :pswitch_43a
    const-wide v0, 0x3fd428f5c28f5c29L    # 0.315

    return-wide v0

    :pswitch_440
    return-wide v18

    .line 1292
    :pswitch_441
    invoke-virtual {v2}, Ljava/lang/String;->hashCode()I

    invoke-virtual {v2}, Ljava/lang/String;->hashCode()I

    move-result v0

    sparse-switch v0, :sswitch_data_19f8

    :goto_44b
    move v6, v13

    goto/16 :goto_4bf

    :sswitch_44e
    const-string v0, "Pixel 2 XL"

    invoke-virtual {v2, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-nez v0, :cond_457

    goto :goto_44b

    :cond_457
    const/16 v6, 0x9

    goto/16 :goto_4bf

    :sswitch_45b
    const-string v0, "CPH1931"

    invoke-virtual {v2, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-nez v0, :cond_464

    goto :goto_44b

    :cond_464
    const/16 v6, 0x8

    goto/16 :goto_4bf

    :sswitch_468
    const-string v0, "Redmi Note 9 Pro"

    invoke-virtual {v2, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-nez v0, :cond_471

    goto :goto_44b

    :cond_471
    const/4 v6, 0x7

    goto :goto_4bf

    :sswitch_473
    const-string v0, "SM-G981U1"

    invoke-virtual {v2, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-nez v0, :cond_47c

    goto :goto_44b

    :cond_47c
    const/4 v6, 0x6

    goto :goto_4bf

    :sswitch_47e
    const-string v0, "SM-G960U1"

    invoke-virtual {v2, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-nez v0, :cond_487

    goto :goto_44b

    :cond_487
    const/4 v6, 0x5

    goto :goto_4bf

    :sswitch_489
    const-string v0, "Pixel XL"

    invoke-virtual {v2, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-nez v0, :cond_492

    goto :goto_44b

    :cond_492
    const/4 v6, 0x4

    goto :goto_4bf

    :sswitch_494
    const-string v0, "SM-N9750"

    invoke-virtual {v2, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-nez v0, :cond_49d

    goto :goto_44b

    :cond_49d
    const/4 v6, 0x3

    goto :goto_4bf

    :sswitch_49f
    const-string v0, "moto g(7)"

    invoke-virtual {v2, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-nez v0, :cond_4a8

    goto :goto_44b

    :cond_4a8
    const/4 v6, 0x2

    goto :goto_4bf

    :sswitch_4aa
    const-string v0, "moto g(7) play"

    invoke-virtual {v2, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-nez v0, :cond_4b3

    goto :goto_44b

    :cond_4b3
    move v6, v11

    goto :goto_4bf

    :sswitch_4b5
    const-string v0, "Redmi 8"

    invoke-virtual {v2, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-nez v0, :cond_4be

    goto :goto_44b

    :cond_4be
    move v6, v12

    :goto_4bf
    packed-switch v6, :pswitch_data_1a22

    return-wide v26

    .line 1297
    :pswitch_4c3
    invoke-virtual {v3}, Ljava/lang/String;->hashCode()I

    invoke-virtual {v3, v9}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-nez v0, :cond_4d9

    invoke-virtual {v3, v7}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-nez v0, :cond_4d3

    return-wide v26

    :cond_4d3
    const-wide v0, 0x3fdecccccccccccdL    # 0.48125

    return-wide v0

    :cond_4d9
    const-wide v0, 0x3fd428f5c28f5c29L    # 0.315

    return-wide v0

    :pswitch_4df
    return-wide v18

    .line 1311
    :pswitch_4e0
    invoke-virtual {v3}, Ljava/lang/String;->hashCode()I

    invoke-virtual {v3, v7}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-nez v0, :cond_4f4

    invoke-virtual {v3, v10}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-nez v0, :cond_4f0

    return-wide v26

    :cond_4f0
    if-eq v4, v8, :cond_4f3

    return-wide v26

    :cond_4f3
    return-wide v18

    :cond_4f4
    return-wide v20

    :pswitch_4f5
    const-wide v0, 0x3fd0cccccccccccdL    # 0.2625

    return-wide v0

    :pswitch_4fb
    return-wide v29

    :pswitch_4fc
    const-wide v0, 0x3fd428f5c28f5c29L    # 0.315

    return-wide v0

    :pswitch_502
    return-wide v20

    .line 1005
    :pswitch_503
    invoke-virtual {v2}, Ljava/lang/String;->hashCode()I

    invoke-virtual {v2}, Ljava/lang/String;->hashCode()I

    move-result v0

    sparse-switch v0, :sswitch_data_1a3a

    :goto_50d
    move v0, v13

    goto/16 :goto_6b4

    :sswitch_510
    const-string v0, "Pixel 2 XL"

    invoke-virtual {v2, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-nez v0, :cond_519

    goto :goto_50d

    :cond_519
    const/16 v0, 0x1f

    goto/16 :goto_6b4

    :sswitch_51d
    const-string v0, "ASUS_X00TD"

    invoke-virtual {v2, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-nez v0, :cond_526

    goto :goto_50d

    :cond_526
    move v0, v8

    goto/16 :goto_6b4

    :sswitch_529
    const-string v0, "ONEPLUS A6013"

    invoke-virtual {v2, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-nez v0, :cond_532

    goto :goto_50d

    :cond_532
    const/16 v0, 0x1d

    goto/16 :goto_6b4

    :sswitch_536
    const-string v0, "ONEPLUS A5010"

    invoke-virtual {v2, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-nez v0, :cond_53f

    goto :goto_50d

    :cond_53f
    const/16 v0, 0x1c

    goto/16 :goto_6b4

    :sswitch_543
    const-string v0, "Pixel 3"

    invoke-virtual {v2, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-nez v0, :cond_54c

    goto :goto_50d

    :cond_54c
    const/16 v0, 0x1b

    goto/16 :goto_6b4

    :sswitch_550
    const-string v0, "LM-V405"

    invoke-virtual {v2, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-nez v0, :cond_559

    goto :goto_50d

    :cond_559
    const/16 v0, 0x1a

    goto/16 :goto_6b4

    :sswitch_55d
    const-string v0, "LM-Q910"

    invoke-virtual {v2, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-nez v0, :cond_566

    goto :goto_50d

    :cond_566
    const/16 v0, 0x19

    goto/16 :goto_6b4

    :sswitch_56a
    const-string v0, "SM-N950U1"

    invoke-virtual {v2, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-nez v0, :cond_573

    goto :goto_50d

    :cond_573
    const/16 v0, 0x18

    goto/16 :goto_6b4

    :sswitch_577
    const-string v0, "Redmi Note 6 Pro"

    invoke-virtual {v2, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-nez v0, :cond_580

    goto :goto_50d

    :cond_580
    const/16 v0, 0x17

    goto/16 :goto_6b4

    :sswitch_584
    const-string v0, "SM-J415FN"

    invoke-virtual {v2, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-nez v0, :cond_58d

    goto :goto_50d

    :cond_58d
    const/16 v0, 0x16

    goto/16 :goto_6b4

    :sswitch_591
    const-string v0, "Nokia 7.2"

    invoke-virtual {v2, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-nez v0, :cond_59b

    goto/16 :goto_50d

    :cond_59b
    const/16 v0, 0x15

    goto/16 :goto_6b4

    :sswitch_59f
    const-string v0, "SHV39"

    invoke-virtual {v2, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-nez v0, :cond_5a9

    goto/16 :goto_50d

    :cond_5a9
    const/16 v0, 0x14

    goto/16 :goto_6b4

    :sswitch_5ad
    const-string v0, "Mi A1"

    invoke-virtual {v2, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-nez v0, :cond_5b7

    goto/16 :goto_50d

    :cond_5b7
    const/16 v0, 0x13

    goto/16 :goto_6b4

    :sswitch_5bb
    const-string v0, "H9493"

    invoke-virtual {v2, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-nez v0, :cond_5c5

    goto/16 :goto_50d

    :cond_5c5
    const/16 v0, 0x12

    goto/16 :goto_6b4

    :sswitch_5c9
    const-string v0, "H8416"

    invoke-virtual {v2, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-nez v0, :cond_5d3

    goto/16 :goto_50d

    :cond_5d3
    const/16 v0, 0x11

    goto/16 :goto_6b4

    :sswitch_5d7
    const-string v0, "H8266"

    invoke-virtual {v2, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-nez v0, :cond_5e1

    goto/16 :goto_50d

    :cond_5e1
    const/16 v0, 0x10

    goto/16 :goto_6b4

    :sswitch_5e5
    const-string v0, "H8216"

    invoke-virtual {v2, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-nez v0, :cond_5ef

    goto/16 :goto_50d

    :cond_5ef
    const/16 v0, 0xf

    goto/16 :goto_6b4

    :sswitch_5f3
    const-string v0, "801SO"

    invoke-virtual {v2, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-nez v0, :cond_5fd

    goto/16 :goto_50d

    :cond_5fd
    const/16 v0, 0xe

    goto/16 :goto_6b4

    :sswitch_601
    const-string v0, "Pixel 3a"

    invoke-virtual {v2, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-nez v0, :cond_60b

    goto/16 :goto_50d

    :cond_60b
    const/16 v0, 0xd

    goto/16 :goto_6b4

    :sswitch_60f
    const-string v0, "SM-T837V"

    invoke-virtual {v2, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-nez v0, :cond_619

    goto/16 :goto_50d

    :cond_619
    const/16 v0, 0xc

    goto/16 :goto_6b4

    :sswitch_61d
    const-string v0, "SM-T827V"

    invoke-virtual {v2, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-nez v0, :cond_627

    goto/16 :goto_50d

    :cond_627
    const/16 v0, 0xb

    goto/16 :goto_6b4

    :sswitch_62b
    const-string v0, "SM-J415F"

    invoke-virtual {v2, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-nez v0, :cond_635

    goto/16 :goto_50d

    :cond_635
    const/16 v0, 0xa

    goto/16 :goto_6b4

    :sswitch_639
    const-string v0, "Nokia 9"

    invoke-virtual {v2, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-nez v0, :cond_643

    goto/16 :goto_50d

    :cond_643
    const/16 v0, 0x9

    goto/16 :goto_6b4

    :sswitch_647
    const-string v0, "moto g(7) plus"

    invoke-virtual {v2, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-nez v0, :cond_651

    goto/16 :goto_50d

    :cond_651
    const/16 v0, 0x8

    goto/16 :goto_6b4

    :sswitch_655
    const-string v0, "SM-T720"

    invoke-virtual {v2, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-nez v0, :cond_65f

    goto/16 :goto_50d

    :cond_65f
    const/4 v0, 0x7

    goto :goto_6b4

    :sswitch_661
    const-string v0, "U693CL"

    invoke-virtual {v2, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-nez v0, :cond_66b

    goto/16 :goto_50d

    :cond_66b
    const/4 v0, 0x6

    goto :goto_6b4

    :sswitch_66d
    const-string v0, "SH-03K"

    invoke-virtual {v2, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-nez v0, :cond_677

    goto/16 :goto_50d

    :cond_677
    const/4 v0, 0x5

    goto :goto_6b4

    :sswitch_679
    const-string v0, "SH-01L"

    invoke-virtual {v2, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-nez v0, :cond_683

    goto/16 :goto_50d

    :cond_683
    const/4 v0, 0x4

    goto :goto_6b4

    :sswitch_685
    const-string v0, "SC-03K"

    invoke-virtual {v2, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-nez v0, :cond_68f

    goto/16 :goto_50d

    :cond_68f
    const/4 v0, 0x3

    goto :goto_6b4

    :sswitch_691
    const-string v0, "SC-02K"

    invoke-virtual {v2, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-nez v0, :cond_69b

    goto/16 :goto_50d

    :cond_69b
    const/4 v0, 0x2

    goto :goto_6b4

    :sswitch_69d
    const-string v0, "MI MAX 3"

    invoke-virtual {v2, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-nez v0, :cond_6a7

    goto/16 :goto_50d

    :cond_6a7
    move v0, v11

    goto :goto_6b4

    :sswitch_6a9
    const-string v0, "MI 8 Pro"

    invoke-virtual {v2, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-nez v0, :cond_6b3

    goto/16 :goto_50d

    :cond_6b3
    move v0, v12

    :goto_6b4
    packed-switch v0, :pswitch_data_1abc

    const-wide v0, 0x3ff0cccccccccccdL    # 1.05

    return-wide v0

    .line 1015
    :pswitch_6bd
    invoke-virtual {v3}, Ljava/lang/String;->hashCode()I

    invoke-virtual {v3, v7}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-nez v0, :cond_6d1

    invoke-virtual {v3, v10}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-nez v0, :cond_6cd

    return-wide v26

    :cond_6cd
    if-eq v4, v8, :cond_6d0

    return-wide v26

    :cond_6d0
    return-wide v22

    :cond_6d1
    const-wide/high16 v0, 0x3fdc000000000000L    # 0.4375

    return-wide v0

    .line 1157
    :pswitch_6d4
    invoke-virtual {v3}, Ljava/lang/String;->hashCode()I

    invoke-virtual {v3, v9}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-nez v0, :cond_6ea

    invoke-virtual {v3, v10}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-nez v0, :cond_6e4

    return-wide v20

    :cond_6e4
    const-wide v0, 0x3fc6666666666666L    # 0.175

    return-wide v0

    :cond_6ea
    return-wide v29

    .line 1150
    :pswitch_6eb
    invoke-virtual {v3}, Ljava/lang/String;->hashCode()I

    invoke-virtual {v3, v9}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-nez v0, :cond_6f5

    return-wide v18

    :cond_6f5
    return-wide v29

    .line 1166
    :pswitch_6f6
    invoke-virtual {v3}, Ljava/lang/String;->hashCode()I

    invoke-virtual {v3, v10}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-nez v0, :cond_70c

    invoke-virtual {v3, v5}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-nez v0, :cond_706

    return-wide v29

    :cond_706
    const-wide v0, 0x3fb883126e978d50L    # 0.09575

    return-wide v0

    :cond_70c
    if-eq v4, v8, :cond_70f

    return-wide v29

    :cond_70f
    const-wide v0, 0x3fc6666666666666L    # 0.175

    return-wide v0

    .line 1073
    :pswitch_715
    invoke-virtual {v3}, Ljava/lang/String;->hashCode()I

    invoke-virtual {v3, v10}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-nez v0, :cond_71f

    return-wide v20

    :cond_71f
    if-eq v4, v8, :cond_722

    return-wide v29

    :cond_722
    const-wide v0, 0x3fc6666666666666L    # 0.175

    return-wide v0

    :pswitch_728
    return-wide v18

    .line 1127
    :pswitch_729
    invoke-virtual {v3}, Ljava/lang/String;->hashCode()I

    invoke-virtual {v3}, Ljava/lang/String;->hashCode()I

    move-result v0

    sparse-switch v0, :sswitch_data_1b00

    :goto_733
    move v10, v13

    goto :goto_74f

    :sswitch_735
    invoke-virtual {v3, v5}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-nez v0, :cond_73c

    goto :goto_733

    :cond_73c
    const/4 v10, 0x2

    goto :goto_74f

    :sswitch_73e
    invoke-virtual {v3, v10}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-nez v0, :cond_745

    goto :goto_733

    :cond_745
    move v10, v11

    goto :goto_74f

    :sswitch_747
    invoke-virtual {v3, v9}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-nez v0, :cond_74e

    goto :goto_733

    :cond_74e
    move v10, v12

    :goto_74f
    packed-switch v10, :pswitch_data_1b0e

    return-wide v26

    :pswitch_753
    const-wide v0, 0x3fc883126e978d50L    # 0.1915

    return-wide v0

    :pswitch_759
    if-eq v4, v8, :cond_75c

    return-wide v26

    :cond_75c
    return-wide v22

    :pswitch_75d
    return-wide v24

    .line 1223
    :pswitch_75e
    invoke-virtual {v3}, Ljava/lang/String;->hashCode()I

    invoke-virtual {v3}, Ljava/lang/String;->hashCode()I

    move-result v0

    sparse-switch v0, :sswitch_data_1b18

    :goto_768
    move v10, v13

    goto :goto_784

    :sswitch_76a
    invoke-virtual {v3, v10}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-nez v0, :cond_771

    goto :goto_768

    :cond_771
    const/4 v10, 0x2

    goto :goto_784

    :sswitch_773
    invoke-virtual {v3, v7}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-nez v0, :cond_77a

    goto :goto_768

    :cond_77a
    move v10, v11

    goto :goto_784

    :sswitch_77c
    invoke-virtual {v3, v9}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-nez v0, :cond_783

    goto :goto_768

    :cond_783
    move v10, v12

    :goto_784
    packed-switch v10, :pswitch_data_1b26

    return-wide v26

    :pswitch_788
    if-eq v4, v8, :cond_78b

    return-wide v26

    :cond_78b
    return-wide v22

    :pswitch_78c
    const-wide v0, 0x3fd7cce1c58255b0L    # 0.37188

    return-wide v0

    :pswitch_792
    const-wide v0, 0x3fd0cccccccccccdL    # 0.2625

    return-wide v0

    .line 1112
    :pswitch_798
    invoke-virtual {v3}, Ljava/lang/String;->hashCode()I

    invoke-virtual {v3, v7}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-nez v0, :cond_7ac

    invoke-virtual {v3, v10}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-nez v0, :cond_7a8

    return-wide v26

    :cond_7a8
    if-eq v4, v8, :cond_7ab

    return-wide v26

    :cond_7ab
    return-wide v24

    :cond_7ac
    return-wide v18

    .line 1048
    :pswitch_7ad
    invoke-virtual {v3}, Ljava/lang/String;->hashCode()I

    invoke-virtual {v3, v10}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-nez v0, :cond_7b7

    return-wide v16

    :cond_7b7
    return-wide v20

    .line 1041
    :pswitch_7b8
    invoke-virtual {v3}, Ljava/lang/String;->hashCode()I

    invoke-virtual {v3, v10}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-nez v0, :cond_7c2

    return-wide v14

    :cond_7c2
    return-wide v20

    .line 1029
    :pswitch_7c3
    invoke-virtual {v3}, Ljava/lang/String;->hashCode()I

    invoke-virtual {v3, v10}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-nez v0, :cond_7cd

    return-wide v14

    :cond_7cd
    if-eq v4, v8, :cond_7d0

    return-wide v14

    :cond_7d0
    return-wide v20

    .line 1008
    :pswitch_7d1
    invoke-virtual {v3}, Ljava/lang/String;->hashCode()I

    invoke-virtual {v3, v10}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-nez v0, :cond_7db

    return-wide v20

    :cond_7db
    return-wide v29

    :pswitch_7dc
    if-eq v4, v8, :cond_7df

    return-wide v26

    :cond_7df
    return-wide v22

    .line 1057
    :pswitch_7e0
    invoke-virtual {v3}, Ljava/lang/String;->hashCode()I

    invoke-virtual {v3}, Ljava/lang/String;->hashCode()I

    move-result v0

    sparse-switch v0, :sswitch_data_1b30

    :goto_7ea
    move v10, v13

    goto :goto_806

    :sswitch_7ec
    invoke-virtual {v3, v10}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-nez v0, :cond_7f3

    goto :goto_7ea

    :cond_7f3
    const/4 v10, 0x2

    goto :goto_806

    :sswitch_7f5
    invoke-virtual {v3, v7}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-nez v0, :cond_7fc

    goto :goto_7ea

    :cond_7fc
    move v10, v11

    goto :goto_806

    :sswitch_7fe
    invoke-virtual {v3, v9}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-nez v0, :cond_805

    goto :goto_7ea

    :cond_805
    move v10, v12

    :goto_806
    packed-switch v10, :pswitch_data_1b3e

    return-wide v26

    :pswitch_80a
    if-eq v4, v8, :cond_80d

    return-wide v26

    :cond_80d
    return-wide v22

    :pswitch_80e
    return-wide v20

    :pswitch_80f
    return-wide v29

    .line 1259
    :pswitch_810
    invoke-virtual {v3}, Ljava/lang/String;->hashCode()I

    invoke-virtual {v3, v9}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-nez v0, :cond_824

    invoke-virtual {v3, v10}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-nez v0, :cond_820

    return-wide v26

    :cond_820
    if-eq v4, v8, :cond_823

    return-wide v26

    :cond_823
    return-wide v22

    :cond_824
    return-wide v18

    :pswitch_825
    if-eq v4, v8, :cond_828

    return-wide v29

    :cond_828
    const-wide v0, 0x3fc6666666666666L    # 0.175

    return-wide v0

    .line 1273
    :pswitch_82e
    invoke-virtual {v3}, Ljava/lang/String;->hashCode()I

    invoke-virtual {v3}, Ljava/lang/String;->hashCode()I

    move-result v0

    sparse-switch v0, :sswitch_data_1b48

    :goto_838
    move v10, v13

    goto :goto_854

    :sswitch_83a
    invoke-virtual {v3, v5}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-nez v0, :cond_841

    goto :goto_838

    :cond_841
    const/4 v10, 0x2

    goto :goto_854

    :sswitch_843
    invoke-virtual {v3, v10}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-nez v0, :cond_84a

    goto :goto_838

    :cond_84a
    move v10, v11

    goto :goto_854

    :sswitch_84c
    invoke-virtual {v3, v9}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-nez v0, :cond_853

    goto :goto_838

    :cond_853
    move v10, v12

    :goto_854
    packed-switch v10, :pswitch_data_1b56

    return-wide v26

    :pswitch_858
    const-wide v0, 0x3fcabd9018e75793L    # 0.20891

    return-wide v0

    :pswitch_85e
    if-eq v4, v8, :cond_861

    return-wide v26

    :cond_861
    return-wide v24

    :pswitch_862
    const-wide v0, 0x3fd428f5c28f5c29L    # 0.315

    return-wide v0

    .line 1245
    :pswitch_868
    invoke-virtual {v3}, Ljava/lang/String;->hashCode()I

    invoke-virtual {v3, v9}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-nez v0, :cond_881

    invoke-virtual {v3, v10}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-nez v0, :cond_878

    return-wide v20

    :cond_878
    if-eq v4, v8, :cond_87b

    return-wide v29

    :cond_87b
    const-wide v0, 0x3fc7851eb851eb85L    # 0.18375

    return-wide v0

    :cond_881
    return-wide v29

    :pswitch_882
    const-wide v0, 0x3fd547ae147ae148L    # 0.3325

    return-wide v0

    .line 1209
    :pswitch_888
    invoke-virtual {v3}, Ljava/lang/String;->hashCode()I

    invoke-virtual {v3, v7}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-nez v0, :cond_8a6

    invoke-virtual {v3, v10}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-nez v0, :cond_89d

    const-wide v0, 0x3ff0cccccccccccdL    # 1.05

    return-wide v0

    :cond_89d
    if-eq v4, v6, :cond_8a5

    const-wide v0, 0x3ff0cccccccccccdL    # 1.05

    return-wide v0

    :cond_8a5
    return-wide v26

    :cond_8a6
    return-wide v14

    .line 1195
    :pswitch_8a7
    invoke-virtual {v3}, Ljava/lang/String;->hashCode()I

    invoke-virtual {v3, v9}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-nez v0, :cond_8bb

    invoke-virtual {v3, v10}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-nez v0, :cond_8b7

    return-wide v26

    :cond_8b7
    if-eq v4, v8, :cond_8ba

    return-wide v26

    :cond_8ba
    return-wide v24

    :cond_8bb
    const-wide v0, 0x3fd428f5c28f5c29L    # 0.315

    return-wide v0

    .line 1187
    :pswitch_8c1
    invoke-virtual {v3}, Ljava/lang/String;->hashCode()I

    invoke-virtual {v3, v9}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-nez v0, :cond_8d1

    invoke-virtual {v3, v10}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-nez v0, :cond_8d1

    return-wide v20

    :cond_8d1
    return-wide v29

    .line 1098
    :pswitch_8d2
    invoke-virtual {v3}, Ljava/lang/String;->hashCode()I

    invoke-virtual {v3, v9}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-nez v0, :cond_8e6

    invoke-virtual {v3, v10}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-nez v0, :cond_8e2

    return-wide v26

    :cond_8e2
    if-eq v4, v8, :cond_8e5

    return-wide v26

    :cond_8e5
    return-wide v22

    :cond_8e6
    return-wide v24

    .line 1086
    :pswitch_8e7
    invoke-virtual {v3}, Ljava/lang/String;->hashCode()I

    invoke-virtual {v3, v10}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-nez v0, :cond_8f1

    return-wide v29

    :cond_8f1
    if-eq v4, v8, :cond_8f4

    return-wide v29

    :cond_8f4
    const-wide v0, 0x3fc6666666666666L    # 0.175

    return-wide v0

    .line 858
    :pswitch_8fa
    invoke-virtual {v2}, Ljava/lang/String;->hashCode()I

    invoke-virtual {v2}, Ljava/lang/String;->hashCode()I

    move-result v0

    sparse-switch v0, :sswitch_data_1b60

    :goto_904
    move v0, v13

    goto/16 :goto_9cc

    :sswitch_907
    const-string v0, "Pixel 2 XL"

    invoke-virtual {v2, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-nez v0, :cond_910

    goto :goto_904

    :cond_910
    const/16 v0, 0xf

    goto/16 :goto_9cc

    :sswitch_914
    const-string v0, "ASUS_X00TD"

    invoke-virtual {v2, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-nez v0, :cond_91d

    goto :goto_904

    :cond_91d
    const/16 v0, 0xe

    goto/16 :goto_9cc

    :sswitch_921
    const-string v0, "Redmi 5 Plus"

    invoke-virtual {v2, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-nez v0, :cond_92a

    goto :goto_904

    :cond_92a
    const/16 v0, 0xd

    goto/16 :goto_9cc

    :sswitch_92e
    const-string v0, "Pixel 2"

    invoke-virtual {v2, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-nez v0, :cond_937

    goto :goto_904

    :cond_937
    const/16 v0, 0xc

    goto/16 :goto_9cc

    :sswitch_93b
    const-string v0, "SM-N960U1"

    invoke-virtual {v2, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-nez v0, :cond_944

    goto :goto_904

    :cond_944
    const/16 v0, 0xb

    goto/16 :goto_9cc

    :sswitch_948
    const-string v0, "SM-J260MU"

    invoke-virtual {v2, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-nez v0, :cond_951

    goto :goto_904

    :cond_951
    const/16 v0, 0xa

    goto/16 :goto_9cc

    :sswitch_955
    const-string v0, "vivo 1805"

    invoke-virtual {v2, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-nez v0, :cond_95e

    goto :goto_904

    :cond_95e
    const/16 v0, 0x9

    goto/16 :goto_9cc

    :sswitch_962
    const-string v0, "Nokia 2.1"

    invoke-virtual {v2, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-nez v0, :cond_96b

    goto :goto_904

    :cond_96b
    const/16 v0, 0x8

    goto/16 :goto_9cc

    :sswitch_96f
    const-string v0, "moto e5 play"

    invoke-virtual {v2, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-nez v0, :cond_978

    goto :goto_904

    :cond_978
    const/4 v0, 0x7

    goto :goto_9cc

    :sswitch_97a
    const-string v0, "F-01L"

    invoke-virtual {v2, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-nez v0, :cond_983

    goto :goto_904

    :cond_983
    const/4 v0, 0x6

    goto :goto_9cc

    :sswitch_985
    const-string v0, "TC77"

    invoke-virtual {v2, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-nez v0, :cond_98f

    goto/16 :goto_904

    :cond_98f
    const/4 v0, 0x5

    goto :goto_9cc

    :sswitch_991
    const-string v0, "SM-J727V"

    invoke-virtual {v2, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-nez v0, :cond_99b

    goto/16 :goto_904

    :cond_99b
    const/4 v0, 0x4

    goto :goto_9cc

    :sswitch_99d
    const-string v0, "Moto Z3 Play"

    invoke-virtual {v2, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-nez v0, :cond_9a7

    goto/16 :goto_904

    :cond_9a7
    const/4 v0, 0x3

    goto :goto_9cc

    :sswitch_9a9
    const-string v0, "Lenovo TB-8504F"

    invoke-virtual {v2, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-nez v0, :cond_9b3

    goto/16 :goto_904

    :cond_9b3
    const/4 v0, 0x2

    goto :goto_9cc

    :sswitch_9b5
    const-string v0, "DUB-LX1"

    invoke-virtual {v2, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-nez v0, :cond_9bf

    goto/16 :goto_904

    :cond_9bf
    move v0, v11

    goto :goto_9cc

    :sswitch_9c1
    const-string v0, "Redmi Note 5"

    invoke-virtual {v2, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-nez v0, :cond_9cb

    goto/16 :goto_904

    :cond_9cb
    move v0, v12

    :goto_9cc
    packed-switch v0, :pswitch_data_1ba2

    return-wide v26

    .line 918
    :pswitch_9d0
    invoke-virtual {v3}, Ljava/lang/String;->hashCode()I

    invoke-virtual {v3, v9}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-nez v0, :cond_9e3

    invoke-virtual {v3, v10}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-nez v0, :cond_9e0

    return-wide v22

    :cond_9e0
    if-eq v4, v6, :cond_9e3

    return-wide v22

    :cond_9e3
    return-wide v29

    .line 860
    :pswitch_9e4
    invoke-virtual {v3}, Ljava/lang/String;->hashCode()I

    invoke-virtual {v3, v10}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-nez v0, :cond_9f3

    const-wide v0, 0x3fdd66516db0dd83L    # 0.45937

    return-wide v0

    :cond_9f3
    if-eq v4, v8, :cond_9f8

    const-wide/high16 v0, 0x3fdc000000000000L    # 0.4375

    return-wide v0

    :cond_9f8
    return-wide v24

    .line 932
    :pswitch_9f9
    invoke-virtual {v3}, Ljava/lang/String;->hashCode()I

    invoke-virtual {v3, v10}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-nez v0, :cond_a14

    invoke-virtual {v3, v5}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-nez v0, :cond_a0e

    const-wide v0, 0x3fd428f5c28f5c29L    # 0.315

    return-wide v0

    :cond_a0e
    const-wide v0, 0x3fc64894c447c30dL    # 0.17409

    return-wide v0

    :cond_a14
    if-eq v4, v6, :cond_a17

    return-wide v24

    :cond_a17
    return-wide v22

    :pswitch_a18
    return-wide v29

    .line 962
    :pswitch_a19
    invoke-virtual {v3}, Ljava/lang/String;->hashCode()I

    invoke-virtual {v3, v9}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-nez v0, :cond_a32

    invoke-virtual {v3, v10}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-nez v0, :cond_a29

    return-wide v20

    :cond_a29
    if-eq v4, v8, :cond_a2c

    return-wide v29

    :cond_a2c
    const-wide v0, 0x3fc7851eb851eb85L    # 0.18375

    return-wide v0

    :cond_a32
    return-wide v29

    :pswitch_a33
    const-wide v0, 0x3fd547ae147ae148L    # 0.3325

    return-wide v0

    .line 994
    :pswitch_a39
    invoke-virtual {v3}, Ljava/lang/String;->hashCode()I

    invoke-virtual {v3, v9}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-nez v0, :cond_a49

    invoke-virtual {v3, v10}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-nez v0, :cond_a49

    return-wide v20

    :cond_a49
    return-wide v29

    .line 907
    :pswitch_a4a
    invoke-virtual {v3}, Ljava/lang/String;->hashCode()I

    invoke-virtual {v3, v9}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-nez v0, :cond_a60

    invoke-virtual {v3, v10}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-nez v0, :cond_a5f

    const-wide v0, 0x3fdecccccccccccdL    # 0.48125

    return-wide v0

    :cond_a5f
    return-wide v20

    :cond_a60
    return-wide v16

    .line 874
    :pswitch_a61
    invoke-virtual {v3}, Ljava/lang/String;->hashCode()I

    invoke-virtual {v3}, Ljava/lang/String;->hashCode()I

    move-result v0

    sparse-switch v0, :sswitch_data_1bc6

    :goto_a6b
    move v10, v13

    goto :goto_a87

    :sswitch_a6d
    invoke-virtual {v3, v10}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-nez v0, :cond_a74

    goto :goto_a6b

    :cond_a74
    const/4 v10, 0x2

    goto :goto_a87

    :sswitch_a76
    invoke-virtual {v3, v7}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-nez v0, :cond_a7d

    goto :goto_a6b

    :cond_a7d
    move v10, v11

    goto :goto_a87

    :sswitch_a7f
    invoke-virtual {v3, v9}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-nez v0, :cond_a86

    goto :goto_a6b

    :cond_a86
    move v10, v12

    :goto_a87
    packed-switch v10, :pswitch_data_1bd4

    return-wide v26

    :pswitch_a8b
    if-eq v4, v8, :cond_a8e

    return-wide v26

    :cond_a8e
    return-wide v24

    :pswitch_a8f
    const-wide v0, 0x3fdecccccccccccdL    # 0.48125

    return-wide v0

    :pswitch_a95
    const-wide v0, 0x3fd428f5c28f5c29L    # 0.315

    return-wide v0

    .line 976
    :pswitch_a9b
    invoke-virtual {v3}, Ljava/lang/String;->hashCode()I

    invoke-virtual {v3}, Ljava/lang/String;->hashCode()I

    move-result v0

    sparse-switch v0, :sswitch_data_1bde

    :goto_aa5
    move v9, v13

    goto :goto_aca

    :sswitch_aa7
    invoke-virtual {v3, v5}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-nez v0, :cond_aae

    goto :goto_aa5

    :cond_aae
    const/4 v9, 0x3

    goto :goto_aca

    :sswitch_ab0
    invoke-virtual {v3, v10}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-nez v0, :cond_ab7

    goto :goto_aa5

    :cond_ab7
    const/4 v9, 0x2

    goto :goto_aca

    :sswitch_ab9
    invoke-virtual {v3, v7}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-nez v0, :cond_ac0

    goto :goto_aa5

    :cond_ac0
    move v9, v11

    goto :goto_aca

    :sswitch_ac2
    invoke-virtual {v3, v9}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-nez v0, :cond_ac9

    goto :goto_aa5

    :cond_ac9
    move v9, v12

    :goto_aca
    packed-switch v9, :pswitch_data_1bf0

    return-wide v26

    :pswitch_ace
    const-wide v0, 0x3fc883126e978d50L    # 0.1915

    return-wide v0

    :pswitch_ad4
    if-eq v4, v8, :cond_ad7

    return-wide v26

    :cond_ad7
    return-wide v24

    :pswitch_ad8
    const-wide v0, 0x3fe399999999999aL    # 0.6125

    return-wide v0

    :pswitch_ade
    return-wide v16

    .line 955
    :pswitch_adf
    invoke-virtual {v3}, Ljava/lang/String;->hashCode()I

    invoke-virtual {v3, v10}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-nez v0, :cond_ae9

    return-wide v24

    :cond_ae9
    return-wide v29

    .line 900
    :pswitch_aea
    invoke-virtual {v3}, Ljava/lang/String;->hashCode()I

    invoke-virtual {v3, v9}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-nez v0, :cond_af4

    return-wide v26

    :cond_af4
    const-wide v0, 0x3fd428f5c28f5c29L    # 0.315

    return-wide v0

    .line 891
    :pswitch_afa
    invoke-virtual {v3}, Ljava/lang/String;->hashCode()I

    invoke-virtual {v3, v9}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-nez v0, :cond_b10

    invoke-virtual {v3, v10}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-nez v0, :cond_b0f

    const-wide v0, 0x3fdecccccccccccdL    # 0.48125

    return-wide v0

    :cond_b0f
    return-wide v20

    :cond_b10
    return-wide v16

    :pswitch_b11
    return-wide v18

    :pswitch_b12
    if-eq v4, v6, :cond_b15

    return-wide v24

    :cond_b15
    return-wide v22

    .line 598
    :pswitch_b16
    invoke-virtual {v2}, Ljava/lang/String;->hashCode()I

    invoke-virtual {v2}, Ljava/lang/String;->hashCode()I

    move-result v0

    sparse-switch v0, :sswitch_data_1bfc

    :goto_b20
    move v0, v13

    goto/16 :goto_d38

    :sswitch_b23
    const-string v0, "HTC 10"

    invoke-virtual {v2, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-nez v0, :cond_b2c

    goto :goto_b20

    :cond_b2c
    const/16 v0, 0x27

    goto/16 :goto_d38

    :sswitch_b30
    const-string v0, "MI 5s Plus"

    invoke-virtual {v2, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-nez v0, :cond_b39

    goto :goto_b20

    :cond_b39
    const/16 v0, 0x26

    goto/16 :goto_d38

    :sswitch_b3d
    const-string v0, "HTC U11 plus"

    invoke-virtual {v2, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-nez v0, :cond_b46

    goto :goto_b20

    :cond_b46
    const/16 v0, 0x25

    goto/16 :goto_d38

    :sswitch_b4a
    const-string v0, "Nokia 8 Sirocco"

    invoke-virtual {v2, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-nez v0, :cond_b53

    goto :goto_b20

    :cond_b53
    const/16 v0, 0x24

    goto/16 :goto_d38

    :sswitch_b57
    const-string v0, "ONEPLUS A3003"

    invoke-virtual {v2, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-nez v0, :cond_b60

    goto :goto_b20

    :cond_b60
    const/16 v0, 0x23

    goto/16 :goto_d38

    :sswitch_b64
    const-string v0, "Pixel 2"

    invoke-virtual {v2, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-nez v0, :cond_b6d

    goto :goto_b20

    :cond_b6d
    const/16 v0, 0x22

    goto/16 :goto_d38

    :sswitch_b71
    const-string v0, "LG-H932"

    invoke-virtual {v2, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-nez v0, :cond_b7a

    goto :goto_b20

    :cond_b7a
    const/16 v0, 0x21

    goto/16 :goto_d38

    :sswitch_b7e
    const-string v0, "Mi MIX 2"

    invoke-virtual {v2, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-nez v0, :cond_b87

    goto :goto_b20

    :cond_b87
    const/16 v0, 0x20

    goto/16 :goto_d38

    :sswitch_b8b
    const-string v0, "SM-G965U1"

    invoke-virtual {v2, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-nez v0, :cond_b94

    goto :goto_b20

    :cond_b94
    const/16 v0, 0x1f

    goto/16 :goto_d38

    :sswitch_b98
    const-string v0, "SM-G960U1"

    invoke-virtual {v2, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-nez v0, :cond_ba2

    goto/16 :goto_b20

    :cond_ba2
    move v0, v8

    goto/16 :goto_d38

    :sswitch_ba5
    const-string v0, "SM-G955U1"

    invoke-virtual {v2, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-nez v0, :cond_baf

    goto/16 :goto_b20

    :cond_baf
    const/16 v0, 0x1d

    goto/16 :goto_d38

    :sswitch_bb3
    const-string v0, "SM-G950U1"

    invoke-virtual {v2, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-nez v0, :cond_bbd

    goto/16 :goto_b20

    :cond_bbd
    const/16 v0, 0x1c

    goto/16 :goto_d38

    :sswitch_bc1
    const-string v0, "SM-G935R4"

    invoke-virtual {v2, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-nez v0, :cond_bcb

    goto/16 :goto_b20

    :cond_bcb
    const/16 v0, 0x1b

    goto/16 :goto_d38

    :sswitch_bcf
    const-string v0, "moto e5 play"

    invoke-virtual {v2, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-nez v0, :cond_bd9

    goto/16 :goto_b20

    :cond_bd9
    const/16 v0, 0x1a

    goto/16 :goto_d38

    :sswitch_bdd
    const-string v0, "SOV33"

    invoke-virtual {v2, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-nez v0, :cond_be7

    goto/16 :goto_b20

    :cond_be7
    const/16 v0, 0x19

    goto/16 :goto_d38

    :sswitch_beb
    const-string v0, "Pixel"

    invoke-virtual {v2, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-nez v0, :cond_bf5

    goto/16 :goto_b20

    :cond_bf5
    const/16 v0, 0x18

    goto/16 :goto_d38

    :sswitch_bf9
    const-string v0, "MI 5s"

    invoke-virtual {v2, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-nez v0, :cond_c03

    goto/16 :goto_b20

    :cond_c03
    const/16 v0, 0x17

    goto/16 :goto_d38

    :sswitch_c07
    const-string v0, "H8324"

    invoke-virtual {v2, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-nez v0, :cond_c11

    goto/16 :goto_b20

    :cond_c11
    const/16 v0, 0x16

    goto/16 :goto_d38

    :sswitch_c15
    const-string v0, "H8314"

    invoke-virtual {v2, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-nez v0, :cond_c1f

    goto/16 :goto_b20

    :cond_c1f
    const/16 v0, 0x15

    goto/16 :goto_d38

    :sswitch_c23
    const-string v0, "G8441"

    invoke-virtual {v2, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-nez v0, :cond_c2d

    goto/16 :goto_b20

    :cond_c2d
    const/16 v0, 0x14

    goto/16 :goto_d38

    :sswitch_c31
    const-string v0, "G8342"

    invoke-virtual {v2, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-nez v0, :cond_c3b

    goto/16 :goto_b20

    :cond_c3b
    const/16 v0, 0x13

    goto/16 :goto_d38

    :sswitch_c3f
    const-string v0, "F8332"

    invoke-virtual {v2, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-nez v0, :cond_c49

    goto/16 :goto_b20

    :cond_c49
    const/16 v0, 0x12

    goto/16 :goto_d38

    :sswitch_c4d
    const-string v0, "F8331"

    invoke-virtual {v2, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-nez v0, :cond_c57

    goto/16 :goto_b20

    :cond_c57
    const/16 v0, 0x11

    goto/16 :goto_d38

    :sswitch_c5b
    const-string v0, "SM-N950U"

    invoke-virtual {v2, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-nez v0, :cond_c65

    goto/16 :goto_b20

    :cond_c65
    const/16 v0, 0x10

    goto/16 :goto_d38

    :sswitch_c69
    const-string v0, "SM-G9650"

    invoke-virtual {v2, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-nez v0, :cond_c73

    goto/16 :goto_b20

    :cond_c73
    const/16 v0, 0xf

    goto/16 :goto_d38

    :sswitch_c77
    const-string v0, "SM-G955W"

    invoke-virtual {v2, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-nez v0, :cond_c81

    goto/16 :goto_b20

    :cond_c81
    const/16 v0, 0xe

    goto/16 :goto_d38

    :sswitch_c85
    const-string v0, "SM-G955U"

    invoke-virtual {v2, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-nez v0, :cond_c8f

    goto/16 :goto_b20

    :cond_c8f
    const/16 v0, 0xd

    goto/16 :goto_d38

    :sswitch_c93
    const-string v0, "SM-G935T"

    invoke-virtual {v2, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-nez v0, :cond_c9d

    goto/16 :goto_b20

    :cond_c9d
    const/16 v0, 0xc

    goto/16 :goto_d38

    :sswitch_ca1
    const-string v0, "SM-G930V"

    invoke-virtual {v2, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-nez v0, :cond_cab

    goto/16 :goto_b20

    :cond_cab
    const/16 v0, 0xb

    goto/16 :goto_d38

    :sswitch_caf
    const-string v0, "SM-G892U"

    invoke-virtual {v2, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-nez v0, :cond_cb9

    goto/16 :goto_b20

    :cond_cb9
    const/16 v0, 0xa

    goto/16 :goto_d38

    :sswitch_cbd
    const-string v0, "SM-G892A"

    invoke-virtual {v2, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-nez v0, :cond_cc7

    goto/16 :goto_b20

    :cond_cc7
    const/16 v0, 0x9

    goto/16 :goto_d38

    :sswitch_ccb
    const-string v0, "SM-G885S"

    invoke-virtual {v2, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-nez v0, :cond_cd5

    goto/16 :goto_b20

    :cond_cd5
    const/16 v0, 0x8

    goto/16 :goto_d38

    :sswitch_cd9
    const-string v0, "SM-G8850"

    invoke-virtual {v2, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-nez v0, :cond_ce3

    goto/16 :goto_b20

    :cond_ce3
    const/4 v0, 0x7

    goto :goto_d38

    :sswitch_ce5
    const-string v0, "SM-A920F"

    invoke-virtual {v2, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-nez v0, :cond_cef

    goto/16 :goto_b20

    :cond_cef
    const/4 v0, 0x6

    goto :goto_d38

    :sswitch_cf1
    const-string v0, "SM-A9200"

    invoke-virtual {v2, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-nez v0, :cond_cfb

    goto/16 :goto_b20

    :cond_cfb
    const/4 v0, 0x5

    goto :goto_d38

    :sswitch_cfd
    const-string v0, "moto g(6)"

    invoke-virtual {v2, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-nez v0, :cond_d07

    goto/16 :goto_b20

    :cond_d07
    const/4 v0, 0x4

    goto :goto_d38

    :sswitch_d09
    const-string v0, "SAMSUNG-SM-G930A"

    invoke-virtual {v2, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-nez v0, :cond_d13

    goto/16 :goto_b20

    :cond_d13
    const/4 v0, 0x3

    goto :goto_d38

    :sswitch_d15
    const-string v0, "SAMSUNG-SM-G891A"

    invoke-virtual {v2, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-nez v0, :cond_d1f

    goto/16 :goto_b20

    :cond_d1f
    const/4 v0, 0x2

    goto :goto_d38

    :sswitch_d21
    const-string v0, "SO-01J"

    invoke-virtual {v2, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-nez v0, :cond_d2b

    goto/16 :goto_b20

    :cond_d2b
    move v0, v11

    goto :goto_d38

    :sswitch_d2d
    const-string v0, "SAMSUNG-SM-G930AZ"

    invoke-virtual {v2, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-nez v0, :cond_d37

    goto/16 :goto_b20

    :cond_d37
    move v0, v12

    :goto_d38
    packed-switch v0, :pswitch_data_1c9e

    const-wide v0, 0x3fdecccccccccccdL    # 0.48125

    return-wide v0

    :pswitch_d41
    return-wide v18

    .line 675
    :pswitch_d42
    invoke-virtual {v3}, Ljava/lang/String;->hashCode()I

    invoke-virtual {v3, v9}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-nez v0, :cond_d56

    invoke-virtual {v3, v10}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-nez v0, :cond_d52

    return-wide v24

    :cond_d52
    if-eq v4, v8, :cond_d55

    return-wide v24

    :cond_d55
    return-wide v22

    :cond_d56
    return-wide v18

    .line 702
    :pswitch_d57
    invoke-virtual {v3}, Ljava/lang/String;->hashCode()I

    invoke-virtual {v3, v9}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-nez v0, :cond_d6a

    invoke-virtual {v3, v10}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-nez v0, :cond_d67

    return-wide v24

    :cond_d67
    if-eq v4, v6, :cond_d6a

    return-wide v22

    :cond_d6a
    return-wide v29

    .line 821
    :pswitch_d6b
    invoke-virtual {v3}, Ljava/lang/String;->hashCode()I

    invoke-virtual {v3}, Ljava/lang/String;->hashCode()I

    move-result v0

    sparse-switch v0, :sswitch_data_1cf2

    :goto_d75
    move v10, v13

    goto :goto_d91

    :sswitch_d77
    invoke-virtual {v3, v5}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-nez v0, :cond_d7e

    goto :goto_d75

    :cond_d7e
    const/4 v10, 0x2

    goto :goto_d91

    :sswitch_d80
    invoke-virtual {v3, v10}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-nez v0, :cond_d87

    goto :goto_d75

    :cond_d87
    move v10, v11

    goto :goto_d91

    :sswitch_d89
    invoke-virtual {v3, v9}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-nez v0, :cond_d90

    goto :goto_d75

    :cond_d90
    move v10, v12

    :goto_d91
    packed-switch v10, :pswitch_data_1d00

    return-wide v18

    :pswitch_d95
    const-wide v0, 0x3fb883126e978d50L    # 0.09575

    return-wide v0

    :pswitch_d9b
    if-eq v4, v8, :cond_d9e

    return-wide v29

    :cond_d9e
    const-wide v0, 0x3fc7851eb851eb85L    # 0.18375

    return-wide v0

    :pswitch_da4
    return-wide v29

    .line 793
    :pswitch_da5
    invoke-virtual {v3}, Ljava/lang/String;->hashCode()I

    invoke-virtual {v3}, Ljava/lang/String;->hashCode()I

    move-result v0

    sparse-switch v0, :sswitch_data_1d0a

    :goto_daf
    move v10, v13

    goto :goto_dcb

    :sswitch_db1
    invoke-virtual {v3, v5}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-nez v0, :cond_db8

    goto :goto_daf

    :cond_db8
    const/4 v10, 0x2

    goto :goto_dcb

    :sswitch_dba
    invoke-virtual {v3, v10}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-nez v0, :cond_dc1

    goto :goto_daf

    :cond_dc1
    move v10, v11

    goto :goto_dcb

    :sswitch_dc3
    invoke-virtual {v3, v9}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-nez v0, :cond_dca

    goto :goto_daf

    :cond_dca
    move v10, v12

    :goto_dcb
    packed-switch v10, :pswitch_data_1d18

    return-wide v20

    :pswitch_dcf
    const-wide v0, 0x3fb883126e978d50L    # 0.09575

    return-wide v0

    :pswitch_dd5
    if-eq v4, v8, :cond_dd8

    return-wide v29

    :cond_dd8
    const-wide v0, 0x3fc7851eb851eb85L    # 0.18375

    return-wide v0

    :pswitch_dde
    return-wide v29

    .line 777
    :pswitch_ddf
    invoke-virtual {v3}, Ljava/lang/String;->hashCode()I

    invoke-virtual {v3}, Ljava/lang/String;->hashCode()I

    move-result v0

    sparse-switch v0, :sswitch_data_1d22

    :goto_de9
    move v10, v13

    goto :goto_e05

    :sswitch_deb
    invoke-virtual {v3, v10}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-nez v0, :cond_df2

    goto :goto_de9

    :cond_df2
    const/4 v10, 0x2

    goto :goto_e05

    :sswitch_df4
    invoke-virtual {v3, v7}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-nez v0, :cond_dfb

    goto :goto_de9

    :cond_dfb
    move v10, v11

    goto :goto_e05

    :sswitch_dfd
    invoke-virtual {v3, v9}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-nez v0, :cond_e04

    goto :goto_de9

    :cond_e04
    move v10, v12

    :goto_e05
    packed-switch v10, :pswitch_data_1d30

    return-wide v24

    :pswitch_e09
    if-eq v4, v8, :cond_e0c

    return-wide v24

    :cond_e0c
    return-wide v22

    :pswitch_e0d
    const-wide v0, 0x3fd0cccccccccccdL    # 0.2625

    return-wide v0

    :pswitch_e13
    return-wide v29

    .line 846
    :pswitch_e14
    invoke-virtual {v3}, Ljava/lang/String;->hashCode()I

    invoke-virtual {v3, v9}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-nez v0, :cond_e2a

    invoke-virtual {v3, v10}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-nez v0, :cond_e29

    const-wide v0, 0x3fdecccccccccccdL    # 0.48125

    return-wide v0

    :cond_e29
    return-wide v20

    :cond_e2a
    return-wide v16

    .line 837
    :pswitch_e2b
    invoke-virtual {v3}, Ljava/lang/String;->hashCode()I

    invoke-virtual {v3, v9}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-nez v0, :cond_e41

    invoke-virtual {v3, v5}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-nez v0, :cond_e3b

    return-wide v24

    :cond_e3b
    const-wide v0, 0x3fb64840e1719f80L    # 0.08704

    return-wide v0

    :cond_e41
    return-wide v18

    :pswitch_e42
    if-eq v4, v8, :cond_e45

    return-wide v29

    :cond_e45
    const-wide v0, 0x3fc7851eb851eb85L    # 0.18375

    return-wide v0

    .line 656
    :pswitch_e4b
    invoke-virtual {v3}, Ljava/lang/String;->hashCode()I

    invoke-virtual {v3, v10}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-nez v0, :cond_e55

    return-wide v18

    :cond_e55
    return-wide v29

    .line 648
    :pswitch_e56
    invoke-virtual {v3}, Ljava/lang/String;->hashCode()I

    invoke-virtual {v3, v9}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-nez v0, :cond_e60

    return-wide v24

    :cond_e60
    return-wide v18

    .line 600
    :pswitch_e61
    invoke-virtual {v3}, Ljava/lang/String;->hashCode()I

    invoke-virtual {v3}, Ljava/lang/String;->hashCode()I

    move-result v0

    sparse-switch v0, :sswitch_data_1d3a

    :goto_e6b
    move v10, v13

    goto :goto_e87

    :sswitch_e6d
    invoke-virtual {v3, v5}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-nez v0, :cond_e74

    goto :goto_e6b

    :cond_e74
    const/4 v10, 0x2

    goto :goto_e87

    :sswitch_e76
    invoke-virtual {v3, v10}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-nez v0, :cond_e7d

    goto :goto_e6b

    :cond_e7d
    move v10, v11

    goto :goto_e87

    :sswitch_e7f
    invoke-virtual {v3, v9}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-nez v0, :cond_e86

    goto :goto_e6b

    :cond_e86
    move v10, v12

    :goto_e87
    packed-switch v10, :pswitch_data_1d48

    return-wide v22

    :pswitch_e8b
    const-wide v0, 0x3fb64840e1719f80L    # 0.08704

    return-wide v0

    :pswitch_e91
    if-eq v4, v6, :cond_e94

    return-wide v22

    :cond_e94
    return-wide v29

    :pswitch_e95
    return-wide v18

    .line 809
    :pswitch_e96
    invoke-virtual {v3}, Ljava/lang/String;->hashCode()I

    invoke-virtual {v3, v10}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-nez v0, :cond_ea0

    return-wide v29

    :cond_ea0
    if-eq v4, v8, :cond_ea3

    return-wide v29

    :cond_ea3
    const-wide v0, 0x3fc7851eb851eb85L    # 0.18375

    return-wide v0

    :pswitch_ea9
    return-wide v29

    .line 759
    :pswitch_eaa
    invoke-virtual {v3}, Ljava/lang/String;->hashCode()I

    invoke-virtual {v3, v9}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-nez v0, :cond_ebd

    invoke-virtual {v3, v10}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-nez v0, :cond_eba

    return-wide v22

    :cond_eba
    if-eq v4, v6, :cond_ebd

    return-wide v22

    :cond_ebd
    return-wide v29

    .line 745
    :pswitch_ebe
    invoke-virtual {v3}, Ljava/lang/String;->hashCode()I

    invoke-virtual {v3, v9}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-nez v0, :cond_ed2

    invoke-virtual {v3, v10}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-nez v0, :cond_ece

    return-wide v20

    :cond_ece
    if-eq v4, v8, :cond_ed1

    return-wide v24

    :cond_ed1
    return-wide v22

    :cond_ed2
    return-wide v24

    .line 731
    :pswitch_ed3
    invoke-virtual {v3}, Ljava/lang/String;->hashCode()I

    invoke-virtual {v3, v9}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-nez v0, :cond_ee7

    invoke-virtual {v3, v10}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-nez v0, :cond_ee3

    return-wide v20

    :cond_ee3
    if-eq v4, v6, :cond_ee6

    return-wide v22

    :cond_ee6
    return-wide v29

    :cond_ee7
    return-wide v24

    .line 719
    :pswitch_ee8
    invoke-virtual {v3}, Ljava/lang/String;->hashCode()I

    invoke-virtual {v3, v10}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-nez v0, :cond_ef2

    return-wide v24

    :cond_ef2
    if-eq v4, v6, :cond_ef5

    return-wide v22

    :cond_ef5
    return-wide v29

    :pswitch_ef6
    return-wide v18

    .line 633
    :pswitch_ef7
    invoke-virtual {v3}, Ljava/lang/String;->hashCode()I

    invoke-virtual {v3, v9}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-nez v0, :cond_f0b

    invoke-virtual {v3, v10}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-nez v0, :cond_f07

    return-wide v22

    :cond_f07
    if-eq v4, v6, :cond_f0a

    return-wide v22

    :cond_f0a
    return-wide v29

    :cond_f0b
    return-wide v18

    :pswitch_f0c
    return-wide v24

    .line 619
    :pswitch_f0d
    invoke-virtual {v3}, Ljava/lang/String;->hashCode()I

    invoke-virtual {v3, v10}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-nez v0, :cond_f17

    return-wide v24

    :cond_f17
    if-eq v4, v8, :cond_f1a

    return-wide v24

    :cond_f1a
    return-wide v22

    :pswitch_f1b
    if-eq v4, v6, :cond_f1e

    return-wide v22

    :cond_f1e
    return-wide v29

    .line 560
    :pswitch_f1f
    invoke-virtual {v2}, Ljava/lang/String;->hashCode()I

    invoke-virtual {v2}, Ljava/lang/String;->hashCode()I

    move-result v0

    sparse-switch v0, :sswitch_data_1d52

    goto/16 :goto_fb7

    :sswitch_f2b
    const-string v0, "CPH1801"

    invoke-virtual {v2, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-nez v0, :cond_f35

    goto/16 :goto_fb7

    :cond_f35
    const/16 v0, 0xb

    goto :goto_f69

    :sswitch_f38
    const-string v0, "Redmi 5 Plus"

    invoke-virtual {v2, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-nez v0, :cond_f42

    goto/16 :goto_fb7

    :cond_f42
    const/16 v0, 0xa

    goto :goto_f69

    :sswitch_f45
    const-string v0, "ONEPLUS A5000"

    invoke-virtual {v2, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-nez v0, :cond_f4f

    goto/16 :goto_fb7

    :cond_f4f
    const/16 v0, 0x9

    goto :goto_f69

    :sswitch_f52
    const-string v0, "SM-J510FN"

    invoke-virtual {v2, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-nez v0, :cond_f5c

    goto/16 :goto_fb7

    :cond_f5c
    const/16 v0, 0x8

    goto :goto_f69

    :sswitch_f5f
    const-string v0, "Pixel"

    invoke-virtual {v2, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-nez v0, :cond_f68

    goto :goto_fb7

    :cond_f68
    const/4 v0, 0x7

    :goto_f69
    move v13, v0

    goto :goto_fb7

    :sswitch_f6b
    const-string v0, "G8142"

    invoke-virtual {v2, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-nez v0, :cond_f74

    goto :goto_fb7

    :cond_f74
    const/4 v13, 0x6

    goto :goto_fb7

    :sswitch_f76
    const-string v0, "PH-1"

    invoke-virtual {v2, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-nez v0, :cond_f7f

    goto :goto_fb7

    :cond_f7f
    const/4 v13, 0x5

    goto :goto_fb7

    :sswitch_f81
    const-string v0, "Pixel XL"

    invoke-virtual {v2, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-nez v0, :cond_f8a

    goto :goto_fb7

    :cond_f8a
    const/4 v13, 0x4

    goto :goto_fb7

    :sswitch_f8c
    const-string v0, "LM-X210(G)"

    invoke-virtual {v2, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-nez v0, :cond_f95

    goto :goto_fb7

    :cond_f95
    const/4 v13, 0x3

    goto :goto_fb7

    :sswitch_f97
    const-string v0, "Redmi 5A"

    invoke-virtual {v2, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-nez v0, :cond_fa0

    goto :goto_fb7

    :cond_fa0
    const/4 v13, 0x2

    goto :goto_fb7

    :sswitch_fa2
    const-string v0, "Redmi 4X"

    invoke-virtual {v2, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-nez v0, :cond_fab

    goto :goto_fb7

    :cond_fab
    move v13, v11

    goto :goto_fb7

    :sswitch_fad
    const-string v0, "Redmi 4A"

    invoke-virtual {v2, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-nez v0, :cond_fb6

    goto :goto_fb7

    :cond_fb6
    move v13, v12

    :goto_fb7
    packed-switch v13, :pswitch_data_1d84

    return-wide v14

    :pswitch_fbb
    return-wide v20

    :pswitch_fbc
    if-eq v4, v6, :cond_fc4

    const-wide v0, 0x3fdecccccccccccdL    # 0.48125

    return-wide v0

    :cond_fc4
    return-wide v16

    .line 569
    :pswitch_fc5
    invoke-virtual {v3}, Ljava/lang/String;->hashCode()I

    invoke-virtual {v3, v7}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-nez v0, :cond_fde

    invoke-virtual {v3, v10}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-nez v0, :cond_fd5

    return-wide v14

    :cond_fd5
    if-eq v4, v8, :cond_fd8

    return-wide v14

    :cond_fd8
    const-wide v0, 0x3fdecccccccccccdL    # 0.48125

    return-wide v0

    :cond_fde
    :pswitch_fde
    return-wide v16

    .line 528
    :pswitch_fdf
    invoke-virtual {v2}, Ljava/lang/String;->hashCode()I

    invoke-virtual {v2}, Ljava/lang/String;->hashCode()I

    move-result v0

    sparse-switch v0, :sswitch_data_1da0

    :goto_fe9
    move/from16 v28, v13

    goto :goto_101b

    :sswitch_fec
    const-string v0, "Nexus 6P"

    invoke-virtual {v2, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-nez v0, :cond_ff5

    goto :goto_fe9

    :cond_ff5
    const/16 v28, 0x3

    goto :goto_101b

    :sswitch_ff8
    const-string v0, "Moto G (5)"

    invoke-virtual {v2, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-nez v0, :cond_1001

    goto :goto_fe9

    :cond_1001
    const/16 v28, 0x2

    goto :goto_101b

    :sswitch_1004
    const-string v0, "SM-G935V"

    invoke-virtual {v2, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-nez v0, :cond_100d

    goto :goto_fe9

    :cond_100d
    move/from16 v28, v11

    goto :goto_101b

    :sswitch_1010
    const-string v0, "XT1650"

    invoke-virtual {v2, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-nez v0, :cond_1019

    goto :goto_fe9

    :cond_1019
    move/from16 v28, v12

    :goto_101b
    packed-switch v28, :pswitch_data_1db2

    const-wide v0, 0x3fdecccccccccccdL    # 0.48125

    return-wide v0

    .line 532
    :pswitch_1024
    invoke-virtual {v3}, Ljava/lang/String;->hashCode()I

    invoke-virtual {v3}, Ljava/lang/String;->hashCode()I

    move-result v0

    sparse-switch v0, :sswitch_data_1dbe

    :goto_102e
    move v10, v13

    goto :goto_104a

    :sswitch_1030
    invoke-virtual {v3, v5}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-nez v0, :cond_1037

    goto :goto_102e

    :cond_1037
    const/4 v10, 0x2

    goto :goto_104a

    :sswitch_1039
    invoke-virtual {v3, v10}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-nez v0, :cond_1040

    goto :goto_102e

    :cond_1040
    move v10, v11

    goto :goto_104a

    :sswitch_1042
    invoke-virtual {v3, v9}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-nez v0, :cond_1049

    goto :goto_102e

    :cond_1049
    move v10, v12

    :goto_104a
    packed-switch v10, :pswitch_data_1dcc

    return-wide v16

    :pswitch_104e
    const-wide v0, 0x3fcabd9018e75793L    # 0.20891

    return-wide v0

    :pswitch_1054
    if-eq v4, v8, :cond_1057

    return-wide v16

    :cond_1057
    return-wide v20

    :pswitch_1058
    const-wide v0, 0x3fd547ae147ae148L    # 0.3325

    return-wide v0

    :pswitch_105e
    return-wide v16

    :pswitch_105f
    const-wide v0, 0x3fd547ae147ae148L    # 0.3325

    return-wide v0

    :pswitch_1065
    if-eq v4, v6, :cond_106d

    const-wide v0, 0x3fdecccccccccccdL    # 0.48125

    return-wide v0

    :cond_106d
    return-wide v16

    .line 446
    :pswitch_106e
    invoke-virtual {v2}, Ljava/lang/String;->hashCode()I

    invoke-virtual {v2}, Ljava/lang/String;->hashCode()I

    move-result v0

    sparse-switch v0, :sswitch_data_1dd6

    goto/16 :goto_10d2

    :sswitch_107a
    const-string v0, "Nexus 6P"

    invoke-virtual {v2, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-nez v0, :cond_1083

    goto :goto_10d2

    :cond_1083
    const/4 v0, 0x7

    move v13, v0

    goto :goto_10d2

    :sswitch_1086
    const-string v0, "vivo 1610"

    invoke-virtual {v2, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-nez v0, :cond_108f

    goto :goto_10d2

    :cond_108f
    const/4 v13, 0x6

    goto :goto_10d2

    :sswitch_1091
    const-string v0, "Moto G Play"

    invoke-virtual {v2, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-nez v0, :cond_109a

    goto :goto_10d2

    :cond_109a
    const/4 v13, 0x5

    goto :goto_10d2

    :sswitch_109c
    const-string v0, "Moto G (4)"

    invoke-virtual {v2, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-nez v0, :cond_10a5

    goto :goto_10d2

    :cond_10a5
    const/4 v13, 0x4

    goto :goto_10d2

    :sswitch_10a7
    const-string v0, "SM-G900F"

    invoke-virtual {v2, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-nez v0, :cond_10b0

    goto :goto_10d2

    :cond_10b0
    const/4 v13, 0x3

    goto :goto_10d2

    :sswitch_10b2
    const-string v0, "LG-AS110"

    invoke-virtual {v2, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-nez v0, :cond_10bb

    goto :goto_10d2

    :cond_10bb
    const/4 v13, 0x2

    goto :goto_10d2

    :sswitch_10bd
    const-string v0, "Nexus 5"

    invoke-virtual {v2, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-nez v0, :cond_10c6

    goto :goto_10d2

    :cond_10c6
    move v13, v11

    goto :goto_10d2

    :sswitch_10c8
    const-string v0, "MotoG3"

    invoke-virtual {v2, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-nez v0, :cond_10d1

    goto :goto_10d2

    :cond_10d1
    move v13, v12

    :goto_10d2
    packed-switch v13, :pswitch_data_1df8

    const-wide v0, 0x3fe399999999999aL    # 0.6125

    return-wide v0

    .line 497
    :pswitch_10db
    invoke-virtual {v3}, Ljava/lang/String;->hashCode()I

    invoke-virtual {v3, v9}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-nez v0, :cond_10f4

    invoke-virtual {v3, v10}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-nez v0, :cond_10f0

    const-wide v0, 0x3fe399999999999aL    # 0.6125

    return-wide v0

    :cond_10f0
    if-eq v4, v8, :cond_10f3

    return-wide v16

    :cond_10f3
    return-wide v20

    :cond_10f4
    const-wide v0, 0x3fd547ae147ae148L    # 0.3325

    return-wide v0

    .line 513
    :pswitch_10fa
    invoke-virtual {v3}, Ljava/lang/String;->hashCode()I

    invoke-virtual {v3, v10}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-nez v0, :cond_1109

    const-wide v0, 0x3fe1800a7c5ac472L    # 0.54688

    return-wide v0

    :cond_1109
    if-eq v4, v6, :cond_110e

    const-wide/high16 v0, 0x3fdc000000000000L    # 0.4375

    return-wide v0

    :cond_110e
    const-wide v0, 0x3fd428f5c28f5c29L    # 0.315

    return-wide v0

    .line 469
    :pswitch_1114
    invoke-virtual {v3}, Ljava/lang/String;->hashCode()I

    invoke-virtual {v3, v10}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-nez v0, :cond_1123

    const-wide v0, 0x3fd7cce1c58255b0L    # 0.37188

    return-wide v0

    :cond_1123
    if-eq v4, v6, :cond_1126

    return-wide v20

    :cond_1126
    const-wide v0, 0x3fd547ae147ae148L    # 0.3325

    return-wide v0

    .line 457
    :pswitch_112c
    invoke-virtual {v3}, Ljava/lang/String;->hashCode()I

    invoke-virtual {v3, v10}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-nez v0, :cond_1138

    const-wide/high16 v0, 0x3fdc000000000000L    # 0.4375

    return-wide v0

    :cond_1138
    if-eq v4, v6, :cond_113b

    return-wide v20

    :cond_113b
    const-wide v0, 0x3fd547ae147ae148L    # 0.3325

    return-wide v0

    :pswitch_1141
    return-wide v20

    .line 448
    :pswitch_1142
    invoke-virtual {v3}, Ljava/lang/String;->hashCode()I

    invoke-virtual {v3, v7}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-nez v0, :cond_1158

    invoke-virtual {v3, v10}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-nez v0, :cond_1157

    const-wide v0, 0x3fdecccccccccccdL    # 0.48125

    return-wide v0

    :cond_1157
    return-wide v20

    :cond_1158
    return-wide v16

    .line 483
    :pswitch_1159
    invoke-virtual {v3}, Ljava/lang/String;->hashCode()I

    invoke-virtual {v3, v9}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-nez v0, :cond_1172

    invoke-virtual {v3, v10}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-nez v0, :cond_116e

    const-wide v0, 0x3fdecccccccccccdL    # 0.48125

    return-wide v0

    :cond_116e
    if-eq v4, v6, :cond_1171

    return-wide v20

    :cond_1171
    return-wide v24

    :cond_1172
    const-wide v0, 0x3fd547ae147ae148L    # 0.3325

    return-wide v0

    :pswitch_1178
    const-wide v0, 0x3fd7cce1c58255b0L    # 0.37188

    return-wide v0

    :pswitch_117e
    const/16 v0, 0x18

    if-eq v1, v0, :cond_11fb

    const/16 v0, 0x1b

    if-eq v1, v0, :cond_11a2

    const/16 v0, 0x1c

    if-eq v1, v0, :cond_1190

    const-wide v0, 0x3fe2333333333333L    # 0.56875

    return-wide v0

    .line 434
    :cond_1190
    invoke-virtual {v2}, Ljava/lang/String;->hashCode()I

    const-string v0, "HMA-L29"

    invoke-virtual {v2, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-nez v0, :cond_119c

    return-wide v29

    :cond_119c
    const-wide v0, 0x3fc6666666666666L    # 0.175

    return-wide v0

    .line 412
    :cond_11a2
    invoke-virtual {v2}, Ljava/lang/String;->hashCode()I

    invoke-virtual {v2}, Ljava/lang/String;->hashCode()I

    move-result v0

    sparse-switch v0, :sswitch_data_1e0c

    goto :goto_11cd

    :sswitch_11ad
    const-string v0, "EML-AL00"

    invoke-virtual {v2, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-nez v0, :cond_11b6

    goto :goto_11cd

    :cond_11b6
    const/4 v13, 0x2

    goto :goto_11cd

    :sswitch_11b8
    const-string v0, "COR-L29"

    invoke-virtual {v2, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-nez v0, :cond_11c1

    goto :goto_11cd

    :cond_11c1
    move v13, v11

    goto :goto_11cd

    :sswitch_11c3
    const-string v0, "CLT-L29"

    invoke-virtual {v2, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-nez v0, :cond_11cc

    goto :goto_11cd

    :cond_11cc
    move v13, v12

    :goto_11cd
    packed-switch v13, :pswitch_data_1e1a

    return-wide v22

    .line 417
    :pswitch_11d1
    invoke-virtual {v3}, Ljava/lang/String;->hashCode()I

    invoke-virtual {v3, v7}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-nez v0, :cond_11ef

    invoke-virtual {v3, v10}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-nez v0, :cond_11e1

    return-wide v22

    :cond_11e1
    if-eq v4, v6, :cond_11e9

    const-wide v0, 0x3fc1eb851eb851ecL    # 0.14

    return-wide v0

    :cond_11e9
    const-wide v0, 0x3fc0cccccccccccdL    # 0.13125

    return-wide v0

    :cond_11ef
    const-wide v0, 0x3fc8a3d70a3d70a4L    # 0.1925

    return-wide v0

    :pswitch_11f5
    const-wide v0, 0x3fc8a3d70a3d70a4L    # 0.1925

    return-wide v0

    .line 403
    :cond_11fb
    invoke-virtual {v3}, Ljava/lang/String;->hashCode()I

    invoke-virtual {v3, v9}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-nez v0, :cond_1211

    invoke-virtual {v3, v10}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-nez v0, :cond_1210

    const-wide v0, 0x3fe2333333333333L    # 0.56875

    return-wide v0

    :cond_1210
    return-wide v22

    :cond_1211
    return-wide v14

    :pswitch_1212
    packed-switch v1, :pswitch_data_1e24

    return-wide v26

    :pswitch_1216
    return-wide v22

    .line 1416
    :pswitch_1217
    invoke-virtual {v2}, Ljava/lang/String;->hashCode()I

    const-string v0, "Pixel 6 Pro"

    invoke-virtual {v2, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-nez v0, :cond_123d

    const-string v0, "Pixel 6"

    invoke-virtual {v2, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-nez v0, :cond_122b

    return-wide v26

    .line 1418
    :cond_122b
    invoke-virtual {v3}, Ljava/lang/String;->hashCode()I

    invoke-virtual {v3, v9}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-nez v0, :cond_123c

    invoke-virtual {v3, v7}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-nez v0, :cond_123b

    return-wide v26

    :cond_123b
    return-wide v22

    :cond_123c
    return-wide v24

    .line 1429
    :cond_123d
    invoke-virtual {v3}, Ljava/lang/String;->hashCode()I

    invoke-virtual {v3, v7}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-nez v0, :cond_1247

    return-wide v26

    :cond_1247
    return-wide v22

    .line 1407
    :pswitch_1248
    invoke-virtual {v3}, Ljava/lang/String;->hashCode()I

    invoke-virtual {v3, v7}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-nez v0, :cond_1252

    return-wide v26

    :cond_1252
    return-wide v22

    :pswitch_1253
    packed-switch v1, :pswitch_data_1e2e

    return-wide v20

    .line 1395
    :pswitch_1257
    invoke-virtual {v2}, Ljava/lang/String;->hashCode()I

    const-string v0, "Nokia 7.2"

    invoke-virtual {v2, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-nez v0, :cond_1263

    return-wide v20

    :cond_1263
    const-wide v0, 0x3fc428f5c28f5c29L    # 0.1575

    return-wide v0

    :pswitch_1269
    const-wide v0, 0x3fc428f5c28f5c29L    # 0.1575

    return-wide v0

    .line 1385
    :pswitch_126f
    invoke-virtual {v2}, Ljava/lang/String;->hashCode()I

    const-string v0, "F8331"

    invoke-virtual {v2, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-nez v0, :cond_1288

    const-string v0, "MI 5s"

    invoke-virtual {v2, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-nez v0, :cond_1288

    const-wide v0, 0x3fc428f5c28f5c29L    # 0.1575

    return-wide v0

    :cond_1288
    const-wide v0, 0x3fbae147ae147ae1L    # 0.105

    return-wide v0

    :pswitch_128e
    packed-switch v1, :pswitch_data_1e38

    :pswitch_1291
    return-wide v26

    .line 374
    :pswitch_1292
    invoke-virtual {v2}, Ljava/lang/String;->hashCode()I

    invoke-virtual {v2}, Ljava/lang/String;->hashCode()I

    move-result v0

    sparse-switch v0, :sswitch_data_1e4e

    :goto_129c
    move v6, v13

    goto/16 :goto_1303

    :sswitch_129f
    const-string v0, "M1908C3JGG"

    invoke-virtual {v2, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-nez v0, :cond_12a8

    goto :goto_129c

    :cond_12a8
    const/16 v6, 0x8

    goto/16 :goto_1303

    :sswitch_12ac
    const-string v0, "vivo 1904"

    invoke-virtual {v2, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-nez v0, :cond_12b5

    goto :goto_129c

    :cond_12b5
    const/4 v6, 0x7

    goto :goto_1303

    :sswitch_12b7
    const-string v0, "W-K610-TVM"

    invoke-virtual {v2, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-nez v0, :cond_12c0

    goto :goto_129c

    :cond_12c0
    const/4 v6, 0x6

    goto :goto_1303

    :sswitch_12c2
    const-string v0, "SM-A325F"

    invoke-virtual {v2, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-nez v0, :cond_12cb

    goto :goto_129c

    :cond_12cb
    const/4 v6, 0x5

    goto :goto_1303

    :sswitch_12cd
    const-string v0, "SM-A125F"

    invoke-virtual {v2, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-nez v0, :cond_12d6

    goto :goto_129c

    :cond_12d6
    const/4 v6, 0x4

    goto :goto_1303

    :sswitch_12d8
    const-string v0, "SM-A107M"

    invoke-virtual {v2, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-nez v0, :cond_12e1

    goto :goto_129c

    :cond_12e1
    const/4 v6, 0x3

    goto :goto_1303

    :sswitch_12e3
    const-string v0, "SM-A107F"

    invoke-virtual {v2, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-nez v0, :cond_12ec

    goto :goto_129c

    :cond_12ec
    const/4 v6, 0x2

    goto :goto_1303

    :sswitch_12ee
    const-string v0, "SM-A037U"

    invoke-virtual {v2, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-nez v0, :cond_12f7

    goto :goto_129c

    :cond_12f7
    move v6, v11

    goto :goto_1303

    :sswitch_12f9
    const-string v0, "wembley_2GB_full"

    invoke-virtual {v2, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-nez v0, :cond_1302

    goto :goto_129c

    :cond_1302
    move v6, v12

    :goto_1303
    packed-switch v6, :pswitch_data_1e74

    return-wide v26

    :pswitch_1307
    const-wide v0, 0x3fd0cccccccccccdL    # 0.2625

    return-wide v0

    :pswitch_130d
    return-wide v24

    .line 386
    :pswitch_130e
    invoke-virtual {v3}, Ljava/lang/String;->hashCode()I

    invoke-virtual {v3, v9}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-nez v0, :cond_131f

    invoke-virtual {v3, v7}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-nez v0, :cond_131e

    return-wide v26

    :cond_131e
    return-wide v14

    :cond_131f
    return-wide v20

    .line 351
    :pswitch_1320
    invoke-virtual {v2}, Ljava/lang/String;->hashCode()I

    invoke-virtual {v2}, Ljava/lang/String;->hashCode()I

    move-result v0

    sparse-switch v0, :sswitch_data_1e8a

    :goto_132a
    move v6, v13

    goto/16 :goto_1391

    :sswitch_132d
    const-string v0, "CPH2179"

    invoke-virtual {v2, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-nez v0, :cond_1336

    goto :goto_132a

    :cond_1336
    const/16 v6, 0x8

    goto/16 :goto_1391

    :sswitch_133a
    const-string v0, "LM-Q730"

    invoke-virtual {v2, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-nez v0, :cond_1343

    goto :goto_132a

    :cond_1343
    const/4 v6, 0x7

    goto :goto_1391

    :sswitch_1345
    const-string v0, "LM-K500"

    invoke-virtual {v2, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-nez v0, :cond_134e

    goto :goto_132a

    :cond_134e
    const/4 v6, 0x6

    goto :goto_1391

    :sswitch_1350
    const-string v0, "Infinix X688B"

    invoke-virtual {v2, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-nez v0, :cond_1359

    goto :goto_132a

    :cond_1359
    const/4 v6, 0x5

    goto :goto_1391

    :sswitch_135b
    const-string v0, "k61v1_basic_ref"

    invoke-virtual {v2, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-nez v0, :cond_1364

    goto :goto_132a

    :cond_1364
    const/4 v6, 0x4

    goto :goto_1391

    :sswitch_1366
    const-string v0, "M2006C3LG"

    invoke-virtual {v2, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-nez v0, :cond_136f

    goto :goto_132a

    :cond_136f
    const/4 v6, 0x3

    goto :goto_1391

    :sswitch_1371
    const-string v0, "SM-A215U1"

    invoke-virtual {v2, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-nez v0, :cond_137a

    goto :goto_132a

    :cond_137a
    const/4 v6, 0x2

    goto :goto_1391

    :sswitch_137c
    const-string v0, "TECNO KE5"

    invoke-virtual {v2, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-nez v0, :cond_1385

    goto :goto_132a

    :cond_1385
    move v6, v11

    goto :goto_1391

    :sswitch_1387
    const-string v0, "SM-A013M"

    invoke-virtual {v2, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-nez v0, :cond_1390

    goto :goto_132a

    :cond_1390
    move v6, v12

    :goto_1391
    packed-switch v6, :pswitch_data_1eb0

    return-wide v26

    .line 362
    :pswitch_1395
    invoke-virtual {v3}, Ljava/lang/String;->hashCode()I

    invoke-virtual {v3, v9}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-nez v0, :cond_13a6

    invoke-virtual {v3, v7}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-nez v0, :cond_13a5

    return-wide v26

    :cond_13a5
    return-wide v14

    :cond_13a6
    return-wide v20

    :pswitch_13a7
    return-wide v24

    :pswitch_13a8
    const-wide v0, 0x3fd0cccccccccccdL    # 0.2625

    return-wide v0

    .line 316
    :pswitch_13ae
    invoke-virtual {v2}, Ljava/lang/String;->hashCode()I

    invoke-virtual {v2}, Ljava/lang/String;->hashCode()I

    move-result v0

    sparse-switch v0, :sswitch_data_1ec6

    goto :goto_13e4

    :sswitch_13b9
    const-string v0, "Infinix X650"

    invoke-virtual {v2, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-nez v0, :cond_13c2

    goto :goto_13e4

    :cond_13c2
    const/4 v13, 0x3

    goto :goto_13e4

    :sswitch_13c4
    const-string v0, "CPH1920"

    invoke-virtual {v2, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-nez v0, :cond_13cd

    goto :goto_13e4

    :cond_13cd
    const/4 v13, 0x2

    goto :goto_13e4

    :sswitch_13cf
    const-string v0, "Nokia 1"

    invoke-virtual {v2, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-nez v0, :cond_13d8

    goto :goto_13e4

    :cond_13d8
    move v13, v11

    goto :goto_13e4

    :sswitch_13da
    const-string v0, "Redmi 6A"

    invoke-virtual {v2, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-nez v0, :cond_13e3

    goto :goto_13e4

    :cond_13e3
    move v13, v12

    :goto_13e4
    packed-switch v13, :pswitch_data_1ed8

    const-wide/high16 v0, 0x3fdc000000000000L    # 0.4375

    return-wide v0

    .line 320
    :pswitch_13ea
    invoke-virtual {v3}, Ljava/lang/String;->hashCode()I

    invoke-virtual {v3, v9}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-nez v0, :cond_13f6

    const-wide/high16 v0, 0x3fdc000000000000L    # 0.4375

    return-wide v0

    :cond_13f6
    return-wide v24

    :pswitch_13f7
    const-wide v0, 0x3fd0cccccccccccdL    # 0.2625

    return-wide v0

    .line 327
    :pswitch_13fd
    invoke-virtual {v3}, Ljava/lang/String;->hashCode()I

    invoke-virtual {v3, v7}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-nez v0, :cond_140c

    const-wide v0, 0x3fd30a3d70a3d70aL    # 0.2975

    return-wide v0

    :cond_140c
    return-wide v29

    .line 334
    :pswitch_140d
    invoke-virtual {v3}, Ljava/lang/String;->hashCode()I

    invoke-virtual {v3, v10}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-nez v0, :cond_141c

    const-wide v0, 0x3fd428f5c28f5c29L    # 0.315

    return-wide v0

    :cond_141c
    if-eq v4, v6, :cond_1424

    const-wide v0, 0x3fc6666666666666L    # 0.175

    return-wide v0

    :cond_1424
    const-wide v0, 0x3fc30a3d70a3d70aL    # 0.14875

    return-wide v0

    .line 309
    :pswitch_142a
    invoke-virtual {v2}, Ljava/lang/String;->hashCode()I

    const-string v0, "Moto C"

    invoke-virtual {v2, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-nez v0, :cond_1436

    return-wide v24

    :cond_1436
    const-wide v0, 0x3fd0cccccccccccdL    # 0.2625

    return-wide v0

    .line 289
    :pswitch_143c
    invoke-virtual {v2}, Ljava/lang/String;->hashCode()I

    invoke-virtual {v2}, Ljava/lang/String;->hashCode()I

    move-result v0

    sparse-switch v0, :sswitch_data_1ee4

    :goto_1446
    move v9, v13

    goto :goto_1473

    :sswitch_1448
    const-string v0, "LG-K430"

    invoke-virtual {v2, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-nez v0, :cond_1451

    goto :goto_1446

    :cond_1451
    const/4 v9, 0x3

    goto :goto_1473

    :sswitch_1453
    const-string v0, "SM-G532G"

    invoke-virtual {v2, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-nez v0, :cond_145c

    goto :goto_1446

    :cond_145c
    const/4 v9, 0x2

    goto :goto_1473

    :sswitch_145e
    const-string v0, "SM-G532F"

    invoke-virtual {v2, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-nez v0, :cond_1467

    goto :goto_1446

    :cond_1467
    move v9, v11

    goto :goto_1473

    :sswitch_1469
    const-string v0, "Redmi Note 4"

    invoke-virtual {v2, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-nez v0, :cond_1472

    goto :goto_1446

    :cond_1472
    move v9, v12

    :goto_1473
    packed-switch v9, :pswitch_data_1ef6

    return-wide v14

    :pswitch_1477
    return-wide v24

    .line 297
    :pswitch_1478
    invoke-virtual {v3}, Ljava/lang/String;->hashCode()I

    invoke-virtual {v3, v7}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-nez v0, :cond_1482

    return-wide v14

    :cond_1482
    :pswitch_1482
    return-wide v16

    :pswitch_1483
    return-wide v20

    :pswitch_1484
    return-wide v22

    :pswitch_1485
    packed-switch v1, :pswitch_data_1f02

    :pswitch_1488
    const-wide v0, 0x3ff6666666666666L    # 1.4

    return-wide v0

    :pswitch_148e
    return-wide v22

    .line 231
    :pswitch_148f
    invoke-virtual {v2}, Ljava/lang/String;->hashCode()I

    invoke-virtual {v2}, Ljava/lang/String;->hashCode()I

    move-result v0

    sparse-switch v0, :sswitch_data_1f16

    :goto_1499
    move v7, v13

    goto :goto_14dc

    :sswitch_149b
    const-string v0, "SM-A515U1"

    invoke-virtual {v2, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-nez v0, :cond_14a4

    goto :goto_1499

    :cond_14a4
    const/4 v7, 0x5

    goto :goto_14dc

    :sswitch_14a6
    const-string v0, "SM-M315F"

    invoke-virtual {v2, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-nez v0, :cond_14af

    goto :goto_1499

    :cond_14af
    const/4 v7, 0x4

    goto :goto_14dc

    :sswitch_14b1
    const-string v0, "SM-A515F"

    invoke-virtual {v2, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-nez v0, :cond_14ba

    goto :goto_1499

    :cond_14ba
    const/4 v7, 0x3

    goto :goto_14dc

    :sswitch_14bc
    const-string v0, "SM-A505F"

    invoke-virtual {v2, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-nez v0, :cond_14c5

    goto :goto_1499

    :cond_14c5
    const/4 v7, 0x2

    goto :goto_14dc

    :sswitch_14c7
    const-string v0, "SM-A217F"

    invoke-virtual {v2, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-nez v0, :cond_14d0

    goto :goto_1499

    :cond_14d0
    move v7, v11

    goto :goto_14dc

    :sswitch_14d2
    const-string v0, "SM-A127F"

    invoke-virtual {v2, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-nez v0, :cond_14db

    goto :goto_1499

    :cond_14db
    move v7, v12

    :goto_14dc
    packed-switch v7, :pswitch_data_1f30

    const-wide v0, 0x3fd7cce1c58255b0L    # 0.37188

    return-wide v0

    :pswitch_14e5
    const-wide v0, 0x3fc8a3d70a3d70a4L    # 0.1925

    return-wide v0

    :pswitch_14eb
    return-wide v20

    .line 201
    :pswitch_14ec
    invoke-virtual {v2}, Ljava/lang/String;->hashCode()I

    invoke-virtual {v2}, Ljava/lang/String;->hashCode()I

    move-result v0

    sparse-switch v0, :sswitch_data_1f40

    :goto_14f6
    move v0, v13

    goto :goto_1518

    :sswitch_14f8
    const-string v0, "SM-A105FN"

    invoke-virtual {v2, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-nez v0, :cond_1501

    goto :goto_14f6

    :cond_1501
    const/4 v0, 0x2

    goto :goto_1518

    :sswitch_1503
    const-string v0, "SM-N970F"

    invoke-virtual {v2, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-nez v0, :cond_150c

    goto :goto_14f6

    :cond_150c
    move v0, v11

    goto :goto_1518

    :sswitch_150e
    const-string v0, "SM-G977N"

    invoke-virtual {v2, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-nez v0, :cond_1517

    goto :goto_14f6

    :cond_1517
    move v0, v12

    :goto_1518
    packed-switch v0, :pswitch_data_1f4e

    const-wide v0, 0x3ff6666666666666L    # 1.4

    return-wide v0

    .line 203
    :pswitch_1521
    invoke-virtual {v3}, Ljava/lang/String;->hashCode()I

    invoke-virtual {v3}, Ljava/lang/String;->hashCode()I

    move-result v0

    sparse-switch v0, :sswitch_data_1f58

    :goto_152b
    move v10, v13

    goto :goto_1547

    :sswitch_152d
    invoke-virtual {v3, v10}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-nez v0, :cond_1534

    goto :goto_152b

    :cond_1534
    const/4 v10, 0x2

    goto :goto_1547

    :sswitch_1536
    invoke-virtual {v3, v7}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-nez v0, :cond_153d

    goto :goto_152b

    :cond_153d
    move v10, v11

    goto :goto_1547

    :sswitch_153f
    invoke-virtual {v3, v9}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-nez v0, :cond_1546

    goto :goto_152b

    :cond_1546
    move v10, v12

    :goto_1547
    packed-switch v10, :pswitch_data_1f66

    const-wide v0, 0x3ff6666666666666L    # 1.4

    return-wide v0

    :pswitch_1550
    if-eq v4, v8, :cond_1558

    const-wide v0, 0x3ff6666666666666L    # 1.4

    return-wide v0

    :cond_1558
    const-wide v0, 0x3ff0cccccccccccdL    # 1.05

    return-wide v0

    :pswitch_155e
    return-wide v26

    :pswitch_155f
    const-wide/high16 v0, 0x3fdc000000000000L    # 0.4375

    return-wide v0

    :pswitch_1562
    return-wide v22

    .line 219
    :pswitch_1563
    invoke-virtual {v3}, Ljava/lang/String;->hashCode()I

    invoke-virtual {v3, v7}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-nez v0, :cond_156d

    return-wide v26

    :cond_156d
    const-wide/high16 v0, 0x3fdc000000000000L    # 0.4375

    return-wide v0

    .line 134
    :pswitch_1570
    invoke-virtual {v2}, Ljava/lang/String;->hashCode()I

    invoke-virtual {v2}, Ljava/lang/String;->hashCode()I

    move-result v0

    sparse-switch v0, :sswitch_data_1f70

    :goto_157a
    move/from16 v28, v13

    goto/16 :goto_15de

    :sswitch_157e
    const-string v0, "SM-A105FN"

    invoke-virtual {v2, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-nez v0, :cond_1587

    goto :goto_157a

    :cond_1587
    const/4 v0, 0x7

    move/from16 v28, v0

    goto :goto_15de

    :sswitch_158b
    const-string v0, "SM-N960N"

    invoke-virtual {v2, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-nez v0, :cond_1594

    goto :goto_157a

    :cond_1594
    const/16 v28, 0x6

    goto :goto_15de

    :sswitch_1597
    const-string v0, "SM-N960F"

    invoke-virtual {v2, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-nez v0, :cond_15a0

    goto :goto_157a

    :cond_15a0
    const/16 v28, 0x5

    goto :goto_15de

    :sswitch_15a3
    const-string v0, "SM-J701F"

    invoke-virtual {v2, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-nez v0, :cond_15ac

    goto :goto_157a

    :cond_15ac
    const/16 v28, 0x4

    goto :goto_15de

    :sswitch_15af
    const-string v0, "SM-G965N"

    invoke-virtual {v2, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-nez v0, :cond_15b8

    goto :goto_157a

    :cond_15b8
    const/16 v28, 0x3

    goto :goto_15de

    :sswitch_15bb
    const-string v0, "SM-G965F"

    invoke-virtual {v2, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-nez v0, :cond_15c4

    goto :goto_157a

    :cond_15c4
    const/16 v28, 0x2

    goto :goto_15de

    :sswitch_15c7
    const-string v0, "SM-G955F"

    invoke-virtual {v2, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-nez v0, :cond_15d0

    goto :goto_157a

    :cond_15d0
    move/from16 v28, v11

    goto :goto_15de

    :sswitch_15d3
    const-string v0, "SM-G950F"

    invoke-virtual {v2, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-nez v0, :cond_15dc

    goto :goto_157a

    :cond_15dc
    move/from16 v28, v12

    :goto_15de
    packed-switch v28, :pswitch_data_1f92

    return-wide v26

    .line 136
    :pswitch_15e2
    invoke-virtual {v3}, Ljava/lang/String;->hashCode()I

    invoke-virtual {v3, v9}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-nez v0, :cond_15f3

    invoke-virtual {v3, v10}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-nez v0, :cond_15f2

    return-wide v26

    :cond_15f2
    return-wide v20

    :cond_15f3
    const-wide v0, 0x3fda99ae924f227dL    # 0.41563

    return-wide v0

    .line 184
    :pswitch_15f9
    invoke-virtual {v3}, Ljava/lang/String;->hashCode()I

    invoke-virtual {v3, v9}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-nez v0, :cond_1617

    invoke-virtual {v3, v10}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-nez v0, :cond_1609

    return-wide v16

    :cond_1609
    if-eq v4, v6, :cond_1611

    const-wide v0, 0x3fc8a3d70a3d70a4L    # 0.1925

    return-wide v0

    :cond_1611
    const-wide v0, 0x3fc6666666666666L    # 0.175

    return-wide v0

    :cond_1617
    return-wide v29

    :pswitch_1618
    const-wide v0, 0x3fd547ae147ae148L    # 0.3325

    return-wide v0

    .line 170
    :pswitch_161e
    invoke-virtual {v3}, Ljava/lang/String;->hashCode()I

    invoke-virtual {v3}, Ljava/lang/String;->hashCode()I

    move-result v0

    sparse-switch v0, :sswitch_data_1fa6

    :goto_1628
    move v10, v13

    goto :goto_1644

    :sswitch_162a
    invoke-virtual {v3, v5}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-nez v0, :cond_1631

    goto :goto_1628

    :cond_1631
    const/4 v10, 0x2

    goto :goto_1644

    :sswitch_1633
    invoke-virtual {v3, v10}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-nez v0, :cond_163a

    goto :goto_1628

    :cond_163a
    move v10, v11

    goto :goto_1644

    :sswitch_163c
    invoke-virtual {v3, v9}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-nez v0, :cond_1643

    goto :goto_1628

    :cond_1643
    move v10, v12

    :goto_1644
    packed-switch v10, :pswitch_data_1fb4

    return-wide v16

    :pswitch_1648
    const-wide v0, 0x3fb52b2bfdb4cc25L    # 0.08269

    return-wide v0

    :pswitch_164e
    const-wide v0, 0x3fc6666666666666L    # 0.175

    return-wide v0

    :pswitch_1654
    return-wide v29

    .line 161
    :pswitch_1655
    invoke-virtual {v3}, Ljava/lang/String;->hashCode()I

    invoke-virtual {v3, v9}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-nez v0, :cond_166b

    invoke-virtual {v3, v10}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-nez v0, :cond_1665

    return-wide v16

    :cond_1665
    const-wide v0, 0x3fbd1eb851eb851fL    # 0.11375

    return-wide v0

    :cond_166b
    return-wide v29

    :pswitch_166c
    const-wide v0, 0x3fc8a3d70a3d70a4L    # 0.1925

    return-wide v0

    .line 145
    :pswitch_1672
    invoke-virtual {v3}, Ljava/lang/String;->hashCode()I

    invoke-virtual {v3, v7}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-nez v0, :cond_168b

    invoke-virtual {v3, v10}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-nez v0, :cond_1682

    return-wide v22

    :cond_1682
    if-eq v4, v6, :cond_1685

    return-wide v29

    :cond_1685
    const-wide v0, 0x3fc6666666666666L    # 0.175

    return-wide v0

    :cond_168b
    const-wide v0, 0x3fc8a3d70a3d70a4L    # 0.1925

    return-wide v0

    .line 103
    :pswitch_1691
    invoke-virtual {v2}, Ljava/lang/String;->hashCode()I

    invoke-virtual {v2}, Ljava/lang/String;->hashCode()I

    move-result v0

    sparse-switch v0, :sswitch_data_1fbe

    goto :goto_16c7

    :sswitch_169c
    const-string v0, "SM-M205F"

    invoke-virtual {v2, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-nez v0, :cond_16a5

    goto :goto_16c7

    :cond_16a5
    const/4 v13, 0x3

    goto :goto_16c7

    :sswitch_16a7
    const-string v0, "SM-J260G"

    invoke-virtual {v2, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-nez v0, :cond_16b0

    goto :goto_16c7

    :cond_16b0
    const/4 v13, 0x2

    goto :goto_16c7

    :sswitch_16b2
    const-string v0, "SM-J260F"

    invoke-virtual {v2, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-nez v0, :cond_16bb

    goto :goto_16c7

    :cond_16bb
    move v13, v11

    goto :goto_16c7

    :sswitch_16bd
    const-string v0, "SM-G610F"

    invoke-virtual {v2, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-nez v0, :cond_16c6

    goto :goto_16c7

    :cond_16c6
    move v13, v12

    :goto_16c7
    packed-switch v13, :pswitch_data_1fd0

    const-wide v0, 0x3fe2333333333333L    # 0.56875

    return-wide v0

    .line 117
    :pswitch_16d0
    invoke-virtual {v3}, Ljava/lang/String;->hashCode()I

    invoke-virtual {v3, v9}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-nez v0, :cond_16ee

    invoke-virtual {v3, v10}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-nez v0, :cond_16e5

    const-wide v0, 0x3fe2333333333333L    # 0.56875

    return-wide v0

    :cond_16e5
    if-eq v4, v6, :cond_16ed

    const-wide v0, 0x3fd428f5c28f5c29L    # 0.315

    return-wide v0

    :cond_16ed
    return-wide v24

    :cond_16ee
    const-wide v0, 0x3fda99ae924f227dL    # 0.41563

    return-wide v0

    .line 108
    :pswitch_16f4
    invoke-virtual {v3}, Ljava/lang/String;->hashCode()I

    invoke-virtual {v3, v9}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-nez v0, :cond_1707

    invoke-virtual {v3, v10}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-nez v0, :cond_1704

    return-wide v14

    :cond_1704
    const-wide/high16 v0, 0x3fdc000000000000L    # 0.4375

    return-wide v0

    :cond_1707
    const-wide v0, 0x3fda99ae924f227dL    # 0.41563

    return-wide v0

    :pswitch_170d
    const-wide v0, 0x3fd547ae147ae148L    # 0.3325

    return-wide v0

    .line 56
    :pswitch_1713
    invoke-virtual {v2}, Ljava/lang/String;->hashCode()I

    invoke-virtual {v2}, Ljava/lang/String;->hashCode()I

    move-result v0

    sparse-switch v0, :sswitch_data_1fdc

    :goto_171d
    move/from16 v28, v13

    goto :goto_1773

    :sswitch_1720
    const-string v0, "SM-J600G"

    invoke-virtual {v2, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-nez v0, :cond_1729

    goto :goto_171d

    :cond_1729
    const/16 v28, 0x6

    goto :goto_1773

    :sswitch_172c
    const-string v0, "SM-G960F"

    invoke-virtual {v2, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-nez v0, :cond_1735

    goto :goto_171d

    :cond_1735
    const/16 v28, 0x5

    goto :goto_1773

    :sswitch_1738
    const-string v0, "SM-G955F"

    invoke-virtual {v2, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-nez v0, :cond_1741

    goto :goto_171d

    :cond_1741
    const/16 v28, 0x4

    goto :goto_1773

    :sswitch_1744
    const-string v0, "SM-G950F"

    invoke-virtual {v2, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-nez v0, :cond_174d

    goto :goto_171d

    :cond_174d
    const/16 v28, 0x3

    goto :goto_1773

    :sswitch_1750
    const-string v0, "SM-G935F"

    invoke-virtual {v2, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-nez v0, :cond_1759

    goto :goto_171d

    :cond_1759
    const/16 v28, 0x2

    goto :goto_1773

    :sswitch_175c
    const-string v0, "SM-G930F"

    invoke-virtual {v2, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-nez v0, :cond_1765

    goto :goto_171d

    :cond_1765
    move/from16 v28, v11

    goto :goto_1773

    :sswitch_1768
    const-string v0, "SM-A520F"

    invoke-virtual {v2, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-nez v0, :cond_1771

    goto :goto_171d

    :cond_1771
    move/from16 v28, v12

    :goto_1773
    packed-switch v28, :pswitch_data_1ffa

    return-wide v20

    .line 88
    :pswitch_1777
    invoke-virtual {v3}, Ljava/lang/String;->hashCode()I

    invoke-virtual {v3, v10}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-nez v0, :cond_1781

    return-wide v20

    :cond_1781
    if-eq v4, v8, :cond_1789

    const-wide v0, 0x3fc6666666666666L    # 0.175

    return-wide v0

    :cond_1789
    const-wide v0, 0x3fc428f5c28f5c29L    # 0.1575

    return-wide v0

    .line 72
    :pswitch_178f
    invoke-virtual {v3}, Ljava/lang/String;->hashCode()I

    invoke-virtual {v3}, Ljava/lang/String;->hashCode()I

    move-result v0

    sparse-switch v0, :sswitch_data_200c

    :goto_1799
    move v10, v13

    goto :goto_17b5

    :sswitch_179b
    invoke-virtual {v3, v5}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-nez v0, :cond_17a2

    goto :goto_1799

    :cond_17a2
    const/4 v10, 0x2

    goto :goto_17b5

    :sswitch_17a4
    invoke-virtual {v3, v10}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-nez v0, :cond_17ab

    goto :goto_1799

    :cond_17ab
    move v10, v11

    goto :goto_17b5

    :sswitch_17ad
    invoke-virtual {v3, v9}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-nez v0, :cond_17b4

    goto :goto_1799

    :cond_17b4
    move v10, v12

    :goto_17b5
    packed-switch v10, :pswitch_data_201a

    const-wide v0, 0x3fd30a3d70a3d70aL    # 0.2975

    return-wide v0

    :pswitch_17be
    const-wide v0, 0x3fb765fd8adab9f5L    # 0.0914

    return-wide v0

    :pswitch_17c4
    if-eq v4, v6, :cond_17cc

    const-wide v0, 0x3fc6666666666666L    # 0.175

    return-wide v0

    :cond_17cc
    const-wide v0, 0x3fc1eb851eb851ecL    # 0.14

    return-wide v0

    :pswitch_17d2
    return-wide v22

    :pswitch_17d3
    const-wide v0, 0x3fd30a3d70a3d70aL    # 0.2975

    return-wide v0

    .line 63
    :pswitch_17d9
    invoke-virtual {v3}, Ljava/lang/String;->hashCode()I

    invoke-virtual {v3, v10}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-nez v0, :cond_17e8

    const-wide v0, 0x3fd428f5c28f5c29L    # 0.315

    return-wide v0

    :cond_17e8
    const-wide v0, 0x3fbf5c28f5c28f5cL    # 0.1225

    return-wide v0

    :pswitch_17ee
    const-wide v0, 0x3fc9c28f5c28f5c3L    # 0.20125

    return-wide v0

    :pswitch_17f4
    const-wide v0, 0x3fd547ae147ae148L    # 0.3325

    return-wide v0

    .line 47
    :pswitch_17fa
    invoke-virtual {v2}, Ljava/lang/String;->hashCode()I

    const-string v0, "SM-G920V"

    invoke-virtual {v2, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-nez v0, :cond_1819

    const-string v0, "SM-G935F"

    invoke-virtual {v2, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-nez v0, :cond_1813

    const-wide v0, 0x3fd7cce1c58255b0L    # 0.37188

    return-wide v0

    :cond_1813
    const-wide v0, 0x3fd0cccccccccccdL    # 0.2625

    return-wide v0

    :cond_1819
    return-wide v22

    .line 261
    :pswitch_181a
    invoke-virtual {v2}, Ljava/lang/String;->hashCode()I

    invoke-virtual {v2}, Ljava/lang/String;->hashCode()I

    move-result v0

    sparse-switch v0, :sswitch_data_2024

    :goto_1824
    move v0, v13

    goto :goto_1846

    :sswitch_1826
    const-string v0, "FIG-LX1"

    invoke-virtual {v2, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-nez v0, :cond_182f

    goto :goto_1824

    :cond_182f
    const/4 v0, 0x2

    goto :goto_1846

    :sswitch_1831
    const-string v0, "ANE-LX2"

    invoke-virtual {v2, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-nez v0, :cond_183a

    goto :goto_1824

    :cond_183a
    move v0, v11

    goto :goto_1846

    :sswitch_183c
    const-string v0, "ANE-LX1"

    invoke-virtual {v2, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-nez v0, :cond_1845

    goto :goto_1824

    :cond_1845
    move v0, v12

    :goto_1846
    packed-switch v0, :pswitch_data_2032

    return-wide v24

    :pswitch_184a
    return-wide v22

    .line 264
    :pswitch_184b
    invoke-virtual {v3}, Ljava/lang/String;->hashCode()I

    invoke-virtual {v3}, Ljava/lang/String;->hashCode()I

    move-result v0

    sparse-switch v0, :sswitch_data_203c

    :goto_1855
    move v10, v13

    goto :goto_1871

    :sswitch_1857
    invoke-virtual {v3, v5}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-nez v0, :cond_185e

    goto :goto_1855

    :cond_185e
    const/4 v10, 0x2

    goto :goto_1871

    :sswitch_1860
    invoke-virtual {v3, v10}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-nez v0, :cond_1867

    goto :goto_1855

    :cond_1867
    move v10, v11

    goto :goto_1871

    :sswitch_1869
    invoke-virtual {v3, v7}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-nez v0, :cond_1870

    goto :goto_1855

    :cond_1870
    move v10, v12

    :goto_1871
    packed-switch v10, :pswitch_data_204a

    return-wide v24

    :pswitch_1875
    const-wide v0, 0x3fcdb4cc25072086L    # 0.23208

    return-wide v0

    :pswitch_187b
    if-eq v4, v6, :cond_1883

    const-wide v0, 0x3fd0cccccccccccdL    # 0.2625

    return-wide v0

    :cond_1883
    const-wide v0, 0x3fc8a3d70a3d70a4L    # 0.1925

    return-wide v0

    :pswitch_1889
    return-wide v22

    :sswitch_data_188a
    .sparse-switch
        -0x5a9e59d6 -> :sswitch_81
        -0x48d619f2 -> :sswitch_76
        -0x42515af5 -> :sswitch_6b
        -0x2ea1c7e7 -> :sswitch_60
        -0x2290a247 -> :sswitch_55
        -0x7f1ada -> :sswitch_4a
        0x6c0e13f -> :sswitch_3f
        0xfd5ad66 -> :sswitch_34
        0x2b70b2f5 -> :sswitch_27
        0x4d9829bf -> :sswitch_1a
    .end sparse-switch

    :pswitch_data_18b4
    .packed-switch 0x0
        :pswitch_181a
        :pswitch_1485
        :pswitch_128e
        :pswitch_1253
        :pswitch_1212
        :pswitch_117e
        :pswitch_374
        :pswitch_353
        :pswitch_df
        :pswitch_c8
    .end packed-switch

    :pswitch_data_18cc
    .packed-switch 0x1d
        :pswitch_2db
        :pswitch_204
        :pswitch_112
        :pswitch_e8
    .end packed-switch

    :sswitch_data_18d8
    .sparse-switch
        -0x3fc6a474 -> :sswitch_1cb
        -0x33df3b98 -> :sswitch_1bf
        -0x1847bb0b -> :sswitch_1b3
        -0x4ad4578 -> :sswitch_1a7
        -0x4ad4559 -> :sswitch_19b
        -0x4ad453a -> :sswitch_190
        0x17f437a0 -> :sswitch_185
        0x1810edc6 -> :sswitch_17a
        0x19c8e239 -> :sswitch_16d
        0x19c8fc80 -> :sswitch_160
        0x2e3f0c9d -> :sswitch_153
        0x41e9e4f9 -> :sswitch_146
        0x41e9e4fa -> :sswitch_139
        0x41e9e4fb -> :sswitch_12c
        0x718d4f7b -> :sswitch_11f
    .end sparse-switch

    :pswitch_data_1916
    .packed-switch 0x0
        :pswitch_203
        :pswitch_202
        :pswitch_1fc
        :pswitch_203
        :pswitch_1fb
        :pswitch_202
        :pswitch_202
        :pswitch_202
        :pswitch_1fb
        :pswitch_202
        :pswitch_1f5
        :pswitch_203
        :pswitch_1ef
        :pswitch_1da
        :pswitch_203
    .end packed-switch

    :sswitch_data_1938
    .sparse-switch
        -0x4ad453a -> :sswitch_252
        0x17f437a0 -> :sswitch_247
        0x1810edc6 -> :sswitch_23c
        0x19c8e239 -> :sswitch_231
        0x41e9e4fa -> :sswitch_226
        0x41e9e4fb -> :sswitch_21b
        0x718dc3da -> :sswitch_210
    .end sparse-switch

    :pswitch_data_1956
    .packed-switch 0x0
        :pswitch_2c6
        :pswitch_296
        :pswitch_284
        :pswitch_283
        :pswitch_278
        :pswitch_261
        :pswitch_260
    .end packed-switch

    :sswitch_data_1968
    .sparse-switch
        -0x7bd7c11a -> :sswitch_2b4
        -0x6683aa6a -> :sswitch_2ab
        0x2fce7329 -> :sswitch_2a2
    .end sparse-switch

    :pswitch_data_1976
    .packed-switch 0x0
        :pswitch_2c5
        :pswitch_2c4
        :pswitch_2c0
    .end packed-switch

    :sswitch_data_1980
    .sparse-switch
        -0x7bd7c11a -> :sswitch_31b
        -0x6683aa6a -> :sswitch_312
        0x2fce7329 -> :sswitch_309
        0x5a4312b0 -> :sswitch_300
    .end sparse-switch

    :pswitch_data_1992
    .packed-switch 0x0
        :pswitch_33b
        :pswitch_33b
        :pswitch_332
        :pswitch_32c
    .end packed-switch

    :pswitch_data_199e
    .packed-switch 0x17
        :pswitch_106e
        :pswitch_fdf
        :pswitch_f1f
        :pswitch_b16
        :pswitch_8fa
        :pswitch_503
        :pswitch_441
        :pswitch_398
        :pswitch_397
        :pswitch_37d
    .end packed-switch

    :sswitch_data_19b6
    .sparse-switch
        -0x797bd2a3 -> :sswitch_40c
        -0x18491fc5 -> :sswitch_401
        -0x1846d667 -> :sswitch_3f6
        -0x17a07695 -> :sswitch_3eb
        -0x178ea1a7 -> :sswitch_3e0
        0x18107967 -> :sswitch_3d5
        0x2dceb7bd -> :sswitch_3ca
        0x4a017eb5 -> :sswitch_3bf
        0x575f8a3f -> :sswitch_3b2
        0x64d348bf -> :sswitch_3a5
    .end sparse-switch

    :pswitch_data_19e0
    .packed-switch 0x0
        :pswitch_440
        :pswitch_43a
        :pswitch_440
        :pswitch_43a
        :pswitch_434
        :pswitch_41a
        :pswitch_43a
        :pswitch_440
        :pswitch_440
        :pswitch_440
    .end packed-switch

    :sswitch_data_19f8
    .sparse-switch
        -0x5c33455b -> :sswitch_4b5
        -0x4cce2cc2 -> :sswitch_4aa
        -0x1c8b222a -> :sswitch_49f
        -0x178ea5ac -> :sswitch_494
        -0x4ad4112 -> :sswitch_489
        0x19c7815b -> :sswitch_47e
        0x19c86dda -> :sswitch_473
        0x23e214cb -> :sswitch_468
        0x64d2f281 -> :sswitch_45b
        0x718cdb1c -> :sswitch_44e
    .end sparse-switch

    :pswitch_data_1a22
    .packed-switch 0x0
        :pswitch_502
        :pswitch_4fc
        :pswitch_4fc
        :pswitch_4fb
        :pswitch_4f5
        :pswitch_4f5
        :pswitch_4e0
        :pswitch_4df
        :pswitch_4df
        :pswitch_4c3
    .end packed-switch

    :sswitch_data_1a3a
    .sparse-switch
        -0x71de9cdf -> :sswitch_6a9
        -0x70a79b2d -> :sswitch_69d
        -0x6e986e74 -> :sswitch_691
        -0x6e986e55 -> :sswitch_685
        -0x6e51f90d -> :sswitch_679
        -0x6e51f8d0 -> :sswitch_66d
        -0x6be06cfc -> :sswitch_661
        -0x53547c8c -> :sswitch_655
        -0x4cce2a5c -> :sswitch_647
        -0x1e5b0725 -> :sswitch_639
        -0x17c95ffb -> :sswitch_62b
        -0x173a9f66 -> :sswitch_61d
        -0x173a9ba5 -> :sswitch_60f
        -0x4ad4578 -> :sswitch_601
        0x32bb855 -> :sswitch_5f3
        0x410d2e7 -> :sswitch_5e5
        0x410d382 -> :sswitch_5d7
        0x410da69 -> :sswitch_5c9
        0x4114fbd -> :sswitch_5bb
        0x46d4cf4 -> :sswitch_5ad
        0x4b3a2c7 -> :sswitch_59f
        0xc4a2c5d -> :sswitch_591
        0x1e9d60e9 -> :sswitch_584
        0x23b7ce48 -> :sswitch_577
        0x25b8f955 -> :sswitch_56a
        0x3a5e8ef3 -> :sswitch_55d
        0x3a60c1ef -> :sswitch_550
        0x41e9e4f9 -> :sswitch_543
        0x4e28da7b -> :sswitch_536
        0x4e294edd -> :sswitch_529
        0x6449da19 -> :sswitch_51d
        0x718cdb1c -> :sswitch_510
    .end sparse-switch

    :pswitch_data_1abc
    .packed-switch 0x0
        :pswitch_8e7
        :pswitch_8d2
        :pswitch_8e7
        :pswitch_8c1
        :pswitch_8a7
        :pswitch_888
        :pswitch_882
        :pswitch_868
        :pswitch_82e
        :pswitch_825
        :pswitch_882
        :pswitch_810
        :pswitch_7e0
        :pswitch_7dc
        :pswitch_7d1
        :pswitch_7c3
        :pswitch_7b8
        :pswitch_7ad
        :pswitch_7d1
        :pswitch_798
        :pswitch_75e
        :pswitch_729
        :pswitch_882
        :pswitch_729
        :pswitch_728
        :pswitch_7e0
        :pswitch_715
        :pswitch_6f6
        :pswitch_6eb
        :pswitch_6d4
        :pswitch_6bd
        :pswitch_7e0
    .end packed-switch

    :sswitch_data_1b00
    .sparse-switch
        -0x7bd7c11a -> :sswitch_747
        0x2fce7329 -> :sswitch_73e
        0x5a4312b0 -> :sswitch_735
    .end sparse-switch

    :pswitch_data_1b0e
    .packed-switch 0x0
        :pswitch_75d
        :pswitch_759
        :pswitch_753
    .end packed-switch

    :sswitch_data_1b18
    .sparse-switch
        -0x7bd7c11a -> :sswitch_77c
        -0x6683aa6a -> :sswitch_773
        0x2fce7329 -> :sswitch_76a
    .end sparse-switch

    :pswitch_data_1b26
    .packed-switch 0x0
        :pswitch_792
        :pswitch_78c
        :pswitch_788
    .end packed-switch

    :sswitch_data_1b30
    .sparse-switch
        -0x7bd7c11a -> :sswitch_7fe
        -0x6683aa6a -> :sswitch_7f5
        0x2fce7329 -> :sswitch_7ec
    .end sparse-switch

    :pswitch_data_1b3e
    .packed-switch 0x0
        :pswitch_80f
        :pswitch_80e
        :pswitch_80a
    .end packed-switch

    :sswitch_data_1b48
    .sparse-switch
        -0x7bd7c11a -> :sswitch_84c
        0x2fce7329 -> :sswitch_843
        0x5a4312b0 -> :sswitch_83a
    .end sparse-switch

    :pswitch_data_1b56
    .packed-switch 0x0
        :pswitch_862
        :pswitch_85e
        :pswitch_858
    .end packed-switch

    :sswitch_data_1b60
    .sparse-switch
        -0x797bd2a6 -> :sswitch_9c1
        -0x5e14a9d7 -> :sswitch_9b5
        -0x45020d4d -> :sswitch_9a9
        -0x376dd568 -> :sswitch_99d
        -0x17c7fecf -> :sswitch_991
        0x27318f -> :sswitch_985
        0x3ef9c64 -> :sswitch_97a
        0x8239f61 -> :sswitch_96f
        0xc4a1997 -> :sswitch_962
        0x1449dd60 -> :sswitch_955
        0x1e8365dd -> :sswitch_948
        0x25b96db4 -> :sswitch_93b
        0x41e9e4f8 -> :sswitch_92e
        0x57718c78 -> :sswitch_921
        0x6449da19 -> :sswitch_914
        0x718cdb1c -> :sswitch_907
    .end sparse-switch

    :pswitch_data_1ba2
    .packed-switch 0x0
        :pswitch_b12
        :pswitch_b11
        :pswitch_afa
        :pswitch_aea
        :pswitch_adf
        :pswitch_a9b
        :pswitch_a61
        :pswitch_afa
        :pswitch_a4a
        :pswitch_a39
        :pswitch_a33
        :pswitch_a19
        :pswitch_a18
        :pswitch_9f9
        :pswitch_9e4
        :pswitch_9d0
    .end packed-switch

    :sswitch_data_1bc6
    .sparse-switch
        -0x7bd7c11a -> :sswitch_a7f
        -0x6683aa6a -> :sswitch_a76
        0x2fce7329 -> :sswitch_a6d
    .end sparse-switch

    :pswitch_data_1bd4
    .packed-switch 0x0
        :pswitch_a95
        :pswitch_a8f
        :pswitch_a8b
    .end packed-switch

    :sswitch_data_1bde
    .sparse-switch
        -0x7bd7c11a -> :sswitch_ac2
        -0x6683aa6a -> :sswitch_ab9
        0x2fce7329 -> :sswitch_ab0
        0x5a4312b0 -> :sswitch_aa7
    .end sparse-switch

    :pswitch_data_1bf0
    .packed-switch 0x0
        :pswitch_ade
        :pswitch_ad8
        :pswitch_ad4
        :pswitch_ace
    .end packed-switch

    :sswitch_data_1bfc
    .sparse-switch
        -0x713e3838 -> :sswitch_d2d
        -0x6def5488 -> :sswitch_d21
        -0x24afcae8 -> :sswitch_d15
        -0x24af6d2e -> :sswitch_d09
        -0x1c8b2249 -> :sswitch_cfd
        -0x1845ea99 -> :sswitch_cf1
        -0x1845ea83 -> :sswitch_ce5
        -0x17f1bad1 -> :sswitch_cd9
        -0x17f1baae -> :sswitch_ccb
        -0x17f1b75c -> :sswitch_cbd
        -0x17f1b748 -> :sswitch_caf
        -0x17f159ac -> :sswitch_ca1
        -0x17f15913 -> :sswitch_c93
        -0x17f15190 -> :sswitch_c85
        -0x17f1518e -> :sswitch_c77
        -0x17f14df4 -> :sswitch_c69
        -0x178eada4 -> :sswitch_c5b
        0x3f4a7df -> :sswitch_c4d
        0x3f4a7e0 -> :sswitch_c3f
        0x402bf80 -> :sswitch_c31
        0x402c340 -> :sswitch_c23
        0x410d6a6 -> :sswitch_c15
        0x410d6c5 -> :sswitch_c07
        0x45ebfe2 -> :sswitch_bf9
        0x498e266 -> :sswitch_beb
        0x4b6d15a -> :sswitch_bdd
        0x8239f61 -> :sswitch_bcf
        0x19c636a9 -> :sswitch_bc1
        0x19c70cfc -> :sswitch_bb3
        0x19c71fc1 -> :sswitch_ba5
        0x19c7815b -> :sswitch_b98
        0x19c79420 -> :sswitch_b8b
        0x2c236fea -> :sswitch_b7e
        0x301d6422 -> :sswitch_b71
        0x41e9e4f8 -> :sswitch_b64
        0x4e27f1a1 -> :sswitch_b57
        0x67e596b6 -> :sswitch_b4a
        0x7031d6ee -> :sswitch_b3d
        0x7790cf38 -> :sswitch_b30
        0x7f9b9628 -> :sswitch_b23
    .end sparse-switch

    :pswitch_data_1c9e
    .packed-switch 0x0
        :pswitch_f1b
        :pswitch_f0d
        :pswitch_f0c
        :pswitch_ef7
        :pswitch_ef6
        :pswitch_ee8
        :pswitch_ee8
        :pswitch_ed3
        :pswitch_ebe
        :pswitch_eaa
        :pswitch_f1b
        :pswitch_ef6
        :pswitch_f0d
        :pswitch_ea9
        :pswitch_ef6
        :pswitch_e96
        :pswitch_ea9
        :pswitch_e61
        :pswitch_f0d
        :pswitch_ef7
        :pswitch_e56
        :pswitch_e4b
        :pswitch_e42
        :pswitch_ef7
        :pswitch_f0d
        :pswitch_e2b
        :pswitch_e14
        :pswitch_f1b
        :pswitch_ea9
        :pswitch_ddf
        :pswitch_da5
        :pswitch_d6b
        :pswitch_f1b
        :pswitch_e4b
        :pswitch_e56
        :pswitch_f1b
        :pswitch_d57
        :pswitch_d42
        :pswitch_d41
        :pswitch_ef6
    .end packed-switch

    :sswitch_data_1cf2
    .sparse-switch
        -0x7bd7c11a -> :sswitch_d89
        0x2fce7329 -> :sswitch_d80
        0x5a4312b0 -> :sswitch_d77
    .end sparse-switch

    :pswitch_data_1d00
    .packed-switch 0x0
        :pswitch_da4
        :pswitch_d9b
        :pswitch_d95
    .end packed-switch

    :sswitch_data_1d0a
    .sparse-switch
        -0x7bd7c11a -> :sswitch_dc3
        0x2fce7329 -> :sswitch_dba
        0x5a4312b0 -> :sswitch_db1
    .end sparse-switch

    :pswitch_data_1d18
    .packed-switch 0x0
        :pswitch_dde
        :pswitch_dd5
        :pswitch_dcf
    .end packed-switch

    :sswitch_data_1d22
    .sparse-switch
        -0x7bd7c11a -> :sswitch_dfd
        -0x6683aa6a -> :sswitch_df4
        0x2fce7329 -> :sswitch_deb
    .end sparse-switch

    :pswitch_data_1d30
    .packed-switch 0x0
        :pswitch_e13
        :pswitch_e0d
        :pswitch_e09
    .end packed-switch

    :sswitch_data_1d3a
    .sparse-switch
        -0x7bd7c11a -> :sswitch_e7f
        0x2fce7329 -> :sswitch_e76
        0x5a4312b0 -> :sswitch_e6d
    .end sparse-switch

    :pswitch_data_1d48
    .packed-switch 0x0
        :pswitch_e95
        :pswitch_e91
        :pswitch_e8b
    .end packed-switch

    :sswitch_data_1d52
    .sparse-switch
        -0x2a356640 -> :sswitch_fad
        -0x2a356629 -> :sswitch_fa2
        -0x2a356621 -> :sswitch_f97
        -0x17c8867b -> :sswitch_f8c
        -0x4ad4112 -> :sswitch_f81
        0x25719c -> :sswitch_f76
        0x402b7fe -> :sswitch_f6b
        0x498e266 -> :sswitch_f5f
        0x1eab65a5 -> :sswitch_f52
        0x4e28da5c -> :sswitch_f45
        0x57718c78 -> :sswitch_f38
        0x64d2ee63 -> :sswitch_f2b
    .end sparse-switch

    :pswitch_data_1d84
    .packed-switch 0x0
        :pswitch_fde
        :pswitch_fde
        :pswitch_fde
        :pswitch_fde
        :pswitch_fc5
        :pswitch_fbc
        :pswitch_fc5
        :pswitch_fc5
        :pswitch_fbb
        :pswitch_fbb
        :pswitch_fbb
        :pswitch_fbb
    .end packed-switch

    :sswitch_data_1da0
    .sparse-switch
        -0x651ebb84 -> :sswitch_1010
        -0x17f15911 -> :sswitch_1004
        0x31ef40 -> :sswitch_ff8
        0x58dc1abb -> :sswitch_fec
    .end sparse-switch

    :pswitch_data_1db2
    .packed-switch 0x0
        :pswitch_1065
        :pswitch_105f
        :pswitch_105e
        :pswitch_1024
    .end packed-switch

    :sswitch_data_1dbe
    .sparse-switch
        -0x7bd7c11a -> :sswitch_1042
        0x2fce7329 -> :sswitch_1039
        0x5a4312b0 -> :sswitch_1030
    .end sparse-switch

    :pswitch_data_1dcc
    .packed-switch 0x0
        :pswitch_1058
        :pswitch_1054
        :pswitch_104e
    .end packed-switch

    :sswitch_data_1dd6
    .sparse-switch
        -0x764842b7 -> :sswitch_10c8
        -0x2eae93cc -> :sswitch_10bd
        -0x2cc7ba34 -> :sswitch_10b2
        -0x17f164ff -> :sswitch_10a7
        0x31ef21 -> :sswitch_109c
        0x61efd50 -> :sswitch_1091
        0x1449d5f8 -> :sswitch_1086
        0x58dc1abb -> :sswitch_107a
    .end sparse-switch

    :pswitch_data_1df8
    .packed-switch 0x0
        :pswitch_1178
        :pswitch_1159
        :pswitch_1142
        :pswitch_1141
        :pswitch_112c
        :pswitch_1114
        :pswitch_10fa
        :pswitch_10db
    .end packed-switch

    :sswitch_data_1e0c
    .sparse-switch
        0x5ea71fd1 -> :sswitch_11c3
        0x63a97aac -> :sswitch_11b8
        0x6d3a0af4 -> :sswitch_11ad
    .end sparse-switch

    :pswitch_data_1e1a
    .packed-switch 0x0
        :pswitch_11f5
        :pswitch_11d1
        :pswitch_11f5
    .end packed-switch

    :pswitch_data_1e24
    .packed-switch 0x1f
        :pswitch_1248
        :pswitch_1217
        :pswitch_1216
    .end packed-switch

    :pswitch_data_1e2e
    .packed-switch 0x1a
        :pswitch_126f
        :pswitch_1269
        :pswitch_1257
    .end packed-switch

    :pswitch_data_1e38
    .packed-switch 0x16
        :pswitch_1484
        :pswitch_143c
        :pswitch_142a
        :pswitch_1291
        :pswitch_1291
        :pswitch_13ae
        :pswitch_13a8
        :pswitch_1320
        :pswitch_1292
    .end packed-switch

    :sswitch_data_1e4e
    .sparse-switch
        -0x52e1c15d -> :sswitch_12f9
        -0x1849fd31 -> :sswitch_12ee
        -0x18499424 -> :sswitch_12e3
        -0x1849941d -> :sswitch_12d8
        -0x18498ce0 -> :sswitch_12cd
        -0x1848a422 -> :sswitch_12c2
        0x2dd331e -> :sswitch_12b7
        0x1449e120 -> :sswitch_12ac
        0x4ad6367d -> :sswitch_129f
    .end sparse-switch

    :pswitch_data_1e74
    .packed-switch 0x0
        :pswitch_130e
        :pswitch_130d
        :pswitch_130d
        :pswitch_130d
        :pswitch_130d
        :pswitch_1307
        :pswitch_130d
        :pswitch_130d
        :pswitch_1307
    .end packed-switch

    :sswitch_data_1e8a
    .sparse-switch
        -0x184a0537 -> :sswitch_1387
        0x7e9f5ae -> :sswitch_137c
        0xf259604 -> :sswitch_1371
        0x22bc13dc -> :sswitch_1366
        0x28398fa4 -> :sswitch_135b
        0x2f2bf619 -> :sswitch_1350
        0x3a5bc596 -> :sswitch_1345
        0x3a5e87af -> :sswitch_133a
        0x64d3495c -> :sswitch_132d
    .end sparse-switch

    :pswitch_data_1eb0
    .packed-switch 0x0
        :pswitch_13a7
        :pswitch_13a7
        :pswitch_13a7
        :pswitch_13a7
        :pswitch_1395
        :pswitch_13a7
        :pswitch_13a7
        :pswitch_13a7
        :pswitch_13a7
    .end packed-switch

    :sswitch_data_1ec6
    .sparse-switch
        -0x2a356602 -> :sswitch_13da
        -0x1e5b072d -> :sswitch_13cf
        0x64d2f261 -> :sswitch_13c4
        0x752272e4 -> :sswitch_13b9
    .end sparse-switch

    :pswitch_data_1ed8
    .packed-switch 0x0
        :pswitch_140d
        :pswitch_13fd
        :pswitch_13f7
        :pswitch_13ea
    .end packed-switch

    :sswitch_data_1ee4
    .sparse-switch
        -0x797bd2a7 -> :sswitch_1469
        -0x17f32afa -> :sswitch_145e
        -0x17f32af9 -> :sswitch_1453
        0x301eae78 -> :sswitch_1448
    .end sparse-switch

    :pswitch_data_1ef6
    .packed-switch 0x0
        :pswitch_1483
        :pswitch_1482
        :pswitch_1478
        :pswitch_1477
    .end packed-switch

    :pswitch_data_1f02
    .packed-switch 0x18
        :pswitch_17fa
        :pswitch_1488
        :pswitch_1713
        :pswitch_1691
        :pswitch_1570
        :pswitch_14ec
        :pswitch_148f
        :pswitch_148e
    .end packed-switch

    :sswitch_data_1f16
    .sparse-switch
        -0x18498ca2 -> :sswitch_14d2
        -0x18491c04 -> :sswitch_14c7
        -0x1847c2e6 -> :sswitch_14bc
        -0x1847bf25 -> :sswitch_14b1
        -0x179f8dd7 -> :sswitch_14a6
        0xf4fdc87 -> :sswitch_149b
    .end sparse-switch

    :pswitch_data_1f30
    .packed-switch 0x0
        :pswitch_14eb
        :pswitch_14eb
        :pswitch_14e5
        :pswitch_14e5
        :pswitch_14e5
        :pswitch_14e5
    .end packed-switch

    :sswitch_data_1f40
    .sparse-switch
        -0x17f149d7 -> :sswitch_150e
        -0x178ea631 -> :sswitch_1503
        0xf170870 -> :sswitch_14f8
    .end sparse-switch

    :pswitch_data_1f4e
    .packed-switch 0x0
        :pswitch_1563
        :pswitch_1562
        :pswitch_1521
    .end packed-switch

    :sswitch_data_1f58
    .sparse-switch
        -0x7bd7c11a -> :sswitch_153f
        -0x6683aa6a -> :sswitch_1536
        0x2fce7329 -> :sswitch_152d
    .end sparse-switch

    :pswitch_data_1f66
    .packed-switch 0x0
        :pswitch_155f
        :pswitch_155e
        :pswitch_1550
    .end packed-switch

    :sswitch_data_1f70
    .sparse-switch
        -0x17f1523a -> :sswitch_15d3
        -0x17f1519f -> :sswitch_15c7
        -0x17f14dde -> :sswitch_15bb
        -0x17f14dd6 -> :sswitch_15af
        -0x17c8071b -> :sswitch_15a3
        -0x178ea9f2 -> :sswitch_1597
        -0x178ea9ea -> :sswitch_158b
        0xf170870 -> :sswitch_157e
    .end sparse-switch

    :pswitch_data_1f92
    .packed-switch 0x0
        :pswitch_1672
        :pswitch_166c
        :pswitch_1655
        :pswitch_161e
        :pswitch_1618
        :pswitch_15f9
        :pswitch_15f9
        :pswitch_15e2
    .end packed-switch

    :sswitch_data_1fa6
    .sparse-switch
        -0x7bd7c11a -> :sswitch_163c
        0x2fce7329 -> :sswitch_1633
        0x5a4312b0 -> :sswitch_162a
    .end sparse-switch

    :pswitch_data_1fb4
    .packed-switch 0x0
        :pswitch_1654
        :pswitch_164e
        :pswitch_1648
    .end packed-switch

    :sswitch_data_1fbe
    .sparse-switch
        -0x17f2be5b -> :sswitch_16bd
        -0x17ca368f -> :sswitch_16b2
        -0x17ca368e -> :sswitch_16a7
        -0x17a005f7 -> :sswitch_169c
    .end sparse-switch

    :pswitch_data_1fd0
    .packed-switch 0x0
        :pswitch_170d
        :pswitch_170d
        :pswitch_16f4
        :pswitch_16d0
    .end packed-switch

    :sswitch_data_1fdc
    .sparse-switch
        -0x1847bbff -> :sswitch_1768
        -0x17f159bc -> :sswitch_175c
        -0x17f15921 -> :sswitch_1750
        -0x17f1523a -> :sswitch_1744
        -0x17f1519f -> :sswitch_1738
        -0x17f14e79 -> :sswitch_172c
        -0x17c87b98 -> :sswitch_1720
    .end sparse-switch

    :pswitch_data_1ffa
    .packed-switch 0x0
        :pswitch_17f4
        :pswitch_17ee
        :pswitch_17d9
        :pswitch_17d3
        :pswitch_178f
        :pswitch_1777
        :pswitch_17f4
    .end packed-switch

    :sswitch_data_200c
    .sparse-switch
        -0x7bd7c11a -> :sswitch_17ad
        0x2fce7329 -> :sswitch_17a4
        0x5a4312b0 -> :sswitch_179b
    .end sparse-switch

    :pswitch_data_201a
    .packed-switch 0x0
        :pswitch_17d2
        :pswitch_17c4
        :pswitch_17be
    .end packed-switch

    :sswitch_data_2024
    .sparse-switch
        -0x88f0170 -> :sswitch_183c
        -0x88f016f -> :sswitch_1831
        -0x87be544 -> :sswitch_1826
    .end sparse-switch

    :pswitch_data_2032
    .packed-switch 0x0
        :pswitch_184b
        :pswitch_184b
        :pswitch_184a
    .end packed-switch

    :sswitch_data_203c
    .sparse-switch
        -0x6683aa6a -> :sswitch_1869
        0x2fce7329 -> :sswitch_1860
        0x5a4312b0 -> :sswitch_1857
    .end sparse-switch

    :pswitch_data_204a
    .packed-switch 0x0
        :pswitch_1889
        :pswitch_187b
        :pswitch_1875
    .end packed-switch
.end method


# virtual methods
.method public getBitrate(Ljava/lang/String;IIF)I
    .registers 9

    .line 27
    sget v0, Landroidx/media3/common/util/Util;->SDK_INT:I

    sget-object v1, Landroid/os/Build;->MODEL:Ljava/lang/String;

    new-instance v2, Ljava/lang/StringBuilder;

    const-string v3, ""

    invoke-direct {v2, v3}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v2, p2}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v2

    const-string v3, "x"

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v2

    invoke-virtual {v2, p3}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v2

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v2

    .line 33
    invoke-static {p4}, Ljava/lang/Math;->round(F)I

    move-result v3

    .line 28
    invoke-static {p1, v0, v1, v2, v3}, Landroidx/media3/transformer/DeviceMappedEncoderBitrateProvider;->getBitrateMultiplierFromMapping(Ljava/lang/String;ILjava/lang/String;Ljava/lang/String;I)D

    move-result-wide v0

    mul-int/2addr p2, p3

    int-to-float p1, p2

    mul-float/2addr p1, p4

    float-to-double p1, p1

    mul-double/2addr p1, v0

    double-to-int p1, p1

    return p1
.end method
