.class Lcom/example/musicplayer/AlbumOverlay$10;
.super Ljava/lang/Object;
.source "AlbumOverlay.java"

# interfaces
.implements Ljava/util/Comparator;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/example/musicplayer/AlbumOverlay;->queryAlbums()Ljava/util/List;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation

.annotation system Ldalvik/annotation/Signature;
    value = {
        "Ljava/lang/Object;",
        "Ljava/util/Comparator<",
        "Lcom/example/musicplayer/AlbumOverlay$Album;",
        ">;"
    }
.end annotation


# instance fields
.field final synthetic this$0:Lcom/example/musicplayer/AlbumOverlay;

.field final synthetic val$collator:Ljava/text/Collator;


# direct methods
.method constructor <init>(Lcom/example/musicplayer/AlbumOverlay;Ljava/text/Collator;)V
    .registers 3
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()V"
        }
    .end annotation

    .line 693
    iput-object p1, p0, Lcom/example/musicplayer/AlbumOverlay$10;->this$0:Lcom/example/musicplayer/AlbumOverlay;

    iput-object p2, p0, Lcom/example/musicplayer/AlbumOverlay$10;->val$collator:Ljava/text/Collator;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public compare(Lcom/example/musicplayer/AlbumOverlay$Album;Lcom/example/musicplayer/AlbumOverlay$Album;)I
    .registers 4

    .line 696
    iget-object v0, p0, Lcom/example/musicplayer/AlbumOverlay$10;->val$collator:Ljava/text/Collator;

    iget-object p1, p1, Lcom/example/musicplayer/AlbumOverlay$Album;->name:Ljava/lang/String;

    iget-object p2, p2, Lcom/example/musicplayer/AlbumOverlay$Album;->name:Ljava/lang/String;

    invoke-virtual {v0, p1, p2}, Ljava/text/Collator;->compare(Ljava/lang/String;Ljava/lang/String;)I

    move-result p1

    return p1
.end method

.method public bridge synthetic compare(Ljava/lang/Object;Ljava/lang/Object;)I
    .registers 3

    .line 693
    check-cast p1, Lcom/example/musicplayer/AlbumOverlay$Album;

    check-cast p2, Lcom/example/musicplayer/AlbumOverlay$Album;

    invoke-virtual {p0, p1, p2}, Lcom/example/musicplayer/AlbumOverlay$10;->compare(Lcom/example/musicplayer/AlbumOverlay$Album;Lcom/example/musicplayer/AlbumOverlay$Album;)I

    move-result p1

    return p1
.end method
