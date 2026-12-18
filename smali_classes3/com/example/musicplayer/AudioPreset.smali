.class public final Lcom/example/musicplayer/AudioPreset;
.super Ljava/lang/Object;
.source "AudioClarityManager.kt"


# annotations
.annotation runtime Lkotlin/Metadata;
    d1 = {
        "\u0000,\n\u0002\u0018\u0002\n\u0002\u0010\u0000\n\u0000\n\u0002\u0010\u000e\n\u0000\n\u0002\u0010\u0017\n\u0000\n\u0002\u0010\n\n\u0002\u0008\u0002\n\u0002\u0010\u0008\n\u0000\n\u0002\u0010\u000b\n\u0002\u0008\u0019\u0008\u0087\u0008\u0018\u00002\u00020\u0001BC\u0012\u0006\u0010\u0002\u001a\u00020\u0003\u0012\n\u0008\u0002\u0010\u0004\u001a\u0004\u0018\u00010\u0005\u0012\u0008\u0008\u0002\u0010\u0006\u001a\u00020\u0007\u0012\u0008\u0008\u0002\u0010\u0008\u001a\u00020\u0007\u0012\u0008\u0008\u0002\u0010\t\u001a\u00020\n\u0012\u0008\u0008\u0002\u0010\u000b\u001a\u00020\u000c\u00a2\u0006\u0004\u0008\r\u0010\u000eJ\u0013\u0010\u001a\u001a\u00020\u000c2\u0008\u0010\u001b\u001a\u0004\u0018\u00010\u0001H\u0096\u0002J\u0008\u0010\u001c\u001a\u00020\nH\u0016J\t\u0010\u001d\u001a\u00020\u0003H\u00c6\u0003J\u000b\u0010\u001e\u001a\u0004\u0018\u00010\u0005H\u00c6\u0003J\t\u0010\u001f\u001a\u00020\u0007H\u00c6\u0003J\t\u0010 \u001a\u00020\u0007H\u00c6\u0003J\t\u0010!\u001a\u00020\nH\u00c6\u0003J\t\u0010\"\u001a\u00020\u000cH\u00c6\u0003JG\u0010#\u001a\u00020\u00002\u0008\u0008\u0002\u0010\u0002\u001a\u00020\u00032\n\u0008\u0002\u0010\u0004\u001a\u0004\u0018\u00010\u00052\u0008\u0008\u0002\u0010\u0006\u001a\u00020\u00072\u0008\u0008\u0002\u0010\u0008\u001a\u00020\u00072\u0008\u0008\u0002\u0010\t\u001a\u00020\n2\u0008\u0008\u0002\u0010\u000b\u001a\u00020\u000cH\u00c6\u0001J\t\u0010$\u001a\u00020\u0003H\u00d6\u0001R\u0011\u0010\u0002\u001a\u00020\u0003\u00a2\u0006\u0008\n\u0000\u001a\u0004\u0008\u000f\u0010\u0010R\u0013\u0010\u0004\u001a\u0004\u0018\u00010\u0005\u00a2\u0006\u0008\n\u0000\u001a\u0004\u0008\u0011\u0010\u0012R\u0011\u0010\u0006\u001a\u00020\u0007\u00a2\u0006\u0008\n\u0000\u001a\u0004\u0008\u0013\u0010\u0014R\u0011\u0010\u0008\u001a\u00020\u0007\u00a2\u0006\u0008\n\u0000\u001a\u0004\u0008\u0015\u0010\u0014R\u0011\u0010\t\u001a\u00020\n\u00a2\u0006\u0008\n\u0000\u001a\u0004\u0008\u0016\u0010\u0017R\u0011\u0010\u000b\u001a\u00020\u000c\u00a2\u0006\u0008\n\u0000\u001a\u0004\u0008\u0018\u0010\u0019\u00a8\u0006%"
    }
    d2 = {
        "Lcom/example/musicplayer/AudioPreset;",
        "",
        "name",
        "",
        "equalizerBands",
        "",
        "bassBoost",
        "",
        "virtualizer",
        "loudnessEnhancer",
        "",
        "noiseSuppressor",
        "",
        "<init>",
        "(Ljava/lang/String;[SSSIZ)V",
        "getName",
        "()Ljava/lang/String;",
        "getEqualizerBands",
        "()[S",
        "getBassBoost",
        "()S",
        "getVirtualizer",
        "getLoudnessEnhancer",
        "()I",
        "getNoiseSuppressor",
        "()Z",
        "equals",
        "other",
        "hashCode",
        "component1",
        "component2",
        "component3",
        "component4",
        "component5",
        "component6",
        "copy",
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
.field public static final $stable:I = 0x8


# instance fields
.field private final bassBoost:S

.field private final equalizerBands:[S

.field private final loudnessEnhancer:I

.field private final name:Ljava/lang/String;

.field private final noiseSuppressor:Z

.field private final virtualizer:S


# direct methods
.method static constructor <clinit>()V
    .registers 0

    return-void
.end method

.method public constructor <init>(Ljava/lang/String;[SSSIZ)V
    .registers 8

    const-string v0, "name"

    invoke-static {p1, v0}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullParameter(Ljava/lang/Object;Ljava/lang/String;)V

    .line 33
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 34
    iput-object p1, p0, Lcom/example/musicplayer/AudioPreset;->name:Ljava/lang/String;

    .line 35
    iput-object p2, p0, Lcom/example/musicplayer/AudioPreset;->equalizerBands:[S

    .line 36
    iput-short p3, p0, Lcom/example/musicplayer/AudioPreset;->bassBoost:S

    .line 37
    iput-short p4, p0, Lcom/example/musicplayer/AudioPreset;->virtualizer:S

    .line 38
    iput p5, p0, Lcom/example/musicplayer/AudioPreset;->loudnessEnhancer:I

    .line 39
    iput-boolean p6, p0, Lcom/example/musicplayer/AudioPreset;->noiseSuppressor:Z

    return-void
.end method

.method public synthetic constructor <init>(Ljava/lang/String;[SSSIZILkotlin/jvm/internal/DefaultConstructorMarker;)V
    .registers 16

    and-int/lit8 p8, p7, 0x2

    if-eqz p8, :cond_5

    const/4 p2, 0x0

    :cond_5
    move-object v2, p2

    and-int/lit8 p2, p7, 0x4

    const/4 p8, 0x0

    if-eqz p2, :cond_d

    move v3, p8

    goto :goto_e

    :cond_d
    move v3, p3

    :goto_e
    and-int/lit8 p2, p7, 0x8

    if-eqz p2, :cond_14

    move v4, p8

    goto :goto_15

    :cond_14
    move v4, p4

    :goto_15
    and-int/lit8 p2, p7, 0x10

    if-eqz p2, :cond_1b

    move v5, p8

    goto :goto_1c

    :cond_1b
    move v5, p5

    :goto_1c
    and-int/lit8 p2, p7, 0x20

    if-eqz p2, :cond_22

    move v6, p8

    goto :goto_23

    :cond_22
    move v6, p6

    :goto_23
    move-object v0, p0

    move-object v1, p1

    .line 33
    invoke-direct/range {v0 .. v6}, Lcom/example/musicplayer/AudioPreset;-><init>(Ljava/lang/String;[SSSIZ)V

    return-void
.end method

.method public static synthetic copy$default(Lcom/example/musicplayer/AudioPreset;Ljava/lang/String;[SSSIZILjava/lang/Object;)Lcom/example/musicplayer/AudioPreset;
    .registers 9

    and-int/lit8 p8, p7, 0x1

    if-eqz p8, :cond_6

    iget-object p1, p0, Lcom/example/musicplayer/AudioPreset;->name:Ljava/lang/String;

    :cond_6
    and-int/lit8 p8, p7, 0x2

    if-eqz p8, :cond_c

    iget-object p2, p0, Lcom/example/musicplayer/AudioPreset;->equalizerBands:[S

    :cond_c
    and-int/lit8 p8, p7, 0x4

    if-eqz p8, :cond_12

    iget-short p3, p0, Lcom/example/musicplayer/AudioPreset;->bassBoost:S

    :cond_12
    and-int/lit8 p8, p7, 0x8

    if-eqz p8, :cond_18

    iget-short p4, p0, Lcom/example/musicplayer/AudioPreset;->virtualizer:S

    :cond_18
    and-int/lit8 p8, p7, 0x10

    if-eqz p8, :cond_1e

    iget p5, p0, Lcom/example/musicplayer/AudioPreset;->loudnessEnhancer:I

    :cond_1e
    and-int/lit8 p7, p7, 0x20

    if-eqz p7, :cond_24

    iget-boolean p6, p0, Lcom/example/musicplayer/AudioPreset;->noiseSuppressor:Z

    :cond_24
    move p7, p5

    move p8, p6

    move p5, p3

    move p6, p4

    move-object p3, p1

    move-object p4, p2

    move-object p2, p0

    invoke-virtual/range {p2 .. p8}, Lcom/example/musicplayer/AudioPreset;->copy(Ljava/lang/String;[SSSIZ)Lcom/example/musicplayer/AudioPreset;

    move-result-object p0

    return-object p0
.end method


# virtual methods
.method public final component1()Ljava/lang/String;
    .registers 2

    iget-object v0, p0, Lcom/example/musicplayer/AudioPreset;->name:Ljava/lang/String;

    return-object v0
.end method

.method public final component2()[S
    .registers 2

    iget-object v0, p0, Lcom/example/musicplayer/AudioPreset;->equalizerBands:[S

    return-object v0
.end method

.method public final component3()S
    .registers 2

    iget-short v0, p0, Lcom/example/musicplayer/AudioPreset;->bassBoost:S

    return v0
.end method

.method public final component4()S
    .registers 2

    iget-short v0, p0, Lcom/example/musicplayer/AudioPreset;->virtualizer:S

    return v0
.end method

.method public final component5()I
    .registers 2

    iget v0, p0, Lcom/example/musicplayer/AudioPreset;->loudnessEnhancer:I

    return v0
.end method

.method public final component6()Z
    .registers 2

    iget-boolean v0, p0, Lcom/example/musicplayer/AudioPreset;->noiseSuppressor:Z

    return v0
.end method

.method public final copy(Ljava/lang/String;[SSSIZ)Lcom/example/musicplayer/AudioPreset;
    .registers 15

    const-string v0, "name"

    invoke-static {p1, v0}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullParameter(Ljava/lang/Object;Ljava/lang/String;)V

    new-instance v1, Lcom/example/musicplayer/AudioPreset;

    move-object v2, p1

    move-object v3, p2

    move v4, p3

    move v5, p4

    move v6, p5

    move v7, p6

    invoke-direct/range {v1 .. v7}, Lcom/example/musicplayer/AudioPreset;-><init>(Ljava/lang/String;[SSSIZ)V

    return-object v1
.end method

.method public equals(Ljava/lang/Object;)Z
    .registers 3

    if-ne p0, p1, :cond_4

    const/4 p1, 0x1

    return p1

    .line 43
    :cond_4
    instance-of v0, p1, Lcom/example/musicplayer/AudioPreset;

    if-nez v0, :cond_a

    const/4 p1, 0x0

    return p1

    .line 44
    :cond_a
    iget-object v0, p0, Lcom/example/musicplayer/AudioPreset;->name:Ljava/lang/String;

    check-cast p1, Lcom/example/musicplayer/AudioPreset;

    iget-object p1, p1, Lcom/example/musicplayer/AudioPreset;->name:Ljava/lang/String;

    invoke-static {v0, p1}, Lkotlin/jvm/internal/Intrinsics;->areEqual(Ljava/lang/Object;Ljava/lang/Object;)Z

    move-result p1

    return p1
.end method

.method public final getBassBoost()S
    .registers 2

    .line 36
    iget-short v0, p0, Lcom/example/musicplayer/AudioPreset;->bassBoost:S

    return v0
.end method

.method public final getEqualizerBands()[S
    .registers 2

    .line 35
    iget-object v0, p0, Lcom/example/musicplayer/AudioPreset;->equalizerBands:[S

    return-object v0
.end method

.method public final getLoudnessEnhancer()I
    .registers 2

    .line 38
    iget v0, p0, Lcom/example/musicplayer/AudioPreset;->loudnessEnhancer:I

    return v0
.end method

.method public final getName()Ljava/lang/String;
    .registers 2

    .line 34
    iget-object v0, p0, Lcom/example/musicplayer/AudioPreset;->name:Ljava/lang/String;

    return-object v0
.end method

.method public final getNoiseSuppressor()Z
    .registers 2

    .line 39
    iget-boolean v0, p0, Lcom/example/musicplayer/AudioPreset;->noiseSuppressor:Z

    return v0
.end method

.method public final getVirtualizer()S
    .registers 2

    .line 37
    iget-short v0, p0, Lcom/example/musicplayer/AudioPreset;->virtualizer:S

    return v0
.end method

.method public hashCode()I
    .registers 2

    .line 46
    iget-object v0, p0, Lcom/example/musicplayer/AudioPreset;->name:Ljava/lang/String;

    invoke-virtual {v0}, Ljava/lang/String;->hashCode()I

    move-result v0

    return v0
.end method

.method public toString()Ljava/lang/String;
    .registers 9

    iget-object v0, p0, Lcom/example/musicplayer/AudioPreset;->name:Ljava/lang/String;

    iget-object v1, p0, Lcom/example/musicplayer/AudioPreset;->equalizerBands:[S

    invoke-static {v1}, Ljava/util/Arrays;->toString([S)Ljava/lang/String;

    move-result-object v1

    iget-short v2, p0, Lcom/example/musicplayer/AudioPreset;->bassBoost:S

    iget-short v3, p0, Lcom/example/musicplayer/AudioPreset;->virtualizer:S

    iget v4, p0, Lcom/example/musicplayer/AudioPreset;->loudnessEnhancer:I

    iget-boolean v5, p0, Lcom/example/musicplayer/AudioPreset;->noiseSuppressor:Z

    new-instance v6, Ljava/lang/StringBuilder;

    const-string v7, "AudioPreset(name="

    invoke-direct {v6, v7}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v6, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    const-string v6, ", equalizerBands="

    invoke-virtual {v0, v6}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    const-string v1, ", bassBoost="

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0, v2}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v0

    const-string v1, ", virtualizer="

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0, v3}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v0

    const-string v1, ", loudnessEnhancer="

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0, v4}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v0

    const-string v1, ", noiseSuppressor="

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0, v5}, Ljava/lang/StringBuilder;->append(Z)Ljava/lang/StringBuilder;

    move-result-object v0

    const-string v1, ")"

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    return-object v0
.end method
