.class final Lcom/example/musicplayer/MainActivityKt$PlaylistList$1$1$2$1$1;
.super Ljava/lang/Object;
.source "MainActivity.kt"

# interfaces
.implements Lkotlin/jvm/functions/Function0;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/example/musicplayer/MainActivityKt;->PlaylistList(Ljava/util/List;IZLjava/util/List;Lkotlin/jvm/functions/Function1;Lkotlin/jvm/functions/Function1;Lkotlin/jvm/functions/Function1;Lkotlin/jvm/functions/Function2;Lkotlin/jvm/functions/Function0;Landroidx/compose/runtime/Composer;I)V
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
.field final synthetic $isSelectMode:Z

.field final synthetic $onPlaylistLongClick:Lkotlin/jvm/functions/Function1;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Lkotlin/jvm/functions/Function1<",
            "Lcom/example/musicplayer/Playlist;",
            "Lkotlin/Unit;",
            ">;"
        }
    .end annotation
.end field

.field final synthetic $playlist:Lcom/example/musicplayer/Playlist;


# direct methods
.method constructor <init>(ZLkotlin/jvm/functions/Function1;Lcom/example/musicplayer/Playlist;)V
    .registers 4
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(Z",
            "Lkotlin/jvm/functions/Function1<",
            "-",
            "Lcom/example/musicplayer/Playlist;",
            "Lkotlin/Unit;",
            ">;",
            "Lcom/example/musicplayer/Playlist;",
            ")V"
        }
    .end annotation

    iput-boolean p1, p0, Lcom/example/musicplayer/MainActivityKt$PlaylistList$1$1$2$1$1;->$isSelectMode:Z

    iput-object p2, p0, Lcom/example/musicplayer/MainActivityKt$PlaylistList$1$1$2$1$1;->$onPlaylistLongClick:Lkotlin/jvm/functions/Function1;

    iput-object p3, p0, Lcom/example/musicplayer/MainActivityKt$PlaylistList$1$1$2$1$1;->$playlist:Lcom/example/musicplayer/Playlist;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public bridge synthetic invoke()Ljava/lang/Object;
    .registers 2

    .line 1511
    invoke-virtual {p0}, Lcom/example/musicplayer/MainActivityKt$PlaylistList$1$1$2$1$1;->invoke()V

    sget-object v0, Lkotlin/Unit;->INSTANCE:Lkotlin/Unit;

    return-object v0
.end method

.method public final invoke()V
    .registers 3

    .line 1511
    iget-boolean v0, p0, Lcom/example/musicplayer/MainActivityKt$PlaylistList$1$1$2$1$1;->$isSelectMode:Z

    if-nez v0, :cond_b

    iget-object v0, p0, Lcom/example/musicplayer/MainActivityKt$PlaylistList$1$1$2$1$1;->$onPlaylistLongClick:Lkotlin/jvm/functions/Function1;

    iget-object v1, p0, Lcom/example/musicplayer/MainActivityKt$PlaylistList$1$1$2$1$1;->$playlist:Lcom/example/musicplayer/Playlist;

    invoke-interface {v0, v1}, Lkotlin/jvm/functions/Function1;->invoke(Ljava/lang/Object;)Ljava/lang/Object;

    :cond_b
    return-void
.end method
