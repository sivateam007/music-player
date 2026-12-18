.class Lcom/example/musicplayer/AlbumOverlay$12;
.super Ljava/lang/Object;
.source "AlbumOverlay.java"

# interfaces
.implements Ljava/util/Comparator;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/example/musicplayer/AlbumOverlay;->buildFolders()V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation

.annotation system Ldalvik/annotation/Signature;
    value = {
        "Ljava/lang/Object;",
        "Ljava/util/Comparator<",
        "Lcom/example/musicplayer/AlbumOverlay$Folder;",
        ">;"
    }
.end annotation


# instance fields
.field final synthetic this$0:Lcom/example/musicplayer/AlbumOverlay;


# direct methods
.method constructor <init>(Lcom/example/musicplayer/AlbumOverlay;)V
    .registers 2

    .line 792
    iput-object p1, p0, Lcom/example/musicplayer/AlbumOverlay$12;->this$0:Lcom/example/musicplayer/AlbumOverlay;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public compare(Lcom/example/musicplayer/AlbumOverlay$Folder;Lcom/example/musicplayer/AlbumOverlay$Folder;)I
    .registers 3

    .line 795
    iget-object p1, p1, Lcom/example/musicplayer/AlbumOverlay$Folder;->path:Ljava/lang/String;

    iget-object p2, p2, Lcom/example/musicplayer/AlbumOverlay$Folder;->path:Ljava/lang/String;

    invoke-virtual {p1, p2}, Ljava/lang/String;->compareToIgnoreCase(Ljava/lang/String;)I

    move-result p1

    return p1
.end method

.method public bridge synthetic compare(Ljava/lang/Object;Ljava/lang/Object;)I
    .registers 3

    .line 792
    check-cast p1, Lcom/example/musicplayer/AlbumOverlay$Folder;

    check-cast p2, Lcom/example/musicplayer/AlbumOverlay$Folder;

    invoke-virtual {p0, p1, p2}, Lcom/example/musicplayer/AlbumOverlay$12;->compare(Lcom/example/musicplayer/AlbumOverlay$Folder;Lcom/example/musicplayer/AlbumOverlay$Folder;)I

    move-result p1

    return p1
.end method
