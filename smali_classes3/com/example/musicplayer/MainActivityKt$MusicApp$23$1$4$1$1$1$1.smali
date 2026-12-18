.class final Lcom/example/musicplayer/MainActivityKt$MusicApp$23$1$4$1$1$1$1;
.super Ljava/lang/Object;
.source "MainActivity.kt"

# interfaces
.implements Lkotlin/jvm/functions/Function0;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/example/musicplayer/MainActivityKt;->MusicApp(Lcom/example/musicplayer/MusicViewModel;ILandroidx/compose/runtime/Composer;II)V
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
.field final synthetic $isMultiSelectMode$delegate:Landroidx/compose/runtime/MutableState;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Landroidx/compose/runtime/MutableState<",
            "Ljava/lang/Boolean;",
            ">;"
        }
    .end annotation
.end field

.field final synthetic $playlist:Lcom/example/musicplayer/Playlist;

.field final synthetic $selectedSongIds:Landroidx/compose/runtime/snapshots/SnapshotStateList;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Landroidx/compose/runtime/snapshots/SnapshotStateList<",
            "Ljava/lang/Long;",
            ">;"
        }
    .end annotation
.end field

.field final synthetic $showAddToPlaylistDialog$delegate:Landroidx/compose/runtime/MutableState;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Landroidx/compose/runtime/MutableState<",
            "Ljava/util/List<",
            "Ljava/lang/Long;",
            ">;>;"
        }
    .end annotation
.end field

.field final synthetic $viewModel:Lcom/example/musicplayer/MusicViewModel;


# direct methods
.method constructor <init>(Lcom/example/musicplayer/MusicViewModel;Lcom/example/musicplayer/Playlist;Landroidx/compose/runtime/snapshots/SnapshotStateList;Landroidx/compose/runtime/MutableState;Landroidx/compose/runtime/MutableState;)V
    .registers 6
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Lcom/example/musicplayer/MusicViewModel;",
            "Lcom/example/musicplayer/Playlist;",
            "Landroidx/compose/runtime/snapshots/SnapshotStateList<",
            "Ljava/lang/Long;",
            ">;",
            "Landroidx/compose/runtime/MutableState<",
            "Ljava/util/List<",
            "Ljava/lang/Long;",
            ">;>;",
            "Landroidx/compose/runtime/MutableState<",
            "Ljava/lang/Boolean;",
            ">;)V"
        }
    .end annotation

    iput-object p1, p0, Lcom/example/musicplayer/MainActivityKt$MusicApp$23$1$4$1$1$1$1;->$viewModel:Lcom/example/musicplayer/MusicViewModel;

    iput-object p2, p0, Lcom/example/musicplayer/MainActivityKt$MusicApp$23$1$4$1$1$1$1;->$playlist:Lcom/example/musicplayer/Playlist;

    iput-object p3, p0, Lcom/example/musicplayer/MainActivityKt$MusicApp$23$1$4$1$1$1$1;->$selectedSongIds:Landroidx/compose/runtime/snapshots/SnapshotStateList;

    iput-object p4, p0, Lcom/example/musicplayer/MainActivityKt$MusicApp$23$1$4$1$1$1$1;->$showAddToPlaylistDialog$delegate:Landroidx/compose/runtime/MutableState;

    iput-object p5, p0, Lcom/example/musicplayer/MainActivityKt$MusicApp$23$1$4$1$1$1$1;->$isMultiSelectMode$delegate:Landroidx/compose/runtime/MutableState;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public bridge synthetic invoke()Ljava/lang/Object;
    .registers 2

    .line 375
    invoke-virtual {p0}, Lcom/example/musicplayer/MainActivityKt$MusicApp$23$1$4$1$1$1$1;->invoke()V

    sget-object v0, Lkotlin/Unit;->INSTANCE:Lkotlin/Unit;

    return-object v0
.end method

.method public final invoke()V
    .registers 4

    .line 376
    iget-object v0, p0, Lcom/example/musicplayer/MainActivityKt$MusicApp$23$1$4$1$1$1$1;->$viewModel:Lcom/example/musicplayer/MusicViewModel;

    iget-object v1, p0, Lcom/example/musicplayer/MainActivityKt$MusicApp$23$1$4$1$1$1$1;->$playlist:Lcom/example/musicplayer/Playlist;

    invoke-virtual {v1}, Lcom/example/musicplayer/Playlist;->getName()Ljava/lang/String;

    move-result-object v1

    iget-object v2, p0, Lcom/example/musicplayer/MainActivityKt$MusicApp$23$1$4$1$1$1$1;->$showAddToPlaylistDialog$delegate:Landroidx/compose/runtime/MutableState;

    # invokes: Lcom/example/musicplayer/MainActivityKt;->MusicApp$lambda$80(Landroidx/compose/runtime/MutableState;)Ljava/util/List;
    invoke-static {v2}, Lcom/example/musicplayer/MainActivityKt;->access$MusicApp$lambda$80(Landroidx/compose/runtime/MutableState;)Ljava/util/List;

    move-result-object v2

    invoke-static {v2}, Lkotlin/jvm/internal/Intrinsics;->checkNotNull(Ljava/lang/Object;)V

    invoke-virtual {v0, v1, v2}, Lcom/example/musicplayer/MusicViewModel;->addSongsToPlaylist(Ljava/lang/String;Ljava/util/List;)V

    .line 377
    iget-object v0, p0, Lcom/example/musicplayer/MainActivityKt$MusicApp$23$1$4$1$1$1$1;->$showAddToPlaylistDialog$delegate:Landroidx/compose/runtime/MutableState;

    const/4 v1, 0x0

    # invokes: Lcom/example/musicplayer/MainActivityKt;->MusicApp$lambda$81(Landroidx/compose/runtime/MutableState;Ljava/util/List;)V
    invoke-static {v0, v1}, Lcom/example/musicplayer/MainActivityKt;->access$MusicApp$lambda$81(Landroidx/compose/runtime/MutableState;Ljava/util/List;)V

    iget-object v0, p0, Lcom/example/musicplayer/MainActivityKt$MusicApp$23$1$4$1$1$1$1;->$isMultiSelectMode$delegate:Landroidx/compose/runtime/MutableState;

    const/4 v1, 0x0

    # invokes: Lcom/example/musicplayer/MainActivityKt;->MusicApp$lambda$71(Landroidx/compose/runtime/MutableState;Z)V
    invoke-static {v0, v1}, Lcom/example/musicplayer/MainActivityKt;->access$MusicApp$lambda$71(Landroidx/compose/runtime/MutableState;Z)V

    iget-object v0, p0, Lcom/example/musicplayer/MainActivityKt$MusicApp$23$1$4$1$1$1$1;->$selectedSongIds:Landroidx/compose/runtime/snapshots/SnapshotStateList;

    invoke-virtual {v0}, Landroidx/compose/runtime/snapshots/SnapshotStateList;->clear()V

    return-void
.end method
