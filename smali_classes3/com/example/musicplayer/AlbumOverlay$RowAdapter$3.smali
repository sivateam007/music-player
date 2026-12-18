.class Lcom/example/musicplayer/AlbumOverlay$RowAdapter$3;
.super Ljava/lang/Object;
.source "AlbumOverlay.java"

# interfaces
.implements Landroid/view/View$OnClickListener;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/example/musicplayer/AlbumOverlay$RowAdapter;->bookmarkRow(I)Landroid/widget/LinearLayout;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic this$1:Lcom/example/musicplayer/AlbumOverlay$RowAdapter;

.field final synthetic val$startAt:J

.field final synthetic val$t:Lcom/example/musicplayer/AlbumOverlay$Track;


# direct methods
.method constructor <init>(Lcom/example/musicplayer/AlbumOverlay$RowAdapter;Lcom/example/musicplayer/AlbumOverlay$Track;J)V
    .registers 5
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()V"
        }
    .end annotation

    .line 1046
    iput-object p1, p0, Lcom/example/musicplayer/AlbumOverlay$RowAdapter$3;->this$1:Lcom/example/musicplayer/AlbumOverlay$RowAdapter;

    iput-object p2, p0, Lcom/example/musicplayer/AlbumOverlay$RowAdapter$3;->val$t:Lcom/example/musicplayer/AlbumOverlay$Track;

    iput-wide p3, p0, Lcom/example/musicplayer/AlbumOverlay$RowAdapter$3;->val$startAt:J

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public onClick(Landroid/view/View;)V
    .registers 6

    .line 1049
    new-instance p1, Ljava/util/ArrayList;

    invoke-direct {p1}, Ljava/util/ArrayList;-><init>()V

    .line 1050
    iget-object v0, p0, Lcom/example/musicplayer/AlbumOverlay$RowAdapter$3;->val$t:Lcom/example/musicplayer/AlbumOverlay$Track;

    invoke-interface {p1, v0}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    .line 1051
    iget-object v0, p0, Lcom/example/musicplayer/AlbumOverlay$RowAdapter$3;->this$1:Lcom/example/musicplayer/AlbumOverlay$RowAdapter;

    iget-object v0, v0, Lcom/example/musicplayer/AlbumOverlay$RowAdapter;->this$0:Lcom/example/musicplayer/AlbumOverlay;

    invoke-virtual {v0}, Lcom/example/musicplayer/AlbumOverlay;->getContext()Landroid/content/Context;

    move-result-object v0

    const/4 v1, 0x0

    iget-wide v2, p0, Lcom/example/musicplayer/AlbumOverlay$RowAdapter$3;->val$startAt:J

    invoke-static {v0, p1, v1, v2, v3}, Lcom/example/musicplayer/AlbumBridge;->play(Landroid/content/Context;Ljava/util/List;IJ)V

    return-void
.end method
