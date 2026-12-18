.class public final Lcom/example/musicplayer/AudioFormatInfo;
.super Ljava/lang/Object;
.source "Song.kt"


# annotations
.annotation runtime Lkotlin/Metadata;
    d1 = {
        "\u0000\"\n\u0002\u0018\u0002\n\u0002\u0010\u0000\n\u0000\n\u0002\u0010\u0008\n\u0002\u0008\u0003\n\u0002\u0010\u000e\n\u0002\u0008\u0012\n\u0002\u0010\u000b\n\u0002\u0008\u0004\u0008\u0087\u0008\u0018\u00002\u00020\u0001B/\u0012\u0008\u0008\u0002\u0010\u0002\u001a\u00020\u0003\u0012\u0008\u0008\u0002\u0010\u0004\u001a\u00020\u0003\u0012\u0008\u0008\u0002\u0010\u0005\u001a\u00020\u0003\u0012\u0008\u0008\u0002\u0010\u0006\u001a\u00020\u0007\u00a2\u0006\u0004\u0008\u0008\u0010\tJ\t\u0010\u0014\u001a\u00020\u0003H\u00c6\u0003J\t\u0010\u0015\u001a\u00020\u0003H\u00c6\u0003J\t\u0010\u0016\u001a\u00020\u0003H\u00c6\u0003J\t\u0010\u0017\u001a\u00020\u0007H\u00c6\u0003J1\u0010\u0018\u001a\u00020\u00002\u0008\u0008\u0002\u0010\u0002\u001a\u00020\u00032\u0008\u0008\u0002\u0010\u0004\u001a\u00020\u00032\u0008\u0008\u0002\u0010\u0005\u001a\u00020\u00032\u0008\u0008\u0002\u0010\u0006\u001a\u00020\u0007H\u00c6\u0001J\u0013\u0010\u0019\u001a\u00020\u001a2\u0008\u0010\u001b\u001a\u0004\u0018\u00010\u0001H\u00d6\u0003J\t\u0010\u001c\u001a\u00020\u0003H\u00d6\u0001J\t\u0010\u001d\u001a\u00020\u0007H\u00d6\u0001R\u0011\u0010\u0002\u001a\u00020\u0003\u00a2\u0006\u0008\n\u0000\u001a\u0004\u0008\n\u0010\u000bR\u0011\u0010\u0004\u001a\u00020\u0003\u00a2\u0006\u0008\n\u0000\u001a\u0004\u0008\u000c\u0010\u000bR\u0011\u0010\u0005\u001a\u00020\u0003\u00a2\u0006\u0008\n\u0000\u001a\u0004\u0008\r\u0010\u000bR\u0011\u0010\u0006\u001a\u00020\u0007\u00a2\u0006\u0008\n\u0000\u001a\u0004\u0008\u000e\u0010\u000fR\u0011\u0010\u0010\u001a\u00020\u00078F\u00a2\u0006\u0006\u001a\u0004\u0008\u0011\u0010\u000fR\u0011\u0010\u0012\u001a\u00020\u00078F\u00a2\u0006\u0006\u001a\u0004\u0008\u0013\u0010\u000f\u00a8\u0006\u001e"
    }
    d2 = {
        "Lcom/example/musicplayer/AudioFormatInfo;",
        "",
        "sampleRate",
        "",
        "bitrate",
        "channelCount",
        "mimeType",
        "",
        "<init>",
        "(IIILjava/lang/String;)V",
        "getSampleRate",
        "()I",
        "getBitrate",
        "getChannelCount",
        "getMimeType",
        "()Ljava/lang/String;",
        "codecName",
        "getCodecName",
        "summary",
        "getSummary",
        "component1",
        "component2",
        "component3",
        "component4",
        "copy",
        "equals",
        "",
        "other",
        "hashCode",
        "toString",
        "app"
    }
    k = 0x1
    mv = {
        0x2,
        0x2,
        0x0
    }
    xi = 0x30
.end annotation


# static fields
.field public static final $stable:I


# instance fields
.field private final bitrate:I

.field private final channelCount:I

.field private final mimeType:Ljava/lang/String;

.field private final sampleRate:I


# direct methods
.method static constructor <clinit>()V
    .registers 0

    return-void
.end method

.method public constructor <init>()V
    .registers 8

    const/16 v5, 0xf

    const/4 v6, 0x0

    const/4 v1, 0x0

    const/4 v2, 0x0

    const/4 v3, 0x0

    const/4 v4, 0x0

    move-object v0, p0

    invoke-direct/range {v0 .. v6}, Lcom/example/musicplayer/AudioFormatInfo;-><init>(IIILjava/lang/String;ILkotlin/jvm/internal/DefaultConstructorMarker;)V

    return-void
.end method

.method public constructor <init>(IIILjava/lang/String;)V
    .registers 6

    const-string v0, "mimeType"

    invoke-static {p4, v0}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullParameter(Ljava/lang/Object;Ljava/lang/String;)V

    .line 17
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 18
    iput p1, p0, Lcom/example/musicplayer/AudioFormatInfo;->sampleRate:I

    .line 19
    iput p2, p0, Lcom/example/musicplayer/AudioFormatInfo;->bitrate:I

    .line 20
    iput p3, p0, Lcom/example/musicplayer/AudioFormatInfo;->channelCount:I

    .line 21
    iput-object p4, p0, Lcom/example/musicplayer/AudioFormatInfo;->mimeType:Ljava/lang/String;

    return-void
.end method

.method public synthetic constructor <init>(IIILjava/lang/String;ILkotlin/jvm/internal/DefaultConstructorMarker;)V
    .registers 8

    and-int/lit8 p6, p5, 0x1

    const/4 v0, 0x0

    if-eqz p6, :cond_6

    move p1, v0

    :cond_6
    and-int/lit8 p6, p5, 0x2

    if-eqz p6, :cond_b

    move p2, v0

    :cond_b
    and-int/lit8 p6, p5, 0x4

    if-eqz p6, :cond_10

    move p3, v0

    :cond_10
    and-int/lit8 p5, p5, 0x8

    if-eqz p5, :cond_16

    .line 21
    const-string p4, ""

    .line 17
    :cond_16
    invoke-direct {p0, p1, p2, p3, p4}, Lcom/example/musicplayer/AudioFormatInfo;-><init>(IIILjava/lang/String;)V

    return-void
.end method

.method public static synthetic copy$default(Lcom/example/musicplayer/AudioFormatInfo;IIILjava/lang/String;ILjava/lang/Object;)Lcom/example/musicplayer/AudioFormatInfo;
    .registers 7

    and-int/lit8 p6, p5, 0x1

    if-eqz p6, :cond_6

    iget p1, p0, Lcom/example/musicplayer/AudioFormatInfo;->sampleRate:I

    :cond_6
    and-int/lit8 p6, p5, 0x2

    if-eqz p6, :cond_c

    iget p2, p0, Lcom/example/musicplayer/AudioFormatInfo;->bitrate:I

    :cond_c
    and-int/lit8 p6, p5, 0x4

    if-eqz p6, :cond_12

    iget p3, p0, Lcom/example/musicplayer/AudioFormatInfo;->channelCount:I

    :cond_12
    and-int/lit8 p5, p5, 0x8

    if-eqz p5, :cond_18

    iget-object p4, p0, Lcom/example/musicplayer/AudioFormatInfo;->mimeType:Ljava/lang/String;

    :cond_18
    invoke-virtual {p0, p1, p2, p3, p4}, Lcom/example/musicplayer/AudioFormatInfo;->copy(IIILjava/lang/String;)Lcom/example/musicplayer/AudioFormatInfo;

    move-result-object p0

    return-object p0
.end method


# virtual methods
.method public final component1()I
    .registers 2

    iget v0, p0, Lcom/example/musicplayer/AudioFormatInfo;->sampleRate:I

    return v0
.end method

.method public final component2()I
    .registers 2

    iget v0, p0, Lcom/example/musicplayer/AudioFormatInfo;->bitrate:I

    return v0
.end method

.method public final component3()I
    .registers 2

    iget v0, p0, Lcom/example/musicplayer/AudioFormatInfo;->channelCount:I

    return v0
.end method

.method public final component4()Ljava/lang/String;
    .registers 2

    iget-object v0, p0, Lcom/example/musicplayer/AudioFormatInfo;->mimeType:Ljava/lang/String;

    return-object v0
.end method

.method public final copy(IIILjava/lang/String;)Lcom/example/musicplayer/AudioFormatInfo;
    .registers 6

    const-string v0, "mimeType"

    invoke-static {p4, v0}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullParameter(Ljava/lang/Object;Ljava/lang/String;)V

    new-instance v0, Lcom/example/musicplayer/AudioFormatInfo;

    invoke-direct {v0, p1, p2, p3, p4}, Lcom/example/musicplayer/AudioFormatInfo;-><init>(IIILjava/lang/String;)V

    return-object v0
.end method

.method public equals(Ljava/lang/Object;)Z
    .registers 6

    const/4 v0, 0x1

    if-ne p0, p1, :cond_4

    return v0

    :cond_4
    instance-of v1, p1, Lcom/example/musicplayer/AudioFormatInfo;

    const/4 v2, 0x0

    if-nez v1, :cond_a

    return v2

    :cond_a
    check-cast p1, Lcom/example/musicplayer/AudioFormatInfo;

    iget v1, p0, Lcom/example/musicplayer/AudioFormatInfo;->sampleRate:I

    iget v3, p1, Lcom/example/musicplayer/AudioFormatInfo;->sampleRate:I

    if-eq v1, v3, :cond_13

    return v2

    :cond_13
    iget v1, p0, Lcom/example/musicplayer/AudioFormatInfo;->bitrate:I

    iget v3, p1, Lcom/example/musicplayer/AudioFormatInfo;->bitrate:I

    if-eq v1, v3, :cond_1a

    return v2

    :cond_1a
    iget v1, p0, Lcom/example/musicplayer/AudioFormatInfo;->channelCount:I

    iget v3, p1, Lcom/example/musicplayer/AudioFormatInfo;->channelCount:I

    if-eq v1, v3, :cond_21

    return v2

    :cond_21
    iget-object v1, p0, Lcom/example/musicplayer/AudioFormatInfo;->mimeType:Ljava/lang/String;

    iget-object p1, p1, Lcom/example/musicplayer/AudioFormatInfo;->mimeType:Ljava/lang/String;

    invoke-static {v1, p1}, Lkotlin/jvm/internal/Intrinsics;->areEqual(Ljava/lang/Object;Ljava/lang/Object;)Z

    move-result p1

    if-nez p1, :cond_2c

    return v2

    :cond_2c
    return v0
.end method

.method public final getBitrate()I
    .registers 2

    .line 19
    iget v0, p0, Lcom/example/musicplayer/AudioFormatInfo;->bitrate:I

    return v0
.end method

.method public final getChannelCount()I
    .registers 2

    .line 20
    iget v0, p0, Lcom/example/musicplayer/AudioFormatInfo;->channelCount:I

    return v0
.end method

.method public final getCodecName()Ljava/lang/String;
    .registers 6

    .line 25
    iget-object v0, p0, Lcom/example/musicplayer/AudioFormatInfo;->mimeType:Ljava/lang/String;

    check-cast v0, Ljava/lang/CharSequence;

    const-string v1, "mp4a-latm"

    check-cast v1, Ljava/lang/CharSequence;

    const/4 v2, 0x0

    const/4 v3, 0x2

    const/4 v4, 0x0

    invoke-static {v0, v1, v2, v3, v4}, Lkotlin/text/StringsKt;->contains$default(Ljava/lang/CharSequence;Ljava/lang/CharSequence;ZILjava/lang/Object;)Z

    move-result v0

    if-nez v0, :cond_108

    iget-object v0, p0, Lcom/example/musicplayer/AudioFormatInfo;->mimeType:Ljava/lang/String;

    check-cast v0, Ljava/lang/CharSequence;

    const-string v1, "mpeg4-audio"

    check-cast v1, Ljava/lang/CharSequence;

    invoke-static {v0, v1, v2, v3, v4}, Lkotlin/text/StringsKt;->contains$default(Ljava/lang/CharSequence;Ljava/lang/CharSequence;ZILjava/lang/Object;)Z

    move-result v0

    if-nez v0, :cond_108

    iget-object v0, p0, Lcom/example/musicplayer/AudioFormatInfo;->mimeType:Ljava/lang/String;

    check-cast v0, Ljava/lang/CharSequence;

    const-string v1, "mp4a"

    check-cast v1, Ljava/lang/CharSequence;

    invoke-static {v0, v1, v2, v3, v4}, Lkotlin/text/StringsKt;->contains$default(Ljava/lang/CharSequence;Ljava/lang/CharSequence;ZILjava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_2f

    goto/16 :goto_108

    .line 26
    :cond_2f
    iget-object v0, p0, Lcom/example/musicplayer/AudioFormatInfo;->mimeType:Ljava/lang/String;

    check-cast v0, Ljava/lang/CharSequence;

    const-string v1, "mp3"

    check-cast v1, Ljava/lang/CharSequence;

    invoke-static {v0, v1, v2, v3, v4}, Lkotlin/text/StringsKt;->contains$default(Ljava/lang/CharSequence;Ljava/lang/CharSequence;ZILjava/lang/Object;)Z

    move-result v0

    if-nez v0, :cond_105

    iget-object v0, p0, Lcom/example/musicplayer/AudioFormatInfo;->mimeType:Ljava/lang/String;

    check-cast v0, Ljava/lang/CharSequence;

    const-string v1, "mpeg"

    check-cast v1, Ljava/lang/CharSequence;

    invoke-static {v0, v1, v2, v3, v4}, Lkotlin/text/StringsKt;->contains$default(Ljava/lang/CharSequence;Ljava/lang/CharSequence;ZILjava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_4d

    goto/16 :goto_105

    .line 27
    :cond_4d
    iget-object v0, p0, Lcom/example/musicplayer/AudioFormatInfo;->mimeType:Ljava/lang/String;

    check-cast v0, Ljava/lang/CharSequence;

    const-string v1, "flac"

    check-cast v1, Ljava/lang/CharSequence;

    invoke-static {v0, v1, v2, v3, v4}, Lkotlin/text/StringsKt;->contains$default(Ljava/lang/CharSequence;Ljava/lang/CharSequence;ZILjava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_5e

    const-string v0, "FLAC"

    return-object v0

    .line 28
    :cond_5e
    iget-object v0, p0, Lcom/example/musicplayer/AudioFormatInfo;->mimeType:Ljava/lang/String;

    check-cast v0, Ljava/lang/CharSequence;

    const-string v1, "ogg"

    check-cast v1, Ljava/lang/CharSequence;

    invoke-static {v0, v1, v2, v3, v4}, Lkotlin/text/StringsKt;->contains$default(Ljava/lang/CharSequence;Ljava/lang/CharSequence;ZILjava/lang/Object;)Z

    move-result v0

    if-nez v0, :cond_102

    iget-object v0, p0, Lcom/example/musicplayer/AudioFormatInfo;->mimeType:Ljava/lang/String;

    check-cast v0, Ljava/lang/CharSequence;

    const-string v1, "vorbis"

    check-cast v1, Ljava/lang/CharSequence;

    invoke-static {v0, v1, v2, v3, v4}, Lkotlin/text/StringsKt;->contains$default(Ljava/lang/CharSequence;Ljava/lang/CharSequence;ZILjava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_7c

    goto/16 :goto_102

    .line 29
    :cond_7c
    iget-object v0, p0, Lcom/example/musicplayer/AudioFormatInfo;->mimeType:Ljava/lang/String;

    check-cast v0, Ljava/lang/CharSequence;

    const-string v1, "opus"

    check-cast v1, Ljava/lang/CharSequence;

    invoke-static {v0, v1, v2, v3, v4}, Lkotlin/text/StringsKt;->contains$default(Ljava/lang/CharSequence;Ljava/lang/CharSequence;ZILjava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_8d

    const-string v0, "Opus"

    return-object v0

    .line 30
    :cond_8d
    iget-object v0, p0, Lcom/example/musicplayer/AudioFormatInfo;->mimeType:Ljava/lang/String;

    check-cast v0, Ljava/lang/CharSequence;

    const-string v1, "wav"

    check-cast v1, Ljava/lang/CharSequence;

    invoke-static {v0, v1, v2, v3, v4}, Lkotlin/text/StringsKt;->contains$default(Ljava/lang/CharSequence;Ljava/lang/CharSequence;ZILjava/lang/Object;)Z

    move-result v0

    if-nez v0, :cond_ff

    iget-object v0, p0, Lcom/example/musicplayer/AudioFormatInfo;->mimeType:Ljava/lang/String;

    check-cast v0, Ljava/lang/CharSequence;

    const-string v1, "raw"

    check-cast v1, Ljava/lang/CharSequence;

    invoke-static {v0, v1, v2, v3, v4}, Lkotlin/text/StringsKt;->contains$default(Ljava/lang/CharSequence;Ljava/lang/CharSequence;ZILjava/lang/Object;)Z

    move-result v0

    if-nez v0, :cond_ff

    iget-object v0, p0, Lcom/example/musicplayer/AudioFormatInfo;->mimeType:Ljava/lang/String;

    check-cast v0, Ljava/lang/CharSequence;

    const-string v1, "pcm"

    check-cast v1, Ljava/lang/CharSequence;

    invoke-static {v0, v1, v2, v3, v4}, Lkotlin/text/StringsKt;->contains$default(Ljava/lang/CharSequence;Ljava/lang/CharSequence;ZILjava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_b8

    goto :goto_ff

    .line 31
    :cond_b8
    iget-object v0, p0, Lcom/example/musicplayer/AudioFormatInfo;->mimeType:Ljava/lang/String;

    check-cast v0, Ljava/lang/CharSequence;

    const-string v1, "m4a"

    check-cast v1, Ljava/lang/CharSequence;

    invoke-static {v0, v1, v2, v3, v4}, Lkotlin/text/StringsKt;->contains$default(Ljava/lang/CharSequence;Ljava/lang/CharSequence;ZILjava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_c9

    const-string v0, "M4A"

    return-object v0

    .line 32
    :cond_c9
    iget-object v0, p0, Lcom/example/musicplayer/AudioFormatInfo;->mimeType:Ljava/lang/String;

    check-cast v0, Ljava/lang/CharSequence;

    const-string v1, "amr"

    check-cast v1, Ljava/lang/CharSequence;

    invoke-static {v0, v1, v2, v3, v4}, Lkotlin/text/StringsKt;->contains$default(Ljava/lang/CharSequence;Ljava/lang/CharSequence;ZILjava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_da

    const-string v0, "AMR"

    return-object v0

    .line 33
    :cond_da
    iget-object v0, p0, Lcom/example/musicplayer/AudioFormatInfo;->mimeType:Ljava/lang/String;

    check-cast v0, Ljava/lang/CharSequence;

    const-string v1, "midi"

    check-cast v1, Ljava/lang/CharSequence;

    invoke-static {v0, v1, v2, v3, v4}, Lkotlin/text/StringsKt;->contains$default(Ljava/lang/CharSequence;Ljava/lang/CharSequence;ZILjava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_eb

    const-string v0, "MIDI"

    return-object v0

    .line 34
    :cond_eb
    iget-object v0, p0, Lcom/example/musicplayer/AudioFormatInfo;->mimeType:Ljava/lang/String;

    const/16 v1, 0x2f

    invoke-static {v0, v1, v4, v3, v4}, Lkotlin/text/StringsKt;->substringAfterLast$default(Ljava/lang/String;CLjava/lang/String;ILjava/lang/Object;)Ljava/lang/String;

    move-result-object v0

    sget-object v1, Ljava/util/Locale;->ROOT:Ljava/util/Locale;

    invoke-virtual {v0, v1}, Ljava/lang/String;->toUpperCase(Ljava/util/Locale;)Ljava/lang/String;

    move-result-object v0

    const-string v1, "toUpperCase(...)"

    invoke-static {v0, v1}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullExpressionValue(Ljava/lang/Object;Ljava/lang/String;)V

    return-object v0

    .line 30
    :cond_ff
    :goto_ff
    const-string v0, "WAV"

    return-object v0

    .line 28
    :cond_102
    :goto_102
    const-string v0, "OGG"

    return-object v0

    .line 26
    :cond_105
    :goto_105
    const-string v0, "MP3"

    return-object v0

    .line 25
    :cond_108
    :goto_108
    const-string v0, "AAC"

    return-object v0
.end method

.method public final getMimeType()Ljava/lang/String;
    .registers 2

    .line 21
    iget-object v0, p0, Lcom/example/musicplayer/AudioFormatInfo;->mimeType:Ljava/lang/String;

    return-object v0
.end method

.method public final getSampleRate()I
    .registers 2

    .line 18
    iget v0, p0, Lcom/example/musicplayer/AudioFormatInfo;->sampleRate:I

    return v0
.end method

.method public final getSummary()Ljava/lang/String;
    .registers 12

    .line 39
    iget-object v0, p0, Lcom/example/musicplayer/AudioFormatInfo;->mimeType:Ljava/lang/String;

    check-cast v0, Ljava/lang/CharSequence;

    invoke-static {v0}, Lkotlin/text/StringsKt;->isBlank(Ljava/lang/CharSequence;)Z

    move-result v0

    if-eqz v0, :cond_d

    const-string v0, ""

    return-object v0

    :cond_d
    const/4 v0, 0x1

    .line 40
    new-array v1, v0, [Ljava/lang/String;

    const/4 v2, 0x0

    invoke-virtual {p0}, Lcom/example/musicplayer/AudioFormatInfo;->getCodecName()Ljava/lang/String;

    move-result-object v3

    aput-object v3, v1, v2

    invoke-static {v1}, Lkotlin/collections/CollectionsKt;->mutableListOf([Ljava/lang/Object;)Ljava/util/List;

    move-result-object v1

    .line 41
    iget v2, p0, Lcom/example/musicplayer/AudioFormatInfo;->bitrate:I

    if-lez v2, :cond_3b

    div-int/lit16 v2, v2, 0x3e8

    invoke-static {v2, v0}, Lkotlin/ranges/RangesKt;->coerceAtLeast(II)I

    move-result v2

    new-instance v3, Ljava/lang/StringBuilder;

    invoke-direct {v3}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v3, v2}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v2

    const-string v3, "kbps"

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v2

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v2

    invoke-interface {v1, v2}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    .line 42
    :cond_3b
    iget v2, p0, Lcom/example/musicplayer/AudioFormatInfo;->sampleRate:I

    if-lez v2, :cond_67

    int-to-double v2, v2

    const-wide v4, 0x408f400000000000L    # 1000.0

    div-double/2addr v2, v4

    new-instance v4, Ljava/lang/StringBuilder;

    invoke-direct {v4}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v4, v2, v3}, Ljava/lang/StringBuilder;->append(D)Ljava/lang/StringBuilder;

    move-result-object v2

    const-string v3, "kHz"

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v2

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v3

    const/4 v7, 0x4

    const/4 v8, 0x0

    const-string v4, ".0kHz"

    const-string v5, "kHz"

    const/4 v6, 0x0

    invoke-static/range {v3 .. v8}, Lkotlin/text/StringsKt;->replace$default(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;ZILjava/lang/Object;)Ljava/lang/String;

    move-result-object v2

    invoke-interface {v1, v2}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    .line 43
    :cond_67
    iget v2, p0, Lcom/example/musicplayer/AudioFormatInfo;->channelCount:I

    if-le v2, v0, :cond_71

    const-string v0, "Stereo"

    :goto_6d
    invoke-interface {v1, v0}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    goto :goto_76

    :cond_71
    if-ne v2, v0, :cond_76

    const-string v0, "Mono"

    goto :goto_6d

    .line 44
    :cond_76
    :goto_76
    move-object v2, v1

    check-cast v2, Ljava/lang/Iterable;

    const-string v0, " \u00b7 "

    move-object v3, v0

    check-cast v3, Ljava/lang/CharSequence;

    const/16 v9, 0x3e

    const/4 v10, 0x0

    const/4 v4, 0x0

    const/4 v5, 0x0

    const/4 v6, 0x0

    const/4 v7, 0x0

    const/4 v8, 0x0

    invoke-static/range {v2 .. v10}, Lkotlin/collections/CollectionsKt;->joinToString$default(Ljava/lang/Iterable;Ljava/lang/CharSequence;Ljava/lang/CharSequence;Ljava/lang/CharSequence;ILjava/lang/CharSequence;Lkotlin/jvm/functions/Function1;ILjava/lang/Object;)Ljava/lang/String;

    move-result-object v0

    return-object v0
.end method

.method public hashCode()I
    .registers 3

    iget v0, p0, Lcom/example/musicplayer/AudioFormatInfo;->sampleRate:I

    invoke-static {v0}, Ljava/lang/Integer;->hashCode(I)I

    move-result v0

    mul-int/lit8 v0, v0, 0x1f

    iget v1, p0, Lcom/example/musicplayer/AudioFormatInfo;->bitrate:I

    invoke-static {v1}, Ljava/lang/Integer;->hashCode(I)I

    move-result v1

    add-int/2addr v0, v1

    mul-int/lit8 v0, v0, 0x1f

    iget v1, p0, Lcom/example/musicplayer/AudioFormatInfo;->channelCount:I

    invoke-static {v1}, Ljava/lang/Integer;->hashCode(I)I

    move-result v1

    add-int/2addr v0, v1

    mul-int/lit8 v0, v0, 0x1f

    iget-object v1, p0, Lcom/example/musicplayer/AudioFormatInfo;->mimeType:Ljava/lang/String;

    invoke-virtual {v1}, Ljava/lang/String;->hashCode()I

    move-result v1

    add-int/2addr v0, v1

    return v0
.end method

.method public toString()Ljava/lang/String;
    .registers 7

    iget v0, p0, Lcom/example/musicplayer/AudioFormatInfo;->sampleRate:I

    iget v1, p0, Lcom/example/musicplayer/AudioFormatInfo;->bitrate:I

    iget v2, p0, Lcom/example/musicplayer/AudioFormatInfo;->channelCount:I

    iget-object v3, p0, Lcom/example/musicplayer/AudioFormatInfo;->mimeType:Ljava/lang/String;

    new-instance v4, Ljava/lang/StringBuilder;

    const-string v5, "AudioFormatInfo(sampleRate="

    invoke-direct {v4, v5}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v4, v0}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v0

    const-string v4, ", bitrate="

    invoke-virtual {v0, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v0

    const-string v1, ", channelCount="

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0, v2}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v0

    const-string v1, ", mimeType="

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    const-string v1, ")"

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    return-object v0
.end method
