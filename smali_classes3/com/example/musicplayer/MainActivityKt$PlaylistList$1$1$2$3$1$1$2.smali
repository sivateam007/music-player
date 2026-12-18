.class final Lcom/example/musicplayer/MainActivityKt$PlaylistList$1$1$2$3$1$1$2;
.super Ljava/lang/Object;
.source "MainActivity.kt"

# interfaces
.implements Lkotlin/jvm/functions/Function0;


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
        "Lkotlin/jvm/functions/Function0<",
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


# direct methods
.method constructor <init>(Landroidx/compose/runtime/MutableState;Landroidx/compose/runtime/MutableFloatState;)V
    .registers 3
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Landroidx/compose/runtime/MutableState<",
            "Ljava/lang/Integer;",
            ">;",
            "Landroidx/compose/runtime/MutableFloatState;",
            ")V"
        }
    .end annotation

    iput-object p1, p0, Lcom/example/musicplayer/MainActivityKt$PlaylistList$1$1$2$3$1$1$2;->$draggingIndex$delegate:Landroidx/compose/runtime/MutableState;

    iput-object p2, p0, Lcom/example/musicplayer/MainActivityKt$PlaylistList$1$1$2$3$1$1$2;->$dragOffset$delegate:Landroidx/compose/runtime/MutableFloatState;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public bridge synthetic invoke()Ljava/lang/Object;
    .registers 2

    .line 1522
    invoke-virtual {p0}, Lcom/example/musicplayer/MainActivityKt$PlaylistList$1$1$2$3$1$1$2;->invoke()V

    sget-object v0, Lkotlin/Unit;->INSTANCE:Lkotlin/Unit;

    return-object v0
.end method

.method public final invoke()V
    .registers 3

    .line 1535
    iget-object v0, p0, Lcom/example/musicplayer/MainActivityKt$PlaylistList$1$1$2$3$1$1$2;->$draggingIndex$delegate:Landroidx/compose/runtime/MutableState;

    const/4 v1, 0x0

    # invokes: Lcom/example/musicplayer/MainActivityKt;->PlaylistList$lambda$704(Landroidx/compose/runtime/MutableState;Ljava/lang/Integer;)V
    invoke-static {v0, v1}, Lcom/example/musicplayer/MainActivityKt;->access$PlaylistList$lambda$704(Landroidx/compose/runtime/MutableState;Ljava/lang/Integer;)V

    iget-object v0, p0, Lcom/example/musicplayer/MainActivityKt$PlaylistList$1$1$2$3$1$1$2;->$dragOffset$delegate:Landroidx/compose/runtime/MutableFloatState;

    const/4 v1, 0x0

    # invokes: Lcom/example/musicplayer/MainActivityKt;->PlaylistList$lambda$707(Landroidx/compose/runtime/MutableFloatState;F)V
    invoke-static {v0, v1}, Lcom/example/musicplayer/MainActivityKt;->access$PlaylistList$lambda$707(Landroidx/compose/runtime/MutableFloatState;F)V

    return-void
.end method
