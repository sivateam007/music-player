.class Lcom/example/musicplayer/AlbumOverlay$RowAdapter$4;
.super Ljava/lang/Object;
.source "AlbumOverlay.java"

# interfaces
.implements Landroid/content/DialogInterface$OnClickListener;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/example/musicplayer/AlbumOverlay$RowAdapter;->confirmRemoveBookmark(JJ)V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic this$1:Lcom/example/musicplayer/AlbumOverlay$RowAdapter;

.field final synthetic val$position:J

.field final synthetic val$songId:J


# direct methods
.method constructor <init>(Lcom/example/musicplayer/AlbumOverlay$RowAdapter;JJ)V
    .registers 6
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()V"
        }
    .end annotation

    .line 1060
    iput-object p1, p0, Lcom/example/musicplayer/AlbumOverlay$RowAdapter$4;->this$1:Lcom/example/musicplayer/AlbumOverlay$RowAdapter;

    iput-wide p2, p0, Lcom/example/musicplayer/AlbumOverlay$RowAdapter$4;->val$songId:J

    iput-wide p4, p0, Lcom/example/musicplayer/AlbumOverlay$RowAdapter$4;->val$position:J

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public onClick(Landroid/content/DialogInterface;I)V
    .registers 7

    .line 1063
    iget-object p1, p0, Lcom/example/musicplayer/AlbumOverlay$RowAdapter$4;->this$1:Lcom/example/musicplayer/AlbumOverlay$RowAdapter;

    iget-wide v0, p0, Lcom/example/musicplayer/AlbumOverlay$RowAdapter$4;->val$songId:J

    iget-wide v2, p0, Lcom/example/musicplayer/AlbumOverlay$RowAdapter$4;->val$position:J

    # invokes: Lcom/example/musicplayer/AlbumOverlay$RowAdapter;->removeBookmark(JJ)V
    invoke-static {p1, v0, v1, v2, v3}, Lcom/example/musicplayer/AlbumOverlay$RowAdapter;->access$3500(Lcom/example/musicplayer/AlbumOverlay$RowAdapter;JJ)V

    return-void
.end method
