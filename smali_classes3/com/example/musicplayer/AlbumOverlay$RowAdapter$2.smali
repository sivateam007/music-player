.class Lcom/example/musicplayer/AlbumOverlay$RowAdapter$2;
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

    .line 1038
    iput-object p1, p0, Lcom/example/musicplayer/AlbumOverlay$RowAdapter$2;->this$1:Lcom/example/musicplayer/AlbumOverlay$RowAdapter;

    iput-object p2, p0, Lcom/example/musicplayer/AlbumOverlay$RowAdapter$2;->val$t:Lcom/example/musicplayer/AlbumOverlay$Track;

    iput-wide p3, p0, Lcom/example/musicplayer/AlbumOverlay$RowAdapter$2;->val$startAt:J

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public onClick(Landroid/view/View;)V
    .registers 6

    .line 1041
    iget-object p1, p0, Lcom/example/musicplayer/AlbumOverlay$RowAdapter$2;->this$1:Lcom/example/musicplayer/AlbumOverlay$RowAdapter;

    iget-object v0, p0, Lcom/example/musicplayer/AlbumOverlay$RowAdapter$2;->val$t:Lcom/example/musicplayer/AlbumOverlay$Track;

    iget-wide v0, v0, Lcom/example/musicplayer/AlbumOverlay$Track;->id:J

    iget-wide v2, p0, Lcom/example/musicplayer/AlbumOverlay$RowAdapter$2;->val$startAt:J

    # invokes: Lcom/example/musicplayer/AlbumOverlay$RowAdapter;->confirmRemoveBookmark(JJ)V
    invoke-static {p1, v0, v1, v2, v3}, Lcom/example/musicplayer/AlbumOverlay$RowAdapter;->access$3400(Lcom/example/musicplayer/AlbumOverlay$RowAdapter;JJ)V

    return-void
.end method
