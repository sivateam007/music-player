.class Lcom/example/musicplayer/AlbumOverlay$9;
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
        "Lcom/example/musicplayer/AlbumOverlay$Track;",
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

    .line 681
    iput-object p1, p0, Lcom/example/musicplayer/AlbumOverlay$9;->this$0:Lcom/example/musicplayer/AlbumOverlay;

    iput-object p2, p0, Lcom/example/musicplayer/AlbumOverlay$9;->val$collator:Ljava/text/Collator;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public compare(Lcom/example/musicplayer/AlbumOverlay$Track;Lcom/example/musicplayer/AlbumOverlay$Track;)I
    .registers 5

    .line 684
    iget v0, p1, Lcom/example/musicplayer/AlbumOverlay$Track;->trackNo:I

    rem-int/lit16 v0, v0, 0x3e8

    .line 685
    iget v1, p2, Lcom/example/musicplayer/AlbumOverlay$Track;->trackNo:I

    rem-int/lit16 v1, v1, 0x3e8

    if-eq v0, v1, :cond_10

    if-ge v0, v1, :cond_e

    const/4 p1, -0x1

    return p1

    :cond_e
    const/4 p1, 0x1

    return p1

    .line 689
    :cond_10
    iget-object v0, p0, Lcom/example/musicplayer/AlbumOverlay$9;->val$collator:Ljava/text/Collator;

    iget-object p1, p1, Lcom/example/musicplayer/AlbumOverlay$Track;->title:Ljava/lang/String;

    iget-object p2, p2, Lcom/example/musicplayer/AlbumOverlay$Track;->title:Ljava/lang/String;

    invoke-virtual {v0, p1, p2}, Ljava/text/Collator;->compare(Ljava/lang/String;Ljava/lang/String;)I

    move-result p1

    return p1
.end method

.method public bridge synthetic compare(Ljava/lang/Object;Ljava/lang/Object;)I
    .registers 3

    .line 681
    check-cast p1, Lcom/example/musicplayer/AlbumOverlay$Track;

    check-cast p2, Lcom/example/musicplayer/AlbumOverlay$Track;

    invoke-virtual {p0, p1, p2}, Lcom/example/musicplayer/AlbumOverlay$9;->compare(Lcom/example/musicplayer/AlbumOverlay$Track;Lcom/example/musicplayer/AlbumOverlay$Track;)I

    move-result p1

    return p1
.end method
