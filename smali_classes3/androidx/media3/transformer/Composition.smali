.class public final Landroidx/media3/transformer/Composition;
.super Ljava/lang/Object;
.source "Composition.java"


# annotations
.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Landroidx/media3/transformer/Composition$Builder;,
        Landroidx/media3/transformer/Composition$HdrMode;
    }
.end annotation


# static fields
.field public static final HDR_MODE_EXPERIMENTAL_FORCE_INTERPRET_HDR_AS_SDR:I = 0x3

.field public static final HDR_MODE_KEEP_HDR:I = 0x0

.field public static final HDR_MODE_TONE_MAP_HDR_TO_SDR_USING_MEDIACODEC:I = 0x1

.field public static final HDR_MODE_TONE_MAP_HDR_TO_SDR_USING_OPEN_GL:I = 0x2


# instance fields
.field public final effects:Landroidx/media3/transformer/Effects;

.field public final forceAudioTrack:Z

.field public final hdrMode:I

.field public final retainHdrFromUltraHdrImage:Z

.field public final sequences:Lcom/google/common/collect/ImmutableList;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Lcom/google/common/collect/ImmutableList<",
            "Landroidx/media3/transformer/EditedMediaItemSequence;",
            ">;"
        }
    .end annotation
.end field

.field public final transmuxAudio:Z

.field public final transmuxVideo:Z

.field public final videoCompositorSettings:Landroidx/media3/effect/VideoCompositorSettings;


# direct methods
.method private constructor <init>(Ljava/util/List;Landroidx/media3/effect/VideoCompositorSettings;Landroidx/media3/transformer/Effects;ZZZIZ)V
    .registers 11
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/util/List<",
            "Landroidx/media3/transformer/EditedMediaItemSequence;",
            ">;",
            "Landroidx/media3/effect/VideoCompositorSettings;",
            "Landroidx/media3/transformer/Effects;",
            "ZZZIZ)V"
        }
    .end annotation

    .line 430
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    if-eqz p5, :cond_a

    if-nez p4, :cond_8

    goto :goto_a

    :cond_8
    const/4 v0, 0x0

    goto :goto_b

    :cond_a
    :goto_a
    const/4 v0, 0x1

    .line 431
    :goto_b
    const-string v1, "Audio transmuxing and audio track forcing are not allowed together."

    invoke-static {v0, v1}, Landroidx/media3/common/util/Assertions;->checkArgument(ZLjava/lang/Object;)V

    .line 434
    invoke-static {p1}, Lcom/google/common/collect/ImmutableList;->copyOf(Ljava/util/Collection;)Lcom/google/common/collect/ImmutableList;

    move-result-object p1

    iput-object p1, p0, Landroidx/media3/transformer/Composition;->sequences:Lcom/google/common/collect/ImmutableList;

    .line 435
    iput-object p2, p0, Landroidx/media3/transformer/Composition;->videoCompositorSettings:Landroidx/media3/effect/VideoCompositorSettings;

    .line 436
    iput-object p3, p0, Landroidx/media3/transformer/Composition;->effects:Landroidx/media3/transformer/Effects;

    .line 437
    iput-boolean p5, p0, Landroidx/media3/transformer/Composition;->transmuxAudio:Z

    .line 438
    iput-boolean p6, p0, Landroidx/media3/transformer/Composition;->transmuxVideo:Z

    .line 439
    iput-boolean p4, p0, Landroidx/media3/transformer/Composition;->forceAudioTrack:Z

    .line 440
    iput p7, p0, Landroidx/media3/transformer/Composition;->hdrMode:I

    .line 441
    iput-boolean p8, p0, Landroidx/media3/transformer/Composition;->retainHdrFromUltraHdrImage:Z

    return-void
.end method

.method synthetic constructor <init>(Ljava/util/List;Landroidx/media3/effect/VideoCompositorSettings;Landroidx/media3/transformer/Effects;ZZZIZLandroidx/media3/transformer/Composition$1;)V
    .registers 10

    .line 41
    invoke-direct/range {p0 .. p8}, Landroidx/media3/transformer/Composition;-><init>(Ljava/util/List;Landroidx/media3/effect/VideoCompositorSettings;Landroidx/media3/transformer/Effects;ZZZIZ)V

    return-void
.end method


# virtual methods
.method buildUpon()Landroidx/media3/transformer/Composition$Builder;
    .registers 3

    .line 419
    new-instance v0, Landroidx/media3/transformer/Composition$Builder;

    const/4 v1, 0x0

    invoke-direct {v0, p0, v1}, Landroidx/media3/transformer/Composition$Builder;-><init>(Landroidx/media3/transformer/Composition;Landroidx/media3/transformer/Composition$1;)V

    return-object v0
.end method

.method hasGaps()Z
    .registers 4

    const/4 v0, 0x0

    move v1, v0

    .line 449
    :goto_2
    iget-object v2, p0, Landroidx/media3/transformer/Composition;->sequences:Lcom/google/common/collect/ImmutableList;

    invoke-virtual {v2}, Lcom/google/common/collect/ImmutableList;->size()I

    move-result v2

    if-ge v1, v2, :cond_1d

    .line 450
    iget-object v2, p0, Landroidx/media3/transformer/Composition;->sequences:Lcom/google/common/collect/ImmutableList;

    invoke-virtual {v2, v1}, Lcom/google/common/collect/ImmutableList;->get(I)Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Landroidx/media3/transformer/EditedMediaItemSequence;

    invoke-virtual {v2}, Landroidx/media3/transformer/EditedMediaItemSequence;->hasGaps()Z

    move-result v2

    if-eqz v2, :cond_1a

    const/4 v0, 0x1

    return v0

    :cond_1a
    add-int/lit8 v1, v1, 0x1

    goto :goto_2

    :cond_1d
    return v0
.end method
