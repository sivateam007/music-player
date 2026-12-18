.class public final Lcom/example/musicplayer/BookmarkStore;
.super Ljava/lang/Object;
.source "BookmarkStore.java"


# static fields
.field private static final KEY_IDS:Ljava/lang/String; = "bookmarked_song_ids"

.field private static final KEY_POS:Ljava/lang/String; = "bookmarks_"

.field private static final PREFS:Ljava/lang/String; = "MusicPrefs"

.field private static activity:Landroid/app/Activity; = null

.field private static announcedSongId:J = -0x1L

.field private static appContext:Landroid/content/Context;

.field private static controller:Landroidx/media3/session/MediaController;

.field private static currentSongId:J

.field private static prefs:Landroid/content/SharedPreferences;

.field private static rev:Landroidx/compose/runtime/MutableState;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Landroidx/compose/runtime/MutableState<",
            "Ljava/lang/Long;",
            ">;"
        }
    .end annotation
.end field

.field private static state:Landroidx/compose/runtime/MutableState;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Landroidx/compose/runtime/MutableState<",
            "Ljava/util/Set<",
            "Ljava/lang/Long;",
            ">;>;"
        }
    .end annotation
.end field


# direct methods
.method static constructor <clinit>()V
    .registers 0

    return-void
.end method

.method private constructor <init>()V
    .registers 1

    .line 47
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method

.method static synthetic access$000(J)V
    .registers 2

    .line 32
    invoke-static {p0, p1}, Lcom/example/musicplayer/BookmarkStore;->removeAll(J)V

    return-void
.end method

.method static synthetic access$100(Ljava/lang/String;)V
    .registers 1

    .line 32
    invoke-static {p0}, Lcom/example/musicplayer/BookmarkStore;->toast(Ljava/lang/String;)V

    return-void
.end method

.method static synthetic access$200(JJ)V
    .registers 4

    .line 32
    invoke-static {p0, p1, p2, p3}, Lcom/example/musicplayer/BookmarkStore;->removePosition(JJ)V

    return-void
.end method

.method private static bump()V
    .registers 5

    .line 77
    sget-object v0, Lcom/example/musicplayer/BookmarkStore;->rev:Landroidx/compose/runtime/MutableState;

    if-nez v0, :cond_5

    return-void

    .line 80
    :cond_5
    invoke-interface {v0}, Landroidx/compose/runtime/MutableState;->getValue()Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Ljava/lang/Long;

    invoke-virtual {v1}, Ljava/lang/Long;->longValue()J

    move-result-wide v1

    const-wide/16 v3, 0x1

    add-long/2addr v1, v3

    invoke-static {v1, v2}, Ljava/lang/Long;->valueOf(J)Ljava/lang/Long;

    move-result-object v1

    invoke-interface {v0, v1}, Landroidx/compose/runtime/MutableState;->setValue(Ljava/lang/Object;)V

    return-void
.end method

.method public static clearCurrent()V
    .registers 11

    .line 232
    sget-wide v0, Lcom/example/musicplayer/BookmarkStore;->currentSongId:J

    const-wide/16 v2, 0x0

    cmp-long v2, v0, v2

    if-nez v2, :cond_e

    const-string v0, "Play a song first"

    .line 234
    invoke-static {v0}, Lcom/example/musicplayer/BookmarkStore;->toast(Ljava/lang/String;)V

    return-void

    .line 237
    :cond_e
    sget-object v2, Lcom/example/musicplayer/BookmarkStore;->prefs:Landroid/content/SharedPreferences;

    if-eqz v2, :cond_b6

    sget-object v2, Lcom/example/musicplayer/BookmarkStore;->state:Landroidx/compose/runtime/MutableState;

    if-nez v2, :cond_18

    goto/16 :goto_b6

    .line 240
    :cond_18
    invoke-static {v0, v1}, Lcom/example/musicplayer/BookmarkStore;->getPositions(J)Ljava/util/List;

    move-result-object v2

    .line 241
    invoke-interface {v2}, Ljava/util/List;->isEmpty()Z

    move-result v3

    if-eqz v3, :cond_28

    const-string v0, "No bookmarks"

    .line 242
    invoke-static {v0}, Lcom/example/musicplayer/BookmarkStore;->toast(Ljava/lang/String;)V

    return-void

    .line 248
    :cond_28
    invoke-interface {v2}, Ljava/util/List;->size()I

    move-result v3

    .line 249
    sget-object v4, Lcom/example/musicplayer/BookmarkStore;->activity:Landroid/app/Activity;

    const-string v5, "Bookmark removed"

    if-nez v4, :cond_45

    add-int/lit8 v3, v3, -0x1

    .line 251
    invoke-interface {v2, v3}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Ljava/lang/Long;

    invoke-virtual {v2}, Ljava/lang/Long;->longValue()J

    move-result-wide v2

    invoke-static {v0, v1, v2, v3}, Lcom/example/musicplayer/BookmarkStore;->removePosition(JJ)V

    .line 252
    invoke-static {v5}, Lcom/example/musicplayer/BookmarkStore;->toast(Ljava/lang/String;)V

    return-void

    .line 255
    :cond_45
    new-array v4, v3, [Ljava/lang/CharSequence;

    const/4 v6, 0x0

    :goto_48
    if-ge v6, v3, :cond_78

    add-int/lit8 v7, v3, -0x1

    sub-int/2addr v7, v6

    .line 258
    new-instance v8, Ljava/lang/StringBuilder;

    const-string v9, "b"

    invoke-direct {v8, v9}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    add-int/lit8 v9, v7, 0x1

    invoke-virtual {v8, v9}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    const-string v9, "  "

    invoke-virtual {v8, v9}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-interface {v2, v7}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object v7

    check-cast v7, Ljava/lang/Long;

    invoke-virtual {v7}, Ljava/lang/Long;->longValue()J

    move-result-wide v9

    invoke-static {v9, v10}, Lcom/example/musicplayer/BookmarkStore;->format(J)Ljava/lang/String;

    move-result-object v7

    invoke-virtual {v8, v7}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v8}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v7

    aput-object v7, v4, v6

    add-int/lit8 v6, v6, 0x1

    goto :goto_48

    .line 261
    :cond_78
    :try_start_78
    new-instance v6, Landroid/app/AlertDialog$Builder;

    sget-object v7, Lcom/example/musicplayer/BookmarkStore;->activity:Landroid/app/Activity;

    invoke-direct {v6, v7}, Landroid/app/AlertDialog$Builder;-><init>(Landroid/content/Context;)V

    const-string v7, "Remove bookmark"

    .line 262
    invoke-virtual {v6, v7}, Landroid/app/AlertDialog$Builder;->setTitle(Ljava/lang/CharSequence;)Landroid/app/AlertDialog$Builder;

    move-result-object v6

    new-instance v7, Lcom/example/musicplayer/BookmarkStore$2;

    invoke-direct {v7, v3, v0, v1, v2}, Lcom/example/musicplayer/BookmarkStore$2;-><init>(IJLjava/util/List;)V

    .line 263
    invoke-virtual {v6, v4, v7}, Landroid/app/AlertDialog$Builder;->setItems([Ljava/lang/CharSequence;Landroid/content/DialogInterface$OnClickListener;)Landroid/app/AlertDialog$Builder;

    move-result-object v4

    const-string v6, "Remove all"

    new-instance v7, Lcom/example/musicplayer/BookmarkStore$1;

    invoke-direct {v7, v0, v1}, Lcom/example/musicplayer/BookmarkStore$1;-><init>(J)V

    .line 271
    invoke-virtual {v4, v6, v7}, Landroid/app/AlertDialog$Builder;->setNeutralButton(Ljava/lang/CharSequence;Landroid/content/DialogInterface$OnClickListener;)Landroid/app/AlertDialog$Builder;

    move-result-object v4

    const-string v6, "Cancel"

    const/4 v7, 0x0

    .line 278
    invoke-virtual {v4, v6, v7}, Landroid/app/AlertDialog$Builder;->setNegativeButton(Ljava/lang/CharSequence;Landroid/content/DialogInterface$OnClickListener;)Landroid/app/AlertDialog$Builder;

    move-result-object v4

    .line 279
    invoke-virtual {v4}, Landroid/app/AlertDialog$Builder;->show()Landroid/app/AlertDialog;
    :try_end_a3
    .catchall {:try_start_78 .. :try_end_a3} :catchall_a4

    goto :goto_b6

    :catchall_a4
    add-int/lit8 v3, v3, -0x1

    .line 283
    invoke-interface {v2, v3}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Ljava/lang/Long;

    invoke-virtual {v2}, Ljava/lang/Long;->longValue()J

    move-result-wide v2

    invoke-static {v0, v1, v2, v3}, Lcom/example/musicplayer/BookmarkStore;->removePosition(JJ)V

    .line 284
    invoke-static {v5}, Lcom/example/musicplayer/BookmarkStore;->toast(Ljava/lang/String;)V

    :cond_b6
    :goto_b6
    return-void
.end method

.method public static format(J)Ljava/lang/String;
    .registers 8

    const-wide/16 v0, 0x3e8

    .line 354
    div-long/2addr p0, v0

    const-wide/16 v0, 0xe10

    .line 355
    div-long v2, p0, v0

    .line 356
    rem-long v0, p0, v0

    const-wide/16 v4, 0x3c

    div-long/2addr v0, v4

    .line 357
    rem-long/2addr p0, v4

    const-wide/16 v4, 0x0

    cmp-long v4, v2, v4

    if-lez v4, :cond_2c

    .line 359
    sget-object v4, Ljava/util/Locale;->US:Ljava/util/Locale;

    invoke-static {v2, v3}, Ljava/lang/Long;->valueOf(J)Ljava/lang/Long;

    move-result-object v2

    invoke-static {v0, v1}, Ljava/lang/Long;->valueOf(J)Ljava/lang/Long;

    move-result-object v0

    invoke-static {p0, p1}, Ljava/lang/Long;->valueOf(J)Ljava/lang/Long;

    move-result-object p0

    filled-new-array {v2, v0, p0}, [Ljava/lang/Object;

    move-result-object p0

    const-string p1, "%d:%02d:%02d"

    invoke-static {v4, p1, p0}, Ljava/lang/String;->format(Ljava/util/Locale;Ljava/lang/String;[Ljava/lang/Object;)Ljava/lang/String;

    move-result-object p0

    return-object p0

    .line 361
    :cond_2c
    sget-object v2, Ljava/util/Locale;->US:Ljava/util/Locale;

    invoke-static {v0, v1}, Ljava/lang/Long;->valueOf(J)Ljava/lang/Long;

    move-result-object v0

    invoke-static {p0, p1}, Ljava/lang/Long;->valueOf(J)Ljava/lang/Long;

    move-result-object p0

    filled-new-array {v0, p0}, [Ljava/lang/Object;

    move-result-object p0

    const-string p1, "%d:%02d"

    invoke-static {v2, p1, p0}, Ljava/lang/String;->format(Ljava/util/Locale;Ljava/lang/String;[Ljava/lang/Object;)Ljava/lang/String;

    move-result-object p0

    return-object p0
.end method

.method public static getBookmarkIcon()Landroidx/compose/ui/graphics/vector/ImageVector;
    .registers 2

    .line 161
    sget-object v0, Lcom/example/musicplayer/BookmarkStore;->rev:Landroidx/compose/runtime/MutableState;

    if-eqz v0, :cond_7

    .line 162
    invoke-interface {v0}, Landroidx/compose/runtime/MutableState;->getValue()Ljava/lang/Object;

    .line 164
    :cond_7
    sget-object v0, Landroidx/compose/material/icons/Icons;->INSTANCE:Landroidx/compose/material/icons/Icons;

    invoke-virtual {v0}, Landroidx/compose/material/icons/Icons;->getDefault()Landroidx/compose/material/icons/Icons$Filled;

    move-result-object v0

    .line 165
    invoke-static {}, Lcom/example/musicplayer/BookmarkStore;->isCurrentBookmarked()Z

    move-result v1

    if-eqz v1, :cond_18

    .line 166
    invoke-static {v0}, Landroidx/compose/material/icons/filled/BookmarkKt;->getBookmark(Landroidx/compose/material/icons/Icons$Filled;)Landroidx/compose/ui/graphics/vector/ImageVector;

    move-result-object v0

    return-object v0

    .line 168
    :cond_18
    invoke-static {v0}, Landroidx/compose/material/icons/filled/BookmarkBorderKt;->getBookmarkBorder(Landroidx/compose/material/icons/Icons$Filled;)Landroidx/compose/ui/graphics/vector/ImageVector;

    move-result-object v0

    return-object v0
.end method

.method public static getBookmarkLabel()Ljava/lang/String;
    .registers 3

    .line 176
    sget-object v0, Lcom/example/musicplayer/BookmarkStore;->rev:Landroidx/compose/runtime/MutableState;

    if-eqz v0, :cond_7

    .line 177
    invoke-interface {v0}, Landroidx/compose/runtime/MutableState;->getValue()Ljava/lang/Object;

    .line 179
    :cond_7
    sget-wide v0, Lcom/example/musicplayer/BookmarkStore;->currentSongId:J

    invoke-static {v0, v1}, Lcom/example/musicplayer/BookmarkStore;->getPositions(J)Ljava/util/List;

    move-result-object v0

    invoke-interface {v0}, Ljava/util/List;->size()I

    move-result v0

    if-nez v0, :cond_16

    const-string v0, "Bookmark"

    goto :goto_29

    .line 180
    :cond_16
    new-instance v1, Ljava/lang/StringBuilder;

    const-string v2, "Bookmark ("

    invoke-direct {v1, v2}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v1, v0}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    const-string v0, ")"

    invoke-virtual {v1, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    :goto_29
    return-object v0
.end method

.method public static getClearIcon()Landroidx/compose/ui/graphics/vector/ImageVector;
    .registers 1

    .line 172
    sget-object v0, Landroidx/compose/material/icons/Icons;->INSTANCE:Landroidx/compose/material/icons/Icons;

    invoke-virtual {v0}, Landroidx/compose/material/icons/Icons;->getDefault()Landroidx/compose/material/icons/Icons$Filled;

    move-result-object v0

    invoke-static {v0}, Landroidx/compose/material/icons/filled/BookmarkRemoveKt;->getBookmarkRemove(Landroidx/compose/material/icons/Icons$Filled;)Landroidx/compose/ui/graphics/vector/ImageVector;

    move-result-object v0

    return-object v0
.end method

.method public static getCurrentBookmarksText()Ljava/lang/String;
    .registers 6

    .line 185
    sget-object v0, Lcom/example/musicplayer/BookmarkStore;->rev:Landroidx/compose/runtime/MutableState;

    if-eqz v0, :cond_7

    .line 186
    invoke-interface {v0}, Landroidx/compose/runtime/MutableState;->getValue()Ljava/lang/Object;

    .line 188
    :cond_7
    sget-wide v0, Lcom/example/musicplayer/BookmarkStore;->currentSongId:J

    invoke-static {v0, v1}, Lcom/example/musicplayer/BookmarkStore;->getPositions(J)Ljava/util/List;

    move-result-object v0

    .line 189
    invoke-interface {v0}, Ljava/util/List;->isEmpty()Z

    move-result v1

    if-eqz v1, :cond_16

    const-string v0, ""

    return-object v0

    .line 192
    :cond_16
    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    const/4 v2, 0x0

    .line 193
    :goto_1c
    invoke-interface {v0}, Ljava/util/List;->size()I

    move-result v3

    if-ge v2, v3, :cond_4b

    if-lez v2, :cond_29

    const-string v3, "   "

    .line 195
    invoke-virtual {v1, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    :cond_29
    const/16 v3, 0x62

    .line 197
    invoke-virtual {v1, v3}, Ljava/lang/StringBuilder;->append(C)Ljava/lang/StringBuilder;

    add-int/lit8 v3, v2, 0x1

    invoke-virtual {v1, v3}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    const/16 v4, 0x20

    invoke-virtual {v1, v4}, Ljava/lang/StringBuilder;->append(C)Ljava/lang/StringBuilder;

    invoke-interface {v0, v2}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Ljava/lang/Long;

    invoke-virtual {v2}, Ljava/lang/Long;->longValue()J

    move-result-wide v4

    invoke-static {v4, v5}, Lcom/example/musicplayer/BookmarkStore;->format(J)Ljava/lang/String;

    move-result-object v2

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move v2, v3

    goto :goto_1c

    .line 199
    :cond_4b
    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    return-object v0
.end method

.method public static getCurrentPosition()J
    .registers 2

    .line 151
    sget-object v0, Lcom/example/musicplayer/BookmarkStore;->controller:Landroidx/media3/session/MediaController;

    if-eqz v0, :cond_9

    .line 153
    :try_start_4
    invoke-virtual {v0}, Landroidx/media3/session/MediaController;->getCurrentPosition()J

    move-result-wide v0
    :try_end_8
    .catchall {:try_start_4 .. :try_end_8} :catchall_9

    return-wide v0

    :catchall_9
    :cond_9
    const-wide/16 v0, 0x0

    return-wide v0
.end method

.method public static getCurrentSongId()J
    .registers 2

    .line 115
    sget-wide v0, Lcom/example/musicplayer/BookmarkStore;->currentSongId:J

    return-wide v0
.end method

.method public static getPositions(J)Ljava/util/List;
    .registers 6
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(J)",
            "Ljava/util/List<",
            "Ljava/lang/Long;",
            ">;"
        }
    .end annotation

    .line 133
    new-instance v0, Ljava/util/ArrayList;

    invoke-direct {v0}, Ljava/util/ArrayList;-><init>()V

    .line 134
    sget-object v1, Lcom/example/musicplayer/BookmarkStore;->prefs:Landroid/content/SharedPreferences;

    if-nez v1, :cond_a

    return-object v0

    .line 137
    :cond_a
    new-instance v2, Ljava/lang/StringBuilder;

    const-string v3, "bookmarks_"

    invoke-direct {v2, v3}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v2, p0, p1}, Ljava/lang/StringBuilder;->append(J)Ljava/lang/StringBuilder;

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p0

    const/4 p1, 0x0

    invoke-interface {v1, p0, p1}, Landroid/content/SharedPreferences;->getStringSet(Ljava/lang/String;Ljava/util/Set;)Ljava/util/Set;

    move-result-object p0

    if-eqz p0, :cond_3b

    .line 139
    invoke-interface {p0}, Ljava/util/Set;->iterator()Ljava/util/Iterator;

    move-result-object p0

    :catchall_23
    :goto_23
    invoke-interface {p0}, Ljava/util/Iterator;->hasNext()Z

    move-result p1

    if-eqz p1, :cond_3b

    invoke-interface {p0}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object p1

    check-cast p1, Ljava/lang/String;

    .line 141
    :try_start_2f
    invoke-static {p1}, Ljava/lang/Long;->parseLong(Ljava/lang/String;)J

    move-result-wide v1

    invoke-static {v1, v2}, Ljava/lang/Long;->valueOf(J)Ljava/lang/Long;

    move-result-object p1

    invoke-virtual {v0, p1}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z
    :try_end_3a
    .catchall {:try_start_2f .. :try_end_3a} :catchall_23

    goto :goto_23

    .line 146
    :cond_3b
    invoke-static {v0}, Ljava/util/Collections;->sort(Ljava/util/List;)V

    return-object v0
.end method

.method private static ids()Ljava/util/Set;
    .registers 1
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()",
            "Ljava/util/Set<",
            "Ljava/lang/Long;",
            ">;"
        }
    .end annotation

    .line 119
    sget-object v0, Lcom/example/musicplayer/BookmarkStore;->state:Landroidx/compose/runtime/MutableState;

    if-nez v0, :cond_6

    const/4 v0, 0x0

    goto :goto_c

    :cond_6
    invoke-interface {v0}, Landroidx/compose/runtime/MutableState;->getValue()Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Ljava/util/Set;

    :goto_c
    if-nez v0, :cond_13

    .line 120
    new-instance v0, Ljava/util/HashSet;

    invoke-direct {v0}, Ljava/util/HashSet;-><init>()V

    :cond_13
    return-object v0
.end method

.method public static init(Landroid/content/Context;)V
    .registers 5

    .line 51
    sget-object v0, Lcom/example/musicplayer/BookmarkStore;->prefs:Landroid/content/SharedPreferences;

    if-nez v0, :cond_5a

    if-nez p0, :cond_7

    goto :goto_5a

    .line 54
    :cond_7
    invoke-virtual {p0}, Landroid/content/Context;->getApplicationContext()Landroid/content/Context;

    move-result-object v0

    sput-object v0, Lcom/example/musicplayer/BookmarkStore;->appContext:Landroid/content/Context;

    const-string v0, "MusicPrefs"

    const/4 v1, 0x0

    .line 55
    invoke-virtual {p0, v0, v1}, Landroid/content/Context;->getSharedPreferences(Ljava/lang/String;I)Landroid/content/SharedPreferences;

    move-result-object p0

    .line 56
    new-instance v0, Ljava/util/HashSet;

    invoke-direct {v0}, Ljava/util/HashSet;-><init>()V

    const-string v1, "bookmarked_song_ids"

    const/4 v2, 0x0

    .line 57
    invoke-interface {p0, v1, v2}, Landroid/content/SharedPreferences;->getStringSet(Ljava/lang/String;Ljava/util/Set;)Ljava/util/Set;

    move-result-object v1

    if-eqz v1, :cond_3e

    .line 59
    invoke-interface {v1}, Ljava/util/Set;->iterator()Ljava/util/Iterator;

    move-result-object v1

    :catchall_26
    :goto_26
    invoke-interface {v1}, Ljava/util/Iterator;->hasNext()Z

    move-result v2

    if-eqz v2, :cond_3e

    invoke-interface {v1}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Ljava/lang/String;

    .line 61
    :try_start_32
    invoke-static {v2}, Ljava/lang/Long;->parseLong(Ljava/lang/String;)J

    move-result-wide v2

    invoke-static {v2, v3}, Ljava/lang/Long;->valueOf(J)Ljava/lang/Long;

    move-result-object v2

    invoke-virtual {v0, v2}, Ljava/util/HashSet;->add(Ljava/lang/Object;)Z
    :try_end_3d
    .catchall {:try_start_32 .. :try_end_3d} :catchall_26

    goto :goto_26

    .line 66
    :cond_3e
    invoke-static {}, Landroidx/compose/runtime/SnapshotStateKt;->structuralEqualityPolicy()Landroidx/compose/runtime/SnapshotMutationPolicy;

    move-result-object v1

    invoke-static {v0, v1}, Landroidx/compose/runtime/SnapshotStateKt;->mutableStateOf(Ljava/lang/Object;Landroidx/compose/runtime/SnapshotMutationPolicy;)Landroidx/compose/runtime/MutableState;

    move-result-object v0

    sput-object v0, Lcom/example/musicplayer/BookmarkStore;->state:Landroidx/compose/runtime/MutableState;

    const-wide/16 v0, 0x0

    .line 67
    invoke-static {v0, v1}, Ljava/lang/Long;->valueOf(J)Ljava/lang/Long;

    move-result-object v0

    invoke-static {}, Landroidx/compose/runtime/SnapshotStateKt;->structuralEqualityPolicy()Landroidx/compose/runtime/SnapshotMutationPolicy;

    move-result-object v1

    invoke-static {v0, v1}, Landroidx/compose/runtime/SnapshotStateKt;->mutableStateOf(Ljava/lang/Object;Landroidx/compose/runtime/SnapshotMutationPolicy;)Landroidx/compose/runtime/MutableState;

    move-result-object v0

    sput-object v0, Lcom/example/musicplayer/BookmarkStore;->rev:Landroidx/compose/runtime/MutableState;

    .line 68
    sput-object p0, Lcom/example/musicplayer/BookmarkStore;->prefs:Landroid/content/SharedPreferences;

    :cond_5a
    :goto_5a
    return-void
.end method

.method public static isBookmarked(J)Z
    .registers 3

    .line 124
    invoke-static {}, Lcom/example/musicplayer/BookmarkStore;->ids()Ljava/util/Set;

    move-result-object v0

    invoke-static {p0, p1}, Ljava/lang/Long;->valueOf(J)Ljava/lang/Long;

    move-result-object p0

    invoke-interface {v0, p0}, Ljava/util/Set;->contains(Ljava/lang/Object;)Z

    move-result p0

    return p0
.end method

.method public static isCurrentBookmarked()Z
    .registers 2

    .line 128
    sget-wide v0, Lcom/example/musicplayer/BookmarkStore;->currentSongId:J

    invoke-static {v0, v1}, Lcom/example/musicplayer/BookmarkStore;->isBookmarked(J)Z

    move-result v0

    return v0
.end method

.method public static markCurrent()V
    .registers 9

    .line 204
    sget-wide v0, Lcom/example/musicplayer/BookmarkStore;->currentSongId:J

    const-wide/16 v2, 0x0

    cmp-long v2, v0, v2

    if-nez v2, :cond_e

    const-string v0, "Play a song first"

    .line 206
    invoke-static {v0}, Lcom/example/musicplayer/BookmarkStore;->toast(Ljava/lang/String;)V

    return-void

    .line 209
    :cond_e
    sget-object v2, Lcom/example/musicplayer/BookmarkStore;->prefs:Landroid/content/SharedPreferences;

    if-eqz v2, :cond_91

    sget-object v2, Lcom/example/musicplayer/BookmarkStore;->state:Landroidx/compose/runtime/MutableState;

    if-nez v2, :cond_17

    goto :goto_91

    .line 212
    :cond_17
    invoke-static {}, Lcom/example/musicplayer/BookmarkStore;->getCurrentPosition()J

    move-result-wide v2

    .line 213
    new-instance v4, Ljava/util/HashSet;

    invoke-direct {v4}, Ljava/util/HashSet;-><init>()V

    .line 214
    sget-object v5, Lcom/example/musicplayer/BookmarkStore;->prefs:Landroid/content/SharedPreferences;

    new-instance v6, Ljava/lang/StringBuilder;

    const-string v7, "bookmarks_"

    invoke-direct {v6, v7}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v6, v0, v1}, Ljava/lang/StringBuilder;->append(J)Ljava/lang/StringBuilder;

    invoke-virtual {v6}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v6

    const/4 v8, 0x0

    invoke-interface {v5, v6, v8}, Landroid/content/SharedPreferences;->getStringSet(Ljava/lang/String;Ljava/util/Set;)Ljava/util/Set;

    move-result-object v5

    if-eqz v5, :cond_3a

    .line 216
    invoke-virtual {v4, v5}, Ljava/util/HashSet;->addAll(Ljava/util/Collection;)Z

    .line 218
    :cond_3a
    invoke-static {v2, v3}, Ljava/lang/String;->valueOf(J)Ljava/lang/String;

    move-result-object v5

    invoke-virtual {v4, v5}, Ljava/util/HashSet;->add(Ljava/lang/Object;)Z

    .line 219
    new-instance v5, Ljava/util/HashSet;

    invoke-static {}, Lcom/example/musicplayer/BookmarkStore;->ids()Ljava/util/Set;

    move-result-object v6

    invoke-direct {v5, v6}, Ljava/util/HashSet;-><init>(Ljava/util/Collection;)V

    .line 220
    invoke-static {v0, v1}, Ljava/lang/Long;->valueOf(J)Ljava/lang/Long;

    move-result-object v6

    invoke-virtual {v5, v6}, Ljava/util/HashSet;->add(Ljava/lang/Object;)Z

    .line 221
    sget-object v6, Lcom/example/musicplayer/BookmarkStore;->prefs:Landroid/content/SharedPreferences;

    invoke-interface {v6}, Landroid/content/SharedPreferences;->edit()Landroid/content/SharedPreferences$Editor;

    move-result-object v6

    new-instance v8, Ljava/lang/StringBuilder;

    invoke-direct {v8, v7}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v8, v0, v1}, Ljava/lang/StringBuilder;->append(J)Ljava/lang/StringBuilder;

    invoke-virtual {v8}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    .line 222
    invoke-interface {v6, v0, v4}, Landroid/content/SharedPreferences$Editor;->putStringSet(Ljava/lang/String;Ljava/util/Set;)Landroid/content/SharedPreferences$Editor;

    move-result-object v0

    const-string v1, "bookmarked_song_ids"

    .line 223
    invoke-static {v5}, Lcom/example/musicplayer/BookmarkStore;->stringSet(Ljava/util/Set;)Ljava/util/Set;

    move-result-object v4

    invoke-interface {v0, v1, v4}, Landroid/content/SharedPreferences$Editor;->putStringSet(Ljava/lang/String;Ljava/util/Set;)Landroid/content/SharedPreferences$Editor;

    move-result-object v0

    .line 224
    invoke-interface {v0}, Landroid/content/SharedPreferences$Editor;->apply()V

    .line 225
    sget-object v0, Lcom/example/musicplayer/BookmarkStore;->state:Landroidx/compose/runtime/MutableState;

    invoke-interface {v0, v5}, Landroidx/compose/runtime/MutableState;->setValue(Ljava/lang/Object;)V

    .line 226
    invoke-static {}, Lcom/example/musicplayer/BookmarkStore;->bump()V

    .line 227
    new-instance v0, Ljava/lang/StringBuilder;

    const-string v1, "Bookmarked at "

    invoke-direct {v0, v1}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-static {v2, v3}, Lcom/example/musicplayer/BookmarkStore;->format(J)Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-static {v0}, Lcom/example/musicplayer/BookmarkStore;->toast(Ljava/lang/String;)V

    :cond_91
    :goto_91
    return-void
.end method

.method private static nearest(Ljava/util/List;)J
    .registers 13
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/util/List<",
            "Ljava/lang/Long;",
            ">;)J"
        }
    .end annotation

    .line 331
    invoke-static {}, Lcom/example/musicplayer/BookmarkStore;->getCurrentPosition()J

    move-result-wide v0

    const/4 v2, 0x0

    .line 332
    invoke-interface {p0, v2}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Ljava/lang/Long;

    invoke-virtual {v2}, Ljava/lang/Long;->longValue()J

    move-result-wide v2

    sub-long v4, v2, v0

    .line 333
    invoke-static {v4, v5}, Ljava/lang/Math;->abs(J)J

    move-result-wide v4

    const/4 v6, 0x1

    .line 334
    :goto_16
    invoke-interface {p0}, Ljava/util/List;->size()I

    move-result v7

    if-ge v6, v7, :cond_35

    .line 335
    invoke-interface {p0, v6}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object v7

    check-cast v7, Ljava/lang/Long;

    invoke-virtual {v7}, Ljava/lang/Long;->longValue()J

    move-result-wide v7

    sub-long v9, v7, v0

    .line 336
    invoke-static {v9, v10}, Ljava/lang/Math;->abs(J)J

    move-result-wide v9

    cmp-long v11, v9, v4

    if-gez v11, :cond_32

    move-wide v2, v7

    move-wide v4, v9

    :cond_32
    add-int/lit8 v6, v6, 0x1

    goto :goto_16

    :cond_35
    return-wide v2
.end method

.method public static notifyChanged()V
    .registers 0

    .line 85
    invoke-static {}, Lcom/example/musicplayer/BookmarkStore;->bump()V

    return-void
.end method

.method private static removeAll(J)V
    .registers 6

    .line 316
    sget-object v0, Lcom/example/musicplayer/BookmarkStore;->prefs:Landroid/content/SharedPreferences;

    if-eqz v0, :cond_46

    sget-object v0, Lcom/example/musicplayer/BookmarkStore;->state:Landroidx/compose/runtime/MutableState;

    if-nez v0, :cond_9

    goto :goto_46

    .line 319
    :cond_9
    new-instance v0, Ljava/util/HashSet;

    invoke-static {}, Lcom/example/musicplayer/BookmarkStore;->ids()Ljava/util/Set;

    move-result-object v1

    invoke-direct {v0, v1}, Ljava/util/HashSet;-><init>(Ljava/util/Collection;)V

    .line 320
    invoke-static {p0, p1}, Ljava/lang/Long;->valueOf(J)Ljava/lang/Long;

    move-result-object v1

    invoke-virtual {v0, v1}, Ljava/util/HashSet;->remove(Ljava/lang/Object;)Z

    .line 321
    sget-object v1, Lcom/example/musicplayer/BookmarkStore;->prefs:Landroid/content/SharedPreferences;

    invoke-interface {v1}, Landroid/content/SharedPreferences;->edit()Landroid/content/SharedPreferences$Editor;

    move-result-object v1

    new-instance v2, Ljava/lang/StringBuilder;

    const-string v3, "bookmarks_"

    invoke-direct {v2, v3}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v2, p0, p1}, Ljava/lang/StringBuilder;->append(J)Ljava/lang/StringBuilder;

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p0

    .line 322
    invoke-interface {v1, p0}, Landroid/content/SharedPreferences$Editor;->remove(Ljava/lang/String;)Landroid/content/SharedPreferences$Editor;

    move-result-object p0

    const-string p1, "bookmarked_song_ids"

    .line 323
    invoke-static {v0}, Lcom/example/musicplayer/BookmarkStore;->stringSet(Ljava/util/Set;)Ljava/util/Set;

    move-result-object v1

    invoke-interface {p0, p1, v1}, Landroid/content/SharedPreferences$Editor;->putStringSet(Ljava/lang/String;Ljava/util/Set;)Landroid/content/SharedPreferences$Editor;

    move-result-object p0

    .line 324
    invoke-interface {p0}, Landroid/content/SharedPreferences$Editor;->apply()V

    .line 325
    sget-object p0, Lcom/example/musicplayer/BookmarkStore;->state:Landroidx/compose/runtime/MutableState;

    invoke-interface {p0, v0}, Landroidx/compose/runtime/MutableState;->setValue(Ljava/lang/Object;)V

    .line 326
    invoke-static {}, Lcom/example/musicplayer/BookmarkStore;->bump()V

    :cond_46
    :goto_46
    return-void
.end method

.method private static removePosition(JJ)V
    .registers 9

    .line 289
    sget-object v0, Lcom/example/musicplayer/BookmarkStore;->prefs:Landroid/content/SharedPreferences;

    if-eqz v0, :cond_8e

    sget-object v0, Lcom/example/musicplayer/BookmarkStore;->state:Landroidx/compose/runtime/MutableState;

    if-nez v0, :cond_a

    goto/16 :goto_8e

    .line 292
    :cond_a
    new-instance v0, Ljava/util/HashSet;

    invoke-direct {v0}, Ljava/util/HashSet;-><init>()V

    .line 293
    sget-object v1, Lcom/example/musicplayer/BookmarkStore;->prefs:Landroid/content/SharedPreferences;

    new-instance v2, Ljava/lang/StringBuilder;

    const-string v3, "bookmarks_"

    invoke-direct {v2, v3}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v2, p0, p1}, Ljava/lang/StringBuilder;->append(J)Ljava/lang/StringBuilder;

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v2

    const/4 v4, 0x0

    invoke-interface {v1, v2, v4}, Landroid/content/SharedPreferences;->getStringSet(Ljava/lang/String;Ljava/util/Set;)Ljava/util/Set;

    move-result-object v1

    if-eqz v1, :cond_29

    .line 295
    invoke-virtual {v0, v1}, Ljava/util/HashSet;->addAll(Ljava/util/Collection;)Z

    .line 297
    :cond_29
    invoke-static {p2, p3}, Ljava/lang/String;->valueOf(J)Ljava/lang/String;

    move-result-object p2

    invoke-virtual {v0, p2}, Ljava/util/HashSet;->remove(Ljava/lang/Object;)Z

    .line 298
    sget-object p2, Lcom/example/musicplayer/BookmarkStore;->prefs:Landroid/content/SharedPreferences;

    invoke-interface {p2}, Landroid/content/SharedPreferences;->edit()Landroid/content/SharedPreferences$Editor;

    move-result-object p2

    .line 299
    invoke-virtual {v0}, Ljava/util/HashSet;->isEmpty()Z

    move-result p3

    if-eqz p3, :cond_4c

    .line 300
    new-instance p3, Ljava/lang/StringBuilder;

    invoke-direct {p3, v3}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {p3, p0, p1}, Ljava/lang/StringBuilder;->append(J)Ljava/lang/StringBuilder;

    invoke-virtual {p3}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p3

    invoke-interface {p2, p3}, Landroid/content/SharedPreferences$Editor;->remove(Ljava/lang/String;)Landroid/content/SharedPreferences$Editor;

    goto :goto_5b

    .line 302
    :cond_4c
    new-instance p3, Ljava/lang/StringBuilder;

    invoke-direct {p3, v3}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {p3, p0, p1}, Ljava/lang/StringBuilder;->append(J)Ljava/lang/StringBuilder;

    invoke-virtual {p3}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p3

    invoke-interface {p2, p3, v0}, Landroid/content/SharedPreferences$Editor;->putStringSet(Ljava/lang/String;Ljava/util/Set;)Landroid/content/SharedPreferences$Editor;

    .line 304
    :goto_5b
    new-instance p3, Ljava/util/HashSet;

    invoke-static {}, Lcom/example/musicplayer/BookmarkStore;->ids()Ljava/util/Set;

    move-result-object v1

    invoke-direct {p3, v1}, Ljava/util/HashSet;-><init>(Ljava/util/Collection;)V

    .line 305
    invoke-virtual {v0}, Ljava/util/HashSet;->isEmpty()Z

    move-result v0

    if-eqz v0, :cond_72

    .line 306
    invoke-static {p0, p1}, Ljava/lang/Long;->valueOf(J)Ljava/lang/Long;

    move-result-object p0

    invoke-virtual {p3, p0}, Ljava/util/HashSet;->remove(Ljava/lang/Object;)Z

    goto :goto_79

    .line 308
    :cond_72
    invoke-static {p0, p1}, Ljava/lang/Long;->valueOf(J)Ljava/lang/Long;

    move-result-object p0

    invoke-virtual {p3, p0}, Ljava/util/HashSet;->add(Ljava/lang/Object;)Z

    :goto_79
    const-string p0, "bookmarked_song_ids"

    .line 310
    invoke-static {p3}, Lcom/example/musicplayer/BookmarkStore;->stringSet(Ljava/util/Set;)Ljava/util/Set;

    move-result-object p1

    invoke-interface {p2, p0, p1}, Landroid/content/SharedPreferences$Editor;->putStringSet(Ljava/lang/String;Ljava/util/Set;)Landroid/content/SharedPreferences$Editor;

    move-result-object p0

    invoke-interface {p0}, Landroid/content/SharedPreferences$Editor;->apply()V

    .line 311
    sget-object p0, Lcom/example/musicplayer/BookmarkStore;->state:Landroidx/compose/runtime/MutableState;

    invoke-interface {p0, p3}, Landroidx/compose/runtime/MutableState;->setValue(Ljava/lang/Object;)V

    .line 312
    invoke-static {}, Lcom/example/musicplayer/BookmarkStore;->bump()V

    :cond_8e
    :goto_8e
    return-void
.end method

.method public static setActivity(Landroid/app/Activity;)V
    .registers 1

    .line 89
    sput-object p0, Lcom/example/musicplayer/BookmarkStore;->activity:Landroid/app/Activity;

    return-void
.end method

.method public static setController(Landroidx/media3/session/MediaController;)V
    .registers 1

    .line 93
    sput-object p0, Lcom/example/musicplayer/BookmarkStore;->controller:Landroidx/media3/session/MediaController;

    return-void
.end method

.method public static setCurrentSongId(J)V
    .registers 6

    .line 97
    sput-wide p0, Lcom/example/musicplayer/BookmarkStore;->currentSongId:J

    .line 98
    sget-wide v0, Lcom/example/musicplayer/BookmarkStore;->announcedSongId:J

    cmp-long v0, p0, v0

    if-eqz v0, :cond_52

    .line 99
    sput-wide p0, Lcom/example/musicplayer/BookmarkStore;->announcedSongId:J

    .line 100
    invoke-static {p0, p1}, Lcom/example/musicplayer/BookmarkStore;->getPositions(J)Ljava/util/List;

    move-result-object p0

    .line 101
    invoke-interface {p0}, Ljava/util/List;->isEmpty()Z

    move-result p1

    if-nez p1, :cond_52

    .line 102
    invoke-interface {p0}, Ljava/util/List;->size()I

    move-result p1

    add-int/lit8 p1, p1, -0x1

    invoke-interface {p0, p1}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object p0

    check-cast p0, Ljava/lang/Long;

    invoke-virtual {p0}, Ljava/lang/Long;->longValue()J

    move-result-wide p0

    .line 103
    new-instance v0, Ljava/lang/StringBuilder;

    const-string v1, "Bookmark: "

    invoke-direct {v0, v1}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-static {p0, p1}, Lcom/example/musicplayer/BookmarkStore;->format(J)Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-static {v0}, Lcom/example/musicplayer/BookmarkStore;->toast(Ljava/lang/String;)V

    .line 105
    :try_start_39
    sget-object v0, Lcom/example/musicplayer/BookmarkStore;->controller:Landroidx/media3/session/MediaController;

    if-eqz v0, :cond_52

    invoke-virtual {v0}, Landroidx/media3/session/MediaController;->getCurrentPosition()J

    move-result-wide v0

    const-wide/16 v2, 0xbb8

    cmp-long v0, v0, v2

    if-gez v0, :cond_52

    const-wide/16 v0, 0x1388

    cmp-long v0, p0, v0

    if-lez v0, :cond_52

    .line 106
    sget-object v0, Lcom/example/musicplayer/BookmarkStore;->controller:Landroidx/media3/session/MediaController;

    invoke-virtual {v0, p0, p1}, Landroidx/media3/session/MediaController;->seekTo(J)V
    :try_end_52
    .catchall {:try_start_39 .. :try_end_52} :catchall_52

    :catchall_52
    :cond_52
    return-void
.end method

.method private static stringSet(Ljava/util/Set;)Ljava/util/Set;
    .registers 3
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/util/Set<",
            "Ljava/lang/Long;",
            ">;)",
            "Ljava/util/Set<",
            "Ljava/lang/String;",
            ">;"
        }
    .end annotation

    .line 346
    new-instance v0, Ljava/util/HashSet;

    invoke-direct {v0}, Ljava/util/HashSet;-><init>()V

    .line 347
    invoke-interface {p0}, Ljava/util/Set;->iterator()Ljava/util/Iterator;

    move-result-object p0

    :goto_9
    invoke-interface {p0}, Ljava/util/Iterator;->hasNext()Z

    move-result v1

    if-eqz v1, :cond_1d

    invoke-interface {p0}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Ljava/lang/Long;

    .line 348
    invoke-static {v1}, Ljava/lang/String;->valueOf(Ljava/lang/Object;)Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v0, v1}, Ljava/util/HashSet;->add(Ljava/lang/Object;)Z

    goto :goto_9

    :cond_1d
    return-object v0
.end method

.method private static toast(Ljava/lang/String;)V
    .registers 3

    .line 365
    sget-object v0, Lcom/example/musicplayer/BookmarkStore;->appContext:Landroid/content/Context;

    if-nez v0, :cond_5

    return-void

    :cond_5
    const/4 v1, 0x0

    .line 369
    :try_start_6
    invoke-static {v0, p0, v1}, Landroid/widget/Toast;->makeText(Landroid/content/Context;Ljava/lang/CharSequence;I)Landroid/widget/Toast;

    move-result-object p0

    invoke-virtual {p0}, Landroid/widget/Toast;->show()V
    :try_end_d
    .catchall {:try_start_6 .. :try_end_d} :catchall_d

    :catchall_d
    return-void
.end method
