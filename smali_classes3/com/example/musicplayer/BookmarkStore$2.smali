.class Lcom/example/musicplayer/BookmarkStore$2;
.super Ljava/lang/Object;
.source "BookmarkStore.java"

# interfaces
.implements Landroid/content/DialogInterface$OnClickListener;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/example/musicplayer/BookmarkStore;->clearCurrent()V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic val$id:J

.field final synthetic val$n:I

.field final synthetic val$positions:Ljava/util/List;


# direct methods
.method constructor <init>(IJLjava/util/List;)V
    .registers 5
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()V"
        }
    .end annotation

    .line 263
    iput p1, p0, Lcom/example/musicplayer/BookmarkStore$2;->val$n:I

    iput-wide p2, p0, Lcom/example/musicplayer/BookmarkStore$2;->val$id:J

    iput-object p4, p0, Lcom/example/musicplayer/BookmarkStore$2;->val$positions:Ljava/util/List;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public onClick(Landroid/content/DialogInterface;I)V
    .registers 5

    .line 266
    iget p1, p0, Lcom/example/musicplayer/BookmarkStore$2;->val$n:I

    add-int/lit8 p1, p1, -0x1

    sub-int/2addr p1, p2

    .line 267
    iget-wide v0, p0, Lcom/example/musicplayer/BookmarkStore$2;->val$id:J

    iget-object p2, p0, Lcom/example/musicplayer/BookmarkStore$2;->val$positions:Ljava/util/List;

    invoke-interface {p2, p1}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object p1

    check-cast p1, Ljava/lang/Long;

    invoke-virtual {p1}, Ljava/lang/Long;->longValue()J

    move-result-wide p1

    # invokes: Lcom/example/musicplayer/BookmarkStore;->removePosition(JJ)V
    invoke-static {v0, v1, p1, p2}, Lcom/example/musicplayer/BookmarkStore;->access$200(JJ)V

    const-string p1, "Bookmark removed"

    .line 268
    # invokes: Lcom/example/musicplayer/BookmarkStore;->toast(Ljava/lang/String;)V
    invoke-static {p1}, Lcom/example/musicplayer/BookmarkStore;->access$100(Ljava/lang/String;)V

    return-void
.end method
