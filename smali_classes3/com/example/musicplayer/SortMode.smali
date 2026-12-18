.class public final enum Lcom/example/musicplayer/SortMode;
.super Ljava/lang/Enum;
.source "MusicViewModel.kt"


# annotations
.annotation system Ldalvik/annotation/Signature;
    value = {
        "Ljava/lang/Enum<",
        "Lcom/example/musicplayer/SortMode;",
        ">;"
    }
.end annotation

.annotation runtime Lkotlin/Metadata;
    d1 = {
        "\u0000\u0012\n\u0002\u0018\u0002\n\u0002\u0010\u0010\n\u0000\n\u0002\u0010\u000e\n\u0002\u0008\u000b\u0008\u0086\u0081\u0002\u0018\u00002\u0008\u0012\u0004\u0012\u00020\u00000\u0001B\u0011\u0008\u0002\u0012\u0006\u0010\u0002\u001a\u00020\u0003\u00a2\u0006\u0004\u0008\u0004\u0010\u0005R\u0011\u0010\u0002\u001a\u00020\u0003\u00a2\u0006\u0008\n\u0000\u001a\u0004\u0008\u0006\u0010\u0007j\u0002\u0008\u0008j\u0002\u0008\tj\u0002\u0008\nj\u0002\u0008\u000bj\u0002\u0008\u000cj\u0002\u0008\r\u00a8\u0006\u000e"
    }
    d2 = {
        "Lcom/example/musicplayer/SortMode;",
        "",
        "label",
        "",
        "<init>",
        "(Ljava/lang/String;ILjava/lang/String;)V",
        "getLabel",
        "()Ljava/lang/String;",
        "TITLE_ASC",
        "TITLE_DESC",
        "ARTIST",
        "ALBUM",
        "DURATION",
        "DATE_ADDED",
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


# static fields
.field private static final synthetic $ENTRIES:Lkotlin/enums/EnumEntries;

.field private static final synthetic $VALUES:[Lcom/example/musicplayer/SortMode;

.field public static final enum ALBUM:Lcom/example/musicplayer/SortMode;

.field public static final enum ARTIST:Lcom/example/musicplayer/SortMode;

.field public static final enum DATE_ADDED:Lcom/example/musicplayer/SortMode;

.field public static final enum DURATION:Lcom/example/musicplayer/SortMode;

.field public static final enum TITLE_ASC:Lcom/example/musicplayer/SortMode;

.field public static final enum TITLE_DESC:Lcom/example/musicplayer/SortMode;


# instance fields
.field private final label:Ljava/lang/String;


# direct methods
.method private static final synthetic $values()[Lcom/example/musicplayer/SortMode;
    .registers 6

    sget-object v0, Lcom/example/musicplayer/SortMode;->TITLE_ASC:Lcom/example/musicplayer/SortMode;

    sget-object v1, Lcom/example/musicplayer/SortMode;->TITLE_DESC:Lcom/example/musicplayer/SortMode;

    sget-object v2, Lcom/example/musicplayer/SortMode;->ARTIST:Lcom/example/musicplayer/SortMode;

    sget-object v3, Lcom/example/musicplayer/SortMode;->ALBUM:Lcom/example/musicplayer/SortMode;

    sget-object v4, Lcom/example/musicplayer/SortMode;->DURATION:Lcom/example/musicplayer/SortMode;

    sget-object v5, Lcom/example/musicplayer/SortMode;->DATE_ADDED:Lcom/example/musicplayer/SortMode;

    filled-new-array/range {v0 .. v5}, [Lcom/example/musicplayer/SortMode;

    move-result-object v0

    return-object v0
.end method

.method static constructor <clinit>()V
    .registers 4

    .line 39
    new-instance v0, Lcom/example/musicplayer/SortMode;

    const/4 v1, 0x0

    const-string v2, "Title A-Z"

    const-string v3, "TITLE_ASC"

    invoke-direct {v0, v3, v1, v2}, Lcom/example/musicplayer/SortMode;-><init>(Ljava/lang/String;ILjava/lang/String;)V

    sput-object v0, Lcom/example/musicplayer/SortMode;->TITLE_ASC:Lcom/example/musicplayer/SortMode;

    .line 40
    new-instance v0, Lcom/example/musicplayer/SortMode;

    const/4 v1, 0x1

    const-string v2, "Title Z-A"

    const-string v3, "TITLE_DESC"

    invoke-direct {v0, v3, v1, v2}, Lcom/example/musicplayer/SortMode;-><init>(Ljava/lang/String;ILjava/lang/String;)V

    sput-object v0, Lcom/example/musicplayer/SortMode;->TITLE_DESC:Lcom/example/musicplayer/SortMode;

    .line 41
    new-instance v0, Lcom/example/musicplayer/SortMode;

    const/4 v1, 0x2

    const-string v2, "Artist"

    const-string v3, "ARTIST"

    invoke-direct {v0, v3, v1, v2}, Lcom/example/musicplayer/SortMode;-><init>(Ljava/lang/String;ILjava/lang/String;)V

    sput-object v0, Lcom/example/musicplayer/SortMode;->ARTIST:Lcom/example/musicplayer/SortMode;

    .line 42
    new-instance v0, Lcom/example/musicplayer/SortMode;

    const/4 v1, 0x3

    const-string v2, "Album"

    const-string v3, "ALBUM"

    invoke-direct {v0, v3, v1, v2}, Lcom/example/musicplayer/SortMode;-><init>(Ljava/lang/String;ILjava/lang/String;)V

    sput-object v0, Lcom/example/musicplayer/SortMode;->ALBUM:Lcom/example/musicplayer/SortMode;

    .line 43
    new-instance v0, Lcom/example/musicplayer/SortMode;

    const/4 v1, 0x4

    const-string v2, "Duration"

    const-string v3, "DURATION"

    invoke-direct {v0, v3, v1, v2}, Lcom/example/musicplayer/SortMode;-><init>(Ljava/lang/String;ILjava/lang/String;)V

    sput-object v0, Lcom/example/musicplayer/SortMode;->DURATION:Lcom/example/musicplayer/SortMode;

    .line 44
    new-instance v0, Lcom/example/musicplayer/SortMode;

    const/4 v1, 0x5

    const-string v2, "Recently Added"

    const-string v3, "DATE_ADDED"

    invoke-direct {v0, v3, v1, v2}, Lcom/example/musicplayer/SortMode;-><init>(Ljava/lang/String;ILjava/lang/String;)V

    sput-object v0, Lcom/example/musicplayer/SortMode;->DATE_ADDED:Lcom/example/musicplayer/SortMode;

    invoke-static {}, Lcom/example/musicplayer/SortMode;->$values()[Lcom/example/musicplayer/SortMode;

    move-result-object v0

    sput-object v0, Lcom/example/musicplayer/SortMode;->$VALUES:[Lcom/example/musicplayer/SortMode;

    check-cast v0, [Ljava/lang/Enum;

    invoke-static {v0}, Lkotlin/enums/EnumEntriesKt;->enumEntries([Ljava/lang/Enum;)Lkotlin/enums/EnumEntries;

    move-result-object v0

    sput-object v0, Lcom/example/musicplayer/SortMode;->$ENTRIES:Lkotlin/enums/EnumEntries;

    return-void
.end method

.method private constructor <init>(Ljava/lang/String;ILjava/lang/String;)V
    .registers 4
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/lang/String;",
            ")V"
        }
    .end annotation

    .line 38
    invoke-direct {p0, p1, p2}, Ljava/lang/Enum;-><init>(Ljava/lang/String;I)V

    iput-object p3, p0, Lcom/example/musicplayer/SortMode;->label:Ljava/lang/String;

    return-void
.end method

.method public static getEntries()Lkotlin/enums/EnumEntries;
    .registers 1
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()",
            "Lkotlin/enums/EnumEntries<",
            "Lcom/example/musicplayer/SortMode;",
            ">;"
        }
    .end annotation

    sget-object v0, Lcom/example/musicplayer/SortMode;->$ENTRIES:Lkotlin/enums/EnumEntries;

    return-object v0
.end method

.method public static valueOf(Ljava/lang/String;)Lcom/example/musicplayer/SortMode;
    .registers 2

    const-class v0, Lcom/example/musicplayer/SortMode;

    invoke-static {v0, p0}, Ljava/lang/Enum;->valueOf(Ljava/lang/Class;Ljava/lang/String;)Ljava/lang/Enum;

    move-result-object p0

    check-cast p0, Lcom/example/musicplayer/SortMode;

    return-object p0
.end method

.method public static values()[Lcom/example/musicplayer/SortMode;
    .registers 1

    sget-object v0, Lcom/example/musicplayer/SortMode;->$VALUES:[Lcom/example/musicplayer/SortMode;

    invoke-virtual {v0}, Ljava/lang/Object;->clone()Ljava/lang/Object;

    move-result-object v0

    check-cast v0, [Lcom/example/musicplayer/SortMode;

    return-object v0
.end method


# virtual methods
.method public final getLabel()Ljava/lang/String;
    .registers 2

    .line 38
    iget-object v0, p0, Lcom/example/musicplayer/SortMode;->label:Ljava/lang/String;

    return-object v0
.end method
