.class Lcom/example/musicplayer/AlbumOverlay$RowAdapter$10;
.super Ljava/lang/Object;
.source "AlbumOverlay.java"

# interfaces
.implements Landroid/view/View$OnLongClickListener;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/example/musicplayer/AlbumOverlay$RowAdapter;->folderRow(I)Landroid/widget/LinearLayout;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic this$1:Lcom/example/musicplayer/AlbumOverlay$RowAdapter;

.field final synthetic val$target:Lcom/example/musicplayer/AlbumOverlay$Folder;


# direct methods
.method constructor <init>(Lcom/example/musicplayer/AlbumOverlay$RowAdapter;Lcom/example/musicplayer/AlbumOverlay$Folder;)V
    .registers 3
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()V"
        }
    .end annotation

    .line 1264
    iput-object p1, p0, Lcom/example/musicplayer/AlbumOverlay$RowAdapter$10;->this$1:Lcom/example/musicplayer/AlbumOverlay$RowAdapter;

    iput-object p2, p0, Lcom/example/musicplayer/AlbumOverlay$RowAdapter$10;->val$target:Lcom/example/musicplayer/AlbumOverlay$Folder;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public onLongClick(Landroid/view/View;)Z
    .registers 4

    .line 1267
    iget-object p1, p0, Lcom/example/musicplayer/AlbumOverlay$RowAdapter$10;->this$1:Lcom/example/musicplayer/AlbumOverlay$RowAdapter;

    iget-object p1, p1, Lcom/example/musicplayer/AlbumOverlay$RowAdapter;->this$0:Lcom/example/musicplayer/AlbumOverlay;

    invoke-virtual {p1}, Lcom/example/musicplayer/AlbumOverlay;->getContext()Landroid/content/Context;

    move-result-object p1

    iget-object v0, p0, Lcom/example/musicplayer/AlbumOverlay$RowAdapter$10;->val$target:Lcom/example/musicplayer/AlbumOverlay$Folder;

    iget-object v0, v0, Lcom/example/musicplayer/AlbumOverlay$Folder;->tracks:Ljava/util/List;

    const/4 v1, 0x0

    invoke-static {p1, v0, v1}, Lcom/example/musicplayer/AlbumBridge;->play(Landroid/content/Context;Ljava/util/List;I)V

    const/4 p1, 0x1

    return p1
.end method
