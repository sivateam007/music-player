.class Lcom/example/musicplayer/BookmarkStore$1;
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


# direct methods
.method constructor <init>(J)V
    .registers 3
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()V"
        }
    .end annotation

    .line 271
    iput-wide p1, p0, Lcom/example/musicplayer/BookmarkStore$1;->val$id:J

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public onClick(Landroid/content/DialogInterface;I)V
    .registers 3

    .line 274
    iget-wide p1, p0, Lcom/example/musicplayer/BookmarkStore$1;->val$id:J

    # invokes: Lcom/example/musicplayer/BookmarkStore;->removeAll(J)V
    invoke-static {p1, p2}, Lcom/example/musicplayer/BookmarkStore;->access$000(J)V

    const-string p1, "All bookmarks removed"

    .line 275
    # invokes: Lcom/example/musicplayer/BookmarkStore;->toast(Ljava/lang/String;)V
    invoke-static {p1}, Lcom/example/musicplayer/BookmarkStore;->access$100(Ljava/lang/String;)V

    return-void
.end method
