.class final Lcom/example/musicplayer/MusicViewModel$deleteSongPermanently$1;
.super Lkotlin/coroutines/jvm/internal/SuspendLambda;
.source "MusicViewModel.kt"

# interfaces
.implements Lkotlin/jvm/functions/Function2;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/example/musicplayer/MusicViewModel;->deleteSongPermanently(Lcom/example/musicplayer/Song;)V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x18
    name = null
.end annotation

.annotation system Ldalvik/annotation/Signature;
    value = {
        "Lkotlin/coroutines/jvm/internal/SuspendLambda;",
        "Lkotlin/jvm/functions/Function2<",
        "Lkotlinx/coroutines/CoroutineScope;",
        "Lkotlin/coroutines/Continuation<",
        "-",
        "Lkotlin/Unit;",
        ">;",
        "Ljava/lang/Object;",
        ">;"
    }
.end annotation

.annotation system Ldalvik/annotation/SourceDebugExtension;
    value = "SMAP\nMusicViewModel.kt\nKotlin\n*S Kotlin\n*F\n+ 1 MusicViewModel.kt\ncom/example/musicplayer/MusicViewModel$deleteSongPermanently$1\n+ 2 _Collections.kt\nkotlin/collections/CollectionsKt___CollectionsKt\n*L\n1#1,1269:1\n1563#2:1270\n1634#2,3:1271\n1563#2:1274\n1634#2,2:1275\n774#2:1277\n865#2,2:1278\n1636#2:1280\n*S KotlinDebug\n*F\n+ 1 MusicViewModel.kt\ncom/example/musicplayer/MusicViewModel$deleteSongPermanently$1\n*L\n730#1:1270\n730#1:1271,3\n732#1:1274\n732#1:1275,2\n733#1:1277\n733#1:1278,2\n732#1:1280\n*E\n"
.end annotation

.annotation runtime Lkotlin/Metadata;
    d1 = {
        "\u0000\n\n\u0000\n\u0002\u0010\u0002\n\u0002\u0018\u0002\u0010\u0000\u001a\u00020\u0001*\u00020\u0002H\n"
    }
    d2 = {
        "<anonymous>",
        "",
        "Lkotlinx/coroutines/CoroutineScope;"
    }
    k = 0x3
    mv = {
        0x2,
        0x2,
        0x0
    }
    xi = 0x30
.end annotation

.annotation runtime Lkotlin/coroutines/jvm/internal/DebugMetadata;
    c = "com.example.musicplayer.MusicViewModel$deleteSongPermanently$1"
    f = "MusicViewModel.kt"
    i = {}
    l = {}
    m = "invokeSuspend"
    n = {}
    s = {}
.end annotation


# instance fields
.field final synthetic $song:Lcom/example/musicplayer/Song;

.field label:I

.field final synthetic this$0:Lcom/example/musicplayer/MusicViewModel;


# direct methods
.method constructor <init>(Lcom/example/musicplayer/MusicViewModel;Lcom/example/musicplayer/Song;Lkotlin/coroutines/Continuation;)V
    .registers 4
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Lcom/example/musicplayer/MusicViewModel;",
            "Lcom/example/musicplayer/Song;",
            "Lkotlin/coroutines/Continuation<",
            "-",
            "Lcom/example/musicplayer/MusicViewModel$deleteSongPermanently$1;",
            ">;)V"
        }
    .end annotation

    iput-object p1, p0, Lcom/example/musicplayer/MusicViewModel$deleteSongPermanently$1;->this$0:Lcom/example/musicplayer/MusicViewModel;

    iput-object p2, p0, Lcom/example/musicplayer/MusicViewModel$deleteSongPermanently$1;->$song:Lcom/example/musicplayer/Song;

    const/4 p1, 0x2

    invoke-direct {p0, p1, p3}, Lkotlin/coroutines/jvm/internal/SuspendLambda;-><init>(ILkotlin/coroutines/Continuation;)V

    return-void
.end method

.method static final invokeSuspend$lambda$0(Lcom/example/musicplayer/Song;Lcom/example/musicplayer/Song;)Z
    .registers 4

    .line 724
    invoke-virtual {p1}, Lcom/example/musicplayer/Song;->getId()J

    move-result-wide v0

    invoke-virtual {p0}, Lcom/example/musicplayer/Song;->getId()J

    move-result-wide p0

    cmp-long p0, v0, p0

    if-nez p0, :cond_e

    const/4 p0, 0x1

    return p0

    :cond_e
    const/4 p0, 0x0

    return p0
.end method


# virtual methods
.method public final create(Ljava/lang/Object;Lkotlin/coroutines/Continuation;)Lkotlin/coroutines/Continuation;
    .registers 5
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/lang/Object;",
            "Lkotlin/coroutines/Continuation<",
            "*>;)",
            "Lkotlin/coroutines/Continuation<",
            "Lkotlin/Unit;",
            ">;"
        }
    .end annotation

    new-instance p1, Lcom/example/musicplayer/MusicViewModel$deleteSongPermanently$1;

    iget-object v0, p0, Lcom/example/musicplayer/MusicViewModel$deleteSongPermanently$1;->this$0:Lcom/example/musicplayer/MusicViewModel;

    iget-object v1, p0, Lcom/example/musicplayer/MusicViewModel$deleteSongPermanently$1;->$song:Lcom/example/musicplayer/Song;

    invoke-direct {p1, v0, v1, p2}, Lcom/example/musicplayer/MusicViewModel$deleteSongPermanently$1;-><init>(Lcom/example/musicplayer/MusicViewModel;Lcom/example/musicplayer/Song;Lkotlin/coroutines/Continuation;)V

    check-cast p1, Lkotlin/coroutines/Continuation;

    return-object p1
.end method

.method public bridge synthetic invoke(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;
    .registers 3

    check-cast p1, Lkotlinx/coroutines/CoroutineScope;

    check-cast p2, Lkotlin/coroutines/Continuation;

    invoke-virtual {p0, p1, p2}, Lcom/example/musicplayer/MusicViewModel$deleteSongPermanently$1;->invoke(Lkotlinx/coroutines/CoroutineScope;Lkotlin/coroutines/Continuation;)Ljava/lang/Object;

    move-result-object p1

    return-object p1
.end method

.method public final invoke(Lkotlinx/coroutines/CoroutineScope;Lkotlin/coroutines/Continuation;)Ljava/lang/Object;
    .registers 3
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Lkotlinx/coroutines/CoroutineScope;",
            "Lkotlin/coroutines/Continuation<",
            "-",
            "Lkotlin/Unit;",
            ">;)",
            "Ljava/lang/Object;"
        }
    .end annotation

    invoke-virtual {p0, p1, p2}, Lcom/example/musicplayer/MusicViewModel$deleteSongPermanently$1;->create(Ljava/lang/Object;Lkotlin/coroutines/Continuation;)Lkotlin/coroutines/Continuation;

    move-result-object p1

    check-cast p1, Lcom/example/musicplayer/MusicViewModel$deleteSongPermanently$1;

    sget-object p2, Lkotlin/Unit;->INSTANCE:Lkotlin/Unit;

    invoke-virtual {p1, p2}, Lcom/example/musicplayer/MusicViewModel$deleteSongPermanently$1;->invokeSuspend(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object p1

    return-object p1
.end method

.method public final invokeSuspend(Ljava/lang/Object;)Ljava/lang/Object;
    .registers 15

    const-string v1, "AudioClarity"

    const-string v0, "Failed to delete "

    invoke-static {}, Lkotlin/coroutines/intrinsics/IntrinsicsKt;->getCOROUTINE_SUSPENDED()Ljava/lang/Object;

    .line 700
    iget v2, p0, Lcom/example/musicplayer/MusicViewModel$deleteSongPermanently$1;->label:I

    if-nez v2, :cond_1ad

    invoke-static {p1}, Lkotlin/ResultKt;->throwOnFailure(Ljava/lang/Object;)V

    .line 702
    :try_start_e
    iget-object p1, p0, Lcom/example/musicplayer/MusicViewModel$deleteSongPermanently$1;->this$0:Lcom/example/musicplayer/MusicViewModel;

    invoke-virtual {p1}, Lcom/example/musicplayer/MusicViewModel;->getApplication()Landroid/app/Application;

    move-result-object p1

    .line 705
    iget-object v2, p0, Lcom/example/musicplayer/MusicViewModel$deleteSongPermanently$1;->$song:Lcom/example/musicplayer/Song;

    invoke-virtual {v2}, Lcom/example/musicplayer/Song;->getFilePath()Ljava/lang/String;

    move-result-object v2

    check-cast v2, Ljava/lang/CharSequence;

    invoke-interface {v2}, Ljava/lang/CharSequence;->length()I

    move-result v2

    const/4 v3, 0x1

    const/4 v4, 0x0

    const/4 v5, 0x0

    if-lez v2, :cond_53

    .line 706
    new-instance v2, Ljava/io/File;

    iget-object v6, p0, Lcom/example/musicplayer/MusicViewModel$deleteSongPermanently$1;->$song:Lcom/example/musicplayer/Song;

    invoke-virtual {v6}, Lcom/example/musicplayer/Song;->getFilePath()Ljava/lang/String;

    move-result-object v6

    invoke-direct {v2, v6}, Ljava/io/File;-><init>(Ljava/lang/String;)V

    .line 707
    invoke-virtual {v2}, Ljava/io/File;->exists()Z

    move-result v6

    if-eqz v6, :cond_53

    invoke-static {}, Landroid/os/Environment;->isExternalStorageManager()Z

    move-result v6

    if-eqz v6, :cond_53

    .line 708
    invoke-virtual {v2}, Ljava/io/File;->delete()Z

    move-result v2

    if-eqz v2, :cond_54

    .line 710
    move-object v6, p1

    check-cast v6, Landroid/content/Context;

    new-array v7, v3, [Ljava/lang/String;

    iget-object v8, p0, Lcom/example/musicplayer/MusicViewModel$deleteSongPermanently$1;->$song:Lcom/example/musicplayer/Song;

    invoke-virtual {v8}, Lcom/example/musicplayer/Song;->getFilePath()Ljava/lang/String;

    move-result-object v8

    aput-object v8, v7, v5

    invoke-static {v6, v7, v4, v4}, Landroid/media/MediaScannerConnection;->scanFile(Landroid/content/Context;[Ljava/lang/String;[Ljava/lang/String;Landroid/media/MediaScannerConnection$OnScanCompletedListener;)V
    :try_end_52
    .catch Ljava/lang/Exception; {:try_start_e .. :try_end_52} :catch_19d

    goto :goto_54

    :cond_53
    move v2, v5

    :cond_54
    :goto_54
    if-nez v2, :cond_69

    .line 717
    :try_start_56
    invoke-virtual {p1}, Landroid/app/Application;->getContentResolver()Landroid/content/ContentResolver;

    move-result-object p1

    iget-object v6, p0, Lcom/example/musicplayer/MusicViewModel$deleteSongPermanently$1;->$song:Lcom/example/musicplayer/Song;

    invoke-virtual {v6}, Lcom/example/musicplayer/Song;->getContentUri()Landroid/net/Uri;

    move-result-object v6

    invoke-virtual {p1, v6, v4, v4}, Landroid/content/ContentResolver;->delete(Landroid/net/Uri;Ljava/lang/String;[Ljava/lang/String;)I

    move-result p1
    :try_end_64
    .catch Ljava/lang/Exception; {:try_start_56 .. :try_end_64} :catch_69

    if-lez p1, :cond_68

    move v2, v3

    goto :goto_69

    :cond_68
    move v2, v5

    :catch_69
    :cond_69
    :goto_69
    if-eqz v2, :cond_17c

    .line 723
    :try_start_6b
    iget-object p1, p0, Lcom/example/musicplayer/MusicViewModel$deleteSongPermanently$1;->this$0:Lcom/example/musicplayer/MusicViewModel;

    # getter for: Lcom/example/musicplayer/MusicViewModel;->_songs:Landroidx/compose/runtime/MutableState;
    invoke-static {p1}, Lcom/example/musicplayer/MusicViewModel;->access$get_songs$p(Lcom/example/musicplayer/MusicViewModel;)Landroidx/compose/runtime/MutableState;

    move-result-object p1

    invoke-interface {p1}, Landroidx/compose/runtime/MutableState;->getValue()Ljava/lang/Object;

    move-result-object p1

    check-cast p1, Ljava/util/Collection;

    invoke-static {p1}, Lkotlin/collections/CollectionsKt;->toMutableList(Ljava/util/Collection;)Ljava/util/List;

    move-result-object p1

    .line 724
    iget-object v0, p0, Lcom/example/musicplayer/MusicViewModel$deleteSongPermanently$1;->$song:Lcom/example/musicplayer/Song;

    new-instance v2, Lcom/example/musicplayer/MusicViewModel$deleteSongPermanently$1$$ExternalSyntheticLambda0;

    invoke-direct {v2, v0}, Lcom/example/musicplayer/MusicViewModel$deleteSongPermanently$1$$ExternalSyntheticLambda0;-><init>(Lcom/example/musicplayer/Song;)V

    invoke-static {p1, v2}, Lkotlin/collections/CollectionsKt;->removeAll(Ljava/util/List;Lkotlin/jvm/functions/Function1;)Z

    .line 725
    iget-object v0, p0, Lcom/example/musicplayer/MusicViewModel$deleteSongPermanently$1;->this$0:Lcom/example/musicplayer/MusicViewModel;

    # getter for: Lcom/example/musicplayer/MusicViewModel;->_songs:Landroidx/compose/runtime/MutableState;
    invoke-static {v0}, Lcom/example/musicplayer/MusicViewModel;->access$get_songs$p(Lcom/example/musicplayer/MusicViewModel;)Landroidx/compose/runtime/MutableState;

    move-result-object v0

    invoke-interface {v0, p1}, Landroidx/compose/runtime/MutableState;->setValue(Ljava/lang/Object;)V

    .line 727
    iget-object p1, p0, Lcom/example/musicplayer/MusicViewModel$deleteSongPermanently$1;->this$0:Lcom/example/musicplayer/MusicViewModel;

    # getter for: Lcom/example/musicplayer/MusicViewModel;->_hiddenSongIds:Landroidx/compose/runtime/MutableState;
    invoke-static {p1}, Lcom/example/musicplayer/MusicViewModel;->access$get_hiddenSongIds$p(Lcom/example/musicplayer/MusicViewModel;)Landroidx/compose/runtime/MutableState;

    move-result-object p1

    invoke-interface {p1}, Landroidx/compose/runtime/MutableState;->getValue()Ljava/lang/Object;

    move-result-object p1

    check-cast p1, Ljava/lang/Iterable;

    invoke-static {p1}, Lkotlin/collections/CollectionsKt;->toMutableSet(Ljava/lang/Iterable;)Ljava/util/Set;

    move-result-object p1

    .line 728
    iget-object v0, p0, Lcom/example/musicplayer/MusicViewModel$deleteSongPermanently$1;->$song:Lcom/example/musicplayer/Song;

    invoke-virtual {v0}, Lcom/example/musicplayer/Song;->getId()J

    move-result-wide v6

    invoke-static {v6, v7}, Lkotlin/coroutines/jvm/internal/Boxing;->boxLong(J)Ljava/lang/Long;

    move-result-object v0

    invoke-interface {p1, v0}, Ljava/util/Set;->remove(Ljava/lang/Object;)Z

    .line 729
    iget-object v0, p0, Lcom/example/musicplayer/MusicViewModel$deleteSongPermanently$1;->this$0:Lcom/example/musicplayer/MusicViewModel;

    # getter for: Lcom/example/musicplayer/MusicViewModel;->_hiddenSongIds:Landroidx/compose/runtime/MutableState;
    invoke-static {v0}, Lcom/example/musicplayer/MusicViewModel;->access$get_hiddenSongIds$p(Lcom/example/musicplayer/MusicViewModel;)Landroidx/compose/runtime/MutableState;

    move-result-object v0

    invoke-interface {v0, p1}, Landroidx/compose/runtime/MutableState;->setValue(Ljava/lang/Object;)V

    .line 730
    iget-object v0, p0, Lcom/example/musicplayer/MusicViewModel$deleteSongPermanently$1;->this$0:Lcom/example/musicplayer/MusicViewModel;

    # getter for: Lcom/example/musicplayer/MusicViewModel;->prefs:Landroid/content/SharedPreferences;
    invoke-static {v0}, Lcom/example/musicplayer/MusicViewModel;->access$getPrefs$p(Lcom/example/musicplayer/MusicViewModel;)Landroid/content/SharedPreferences;

    move-result-object v0

    invoke-interface {v0}, Landroid/content/SharedPreferences;->edit()Landroid/content/SharedPreferences$Editor;

    move-result-object v0

    const-string v2, "hidden_song_ids"

    check-cast p1, Ljava/lang/Iterable;

    .line 1270
    new-instance v4, Ljava/util/ArrayList;

    const/16 v6, 0xa

    invoke-static {p1, v6}, Lkotlin/collections/CollectionsKt;->collectionSizeOrDefault(Ljava/lang/Iterable;I)I

    move-result v7

    invoke-direct {v4, v7}, Ljava/util/ArrayList;-><init>(I)V

    check-cast v4, Ljava/util/Collection;

    .line 1271
    invoke-interface {p1}, Ljava/lang/Iterable;->iterator()Ljava/util/Iterator;

    move-result-object p1

    :goto_d3
    invoke-interface {p1}, Ljava/util/Iterator;->hasNext()Z

    move-result v7

    if-eqz v7, :cond_eb

    invoke-interface {p1}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v7

    .line 1272
    check-cast v7, Ljava/lang/Number;

    invoke-virtual {v7}, Ljava/lang/Number;->longValue()J

    move-result-wide v7

    .line 730
    invoke-static {v7, v8}, Ljava/lang/String;->valueOf(J)Ljava/lang/String;

    move-result-object v7

    .line 1272
    invoke-interface {v4, v7}, Ljava/util/Collection;->add(Ljava/lang/Object;)Z

    goto :goto_d3

    .line 1273
    :cond_eb
    check-cast v4, Ljava/util/List;

    .line 1270
    check-cast v4, Ljava/lang/Iterable;

    .line 730
    invoke-static {v4}, Lkotlin/collections/CollectionsKt;->toSet(Ljava/lang/Iterable;)Ljava/util/Set;

    move-result-object p1

    invoke-interface {v0, v2, p1}, Landroid/content/SharedPreferences$Editor;->putStringSet(Ljava/lang/String;Ljava/util/Set;)Landroid/content/SharedPreferences$Editor;

    move-result-object p1

    invoke-interface {p1}, Landroid/content/SharedPreferences$Editor;->apply()V

    .line 732
    iget-object p1, p0, Lcom/example/musicplayer/MusicViewModel$deleteSongPermanently$1;->this$0:Lcom/example/musicplayer/MusicViewModel;

    # getter for: Lcom/example/musicplayer/MusicViewModel;->_playlists:Landroidx/compose/runtime/MutableState;
    invoke-static {p1}, Lcom/example/musicplayer/MusicViewModel;->access$get_playlists$p(Lcom/example/musicplayer/MusicViewModel;)Landroidx/compose/runtime/MutableState;

    move-result-object p1

    invoke-interface {p1}, Landroidx/compose/runtime/MutableState;->getValue()Ljava/lang/Object;

    move-result-object p1

    check-cast p1, Ljava/lang/Iterable;

    iget-object v0, p0, Lcom/example/musicplayer/MusicViewModel$deleteSongPermanently$1;->$song:Lcom/example/musicplayer/Song;

    .line 1274
    new-instance v2, Ljava/util/ArrayList;

    invoke-static {p1, v6}, Lkotlin/collections/CollectionsKt;->collectionSizeOrDefault(Ljava/lang/Iterable;I)I

    move-result v4

    invoke-direct {v2, v4}, Ljava/util/ArrayList;-><init>(I)V

    check-cast v2, Ljava/util/Collection;

    .line 1275
    invoke-interface {p1}, Ljava/lang/Iterable;->iterator()Ljava/util/Iterator;

    move-result-object p1

    :goto_117
    invoke-interface {p1}, Ljava/util/Iterator;->hasNext()Z

    move-result v4

    if-eqz v4, :cond_166

    invoke-interface {p1}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v4

    .line 1276
    move-object v6, v4

    check-cast v6, Lcom/example/musicplayer/Playlist;

    .line 733
    invoke-virtual {v6}, Lcom/example/musicplayer/Playlist;->getSongIds()Ljava/util/List;

    move-result-object v4

    check-cast v4, Ljava/lang/Iterable;

    .line 1277
    new-instance v7, Ljava/util/ArrayList;

    invoke-direct {v7}, Ljava/util/ArrayList;-><init>()V

    check-cast v7, Ljava/util/Collection;

    .line 1278
    invoke-interface {v4}, Ljava/lang/Iterable;->iterator()Ljava/util/Iterator;

    move-result-object v4

    :cond_135
    :goto_135
    invoke-interface {v4}, Ljava/util/Iterator;->hasNext()Z

    move-result v8

    if-eqz v8, :cond_157

    invoke-interface {v4}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v8

    move-object v9, v8

    check-cast v9, Ljava/lang/Number;

    invoke-virtual {v9}, Ljava/lang/Number;->longValue()J

    move-result-wide v9

    .line 733
    invoke-virtual {v0}, Lcom/example/musicplayer/Song;->getId()J

    move-result-wide v11

    cmp-long v9, v9, v11

    if-eqz v9, :cond_150

    move v9, v3

    goto :goto_151

    :cond_150
    move v9, v5

    :goto_151
    if-eqz v9, :cond_135

    .line 1278
    invoke-interface {v7, v8}, Ljava/util/Collection;->add(Ljava/lang/Object;)Z

    goto :goto_135

    .line 1279
    :cond_157
    move-object v8, v7

    check-cast v8, Ljava/util/List;

    const/4 v10, 0x5

    const/4 v11, 0x0

    const/4 v7, 0x0

    const/4 v9, 0x0

    .line 733
    invoke-static/range {v6 .. v11}, Lcom/example/musicplayer/Playlist;->copy$default(Lcom/example/musicplayer/Playlist;Ljava/lang/String;Ljava/util/List;Ljava/lang/String;ILjava/lang/Object;)Lcom/example/musicplayer/Playlist;

    move-result-object v4

    .line 1276
    invoke-interface {v2, v4}, Ljava/util/Collection;->add(Ljava/lang/Object;)Z

    goto :goto_117

    .line 1280
    :cond_166
    check-cast v2, Ljava/util/List;

    .line 735
    iget-object p1, p0, Lcom/example/musicplayer/MusicViewModel$deleteSongPermanently$1;->this$0:Lcom/example/musicplayer/MusicViewModel;

    # getter for: Lcom/example/musicplayer/MusicViewModel;->_playlists:Landroidx/compose/runtime/MutableState;
    invoke-static {p1}, Lcom/example/musicplayer/MusicViewModel;->access$get_playlists$p(Lcom/example/musicplayer/MusicViewModel;)Landroidx/compose/runtime/MutableState;

    move-result-object p1

    invoke-interface {p1, v2}, Landroidx/compose/runtime/MutableState;->setValue(Ljava/lang/Object;)V

    .line 736
    iget-object p1, p0, Lcom/example/musicplayer/MusicViewModel$deleteSongPermanently$1;->this$0:Lcom/example/musicplayer/MusicViewModel;

    # invokes: Lcom/example/musicplayer/MusicViewModel;->savePlaylistsToPrefs()V
    invoke-static {p1}, Lcom/example/musicplayer/MusicViewModel;->access$savePlaylistsToPrefs(Lcom/example/musicplayer/MusicViewModel;)V

    .line 738
    iget-object p1, p0, Lcom/example/musicplayer/MusicViewModel$deleteSongPermanently$1;->this$0:Lcom/example/musicplayer/MusicViewModel;

    # invokes: Lcom/example/musicplayer/MusicViewModel;->syncMediaItems()V
    invoke-static {p1}, Lcom/example/musicplayer/MusicViewModel;->access$syncMediaItems(Lcom/example/musicplayer/MusicViewModel;)V

    goto :goto_1aa

    .line 740
    :cond_17c
    iget-object p1, p0, Lcom/example/musicplayer/MusicViewModel$deleteSongPermanently$1;->$song:Lcom/example/musicplayer/Song;

    invoke-virtual {p1}, Lcom/example/musicplayer/Song;->getFilePath()Ljava/lang/String;

    move-result-object p1

    new-instance v2, Ljava/lang/StringBuilder;

    invoke-direct {v2, v0}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v2, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p1

    const-string v0, ": no permission or file missing"

    invoke-virtual {p1, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p1

    invoke-virtual {p1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    invoke-static {v1, p1}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;)I

    move-result p1

    invoke-static {p1}, Lkotlin/coroutines/jvm/internal/Boxing;->boxInt(I)Ljava/lang/Integer;
    :try_end_19c
    .catch Ljava/lang/Exception; {:try_start_6b .. :try_end_19c} :catch_19d

    goto :goto_1aa

    :catch_19d
    move-exception v0

    move-object p1, v0

    .line 743
    const-string v0, "Failed to delete song"

    check-cast p1, Ljava/lang/Throwable;

    invoke-static {v1, v0, p1}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;Ljava/lang/Throwable;)I

    move-result p1

    invoke-static {p1}, Lkotlin/coroutines/jvm/internal/Boxing;->boxInt(I)Ljava/lang/Integer;

    .line 745
    :goto_1aa
    sget-object p1, Lkotlin/Unit;->INSTANCE:Lkotlin/Unit;

    return-object p1

    .line 700
    :cond_1ad
    new-instance p1, Ljava/lang/IllegalStateException;

    const-string v0, "call to \'resume\' before \'invoke\' with coroutine"

    invoke-direct {p1, v0}, Ljava/lang/IllegalStateException;-><init>(Ljava/lang/String;)V

    throw p1
.end method
