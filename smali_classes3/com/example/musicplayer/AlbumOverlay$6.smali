.class Lcom/example/musicplayer/AlbumOverlay$6;
.super Ljava/lang/Object;
.source "AlbumOverlay.java"

# interfaces
.implements Landroid/content/DialogInterface$OnClickListener;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/example/musicplayer/AlbumOverlay;->showTabSettings()V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic this$0:Lcom/example/musicplayer/AlbumOverlay;

.field final synthetic val$checked:[Z


# direct methods
.method constructor <init>(Lcom/example/musicplayer/AlbumOverlay;[Z)V
    .registers 3
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()V"
        }
    .end annotation

    .line 506
    iput-object p1, p0, Lcom/example/musicplayer/AlbumOverlay$6;->this$0:Lcom/example/musicplayer/AlbumOverlay;

    iput-object p2, p0, Lcom/example/musicplayer/AlbumOverlay$6;->val$checked:[Z

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public onClick(Landroid/content/DialogInterface;I)V
    .registers 5

    .line 509
    iget-object p1, p0, Lcom/example/musicplayer/AlbumOverlay$6;->this$0:Lcom/example/musicplayer/AlbumOverlay;

    iget-object p2, p0, Lcom/example/musicplayer/AlbumOverlay$6;->val$checked:[Z

    const/4 v0, 0x0

    aget-boolean p2, p2, v0

    # setter for: Lcom/example/musicplayer/AlbumOverlay;->showAlbumsTab:Z
    invoke-static {p1, p2}, Lcom/example/musicplayer/AlbumOverlay;->access$1002(Lcom/example/musicplayer/AlbumOverlay;Z)Z

    .line 510
    iget-object p1, p0, Lcom/example/musicplayer/AlbumOverlay$6;->this$0:Lcom/example/musicplayer/AlbumOverlay;

    iget-object p2, p0, Lcom/example/musicplayer/AlbumOverlay$6;->val$checked:[Z

    const/4 v0, 0x1

    aget-boolean p2, p2, v0

    # setter for: Lcom/example/musicplayer/AlbumOverlay;->showArtistsTab:Z
    invoke-static {p1, p2}, Lcom/example/musicplayer/AlbumOverlay;->access$1102(Lcom/example/musicplayer/AlbumOverlay;Z)Z

    .line 511
    iget-object p1, p0, Lcom/example/musicplayer/AlbumOverlay$6;->this$0:Lcom/example/musicplayer/AlbumOverlay;

    iget-object p2, p0, Lcom/example/musicplayer/AlbumOverlay$6;->val$checked:[Z

    const/4 v0, 0x2

    aget-boolean p2, p2, v0

    # setter for: Lcom/example/musicplayer/AlbumOverlay;->showFoldersTab:Z
    invoke-static {p1, p2}, Lcom/example/musicplayer/AlbumOverlay;->access$1202(Lcom/example/musicplayer/AlbumOverlay;Z)Z

    .line 512
    iget-object p1, p0, Lcom/example/musicplayer/AlbumOverlay$6;->this$0:Lcom/example/musicplayer/AlbumOverlay;

    iget-object p2, p0, Lcom/example/musicplayer/AlbumOverlay$6;->val$checked:[Z

    const/4 v1, 0x3

    aget-boolean p2, p2, v1

    # setter for: Lcom/example/musicplayer/AlbumOverlay;->showBookmarksTab:Z
    invoke-static {p1, p2}, Lcom/example/musicplayer/AlbumOverlay;->access$1302(Lcom/example/musicplayer/AlbumOverlay;Z)Z

    .line 513
    iget-object p1, p0, Lcom/example/musicplayer/AlbumOverlay$6;->this$0:Lcom/example/musicplayer/AlbumOverlay;

    # invokes: Lcom/example/musicplayer/AlbumOverlay;->saveTabSettings()V
    invoke-static {p1}, Lcom/example/musicplayer/AlbumOverlay;->access$1400(Lcom/example/musicplayer/AlbumOverlay;)V

    .line 514
    iget-object p1, p0, Lcom/example/musicplayer/AlbumOverlay$6;->this$0:Lcom/example/musicplayer/AlbumOverlay;

    # invokes: Lcom/example/musicplayer/AlbumOverlay;->applyTabVisibility()V
    invoke-static {p1}, Lcom/example/musicplayer/AlbumOverlay;->access$1500(Lcom/example/musicplayer/AlbumOverlay;)V

    .line 515
    iget-object p1, p0, Lcom/example/musicplayer/AlbumOverlay$6;->this$0:Lcom/example/musicplayer/AlbumOverlay;

    # getter for: Lcom/example/musicplayer/AlbumOverlay;->mode:I
    invoke-static {p1}, Lcom/example/musicplayer/AlbumOverlay;->access$1600(Lcom/example/musicplayer/AlbumOverlay;)I

    move-result p1

    if-ne p1, v0, :cond_42

    iget-object p1, p0, Lcom/example/musicplayer/AlbumOverlay$6;->this$0:Lcom/example/musicplayer/AlbumOverlay;

    # getter for: Lcom/example/musicplayer/AlbumOverlay;->showBookmarksTab:Z
    invoke-static {p1}, Lcom/example/musicplayer/AlbumOverlay;->access$1300(Lcom/example/musicplayer/AlbumOverlay;)Z

    move-result p1

    if-eqz p1, :cond_73

    :cond_42
    iget-object p1, p0, Lcom/example/musicplayer/AlbumOverlay$6;->this$0:Lcom/example/musicplayer/AlbumOverlay;

    .line 516
    # getter for: Lcom/example/musicplayer/AlbumOverlay;->mode:I
    invoke-static {p1}, Lcom/example/musicplayer/AlbumOverlay;->access$1600(Lcom/example/musicplayer/AlbumOverlay;)I

    move-result p1

    if-ne p1, v1, :cond_52

    iget-object p1, p0, Lcom/example/musicplayer/AlbumOverlay$6;->this$0:Lcom/example/musicplayer/AlbumOverlay;

    # getter for: Lcom/example/musicplayer/AlbumOverlay;->showArtistsTab:Z
    invoke-static {p1}, Lcom/example/musicplayer/AlbumOverlay;->access$1100(Lcom/example/musicplayer/AlbumOverlay;)Z

    move-result p1

    if-eqz p1, :cond_73

    :cond_52
    iget-object p1, p0, Lcom/example/musicplayer/AlbumOverlay$6;->this$0:Lcom/example/musicplayer/AlbumOverlay;

    .line 517
    # getter for: Lcom/example/musicplayer/AlbumOverlay;->mode:I
    invoke-static {p1}, Lcom/example/musicplayer/AlbumOverlay;->access$1600(Lcom/example/musicplayer/AlbumOverlay;)I

    move-result p1

    const/4 p2, 0x4

    if-ne p1, p2, :cond_63

    iget-object p1, p0, Lcom/example/musicplayer/AlbumOverlay$6;->this$0:Lcom/example/musicplayer/AlbumOverlay;

    # getter for: Lcom/example/musicplayer/AlbumOverlay;->showFoldersTab:Z
    invoke-static {p1}, Lcom/example/musicplayer/AlbumOverlay;->access$1200(Lcom/example/musicplayer/AlbumOverlay;)Z

    move-result p1

    if-eqz p1, :cond_73

    :cond_63
    iget-object p1, p0, Lcom/example/musicplayer/AlbumOverlay$6;->this$0:Lcom/example/musicplayer/AlbumOverlay;

    .line 518
    # getter for: Lcom/example/musicplayer/AlbumOverlay;->mode:I
    invoke-static {p1}, Lcom/example/musicplayer/AlbumOverlay;->access$1600(Lcom/example/musicplayer/AlbumOverlay;)I

    move-result p1

    if-nez p1, :cond_78

    iget-object p1, p0, Lcom/example/musicplayer/AlbumOverlay$6;->this$0:Lcom/example/musicplayer/AlbumOverlay;

    # getter for: Lcom/example/musicplayer/AlbumOverlay;->showAlbumsTab:Z
    invoke-static {p1}, Lcom/example/musicplayer/AlbumOverlay;->access$1000(Lcom/example/musicplayer/AlbumOverlay;)Z

    move-result p1

    if-nez p1, :cond_78

    .line 519
    :cond_73
    iget-object p1, p0, Lcom/example/musicplayer/AlbumOverlay$6;->this$0:Lcom/example/musicplayer/AlbumOverlay;

    # invokes: Lcom/example/musicplayer/AlbumOverlay;->showAlbums()V
    invoke-static {p1}, Lcom/example/musicplayer/AlbumOverlay;->access$500(Lcom/example/musicplayer/AlbumOverlay;)V

    :cond_78
    return-void
.end method
