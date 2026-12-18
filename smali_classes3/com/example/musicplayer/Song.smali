.class public final Lcom/example/musicplayer/Song;
.super Ljava/lang/Object;
.source "Song.kt"


# annotations
.annotation runtime Lkotlin/Metadata;
    d1 = {
        "\u00000\n\u0002\u0018\u0002\n\u0002\u0010\u0000\n\u0000\n\u0002\u0010\t\n\u0000\n\u0002\u0010\u000e\n\u0002\u0008\u0004\n\u0002\u0018\u0002\n\u0002\u0008\u001c\n\u0002\u0010\u000b\n\u0002\u0008\u0002\n\u0002\u0010\u0008\n\u0002\u0008\u0002\u0008\u0087\u0008\u0018\u00002\u00020\u0001BS\u0012\u0006\u0010\u0002\u001a\u00020\u0003\u0012\u0006\u0010\u0004\u001a\u00020\u0005\u0012\u0006\u0010\u0006\u001a\u00020\u0005\u0012\u0006\u0010\u0007\u001a\u00020\u0005\u0012\u0006\u0010\u0008\u001a\u00020\u0003\u0012\u0006\u0010\t\u001a\u00020\n\u0012\u0006\u0010\u000b\u001a\u00020\u0005\u0012\u0008\u0008\u0002\u0010\u000c\u001a\u00020\u0003\u0012\u0008\u0008\u0002\u0010\r\u001a\u00020\u0005\u00a2\u0006\u0004\u0008\u000e\u0010\u000fJ\t\u0010\u001c\u001a\u00020\u0003H\u00c6\u0003J\t\u0010\u001d\u001a\u00020\u0005H\u00c6\u0003J\t\u0010\u001e\u001a\u00020\u0005H\u00c6\u0003J\t\u0010\u001f\u001a\u00020\u0005H\u00c6\u0003J\t\u0010 \u001a\u00020\u0003H\u00c6\u0003J\t\u0010!\u001a\u00020\nH\u00c6\u0003J\t\u0010\"\u001a\u00020\u0005H\u00c6\u0003J\t\u0010#\u001a\u00020\u0003H\u00c6\u0003J\t\u0010$\u001a\u00020\u0005H\u00c6\u0003Jc\u0010%\u001a\u00020\u00002\u0008\u0008\u0002\u0010\u0002\u001a\u00020\u00032\u0008\u0008\u0002\u0010\u0004\u001a\u00020\u00052\u0008\u0008\u0002\u0010\u0006\u001a\u00020\u00052\u0008\u0008\u0002\u0010\u0007\u001a\u00020\u00052\u0008\u0008\u0002\u0010\u0008\u001a\u00020\u00032\u0008\u0008\u0002\u0010\t\u001a\u00020\n2\u0008\u0008\u0002\u0010\u000b\u001a\u00020\u00052\u0008\u0008\u0002\u0010\u000c\u001a\u00020\u00032\u0008\u0008\u0002\u0010\r\u001a\u00020\u0005H\u00c6\u0001J\u0013\u0010&\u001a\u00020\'2\u0008\u0010(\u001a\u0004\u0018\u00010\u0001H\u00d6\u0003J\t\u0010)\u001a\u00020*H\u00d6\u0001J\t\u0010+\u001a\u00020\u0005H\u00d6\u0001R\u0011\u0010\u0002\u001a\u00020\u0003\u00a2\u0006\u0008\n\u0000\u001a\u0004\u0008\u0010\u0010\u0011R\u0011\u0010\u0004\u001a\u00020\u0005\u00a2\u0006\u0008\n\u0000\u001a\u0004\u0008\u0012\u0010\u0013R\u0011\u0010\u0006\u001a\u00020\u0005\u00a2\u0006\u0008\n\u0000\u001a\u0004\u0008\u0014\u0010\u0013R\u0011\u0010\u0007\u001a\u00020\u0005\u00a2\u0006\u0008\n\u0000\u001a\u0004\u0008\u0015\u0010\u0013R\u0011\u0010\u0008\u001a\u00020\u0003\u00a2\u0006\u0008\n\u0000\u001a\u0004\u0008\u0016\u0010\u0011R\u0011\u0010\t\u001a\u00020\n\u00a2\u0006\u0008\n\u0000\u001a\u0004\u0008\u0017\u0010\u0018R\u0011\u0010\u000b\u001a\u00020\u0005\u00a2\u0006\u0008\n\u0000\u001a\u0004\u0008\u0019\u0010\u0013R\u0011\u0010\u000c\u001a\u00020\u0003\u00a2\u0006\u0008\n\u0000\u001a\u0004\u0008\u001a\u0010\u0011R\u0011\u0010\r\u001a\u00020\u0005\u00a2\u0006\u0008\n\u0000\u001a\u0004\u0008\u001b\u0010\u0013\u00a8\u0006,"
    }
    d2 = {
        "Lcom/example/musicplayer/Song;",
        "",
        "id",
        "",
        "title",
        "",
        "artist",
        "album",
        "duration",
        "contentUri",
        "Landroid/net/Uri;",
        "folderPath",
        "dateAdded",
        "filePath",
        "<init>",
        "(JLjava/lang/String;Ljava/lang/String;Ljava/lang/String;JLandroid/net/Uri;Ljava/lang/String;JLjava/lang/String;)V",
        "getId",
        "()J",
        "getTitle",
        "()Ljava/lang/String;",
        "getArtist",
        "getAlbum",
        "getDuration",
        "getContentUri",
        "()Landroid/net/Uri;",
        "getFolderPath",
        "getDateAdded",
        "getFilePath",
        "component1",
        "component2",
        "component3",
        "component4",
        "component5",
        "component6",
        "component7",
        "component8",
        "component9",
        "copy",
        "equals",
        "",
        "other",
        "hashCode",
        "",
        "toString",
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
.field public static final $stable:I = 0x8


# instance fields
.field private final album:Ljava/lang/String;

.field private final artist:Ljava/lang/String;

.field private final contentUri:Landroid/net/Uri;

.field private final dateAdded:J

.field private final duration:J

.field private final filePath:Ljava/lang/String;

.field private final folderPath:Ljava/lang/String;

.field private final id:J

.field private final title:Ljava/lang/String;


# direct methods
.method static constructor <clinit>()V
    .registers 0

    return-void
.end method

.method public constructor <init>(JLjava/lang/String;Ljava/lang/String;Ljava/lang/String;JLandroid/net/Uri;Ljava/lang/String;JLjava/lang/String;)V
    .registers 14

    const-string v0, "title"

    invoke-static {p3, v0}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullParameter(Ljava/lang/Object;Ljava/lang/String;)V

    const-string v0, "artist"

    invoke-static {p4, v0}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullParameter(Ljava/lang/Object;Ljava/lang/String;)V

    const-string v0, "album"

    invoke-static {p5, v0}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullParameter(Ljava/lang/Object;Ljava/lang/String;)V

    const-string v0, "contentUri"

    invoke-static {p8, v0}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullParameter(Ljava/lang/Object;Ljava/lang/String;)V

    const-string v0, "folderPath"

    invoke-static {p9, v0}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullParameter(Ljava/lang/Object;Ljava/lang/String;)V

    const-string v0, "filePath"

    invoke-static {p12, v0}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullParameter(Ljava/lang/Object;Ljava/lang/String;)V

    .line 5
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 6
    iput-wide p1, p0, Lcom/example/musicplayer/Song;->id:J

    .line 7
    iput-object p3, p0, Lcom/example/musicplayer/Song;->title:Ljava/lang/String;

    .line 8
    iput-object p4, p0, Lcom/example/musicplayer/Song;->artist:Ljava/lang/String;

    .line 9
    iput-object p5, p0, Lcom/example/musicplayer/Song;->album:Ljava/lang/String;

    .line 10
    iput-wide p6, p0, Lcom/example/musicplayer/Song;->duration:J

    .line 11
    iput-object p8, p0, Lcom/example/musicplayer/Song;->contentUri:Landroid/net/Uri;

    .line 12
    iput-object p9, p0, Lcom/example/musicplayer/Song;->folderPath:Ljava/lang/String;

    .line 13
    iput-wide p10, p0, Lcom/example/musicplayer/Song;->dateAdded:J

    .line 14
    iput-object p12, p0, Lcom/example/musicplayer/Song;->filePath:Ljava/lang/String;

    return-void
.end method

.method public synthetic constructor <init>(JLjava/lang/String;Ljava/lang/String;Ljava/lang/String;JLandroid/net/Uri;Ljava/lang/String;JLjava/lang/String;ILkotlin/jvm/internal/DefaultConstructorMarker;)V
    .registers 31

    move/from16 v0, p13

    and-int/lit16 v1, v0, 0x80

    if-eqz v1, :cond_a

    const-wide/16 v1, 0x0

    move-wide v13, v1

    goto :goto_c

    :cond_a
    move-wide/from16 v13, p10

    :goto_c
    and-int/lit16 v0, v0, 0x100

    if-eqz v0, :cond_14

    .line 14
    const-string v0, ""

    move-object v15, v0

    goto :goto_16

    :cond_14
    move-object/from16 v15, p12

    :goto_16
    move-object/from16 v3, p0

    move-wide/from16 v4, p1

    move-object/from16 v6, p3

    move-object/from16 v7, p4

    move-object/from16 v8, p5

    move-wide/from16 v9, p6

    move-object/from16 v11, p8

    move-object/from16 v12, p9

    .line 5
    invoke-direct/range {v3 .. v15}, Lcom/example/musicplayer/Song;-><init>(JLjava/lang/String;Ljava/lang/String;Ljava/lang/String;JLandroid/net/Uri;Ljava/lang/String;JLjava/lang/String;)V

    return-void
.end method

.method public static synthetic copy$default(Lcom/example/musicplayer/Song;JLjava/lang/String;Ljava/lang/String;Ljava/lang/String;JLandroid/net/Uri;Ljava/lang/String;JLjava/lang/String;ILjava/lang/Object;)Lcom/example/musicplayer/Song;
    .registers 28

    move/from16 v0, p13

    and-int/lit8 v1, v0, 0x1

    if-eqz v1, :cond_8

    iget-wide p1, p0, Lcom/example/musicplayer/Song;->id:J

    :cond_8
    move-wide v1, p1

    and-int/lit8 p1, v0, 0x2

    if-eqz p1, :cond_11

    iget-object p1, p0, Lcom/example/musicplayer/Song;->title:Ljava/lang/String;

    move-object v3, p1

    goto :goto_13

    :cond_11
    move-object/from16 v3, p3

    :goto_13
    and-int/lit8 p1, v0, 0x4

    if-eqz p1, :cond_1b

    iget-object p1, p0, Lcom/example/musicplayer/Song;->artist:Ljava/lang/String;

    move-object v4, p1

    goto :goto_1d

    :cond_1b
    move-object/from16 v4, p4

    :goto_1d
    and-int/lit8 p1, v0, 0x8

    if-eqz p1, :cond_25

    iget-object p1, p0, Lcom/example/musicplayer/Song;->album:Ljava/lang/String;

    move-object v5, p1

    goto :goto_27

    :cond_25
    move-object/from16 v5, p5

    :goto_27
    and-int/lit8 p1, v0, 0x10

    if-eqz p1, :cond_2f

    iget-wide p1, p0, Lcom/example/musicplayer/Song;->duration:J

    move-wide v6, p1

    goto :goto_31

    :cond_2f
    move-wide/from16 v6, p6

    :goto_31
    and-int/lit8 p1, v0, 0x20

    if-eqz p1, :cond_39

    iget-object p1, p0, Lcom/example/musicplayer/Song;->contentUri:Landroid/net/Uri;

    move-object v8, p1

    goto :goto_3b

    :cond_39
    move-object/from16 v8, p8

    :goto_3b
    and-int/lit8 p1, v0, 0x40

    if-eqz p1, :cond_43

    iget-object p1, p0, Lcom/example/musicplayer/Song;->folderPath:Ljava/lang/String;

    move-object v9, p1

    goto :goto_45

    :cond_43
    move-object/from16 v9, p9

    :goto_45
    and-int/lit16 p1, v0, 0x80

    if-eqz p1, :cond_4d

    iget-wide p1, p0, Lcom/example/musicplayer/Song;->dateAdded:J

    move-wide v10, p1

    goto :goto_4f

    :cond_4d
    move-wide/from16 v10, p10

    :goto_4f
    and-int/lit16 p1, v0, 0x100

    if-eqz p1, :cond_57

    iget-object p1, p0, Lcom/example/musicplayer/Song;->filePath:Ljava/lang/String;

    move-object v12, p1

    goto :goto_59

    :cond_57
    move-object/from16 v12, p12

    :goto_59
    move-object v0, p0

    invoke-virtual/range {v0 .. v12}, Lcom/example/musicplayer/Song;->copy(JLjava/lang/String;Ljava/lang/String;Ljava/lang/String;JLandroid/net/Uri;Ljava/lang/String;JLjava/lang/String;)Lcom/example/musicplayer/Song;

    move-result-object p0

    return-object p0
.end method


# virtual methods
.method public final component1()J
    .registers 3

    iget-wide v0, p0, Lcom/example/musicplayer/Song;->id:J

    return-wide v0
.end method

.method public final component2()Ljava/lang/String;
    .registers 2

    iget-object v0, p0, Lcom/example/musicplayer/Song;->title:Ljava/lang/String;

    return-object v0
.end method

.method public final component3()Ljava/lang/String;
    .registers 2

    iget-object v0, p0, Lcom/example/musicplayer/Song;->artist:Ljava/lang/String;

    return-object v0
.end method

.method public final component4()Ljava/lang/String;
    .registers 2

    iget-object v0, p0, Lcom/example/musicplayer/Song;->album:Ljava/lang/String;

    return-object v0
.end method

.method public final component5()J
    .registers 3

    iget-wide v0, p0, Lcom/example/musicplayer/Song;->duration:J

    return-wide v0
.end method

.method public final component6()Landroid/net/Uri;
    .registers 2

    iget-object v0, p0, Lcom/example/musicplayer/Song;->contentUri:Landroid/net/Uri;

    return-object v0
.end method

.method public final component7()Ljava/lang/String;
    .registers 2

    iget-object v0, p0, Lcom/example/musicplayer/Song;->folderPath:Ljava/lang/String;

    return-object v0
.end method

.method public final component8()J
    .registers 3

    iget-wide v0, p0, Lcom/example/musicplayer/Song;->dateAdded:J

    return-wide v0
.end method

.method public final component9()Ljava/lang/String;
    .registers 2

    iget-object v0, p0, Lcom/example/musicplayer/Song;->filePath:Ljava/lang/String;

    return-object v0
.end method

.method public final copy(JLjava/lang/String;Ljava/lang/String;Ljava/lang/String;JLandroid/net/Uri;Ljava/lang/String;JLjava/lang/String;)Lcom/example/musicplayer/Song;
    .registers 27

    const-string v0, "title"

    move-object/from16 v4, p3

    invoke-static {v4, v0}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullParameter(Ljava/lang/Object;Ljava/lang/String;)V

    const-string v0, "artist"

    move-object/from16 v5, p4

    invoke-static {v5, v0}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullParameter(Ljava/lang/Object;Ljava/lang/String;)V

    const-string v0, "album"

    move-object/from16 v6, p5

    invoke-static {v6, v0}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullParameter(Ljava/lang/Object;Ljava/lang/String;)V

    const-string v0, "contentUri"

    move-object/from16 v9, p8

    invoke-static {v9, v0}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullParameter(Ljava/lang/Object;Ljava/lang/String;)V

    const-string v0, "folderPath"

    move-object/from16 v10, p9

    invoke-static {v10, v0}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullParameter(Ljava/lang/Object;Ljava/lang/String;)V

    const-string v0, "filePath"

    move-object/from16 v13, p12

    invoke-static {v13, v0}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullParameter(Ljava/lang/Object;Ljava/lang/String;)V

    new-instance v1, Lcom/example/musicplayer/Song;

    move-wide v2, p1

    move-wide/from16 v7, p6

    move-wide/from16 v11, p10

    invoke-direct/range {v1 .. v13}, Lcom/example/musicplayer/Song;-><init>(JLjava/lang/String;Ljava/lang/String;Ljava/lang/String;JLandroid/net/Uri;Ljava/lang/String;JLjava/lang/String;)V

    return-object v1
.end method

.method public equals(Ljava/lang/Object;)Z
    .registers 9

    const/4 v0, 0x1

    if-ne p0, p1, :cond_4

    return v0

    :cond_4
    instance-of v1, p1, Lcom/example/musicplayer/Song;

    const/4 v2, 0x0

    if-nez v1, :cond_a

    return v2

    :cond_a
    check-cast p1, Lcom/example/musicplayer/Song;

    iget-wide v3, p0, Lcom/example/musicplayer/Song;->id:J

    iget-wide v5, p1, Lcom/example/musicplayer/Song;->id:J

    cmp-long v1, v3, v5

    if-eqz v1, :cond_15

    return v2

    :cond_15
    iget-object v1, p0, Lcom/example/musicplayer/Song;->title:Ljava/lang/String;

    iget-object v3, p1, Lcom/example/musicplayer/Song;->title:Ljava/lang/String;

    invoke-static {v1, v3}, Lkotlin/jvm/internal/Intrinsics;->areEqual(Ljava/lang/Object;Ljava/lang/Object;)Z

    move-result v1

    if-nez v1, :cond_20

    return v2

    :cond_20
    iget-object v1, p0, Lcom/example/musicplayer/Song;->artist:Ljava/lang/String;

    iget-object v3, p1, Lcom/example/musicplayer/Song;->artist:Ljava/lang/String;

    invoke-static {v1, v3}, Lkotlin/jvm/internal/Intrinsics;->areEqual(Ljava/lang/Object;Ljava/lang/Object;)Z

    move-result v1

    if-nez v1, :cond_2b

    return v2

    :cond_2b
    iget-object v1, p0, Lcom/example/musicplayer/Song;->album:Ljava/lang/String;

    iget-object v3, p1, Lcom/example/musicplayer/Song;->album:Ljava/lang/String;

    invoke-static {v1, v3}, Lkotlin/jvm/internal/Intrinsics;->areEqual(Ljava/lang/Object;Ljava/lang/Object;)Z

    move-result v1

    if-nez v1, :cond_36

    return v2

    :cond_36
    iget-wide v3, p0, Lcom/example/musicplayer/Song;->duration:J

    iget-wide v5, p1, Lcom/example/musicplayer/Song;->duration:J

    cmp-long v1, v3, v5

    if-eqz v1, :cond_3f

    return v2

    :cond_3f
    iget-object v1, p0, Lcom/example/musicplayer/Song;->contentUri:Landroid/net/Uri;

    iget-object v3, p1, Lcom/example/musicplayer/Song;->contentUri:Landroid/net/Uri;

    invoke-static {v1, v3}, Lkotlin/jvm/internal/Intrinsics;->areEqual(Ljava/lang/Object;Ljava/lang/Object;)Z

    move-result v1

    if-nez v1, :cond_4a

    return v2

    :cond_4a
    iget-object v1, p0, Lcom/example/musicplayer/Song;->folderPath:Ljava/lang/String;

    iget-object v3, p1, Lcom/example/musicplayer/Song;->folderPath:Ljava/lang/String;

    invoke-static {v1, v3}, Lkotlin/jvm/internal/Intrinsics;->areEqual(Ljava/lang/Object;Ljava/lang/Object;)Z

    move-result v1

    if-nez v1, :cond_55

    return v2

    :cond_55
    iget-wide v3, p0, Lcom/example/musicplayer/Song;->dateAdded:J

    iget-wide v5, p1, Lcom/example/musicplayer/Song;->dateAdded:J

    cmp-long v1, v3, v5

    if-eqz v1, :cond_5e

    return v2

    :cond_5e
    iget-object v1, p0, Lcom/example/musicplayer/Song;->filePath:Ljava/lang/String;

    iget-object p1, p1, Lcom/example/musicplayer/Song;->filePath:Ljava/lang/String;

    invoke-static {v1, p1}, Lkotlin/jvm/internal/Intrinsics;->areEqual(Ljava/lang/Object;Ljava/lang/Object;)Z

    move-result p1

    if-nez p1, :cond_69

    return v2

    :cond_69
    return v0
.end method

.method public final getAlbum()Ljava/lang/String;
    .registers 2

    .line 9
    iget-object v0, p0, Lcom/example/musicplayer/Song;->album:Ljava/lang/String;

    return-object v0
.end method

.method public final getArtist()Ljava/lang/String;
    .registers 2

    .line 8
    iget-object v0, p0, Lcom/example/musicplayer/Song;->artist:Ljava/lang/String;

    return-object v0
.end method

.method public final getContentUri()Landroid/net/Uri;
    .registers 2

    .line 11
    iget-object v0, p0, Lcom/example/musicplayer/Song;->contentUri:Landroid/net/Uri;

    return-object v0
.end method

.method public final getDateAdded()J
    .registers 3

    .line 13
    iget-wide v0, p0, Lcom/example/musicplayer/Song;->dateAdded:J

    return-wide v0
.end method

.method public final getDuration()J
    .registers 3

    .line 10
    iget-wide v0, p0, Lcom/example/musicplayer/Song;->duration:J

    return-wide v0
.end method

.method public final getFilePath()Ljava/lang/String;
    .registers 2

    .line 14
    iget-object v0, p0, Lcom/example/musicplayer/Song;->filePath:Ljava/lang/String;

    return-object v0
.end method

.method public final getFolderPath()Ljava/lang/String;
    .registers 2

    .line 12
    iget-object v0, p0, Lcom/example/musicplayer/Song;->folderPath:Ljava/lang/String;

    return-object v0
.end method

.method public final getId()J
    .registers 3

    .line 6
    iget-wide v0, p0, Lcom/example/musicplayer/Song;->id:J

    return-wide v0
.end method

.method public final getTitle()Ljava/lang/String;
    .registers 2

    .line 7
    iget-object v0, p0, Lcom/example/musicplayer/Song;->title:Ljava/lang/String;

    return-object v0
.end method

.method public hashCode()I
    .registers 4

    iget-wide v0, p0, Lcom/example/musicplayer/Song;->id:J

    invoke-static {v0, v1}, Ljava/lang/Long;->hashCode(J)I

    move-result v0

    mul-int/lit8 v0, v0, 0x1f

    iget-object v1, p0, Lcom/example/musicplayer/Song;->title:Ljava/lang/String;

    invoke-virtual {v1}, Ljava/lang/String;->hashCode()I

    move-result v1

    add-int/2addr v0, v1

    mul-int/lit8 v0, v0, 0x1f

    iget-object v1, p0, Lcom/example/musicplayer/Song;->artist:Ljava/lang/String;

    invoke-virtual {v1}, Ljava/lang/String;->hashCode()I

    move-result v1

    add-int/2addr v0, v1

    mul-int/lit8 v0, v0, 0x1f

    iget-object v1, p0, Lcom/example/musicplayer/Song;->album:Ljava/lang/String;

    invoke-virtual {v1}, Ljava/lang/String;->hashCode()I

    move-result v1

    add-int/2addr v0, v1

    mul-int/lit8 v0, v0, 0x1f

    iget-wide v1, p0, Lcom/example/musicplayer/Song;->duration:J

    invoke-static {v1, v2}, Ljava/lang/Long;->hashCode(J)I

    move-result v1

    add-int/2addr v0, v1

    mul-int/lit8 v0, v0, 0x1f

    iget-object v1, p0, Lcom/example/musicplayer/Song;->contentUri:Landroid/net/Uri;

    invoke-virtual {v1}, Landroid/net/Uri;->hashCode()I

    move-result v1

    add-int/2addr v0, v1

    mul-int/lit8 v0, v0, 0x1f

    iget-object v1, p0, Lcom/example/musicplayer/Song;->folderPath:Ljava/lang/String;

    invoke-virtual {v1}, Ljava/lang/String;->hashCode()I

    move-result v1

    add-int/2addr v0, v1

    mul-int/lit8 v0, v0, 0x1f

    iget-wide v1, p0, Lcom/example/musicplayer/Song;->dateAdded:J

    invoke-static {v1, v2}, Ljava/lang/Long;->hashCode(J)I

    move-result v1

    add-int/2addr v0, v1

    mul-int/lit8 v0, v0, 0x1f

    iget-object v1, p0, Lcom/example/musicplayer/Song;->filePath:Ljava/lang/String;

    invoke-virtual {v1}, Ljava/lang/String;->hashCode()I

    move-result v1

    add-int/2addr v0, v1

    return v0
.end method

.method public toString()Ljava/lang/String;
    .registers 15

    iget-wide v0, p0, Lcom/example/musicplayer/Song;->id:J

    iget-object v2, p0, Lcom/example/musicplayer/Song;->title:Ljava/lang/String;

    iget-object v3, p0, Lcom/example/musicplayer/Song;->artist:Ljava/lang/String;

    iget-object v4, p0, Lcom/example/musicplayer/Song;->album:Ljava/lang/String;

    iget-wide v5, p0, Lcom/example/musicplayer/Song;->duration:J

    iget-object v7, p0, Lcom/example/musicplayer/Song;->contentUri:Landroid/net/Uri;

    iget-object v8, p0, Lcom/example/musicplayer/Song;->folderPath:Ljava/lang/String;

    iget-wide v9, p0, Lcom/example/musicplayer/Song;->dateAdded:J

    iget-object v11, p0, Lcom/example/musicplayer/Song;->filePath:Ljava/lang/String;

    new-instance v12, Ljava/lang/StringBuilder;

    const-string v13, "Song(id="

    invoke-direct {v12, v13}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v12, v0, v1}, Ljava/lang/StringBuilder;->append(J)Ljava/lang/StringBuilder;

    move-result-object v0

    const-string v1, ", title="

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    const-string v1, ", artist="

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    const-string v1, ", album="

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    const-string v1, ", duration="

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0, v5, v6}, Ljava/lang/StringBuilder;->append(J)Ljava/lang/StringBuilder;

    move-result-object v0

    const-string v1, ", contentUri="

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0, v7}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    move-result-object v0

    const-string v1, ", folderPath="

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0, v8}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    const-string v1, ", dateAdded="

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0, v9, v10}, Ljava/lang/StringBuilder;->append(J)Ljava/lang/StringBuilder;

    move-result-object v0

    const-string v1, ", filePath="

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0, v11}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    const-string v1, ")"

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    return-object v0
.end method
