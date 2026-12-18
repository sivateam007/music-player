.class final Lcom/example/musicplayer/MainActivityKt$PlaylistList$1$1$2$3$1$1$4;
.super Ljava/lang/Object;
.source "MainActivity.kt"

# interfaces
.implements Lkotlin/jvm/functions/Function2;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/example/musicplayer/MainActivityKt$PlaylistList$1$1$2$3$1$1;->invoke(Landroidx/compose/ui/input/pointer/PointerInputScope;Lkotlin/coroutines/Continuation;)Ljava/lang/Object;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x18
    name = null
.end annotation

.annotation system Ldalvik/annotation/Signature;
    value = {
        "Ljava/lang/Object;",
        "Lkotlin/jvm/functions/Function2<",
        "Landroidx/compose/ui/input/pointer/PointerInputChange;",
        "Landroidx/compose/ui/geometry/Offset;",
        "Lkotlin/Unit;",
        ">;"
    }
.end annotation

.annotation system Ldalvik/annotation/SourceDebugExtension;
    value = "SMAP\nMainActivity.kt\nKotlin\n*S Kotlin\n*F\n+ 1 MainActivity.kt\ncom/example/musicplayer/MainActivityKt$PlaylistList$1$1$2$3$1$1$4\n+ 2 Offset.kt\nandroidx/compose/ui/geometry/Offset\n+ 3 InlineClassHelper.kt\nandroidx/compose/ui/util/InlineClassHelperKt\n+ 4 InlineClassHelper.jvm.kt\nandroidx/compose/ui/util/InlineClassHelper_jvmKt\n*L\n1#1,1628:1\n69#2:1629\n70#3:1630\n22#4:1631\n*S KotlinDebug\n*F\n+ 1 MainActivity.kt\ncom/example/musicplayer/MainActivityKt$PlaylistList$1$1$2$3$1$1$4\n*L\n1526#1:1629\n1526#1:1630\n1526#1:1631\n*E\n"
.end annotation

.annotation runtime Lkotlin/Metadata;
    k = 0x3
    mv = {
        0x2,
        0x2,
        0x0
    }
    xi = 0x30
.end annotation


# instance fields
.field final synthetic $dragOffset$delegate:Landroidx/compose/runtime/MutableFloatState;

.field final synthetic $draggingIndex$delegate:Landroidx/compose/runtime/MutableState;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Landroidx/compose/runtime/MutableState<",
            "Ljava/lang/Integer;",
            ">;"
        }
    .end annotation
.end field

.field final synthetic $onMovePlaylist:Lkotlin/jvm/functions/Function2;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Lkotlin/jvm/functions/Function2<",
            "Ljava/lang/Integer;",
            "Ljava/lang/Integer;",
            "Lkotlin/Unit;",
            ">;"
        }
    .end annotation
.end field

.field final synthetic $playlists:Ljava/util/List;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/List<",
            "Lcom/example/musicplayer/Playlist;",
            ">;"
        }
    .end annotation
.end field

.field final synthetic $rowHeightPx:F


# direct methods
.method constructor <init>(FLjava/util/List;Lkotlin/jvm/functions/Function2;Landroidx/compose/runtime/MutableFloatState;Landroidx/compose/runtime/MutableState;)V
    .registers 6
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(F",
            "Ljava/util/List<",
            "Lcom/example/musicplayer/Playlist;",
            ">;",
            "Lkotlin/jvm/functions/Function2<",
            "-",
            "Ljava/lang/Integer;",
            "-",
            "Ljava/lang/Integer;",
            "Lkotlin/Unit;",
            ">;",
            "Landroidx/compose/runtime/MutableFloatState;",
            "Landroidx/compose/runtime/MutableState<",
            "Ljava/lang/Integer;",
            ">;)V"
        }
    .end annotation

    iput p1, p0, Lcom/example/musicplayer/MainActivityKt$PlaylistList$1$1$2$3$1$1$4;->$rowHeightPx:F

    iput-object p2, p0, Lcom/example/musicplayer/MainActivityKt$PlaylistList$1$1$2$3$1$1$4;->$playlists:Ljava/util/List;

    iput-object p3, p0, Lcom/example/musicplayer/MainActivityKt$PlaylistList$1$1$2$3$1$1$4;->$onMovePlaylist:Lkotlin/jvm/functions/Function2;

    iput-object p4, p0, Lcom/example/musicplayer/MainActivityKt$PlaylistList$1$1$2$3$1$1$4;->$dragOffset$delegate:Landroidx/compose/runtime/MutableFloatState;

    iput-object p5, p0, Lcom/example/musicplayer/MainActivityKt$PlaylistList$1$1$2$3$1$1$4;->$draggingIndex$delegate:Landroidx/compose/runtime/MutableState;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public bridge synthetic invoke(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;
    .registers 5

    .line 1522
    check-cast p1, Landroidx/compose/ui/input/pointer/PointerInputChange;

    check-cast p2, Landroidx/compose/ui/geometry/Offset;

    invoke-virtual {p2}, Landroidx/compose/ui/geometry/Offset;->unbox-impl()J

    move-result-wide v0

    invoke-virtual {p0, p1, v0, v1}, Lcom/example/musicplayer/MainActivityKt$PlaylistList$1$1$2$3$1$1$4;->invoke-Uv8p0NA(Landroidx/compose/ui/input/pointer/PointerInputChange;J)V

    sget-object p1, Lkotlin/Unit;->INSTANCE:Lkotlin/Unit;

    return-object p1
.end method

.method public final invoke-Uv8p0NA(Landroidx/compose/ui/input/pointer/PointerInputChange;J)V
    .registers 7

    const-string v0, "change"

    invoke-static {p1, v0}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullParameter(Ljava/lang/Object;Ljava/lang/String;)V

    .line 1525
    invoke-virtual {p1}, Landroidx/compose/ui/input/pointer/PointerInputChange;->consume()V

    .line 1526
    iget-object p1, p0, Lcom/example/musicplayer/MainActivityKt$PlaylistList$1$1$2$3$1$1$4;->$dragOffset$delegate:Landroidx/compose/runtime/MutableFloatState;

    # invokes: Lcom/example/musicplayer/MainActivityKt;->PlaylistList$lambda$706(Landroidx/compose/runtime/MutableFloatState;)F
    invoke-static {p1}, Lcom/example/musicplayer/MainActivityKt;->access$PlaylistList$lambda$706(Landroidx/compose/runtime/MutableFloatState;)F

    move-result v0

    const-wide v1, 0xffffffffL

    and-long/2addr p2, v1

    long-to-int p2, p2

    .line 1631
    invoke-static {p2}, Ljava/lang/Float;->intBitsToFloat(I)F

    move-result p2

    add-float/2addr v0, p2

    .line 1526
    # invokes: Lcom/example/musicplayer/MainActivityKt;->PlaylistList$lambda$707(Landroidx/compose/runtime/MutableFloatState;F)V
    invoke-static {p1, v0}, Lcom/example/musicplayer/MainActivityKt;->access$PlaylistList$lambda$707(Landroidx/compose/runtime/MutableFloatState;F)V

    .line 1527
    iget-object p1, p0, Lcom/example/musicplayer/MainActivityKt$PlaylistList$1$1$2$3$1$1$4;->$draggingIndex$delegate:Landroidx/compose/runtime/MutableState;

    # invokes: Lcom/example/musicplayer/MainActivityKt;->PlaylistList$lambda$703(Landroidx/compose/runtime/MutableState;)Ljava/lang/Integer;
    invoke-static {p1}, Lcom/example/musicplayer/MainActivityKt;->access$PlaylistList$lambda$703(Landroidx/compose/runtime/MutableState;)Ljava/lang/Integer;

    move-result-object p1

    if-eqz p1, :cond_60

    invoke-virtual {p1}, Ljava/lang/Integer;->intValue()I

    move-result p1

    .line 1528
    iget-object p2, p0, Lcom/example/musicplayer/MainActivityKt$PlaylistList$1$1$2$3$1$1$4;->$dragOffset$delegate:Landroidx/compose/runtime/MutableFloatState;

    # invokes: Lcom/example/musicplayer/MainActivityKt;->PlaylistList$lambda$706(Landroidx/compose/runtime/MutableFloatState;)F
    invoke-static {p2}, Lcom/example/musicplayer/MainActivityKt;->access$PlaylistList$lambda$706(Landroidx/compose/runtime/MutableFloatState;)F

    move-result p2

    iget p3, p0, Lcom/example/musicplayer/MainActivityKt$PlaylistList$1$1$2$3$1$1$4;->$rowHeightPx:F

    div-float/2addr p2, p3

    invoke-static {p2}, Lkotlin/math/MathKt;->roundToInt(F)I

    move-result p2

    add-int/2addr p2, p1

    iget-object p3, p0, Lcom/example/musicplayer/MainActivityKt$PlaylistList$1$1$2$3$1$1$4;->$playlists:Ljava/util/List;

    invoke-static {p3}, Lkotlin/collections/CollectionsKt;->getLastIndex(Ljava/util/List;)I

    move-result p3

    const/4 v0, 0x0

    invoke-static {p2, v0, p3}, Lkotlin/ranges/RangesKt;->coerceIn(III)I

    move-result p2

    if-eq p2, p1, :cond_60

    .line 1530
    iget-object p3, p0, Lcom/example/musicplayer/MainActivityKt$PlaylistList$1$1$2$3$1$1$4;->$onMovePlaylist:Lkotlin/jvm/functions/Function2;

    invoke-static {p1}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object p1

    invoke-static {p2}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v0

    invoke-interface {p3, p1, v0}, Lkotlin/jvm/functions/Function2;->invoke(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 1531
    iget-object p1, p0, Lcom/example/musicplayer/MainActivityKt$PlaylistList$1$1$2$3$1$1$4;->$draggingIndex$delegate:Landroidx/compose/runtime/MutableState;

    invoke-static {p2}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object p2

    # invokes: Lcom/example/musicplayer/MainActivityKt;->PlaylistList$lambda$704(Landroidx/compose/runtime/MutableState;Ljava/lang/Integer;)V
    invoke-static {p1, p2}, Lcom/example/musicplayer/MainActivityKt;->access$PlaylistList$lambda$704(Landroidx/compose/runtime/MutableState;Ljava/lang/Integer;)V

    .line 1532
    iget-object p1, p0, Lcom/example/musicplayer/MainActivityKt$PlaylistList$1$1$2$3$1$1$4;->$dragOffset$delegate:Landroidx/compose/runtime/MutableFloatState;

    const/4 p2, 0x0

    # invokes: Lcom/example/musicplayer/MainActivityKt;->PlaylistList$lambda$707(Landroidx/compose/runtime/MutableFloatState;F)V
    invoke-static {p1, p2}, Lcom/example/musicplayer/MainActivityKt;->access$PlaylistList$lambda$707(Landroidx/compose/runtime/MutableFloatState;F)V

    :cond_60
    return-void
.end method
