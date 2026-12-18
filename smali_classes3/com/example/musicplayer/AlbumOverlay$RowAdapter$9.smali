.class Lcom/example/musicplayer/AlbumOverlay$RowAdapter$9;
.super Ljava/lang/Object;
.source "AlbumOverlay.java"

# interfaces
.implements Landroid/view/View$OnClickListener;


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

    .line 1258
    iput-object p1, p0, Lcom/example/musicplayer/AlbumOverlay$RowAdapter$9;->this$1:Lcom/example/musicplayer/AlbumOverlay$RowAdapter;

    iput-object p2, p0, Lcom/example/musicplayer/AlbumOverlay$RowAdapter$9;->val$target:Lcom/example/musicplayer/AlbumOverlay$Folder;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public onClick(Landroid/view/View;)V
    .registers 3

    .line 1261
    iget-object p1, p0, Lcom/example/musicplayer/AlbumOverlay$RowAdapter$9;->this$1:Lcom/example/musicplayer/AlbumOverlay$RowAdapter;

    iget-object p1, p1, Lcom/example/musicplayer/AlbumOverlay$RowAdapter;->this$0:Lcom/example/musicplayer/AlbumOverlay;

    iget-object v0, p0, Lcom/example/musicplayer/AlbumOverlay$RowAdapter$9;->val$target:Lcom/example/musicplayer/AlbumOverlay$Folder;

    # invokes: Lcom/example/musicplayer/AlbumOverlay;->showFolder(Lcom/example/musicplayer/AlbumOverlay$Folder;)V
    invoke-static {p1, v0}, Lcom/example/musicplayer/AlbumOverlay;->access$4200(Lcom/example/musicplayer/AlbumOverlay;Lcom/example/musicplayer/AlbumOverlay$Folder;)V

    return-void
.end method
