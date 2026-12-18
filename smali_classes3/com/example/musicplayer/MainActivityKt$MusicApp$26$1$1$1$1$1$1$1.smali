.class final Lcom/example/musicplayer/MainActivityKt$MusicApp$26$1$1$1$1$1$1$1;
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
.field final synthetic $uriString:Ljava/lang/String;

.field final synthetic $viewModel:Lcom/example/musicplayer/MusicViewModel;


# direct methods
.method constructor <init>(Lcom/example/musicplayer/MusicViewModel;Ljava/lang/String;)V
    .registers 3

    iput-object p1, p0, Lcom/example/musicplayer/MainActivityKt$MusicApp$26$1$1$1$1$1$1$1;->$viewModel:Lcom/example/musicplayer/MusicViewModel;

    iput-object p2, p0, Lcom/example/musicplayer/MainActivityKt$MusicApp$26$1$1$1$1$1$1$1;->$uriString:Ljava/lang/String;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public bridge synthetic invoke()Ljava/lang/Object;
    .registers 2

    .line 403
    invoke-virtual {p0}, Lcom/example/musicplayer/MainActivityKt$MusicApp$26$1$1$1$1$1$1$1;->invoke()V

    sget-object v0, Lkotlin/Unit;->INSTANCE:Lkotlin/Unit;

    return-object v0
.end method

.method public final invoke()V
    .registers 3

    .line 403
    iget-object v0, p0, Lcom/example/musicplayer/MainActivityKt$MusicApp$26$1$1$1$1$1$1$1;->$viewModel:Lcom/example/musicplayer/MusicViewModel;

    iget-object v1, p0, Lcom/example/musicplayer/MainActivityKt$MusicApp$26$1$1$1$1$1$1$1;->$uriString:Ljava/lang/String;

    invoke-virtual {v0, v1}, Lcom/example/musicplayer/MusicViewModel;->removeFolderUri(Ljava/lang/String;)V

    return-void
.end method
