.class final Lcom/example/musicplayer/MainActivityKt$MusicApp$29$1$1$1$1$1$1;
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
.field final synthetic $folderPath:Ljava/lang/String;

.field final synthetic $selectedPlaylist:Lcom/example/musicplayer/Playlist;

.field final synthetic $showFolderPickerByPlaylist$delegate:Landroidx/compose/runtime/MutableState;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Landroidx/compose/runtime/MutableState<",
            "Ljava/lang/Boolean;",
            ">;"
        }
    .end annotation
.end field

.field final synthetic $viewModel:Lcom/example/musicplayer/MusicViewModel;


# direct methods
.method constructor <init>(Lcom/example/musicplayer/MusicViewModel;Lcom/example/musicplayer/Playlist;Ljava/lang/String;Landroidx/compose/runtime/MutableState;)V
    .registers 5
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Lcom/example/musicplayer/MusicViewModel;",
            "Lcom/example/musicplayer/Playlist;",
            "Ljava/lang/String;",
            "Landroidx/compose/runtime/MutableState<",
            "Ljava/lang/Boolean;",
            ">;)V"
        }
    .end annotation

    iput-object p1, p0, Lcom/example/musicplayer/MainActivityKt$MusicApp$29$1$1$1$1$1$1;->$viewModel:Lcom/example/musicplayer/MusicViewModel;

    iput-object p2, p0, Lcom/example/musicplayer/MainActivityKt$MusicApp$29$1$1$1$1$1$1;->$selectedPlaylist:Lcom/example/musicplayer/Playlist;

    iput-object p3, p0, Lcom/example/musicplayer/MainActivityKt$MusicApp$29$1$1$1$1$1$1;->$folderPath:Ljava/lang/String;

    iput-object p4, p0, Lcom/example/musicplayer/MainActivityKt$MusicApp$29$1$1$1$1$1$1;->$showFolderPickerByPlaylist$delegate:Landroidx/compose/runtime/MutableState;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public bridge synthetic invoke()Ljava/lang/Object;
    .registers 2

    .line 436
    invoke-virtual {p0}, Lcom/example/musicplayer/MainActivityKt$MusicApp$29$1$1$1$1$1$1;->invoke()V

    sget-object v0, Lkotlin/Unit;->INSTANCE:Lkotlin/Unit;

    return-object v0
.end method

.method public final invoke()V
    .registers 4

    .line 437
    iget-object v0, p0, Lcom/example/musicplayer/MainActivityKt$MusicApp$29$1$1$1$1$1$1;->$viewModel:Lcom/example/musicplayer/MusicViewModel;

    iget-object v1, p0, Lcom/example/musicplayer/MainActivityKt$MusicApp$29$1$1$1$1$1$1;->$selectedPlaylist:Lcom/example/musicplayer/Playlist;

    invoke-virtual {v1}, Lcom/example/musicplayer/Playlist;->getName()Ljava/lang/String;

    move-result-object v1

    iget-object v2, p0, Lcom/example/musicplayer/MainActivityKt$MusicApp$29$1$1$1$1$1$1;->$folderPath:Ljava/lang/String;

    invoke-virtual {v0, v1, v2}, Lcom/example/musicplayer/MusicViewModel;->bindPlaylistToFolder(Ljava/lang/String;Ljava/lang/String;)V

    .line 438
    iget-object v0, p0, Lcom/example/musicplayer/MainActivityKt$MusicApp$29$1$1$1$1$1$1;->$showFolderPickerByPlaylist$delegate:Landroidx/compose/runtime/MutableState;

    const/4 v1, 0x0

    # invokes: Lcom/example/musicplayer/MainActivityKt;->MusicApp$lambda$78(Landroidx/compose/runtime/MutableState;Z)V
    invoke-static {v0, v1}, Lcom/example/musicplayer/MainActivityKt;->access$MusicApp$lambda$78(Landroidx/compose/runtime/MutableState;Z)V

    return-void
.end method
