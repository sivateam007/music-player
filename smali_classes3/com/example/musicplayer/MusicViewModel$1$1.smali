.class public final Lcom/example/musicplayer/MusicViewModel$1$1;
.super Ljava/lang/Object;
.source "MusicViewModel.kt"

# interfaces
.implements Landroidx/media3/common/Player$Listener;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/example/musicplayer/MusicViewModel;-><init>(Landroid/app/Application;)V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x19
    name = null
.end annotation

.annotation system Ldalvik/annotation/SourceDebugExtension;
    value = "SMAP\nMusicViewModel.kt\nKotlin\n*S Kotlin\n*F\n+ 1 MusicViewModel.kt\ncom/example/musicplayer/MusicViewModel$1$1\n+ 2 fake.kt\nkotlin/jvm/internal/FakeKt\n*L\n1#1,1269:1\n1#2:1270\n*E\n"
.end annotation

.annotation runtime Lkotlin/Metadata;
    d1 = {
        "\u0000/\n\u0000\n\u0002\u0018\u0002\n\u0000\n\u0002\u0010\u0002\n\u0000\n\u0002\u0010\u000b\n\u0002\u0008\u0002\n\u0002\u0018\u0002\n\u0000\n\u0002\u0010\u0008\n\u0002\u0008\u0002\n\u0002\u0018\u0002\n\u0002\u0008\u0005*\u0001\u0000\u0008\n\u0018\u00002\u00020\u0001J\u0010\u0010\u0002\u001a\u00020\u00032\u0006\u0010\u0004\u001a\u00020\u0005H\u0016J\u001a\u0010\u0006\u001a\u00020\u00032\u0008\u0010\u0007\u001a\u0004\u0018\u00010\u00082\u0006\u0010\t\u001a\u00020\nH\u0016J\u0018\u0010\u000b\u001a\u00020\u00032\u0006\u0010\u000c\u001a\u00020\r2\u0006\u0010\t\u001a\u00020\nH\u0016J\u0010\u0010\u000e\u001a\u00020\u00032\u0006\u0010\u000f\u001a\u00020\nH\u0016J\u0010\u0010\u0010\u001a\u00020\u00032\u0006\u0010\u0011\u001a\u00020\u0005H\u0016\u00a8\u0006\u0012"
    }
    d2 = {
        "com/example/musicplayer/MusicViewModel$1$1",
        "Landroidx/media3/common/Player$Listener;",
        "onIsPlayingChanged",
        "",
        "isPlaying",
        "",
        "onMediaItemTransition",
        "mediaItem",
        "Landroidx/media3/common/MediaItem;",
        "reason",
        "",
        "onTimelineChanged",
        "timeline",
        "Landroidx/media3/common/Timeline;",
        "onRepeatModeChanged",
        "repeatMode",
        "onShuffleModeEnabledChanged",
        "shuffleModeEnabled",
        "app"
    }
    k = 0x1
    mv = {
        0x2,
        0x2,
        0x0
    }
    xi = 0x30
.end annotation


# instance fields
.field final synthetic this$0:Lcom/example/musicplayer/MusicViewModel;


# direct methods
.method constructor <init>(Lcom/example/musicplayer/MusicViewModel;)V
    .registers 2

    iput-object p1, p0, Lcom/example/musicplayer/MusicViewModel$1$1;->this$0:Lcom/example/musicplayer/MusicViewModel;

    .line 242
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public onIsPlayingChanged(Z)V
    .registers 4

    .line 244
    iget-object v0, p0, Lcom/example/musicplayer/MusicViewModel$1$1;->this$0:Lcom/example/musicplayer/MusicViewModel;

    # getter for: Lcom/example/musicplayer/MusicViewModel;->_isPlaying:Landroidx/compose/runtime/MutableState;
    invoke-static {v0}, Lcom/example/musicplayer/MusicViewModel;->access$get_isPlaying$p(Lcom/example/musicplayer/MusicViewModel;)Landroidx/compose/runtime/MutableState;

    move-result-object v0

    invoke-static {p1}, Ljava/lang/Boolean;->valueOf(Z)Ljava/lang/Boolean;

    move-result-object v1

    invoke-interface {v0, v1}, Landroidx/compose/runtime/MutableState;->setValue(Ljava/lang/Object;)V

    .line 248
    iget-object v0, p0, Lcom/example/musicplayer/MusicViewModel$1$1;->this$0:Lcom/example/musicplayer/MusicViewModel;

    if-eqz p1, :cond_15

    .line 246
    # invokes: Lcom/example/musicplayer/MusicViewModel;->ensureEffectsInitialized()V
    invoke-static {v0}, Lcom/example/musicplayer/MusicViewModel;->access$ensureEffectsInitialized(Lcom/example/musicplayer/MusicViewModel;)V

    goto :goto_18

    .line 248
    :cond_15
    # invokes: Lcom/example/musicplayer/MusicViewModel;->saveLastPlaybackState()V
    invoke-static {v0}, Lcom/example/musicplayer/MusicViewModel;->access$saveLastPlaybackState(Lcom/example/musicplayer/MusicViewModel;)V

    .line 250
    :goto_18
    iget-object p1, p0, Lcom/example/musicplayer/MusicViewModel$1$1;->this$0:Lcom/example/musicplayer/MusicViewModel;

    invoke-virtual {p1}, Lcom/example/musicplayer/MusicViewModel;->broadcastWidgetState()V

    return-void
.end method

.method public onMediaItemTransition(Landroidx/media3/common/MediaItem;I)V
    .registers 10

    const/4 p2, 0x0

    if-eqz p1, :cond_c

    .line 254
    iget-object p1, p1, Landroidx/media3/common/MediaItem;->mediaId:Ljava/lang/String;

    if-eqz p1, :cond_c

    invoke-static {p1}, Lkotlin/text/StringsKt;->toLongOrNull(Ljava/lang/String;)Ljava/lang/Long;

    move-result-object p1

    goto :goto_d

    :cond_c
    move-object p1, p2

    .line 255
    :goto_d
    iget-object v0, p0, Lcom/example/musicplayer/MusicViewModel$1$1;->this$0:Lcom/example/musicplayer/MusicViewModel;

    # getter for: Lcom/example/musicplayer/MusicViewModel;->_currentSong:Landroidx/compose/runtime/MutableState;
    invoke-static {v0}, Lcom/example/musicplayer/MusicViewModel;->access$get_currentSong$p(Lcom/example/musicplayer/MusicViewModel;)Landroidx/compose/runtime/MutableState;

    move-result-object v0

    iget-object v1, p0, Lcom/example/musicplayer/MusicViewModel$1$1;->this$0:Lcom/example/musicplayer/MusicViewModel;

    # invokes: Lcom/example/musicplayer/MusicViewModel;->getAllVisibleSongs()Ljava/util/List;
    invoke-static {v1}, Lcom/example/musicplayer/MusicViewModel;->access$getAllVisibleSongs(Lcom/example/musicplayer/MusicViewModel;)Ljava/util/List;

    move-result-object v1

    check-cast v1, Ljava/lang/Iterable;

    invoke-interface {v1}, Ljava/lang/Iterable;->iterator()Ljava/util/Iterator;

    move-result-object v1

    :cond_1f
    :goto_1f
    invoke-interface {v1}, Ljava/util/Iterator;->hasNext()Z

    move-result v2

    if-eqz v2, :cond_3c

    invoke-interface {v1}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v2

    move-object v3, v2

    check-cast v3, Lcom/example/musicplayer/Song;

    invoke-virtual {v3}, Lcom/example/musicplayer/Song;->getId()J

    move-result-wide v3

    if-nez p1, :cond_33

    goto :goto_1f

    :cond_33
    invoke-virtual {p1}, Ljava/lang/Long;->longValue()J

    move-result-wide v5

    cmp-long v3, v3, v5

    if-nez v3, :cond_1f

    move-object p2, v2

    :cond_3c
    invoke-interface {v0, p2}, Landroidx/compose/runtime/MutableState;->setValue(Ljava/lang/Object;)V

    .line 256
    iget-object p1, p0, Lcom/example/musicplayer/MusicViewModel$1$1;->this$0:Lcom/example/musicplayer/MusicViewModel;

    invoke-virtual {p1}, Lcom/example/musicplayer/MusicViewModel;->clearAB()V

    .line 257
    iget-object p1, p0, Lcom/example/musicplayer/MusicViewModel$1$1;->this$0:Lcom/example/musicplayer/MusicViewModel;

    invoke-virtual {p1}, Lcom/example/musicplayer/MusicViewModel;->clearTrim()V

    .line 258
    iget-object p1, p0, Lcom/example/musicplayer/MusicViewModel$1$1;->this$0:Lcom/example/musicplayer/MusicViewModel;

    # invokes: Lcom/example/musicplayer/MusicViewModel;->refreshQueueState()V
    invoke-static {p1}, Lcom/example/musicplayer/MusicViewModel;->access$refreshQueueState(Lcom/example/musicplayer/MusicViewModel;)V

    .line 259
    iget-object p1, p0, Lcom/example/musicplayer/MusicViewModel$1$1;->this$0:Lcom/example/musicplayer/MusicViewModel;

    # invokes: Lcom/example/musicplayer/MusicViewModel;->saveLastPlaybackState()V
    invoke-static {p1}, Lcom/example/musicplayer/MusicViewModel;->access$saveLastPlaybackState(Lcom/example/musicplayer/MusicViewModel;)V

    .line 260
    iget-object p1, p0, Lcom/example/musicplayer/MusicViewModel$1$1;->this$0:Lcom/example/musicplayer/MusicViewModel;

    invoke-virtual {p1}, Lcom/example/musicplayer/MusicViewModel;->broadcastWidgetState()V

    .line 261
    iget-object p1, p0, Lcom/example/musicplayer/MusicViewModel$1$1;->this$0:Lcom/example/musicplayer/MusicViewModel;

    # invokes: Lcom/example/musicplayer/MusicViewModel;->loadSongExtras()V
    invoke-static {p1}, Lcom/example/musicplayer/MusicViewModel;->access$loadSongExtras(Lcom/example/musicplayer/MusicViewModel;)V

    return-void
.end method

.method public onRepeatModeChanged(I)V
    .registers 4

    .line 269
    iget-object v0, p0, Lcom/example/musicplayer/MusicViewModel$1$1;->this$0:Lcom/example/musicplayer/MusicViewModel;

    # getter for: Lcom/example/musicplayer/MusicViewModel;->_repeatMode:Landroidx/compose/runtime/MutableState;
    invoke-static {v0}, Lcom/example/musicplayer/MusicViewModel;->access$get_repeatMode$p(Lcom/example/musicplayer/MusicViewModel;)Landroidx/compose/runtime/MutableState;

    move-result-object v0

    invoke-static {p1}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v1

    invoke-interface {v0, v1}, Landroidx/compose/runtime/MutableState;->setValue(Ljava/lang/Object;)V

    .line 270
    iget-object v0, p0, Lcom/example/musicplayer/MusicViewModel$1$1;->this$0:Lcom/example/musicplayer/MusicViewModel;

    # getter for: Lcom/example/musicplayer/MusicViewModel;->prefs:Landroid/content/SharedPreferences;
    invoke-static {v0}, Lcom/example/musicplayer/MusicViewModel;->access$getPrefs$p(Lcom/example/musicplayer/MusicViewModel;)Landroid/content/SharedPreferences;

    move-result-object v0

    invoke-interface {v0}, Landroid/content/SharedPreferences;->edit()Landroid/content/SharedPreferences$Editor;

    move-result-object v0

    const-string v1, "repeat_mode"

    invoke-interface {v0, v1, p1}, Landroid/content/SharedPreferences$Editor;->putInt(Ljava/lang/String;I)Landroid/content/SharedPreferences$Editor;

    move-result-object p1

    invoke-interface {p1}, Landroid/content/SharedPreferences$Editor;->apply()V

    return-void
.end method

.method public onShuffleModeEnabledChanged(Z)V
    .registers 4

    .line 274
    iget-object v0, p0, Lcom/example/musicplayer/MusicViewModel$1$1;->this$0:Lcom/example/musicplayer/MusicViewModel;

    # getter for: Lcom/example/musicplayer/MusicViewModel;->_shuffleMode:Landroidx/compose/runtime/MutableState;
    invoke-static {v0}, Lcom/example/musicplayer/MusicViewModel;->access$get_shuffleMode$p(Lcom/example/musicplayer/MusicViewModel;)Landroidx/compose/runtime/MutableState;

    move-result-object v0

    invoke-static {p1}, Ljava/lang/Boolean;->valueOf(Z)Ljava/lang/Boolean;

    move-result-object v1

    invoke-interface {v0, v1}, Landroidx/compose/runtime/MutableState;->setValue(Ljava/lang/Object;)V

    .line 275
    iget-object v0, p0, Lcom/example/musicplayer/MusicViewModel$1$1;->this$0:Lcom/example/musicplayer/MusicViewModel;

    # getter for: Lcom/example/musicplayer/MusicViewModel;->prefs:Landroid/content/SharedPreferences;
    invoke-static {v0}, Lcom/example/musicplayer/MusicViewModel;->access$getPrefs$p(Lcom/example/musicplayer/MusicViewModel;)Landroid/content/SharedPreferences;

    move-result-object v0

    invoke-interface {v0}, Landroid/content/SharedPreferences;->edit()Landroid/content/SharedPreferences$Editor;

    move-result-object v0

    const-string v1, "shuffle_mode"

    invoke-interface {v0, v1, p1}, Landroid/content/SharedPreferences$Editor;->putBoolean(Ljava/lang/String;Z)Landroid/content/SharedPreferences$Editor;

    move-result-object p1

    invoke-interface {p1}, Landroid/content/SharedPreferences$Editor;->apply()V

    return-void
.end method

.method public onTimelineChanged(Landroidx/media3/common/Timeline;I)V
    .registers 3

    const-string p2, "timeline"

    invoke-static {p1, p2}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullParameter(Ljava/lang/Object;Ljava/lang/String;)V

    .line 265
    iget-object p1, p0, Lcom/example/musicplayer/MusicViewModel$1$1;->this$0:Lcom/example/musicplayer/MusicViewModel;

    # invokes: Lcom/example/musicplayer/MusicViewModel;->refreshQueueState()V
    invoke-static {p1}, Lcom/example/musicplayer/MusicViewModel;->access$refreshQueueState(Lcom/example/musicplayer/MusicViewModel;)V

    return-void
.end method
