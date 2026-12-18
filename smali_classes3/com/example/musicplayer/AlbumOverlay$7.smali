.class Lcom/example/musicplayer/AlbumOverlay$7;
.super Ljava/lang/Object;
.source "AlbumOverlay.java"

# interfaces
.implements Landroid/content/DialogInterface$OnMultiChoiceClickListener;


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

    .line 500
    iput-object p1, p0, Lcom/example/musicplayer/AlbumOverlay$7;->this$0:Lcom/example/musicplayer/AlbumOverlay;

    iput-object p2, p0, Lcom/example/musicplayer/AlbumOverlay$7;->val$checked:[Z

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public onClick(Landroid/content/DialogInterface;IZ)V
    .registers 4

    .line 503
    iget-object p1, p0, Lcom/example/musicplayer/AlbumOverlay$7;->val$checked:[Z

    aput-boolean p3, p1, p2

    return-void
.end method
