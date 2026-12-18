.class Lcom/example/musicplayer/AlbumOverlay$RowAdapter$7;
.super Ljava/lang/Object;
.source "AlbumOverlay.java"

# interfaces
.implements Landroid/view/View$OnClickListener;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/example/musicplayer/AlbumOverlay$RowAdapter;->artistRow(I)Landroid/widget/LinearLayout;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic this$1:Lcom/example/musicplayer/AlbumOverlay$RowAdapter;

.field final synthetic val$target:Lcom/example/musicplayer/AlbumOverlay$Artist;


# direct methods
.method constructor <init>(Lcom/example/musicplayer/AlbumOverlay$RowAdapter;Lcom/example/musicplayer/AlbumOverlay$Artist;)V
    .registers 3
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()V"
        }
    .end annotation

    .line 1207
    iput-object p1, p0, Lcom/example/musicplayer/AlbumOverlay$RowAdapter$7;->this$1:Lcom/example/musicplayer/AlbumOverlay$RowAdapter;

    iput-object p2, p0, Lcom/example/musicplayer/AlbumOverlay$RowAdapter$7;->val$target:Lcom/example/musicplayer/AlbumOverlay$Artist;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public onClick(Landroid/view/View;)V
    .registers 3

    .line 1210
    iget-object p1, p0, Lcom/example/musicplayer/AlbumOverlay$RowAdapter$7;->this$1:Lcom/example/musicplayer/AlbumOverlay$RowAdapter;

    iget-object p1, p1, Lcom/example/musicplayer/AlbumOverlay$RowAdapter;->this$0:Lcom/example/musicplayer/AlbumOverlay;

    iget-object v0, p0, Lcom/example/musicplayer/AlbumOverlay$RowAdapter$7;->val$target:Lcom/example/musicplayer/AlbumOverlay$Artist;

    # invokes: Lcom/example/musicplayer/AlbumOverlay;->showArtist(Lcom/example/musicplayer/AlbumOverlay$Artist;)V
    invoke-static {p1, v0}, Lcom/example/musicplayer/AlbumOverlay;->access$4000(Lcom/example/musicplayer/AlbumOverlay;Lcom/example/musicplayer/AlbumOverlay$Artist;)V

    return-void
.end method
