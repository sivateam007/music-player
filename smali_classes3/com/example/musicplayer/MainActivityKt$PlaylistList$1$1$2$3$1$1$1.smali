.class final Lcom/example/musicplayer/MainActivityKt$PlaylistList$1$1$2$3$1$1$1;
.super Ljava/lang/Object;
.source "MainActivity.kt"

# interfaces
.implements Lkotlin/jvm/functions/Function1;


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
        "Lkotlin/jvm/functions/Function1<",
        "Landroidx/compose/ui/geometry/Offset;",
        "Lkotlin/Unit;",
        ">;"
    }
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


# direct methods
.method constructor <init>(ILandroidx/compose/runtime/MutableState;)V
    .registers 3
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(I",
            "Landroidx/compose/runtime/MutableState<",
            "Ljava/lang/Integer;",
            ">;)V"
        }
    .end annotation

    iput p1, p0, Lcom/example/musicplayer/MainActivityKt$PlaylistList$1$1$2$3$1$1$1;->$index:I

    iput-object p2, p0, Lcom/example/musicplayer/MainActivityKt$PlaylistList$1$1$2$3$1$1$1;->$draggingIndex$delegate:Landroidx/compose/runtime/MutableState;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public bridge synthetic invoke(Ljava/lang/Object;)Ljava/lang/Object;
    .registers 4

    .line 1522
    check-cast p1, Landroidx/compose/ui/geometry/Offset;

    invoke-virtual {p1}, Landroidx/compose/ui/geometry/Offset;->unbox-impl()J

    move-result-wide v0

    invoke-virtual {p0, v0, v1}, Lcom/example/musicplayer/MainActivityKt$PlaylistList$1$1$2$3$1$1$1;->invoke-k-4lQ0M(J)V

    sget-object p1, Lkotlin/Unit;->INSTANCE:Lkotlin/Unit;

    return-object p1
.end method

.method public final invoke-k-4lQ0M(J)V
    .registers 3

    .line 1523
    iget-object p1, p0, Lcom/example/musicplayer/MainActivityKt$PlaylistList$1$1$2$3$1$1$1;->$draggingIndex$delegate:Landroidx/compose/runtime/MutableState;

    iget p2, p0, Lcom/example/musicplayer/MainActivityKt$PlaylistList$1$1$2$3$1$1$1;->$index:I

    invoke-static {p2}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object p2

    # invokes: Lcom/example/musicplayer/MainActivityKt;->PlaylistList$lambda$704(Landroidx/compose/runtime/MutableState;Ljava/lang/Integer;)V
    invoke-static {p1, p2}, Lcom/example/musicplayer/MainActivityKt;->access$PlaylistList$lambda$704(Landroidx/compose/runtime/MutableState;Ljava/lang/Integer;)V

    return-void
.end method
