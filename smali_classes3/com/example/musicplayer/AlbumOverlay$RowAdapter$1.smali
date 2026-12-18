.class Lcom/example/musicplayer/AlbumOverlay$RowAdapter$1;
.super Ljava/lang/Object;
.source "AlbumOverlay.java"

# interfaces
.implements Landroid/view/View$OnClickListener;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/example/musicplayer/AlbumOverlay$RowAdapter;->getView(ILandroid/view/View;Landroid/view/ViewGroup;)Landroid/view/View;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic this$1:Lcom/example/musicplayer/AlbumOverlay$RowAdapter;

.field final synthetic val$index:I

.field final synthetic val$playList:Ljava/util/List;


# direct methods
.method constructor <init>(Lcom/example/musicplayer/AlbumOverlay$RowAdapter;Ljava/util/List;I)V
    .registers 4
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()V"
        }
    .end annotation

    .line 995
    iput-object p1, p0, Lcom/example/musicplayer/AlbumOverlay$RowAdapter$1;->this$1:Lcom/example/musicplayer/AlbumOverlay$RowAdapter;

    iput-object p2, p0, Lcom/example/musicplayer/AlbumOverlay$RowAdapter$1;->val$playList:Ljava/util/List;

    iput p3, p0, Lcom/example/musicplayer/AlbumOverlay$RowAdapter$1;->val$index:I

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public onClick(Landroid/view/View;)V
    .registers 4

    .line 998
    iget-object p1, p0, Lcom/example/musicplayer/AlbumOverlay$RowAdapter$1;->this$1:Lcom/example/musicplayer/AlbumOverlay$RowAdapter;

    iget-object p1, p1, Lcom/example/musicplayer/AlbumOverlay$RowAdapter;->this$0:Lcom/example/musicplayer/AlbumOverlay;

    invoke-virtual {p1}, Lcom/example/musicplayer/AlbumOverlay;->getContext()Landroid/content/Context;

    move-result-object p1

    iget-object v0, p0, Lcom/example/musicplayer/AlbumOverlay$RowAdapter$1;->val$playList:Ljava/util/List;

    iget v1, p0, Lcom/example/musicplayer/AlbumOverlay$RowAdapter$1;->val$index:I

    invoke-static {p1, v0, v1}, Lcom/example/musicplayer/AlbumBridge;->play(Landroid/content/Context;Ljava/util/List;I)V

    return-void
.end method
