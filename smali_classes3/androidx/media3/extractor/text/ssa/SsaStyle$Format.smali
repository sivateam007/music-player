.class final Landroidx/media3/extractor/text/ssa/SsaStyle$Format;
.super Ljava/lang/Object;
.source "SsaStyle.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Landroidx/media3/extractor/text/ssa/SsaStyle;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x18
    name = "Format"
.end annotation


# instance fields
.field public final alignmentIndex:I

.field public final boldIndex:I

.field public final borderStyleIndex:I

.field public final fontSizeIndex:I

.field public final italicIndex:I

.field public final length:I

.field public final nameIndex:I

.field public final outlineColorIndex:I

.field public final primaryColorIndex:I

.field public final strikeoutIndex:I

.field public final underlineIndex:I


# direct methods
.method private constructor <init>(IIIIIIIIIII)V
    .registers 12

    .line 342
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 343
    iput p1, p0, Landroidx/media3/extractor/text/ssa/SsaStyle$Format;->nameIndex:I

    .line 344
    iput p2, p0, Landroidx/media3/extractor/text/ssa/SsaStyle$Format;->alignmentIndex:I

    .line 345
    iput p3, p0, Landroidx/media3/extractor/text/ssa/SsaStyle$Format;->primaryColorIndex:I

    .line 346
    iput p4, p0, Landroidx/media3/extractor/text/ssa/SsaStyle$Format;->outlineColorIndex:I

    .line 347
    iput p5, p0, Landroidx/media3/extractor/text/ssa/SsaStyle$Format;->fontSizeIndex:I

    .line 348
    iput p6, p0, Landroidx/media3/extractor/text/ssa/SsaStyle$Format;->boldIndex:I

    .line 349
    iput p7, p0, Landroidx/media3/extractor/text/ssa/SsaStyle$Format;->italicIndex:I

    .line 350
    iput p8, p0, Landroidx/media3/extractor/text/ssa/SsaStyle$Format;->underlineIndex:I

    .line 351
    iput p9, p0, Landroidx/media3/extractor/text/ssa/SsaStyle$Format;->strikeoutIndex:I

    .line 352
    iput p10, p0, Landroidx/media3/extractor/text/ssa/SsaStyle$Format;->borderStyleIndex:I

    .line 353
    iput p11, p0, Landroidx/media3/extractor/text/ssa/SsaStyle$Format;->length:I

    return-void
.end method

.method public static fromFormatLine(Ljava/lang/String;)Landroidx/media3/extractor/text/ssa/SsaStyle$Format;
    .registers 16

    .line 373
    const-string v0, "Format:"

    .line 374
    invoke-virtual {v0}, Ljava/lang/String;->length()I

    move-result v0

    invoke-virtual {p0, v0}, Ljava/lang/String;->substring(I)Ljava/lang/String;

    move-result-object p0

    const-string v0, ","

    invoke-static {p0, v0}, Landroid/text/TextUtils;->split(Ljava/lang/String;Ljava/lang/String;)[Ljava/lang/String;

    move-result-object p0

    const/4 v0, -0x1

    const/4 v1, 0x0

    move v4, v0

    move v5, v4

    move v6, v5

    move v7, v6

    move v8, v7

    move v9, v8

    move v10, v9

    move v11, v10

    move v12, v11

    move v13, v12

    move v2, v1

    .line 375
    :goto_1d
    array-length v3, p0

    if-ge v2, v3, :cond_c3

    .line 376
    aget-object v3, p0, v2

    invoke-virtual {v3}, Ljava/lang/String;->trim()Ljava/lang/String;

    move-result-object v3

    invoke-static {v3}, Lcom/google/common/base/Ascii;->toLowerCase(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v3

    invoke-virtual {v3}, Ljava/lang/String;->hashCode()I

    invoke-virtual {v3}, Ljava/lang/String;->hashCode()I

    move-result v14

    sparse-switch v14, :sswitch_data_ce

    :goto_34
    move v3, v0

    goto/16 :goto_a8

    :sswitch_37
    const-string v14, "outlinecolour"

    invoke-virtual {v3, v14}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v3

    if-nez v3, :cond_40

    goto :goto_34

    :cond_40
    const/16 v3, 0x9

    goto/16 :goto_a8

    :sswitch_44
    const-string v14, "alignment"

    invoke-virtual {v3, v14}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v3

    if-nez v3, :cond_4d

    goto :goto_34

    :cond_4d
    const/16 v3, 0x8

    goto/16 :goto_a8

    :sswitch_51
    const-string v14, "borderstyle"

    invoke-virtual {v3, v14}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v3

    if-nez v3, :cond_5a

    goto :goto_34

    :cond_5a
    const/4 v3, 0x7

    goto :goto_a8

    :sswitch_5c
    const-string v14, "fontsize"

    invoke-virtual {v3, v14}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v3

    if-nez v3, :cond_65

    goto :goto_34

    :cond_65
    const/4 v3, 0x6

    goto :goto_a8

    :sswitch_67
    const-string v14, "name"

    invoke-virtual {v3, v14}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v3

    if-nez v3, :cond_70

    goto :goto_34

    :cond_70
    const/4 v3, 0x5

    goto :goto_a8

    :sswitch_72
    const-string v14, "bold"

    invoke-virtual {v3, v14}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v3

    if-nez v3, :cond_7b

    goto :goto_34

    :cond_7b
    const/4 v3, 0x4

    goto :goto_a8

    :sswitch_7d
    const-string v14, "primarycolour"

    invoke-virtual {v3, v14}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v3

    if-nez v3, :cond_86

    goto :goto_34

    :cond_86
    const/4 v3, 0x3

    goto :goto_a8

    :sswitch_88
    const-string v14, "strikeout"

    invoke-virtual {v3, v14}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v3

    if-nez v3, :cond_91

    goto :goto_34

    :cond_91
    const/4 v3, 0x2

    goto :goto_a8

    :sswitch_93
    const-string v14, "underline"

    invoke-virtual {v3, v14}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v3

    if-nez v3, :cond_9c

    goto :goto_34

    :cond_9c
    const/4 v3, 0x1

    goto :goto_a8

    :sswitch_9e
    const-string v14, "italic"

    invoke-virtual {v3, v14}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v3

    if-nez v3, :cond_a7

    goto :goto_34

    :cond_a7
    move v3, v1

    :goto_a8
    packed-switch v3, :pswitch_data_f8

    goto :goto_bf

    :pswitch_ac
    move v7, v2

    goto :goto_bf

    :pswitch_ae
    move v5, v2

    goto :goto_bf

    :pswitch_b0
    move v13, v2

    goto :goto_bf

    :pswitch_b2
    move v8, v2

    goto :goto_bf

    :pswitch_b4
    move v4, v2

    goto :goto_bf

    :pswitch_b6
    move v9, v2

    goto :goto_bf

    :pswitch_b8
    move v6, v2

    goto :goto_bf

    :pswitch_ba
    move v12, v2

    goto :goto_bf

    :pswitch_bc
    move v11, v2

    goto :goto_bf

    :pswitch_be
    move v10, v2

    :goto_bf
    add-int/lit8 v2, v2, 0x1

    goto/16 :goto_1d

    :cond_c3
    if-eq v4, v0, :cond_cc

    .line 410
    new-instance v3, Landroidx/media3/extractor/text/ssa/SsaStyle$Format;

    array-length v14, p0

    invoke-direct/range {v3 .. v14}, Landroidx/media3/extractor/text/ssa/SsaStyle$Format;-><init>(IIIIIIIIIII)V

    return-object v3

    :cond_cc
    const/4 p0, 0x0

    return-object p0

    :sswitch_data_ce
    .sparse-switch
        -0x4642c5d0 -> :sswitch_9e
        -0x3d363934 -> :sswitch_93
        -0xb7325a4 -> :sswitch_88
        -0x43a3db2 -> :sswitch_7d
        0x2e3a85 -> :sswitch_72
        0x337a8b -> :sswitch_67
        0x15d92cd0 -> :sswitch_5c
        0x2dbc6505 -> :sswitch_51
        0x695fa1e3 -> :sswitch_44
        0x76840c8e -> :sswitch_37
    .end sparse-switch

    :pswitch_data_f8
    .packed-switch 0x0
        :pswitch_be
        :pswitch_bc
        :pswitch_ba
        :pswitch_b8
        :pswitch_b6
        :pswitch_b4
        :pswitch_b2
        :pswitch_b0
        :pswitch_ae
        :pswitch_ac
    .end packed-switch
.end method
