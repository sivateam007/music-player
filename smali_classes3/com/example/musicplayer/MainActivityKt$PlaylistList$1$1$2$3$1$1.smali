.class final Lcom/example/musicplayer/MainActivityKt$PlaylistList$1$1$2$3$1$1;
.super Ljava/lang/Object;
.source "MainActivity.kt"

# interfaces
.implements Landroidx/compose/ui/input/pointer/PointerInputEventHandler;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/example/musicplayer/MainActivityKt;->PlaylistList(Ljava/util/List;IZLjava/util/List;Lkotlin/jvm/functions/Function1;Lkotlin/jvm/functions/Function1;Lkotlin/jvm/functions/Function1;Lkotlin/jvm/functions/Function2;Lkotlin/jvm/functions/Function0;Landroidx/compose/runtime/Composer;I)V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x18
    name = null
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

.field final synthetic $index:I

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
.method constructor <init>(ILandroidx/compose/runtime/MutableState;Landroidx/compose/runtime/MutableFloatState;FLjava/util/List;Lkotlin/jvm/functions/Function2;)V
    .registers 7
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(I",
            "Landroidx/compose/runtime/MutableState<",
            "Ljava/lang/Integer;",
            ">;",
            "Landroidx/compose/runtime/MutableFloatState;",
            "F",
            "Ljava/util/List<",
            "Lcom/example/musicplayer/Playlist;",
            ">;",
            "Lkotlin/jvm/functions/Function2<",
            "-",
            "Ljava/lang/Integer;",
            "-",
            "Ljava/lang/Integer;",
            "Lkotlin/Unit;",
            ">;)V"
        }
    .end annotation

    iput p1, p0, Lcom/example/musicplayer/MainActivityKt$PlaylistList$1$1$2$3$1$1;->$index:I

    iput-object p2, p0, Lcom/example/musicplayer/MainActivityKt$PlaylistList$1$1$2$3$1$1;->$draggingIndex$delegate:Landroidx/compose/runtime/MutableState;

    iput-object p3, p0, Lcom/example/musicplayer/MainActivityKt$PlaylistList$1$1$2$3$1$1;->$dragOffset$delegate:Landroidx/compose/runtime/MutableFloatState;

    iput p4, p0, Lcom/example/musicplayer/MainActivityKt$PlaylistList$1$1$2$3$1$1;->$rowHeightPx:F

    iput-object p5, p0, Lcom/example/musicplayer/MainActivityKt$PlaylistList$1$1$2$3$1$1;->$playlists:Ljava/util/List;

    iput-object p6, p0, Lcom/example/musicplayer/MainActivityKt$PlaylistList$1$1$2$3$1$1;->$onMovePlaylist:Lkotlin/jvm/functions/Function2;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public final invoke(Landroidx/compose/ui/input/pointer/PointerInputScope;Lkotlin/coroutines/Continuation;)Ljava/lang/Object;
    .registers 16
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Landroidx/compose/ui/input/pointer/PointerInputScope;",
            "Lkotlin/coroutines/Continuation<",
            "-",
            "Lkotlin/Unit;",
            ">;)",
            "Ljava/lang/Object;"
        }
    .end annotation

    .line 1522
    new-instance v0, Lcom/example/musicplayer/MainActivityKt$PlaylistList$1$1$2$3$1$1$1;

    iget v1, p0, Lcom/example/musicplayer/MainActivityKt$PlaylistList$1$1$2$3$1$1;->$index:I

    iget-object v2, p0, Lcom/example/musicplayer/MainActivityKt$PlaylistList$1$1$2$3$1$1;->$draggingIndex$delegate:Landroidx/compose/runtime/MutableState;

    invoke-direct {v0, v1, v2}, Lcom/example/musicplayer/MainActivityKt$PlaylistList$1$1$2$3$1$1$1;-><init>(ILandroidx/compose/runtime/MutableState;)V

    move-object v4, v0

    check-cast v4, Lkotlin/jvm/functions/Function1;

    new-instance v0, Lcom/example/musicplayer/MainActivityKt$PlaylistList$1$1$2$3$1$1$2;

    iget-object v1, p0, Lcom/example/musicplayer/MainActivityKt$PlaylistList$1$1$2$3$1$1;->$draggingIndex$delegate:Landroidx/compose/runtime/MutableState;

    iget-object v2, p0, Lcom/example/musicplayer/MainActivityKt$PlaylistList$1$1$2$3$1$1;->$dragOffset$delegate:Landroidx/compose/runtime/MutableFloatState;

    invoke-direct {v0, v1, v2}, Lcom/example/musicplayer/MainActivityKt$PlaylistList$1$1$2$3$1$1$2;-><init>(Landroidx/compose/runtime/MutableState;Landroidx/compose/runtime/MutableFloatState;)V

    move-object v5, v0

    check-cast v5, Lkotlin/jvm/functions/Function0;

    new-instance v0, Lcom/example/musicplayer/MainActivityKt$PlaylistList$1$1$2$3$1$1$3;

    iget-object v1, p0, Lcom/example/musicplayer/MainActivityKt$PlaylistList$1$1$2$3$1$1;->$draggingIndex$delegate:Landroidx/compose/runtime/MutableState;

    iget-object v2, p0, Lcom/example/musicplayer/MainActivityKt$PlaylistList$1$1$2$3$1$1;->$dragOffset$delegate:Landroidx/compose/runtime/MutableFloatState;

    invoke-direct {v0, v1, v2}, Lcom/example/musicplayer/MainActivityKt$PlaylistList$1$1$2$3$1$1$3;-><init>(Landroidx/compose/runtime/MutableState;Landroidx/compose/runtime/MutableFloatState;)V

    move-object v6, v0

    check-cast v6, Lkotlin/jvm/functions/Function0;

    new-instance v7, Lcom/example/musicplayer/MainActivityKt$PlaylistList$1$1$2$3$1$1$4;

    iget v8, p0, Lcom/example/musicplayer/MainActivityKt$PlaylistList$1$1$2$3$1$1;->$rowHeightPx:F

    iget-object v9, p0, Lcom/example/musicplayer/MainActivityKt$PlaylistList$1$1$2$3$1$1;->$playlists:Ljava/util/List;

    iget-object v10, p0, Lcom/example/musicplayer/MainActivityKt$PlaylistList$1$1$2$3$1$1;->$onMovePlaylist:Lkotlin/jvm/functions/Function2;

    iget-object v11, p0, Lcom/example/musicplayer/MainActivityKt$PlaylistList$1$1$2$3$1$1;->$dragOffset$delegate:Landroidx/compose/runtime/MutableFloatState;

    iget-object v12, p0, Lcom/example/musicplayer/MainActivityKt$PlaylistList$1$1$2$3$1$1;->$draggingIndex$delegate:Landroidx/compose/runtime/MutableState;

    invoke-direct/range {v7 .. v12}, Lcom/example/musicplayer/MainActivityKt$PlaylistList$1$1$2$3$1$1$4;-><init>(FLjava/util/List;Lkotlin/jvm/functions/Function2;Landroidx/compose/runtime/MutableFloatState;Landroidx/compose/runtime/MutableState;)V

    check-cast v7, Lkotlin/jvm/functions/Function2;

    move-object v3, p1

    move-object v8, p2

    invoke-static/range {v3 .. v8}, Landroidx/compose/foundation/gestures/DragGestureDetectorKt;->detectDragGesturesAfterLongPress(Landroidx/compose/ui/input/pointer/PointerInputScope;Lkotlin/jvm/functions/Function1;Lkotlin/jvm/functions/Function0;Lkotlin/jvm/functions/Function0;Lkotlin/jvm/functions/Function2;Lkotlin/coroutines/Continuation;)Ljava/lang/Object;

    move-result-object p1

    invoke-static {}, Lkotlin/coroutines/intrinsics/IntrinsicsKt;->getCOROUTINE_SUSPENDED()Ljava/lang/Object;

    move-result-object p2

    if-ne p1, p2, :cond_42

    return-object p1

    :cond_42
    sget-object p1, Lkotlin/Unit;->INSTANCE:Lkotlin/Unit;

    return-object p1
.end method
