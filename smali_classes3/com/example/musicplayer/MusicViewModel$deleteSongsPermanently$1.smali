.class final Lcom/example/musicplayer/MusicViewModel$deleteSongsPermanently$1;
.super Lkotlin/coroutines/jvm/internal/SuspendLambda;
.source "MusicViewModel.kt"

# interfaces
.implements Lkotlin/jvm/functions/Function2;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/example/musicplayer/MusicViewModel;->deleteSongsPermanently(Ljava/util/List;)V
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
    value = "SMAP\nMusicViewModel.kt\nKotlin\n*S Kotlin\n*F\n+ 1 MusicViewModel.kt\ncom/example/musicplayer/MusicViewModel$deleteSongsPermanently$1\n+ 2 fake.kt\nkotlin/jvm/internal/FakeKt\n+ 3 _Collections.kt\nkotlin/collections/CollectionsKt___CollectionsKt\n*L\n1#1,1269:1\n1#2:1270\n1563#3:1271\n1634#3,3:1272\n1563#3:1275\n1634#3,2:1276\n774#3:1278\n865#3,2:1279\n1636#3:1281\n*S KotlinDebug\n*F\n+ 1 MusicViewModel.kt\ncom/example/musicplayer/MusicViewModel$deleteSongsPermanently$1\n*L\n782#1:1271\n782#1:1272,3\n784#1:1275\n784#1:1276,2\n785#1:1278\n785#1:1279,2\n784#1:1281\n*E\n"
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
    c = "com.example.musicplayer.MusicViewModel$deleteSongsPermanently$1"
    f = "MusicViewModel.kt"
    i = {}
    l = {}
    m = "invokeSuspend"
    n = {}
    s = {}
.end annotation


# instance fields
.field final synthetic $songIds:Ljava/util/List;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/List<",
            "Ljava/lang/Long;",
            ">;"
        }
    .end annotation
.end field

.field label:I

.field final synthetic this$0:Lcom/example/musicplayer/MusicViewModel;


# direct methods
.method constructor <init>(Lcom/example/musicplayer/MusicViewModel;Ljava/util/List;Lkotlin/coroutines/Continuation;)V
    .registers 4
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Lcom/example/musicplayer/MusicViewModel;",
            "Ljava/util/List<",
            "Ljava/lang/Long;",
            ">;",
            "Lkotlin/coroutines/Continuation<",
            "-",
            "Lcom/example/musicplayer/MusicViewModel$deleteSongsPermanently$1;",
            ">;)V"
        }
    .end annotation

    iput-object p1, p0, Lcom/example/musicplayer/MusicViewModel$deleteSongsPermanently$1;->this$0:Lcom/example/musicplayer/MusicViewModel;

    iput-object p2, p0, Lcom/example/musicplayer/MusicViewModel$deleteSongsPermanently$1;->$songIds:Ljava/util/List;

    const/4 p1, 0x2

    invoke-direct {p0, p1, p3}, Lkotlin/coroutines/jvm/internal/SuspendLambda;-><init>(ILkotlin/coroutines/Continuation;)V

    return-void
.end method

.method static final invokeSuspend$lambda$1(Ljava/util/Set;Lcom/example/musicplayer/Song;)Z
    .registers 4

    .line 776
    invoke-virtual {p1}, Lcom/example/musicplayer/Song;->getId()J

    move-result-wide v0

    invoke-static {v0, v1}, Ljava/lang/Long;->valueOf(J)Ljava/lang/Long;

    move-result-object p1

    invoke-interface {p0, p1}, Ljava/util/Set;->contains(Ljava/lang/Object;)Z

    move-result p0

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

    new-instance p1, Lcom/example/musicplayer/MusicViewModel$deleteSongsPermanently$1;

    iget-object v0, p0, Lcom/example/musicplayer/MusicViewModel$deleteSongsPermanently$1;->this$0:Lcom/example/musicplayer/MusicViewModel;

    iget-object v1, p0, Lcom/example/musicplayer/MusicViewModel$deleteSongsPermanently$1;->$songIds:Ljava/util/List;

    invoke-direct {p1, v0, v1, p2}, Lcom/example/musicplayer/MusicViewModel$deleteSongsPermanently$1;-><init>(Lcom/example/musicplayer/MusicViewModel;Ljava/util/List;Lkotlin/coroutines/Continuation;)V

    check-cast p1, Lkotlin/coroutines/Continuation;

    return-object p1
.end method

.method public bridge synthetic invoke(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;
    .registers 3

    check-cast p1, Lkotlinx/coroutines/CoroutineScope;

    check-cast p2, Lkotlin/coroutines/Continuation;

    invoke-virtual {p0, p1, p2}, Lcom/example/musicplayer/MusicViewModel$deleteSongsPermanently$1;->invoke(Lkotlinx/coroutines/CoroutineScope;Lkotlin/coroutines/Continuation;)Ljava/lang/Object;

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

    invoke-virtual {p0, p1, p2}, Lcom/example/musicplayer/MusicViewModel$deleteSongsPermanently$1;->create(Ljava/lang/Object;Lkotlin/coroutines/Continuation;)Lkotlin/coroutines/Continuation;

    move-result-object p1

    check-cast p1, Lcom/example/musicplayer/MusicViewModel$deleteSongsPermanently$1;

    sget-object p2, Lkotlin/Unit;->INSTANCE:Lkotlin/Unit;

    invoke-virtual {p1, p2}, Lcom/example/musicplayer/MusicViewModel$deleteSongsPermanently$1;->invokeSuspend(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object p1

    return-object p1
.end method

.method public final invokeSuspend(Ljava/lang/Object;)Ljava/lang/Object;
    .registers 14

    invoke-static {}, Lkotlin/coroutines/intrinsics/IntrinsicsKt;->getCOROUTINE_SUSPENDED()Ljava/lang/Object;

    .line 749
    iget v0, p0, Lcom/example/musicplayer/MusicViewModel$deleteSongsPermanently$1;->label:I

    if-nez v0, :cond_204

    invoke-static {p1}, Lkotlin/ResultKt;->throwOnFailure(Ljava/lang/Object;)V

    .line 750
    iget-object p1, p0, Lcom/example/musicplayer/MusicViewModel$deleteSongsPermanently$1;->this$0:Lcom/example/musicplayer/MusicViewModel;

    invoke-virtual {p1}, Lcom/example/musicplayer/MusicViewModel;->getApplication()Landroid/app/Application;

    move-result-object p1

    .line 751
    new-instance v0, Ljava/util/LinkedHashSet;

    invoke-direct {v0}, Ljava/util/LinkedHashSet;-><init>()V

    move-object v1, v0

    check-cast v1, Ljava/util/Set;

    .line 752
    iget-object v0, p0, Lcom/example/musicplayer/MusicViewModel$deleteSongsPermanently$1;->$songIds:Ljava/util/List;

    invoke-interface {v0}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object v2

    :cond_1e
    :goto_1e
    invoke-interface {v2}, Ljava/util/Iterator;->hasNext()Z

    move-result v0

    const/4 v3, 0x0

    if-eqz v0, :cond_cf

    invoke-interface {v2}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Ljava/lang/Number;

    invoke-virtual {v0}, Ljava/lang/Number;->longValue()J

    move-result-wide v4

    .line 754
    :try_start_2f
    iget-object v0, p0, Lcom/example/musicplayer/MusicViewModel$deleteSongsPermanently$1;->this$0:Lcom/example/musicplayer/MusicViewModel;

    # getter for: Lcom/example/musicplayer/MusicViewModel;->_songs:Landroidx/compose/runtime/MutableState;
    invoke-static {v0}, Lcom/example/musicplayer/MusicViewModel;->access$get_songs$p(Lcom/example/musicplayer/MusicViewModel;)Landroidx/compose/runtime/MutableState;

    move-result-object v0

    invoke-interface {v0}, Landroidx/compose/runtime/MutableState;->getValue()Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Ljava/lang/Iterable;

    invoke-interface {v0}, Ljava/lang/Iterable;->iterator()Ljava/util/Iterator;

    move-result-object v0

    :cond_3f
    invoke-interface {v0}, Ljava/util/Iterator;->hasNext()Z

    move-result v6

    if-eqz v6, :cond_55

    invoke-interface {v0}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v6

    move-object v7, v6

    check-cast v7, Lcom/example/musicplayer/Song;

    invoke-virtual {v7}, Lcom/example/musicplayer/Song;->getId()J

    move-result-wide v7

    cmp-long v7, v7, v4

    if-nez v7, :cond_3f

    goto :goto_56

    :cond_55
    move-object v6, v3

    :goto_56
    check-cast v6, Lcom/example/musicplayer/Song;

    if-nez v6, :cond_5b

    goto :goto_1e

    .line 756
    :cond_5b
    invoke-virtual {v6}, Lcom/example/musicplayer/Song;->getFilePath()Ljava/lang/String;

    move-result-object v0

    check-cast v0, Ljava/lang/CharSequence;

    invoke-interface {v0}, Ljava/lang/CharSequence;->length()I

    move-result v0

    const/4 v7, 0x1

    const/4 v8, 0x0

    if-lez v0, :cond_93

    .line 757
    new-instance v0, Ljava/io/File;

    invoke-virtual {v6}, Lcom/example/musicplayer/Song;->getFilePath()Ljava/lang/String;

    move-result-object v9

    invoke-direct {v0, v9}, Ljava/io/File;-><init>(Ljava/lang/String;)V

    .line 758
    invoke-virtual {v0}, Ljava/io/File;->exists()Z

    move-result v9

    if-eqz v9, :cond_93

    invoke-static {}, Landroid/os/Environment;->isExternalStorageManager()Z

    move-result v9

    if-eqz v9, :cond_93

    .line 759
    invoke-virtual {v0}, Ljava/io/File;->delete()Z

    move-result v0

    if-eqz v0, :cond_94

    .line 761
    move-object v9, p1

    check-cast v9, Landroid/content/Context;

    new-array v10, v7, [Ljava/lang/String;

    invoke-virtual {v6}, Lcom/example/musicplayer/Song;->getFilePath()Ljava/lang/String;

    move-result-object v11

    aput-object v11, v10, v8

    invoke-static {v9, v10, v3, v3}, Landroid/media/MediaScannerConnection;->scanFile(Landroid/content/Context;[Ljava/lang/String;[Ljava/lang/String;Landroid/media/MediaScannerConnection$OnScanCompletedListener;)V
    :try_end_92
    .catch Ljava/lang/Exception; {:try_start_2f .. :try_end_92} :catch_b2

    goto :goto_94

    :cond_93
    move v0, v8

    :cond_94
    :goto_94
    if-nez v0, :cond_a7

    .line 766
    :try_start_96
    invoke-virtual {p1}, Landroid/app/Application;->getContentResolver()Landroid/content/ContentResolver;

    move-result-object v9

    invoke-virtual {v6}, Lcom/example/musicplayer/Song;->getContentUri()Landroid/net/Uri;

    move-result-object v6

    invoke-virtual {v9, v6, v3, v3}, Landroid/content/ContentResolver;->delete(Landroid/net/Uri;Ljava/lang/String;[Ljava/lang/String;)I

    move-result v0
    :try_end_a2
    .catch Ljava/lang/Exception; {:try_start_96 .. :try_end_a2} :catch_a7

    if-lez v0, :cond_a5

    goto :goto_a6

    :cond_a5
    move v7, v8

    :goto_a6
    move v0, v7

    :catch_a7
    :cond_a7
    if-eqz v0, :cond_1e

    .line 768
    :try_start_a9
    invoke-static {v4, v5}, Lkotlin/coroutines/jvm/internal/Boxing;->boxLong(J)Ljava/lang/Long;

    move-result-object v0

    invoke-interface {v1, v0}, Ljava/util/Set;->add(Ljava/lang/Object;)Z
    :try_end_b0
    .catch Ljava/lang/Exception; {:try_start_a9 .. :try_end_b0} :catch_b2

    goto/16 :goto_1e

    :catch_b2
    move-exception v0

    .line 770
    new-instance v3, Ljava/lang/StringBuilder;

    const-string v6, "Failed to delete song "

    invoke-direct {v3, v6}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v3, v4, v5}, Ljava/lang/StringBuilder;->append(J)Ljava/lang/StringBuilder;

    move-result-object v3

    invoke-virtual {v3}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v3

    check-cast v0, Ljava/lang/Throwable;

    const-string v4, "AudioClarity"

    invoke-static {v4, v3, v0}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;Ljava/lang/Throwable;)I

    move-result v0

    invoke-static {v0}, Lkotlin/coroutines/jvm/internal/Boxing;->boxInt(I)Ljava/lang/Integer;

    goto/16 :goto_1e

    .line 773
    :cond_cf
    invoke-interface {v1}, Ljava/util/Set;->isEmpty()Z

    move-result p1

    if-eqz p1, :cond_d8

    sget-object p1, Lkotlin/Unit;->INSTANCE:Lkotlin/Unit;

    return-object p1

    .line 775
    :cond_d8
    iget-object p1, p0, Lcom/example/musicplayer/MusicViewModel$deleteSongsPermanently$1;->this$0:Lcom/example/musicplayer/MusicViewModel;

    # getter for: Lcom/example/musicplayer/MusicViewModel;->_songs:Landroidx/compose/runtime/MutableState;
    invoke-static {p1}, Lcom/example/musicplayer/MusicViewModel;->access$get_songs$p(Lcom/example/musicplayer/MusicViewModel;)Landroidx/compose/runtime/MutableState;

    move-result-object p1

    invoke-interface {p1}, Landroidx/compose/runtime/MutableState;->getValue()Ljava/lang/Object;

    move-result-object p1

    check-cast p1, Ljava/util/Collection;

    invoke-static {p1}, Lkotlin/collections/CollectionsKt;->toMutableList(Ljava/util/Collection;)Ljava/util/List;

    move-result-object p1

    .line 776
    new-instance v0, Lcom/example/musicplayer/MusicViewModel$deleteSongsPermanently$1$$ExternalSyntheticLambda0;

    invoke-direct {v0, v1}, Lcom/example/musicplayer/MusicViewModel$deleteSongsPermanently$1$$ExternalSyntheticLambda0;-><init>(Ljava/util/Set;)V

    invoke-static {p1, v0}, Lkotlin/collections/CollectionsKt;->removeAll(Ljava/util/List;Lkotlin/jvm/functions/Function1;)Z

    .line 777
    iget-object v0, p0, Lcom/example/musicplayer/MusicViewModel$deleteSongsPermanently$1;->this$0:Lcom/example/musicplayer/MusicViewModel;

    # getter for: Lcom/example/musicplayer/MusicViewModel;->_songs:Landroidx/compose/runtime/MutableState;
    invoke-static {v0}, Lcom/example/musicplayer/MusicViewModel;->access$get_songs$p(Lcom/example/musicplayer/MusicViewModel;)Landroidx/compose/runtime/MutableState;

    move-result-object v0

    invoke-interface {v0, p1}, Landroidx/compose/runtime/MutableState;->setValue(Ljava/lang/Object;)V

    .line 779
    iget-object p1, p0, Lcom/example/musicplayer/MusicViewModel$deleteSongsPermanently$1;->this$0:Lcom/example/musicplayer/MusicViewModel;

    # getter for: Lcom/example/musicplayer/MusicViewModel;->_hiddenSongIds:Landroidx/compose/runtime/MutableState;
    invoke-static {p1}, Lcom/example/musicplayer/MusicViewModel;->access$get_hiddenSongIds$p(Lcom/example/musicplayer/MusicViewModel;)Landroidx/compose/runtime/MutableState;

    move-result-object p1

    invoke-interface {p1}, Landroidx/compose/runtime/MutableState;->getValue()Ljava/lang/Object;

    move-result-object p1

    check-cast p1, Ljava/lang/Iterable;

    invoke-static {p1}, Lkotlin/collections/CollectionsKt;->toMutableSet(Ljava/lang/Iterable;)Ljava/util/Set;

    move-result-object p1

    .line 780
    move-object v0, v1

    check-cast v0, Ljava/util/Collection;

    invoke-interface {p1, v0}, Ljava/util/Set;->removeAll(Ljava/util/Collection;)Z

    .line 781
    iget-object v0, p0, Lcom/example/musicplayer/MusicViewModel$deleteSongsPermanently$1;->this$0:Lcom/example/musicplayer/MusicViewModel;

    # getter for: Lcom/example/musicplayer/MusicViewModel;->_hiddenSongIds:Landroidx/compose/runtime/MutableState;
    invoke-static {v0}, Lcom/example/musicplayer/MusicViewModel;->access$get_hiddenSongIds$p(Lcom/example/musicplayer/MusicViewModel;)Landroidx/compose/runtime/MutableState;

    move-result-object v0

    invoke-interface {v0, p1}, Landroidx/compose/runtime/MutableState;->setValue(Ljava/lang/Object;)V

    .line 782
    iget-object v0, p0, Lcom/example/musicplayer/MusicViewModel$deleteSongsPermanently$1;->this$0:Lcom/example/musicplayer/MusicViewModel;

    # getter for: Lcom/example/musicplayer/MusicViewModel;->prefs:Landroid/content/SharedPreferences;
    invoke-static {v0}, Lcom/example/musicplayer/MusicViewModel;->access$getPrefs$p(Lcom/example/musicplayer/MusicViewModel;)Landroid/content/SharedPreferences;

    move-result-object v0

    invoke-interface {v0}, Landroid/content/SharedPreferences;->edit()Landroid/content/SharedPreferences$Editor;

    move-result-object v0

    check-cast p1, Ljava/lang/Iterable;

    .line 1271
    new-instance v2, Ljava/util/ArrayList;

    const/16 v4, 0xa

    invoke-static {p1, v4}, Lkotlin/collections/CollectionsKt;->collectionSizeOrDefault(Ljava/lang/Iterable;I)I

    move-result v5

    invoke-direct {v2, v5}, Ljava/util/ArrayList;-><init>(I)V

    check-cast v2, Ljava/util/Collection;

    .line 1272
    invoke-interface {p1}, Ljava/lang/Iterable;->iterator()Ljava/util/Iterator;

    move-result-object p1

    :goto_135
    invoke-interface {p1}, Ljava/util/Iterator;->hasNext()Z

    move-result v5

    if-eqz v5, :cond_14d

    invoke-interface {p1}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v5

    .line 1273
    check-cast v5, Ljava/lang/Number;

    invoke-virtual {v5}, Ljava/lang/Number;->longValue()J

    move-result-wide v5

    .line 782
    invoke-static {v5, v6}, Ljava/lang/String;->valueOf(J)Ljava/lang/String;

    move-result-object v5

    .line 1273
    invoke-interface {v2, v5}, Ljava/util/Collection;->add(Ljava/lang/Object;)Z

    goto :goto_135

    .line 1274
    :cond_14d
    check-cast v2, Ljava/util/List;

    .line 1271
    check-cast v2, Ljava/lang/Iterable;

    .line 782
    invoke-static {v2}, Lkotlin/collections/CollectionsKt;->toSet(Ljava/lang/Iterable;)Ljava/util/Set;

    move-result-object p1

    const-string v2, "hidden_song_ids"

    invoke-interface {v0, v2, p1}, Landroid/content/SharedPreferences$Editor;->putStringSet(Ljava/lang/String;Ljava/util/Set;)Landroid/content/SharedPreferences$Editor;

    move-result-object p1

    invoke-interface {p1}, Landroid/content/SharedPreferences$Editor;->apply()V

    .line 784
    iget-object p1, p0, Lcom/example/musicplayer/MusicViewModel$deleteSongsPermanently$1;->this$0:Lcom/example/musicplayer/MusicViewModel;

    # getter for: Lcom/example/musicplayer/MusicViewModel;->_playlists:Landroidx/compose/runtime/MutableState;
    invoke-static {p1}, Lcom/example/musicplayer/MusicViewModel;->access$get_playlists$p(Lcom/example/musicplayer/MusicViewModel;)Landroidx/compose/runtime/MutableState;

    move-result-object p1

    invoke-interface {p1}, Landroidx/compose/runtime/MutableState;->getValue()Ljava/lang/Object;

    move-result-object p1

    check-cast p1, Ljava/lang/Iterable;

    .line 1275
    new-instance v0, Ljava/util/ArrayList;

    invoke-static {p1, v4}, Lkotlin/collections/CollectionsKt;->collectionSizeOrDefault(Ljava/lang/Iterable;I)I

    move-result v2

    invoke-direct {v0, v2}, Ljava/util/ArrayList;-><init>(I)V

    check-cast v0, Ljava/util/Collection;

    .line 1276
    invoke-interface {p1}, Ljava/lang/Iterable;->iterator()Ljava/util/Iterator;

    move-result-object p1

    :goto_179
    invoke-interface {p1}, Ljava/util/Iterator;->hasNext()Z

    move-result v2

    if-eqz v2, :cond_1c5

    invoke-interface {p1}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v2

    .line 1277
    move-object v4, v2

    check-cast v4, Lcom/example/musicplayer/Playlist;

    .line 785
    invoke-virtual {v4}, Lcom/example/musicplayer/Playlist;->getSongIds()Ljava/util/List;

    move-result-object v2

    check-cast v2, Ljava/lang/Iterable;

    .line 1278
    new-instance v5, Ljava/util/ArrayList;

    invoke-direct {v5}, Ljava/util/ArrayList;-><init>()V

    check-cast v5, Ljava/util/Collection;

    .line 1279
    invoke-interface {v2}, Ljava/lang/Iterable;->iterator()Ljava/util/Iterator;

    move-result-object v2

    :cond_197
    :goto_197
    invoke-interface {v2}, Ljava/util/Iterator;->hasNext()Z

    move-result v6

    if-eqz v6, :cond_1b6

    invoke-interface {v2}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v6

    move-object v7, v6

    check-cast v7, Ljava/lang/Number;

    invoke-virtual {v7}, Ljava/lang/Number;->longValue()J

    move-result-wide v7

    .line 785
    invoke-static {v7, v8}, Lkotlin/coroutines/jvm/internal/Boxing;->boxLong(J)Ljava/lang/Long;

    move-result-object v7

    invoke-interface {v1, v7}, Ljava/util/Set;->contains(Ljava/lang/Object;)Z

    move-result v7

    if-nez v7, :cond_197

    .line 1279
    invoke-interface {v5, v6}, Ljava/util/Collection;->add(Ljava/lang/Object;)Z

    goto :goto_197

    .line 1280
    :cond_1b6
    move-object v6, v5

    check-cast v6, Ljava/util/List;

    const/4 v8, 0x5

    const/4 v9, 0x0

    const/4 v5, 0x0

    const/4 v7, 0x0

    .line 785
    invoke-static/range {v4 .. v9}, Lcom/example/musicplayer/Playlist;->copy$default(Lcom/example/musicplayer/Playlist;Ljava/lang/String;Ljava/util/List;Ljava/lang/String;ILjava/lang/Object;)Lcom/example/musicplayer/Playlist;

    move-result-object v2

    .line 1277
    invoke-interface {v0, v2}, Ljava/util/Collection;->add(Ljava/lang/Object;)Z

    goto :goto_179

    .line 1281
    :cond_1c5
    check-cast v0, Ljava/util/List;

    .line 787
    iget-object p1, p0, Lcom/example/musicplayer/MusicViewModel$deleteSongsPermanently$1;->this$0:Lcom/example/musicplayer/MusicViewModel;

    # getter for: Lcom/example/musicplayer/MusicViewModel;->_playlists:Landroidx/compose/runtime/MutableState;
    invoke-static {p1}, Lcom/example/musicplayer/MusicViewModel;->access$get_playlists$p(Lcom/example/musicplayer/MusicViewModel;)Landroidx/compose/runtime/MutableState;

    move-result-object p1

    invoke-interface {p1, v0}, Landroidx/compose/runtime/MutableState;->setValue(Ljava/lang/Object;)V

    .line 788
    iget-object p1, p0, Lcom/example/musicplayer/MusicViewModel$deleteSongsPermanently$1;->this$0:Lcom/example/musicplayer/MusicViewModel;

    # invokes: Lcom/example/musicplayer/MusicViewModel;->savePlaylistsToPrefs()V
    invoke-static {p1}, Lcom/example/musicplayer/MusicViewModel;->access$savePlaylistsToPrefs(Lcom/example/musicplayer/MusicViewModel;)V

    .line 790
    check-cast v1, Ljava/lang/Iterable;

    iget-object p1, p0, Lcom/example/musicplayer/MusicViewModel$deleteSongsPermanently$1;->this$0:Lcom/example/musicplayer/MusicViewModel;

    # getter for: Lcom/example/musicplayer/MusicViewModel;->_currentSong:Landroidx/compose/runtime/MutableState;
    invoke-static {p1}, Lcom/example/musicplayer/MusicViewModel;->access$get_currentSong$p(Lcom/example/musicplayer/MusicViewModel;)Landroidx/compose/runtime/MutableState;

    move-result-object p1

    invoke-interface {p1}, Landroidx/compose/runtime/MutableState;->getValue()Ljava/lang/Object;

    move-result-object p1

    check-cast p1, Lcom/example/musicplayer/Song;

    if-eqz p1, :cond_1ed

    invoke-virtual {p1}, Lcom/example/musicplayer/Song;->getId()J

    move-result-wide v2

    invoke-static {v2, v3}, Lkotlin/coroutines/jvm/internal/Boxing;->boxLong(J)Ljava/lang/Long;

    move-result-object v3

    :cond_1ed
    invoke-static {v1, v3}, Lkotlin/collections/CollectionsKt;->contains(Ljava/lang/Iterable;Ljava/lang/Object;)Z

    move-result p1

    .line 794
    iget-object v0, p0, Lcom/example/musicplayer/MusicViewModel$deleteSongsPermanently$1;->this$0:Lcom/example/musicplayer/MusicViewModel;

    if-eqz p1, :cond_1fe

    .line 791
    # invokes: Lcom/example/musicplayer/MusicViewModel;->syncMediaItems()V
    invoke-static {v0}, Lcom/example/musicplayer/MusicViewModel;->access$syncMediaItems(Lcom/example/musicplayer/MusicViewModel;)V

    .line 792
    iget-object p1, p0, Lcom/example/musicplayer/MusicViewModel$deleteSongsPermanently$1;->this$0:Lcom/example/musicplayer/MusicViewModel;

    invoke-virtual {p1}, Lcom/example/musicplayer/MusicViewModel;->playNext()Lkotlin/Unit;

    goto :goto_201

    .line 794
    :cond_1fe
    # invokes: Lcom/example/musicplayer/MusicViewModel;->syncMediaItems()V
    invoke-static {v0}, Lcom/example/musicplayer/MusicViewModel;->access$syncMediaItems(Lcom/example/musicplayer/MusicViewModel;)V

    .line 796
    :goto_201
    sget-object p1, Lkotlin/Unit;->INSTANCE:Lkotlin/Unit;

    return-object p1

    .line 749
    :cond_204
    new-instance p1, Ljava/lang/IllegalStateException;

    const-string v0, "call to \'resume\' before \'invoke\' with coroutine"

    invoke-direct {p1, v0}, Ljava/lang/IllegalStateException;-><init>(Ljava/lang/String;)V

    throw p1
.end method
