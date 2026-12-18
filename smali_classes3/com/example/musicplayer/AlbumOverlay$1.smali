.class Lcom/example/musicplayer/AlbumOverlay$1;
.super Ljava/lang/Object;
.source "AlbumOverlay.java"

# interfaces
.implements Landroid/app/Application$ActivityLifecycleCallbacks;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/example/musicplayer/AlbumOverlay;->install(Landroid/app/Application;)V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# direct methods
.method constructor <init>()V
    .registers 1

    .line 147
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public onActivityCreated(Landroid/app/Activity;Landroid/os/Bundle;)V
    .registers 3

    return-void
.end method

.method public onActivityDestroyed(Landroid/app/Activity;)V
    .registers 3

    .line 176
    # getter for: Lcom/example/musicplayer/AlbumOverlay;->trackedActivity:Landroid/app/Activity;
    invoke-static {}, Lcom/example/musicplayer/AlbumOverlay;->access$000()Landroid/app/Activity;

    move-result-object v0

    if-ne v0, p1, :cond_d

    const/4 p1, 0x0

    .line 177
    # setter for: Lcom/example/musicplayer/AlbumOverlay;->trackedActivity:Landroid/app/Activity;
    invoke-static {p1}, Lcom/example/musicplayer/AlbumOverlay;->access$002(Landroid/app/Activity;)Landroid/app/Activity;

    .line 178
    invoke-static {p1}, Lcom/example/musicplayer/BookmarkStore;->setActivity(Landroid/app/Activity;)V

    :cond_d
    return-void
.end method

.method public onActivityPaused(Landroid/app/Activity;)V
    .registers 2

    return-void
.end method

.method public onActivityResumed(Landroid/app/Activity;)V
    .registers 2

    .line 158
    # setter for: Lcom/example/musicplayer/AlbumOverlay;->trackedActivity:Landroid/app/Activity;
    invoke-static {p1}, Lcom/example/musicplayer/AlbumOverlay;->access$002(Landroid/app/Activity;)Landroid/app/Activity;

    .line 159
    invoke-static {p1}, Lcom/example/musicplayer/BookmarkStore;->setActivity(Landroid/app/Activity;)V

    return-void
.end method

.method public onActivitySaveInstanceState(Landroid/app/Activity;Landroid/os/Bundle;)V
    .registers 3

    return-void
.end method

.method public onActivityStarted(Landroid/app/Activity;)V
    .registers 2

    return-void
.end method

.method public onActivityStopped(Landroid/app/Activity;)V
    .registers 2

    return-void
.end method
