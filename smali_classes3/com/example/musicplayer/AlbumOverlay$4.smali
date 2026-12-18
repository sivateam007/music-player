.class Lcom/example/musicplayer/AlbumOverlay$4;
.super Ljava/lang/Object;
.source "AlbumOverlay.java"

# interfaces
.implements Landroid/view/View$OnClickListener;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/example/musicplayer/AlbumOverlay;->buildUi()V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic this$0:Lcom/example/musicplayer/AlbumOverlay;


# direct methods
.method constructor <init>(Lcom/example/musicplayer/AlbumOverlay;)V
    .registers 2

    .line 354
    iput-object p1, p0, Lcom/example/musicplayer/AlbumOverlay$4;->this$0:Lcom/example/musicplayer/AlbumOverlay;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public onClick(Landroid/view/View;)V
    .registers 2

    .line 357
    iget-object p1, p0, Lcom/example/musicplayer/AlbumOverlay$4;->this$0:Lcom/example/musicplayer/AlbumOverlay;

    # invokes: Lcom/example/musicplayer/AlbumOverlay;->showTabSettings()V
    invoke-static {p1}, Lcom/example/musicplayer/AlbumOverlay;->access$700(Lcom/example/musicplayer/AlbumOverlay;)V

    return-void
.end method
