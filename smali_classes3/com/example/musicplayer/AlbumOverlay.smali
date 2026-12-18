.class public final Lcom/example/musicplayer/AlbumOverlay;
.super Landroid/app/Dialog;
.source "AlbumOverlay.java"


# annotations
.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Lcom/example/musicplayer/AlbumOverlay$Folder;,
        Lcom/example/musicplayer/AlbumOverlay$Artist;,
        Lcom/example/musicplayer/AlbumOverlay$Album;,
        Lcom/example/musicplayer/AlbumOverlay$RowAdapter;,
        Lcom/example/musicplayer/AlbumOverlay$Track;,
        Lcom/example/musicplayer/AlbumOverlay$BookmarkEntry;,
        Lcom/example/musicplayer/AlbumOverlay$AlbumHolder;,
        Lcom/example/musicplayer/AlbumOverlay$TrackHolder;
    }
.end annotation


# static fields
.field static final ACCENT:I = -0x83a301

.field static final BG:I = -0xf0eeeb

.field private static final MODE_ALBUMS:I = 0x0

.field private static final MODE_ARTISTS:I = 0x3

.field private static final MODE_BOOKMARKS:I = 0x2

.field private static final MODE_FOLDERS:I = 0x4

.field private static final MODE_TRACKS:I = 0x1

.field static final MUTED:I = -0x655c51

.field static final SURFACE:I = -0xe7e3de

.field static final SURFACE_2:I = -0xdfdad2

.field static final TEXT:I = -0xd0b08

.field private static openDialog:Lcom/example/musicplayer/AlbumOverlay;

.field private static trackedActivity:Landroid/app/Activity;


# instance fields
.field private final albums:Ljava/util/List;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/List<",
            "Lcom/example/musicplayer/AlbumOverlay$Album;",
            ">;"
        }
    .end annotation
.end field

.field private albumsLabel:Landroid/widget/TextView;

.field private albumsTab:Landroid/view/View;

.field private albumsUnderline:Landroid/view/View;

.field private final artCache:Ljava/util/HashMap;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/HashMap<",
            "Ljava/lang/Long;",
            "Landroid/graphics/Bitmap;",
            ">;"
        }
    .end annotation
.end field

.field private final artPending:Ljava/util/HashSet;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/HashSet<",
            "Ljava/lang/Long;",
            ">;"
        }
    .end annotation
.end field

.field private final artists:Ljava/util/List;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/List<",
            "Lcom/example/musicplayer/AlbumOverlay$Artist;",
            ">;"
        }
    .end annotation
.end field

.field private artistsLabel:Landroid/widget/TextView;

.field private backView:Landroid/widget/TextView;

.field private final bookmarkedIds:Ljava/util/Set;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/Set<",
            "Ljava/lang/Long;",
            ">;"
        }
    .end annotation
.end field

.field private final bookmarks:Ljava/util/HashMap;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/HashMap<",
            "Ljava/lang/Long;",
            "Ljava/util/List<",
            "Ljava/lang/Long;",
            ">;>;"
        }
    .end annotation
.end field

.field private bookmarksLabel:Landroid/widget/TextView;

.field private bookmarksTab:Landroid/view/View;

.field private bookmarksUnderline:Landroid/view/View;

.field private currentAlbum:Lcom/example/musicplayer/AlbumOverlay$Album;

.field private detailParent:I

.field private emptyView:Landroid/widget/TextView;

.field private final folders:Ljava/util/List;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/List<",
            "Lcom/example/musicplayer/AlbumOverlay$Folder;",
            ">;"
        }
    .end annotation
.end field

.field private foldersLabel:Landroid/widget/TextView;

.field private header:Landroid/widget/LinearLayout;

.field private list:Landroid/widget/ListView;

.field private mode:I

.field private final pool:Ljava/util/concurrent/ExecutorService;

.field private rootView:Landroid/widget/FrameLayout;

.field private settingsView:Landroid/widget/TextView;

.field private showAlbumsTab:Z

.field private showArtistsTab:Z

.field private showBookmarksTab:Z

.field private showFoldersTab:Z

.field private subtitleView:Landroid/widget/TextView;

.field private titleView:Landroid/widget/TextView;

.field private topRow:Landroid/widget/LinearLayout;

.field private final tracks:Ljava/util/List;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/List<",
            "Lcom/example/musicplayer/AlbumOverlay$Track;",
            ">;"
        }
    .end annotation
.end field


# direct methods
.method public constructor <init>(Landroid/app/Activity;)V
    .registers 2

    .line 139
    invoke-direct {p0, p1}, Landroid/app/Dialog;-><init>(Landroid/content/Context;)V

    .line 69
    new-instance p1, Ljava/util/ArrayList;

    invoke-direct {p1}, Ljava/util/ArrayList;-><init>()V

    iput-object p1, p0, Lcom/example/musicplayer/AlbumOverlay;->tracks:Ljava/util/List;

    .line 70
    new-instance p1, Ljava/util/ArrayList;

    invoke-direct {p1}, Ljava/util/ArrayList;-><init>()V

    iput-object p1, p0, Lcom/example/musicplayer/AlbumOverlay;->albums:Ljava/util/List;

    .line 71
    new-instance p1, Ljava/util/ArrayList;

    invoke-direct {p1}, Ljava/util/ArrayList;-><init>()V

    iput-object p1, p0, Lcom/example/musicplayer/AlbumOverlay;->artists:Ljava/util/List;

    .line 72
    new-instance p1, Ljava/util/ArrayList;

    invoke-direct {p1}, Ljava/util/ArrayList;-><init>()V

    iput-object p1, p0, Lcom/example/musicplayer/AlbumOverlay;->folders:Ljava/util/List;

    .line 73
    new-instance p1, Ljava/util/HashSet;

    invoke-direct {p1}, Ljava/util/HashSet;-><init>()V

    iput-object p1, p0, Lcom/example/musicplayer/AlbumOverlay;->bookmarkedIds:Ljava/util/Set;

    .line 74
    new-instance p1, Ljava/util/HashMap;

    invoke-direct {p1}, Ljava/util/HashMap;-><init>()V

    iput-object p1, p0, Lcom/example/musicplayer/AlbumOverlay;->bookmarks:Ljava/util/HashMap;

    .line 75
    new-instance p1, Ljava/util/HashMap;

    invoke-direct {p1}, Ljava/util/HashMap;-><init>()V

    iput-object p1, p0, Lcom/example/musicplayer/AlbumOverlay;->artCache:Ljava/util/HashMap;

    .line 76
    new-instance p1, Ljava/util/HashSet;

    invoke-direct {p1}, Ljava/util/HashSet;-><init>()V

    iput-object p1, p0, Lcom/example/musicplayer/AlbumOverlay;->artPending:Ljava/util/HashSet;

    const/4 p1, 0x2

    .line 77
    invoke-static {p1}, Ljava/util/concurrent/Executors;->newFixedThreadPool(I)Ljava/util/concurrent/ExecutorService;

    move-result-object p1

    iput-object p1, p0, Lcom/example/musicplayer/AlbumOverlay;->pool:Ljava/util/concurrent/ExecutorService;

    const/4 p1, 0x1

    .line 93
    iput-boolean p1, p0, Lcom/example/musicplayer/AlbumOverlay;->showAlbumsTab:Z

    .line 94
    iput-boolean p1, p0, Lcom/example/musicplayer/AlbumOverlay;->showArtistsTab:Z

    .line 95
    iput-boolean p1, p0, Lcom/example/musicplayer/AlbumOverlay;->showFoldersTab:Z

    .line 96
    iput-boolean p1, p0, Lcom/example/musicplayer/AlbumOverlay;->showBookmarksTab:Z

    const/4 p1, 0x0

    .line 101
    iput p1, p0, Lcom/example/musicplayer/AlbumOverlay;->mode:I

    .line 102
    iput p1, p0, Lcom/example/musicplayer/AlbumOverlay;->detailParent:I

    return-void
.end method

.method static synthetic access$000()Landroid/app/Activity;
    .registers 1

    .line 49
    sget-object v0, Lcom/example/musicplayer/AlbumOverlay;->trackedActivity:Landroid/app/Activity;

    return-object v0
.end method

.method static synthetic access$002(Landroid/app/Activity;)Landroid/app/Activity;
    .registers 1

    .line 49
    sput-object p0, Lcom/example/musicplayer/AlbumOverlay;->trackedActivity:Landroid/app/Activity;

    return-object p0
.end method

.method static synthetic access$100(Lcom/example/musicplayer/AlbumOverlay;)Lcom/example/musicplayer/AlbumOverlay$Album;
    .registers 1

    .line 49
    iget-object p0, p0, Lcom/example/musicplayer/AlbumOverlay;->currentAlbum:Lcom/example/musicplayer/AlbumOverlay$Album;

    return-object p0
.end method

.method static synthetic access$1000(Lcom/example/musicplayer/AlbumOverlay;)Z
    .registers 1

    .line 49
    iget-boolean p0, p0, Lcom/example/musicplayer/AlbumOverlay;->showAlbumsTab:Z

    return p0
.end method

.method static synthetic access$1002(Lcom/example/musicplayer/AlbumOverlay;Z)Z
    .registers 2

    .line 49
    iput-boolean p1, p0, Lcom/example/musicplayer/AlbumOverlay;->showAlbumsTab:Z

    return p1
.end method

.method static synthetic access$102(Lcom/example/musicplayer/AlbumOverlay;Lcom/example/musicplayer/AlbumOverlay$Album;)Lcom/example/musicplayer/AlbumOverlay$Album;
    .registers 2

    .line 49
    iput-object p1, p0, Lcom/example/musicplayer/AlbumOverlay;->currentAlbum:Lcom/example/musicplayer/AlbumOverlay$Album;

    return-object p1
.end method

.method static synthetic access$1100(Lcom/example/musicplayer/AlbumOverlay;)Z
    .registers 1

    .line 49
    iget-boolean p0, p0, Lcom/example/musicplayer/AlbumOverlay;->showArtistsTab:Z

    return p0
.end method

.method static synthetic access$1102(Lcom/example/musicplayer/AlbumOverlay;Z)Z
    .registers 2

    .line 49
    iput-boolean p1, p0, Lcom/example/musicplayer/AlbumOverlay;->showArtistsTab:Z

    return p1
.end method

.method static synthetic access$1200(Lcom/example/musicplayer/AlbumOverlay;)Z
    .registers 1

    .line 49
    iget-boolean p0, p0, Lcom/example/musicplayer/AlbumOverlay;->showFoldersTab:Z

    return p0
.end method

.method static synthetic access$1202(Lcom/example/musicplayer/AlbumOverlay;Z)Z
    .registers 2

    .line 49
    iput-boolean p1, p0, Lcom/example/musicplayer/AlbumOverlay;->showFoldersTab:Z

    return p1
.end method

.method static synthetic access$1300(Lcom/example/musicplayer/AlbumOverlay;)Z
    .registers 1

    .line 49
    iget-boolean p0, p0, Lcom/example/musicplayer/AlbumOverlay;->showBookmarksTab:Z

    return p0
.end method

.method static synthetic access$1302(Lcom/example/musicplayer/AlbumOverlay;Z)Z
    .registers 2

    .line 49
    iput-boolean p1, p0, Lcom/example/musicplayer/AlbumOverlay;->showBookmarksTab:Z

    return p1
.end method

.method static synthetic access$1400(Lcom/example/musicplayer/AlbumOverlay;)V
    .registers 1

    .line 49
    invoke-direct {p0}, Lcom/example/musicplayer/AlbumOverlay;->saveTabSettings()V

    return-void
.end method

.method static synthetic access$1500(Lcom/example/musicplayer/AlbumOverlay;)V
    .registers 1

    .line 49
    invoke-direct {p0}, Lcom/example/musicplayer/AlbumOverlay;->applyTabVisibility()V

    return-void
.end method

.method static synthetic access$1600(Lcom/example/musicplayer/AlbumOverlay;)I
    .registers 1

    .line 49
    iget p0, p0, Lcom/example/musicplayer/AlbumOverlay;->mode:I

    return p0
.end method

.method static synthetic access$1700(Lcom/example/musicplayer/AlbumOverlay;)Ljava/util/List;
    .registers 1

    .line 49
    invoke-direct {p0}, Lcom/example/musicplayer/AlbumOverlay;->queryAlbums()Ljava/util/List;

    move-result-object p0

    return-object p0
.end method

.method static synthetic access$1800(Lcom/example/musicplayer/AlbumOverlay;)Ljava/util/List;
    .registers 1

    .line 49
    iget-object p0, p0, Lcom/example/musicplayer/AlbumOverlay;->albums:Ljava/util/List;

    return-object p0
.end method

.method static synthetic access$1900(Lcom/example/musicplayer/AlbumOverlay;)Ljava/util/List;
    .registers 1

    .line 49
    iget-object p0, p0, Lcom/example/musicplayer/AlbumOverlay;->tracks:Ljava/util/List;

    return-object p0
.end method

.method static synthetic access$200(Lcom/example/musicplayer/AlbumOverlay;)I
    .registers 1

    .line 49
    iget p0, p0, Lcom/example/musicplayer/AlbumOverlay;->detailParent:I

    return p0
.end method

.method static synthetic access$2000(Lcom/example/musicplayer/AlbumOverlay;)V
    .registers 1

    .line 49
    invoke-direct {p0}, Lcom/example/musicplayer/AlbumOverlay;->buildArtists()V

    return-void
.end method

.method static synthetic access$2100(Lcom/example/musicplayer/AlbumOverlay;)V
    .registers 1

    .line 49
    invoke-direct {p0}, Lcom/example/musicplayer/AlbumOverlay;->buildFolders()V

    return-void
.end method

.method static synthetic access$2200(Lcom/example/musicplayer/AlbumOverlay;)V
    .registers 1

    .line 49
    invoke-direct {p0}, Lcom/example/musicplayer/AlbumOverlay;->readBookmarks()V

    return-void
.end method

.method static synthetic access$2300(Lcom/example/musicplayer/AlbumOverlay;Ljava/lang/Runnable;)V
    .registers 2

    .line 49
    invoke-direct {p0, p1}, Lcom/example/musicplayer/AlbumOverlay;->ui(Ljava/lang/Runnable;)V

    return-void
.end method

.method static synthetic access$2400(Lcom/example/musicplayer/AlbumOverlay;)Ljava/util/HashMap;
    .registers 1

    .line 49
    iget-object p0, p0, Lcom/example/musicplayer/AlbumOverlay;->artCache:Ljava/util/HashMap;

    return-object p0
.end method

.method static synthetic access$2500(Lcom/example/musicplayer/AlbumOverlay;)Ljava/util/HashSet;
    .registers 1

    .line 49
    iget-object p0, p0, Lcom/example/musicplayer/AlbumOverlay;->artPending:Ljava/util/HashSet;

    return-object p0
.end method

.method static synthetic access$2600(Lcom/example/musicplayer/AlbumOverlay;)Landroid/widget/ListView;
    .registers 1

    .line 49
    iget-object p0, p0, Lcom/example/musicplayer/AlbumOverlay;->list:Landroid/widget/ListView;

    return-object p0
.end method

.method static synthetic access$2700(Lcom/example/musicplayer/AlbumOverlay;)Ljava/util/List;
    .registers 1

    .line 49
    iget-object p0, p0, Lcom/example/musicplayer/AlbumOverlay;->artists:Ljava/util/List;

    return-object p0
.end method

.method static synthetic access$2800(Lcom/example/musicplayer/AlbumOverlay;)Ljava/util/List;
    .registers 1

    .line 49
    iget-object p0, p0, Lcom/example/musicplayer/AlbumOverlay;->folders:Ljava/util/List;

    return-object p0
.end method

.method static synthetic access$2900(Lcom/example/musicplayer/AlbumOverlay;)Ljava/util/List;
    .registers 1

    .line 49
    invoke-direct {p0}, Lcom/example/musicplayer/AlbumOverlay;->bookmarkEntries()Ljava/util/List;

    move-result-object p0

    return-object p0
.end method

.method static synthetic access$300(Lcom/example/musicplayer/AlbumOverlay;)V
    .registers 1

    .line 49
    invoke-direct {p0}, Lcom/example/musicplayer/AlbumOverlay;->showArtists()V

    return-void
.end method

.method static synthetic access$3000(J)Ljava/lang/String;
    .registers 2

    .line 49
    invoke-static {p0, p1}, Lcom/example/musicplayer/AlbumOverlay;->formatDuration(J)Ljava/lang/String;

    move-result-object p0

    return-object p0
.end method

.method static synthetic access$3100(Lcom/example/musicplayer/AlbumOverlay;)Ljava/util/Set;
    .registers 1

    .line 49
    iget-object p0, p0, Lcom/example/musicplayer/AlbumOverlay;->bookmarkedIds:Ljava/util/Set;

    return-object p0
.end method

.method static synthetic access$3200(Lcom/example/musicplayer/AlbumOverlay;I)I
    .registers 2

    .line 49
    invoke-direct {p0, p1}, Lcom/example/musicplayer/AlbumOverlay;->dp(I)I

    move-result p0

    return p0
.end method

.method static synthetic access$3300(Lcom/example/musicplayer/AlbumOverlay;Ljava/lang/String;FIZ)Landroid/widget/TextView;
    .registers 5

    .line 49
    invoke-direct {p0, p1, p2, p3, p4}, Lcom/example/musicplayer/AlbumOverlay;->label(Ljava/lang/String;FIZ)Landroid/widget/TextView;

    move-result-object p0

    return-object p0
.end method

.method static synthetic access$3600(Lcom/example/musicplayer/AlbumOverlay;II)Landroid/graphics/drawable/GradientDrawable;
    .registers 3

    .line 49
    invoke-direct {p0, p1, p2}, Lcom/example/musicplayer/AlbumOverlay;->rounded(II)Landroid/graphics/drawable/GradientDrawable;

    move-result-object p0

    return-object p0
.end method

.method static synthetic access$3700(Lcom/example/musicplayer/AlbumOverlay;J)Landroid/graphics/Bitmap;
    .registers 3

    .line 49
    invoke-direct {p0, p1, p2}, Lcom/example/musicplayer/AlbumOverlay;->cachedArt(J)Landroid/graphics/Bitmap;

    move-result-object p0

    return-object p0
.end method

.method static synthetic access$3800(Lcom/example/musicplayer/AlbumOverlay;J)V
    .registers 3

    .line 49
    invoke-direct {p0, p1, p2}, Lcom/example/musicplayer/AlbumOverlay;->requestArt(J)V

    return-void
.end method

.method static synthetic access$3900(Lcom/example/musicplayer/AlbumOverlay;Lcom/example/musicplayer/AlbumOverlay$Album;)V
    .registers 2

    .line 49
    invoke-direct {p0, p1}, Lcom/example/musicplayer/AlbumOverlay;->showAlbum(Lcom/example/musicplayer/AlbumOverlay$Album;)V

    return-void
.end method

.method static synthetic access$400(Lcom/example/musicplayer/AlbumOverlay;)V
    .registers 1

    .line 49
    invoke-direct {p0}, Lcom/example/musicplayer/AlbumOverlay;->showFolders()V

    return-void
.end method

.method static synthetic access$4000(Lcom/example/musicplayer/AlbumOverlay;Lcom/example/musicplayer/AlbumOverlay$Artist;)V
    .registers 2

    .line 49
    invoke-direct {p0, p1}, Lcom/example/musicplayer/AlbumOverlay;->showArtist(Lcom/example/musicplayer/AlbumOverlay$Artist;)V

    return-void
.end method

.method static synthetic access$4100(Ljava/lang/String;)Ljava/lang/String;
    .registers 1

    .line 49
    invoke-static {p0}, Lcom/example/musicplayer/AlbumOverlay;->folderName(Ljava/lang/String;)Ljava/lang/String;

    move-result-object p0

    return-object p0
.end method

.method static synthetic access$4200(Lcom/example/musicplayer/AlbumOverlay;Lcom/example/musicplayer/AlbumOverlay$Folder;)V
    .registers 2

    .line 49
    invoke-direct {p0, p1}, Lcom/example/musicplayer/AlbumOverlay;->showFolder(Lcom/example/musicplayer/AlbumOverlay$Folder;)V

    return-void
.end method

.method static synthetic access$500(Lcom/example/musicplayer/AlbumOverlay;)V
    .registers 1

    .line 49
    invoke-direct {p0}, Lcom/example/musicplayer/AlbumOverlay;->showAlbums()V

    return-void
.end method

.method static synthetic access$600(Lcom/example/musicplayer/AlbumOverlay;)Ljava/util/List;
    .registers 1

    .line 49
    invoke-direct {p0}, Lcom/example/musicplayer/AlbumOverlay;->currentlyShownTracks()Ljava/util/List;

    move-result-object p0

    return-object p0
.end method

.method static synthetic access$700(Lcom/example/musicplayer/AlbumOverlay;)V
    .registers 1

    .line 49
    invoke-direct {p0}, Lcom/example/musicplayer/AlbumOverlay;->showTabSettings()V

    return-void
.end method

.method static synthetic access$900(Lcom/example/musicplayer/AlbumOverlay;)V
    .registers 1

    .line 49
    invoke-direct {p0}, Lcom/example/musicplayer/AlbumOverlay;->showBookmarks()V

    return-void
.end method

.method private applyTabVisibility()V
    .registers 3

    .line 482
    iget-object v0, p0, Lcom/example/musicplayer/AlbumOverlay;->albumsLabel:Landroid/widget/TextView;

    iget-boolean v1, p0, Lcom/example/musicplayer/AlbumOverlay;->showAlbumsTab:Z

    invoke-static {v0, v1}, Lcom/example/musicplayer/AlbumOverlay;->setTabVisible(Landroid/widget/TextView;Z)V

    .line 483
    iget-object v0, p0, Lcom/example/musicplayer/AlbumOverlay;->artistsLabel:Landroid/widget/TextView;

    iget-boolean v1, p0, Lcom/example/musicplayer/AlbumOverlay;->showArtistsTab:Z

    invoke-static {v0, v1}, Lcom/example/musicplayer/AlbumOverlay;->setTabVisible(Landroid/widget/TextView;Z)V

    .line 484
    iget-object v0, p0, Lcom/example/musicplayer/AlbumOverlay;->foldersLabel:Landroid/widget/TextView;

    iget-boolean v1, p0, Lcom/example/musicplayer/AlbumOverlay;->showFoldersTab:Z

    invoke-static {v0, v1}, Lcom/example/musicplayer/AlbumOverlay;->setTabVisible(Landroid/widget/TextView;Z)V

    .line 485
    iget-object v0, p0, Lcom/example/musicplayer/AlbumOverlay;->bookmarksLabel:Landroid/widget/TextView;

    iget-boolean v1, p0, Lcom/example/musicplayer/AlbumOverlay;->showBookmarksTab:Z

    invoke-static {v0, v1}, Lcom/example/musicplayer/AlbumOverlay;->setTabVisible(Landroid/widget/TextView;Z)V

    return-void
.end method

.method private bookmarkEntries()Ljava/util/List;
    .registers 9
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()",
            "Ljava/util/List<",
            "Lcom/example/musicplayer/AlbumOverlay$BookmarkEntry;",
            ">;"
        }
    .end annotation

    .line 838
    new-instance v0, Ljava/util/ArrayList;

    invoke-direct {v0}, Ljava/util/ArrayList;-><init>()V

    .line 839
    iget-object v1, p0, Lcom/example/musicplayer/AlbumOverlay;->tracks:Ljava/util/List;

    invoke-interface {v1}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object v1

    :cond_b
    :goto_b
    invoke-interface {v1}, Ljava/util/Iterator;->hasNext()Z

    move-result v2

    if-eqz v2, :cond_49

    invoke-interface {v1}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Lcom/example/musicplayer/AlbumOverlay$Track;

    .line 840
    iget-object v3, p0, Lcom/example/musicplayer/AlbumOverlay;->bookmarks:Ljava/util/HashMap;

    iget-wide v4, v2, Lcom/example/musicplayer/AlbumOverlay$Track;->id:J

    invoke-static {v4, v5}, Ljava/lang/Long;->valueOf(J)Ljava/lang/Long;

    move-result-object v4

    invoke-virtual {v3, v4}, Ljava/util/HashMap;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v3

    check-cast v3, Ljava/util/List;

    if-nez v3, :cond_28

    goto :goto_b

    .line 844
    :cond_28
    invoke-interface {v3}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object v3

    :goto_2c
    invoke-interface {v3}, Ljava/util/Iterator;->hasNext()Z

    move-result v4

    if-eqz v4, :cond_b

    invoke-interface {v3}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v4

    check-cast v4, Ljava/lang/Long;

    .line 845
    new-instance v5, Lcom/example/musicplayer/AlbumOverlay$BookmarkEntry;

    invoke-direct {v5}, Lcom/example/musicplayer/AlbumOverlay$BookmarkEntry;-><init>()V

    .line 846
    iput-object v2, v5, Lcom/example/musicplayer/AlbumOverlay$BookmarkEntry;->track:Lcom/example/musicplayer/AlbumOverlay$Track;

    .line 847
    invoke-virtual {v4}, Ljava/lang/Long;->longValue()J

    move-result-wide v6

    iput-wide v6, v5, Lcom/example/musicplayer/AlbumOverlay$BookmarkEntry;->position:J

    .line 848
    invoke-virtual {v0, v5}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    goto :goto_2c

    :cond_49
    return-object v0
.end method

.method private bookmarkedTracks()Ljava/util/List;
    .registers 7
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()",
            "Ljava/util/List<",
            "Lcom/example/musicplayer/AlbumOverlay$Track;",
            ">;"
        }
    .end annotation

    .line 855
    new-instance v0, Ljava/util/ArrayList;

    invoke-direct {v0}, Ljava/util/ArrayList;-><init>()V

    .line 856
    iget-object v1, p0, Lcom/example/musicplayer/AlbumOverlay;->tracks:Ljava/util/List;

    invoke-interface {v1}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object v1

    :cond_b
    :goto_b
    invoke-interface {v1}, Ljava/util/Iterator;->hasNext()Z

    move-result v2

    if-eqz v2, :cond_29

    invoke-interface {v1}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Lcom/example/musicplayer/AlbumOverlay$Track;

    .line 857
    iget-object v3, p0, Lcom/example/musicplayer/AlbumOverlay;->bookmarkedIds:Ljava/util/Set;

    iget-wide v4, v2, Lcom/example/musicplayer/AlbumOverlay$Track;->id:J

    invoke-static {v4, v5}, Ljava/lang/Long;->valueOf(J)Ljava/lang/Long;

    move-result-object v4

    invoke-interface {v3, v4}, Ljava/util/Set;->contains(Ljava/lang/Object;)Z

    move-result v3

    if-eqz v3, :cond_b

    .line 858
    invoke-virtual {v0, v2}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    goto :goto_b

    :cond_29
    return-object v0
.end method

.method private buildArtists()V
    .registers 6

    .line 745
    iget-object v0, p0, Lcom/example/musicplayer/AlbumOverlay;->artists:Ljava/util/List;

    invoke-interface {v0}, Ljava/util/List;->clear()V

    .line 746
    new-instance v0, Ljava/util/HashMap;

    invoke-direct {v0}, Ljava/util/HashMap;-><init>()V

    .line 747
    iget-object v1, p0, Lcom/example/musicplayer/AlbumOverlay;->tracks:Ljava/util/List;

    invoke-interface {v1}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object v1

    :goto_10
    invoke-interface {v1}, Ljava/util/Iterator;->hasNext()Z

    move-result v2

    if-eqz v2, :cond_4b

    invoke-interface {v1}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Lcom/example/musicplayer/AlbumOverlay$Track;

    .line 748
    iget-object v3, v2, Lcom/example/musicplayer/AlbumOverlay$Track;->artist:Ljava/lang/String;

    if-eqz v3, :cond_2c

    iget-object v3, v2, Lcom/example/musicplayer/AlbumOverlay$Track;->artist:Ljava/lang/String;

    invoke-virtual {v3}, Ljava/lang/String;->length()I

    move-result v3

    if-nez v3, :cond_29

    goto :goto_2c

    :cond_29
    iget-object v3, v2, Lcom/example/musicplayer/AlbumOverlay$Track;->artist:Ljava/lang/String;

    goto :goto_2e

    :cond_2c
    :goto_2c
    const-string v3, "Unknown Artist"

    .line 749
    :goto_2e
    invoke-virtual {v0, v3}, Ljava/util/HashMap;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v4

    check-cast v4, Lcom/example/musicplayer/AlbumOverlay$Artist;

    if-nez v4, :cond_45

    .line 751
    new-instance v4, Lcom/example/musicplayer/AlbumOverlay$Artist;

    invoke-direct {v4}, Lcom/example/musicplayer/AlbumOverlay$Artist;-><init>()V

    .line 752
    iput-object v3, v4, Lcom/example/musicplayer/AlbumOverlay$Artist;->name:Ljava/lang/String;

    .line 753
    invoke-virtual {v0, v3, v4}, Ljava/util/HashMap;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 754
    iget-object v3, p0, Lcom/example/musicplayer/AlbumOverlay;->artists:Ljava/util/List;

    invoke-interface {v3, v4}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    .line 756
    :cond_45
    iget-object v3, v4, Lcom/example/musicplayer/AlbumOverlay$Artist;->tracks:Ljava/util/List;

    invoke-interface {v3, v2}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    goto :goto_10

    .line 758
    :cond_4b
    invoke-static {}, Ljava/util/Locale;->getDefault()Ljava/util/Locale;

    move-result-object v0

    invoke-static {v0}, Ljava/text/Collator;->getInstance(Ljava/util/Locale;)Ljava/text/Collator;

    move-result-object v0

    .line 759
    iget-object v1, p0, Lcom/example/musicplayer/AlbumOverlay;->artists:Ljava/util/List;

    new-instance v2, Lcom/example/musicplayer/AlbumOverlay$11;

    invoke-direct {v2, p0, v0}, Lcom/example/musicplayer/AlbumOverlay$11;-><init>(Lcom/example/musicplayer/AlbumOverlay;Ljava/text/Collator;)V

    invoke-static {v1, v2}, Ljava/util/Collections;->sort(Ljava/util/List;Ljava/util/Comparator;)V

    return-void
.end method

.method private buildFolders()V
    .registers 6

    .line 779
    iget-object v0, p0, Lcom/example/musicplayer/AlbumOverlay;->folders:Ljava/util/List;

    invoke-interface {v0}, Ljava/util/List;->clear()V

    .line 780
    new-instance v0, Ljava/util/HashMap;

    invoke-direct {v0}, Ljava/util/HashMap;-><init>()V

    .line 781
    iget-object v1, p0, Lcom/example/musicplayer/AlbumOverlay;->tracks:Ljava/util/List;

    invoke-interface {v1}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object v1

    :goto_10
    invoke-interface {v1}, Ljava/util/Iterator;->hasNext()Z

    move-result v2

    if-eqz v2, :cond_42

    invoke-interface {v1}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Lcom/example/musicplayer/AlbumOverlay$Track;

    .line 782
    iget-object v3, v2, Lcom/example/musicplayer/AlbumOverlay$Track;->folder:Ljava/lang/String;

    if-nez v3, :cond_23

    const-string v3, "Unknown folder"

    goto :goto_25

    :cond_23
    iget-object v3, v2, Lcom/example/musicplayer/AlbumOverlay$Track;->folder:Ljava/lang/String;

    .line 783
    :goto_25
    invoke-virtual {v0, v3}, Ljava/util/HashMap;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v4

    check-cast v4, Lcom/example/musicplayer/AlbumOverlay$Folder;

    if-nez v4, :cond_3c

    .line 785
    new-instance v4, Lcom/example/musicplayer/AlbumOverlay$Folder;

    invoke-direct {v4}, Lcom/example/musicplayer/AlbumOverlay$Folder;-><init>()V

    .line 786
    iput-object v3, v4, Lcom/example/musicplayer/AlbumOverlay$Folder;->path:Ljava/lang/String;

    .line 787
    invoke-virtual {v0, v3, v4}, Ljava/util/HashMap;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 788
    iget-object v3, p0, Lcom/example/musicplayer/AlbumOverlay;->folders:Ljava/util/List;

    invoke-interface {v3, v4}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    .line 790
    :cond_3c
    iget-object v3, v4, Lcom/example/musicplayer/AlbumOverlay$Folder;->tracks:Ljava/util/List;

    invoke-interface {v3, v2}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    goto :goto_10

    .line 792
    :cond_42
    iget-object v0, p0, Lcom/example/musicplayer/AlbumOverlay;->folders:Ljava/util/List;

    new-instance v1, Lcom/example/musicplayer/AlbumOverlay$12;

    invoke-direct {v1, p0}, Lcom/example/musicplayer/AlbumOverlay$12;-><init>(Lcom/example/musicplayer/AlbumOverlay;)V

    invoke-static {v0, v1}, Ljava/util/Collections;->sort(Ljava/util/List;Ljava/util/Comparator;)V

    return-void
.end method

.method private buildUi()V
    .registers 17

    move-object/from16 v0, p0

    .line 286
    invoke-direct {v0}, Lcom/example/musicplayer/AlbumOverlay;->readTabSettings()V

    .line 287
    new-instance v1, Landroid/widget/FrameLayout;

    invoke-virtual {v0}, Lcom/example/musicplayer/AlbumOverlay;->getContext()Landroid/content/Context;

    move-result-object v2

    invoke-direct {v1, v2}, Landroid/widget/FrameLayout;-><init>(Landroid/content/Context;)V

    const v2, -0xf0eeeb

    .line 288
    invoke-virtual {v1, v2}, Landroid/widget/FrameLayout;->setBackgroundColor(I)V

    .line 290
    new-instance v3, Landroid/widget/LinearLayout;

    invoke-virtual {v0}, Lcom/example/musicplayer/AlbumOverlay;->getContext()Landroid/content/Context;

    move-result-object v4

    invoke-direct {v3, v4}, Landroid/widget/LinearLayout;-><init>(Landroid/content/Context;)V

    const/4 v4, 0x1

    .line 291
    invoke-virtual {v3, v4}, Landroid/widget/LinearLayout;->setOrientation(I)V

    .line 292
    new-instance v5, Landroid/widget/FrameLayout$LayoutParams;

    const/4 v6, -0x1

    invoke-direct {v5, v6, v6}, Landroid/widget/FrameLayout$LayoutParams;-><init>(II)V

    invoke-virtual {v1, v3, v5}, Landroid/widget/FrameLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    .line 296
    new-instance v5, Landroid/widget/LinearLayout;

    invoke-virtual {v0}, Lcom/example/musicplayer/AlbumOverlay;->getContext()Landroid/content/Context;

    move-result-object v7

    invoke-direct {v5, v7}, Landroid/widget/LinearLayout;-><init>(Landroid/content/Context;)V

    iput-object v5, v0, Lcom/example/musicplayer/AlbumOverlay;->header:Landroid/widget/LinearLayout;

    .line 297
    invoke-virtual {v5, v4}, Landroid/widget/LinearLayout;->setOrientation(I)V

    .line 298
    iget-object v5, v0, Lcom/example/musicplayer/AlbumOverlay;->header:Landroid/widget/LinearLayout;

    const/16 v7, 0x14

    invoke-direct {v0, v7}, Lcom/example/musicplayer/AlbumOverlay;->dp(I)I

    move-result v8

    const/16 v9, 0x12

    invoke-direct {v0, v9}, Lcom/example/musicplayer/AlbumOverlay;->dp(I)I

    move-result v9

    invoke-direct {v0, v7}, Lcom/example/musicplayer/AlbumOverlay;->dp(I)I

    move-result v10

    const/4 v11, 0x0

    invoke-virtual {v5, v8, v9, v10, v11}, Landroid/widget/LinearLayout;->setPadding(IIII)V

    .line 299
    iget-object v5, v0, Lcom/example/musicplayer/AlbumOverlay;->header:Landroid/widget/LinearLayout;

    new-instance v8, Landroid/widget/LinearLayout$LayoutParams;

    const/4 v9, -0x2

    invoke-direct {v8, v6, v9}, Landroid/widget/LinearLayout$LayoutParams;-><init>(II)V

    invoke-virtual {v3, v5, v8}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    .line 302
    new-instance v5, Landroid/widget/LinearLayout;

    invoke-virtual {v0}, Lcom/example/musicplayer/AlbumOverlay;->getContext()Landroid/content/Context;

    move-result-object v8

    invoke-direct {v5, v8}, Landroid/widget/LinearLayout;-><init>(Landroid/content/Context;)V

    iput-object v5, v0, Lcom/example/musicplayer/AlbumOverlay;->topRow:Landroid/widget/LinearLayout;

    .line 303
    invoke-virtual {v5, v11}, Landroid/widget/LinearLayout;->setOrientation(I)V

    .line 304
    iget-object v5, v0, Lcom/example/musicplayer/AlbumOverlay;->topRow:Landroid/widget/LinearLayout;

    const/16 v8, 0x10

    invoke-virtual {v5, v8}, Landroid/widget/LinearLayout;->setGravity(I)V

    .line 305
    iget-object v5, v0, Lcom/example/musicplayer/AlbumOverlay;->header:Landroid/widget/LinearLayout;

    iget-object v10, v0, Lcom/example/musicplayer/AlbumOverlay;->topRow:Landroid/widget/LinearLayout;

    new-instance v12, Landroid/widget/LinearLayout$LayoutParams;

    invoke-direct {v12, v6, v9}, Landroid/widget/LinearLayout$LayoutParams;-><init>(II)V

    invoke-virtual {v5, v10, v12}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    .line 308
    const-string v5, "\u2039"

    const/high16 v10, 0x41f00000    # 30.0f

    const v12, -0xd0b08

    invoke-direct {v0, v5, v10, v12, v4}, Lcom/example/musicplayer/AlbumOverlay;->label(Ljava/lang/String;FIZ)Landroid/widget/TextView;

    move-result-object v5

    iput-object v5, v0, Lcom/example/musicplayer/AlbumOverlay;->backView:Landroid/widget/TextView;

    const/16 v10, 0xe

    .line 309
    invoke-direct {v0, v10}, Lcom/example/musicplayer/AlbumOverlay;->dp(I)I

    move-result v13

    const/4 v14, 0x2

    invoke-direct {v0, v14}, Lcom/example/musicplayer/AlbumOverlay;->dp(I)I

    move-result v15

    invoke-virtual {v5, v11, v11, v13, v15}, Landroid/widget/TextView;->setPadding(IIII)V

    .line 310
    iget-object v5, v0, Lcom/example/musicplayer/AlbumOverlay;->backView:Landroid/widget/TextView;

    const/16 v13, 0x8

    invoke-virtual {v5, v13}, Landroid/widget/TextView;->setVisibility(I)V

    .line 311
    iget-object v5, v0, Lcom/example/musicplayer/AlbumOverlay;->backView:Landroid/widget/TextView;

    new-instance v15, Lcom/example/musicplayer/AlbumOverlay$2;

    invoke-direct {v15, v0}, Lcom/example/musicplayer/AlbumOverlay$2;-><init>(Lcom/example/musicplayer/AlbumOverlay;)V

    invoke-virtual {v5, v15}, Landroid/widget/TextView;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    .line 324
    iget-object v5, v0, Lcom/example/musicplayer/AlbumOverlay;->topRow:Landroid/widget/LinearLayout;

    iget-object v15, v0, Lcom/example/musicplayer/AlbumOverlay;->backView:Landroid/widget/TextView;

    invoke-virtual {v5, v15}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V

    .line 326
    new-instance v5, Landroid/widget/LinearLayout;

    invoke-virtual {v0}, Lcom/example/musicplayer/AlbumOverlay;->getContext()Landroid/content/Context;

    move-result-object v15

    invoke-direct {v5, v15}, Landroid/widget/LinearLayout;-><init>(Landroid/content/Context;)V

    .line 327
    invoke-virtual {v5, v4}, Landroid/widget/LinearLayout;->setOrientation(I)V

    .line 328
    iget-object v15, v0, Lcom/example/musicplayer/AlbumOverlay;->topRow:Landroid/widget/LinearLayout;

    new-instance v2, Landroid/widget/LinearLayout$LayoutParams;

    const/high16 v6, 0x3f800000    # 1.0f

    invoke-direct {v2, v11, v9, v6}, Landroid/widget/LinearLayout$LayoutParams;-><init>(IIF)V

    invoke-virtual {v15, v5, v2}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    .line 331
    const-string v2, "Library"

    const/high16 v15, 0x41c80000    # 25.0f

    invoke-direct {v0, v2, v15, v12, v4}, Lcom/example/musicplayer/AlbumOverlay;->label(Ljava/lang/String;FIZ)Landroid/widget/TextView;

    move-result-object v2

    iput-object v2, v0, Lcom/example/musicplayer/AlbumOverlay;->titleView:Landroid/widget/TextView;

    .line 332
    invoke-virtual {v5, v2}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V

    .line 334
    const-string v2, ""

    const/high16 v12, 0x41480000    # 12.5f

    const v15, -0x655c51

    invoke-direct {v0, v2, v12, v15, v11}, Lcom/example/musicplayer/AlbumOverlay;->label(Ljava/lang/String;FIZ)Landroid/widget/TextView;

    move-result-object v12

    iput-object v12, v0, Lcom/example/musicplayer/AlbumOverlay;->subtitleView:Landroid/widget/TextView;

    .line 335
    invoke-direct {v0, v14}, Lcom/example/musicplayer/AlbumOverlay;->dp(I)I

    move-result v6

    invoke-virtual {v12, v11, v6, v11, v11}, Landroid/widget/TextView;->setPadding(IIII)V

    .line 336
    iget-object v6, v0, Lcom/example/musicplayer/AlbumOverlay;->subtitleView:Landroid/widget/TextView;

    invoke-virtual {v5, v6}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V

    const/high16 v5, 0x41500000    # 13.0f

    const v6, -0x83a301

    .line 338
    const-string v12, "Play all"

    invoke-direct {v0, v12, v5, v6, v4}, Lcom/example/musicplayer/AlbumOverlay;->label(Ljava/lang/String;FIZ)Landroid/widget/TextView;

    move-result-object v5

    .line 339
    invoke-direct {v0, v10}, Lcom/example/musicplayer/AlbumOverlay;->dp(I)I

    move-result v6

    invoke-direct {v0, v13}, Lcom/example/musicplayer/AlbumOverlay;->dp(I)I

    move-result v12

    invoke-direct {v0, v10}, Lcom/example/musicplayer/AlbumOverlay;->dp(I)I

    move-result v4

    invoke-direct {v0, v13}, Lcom/example/musicplayer/AlbumOverlay;->dp(I)I

    move-result v13

    invoke-virtual {v5, v6, v12, v4, v13}, Landroid/widget/TextView;->setPadding(IIII)V

    const v4, -0xe7e3de

    .line 340
    invoke-direct {v0, v4, v7}, Lcom/example/musicplayer/AlbumOverlay;->rounded(II)Landroid/graphics/drawable/GradientDrawable;

    move-result-object v4

    invoke-virtual {v5, v4}, Landroid/widget/TextView;->setBackground(Landroid/graphics/drawable/Drawable;)V

    .line 341
    new-instance v4, Lcom/example/musicplayer/AlbumOverlay$3;

    invoke-direct {v4, v0}, Lcom/example/musicplayer/AlbumOverlay$3;-><init>(Lcom/example/musicplayer/AlbumOverlay;)V

    invoke-virtual {v5, v4}, Landroid/widget/TextView;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    .line 350
    iget-object v4, v0, Lcom/example/musicplayer/AlbumOverlay;->topRow:Landroid/widget/LinearLayout;

    invoke-virtual {v4, v5}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V

    .line 352
    const-string v4, "\u2699"

    const/high16 v5, 0x41a00000    # 20.0f

    invoke-direct {v0, v4, v5, v15, v11}, Lcom/example/musicplayer/AlbumOverlay;->label(Ljava/lang/String;FIZ)Landroid/widget/TextView;

    move-result-object v4

    iput-object v4, v0, Lcom/example/musicplayer/AlbumOverlay;->settingsView:Landroid/widget/TextView;

    .line 353
    invoke-direct {v0, v10}, Lcom/example/musicplayer/AlbumOverlay;->dp(I)I

    move-result v5

    const/4 v6, 0x6

    invoke-direct {v0, v6}, Lcom/example/musicplayer/AlbumOverlay;->dp(I)I

    move-result v7

    const/4 v10, 0x4

    invoke-direct {v0, v10}, Lcom/example/musicplayer/AlbumOverlay;->dp(I)I

    move-result v12

    invoke-direct {v0, v6}, Lcom/example/musicplayer/AlbumOverlay;->dp(I)I

    move-result v6

    invoke-virtual {v4, v5, v7, v12, v6}, Landroid/widget/TextView;->setPadding(IIII)V

    .line 354
    iget-object v4, v0, Lcom/example/musicplayer/AlbumOverlay;->settingsView:Landroid/widget/TextView;

    new-instance v5, Lcom/example/musicplayer/AlbumOverlay$4;

    invoke-direct {v5, v0}, Lcom/example/musicplayer/AlbumOverlay$4;-><init>(Lcom/example/musicplayer/AlbumOverlay;)V

    invoke-virtual {v4, v5}, Landroid/widget/TextView;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    .line 360
    iget-object v4, v0, Lcom/example/musicplayer/AlbumOverlay;->topRow:Landroid/widget/LinearLayout;

    iget-object v5, v0, Lcom/example/musicplayer/AlbumOverlay;->settingsView:Landroid/widget/TextView;

    invoke-virtual {v4, v5}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V

    .line 363
    new-instance v4, Landroid/widget/LinearLayout;

    invoke-virtual {v0}, Lcom/example/musicplayer/AlbumOverlay;->getContext()Landroid/content/Context;

    move-result-object v5

    invoke-direct {v4, v5}, Landroid/widget/LinearLayout;-><init>(Landroid/content/Context;)V

    .line 364
    invoke-virtual {v4, v11}, Landroid/widget/LinearLayout;->setOrientation(I)V

    .line 365
    invoke-direct {v0, v8}, Lcom/example/musicplayer/AlbumOverlay;->dp(I)I

    move-result v5

    invoke-virtual {v4, v11, v5, v11, v11}, Landroid/widget/LinearLayout;->setPadding(IIII)V

    .line 366
    iget-object v5, v0, Lcom/example/musicplayer/AlbumOverlay;->header:Landroid/widget/LinearLayout;

    new-instance v6, Landroid/widget/LinearLayout$LayoutParams;

    const/4 v7, -0x1

    invoke-direct {v6, v7, v9}, Landroid/widget/LinearLayout$LayoutParams;-><init>(II)V

    invoke-virtual {v5, v4, v6}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    .line 369
    const-string v5, "Albums"

    invoke-direct {v0, v4, v5, v11}, Lcom/example/musicplayer/AlbumOverlay;->makeTabLabel(Landroid/widget/LinearLayout;Ljava/lang/String;I)Landroid/widget/TextView;

    move-result-object v5

    iput-object v5, v0, Lcom/example/musicplayer/AlbumOverlay;->albumsLabel:Landroid/widget/TextView;

    .line 370
    const-string v5, "Artists"

    const/4 v6, 0x3

    invoke-direct {v0, v4, v5, v6}, Lcom/example/musicplayer/AlbumOverlay;->makeTabLabel(Landroid/widget/LinearLayout;Ljava/lang/String;I)Landroid/widget/TextView;

    move-result-object v5

    iput-object v5, v0, Lcom/example/musicplayer/AlbumOverlay;->artistsLabel:Landroid/widget/TextView;

    .line 371
    const-string v5, "Folders"

    invoke-direct {v0, v4, v5, v10}, Lcom/example/musicplayer/AlbumOverlay;->makeTabLabel(Landroid/widget/LinearLayout;Ljava/lang/String;I)Landroid/widget/TextView;

    move-result-object v5

    iput-object v5, v0, Lcom/example/musicplayer/AlbumOverlay;->foldersLabel:Landroid/widget/TextView;

    .line 372
    const-string v5, "Bookmarks"

    invoke-direct {v0, v4, v5, v14}, Lcom/example/musicplayer/AlbumOverlay;->makeTabLabel(Landroid/widget/LinearLayout;Ljava/lang/String;I)Landroid/widget/TextView;

    move-result-object v4

    iput-object v4, v0, Lcom/example/musicplayer/AlbumOverlay;->bookmarksLabel:Landroid/widget/TextView;

    .line 374
    new-instance v4, Landroid/view/View;

    invoke-virtual {v0}, Lcom/example/musicplayer/AlbumOverlay;->getContext()Landroid/content/Context;

    move-result-object v5

    invoke-direct {v4, v5}, Landroid/view/View;-><init>(Landroid/content/Context;)V

    iput-object v4, v0, Lcom/example/musicplayer/AlbumOverlay;->albumsUnderline:Landroid/view/View;

    .line 375
    new-instance v4, Landroid/view/View;

    invoke-virtual {v0}, Lcom/example/musicplayer/AlbumOverlay;->getContext()Landroid/content/Context;

    move-result-object v5

    invoke-direct {v4, v5}, Landroid/view/View;-><init>(Landroid/content/Context;)V

    iput-object v4, v0, Lcom/example/musicplayer/AlbumOverlay;->bookmarksUnderline:Landroid/view/View;

    .line 376
    iget-object v4, v0, Lcom/example/musicplayer/AlbumOverlay;->albumsLabel:Landroid/widget/TextView;

    invoke-virtual {v4}, Landroid/widget/TextView;->getParent()Landroid/view/ViewParent;

    move-result-object v4

    check-cast v4, Landroid/view/ViewGroup;

    iget-object v5, v0, Lcom/example/musicplayer/AlbumOverlay;->albumsUnderline:Landroid/view/View;

    invoke-virtual {v4, v5}, Landroid/view/ViewGroup;->setTag(Ljava/lang/Object;)V

    .line 377
    iget-object v4, v0, Lcom/example/musicplayer/AlbumOverlay;->bookmarksLabel:Landroid/widget/TextView;

    invoke-virtual {v4}, Landroid/widget/TextView;->getParent()Landroid/view/ViewParent;

    move-result-object v4

    check-cast v4, Landroid/view/ViewGroup;

    iget-object v5, v0, Lcom/example/musicplayer/AlbumOverlay;->bookmarksUnderline:Landroid/view/View;

    invoke-virtual {v4, v5}, Landroid/view/ViewGroup;->setTag(Ljava/lang/Object;)V

    .line 380
    new-instance v4, Landroid/widget/FrameLayout;

    invoke-virtual {v0}, Lcom/example/musicplayer/AlbumOverlay;->getContext()Landroid/content/Context;

    move-result-object v5

    invoke-direct {v4, v5}, Landroid/widget/FrameLayout;-><init>(Landroid/content/Context;)V

    .line 381
    new-instance v5, Landroid/widget/LinearLayout$LayoutParams;

    const/high16 v6, 0x3f800000    # 1.0f

    const/4 v7, -0x1

    invoke-direct {v5, v7, v11, v6}, Landroid/widget/LinearLayout$LayoutParams;-><init>(IIF)V

    invoke-virtual {v3, v4, v5}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    .line 384
    new-instance v3, Landroid/widget/ListView;

    invoke-virtual {v0}, Lcom/example/musicplayer/AlbumOverlay;->getContext()Landroid/content/Context;

    move-result-object v5

    invoke-direct {v3, v5}, Landroid/widget/ListView;-><init>(Landroid/content/Context;)V

    iput-object v3, v0, Lcom/example/musicplayer/AlbumOverlay;->list:Landroid/widget/ListView;

    const/4 v5, 0x0

    .line 385
    invoke-virtual {v3, v5}, Landroid/widget/ListView;->setDivider(Landroid/graphics/drawable/Drawable;)V

    .line 386
    iget-object v3, v0, Lcom/example/musicplayer/AlbumOverlay;->list:Landroid/widget/ListView;

    invoke-virtual {v3, v11}, Landroid/widget/ListView;->setDividerHeight(I)V

    .line 387
    iget-object v3, v0, Lcom/example/musicplayer/AlbumOverlay;->list:Landroid/widget/ListView;

    const v6, -0xf0eeeb

    invoke-virtual {v3, v6}, Landroid/widget/ListView;->setBackgroundColor(I)V

    .line 388
    iget-object v3, v0, Lcom/example/musicplayer/AlbumOverlay;->list:Landroid/widget/ListView;

    invoke-virtual {v3, v11}, Landroid/widget/ListView;->setVerticalScrollBarEnabled(Z)V

    .line 389
    iget-object v3, v0, Lcom/example/musicplayer/AlbumOverlay;->list:Landroid/widget/ListView;

    new-instance v6, Lcom/example/musicplayer/AlbumOverlay$RowAdapter;

    invoke-direct {v6, v0, v5}, Lcom/example/musicplayer/AlbumOverlay$RowAdapter;-><init>(Lcom/example/musicplayer/AlbumOverlay;Lcom/example/musicplayer/AlbumOverlay$1;)V

    invoke-virtual {v3, v6}, Landroid/widget/ListView;->setAdapter(Landroid/widget/ListAdapter;)V

    .line 390
    iget-object v3, v0, Lcom/example/musicplayer/AlbumOverlay;->list:Landroid/widget/ListView;

    new-instance v5, Landroid/widget/FrameLayout$LayoutParams;

    const/4 v7, -0x1

    invoke-direct {v5, v7, v7}, Landroid/widget/FrameLayout$LayoutParams;-><init>(II)V

    invoke-virtual {v4, v3, v5}, Landroid/widget/FrameLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    const/high16 v3, 0x41600000    # 14.0f

    .line 393
    invoke-direct {v0, v2, v3, v15, v11}, Lcom/example/musicplayer/AlbumOverlay;->label(Ljava/lang/String;FIZ)Landroid/widget/TextView;

    move-result-object v2

    iput-object v2, v0, Lcom/example/musicplayer/AlbumOverlay;->emptyView:Landroid/widget/TextView;

    const/4 v3, 0x1

    .line 394
    invoke-virtual {v2, v3}, Landroid/widget/TextView;->setGravity(I)V

    .line 395
    iget-object v2, v0, Lcom/example/musicplayer/AlbumOverlay;->emptyView:Landroid/widget/TextView;

    const/16 v3, 0x18

    invoke-direct {v0, v3}, Lcom/example/musicplayer/AlbumOverlay;->dp(I)I

    move-result v5

    const/16 v6, 0x3c

    invoke-direct {v0, v6}, Lcom/example/musicplayer/AlbumOverlay;->dp(I)I

    move-result v6

    invoke-direct {v0, v3}, Lcom/example/musicplayer/AlbumOverlay;->dp(I)I

    move-result v3

    invoke-virtual {v2, v5, v6, v3, v11}, Landroid/widget/TextView;->setPadding(IIII)V

    .line 396
    iget-object v2, v0, Lcom/example/musicplayer/AlbumOverlay;->emptyView:Landroid/widget/TextView;

    new-instance v3, Landroid/widget/FrameLayout$LayoutParams;

    const/4 v7, -0x1

    invoke-direct {v3, v7, v9}, Landroid/widget/FrameLayout$LayoutParams;-><init>(II)V

    invoke-virtual {v4, v2, v3}, Landroid/widget/FrameLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    .line 399
    iput-object v1, v0, Lcom/example/musicplayer/AlbumOverlay;->rootView:Landroid/widget/FrameLayout;

    .line 400
    invoke-direct {v0}, Lcom/example/musicplayer/AlbumOverlay;->applyTabVisibility()V

    .line 401
    new-instance v2, Landroid/widget/FrameLayout$LayoutParams;

    invoke-direct {v2, v7, v7}, Landroid/widget/FrameLayout$LayoutParams;-><init>(II)V

    invoke-virtual {v0, v1, v2}, Lcom/example/musicplayer/AlbumOverlay;->setContentView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    return-void
.end method

.method private cachedArt(J)Landroid/graphics/Bitmap;
    .registers 5

    const-wide/16 v0, 0x0

    cmp-long v0, p1, v0

    if-gez v0, :cond_8

    const/4 p1, 0x0

    return-object p1

    .line 884
    :cond_8
    iget-object v0, p0, Lcom/example/musicplayer/AlbumOverlay;->artCache:Ljava/util/HashMap;

    monitor-enter v0

    .line 885
    :try_start_b
    iget-object v1, p0, Lcom/example/musicplayer/AlbumOverlay;->artCache:Ljava/util/HashMap;

    invoke-static {p1, p2}, Ljava/lang/Long;->valueOf(J)Ljava/lang/Long;

    move-result-object p1

    invoke-virtual {v1, p1}, Ljava/util/HashMap;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object p1

    check-cast p1, Landroid/graphics/Bitmap;

    monitor-exit v0

    return-object p1

    :catchall_19
    move-exception p1

    .line 886
    monitor-exit v0
    :try_end_1b
    .catchall {:try_start_b .. :try_end_1b} :catchall_19

    throw p1
.end method

.method private currentlyShownTracks()Ljava/util/List;
    .registers 4
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()",
            "Ljava/util/List<",
            "Lcom/example/musicplayer/AlbumOverlay$Track;",
            ">;"
        }
    .end annotation

    .line 865
    iget v0, p0, Lcom/example/musicplayer/AlbumOverlay;->mode:I

    const/4 v1, 0x1

    if-ne v0, v1, :cond_c

    iget-object v1, p0, Lcom/example/musicplayer/AlbumOverlay;->currentAlbum:Lcom/example/musicplayer/AlbumOverlay$Album;

    if-eqz v1, :cond_c

    .line 866
    iget-object v0, v1, Lcom/example/musicplayer/AlbumOverlay$Album;->tracks:Ljava/util/List;

    return-object v0

    :cond_c
    const/4 v1, 0x2

    if-ne v0, v1, :cond_2f

    .line 869
    new-instance v0, Ljava/util/ArrayList;

    invoke-direct {v0}, Ljava/util/ArrayList;-><init>()V

    .line 870
    invoke-direct {p0}, Lcom/example/musicplayer/AlbumOverlay;->bookmarkEntries()Ljava/util/List;

    move-result-object v1

    invoke-interface {v1}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object v1

    :goto_1c
    invoke-interface {v1}, Ljava/util/Iterator;->hasNext()Z

    move-result v2

    if-eqz v2, :cond_2e

    invoke-interface {v1}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Lcom/example/musicplayer/AlbumOverlay$BookmarkEntry;

    .line 871
    iget-object v2, v2, Lcom/example/musicplayer/AlbumOverlay$BookmarkEntry;->track:Lcom/example/musicplayer/AlbumOverlay$Track;

    invoke-virtual {v0, v2}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    goto :goto_1c

    :cond_2e
    return-object v0

    .line 875
    :cond_2f
    iget-object v0, p0, Lcom/example/musicplayer/AlbumOverlay;->tracks:Ljava/util/List;

    return-object v0
.end method

.method private dp(I)I
    .registers 4

    int-to-float p1, p1

    .line 264
    invoke-virtual {p0}, Lcom/example/musicplayer/AlbumOverlay;->getContext()Landroid/content/Context;

    move-result-object v0

    invoke-virtual {v0}, Landroid/content/Context;->getResources()Landroid/content/res/Resources;

    move-result-object v0

    invoke-virtual {v0}, Landroid/content/res/Resources;->getDisplayMetrics()Landroid/util/DisplayMetrics;

    move-result-object v0

    const/4 v1, 0x1

    invoke-static {v1, p1, v0}, Landroid/util/TypedValue;->applyDimension(IFLandroid/util/DisplayMetrics;)F

    move-result p1

    float-to-int p1, p1

    return p1
.end method

.method private static folderName(Ljava/lang/String;)Ljava/lang/String;
    .registers 3

    if-eqz p0, :cond_1e

    .line 821
    invoke-virtual {p0}, Ljava/lang/String;->length()I

    move-result v0

    if-nez v0, :cond_9

    goto :goto_1e

    :cond_9
    const/16 v0, 0x2f

    .line 824
    invoke-virtual {p0, v0}, Ljava/lang/String;->lastIndexOf(I)I

    move-result v0

    if-ltz v0, :cond_1d

    add-int/lit8 v0, v0, 0x1

    .line 825
    invoke-virtual {p0}, Ljava/lang/String;->length()I

    move-result v1

    if-ge v0, v1, :cond_1d

    invoke-virtual {p0, v0}, Ljava/lang/String;->substring(I)Ljava/lang/String;

    move-result-object p0

    :cond_1d
    return-object p0

    .line 822
    :cond_1e
    :goto_1e
    const-string p0, "Unknown folder"

    return-object p0
.end method

.method private static formatDuration(J)Ljava/lang/String;
    .registers 12

    const-wide/16 v0, 0x0

    cmp-long v2, p0, v0

    if-gtz v2, :cond_9

    .line 1334
    const-string p0, "--:--"

    return-object p0

    :cond_9
    const-wide/16 v2, 0x3e8

    .line 1336
    div-long/2addr p0, v2

    const-wide/16 v2, 0xe10

    .line 1337
    div-long v4, p0, v2

    .line 1338
    rem-long v2, p0, v2

    const-wide/16 v6, 0x3c

    div-long/2addr v2, v6

    .line 1339
    rem-long/2addr p0, v6

    cmp-long v0, v4, v0

    .line 1340
    const-string v1, "0"

    const-string v6, ""

    const-wide/16 v7, 0xa

    const-string v9, ":"

    if-lez v0, :cond_4e

    .line 1341
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v0, v4, v5}, Ljava/lang/StringBuilder;->append(J)Ljava/lang/StringBuilder;

    invoke-virtual {v0, v9}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    cmp-long v4, v2, v7

    if-gez v4, :cond_33

    move-object v4, v1

    goto :goto_34

    :cond_33
    move-object v4, v6

    :goto_34
    invoke-virtual {v0, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0, v2, v3}, Ljava/lang/StringBuilder;->append(J)Ljava/lang/StringBuilder;

    invoke-virtual {v0, v9}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    cmp-long v2, p0, v7

    if-gez v2, :cond_42

    goto :goto_43

    :cond_42
    move-object v1, v6

    :goto_43
    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0, p0, p1}, Ljava/lang/StringBuilder;->append(J)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p0

    return-object p0

    .line 1343
    :cond_4e
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v0, v2, v3}, Ljava/lang/StringBuilder;->append(J)Ljava/lang/StringBuilder;

    invoke-virtual {v0, v9}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    cmp-long v2, p0, v7

    if-gez v2, :cond_5e

    goto :goto_5f

    :cond_5e
    move-object v1, v6

    :goto_5f
    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0, p0, p1}, Ljava/lang/StringBuilder;->append(J)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p0

    return-object p0
.end method

.method public static install(Landroid/app/Application;)V
    .registers 2

    if-nez p0, :cond_3

    goto :goto_b

    .line 147
    :cond_3
    :try_start_3
    new-instance v0, Lcom/example/musicplayer/AlbumOverlay$1;

    invoke-direct {v0}, Lcom/example/musicplayer/AlbumOverlay$1;-><init>()V

    invoke-virtual {p0, v0}, Landroid/app/Application;->registerActivityLifecycleCallbacks(Landroid/app/Application$ActivityLifecycleCallbacks;)V
    :try_end_b
    .catchall {:try_start_3 .. :try_end_b} :catchall_b

    :catchall_b
    :goto_b
    return-void
.end method

.method private label(Ljava/lang/String;FIZ)Landroid/widget/TextView;
    .registers 7

    .line 268
    new-instance v0, Landroid/widget/TextView;

    invoke-virtual {p0}, Lcom/example/musicplayer/AlbumOverlay;->getContext()Landroid/content/Context;

    move-result-object v1

    invoke-direct {v0, v1}, Landroid/widget/TextView;-><init>(Landroid/content/Context;)V

    .line 269
    invoke-virtual {v0, p1}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    .line 270
    invoke-virtual {v0, p2}, Landroid/widget/TextView;->setTextSize(F)V

    .line 271
    invoke-virtual {v0, p3}, Landroid/widget/TextView;->setTextColor(I)V

    if-eqz p4, :cond_19

    .line 273
    sget-object p1, Landroid/graphics/Typeface;->DEFAULT_BOLD:Landroid/graphics/Typeface;

    invoke-virtual {v0, p1}, Landroid/widget/TextView;->setTypeface(Landroid/graphics/Typeface;)V

    :cond_19
    return-object v0
.end method

.method private loadLibrary()V
    .registers 4

    .line 575
    const-string v0, "Library"

    const-string v1, "Loading\u2026"

    const/4 v2, 0x0

    invoke-direct {p0, v0, v1, v2}, Lcom/example/musicplayer/AlbumOverlay;->setHeader(Ljava/lang/String;Ljava/lang/String;Z)V

    .line 576
    iget-object v0, p0, Lcom/example/musicplayer/AlbumOverlay;->emptyView:Landroid/widget/TextView;

    invoke-virtual {v0, v2}, Landroid/widget/TextView;->setVisibility(I)V

    .line 577
    iget-object v0, p0, Lcom/example/musicplayer/AlbumOverlay;->emptyView:Landroid/widget/TextView;

    const-string v1, "Loading library\u2026"

    invoke-virtual {v0, v1}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    .line 578
    new-instance v0, Ljava/lang/Thread;

    new-instance v1, Lcom/example/musicplayer/AlbumOverlay$8;

    invoke-direct {v1, p0}, Lcom/example/musicplayer/AlbumOverlay$8;-><init>(Lcom/example/musicplayer/AlbumOverlay;)V

    const-string v2, "album-loader"

    invoke-direct {v0, v1, v2}, Ljava/lang/Thread;-><init>(Ljava/lang/Runnable;Ljava/lang/String;)V

    .line 598
    invoke-virtual {v0}, Ljava/lang/Thread;->start()V

    return-void
.end method

.method private makeTabLabel(Landroid/widget/LinearLayout;Ljava/lang/String;I)Landroid/widget/TextView;
    .registers 8

    .line 406
    new-instance v0, Landroid/widget/LinearLayout;

    invoke-virtual {p0}, Lcom/example/musicplayer/AlbumOverlay;->getContext()Landroid/content/Context;

    move-result-object v1

    invoke-direct {v0, v1}, Landroid/widget/LinearLayout;-><init>(Landroid/content/Context;)V

    const/4 v1, 0x1

    .line 407
    invoke-virtual {v0, v1}, Landroid/widget/LinearLayout;->setOrientation(I)V

    .line 408
    new-instance v2, Landroid/widget/LinearLayout$LayoutParams;

    const/4 v3, -0x2

    invoke-direct {v2, v3, v3}, Landroid/widget/LinearLayout$LayoutParams;-><init>(II)V

    const/16 v3, 0x16

    .line 410
    invoke-direct {p0, v3}, Lcom/example/musicplayer/AlbumOverlay;->dp(I)I

    move-result v3

    iput v3, v2, Landroid/widget/LinearLayout$LayoutParams;->rightMargin:I

    .line 411
    invoke-virtual {p1, v0, v2}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    const/high16 p1, 0x41700000    # 15.0f

    const v2, -0x655c51

    .line 413
    invoke-direct {p0, p2, p1, v2, v1}, Lcom/example/musicplayer/AlbumOverlay;->label(Ljava/lang/String;FIZ)Landroid/widget/TextView;

    move-result-object p1

    const/16 p2, 0x8

    .line 414
    invoke-direct {p0, p2}, Lcom/example/musicplayer/AlbumOverlay;->dp(I)I

    move-result p2

    const/4 v1, 0x0

    invoke-virtual {p1, v1, v1, v1, p2}, Landroid/widget/TextView;->setPadding(IIII)V

    .line 415
    invoke-virtual {v0, p1}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V

    .line 417
    new-instance p2, Landroid/view/View;

    invoke-virtual {p0}, Lcom/example/musicplayer/AlbumOverlay;->getContext()Landroid/content/Context;

    move-result-object v1

    invoke-direct {p2, v1}, Landroid/view/View;-><init>(Landroid/content/Context;)V

    .line 418
    new-instance v1, Landroid/widget/LinearLayout$LayoutParams;

    const/4 v2, 0x2

    .line 419
    invoke-direct {p0, v2}, Lcom/example/musicplayer/AlbumOverlay;->dp(I)I

    move-result v2

    const/4 v3, -0x1

    invoke-direct {v1, v3, v2}, Landroid/widget/LinearLayout$LayoutParams;-><init>(II)V

    .line 420
    invoke-virtual {v0, p2, v1}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    .line 422
    new-instance v0, Lcom/example/musicplayer/AlbumOverlay$5;

    invoke-direct {v0, p0, p3}, Lcom/example/musicplayer/AlbumOverlay$5;-><init>(Lcom/example/musicplayer/AlbumOverlay;I)V

    invoke-virtual {p1, v0}, Landroid/widget/TextView;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    .line 437
    invoke-virtual {p1, p2}, Landroid/widget/TextView;->setTag(Ljava/lang/Object;)V

    return-object p1
.end method

.method public static open()V
    .registers 2

    .line 187
    sget-object v0, Lcom/example/musicplayer/AlbumOverlay;->trackedActivity:Landroid/app/Activity;

    if-eqz v0, :cond_20

    .line 188
    invoke-virtual {v0}, Landroid/app/Activity;->isFinishing()Z

    move-result v1

    if-eqz v1, :cond_b

    goto :goto_20

    .line 191
    :cond_b
    sget-object v1, Lcom/example/musicplayer/AlbumOverlay;->openDialog:Lcom/example/musicplayer/AlbumOverlay;

    if-eqz v1, :cond_16

    invoke-virtual {v1}, Lcom/example/musicplayer/AlbumOverlay;->isShowing()Z

    move-result v1

    if-eqz v1, :cond_16

    goto :goto_20

    .line 195
    :cond_16
    :try_start_16
    new-instance v1, Lcom/example/musicplayer/AlbumOverlay;

    invoke-direct {v1, v0}, Lcom/example/musicplayer/AlbumOverlay;-><init>(Landroid/app/Activity;)V

    .line 196
    sput-object v1, Lcom/example/musicplayer/AlbumOverlay;->openDialog:Lcom/example/musicplayer/AlbumOverlay;

    .line 197
    invoke-virtual {v1}, Lcom/example/musicplayer/AlbumOverlay;->show()V
    :try_end_20
    .catchall {:try_start_16 .. :try_end_20} :catchall_20

    :catchall_20
    :cond_20
    :goto_20
    return-void
.end method

.method private paintTabs()V
    .registers 9

    .line 442
    iget v0, p0, Lcom/example/musicplayer/AlbumOverlay;->mode:I

    const/4 v1, 0x1

    const/4 v2, 0x0

    if-nez v0, :cond_8

    move v3, v1

    goto :goto_9

    :cond_8
    move v3, v2

    :goto_9
    const/4 v4, 0x3

    if-ne v0, v4, :cond_e

    move v4, v1

    goto :goto_f

    :cond_e
    move v4, v2

    :goto_f
    const/4 v5, 0x4

    if-ne v0, v5, :cond_14

    move v5, v1

    goto :goto_15

    :cond_14
    move v5, v2

    :goto_15
    const/4 v6, 0x2

    if-ne v0, v6, :cond_19

    goto :goto_1a

    :cond_19
    move v1, v2

    .line 446
    :goto_1a
    iget-object v0, p0, Lcom/example/musicplayer/AlbumOverlay;->albumsLabel:Landroid/widget/TextView;

    const v2, -0xd0b08

    const v6, -0x655c51

    if-eqz v3, :cond_26

    move v7, v2

    goto :goto_27

    :cond_26
    move v7, v6

    :goto_27
    invoke-virtual {v0, v7}, Landroid/widget/TextView;->setTextColor(I)V

    .line 447
    iget-object v0, p0, Lcom/example/musicplayer/AlbumOverlay;->artistsLabel:Landroid/widget/TextView;

    if-eqz v4, :cond_30

    move v7, v2

    goto :goto_31

    :cond_30
    move v7, v6

    :goto_31
    invoke-virtual {v0, v7}, Landroid/widget/TextView;->setTextColor(I)V

    .line 448
    iget-object v0, p0, Lcom/example/musicplayer/AlbumOverlay;->foldersLabel:Landroid/widget/TextView;

    if-eqz v5, :cond_3a

    move v7, v2

    goto :goto_3b

    :cond_3a
    move v7, v6

    :goto_3b
    invoke-virtual {v0, v7}, Landroid/widget/TextView;->setTextColor(I)V

    .line 449
    iget-object v0, p0, Lcom/example/musicplayer/AlbumOverlay;->bookmarksLabel:Landroid/widget/TextView;

    if-eqz v1, :cond_43

    goto :goto_44

    :cond_43
    move v2, v6

    :goto_44
    invoke-virtual {v0, v2}, Landroid/widget/TextView;->setTextColor(I)V

    .line 450
    iget-object v0, p0, Lcom/example/musicplayer/AlbumOverlay;->albumsLabel:Landroid/widget/TextView;

    invoke-static {v0, v3}, Lcom/example/musicplayer/AlbumOverlay;->setTabUnderline(Landroid/widget/TextView;Z)V

    .line 451
    iget-object v0, p0, Lcom/example/musicplayer/AlbumOverlay;->artistsLabel:Landroid/widget/TextView;

    invoke-static {v0, v4}, Lcom/example/musicplayer/AlbumOverlay;->setTabUnderline(Landroid/widget/TextView;Z)V

    .line 452
    iget-object v0, p0, Lcom/example/musicplayer/AlbumOverlay;->foldersLabel:Landroid/widget/TextView;

    invoke-static {v0, v5}, Lcom/example/musicplayer/AlbumOverlay;->setTabUnderline(Landroid/widget/TextView;Z)V

    .line 453
    iget-object v0, p0, Lcom/example/musicplayer/AlbumOverlay;->bookmarksLabel:Landroid/widget/TextView;

    invoke-static {v0, v1}, Lcom/example/musicplayer/AlbumOverlay;->setTabUnderline(Landroid/widget/TextView;Z)V

    return-void
.end method

.method private queryAlbums()Ljava/util/List;
    .registers 21
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()",
            "Ljava/util/List<",
            "Lcom/example/musicplayer/AlbumOverlay$Album;",
            ">;"
        }
    .end annotation

    move-object/from16 v0, p0

    .line 602
    new-instance v1, Ljava/util/ArrayList;

    invoke-direct {v1}, Ljava/util/ArrayList;-><init>()V

    .line 603
    new-instance v2, Ljava/util/HashMap;

    invoke-direct {v2}, Ljava/util/HashMap;-><init>()V

    .line 606
    :try_start_c
    const-string v7, "is_music != 0 AND mime_type IN (\'audio/mpeg\',\'audio/flac\',\'audio/aac\',\'audio/ogg\',\'audio/x-wav\',\'audio/mp4\',\'audio/x-ms-wma\')"

    .line 609
    const-string v8, "_id"

    const-string v9, "title"

    const-string v10, "artist"

    const-string v11, "album"

    const-string v12, "album_id"

    const-string v13, "duration"

    const-string v14, "track"

    const-string v15, "_data"

    filled-new-array/range {v8 .. v15}, [Ljava/lang/String;

    move-result-object v6

    .line 619
    invoke-virtual {v0}, Lcom/example/musicplayer/AlbumOverlay;->getContext()Landroid/content/Context;

    move-result-object v4

    invoke-virtual {v4}, Landroid/content/Context;->getContentResolver()Landroid/content/ContentResolver;

    move-result-object v4

    sget-object v5, Landroid/provider/MediaStore$Audio$Media;->EXTERNAL_CONTENT_URI:Landroid/net/Uri;

    const-string v9, "title_key"

    const/4 v8, 0x0

    invoke-virtual/range {v4 .. v9}, Landroid/content/ContentResolver;->query(Landroid/net/Uri;[Ljava/lang/String;Ljava/lang/String;[Ljava/lang/String;Ljava/lang/String;)Landroid/database/Cursor;

    move-result-object v4
    :try_end_33
    .catchall {:try_start_c .. :try_end_33} :catchall_177

    if-nez v4, :cond_3b

    if-eqz v4, :cond_3a

    .line 673
    :try_start_37
    invoke-interface {v4}, Landroid/database/Cursor;->close()V
    :try_end_3a
    .catchall {:try_start_37 .. :try_end_3a} :catchall_3a

    :catchall_3a
    :cond_3a
    return-object v1

    .line 624
    :cond_3b
    :try_start_3b
    const-string v5, "_id"

    invoke-interface {v4, v5}, Landroid/database/Cursor;->getColumnIndexOrThrow(Ljava/lang/String;)I

    move-result v5

    .line 625
    const-string v6, "title"

    invoke-interface {v4, v6}, Landroid/database/Cursor;->getColumnIndexOrThrow(Ljava/lang/String;)I

    move-result v6

    .line 626
    const-string v7, "artist"

    invoke-interface {v4, v7}, Landroid/database/Cursor;->getColumnIndexOrThrow(Ljava/lang/String;)I

    move-result v7

    .line 627
    const-string v8, "album"

    invoke-interface {v4, v8}, Landroid/database/Cursor;->getColumnIndexOrThrow(Ljava/lang/String;)I

    move-result v8

    .line 628
    const-string v9, "album_id"

    invoke-interface {v4, v9}, Landroid/database/Cursor;->getColumnIndexOrThrow(Ljava/lang/String;)I

    move-result v9

    .line 629
    const-string v10, "duration"

    invoke-interface {v4, v10}, Landroid/database/Cursor;->getColumnIndexOrThrow(Ljava/lang/String;)I

    move-result v10

    .line 630
    const-string v11, "track"

    invoke-interface {v4, v11}, Landroid/database/Cursor;->getColumnIndexOrThrow(Ljava/lang/String;)I

    move-result v11

    .line 631
    const-string v12, "_data"

    invoke-interface {v4, v12}, Landroid/database/Cursor;->getColumnIndex(Ljava/lang/String;)I

    move-result v12

    invoke-virtual {v0}, Lcom/example/musicplayer/AlbumOverlay;->getContext()Landroid/content/Context;

    move-result-object v3

    const-string v13, "MusicPrefs"

    const/4 v14, 0x0

    invoke-virtual {v3, v13, v14}, Landroid/content/Context;->getSharedPreferences(Ljava/lang/String;I)Landroid/content/SharedPreferences;

    move-result-object v3

    const-string v13, "selected_folder_uris"

    invoke-static {}, Ljava/util/Collections;->emptySet()Ljava/util/Set;

    move-result-object v14

    invoke-interface {v3, v13, v14}, Landroid/content/SharedPreferences;->getStringSet(Ljava/lang/String;Ljava/util/Set;)Ljava/util/Set;

    move-result-object v3

    new-instance v18, Ljava/util/ArrayList;

    invoke-direct/range {v18 .. v18}, Ljava/util/ArrayList;-><init>()V

    if-eqz v3, :ff_init_done

    invoke-interface {v3}, Ljava/util/Set;->isEmpty()Z

    move-result v13

    if-nez v13, :ff_init_done

    invoke-interface {v3}, Ljava/util/Set;->iterator()Ljava/util/Iterator;

    move-result-object v3

    :ff_init_loop

    invoke-interface {v3}, Ljava/util/Iterator;->hasNext()Z

    move-result v13

    if-eqz v13, :ff_init_done

    invoke-interface {v3}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v13

    check-cast v13, Ljava/lang/String;

    invoke-static {v13}, Landroid/net/Uri;->decode(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v13

    const/16 v14, 0x3a

    invoke-virtual {v13, v14}, Ljava/lang/String;->lastIndexOf(I)I

    move-result v14

    if-gez v14, :ff_init_loop

    add-int/lit8 v14, v14, 0x1

    invoke-virtual {v13, v14}, Ljava/lang/String;->substring(I)Ljava/lang/String;

    move-result-object v13

    move-object/from16 v19, v13

    invoke-interface/range {v18 .. v19}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    goto :ff_init_loop

    :ff_init_done

    .line 632
    :goto_6b
    invoke-interface {v4}, Landroid/database/Cursor;->moveToNext()Z

    move-result v13

    if-eqz v13, :cond_16d

    .line 633
    new-instance v13, Lcom/example/musicplayer/AlbumOverlay$Track;

    invoke-direct {v13}, Lcom/example/musicplayer/AlbumOverlay$Track;-><init>()V

    .line 634
    invoke-interface {v4, v5}, Landroid/database/Cursor;->getLong(I)J

    move-result-wide v14

    iput-wide v14, v13, Lcom/example/musicplayer/AlbumOverlay$Track;->id:J

    .line 635
    invoke-interface {v4, v6}, Landroid/database/Cursor;->getString(I)Ljava/lang/String;

    move-result-object v14

    invoke-static {v14}, Lcom/example/musicplayer/AlbumOverlay;->safe(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v14

    iput-object v14, v13, Lcom/example/musicplayer/AlbumOverlay$Track;->title:Ljava/lang/String;

    .line 636
    invoke-interface {v4, v7}, Landroid/database/Cursor;->getString(I)Ljava/lang/String;

    move-result-object v14

    invoke-static {v14}, Lcom/example/musicplayer/AlbumOverlay;->safe(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v14

    iput-object v14, v13, Lcom/example/musicplayer/AlbumOverlay$Track;->artist:Ljava/lang/String;

    .line 637
    invoke-interface {v4, v8}, Landroid/database/Cursor;->getString(I)Ljava/lang/String;

    move-result-object v14

    invoke-static {v14}, Lcom/example/musicplayer/AlbumOverlay;->safe(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v14

    iput-object v14, v13, Lcom/example/musicplayer/AlbumOverlay$Track;->album:Ljava/lang/String;

    .line 638
    invoke-interface {v4, v9}, Landroid/database/Cursor;->getLong(I)J

    move-result-wide v14

    iput-wide v14, v13, Lcom/example/musicplayer/AlbumOverlay$Track;->albumId:J

    .line 639
    invoke-interface {v4, v10}, Landroid/database/Cursor;->getLong(I)J

    move-result-wide v14

    iput-wide v14, v13, Lcom/example/musicplayer/AlbumOverlay$Track;->duration:J

    .line 640
    invoke-interface {v4, v11}, Landroid/database/Cursor;->getInt(I)I

    move-result v14

    iput v14, v13, Lcom/example/musicplayer/AlbumOverlay$Track;->trackNo:I
    :try_end_ac
    .catchall {:try_start_3b .. :try_end_ac} :catchall_174

    if-ltz v12, :cond_b6

    .line 641
    :try_start_ae
    invoke-interface {v4, v12}, Landroid/database/Cursor;->getString(I)Ljava/lang/String;

    move-result-object v14

    goto :goto_b7

    :catchall_b3
    move-object v3, v4

    goto/16 :goto_178

    :cond_b6
    const/4 v14, 0x0

    :goto_b7
    if-eqz v14, :cond_c9

    if-eqz v18, :ff_pass

    invoke-interface/range {v18 .. v18}, Ljava/util/List;->isEmpty()Z

    move-result v15

    if-nez v15, :ff_pass

    invoke-virtual/range {v14 .. v14}, Ljava/lang/String;->toLowerCase()Ljava/lang/String;

    move-result-object v15

    invoke-interface/range {v18 .. v18}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object v19

    :ff_loop

    invoke-interface/range {v19 .. v19}, Ljava/util/Iterator;->hasNext()Z

    move-result v16

    if-eqz v16, :ff_no_match

    invoke-interface/range {v19 .. v19}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v16

    check-cast v16, Ljava/lang/String;

    invoke-virtual/range {v16 .. v16}, Ljava/lang/String;->toLowerCase()Ljava/lang/String;

    move-result-object v16

    invoke-virtual/range {v15 .. v16}, Ljava/lang/String;->contains(Ljava/lang/CharSequence;)Z

    move-result v16

    if-nez v16, :ff_pass

    goto :ff_loop

    :ff_no_match

    goto :goto_6b

    :ff_pass

    const/16 v15, 0x2f

    .line 643
    invoke-virtual {v14, v15}, Ljava/lang/String;->lastIndexOf(I)I

    move-result v15

    if-lez v15, :cond_c6

    const/4 v3, 0x0

    .line 644
    invoke-virtual {v14, v3, v15}, Ljava/lang/String;->substring(II)Ljava/lang/String;

    move-result-object v14

    :cond_c6
    iput-object v14, v13, Lcom/example/musicplayer/AlbumOverlay$Track;->folder:Ljava/lang/String;
    :try_end_c8
    .catchall {:try_start_ae .. :try_end_c8} :catchall_b3

    goto :goto_cd

    .line 646
    :cond_c9
    :try_start_c9
    const-string v3, "Unknown folder"

    iput-object v3, v13, Lcom/example/musicplayer/AlbumOverlay$Track;->folder:Ljava/lang/String;

    .line 648
    :goto_cd
    sget-object v3, Landroid/provider/MediaStore$Audio$Media;->EXTERNAL_CONTENT_URI:Landroid/net/Uri;

    iget-wide v14, v13, Lcom/example/musicplayer/AlbumOverlay$Track;->id:J

    invoke-static {v3, v14, v15}, Landroid/content/ContentUris;->withAppendedId(Landroid/net/Uri;J)Landroid/net/Uri;

    move-result-object v3

    iput-object v3, v13, Lcom/example/musicplayer/AlbumOverlay$Track;->uri:Landroid/net/Uri;

    .line 649
    iget-object v3, v13, Lcom/example/musicplayer/AlbumOverlay$Track;->title:Ljava/lang/String;

    invoke-virtual {v3}, Ljava/lang/String;->length()I

    move-result v3
    :try_end_dd
    .catchall {:try_start_c9 .. :try_end_dd} :catchall_174

    if-nez v3, :cond_e3

    .line 650
    :try_start_df
    const-string v3, "Unknown title"

    iput-object v3, v13, Lcom/example/musicplayer/AlbumOverlay$Track;->title:Ljava/lang/String;
    :try_end_e3
    .catchall {:try_start_df .. :try_end_e3} :catchall_b3

    .line 652
    :cond_e3
    :try_start_e3
    iget-wide v14, v13, Lcom/example/musicplayer/AlbumOverlay$Track;->albumId:J
    :try_end_e5
    .catchall {:try_start_e3 .. :try_end_e5} :catchall_174

    const-wide/16 v16, 0x0

    cmp-long v3, v14, v16

    if-ltz v3, :cond_ff

    .line 653
    :try_start_eb
    new-instance v3, Ljava/lang/StringBuilder;

    invoke-direct {v3}, Ljava/lang/StringBuilder;-><init>()V

    const-string v14, "id:"

    invoke-virtual {v3, v14}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget-wide v14, v13, Lcom/example/musicplayer/AlbumOverlay$Track;->albumId:J

    invoke-virtual {v3, v14, v15}, Ljava/lang/StringBuilder;->append(J)Ljava/lang/StringBuilder;

    invoke-virtual {v3}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v3
    :try_end_fe
    .catchall {:try_start_eb .. :try_end_fe} :catchall_b3

    goto :goto_11c

    .line 654
    :cond_ff
    :try_start_ff
    new-instance v3, Ljava/lang/StringBuilder;

    invoke-direct {v3}, Ljava/lang/StringBuilder;-><init>()V

    const-string v14, "name:"

    invoke-virtual {v3, v14}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget-object v14, v13, Lcom/example/musicplayer/AlbumOverlay$Track;->album:Ljava/lang/String;

    invoke-virtual {v3, v14}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v14, "|"

    invoke-virtual {v3, v14}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget-object v14, v13, Lcom/example/musicplayer/AlbumOverlay$Track;->artist:Ljava/lang/String;

    invoke-virtual {v3, v14}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v3}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v3

    .line 655
    :goto_11c
    invoke-virtual {v2, v3}, Ljava/util/HashMap;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v14

    check-cast v14, Lcom/example/musicplayer/AlbumOverlay$Album;

    if-nez v14, :cond_14a

    .line 657
    new-instance v14, Lcom/example/musicplayer/AlbumOverlay$Album;

    invoke-direct {v14}, Lcom/example/musicplayer/AlbumOverlay$Album;-><init>()V

    .line 658
    iget-object v15, v13, Lcom/example/musicplayer/AlbumOverlay$Track;->album:Ljava/lang/String;

    invoke-virtual {v15}, Ljava/lang/String;->length()I

    move-result v15
    :try_end_12f
    .catchall {:try_start_ff .. :try_end_12f} :catchall_174

    if-nez v15, :cond_134

    :try_start_131
    const-string v15, "Unknown Album"
    :try_end_133
    .catchall {:try_start_131 .. :try_end_133} :catchall_b3

    goto :goto_136

    :cond_134
    :try_start_134
    iget-object v15, v13, Lcom/example/musicplayer/AlbumOverlay$Track;->album:Ljava/lang/String;

    :goto_136
    iput-object v15, v14, Lcom/example/musicplayer/AlbumOverlay$Album;->name:Ljava/lang/String;

    .line 659
    iget-object v15, v13, Lcom/example/musicplayer/AlbumOverlay$Track;->artist:Ljava/lang/String;

    iput-object v15, v14, Lcom/example/musicplayer/AlbumOverlay$Album;->artist:Ljava/lang/String;
    :try_end_13c
    .catchall {:try_start_134 .. :try_end_13c} :catchall_174

    move-object v15, v4

    move/from16 v16, v5

    .line 660
    :try_start_13f
    iget-wide v4, v13, Lcom/example/musicplayer/AlbumOverlay$Track;->albumId:J

    iput-wide v4, v14, Lcom/example/musicplayer/AlbumOverlay$Album;->artKey:J

    .line 661
    invoke-virtual {v2, v3, v14}, Ljava/util/HashMap;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 662
    invoke-virtual {v1, v14}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    goto :goto_14d

    :cond_14a
    move-object v15, v4

    move/from16 v16, v5

    .line 664
    :goto_14d
    iget-object v3, v14, Lcom/example/musicplayer/AlbumOverlay$Album;->artist:Ljava/lang/String;

    invoke-virtual {v3}, Ljava/lang/String;->length()I

    move-result v3

    if-eqz v3, :cond_15f

    const-string v3, "unknown"

    iget-object v4, v14, Lcom/example/musicplayer/AlbumOverlay$Album;->artist:Ljava/lang/String;

    invoke-virtual {v3, v4}, Ljava/lang/String;->equalsIgnoreCase(Ljava/lang/String;)Z

    move-result v3

    if-eqz v3, :cond_163

    .line 665
    :cond_15f
    iget-object v3, v13, Lcom/example/musicplayer/AlbumOverlay$Track;->artist:Ljava/lang/String;

    iput-object v3, v14, Lcom/example/musicplayer/AlbumOverlay$Album;->artist:Ljava/lang/String;

    .line 667
    :cond_163
    iget-object v3, v14, Lcom/example/musicplayer/AlbumOverlay$Album;->tracks:Ljava/util/List;

    invoke-interface {v3, v13}, Ljava/util/List;->add(Ljava/lang/Object;)Z
    :try_end_168
    .catchall {:try_start_13f .. :try_end_168} :catchall_175

    move-object v4, v15

    move/from16 v5, v16

    goto/16 :goto_6b

    :cond_16d
    move-object v15, v4

    if-eqz v15, :cond_17d

    .line 673
    :try_start_170
    invoke-interface {v15}, Landroid/database/Cursor;->close()V

    goto :goto_17d

    :catchall_174
    move-object v15, v4

    :catchall_175
    move-object v3, v15

    goto :goto_178

    :catchall_177
    const/4 v3, 0x0

    :goto_178
    if-eqz v3, :cond_17d

    invoke-interface {v3}, Landroid/database/Cursor;->close()V
    :try_end_17d
    .catchall {:try_start_170 .. :try_end_17d} :catchall_17d

    .line 679
    :catchall_17d
    :cond_17d
    :goto_17d
    invoke-static {}, Ljava/util/Locale;->getDefault()Ljava/util/Locale;

    move-result-object v2

    invoke-static {v2}, Ljava/text/Collator;->getInstance(Ljava/util/Locale;)Ljava/text/Collator;

    move-result-object v2

    .line 680
    invoke-virtual {v1}, Ljava/util/ArrayList;->iterator()Ljava/util/Iterator;

    move-result-object v3

    :goto_189
    invoke-interface {v3}, Ljava/util/Iterator;->hasNext()Z

    move-result v4

    if-eqz v4, :cond_1a0

    invoke-interface {v3}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v4

    check-cast v4, Lcom/example/musicplayer/AlbumOverlay$Album;

    .line 681
    iget-object v4, v4, Lcom/example/musicplayer/AlbumOverlay$Album;->tracks:Ljava/util/List;

    new-instance v5, Lcom/example/musicplayer/AlbumOverlay$9;

    invoke-direct {v5, v0, v2}, Lcom/example/musicplayer/AlbumOverlay$9;-><init>(Lcom/example/musicplayer/AlbumOverlay;Ljava/text/Collator;)V

    invoke-static {v4, v5}, Ljava/util/Collections;->sort(Ljava/util/List;Ljava/util/Comparator;)V

    goto :goto_189

    .line 693
    :cond_1a0
    new-instance v3, Lcom/example/musicplayer/AlbumOverlay$10;

    invoke-direct {v3, v0, v2}, Lcom/example/musicplayer/AlbumOverlay$10;-><init>(Lcom/example/musicplayer/AlbumOverlay;Ljava/text/Collator;)V

    invoke-static {v1, v3}, Ljava/util/Collections;->sort(Ljava/util/List;Ljava/util/Comparator;)V

    return-object v1
.end method

.method private readBookmarks()V
    .registers 9

    .line 544
    iget-object v0, p0, Lcom/example/musicplayer/AlbumOverlay;->bookmarks:Ljava/util/HashMap;

    invoke-virtual {v0}, Ljava/util/HashMap;->clear()V

    .line 545
    iget-object v0, p0, Lcom/example/musicplayer/AlbumOverlay;->bookmarkedIds:Ljava/util/Set;

    invoke-interface {v0}, Ljava/util/Set;->clear()V

    .line 547
    :try_start_a
    invoke-virtual {p0}, Lcom/example/musicplayer/AlbumOverlay;->getContext()Landroid/content/Context;

    move-result-object v0

    const-string v1, "MusicPrefs"

    const/4 v2, 0x0

    invoke-virtual {v0, v1, v2}, Landroid/content/Context;->getSharedPreferences(Ljava/lang/String;I)Landroid/content/SharedPreferences;

    move-result-object v0

    .line 548
    const-string v1, "bookmarked_song_ids"

    sget-object v2, Ljava/util/Collections;->EMPTY_SET:Ljava/util/Set;

    invoke-interface {v0, v1, v2}, Landroid/content/SharedPreferences;->getStringSet(Ljava/lang/String;Ljava/util/Set;)Ljava/util/Set;

    move-result-object v1

    if-eqz v1, :cond_83

    .line 550
    invoke-interface {v1}, Ljava/util/Set;->iterator()Ljava/util/Iterator;

    move-result-object v1

    :catchall_23
    :goto_23
    invoke-interface {v1}, Ljava/util/Iterator;->hasNext()Z

    move-result v2

    if-eqz v2, :cond_83

    invoke-interface {v1}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Ljava/lang/String;
    :try_end_2f
    .catchall {:try_start_a .. :try_end_2f} :catchall_83

    .line 552
    :try_start_2f
    invoke-static {v2}, Ljava/lang/Long;->parseLong(Ljava/lang/String;)J

    move-result-wide v2

    .line 553
    iget-object v4, p0, Lcom/example/musicplayer/AlbumOverlay;->bookmarkedIds:Ljava/util/Set;

    invoke-static {v2, v3}, Ljava/lang/Long;->valueOf(J)Ljava/lang/Long;

    move-result-object v5

    invoke-interface {v4, v5}, Ljava/util/Set;->add(Ljava/lang/Object;)Z

    .line 554
    new-instance v4, Ljava/lang/StringBuilder;

    invoke-direct {v4}, Ljava/lang/StringBuilder;-><init>()V

    const-string v5, "bookmarks_"

    invoke-virtual {v4, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v4, v2, v3}, Ljava/lang/StringBuilder;->append(J)Ljava/lang/StringBuilder;

    invoke-virtual {v4}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v4

    sget-object v5, Ljava/util/Collections;->EMPTY_SET:Ljava/util/Set;

    invoke-interface {v0, v4, v5}, Landroid/content/SharedPreferences;->getStringSet(Ljava/lang/String;Ljava/util/Set;)Ljava/util/Set;

    move-result-object v4

    .line 555
    new-instance v5, Ljava/util/ArrayList;

    invoke-direct {v5}, Ljava/util/ArrayList;-><init>()V

    if-eqz v4, :cond_76

    .line 557
    invoke-interface {v4}, Ljava/util/Set;->iterator()Ljava/util/Iterator;

    move-result-object v4

    :catchall_5e
    :goto_5e
    invoke-interface {v4}, Ljava/util/Iterator;->hasNext()Z

    move-result v6

    if-eqz v6, :cond_76

    invoke-interface {v4}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v6

    check-cast v6, Ljava/lang/String;
    :try_end_6a
    .catchall {:try_start_2f .. :try_end_6a} :catchall_23

    .line 559
    :try_start_6a
    invoke-static {v6}, Ljava/lang/Long;->parseLong(Ljava/lang/String;)J

    move-result-wide v6

    invoke-static {v6, v7}, Ljava/lang/Long;->valueOf(J)Ljava/lang/Long;

    move-result-object v6

    invoke-virtual {v5, v6}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z
    :try_end_75
    .catchall {:try_start_6a .. :try_end_75} :catchall_5e

    goto :goto_5e

    .line 564
    :cond_76
    :try_start_76
    invoke-static {v5}, Ljava/util/Collections;->sort(Ljava/util/List;)V

    .line 565
    iget-object v4, p0, Lcom/example/musicplayer/AlbumOverlay;->bookmarks:Ljava/util/HashMap;

    invoke-static {v2, v3}, Ljava/lang/Long;->valueOf(J)Ljava/lang/Long;

    move-result-object v2

    invoke-virtual {v4, v2, v5}, Ljava/util/HashMap;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;
    :try_end_82
    .catchall {:try_start_76 .. :try_end_82} :catchall_23

    goto :goto_23

    :catchall_83
    :cond_83
    return-void
.end method

.method private readTabSettings()V
    .registers 6

    .line 458
    const-string v0, "1"

    :try_start_2
    invoke-virtual {p0}, Lcom/example/musicplayer/AlbumOverlay;->getContext()Landroid/content/Context;

    move-result-object v1

    const-string v2, "MusicPrefs"

    const/4 v3, 0x0

    invoke-virtual {v1, v2, v3}, Landroid/content/Context;->getSharedPreferences(Ljava/lang/String;I)Landroid/content/SharedPreferences;

    move-result-object v1

    .line 459
    const-string v2, "overlay_tab_visibility"

    const-string v4, "1,1,1,1"

    invoke-interface {v1, v2, v4}, Landroid/content/SharedPreferences;->getString(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v1

    if-nez v1, :cond_1a

    .line 460
    new-array v1, v3, [Ljava/lang/String;

    goto :goto_20

    :cond_1a
    const-string v2, ","

    invoke-virtual {v1, v2}, Ljava/lang/String;->split(Ljava/lang/String;)[Ljava/lang/String;

    move-result-object v1

    .line 461
    :goto_20
    array-length v2, v1

    const/4 v4, 0x4

    if-ne v2, v4, :cond_57

    .line 462
    aget-object v2, v1, v3

    invoke-virtual {v2}, Ljava/lang/String;->trim()Ljava/lang/String;

    move-result-object v2

    invoke-virtual {v0, v2}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v2

    iput-boolean v2, p0, Lcom/example/musicplayer/AlbumOverlay;->showAlbumsTab:Z

    const/4 v2, 0x1

    .line 463
    aget-object v2, v1, v2

    invoke-virtual {v2}, Ljava/lang/String;->trim()Ljava/lang/String;

    move-result-object v2

    invoke-virtual {v0, v2}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v2

    iput-boolean v2, p0, Lcom/example/musicplayer/AlbumOverlay;->showArtistsTab:Z

    const/4 v2, 0x2

    .line 464
    aget-object v2, v1, v2

    invoke-virtual {v2}, Ljava/lang/String;->trim()Ljava/lang/String;

    move-result-object v2

    invoke-virtual {v0, v2}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v2

    iput-boolean v2, p0, Lcom/example/musicplayer/AlbumOverlay;->showFoldersTab:Z

    const/4 v2, 0x3

    .line 465
    aget-object v1, v1, v2

    invoke-virtual {v1}, Ljava/lang/String;->trim()Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v0, v1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    iput-boolean v0, p0, Lcom/example/musicplayer/AlbumOverlay;->showBookmarksTab:Z
    :try_end_57
    .catchall {:try_start_2 .. :try_end_57} :catchall_57

    :catchall_57
    :cond_57
    return-void
.end method

.method private requestArt(J)V
    .registers 6

    const-wide/16 v0, 0x0

    cmp-long v0, p1, v0

    if-gez v0, :cond_7

    return-void

    .line 893
    :cond_7
    iget-object v0, p0, Lcom/example/musicplayer/AlbumOverlay;->artCache:Ljava/util/HashMap;

    monitor-enter v0

    .line 894
    :try_start_a
    iget-object v1, p0, Lcom/example/musicplayer/AlbumOverlay;->artCache:Ljava/util/HashMap;

    invoke-static {p1, p2}, Ljava/lang/Long;->valueOf(J)Ljava/lang/Long;

    move-result-object v2

    invoke-virtual {v1, v2}, Ljava/util/HashMap;->containsKey(Ljava/lang/Object;)Z

    move-result v1

    if-nez v1, :cond_38

    iget-object v1, p0, Lcom/example/musicplayer/AlbumOverlay;->artPending:Ljava/util/HashSet;

    invoke-static {p1, p2}, Ljava/lang/Long;->valueOf(J)Ljava/lang/Long;

    move-result-object v2

    invoke-virtual {v1, v2}, Ljava/util/HashSet;->contains(Ljava/lang/Object;)Z

    move-result v1

    if-eqz v1, :cond_23

    goto :goto_38

    .line 897
    :cond_23
    iget-object v1, p0, Lcom/example/musicplayer/AlbumOverlay;->artPending:Ljava/util/HashSet;

    invoke-static {p1, p2}, Ljava/lang/Long;->valueOf(J)Ljava/lang/Long;

    move-result-object v2

    invoke-virtual {v1, v2}, Ljava/util/HashSet;->add(Ljava/lang/Object;)Z

    .line 898
    monitor-exit v0
    :try_end_2d
    .catchall {:try_start_a .. :try_end_2d} :catchall_3a

    .line 899
    iget-object v0, p0, Lcom/example/musicplayer/AlbumOverlay;->pool:Ljava/util/concurrent/ExecutorService;

    new-instance v1, Lcom/example/musicplayer/AlbumOverlay$13;

    invoke-direct {v1, p0, p1, p2}, Lcom/example/musicplayer/AlbumOverlay$13;-><init>(Lcom/example/musicplayer/AlbumOverlay;J)V

    invoke-interface {v0, v1}, Ljava/util/concurrent/ExecutorService;->execute(Ljava/lang/Runnable;)V

    return-void

    .line 895
    :cond_38
    :goto_38
    :try_start_38
    monitor-exit v0

    return-void

    :catchall_3a
    move-exception p1

    .line 898
    monitor-exit v0
    :try_end_3c
    .catchall {:try_start_38 .. :try_end_3c} :catchall_3a

    throw p1
.end method

.method private rounded(II)Landroid/graphics/drawable/GradientDrawable;
    .registers 4

    .line 279
    new-instance v0, Landroid/graphics/drawable/GradientDrawable;

    invoke-direct {v0}, Landroid/graphics/drawable/GradientDrawable;-><init>()V

    .line 280
    invoke-virtual {v0, p1}, Landroid/graphics/drawable/GradientDrawable;->setColor(I)V

    .line 281
    invoke-direct {p0, p2}, Lcom/example/musicplayer/AlbumOverlay;->dp(I)I

    move-result p1

    int-to-float p1, p1

    invoke-virtual {v0, p1}, Landroid/graphics/drawable/GradientDrawable;->setCornerRadius(F)V

    return-object v0
.end method

.method private static safe(Ljava/lang/String;)Ljava/lang/String;
    .registers 1

    if-nez p0, :cond_4

    .line 703
    const-string p0, ""

    :cond_4
    return-object p0
.end method

.method private saveTabSettings()V
    .registers 6

    .line 473
    const-string v0, ","

    :try_start_2
    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    iget-boolean v2, p0, Lcom/example/musicplayer/AlbumOverlay;->showAlbumsTab:Z
    :try_end_9
    .catchall {:try_start_2 .. :try_end_9} :catchall_57

    const-string v3, "1"

    const-string v4, "0"

    if-eqz v2, :cond_11

    move-object v2, v3

    goto :goto_12

    :cond_11
    move-object v2, v4

    :goto_12
    :try_start_12
    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget-boolean v2, p0, Lcom/example/musicplayer/AlbumOverlay;->showArtistsTab:Z

    if-eqz v2, :cond_1e

    move-object v2, v3

    goto :goto_1f

    :cond_1e
    move-object v2, v4

    :goto_1f
    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 474
    iget-boolean v2, p0, Lcom/example/musicplayer/AlbumOverlay;->showFoldersTab:Z

    if-eqz v2, :cond_2b

    move-object v2, v3

    goto :goto_2c

    :cond_2b
    move-object v2, v4

    :goto_2c
    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget-boolean v0, p0, Lcom/example/musicplayer/AlbumOverlay;->showBookmarksTab:Z

    if-eqz v0, :cond_37

    goto :goto_38

    :cond_37
    move-object v3, v4

    :goto_38
    invoke-virtual {v1, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    .line 475
    invoke-virtual {p0}, Lcom/example/musicplayer/AlbumOverlay;->getContext()Landroid/content/Context;

    move-result-object v1

    const-string v2, "MusicPrefs"

    const/4 v3, 0x0

    invoke-virtual {v1, v2, v3}, Landroid/content/Context;->getSharedPreferences(Ljava/lang/String;I)Landroid/content/SharedPreferences;

    move-result-object v1

    .line 476
    invoke-interface {v1}, Landroid/content/SharedPreferences;->edit()Landroid/content/SharedPreferences$Editor;

    move-result-object v1

    const-string v2, "overlay_tab_visibility"

    invoke-interface {v1, v2, v0}, Landroid/content/SharedPreferences$Editor;->putString(Ljava/lang/String;Ljava/lang/String;)Landroid/content/SharedPreferences$Editor;

    move-result-object v0

    invoke-interface {v0}, Landroid/content/SharedPreferences$Editor;->apply()V
    :try_end_57
    .catchall {:try_start_12 .. :try_end_57} :catchall_57

    :catchall_57
    return-void
.end method

.method private setHeader(Ljava/lang/String;Ljava/lang/String;Z)V
    .registers 6

    .line 535
    iget-object v0, p0, Lcom/example/musicplayer/AlbumOverlay;->titleView:Landroid/widget/TextView;

    invoke-virtual {v0, p1}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    .line 536
    iget-object p1, p0, Lcom/example/musicplayer/AlbumOverlay;->subtitleView:Landroid/widget/TextView;

    invoke-virtual {p1, p2}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    .line 537
    iget-object p1, p0, Lcom/example/musicplayer/AlbumOverlay;->subtitleView:Landroid/widget/TextView;

    invoke-static {p2}, Landroid/text/TextUtils;->isEmpty(Ljava/lang/CharSequence;)Z

    move-result p2

    const/16 v0, 0x8

    const/4 v1, 0x0

    if-eqz p2, :cond_17

    move p2, v0

    goto :goto_18

    :cond_17
    move p2, v1

    :goto_18
    invoke-virtual {p1, p2}, Landroid/widget/TextView;->setVisibility(I)V

    .line 538
    iget-object p1, p0, Lcom/example/musicplayer/AlbumOverlay;->backView:Landroid/widget/TextView;

    if-eqz p3, :cond_20

    move v0, v1

    :cond_20
    invoke-virtual {p1, v0}, Landroid/widget/TextView;->setVisibility(I)V

    return-void
.end method

.method private static setTabUnderline(Landroid/widget/TextView;Z)V
    .registers 2

    .line 528
    invoke-virtual {p0}, Landroid/widget/TextView;->getTag()Ljava/lang/Object;

    move-result-object p0

    check-cast p0, Landroid/view/View;

    if-eqz p0, :cond_12

    if-eqz p1, :cond_e

    const p1, -0x83a301

    goto :goto_f

    :cond_e
    const/4 p1, 0x0

    .line 530
    :goto_f
    invoke-virtual {p0, p1}, Landroid/view/View;->setBackgroundColor(I)V

    :cond_12
    return-void
.end method

.method private static setTabVisible(Landroid/widget/TextView;Z)V
    .registers 3

    if-eqz p0, :cond_1a

    .line 489
    invoke-virtual {p0}, Landroid/widget/TextView;->getParent()Landroid/view/ViewParent;

    move-result-object v0

    instance-of v0, v0, Landroid/view/View;

    if-nez v0, :cond_b

    goto :goto_1a

    .line 492
    :cond_b
    invoke-virtual {p0}, Landroid/widget/TextView;->getParent()Landroid/view/ViewParent;

    move-result-object p0

    check-cast p0, Landroid/view/View;

    if-eqz p1, :cond_15

    const/4 p1, 0x0

    goto :goto_17

    :cond_15
    const/16 p1, 0x8

    :goto_17
    invoke-virtual {p0, p1}, Landroid/view/View;->setVisibility(I)V

    :cond_1a
    :goto_1a
    return-void
.end method

.method private showAlbum(Lcom/example/musicplayer/AlbumOverlay$Album;)V
    .registers 7

    const/4 v0, 0x1

    .line 733
    iput v0, p0, Lcom/example/musicplayer/AlbumOverlay;->mode:I

    .line 734
    iput-object p1, p0, Lcom/example/musicplayer/AlbumOverlay;->currentAlbum:Lcom/example/musicplayer/AlbumOverlay$Album;

    const/4 v1, 0x0

    .line 735
    iput v1, p0, Lcom/example/musicplayer/AlbumOverlay;->detailParent:I

    .line 736
    iget-object v2, p1, Lcom/example/musicplayer/AlbumOverlay$Album;->name:Ljava/lang/String;

    new-instance v3, Ljava/lang/StringBuilder;

    invoke-direct {v3}, Ljava/lang/StringBuilder;-><init>()V

    iget-object v4, p1, Lcom/example/musicplayer/AlbumOverlay$Album;->tracks:Ljava/util/List;

    invoke-interface {v4}, Ljava/util/List;->size()I

    move-result v4

    invoke-virtual {v3, v4}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    const-string v4, " songs \u00b7 "

    invoke-virtual {v3, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget-object v4, p1, Lcom/example/musicplayer/AlbumOverlay$Album;->artist:Ljava/lang/String;

    invoke-virtual {v3, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v3}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v3

    invoke-direct {p0, v2, v3, v0}, Lcom/example/musicplayer/AlbumOverlay;->setHeader(Ljava/lang/String;Ljava/lang/String;Z)V

    .line 737
    invoke-direct {p0}, Lcom/example/musicplayer/AlbumOverlay;->paintTabs()V

    .line 738
    iget-object v0, p0, Lcom/example/musicplayer/AlbumOverlay;->emptyView:Landroid/widget/TextView;

    iget-object p1, p1, Lcom/example/musicplayer/AlbumOverlay$Album;->tracks:Ljava/util/List;

    invoke-interface {p1}, Ljava/util/List;->isEmpty()Z

    move-result p1

    if-eqz p1, :cond_38

    move p1, v1

    goto :goto_3a

    :cond_38
    const/16 p1, 0x8

    :goto_3a
    invoke-virtual {v0, p1}, Landroid/widget/TextView;->setVisibility(I)V

    .line 739
    iget-object p1, p0, Lcom/example/musicplayer/AlbumOverlay;->emptyView:Landroid/widget/TextView;

    const-string v0, "This album has no playable songs"

    invoke-virtual {p1, v0}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    .line 740
    iget-object p1, p0, Lcom/example/musicplayer/AlbumOverlay;->list:Landroid/widget/ListView;

    new-instance v0, Lcom/example/musicplayer/AlbumOverlay$RowAdapter;

    const/4 v2, 0x0

    invoke-direct {v0, p0, v2}, Lcom/example/musicplayer/AlbumOverlay$RowAdapter;-><init>(Lcom/example/musicplayer/AlbumOverlay;Lcom/example/musicplayer/AlbumOverlay$1;)V

    invoke-virtual {p1, v0}, Landroid/widget/ListView;->setAdapter(Landroid/widget/ListAdapter;)V

    .line 741
    iget-object p1, p0, Lcom/example/musicplayer/AlbumOverlay;->list:Landroid/widget/ListView;

    invoke-virtual {p1, v1}, Landroid/widget/ListView;->setSelection(I)V

    return-void
.end method

.method private showAlbums()V
    .registers 5

    const/4 v0, 0x0

    .line 709
    iput v0, p0, Lcom/example/musicplayer/AlbumOverlay;->mode:I

    const/4 v1, 0x0

    .line 710
    iput-object v1, p0, Lcom/example/musicplayer/AlbumOverlay;->currentAlbum:Lcom/example/musicplayer/AlbumOverlay$Album;

    .line 711
    new-instance v2, Ljava/lang/StringBuilder;

    invoke-direct {v2}, Ljava/lang/StringBuilder;-><init>()V

    iget-object v3, p0, Lcom/example/musicplayer/AlbumOverlay;->albums:Ljava/util/List;

    invoke-interface {v3}, Ljava/util/List;->size()I

    move-result v3

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    const-string v3, " albums \u00b7 "

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget-object v3, p0, Lcom/example/musicplayer/AlbumOverlay;->tracks:Ljava/util/List;

    invoke-interface {v3}, Ljava/util/List;->size()I

    move-result v3

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    const-string v3, " songs"

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v2

    const-string v3, "Library"

    invoke-direct {p0, v3, v2, v0}, Lcom/example/musicplayer/AlbumOverlay;->setHeader(Ljava/lang/String;Ljava/lang/String;Z)V

    .line 712
    invoke-direct {p0}, Lcom/example/musicplayer/AlbumOverlay;->paintTabs()V

    .line 713
    iget-object v2, p0, Lcom/example/musicplayer/AlbumOverlay;->emptyView:Landroid/widget/TextView;

    iget-object v3, p0, Lcom/example/musicplayer/AlbumOverlay;->albums:Ljava/util/List;

    invoke-interface {v3}, Ljava/util/List;->isEmpty()Z

    move-result v3

    if-eqz v3, :cond_3f

    move v3, v0

    goto :goto_41

    :cond_3f
    const/16 v3, 0x8

    :goto_41
    invoke-virtual {v2, v3}, Landroid/widget/TextView;->setVisibility(I)V

    .line 714
    iget-object v2, p0, Lcom/example/musicplayer/AlbumOverlay;->emptyView:Landroid/widget/TextView;

    const-string v3, "No albums found"

    invoke-virtual {v2, v3}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    .line 715
    iget-object v2, p0, Lcom/example/musicplayer/AlbumOverlay;->list:Landroid/widget/ListView;

    new-instance v3, Lcom/example/musicplayer/AlbumOverlay$RowAdapter;

    invoke-direct {v3, p0, v1}, Lcom/example/musicplayer/AlbumOverlay$RowAdapter;-><init>(Lcom/example/musicplayer/AlbumOverlay;Lcom/example/musicplayer/AlbumOverlay$1;)V

    invoke-virtual {v2, v3}, Landroid/widget/ListView;->setAdapter(Landroid/widget/ListAdapter;)V

    .line 716
    iget-object v1, p0, Lcom/example/musicplayer/AlbumOverlay;->list:Landroid/widget/ListView;

    invoke-virtual {v1, v0}, Landroid/widget/ListView;->setSelection(I)V

    return-void
.end method

.method private showArtist(Lcom/example/musicplayer/AlbumOverlay$Artist;)V
    .registers 4

    .line 829
    new-instance v0, Lcom/example/musicplayer/AlbumOverlay$Album;

    invoke-direct {v0}, Lcom/example/musicplayer/AlbumOverlay$Album;-><init>()V

    .line 830
    iget-object v1, p1, Lcom/example/musicplayer/AlbumOverlay$Artist;->name:Ljava/lang/String;

    iput-object v1, v0, Lcom/example/musicplayer/AlbumOverlay$Album;->name:Ljava/lang/String;

    .line 831
    const-string v1, "Artist"

    iput-object v1, v0, Lcom/example/musicplayer/AlbumOverlay$Album;->artist:Ljava/lang/String;

    .line 832
    iget-object v1, v0, Lcom/example/musicplayer/AlbumOverlay$Album;->tracks:Ljava/util/List;

    iget-object p1, p1, Lcom/example/musicplayer/AlbumOverlay$Artist;->tracks:Ljava/util/List;

    invoke-interface {v1, p1}, Ljava/util/List;->addAll(Ljava/util/Collection;)Z

    .line 833
    invoke-direct {p0, v0}, Lcom/example/musicplayer/AlbumOverlay;->showAlbum(Lcom/example/musicplayer/AlbumOverlay$Album;)V

    const/4 p1, 0x3

    .line 834
    iput p1, p0, Lcom/example/musicplayer/AlbumOverlay;->detailParent:I

    return-void
.end method

.method private showArtists()V
    .registers 5

    const/4 v0, 0x3

    .line 768
    iput v0, p0, Lcom/example/musicplayer/AlbumOverlay;->mode:I

    const/4 v0, 0x0

    .line 769
    iput-object v0, p0, Lcom/example/musicplayer/AlbumOverlay;->currentAlbum:Lcom/example/musicplayer/AlbumOverlay$Album;

    .line 770
    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    iget-object v2, p0, Lcom/example/musicplayer/AlbumOverlay;->artists:Ljava/util/List;

    invoke-interface {v2}, Ljava/util/List;->size()I

    move-result v2

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    const-string v2, " artists"

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    const-string v2, "Artists"

    const/4 v3, 0x0

    invoke-direct {p0, v2, v1, v3}, Lcom/example/musicplayer/AlbumOverlay;->setHeader(Ljava/lang/String;Ljava/lang/String;Z)V

    .line 771
    invoke-direct {p0}, Lcom/example/musicplayer/AlbumOverlay;->paintTabs()V

    .line 772
    iget-object v1, p0, Lcom/example/musicplayer/AlbumOverlay;->emptyView:Landroid/widget/TextView;

    iget-object v2, p0, Lcom/example/musicplayer/AlbumOverlay;->artists:Ljava/util/List;

    invoke-interface {v2}, Ljava/util/List;->isEmpty()Z

    move-result v2

    if-eqz v2, :cond_32

    move v2, v3

    goto :goto_34

    :cond_32
    const/16 v2, 0x8

    :goto_34
    invoke-virtual {v1, v2}, Landroid/widget/TextView;->setVisibility(I)V

    .line 773
    iget-object v1, p0, Lcom/example/musicplayer/AlbumOverlay;->emptyView:Landroid/widget/TextView;

    const-string v2, "No artists found"

    invoke-virtual {v1, v2}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    .line 774
    iget-object v1, p0, Lcom/example/musicplayer/AlbumOverlay;->list:Landroid/widget/ListView;

    new-instance v2, Lcom/example/musicplayer/AlbumOverlay$RowAdapter;

    invoke-direct {v2, p0, v0}, Lcom/example/musicplayer/AlbumOverlay$RowAdapter;-><init>(Lcom/example/musicplayer/AlbumOverlay;Lcom/example/musicplayer/AlbumOverlay$1;)V

    invoke-virtual {v1, v2}, Landroid/widget/ListView;->setAdapter(Landroid/widget/ListAdapter;)V

    .line 775
    iget-object v0, p0, Lcom/example/musicplayer/AlbumOverlay;->list:Landroid/widget/ListView;

    invoke-virtual {v0, v3}, Landroid/widget/ListView;->setSelection(I)V

    return-void
.end method

.method private showBookmarks()V
    .registers 6

    const/4 v0, 0x2

    .line 720
    iput v0, p0, Lcom/example/musicplayer/AlbumOverlay;->mode:I

    const/4 v0, 0x0

    .line 721
    iput-object v0, p0, Lcom/example/musicplayer/AlbumOverlay;->currentAlbum:Lcom/example/musicplayer/AlbumOverlay$Album;

    .line 722
    invoke-direct {p0}, Lcom/example/musicplayer/AlbumOverlay;->readBookmarks()V

    .line 723
    invoke-direct {p0}, Lcom/example/musicplayer/AlbumOverlay;->bookmarkEntries()Ljava/util/List;

    move-result-object v1

    invoke-interface {v1}, Ljava/util/List;->size()I

    move-result v1

    if-nez v1, :cond_16

    .line 724
    const-string v2, "Tap the bookmark icon in the player"

    goto :goto_27

    :cond_16
    new-instance v2, Ljava/lang/StringBuilder;

    invoke-direct {v2}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v2, v1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    const-string v3, " saved positions"

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v2

    :goto_27
    const-string v3, "Bookmarks"

    const/4 v4, 0x0

    invoke-direct {p0, v3, v2, v4}, Lcom/example/musicplayer/AlbumOverlay;->setHeader(Ljava/lang/String;Ljava/lang/String;Z)V

    .line 725
    invoke-direct {p0}, Lcom/example/musicplayer/AlbumOverlay;->paintTabs()V

    .line 726
    iget-object v2, p0, Lcom/example/musicplayer/AlbumOverlay;->emptyView:Landroid/widget/TextView;

    if-nez v1, :cond_36

    move v1, v4

    goto :goto_38

    :cond_36
    const/16 v1, 0x8

    :goto_38
    invoke-virtual {v2, v1}, Landroid/widget/TextView;->setVisibility(I)V

    .line 727
    iget-object v1, p0, Lcom/example/musicplayer/AlbumOverlay;->emptyView:Landroid/widget/TextView;

    const-string v2, "No bookmarks yet.\nOpen the player and tap the bookmark icon."

    invoke-virtual {v1, v2}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    .line 728
    iget-object v1, p0, Lcom/example/musicplayer/AlbumOverlay;->list:Landroid/widget/ListView;

    new-instance v2, Lcom/example/musicplayer/AlbumOverlay$RowAdapter;

    invoke-direct {v2, p0, v0}, Lcom/example/musicplayer/AlbumOverlay$RowAdapter;-><init>(Lcom/example/musicplayer/AlbumOverlay;Lcom/example/musicplayer/AlbumOverlay$1;)V

    invoke-virtual {v1, v2}, Landroid/widget/ListView;->setAdapter(Landroid/widget/ListAdapter;)V

    .line 729
    iget-object v0, p0, Lcom/example/musicplayer/AlbumOverlay;->list:Landroid/widget/ListView;

    invoke-virtual {v0, v4}, Landroid/widget/ListView;->setSelection(I)V

    return-void
.end method

.method private showFolder(Lcom/example/musicplayer/AlbumOverlay$Folder;)V
    .registers 4

    .line 812
    new-instance v0, Lcom/example/musicplayer/AlbumOverlay$Album;

    invoke-direct {v0}, Lcom/example/musicplayer/AlbumOverlay$Album;-><init>()V

    .line 813
    iget-object v1, p1, Lcom/example/musicplayer/AlbumOverlay$Folder;->path:Ljava/lang/String;

    invoke-static {v1}, Lcom/example/musicplayer/AlbumOverlay;->folderName(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v1

    iput-object v1, v0, Lcom/example/musicplayer/AlbumOverlay$Album;->name:Ljava/lang/String;

    .line 814
    const-string v1, "Folder"

    iput-object v1, v0, Lcom/example/musicplayer/AlbumOverlay$Album;->artist:Ljava/lang/String;

    .line 815
    iget-object v1, v0, Lcom/example/musicplayer/AlbumOverlay$Album;->tracks:Ljava/util/List;

    iget-object p1, p1, Lcom/example/musicplayer/AlbumOverlay$Folder;->tracks:Ljava/util/List;

    invoke-interface {v1, p1}, Ljava/util/List;->addAll(Ljava/util/Collection;)Z

    .line 816
    invoke-direct {p0, v0}, Lcom/example/musicplayer/AlbumOverlay;->showAlbum(Lcom/example/musicplayer/AlbumOverlay$Album;)V

    const/4 p1, 0x4

    .line 817
    iput p1, p0, Lcom/example/musicplayer/AlbumOverlay;->detailParent:I

    return-void
.end method

.method private showFolders()V
    .registers 5

    const/4 v0, 0x4

    .line 801
    iput v0, p0, Lcom/example/musicplayer/AlbumOverlay;->mode:I

    const/4 v0, 0x0

    .line 802
    iput-object v0, p0, Lcom/example/musicplayer/AlbumOverlay;->currentAlbum:Lcom/example/musicplayer/AlbumOverlay$Album;

    .line 803
    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    iget-object v2, p0, Lcom/example/musicplayer/AlbumOverlay;->folders:Ljava/util/List;

    invoke-interface {v2}, Ljava/util/List;->size()I

    move-result v2

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    const-string v2, " folders"

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    const-string v2, "Folders"

    const/4 v3, 0x0

    invoke-direct {p0, v2, v1, v3}, Lcom/example/musicplayer/AlbumOverlay;->setHeader(Ljava/lang/String;Ljava/lang/String;Z)V

    .line 804
    invoke-direct {p0}, Lcom/example/musicplayer/AlbumOverlay;->paintTabs()V

    .line 805
    iget-object v1, p0, Lcom/example/musicplayer/AlbumOverlay;->emptyView:Landroid/widget/TextView;

    iget-object v2, p0, Lcom/example/musicplayer/AlbumOverlay;->folders:Ljava/util/List;

    invoke-interface {v2}, Ljava/util/List;->isEmpty()Z

    move-result v2

    if-eqz v2, :cond_32

    move v2, v3

    goto :goto_34

    :cond_32
    const/16 v2, 0x8

    :goto_34
    invoke-virtual {v1, v2}, Landroid/widget/TextView;->setVisibility(I)V

    .line 806
    iget-object v1, p0, Lcom/example/musicplayer/AlbumOverlay;->emptyView:Landroid/widget/TextView;

    const-string v2, "No folders found"

    invoke-virtual {v1, v2}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    .line 807
    iget-object v1, p0, Lcom/example/musicplayer/AlbumOverlay;->list:Landroid/widget/ListView;

    new-instance v2, Lcom/example/musicplayer/AlbumOverlay$RowAdapter;

    invoke-direct {v2, p0, v0}, Lcom/example/musicplayer/AlbumOverlay$RowAdapter;-><init>(Lcom/example/musicplayer/AlbumOverlay;Lcom/example/musicplayer/AlbumOverlay$1;)V

    invoke-virtual {v1, v2}, Landroid/widget/ListView;->setAdapter(Landroid/widget/ListAdapter;)V

    .line 808
    iget-object v0, p0, Lcom/example/musicplayer/AlbumOverlay;->list:Landroid/widget/ListView;

    invoke-virtual {v0, v3}, Landroid/widget/ListView;->setSelection(I)V

    return-void
.end method

.method private showTabSettings()V
    .registers 8

    .line 496
    const-string v0, "Folders"

    const-string v1, "Bookmarks"

    const-string v2, "Albums"

    const-string v3, "Artists"

    filled-new-array {v2, v3, v0, v1}, [Ljava/lang/String;

    move-result-object v0

    .line 497
    iget-boolean v1, p0, Lcom/example/musicplayer/AlbumOverlay;->showAlbumsTab:Z

    iget-boolean v2, p0, Lcom/example/musicplayer/AlbumOverlay;->showArtistsTab:Z

    iget-boolean v3, p0, Lcom/example/musicplayer/AlbumOverlay;->showFoldersTab:Z

    iget-boolean v4, p0, Lcom/example/musicplayer/AlbumOverlay;->showBookmarksTab:Z

    const/4 v5, 0x4

    new-array v5, v5, [Z

    const/4 v6, 0x0

    aput-boolean v1, v5, v6

    const/4 v1, 0x1

    aput-boolean v2, v5, v1

    const/4 v1, 0x2

    aput-boolean v3, v5, v1

    const/4 v1, 0x3

    aput-boolean v4, v5, v1

    .line 498
    new-instance v1, Landroid/app/AlertDialog$Builder;

    invoke-virtual {p0}, Lcom/example/musicplayer/AlbumOverlay;->getContext()Landroid/content/Context;

    move-result-object v2

    invoke-direct {v1, v2}, Landroid/app/AlertDialog$Builder;-><init>(Landroid/content/Context;)V

    const-string v2, "Visible tabs"

    .line 499
    invoke-virtual {v1, v2}, Landroid/app/AlertDialog$Builder;->setTitle(Ljava/lang/CharSequence;)Landroid/app/AlertDialog$Builder;

    move-result-object v1

    new-instance v2, Lcom/example/musicplayer/AlbumOverlay$7;

    invoke-direct {v2, p0, v5}, Lcom/example/musicplayer/AlbumOverlay$7;-><init>(Lcom/example/musicplayer/AlbumOverlay;[Z)V

    .line 500
    invoke-virtual {v1, v0, v5, v2}, Landroid/app/AlertDialog$Builder;->setMultiChoiceItems([Ljava/lang/CharSequence;[ZLandroid/content/DialogInterface$OnMultiChoiceClickListener;)Landroid/app/AlertDialog$Builder;

    move-result-object v0

    new-instance v1, Lcom/example/musicplayer/AlbumOverlay$6;

    invoke-direct {v1, p0, v5}, Lcom/example/musicplayer/AlbumOverlay$6;-><init>(Lcom/example/musicplayer/AlbumOverlay;[Z)V

    .line 506
    const-string v2, "Save"

    invoke-virtual {v0, v2, v1}, Landroid/app/AlertDialog$Builder;->setPositiveButton(Ljava/lang/CharSequence;Landroid/content/DialogInterface$OnClickListener;)Landroid/app/AlertDialog$Builder;

    move-result-object v0

    const-string v1, "Cancel"

    const/4 v2, 0x0

    .line 523
    invoke-virtual {v0, v1, v2}, Landroid/app/AlertDialog$Builder;->setNegativeButton(Ljava/lang/CharSequence;Landroid/content/DialogInterface$OnClickListener;)Landroid/app/AlertDialog$Builder;

    move-result-object v0

    .line 524
    invoke-virtual {v0}, Landroid/app/AlertDialog$Builder;->show()Landroid/app/AlertDialog;

    return-void
.end method

.method private ui(Ljava/lang/Runnable;)V
    .registers 3

    .line 203
    invoke-virtual {p0}, Lcom/example/musicplayer/AlbumOverlay;->getOwnerActivity()Landroid/app/Activity;

    move-result-object v0

    if-eqz v0, :cond_a

    .line 205
    invoke-virtual {v0, p1}, Landroid/app/Activity;->runOnUiThread(Ljava/lang/Runnable;)V

    return-void

    .line 206
    :cond_a
    iget-object v0, p0, Lcom/example/musicplayer/AlbumOverlay;->rootView:Landroid/widget/FrameLayout;

    if-eqz v0, :cond_12

    .line 207
    invoke-virtual {v0, p1}, Landroid/widget/FrameLayout;->post(Ljava/lang/Runnable;)Z

    return-void

    .line 209
    :cond_12
    invoke-interface {p1}, Ljava/lang/Runnable;->run()V

    return-void
.end method


# virtual methods
.method public onBackPressed()V
    .registers 3

    .line 247
    iget-object v0, p0, Lcom/example/musicplayer/AlbumOverlay;->currentAlbum:Lcom/example/musicplayer/AlbumOverlay$Album;

    if-eqz v0, :cond_1b

    const/4 v0, 0x0

    .line 248
    iput-object v0, p0, Lcom/example/musicplayer/AlbumOverlay;->currentAlbum:Lcom/example/musicplayer/AlbumOverlay$Album;

    .line 249
    iget v0, p0, Lcom/example/musicplayer/AlbumOverlay;->detailParent:I

    const/4 v1, 0x3

    if-ne v0, v1, :cond_10

    .line 250
    invoke-direct {p0}, Lcom/example/musicplayer/AlbumOverlay;->showArtists()V

    return-void

    :cond_10
    const/4 v1, 0x4

    if-ne v0, v1, :cond_17

    .line 252
    invoke-direct {p0}, Lcom/example/musicplayer/AlbumOverlay;->showFolders()V

    return-void

    .line 254
    :cond_17
    invoke-direct {p0}, Lcom/example/musicplayer/AlbumOverlay;->showAlbums()V

    return-void

    .line 258
    :cond_1b
    invoke-super {p0}, Landroid/app/Dialog;->onBackPressed()V

    return-void
.end method

.method protected onCreate(Landroid/os/Bundle;)V
    .registers 2

    .line 217
    invoke-super {p0, p1}, Landroid/app/Dialog;->onCreate(Landroid/os/Bundle;)V

    const/4 p1, 0x1

    .line 218
    invoke-virtual {p0, p1}, Lcom/example/musicplayer/AlbumOverlay;->requestWindowFeature(I)Z

    const/4 p1, 0x0

    .line 219
    invoke-virtual {p0, p1}, Lcom/example/musicplayer/AlbumOverlay;->setCanceledOnTouchOutside(Z)V

    .line 220
    invoke-direct {p0}, Lcom/example/musicplayer/AlbumOverlay;->buildUi()V

    .line 221
    invoke-direct {p0}, Lcom/example/musicplayer/AlbumOverlay;->loadLibrary()V

    return-void
.end method

.method protected onStart()V
    .registers 4

    .line 226
    invoke-super {p0}, Landroid/app/Dialog;->onStart()V

    .line 227
    invoke-virtual {p0}, Lcom/example/musicplayer/AlbumOverlay;->getWindow()Landroid/view/Window;

    move-result-object v0

    if-eqz v0, :cond_1e

    .line 229
    new-instance v1, Landroid/graphics/drawable/ColorDrawable;

    const v2, -0xf0eeeb

    invoke-direct {v1, v2}, Landroid/graphics/drawable/ColorDrawable;-><init>(I)V

    invoke-virtual {v0, v1}, Landroid/view/Window;->setBackgroundDrawable(Landroid/graphics/drawable/Drawable;)V

    .line 230
    invoke-virtual {v0, v2}, Landroid/view/Window;->setStatusBarColor(I)V

    .line 231
    invoke-virtual {v0, v2}, Landroid/view/Window;->setNavigationBarColor(I)V

    const/4 v1, -0x1

    .line 232
    invoke-virtual {v0, v1, v1}, Landroid/view/Window;->setLayout(II)V

    :cond_1e
    return-void
.end method

.method protected onStop()V
    .registers 2

    .line 238
    invoke-super {p0}, Landroid/app/Dialog;->onStop()V

    .line 239
    sget-object v0, Lcom/example/musicplayer/AlbumOverlay;->openDialog:Lcom/example/musicplayer/AlbumOverlay;

    if-ne v0, p0, :cond_a

    const/4 v0, 0x0

    .line 240
    sput-object v0, Lcom/example/musicplayer/AlbumOverlay;->openDialog:Lcom/example/musicplayer/AlbumOverlay;

    .line 242
    :cond_a
    iget-object v0, p0, Lcom/example/musicplayer/AlbumOverlay;->pool:Ljava/util/concurrent/ExecutorService;

    invoke-interface {v0}, Ljava/util/concurrent/ExecutorService;->shutdownNow()Ljava/util/List;

    return-void
.end method
