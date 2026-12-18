.class public final enum Lcom/example/musicplayer/ReverbPreset;
.super Ljava/lang/Enum;
.source "AudioClarityManager.kt"


# annotations
.annotation system Ldalvik/annotation/Signature;
    value = {
        "Ljava/lang/Enum<",
        "Lcom/example/musicplayer/ReverbPreset;",
        ">;"
    }
.end annotation

.annotation runtime Lkotlin/Metadata;
    d1 = {
        "\u0000\u0018\n\u0002\u0018\u0002\n\u0002\u0010\u0010\n\u0000\n\u0002\u0010\u000e\n\u0000\n\u0002\u0010\n\n\u0002\u0008\u000c\u0008\u0086\u0081\u0002\u0018\u00002\u0008\u0012\u0004\u0012\u00020\u00000\u0001B\u0019\u0008\u0002\u0012\u0006\u0010\u0002\u001a\u00020\u0003\u0012\u0006\u0010\u0004\u001a\u00020\u0005\u00a2\u0006\u0004\u0008\u0006\u0010\u0007R\u0011\u0010\u0002\u001a\u00020\u0003\u00a2\u0006\u0008\n\u0000\u001a\u0004\u0008\u0008\u0010\tR\u0011\u0010\u0004\u001a\u00020\u0005\u00a2\u0006\u0008\n\u0000\u001a\u0004\u0008\n\u0010\u000bj\u0002\u0008\u000cj\u0002\u0008\rj\u0002\u0008\u000ej\u0002\u0008\u000fj\u0002\u0008\u0010\u00a8\u0006\u0011"
    }
    d2 = {
        "Lcom/example/musicplayer/ReverbPreset;",
        "",
        "label",
        "",
        "preset",
        "",
        "<init>",
        "(Ljava/lang/String;ILjava/lang/String;S)V",
        "getLabel",
        "()Ljava/lang/String;",
        "getPreset",
        "()S",
        "NONE",
        "SMALL_ROOM",
        "MEDIUM_ROOM",
        "LARGE_ROOM",
        "PLATE",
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

.field private static final synthetic $VALUES:[Lcom/example/musicplayer/ReverbPreset;

.field public static final enum LARGE_ROOM:Lcom/example/musicplayer/ReverbPreset;

.field public static final enum MEDIUM_ROOM:Lcom/example/musicplayer/ReverbPreset;

.field public static final enum NONE:Lcom/example/musicplayer/ReverbPreset;

.field public static final enum PLATE:Lcom/example/musicplayer/ReverbPreset;

.field public static final enum SMALL_ROOM:Lcom/example/musicplayer/ReverbPreset;


# instance fields
.field private final label:Ljava/lang/String;

.field private final preset:S


# direct methods
.method private static final synthetic $values()[Lcom/example/musicplayer/ReverbPreset;
    .registers 5

    sget-object v0, Lcom/example/musicplayer/ReverbPreset;->NONE:Lcom/example/musicplayer/ReverbPreset;

    sget-object v1, Lcom/example/musicplayer/ReverbPreset;->SMALL_ROOM:Lcom/example/musicplayer/ReverbPreset;

    sget-object v2, Lcom/example/musicplayer/ReverbPreset;->MEDIUM_ROOM:Lcom/example/musicplayer/ReverbPreset;

    sget-object v3, Lcom/example/musicplayer/ReverbPreset;->LARGE_ROOM:Lcom/example/musicplayer/ReverbPreset;

    sget-object v4, Lcom/example/musicplayer/ReverbPreset;->PLATE:Lcom/example/musicplayer/ReverbPreset;

    filled-new-array {v0, v1, v2, v3, v4}, [Lcom/example/musicplayer/ReverbPreset;

    move-result-object v0

    return-object v0
.end method

.method static constructor <clinit>()V
    .registers 5

    .line 26
    new-instance v0, Lcom/example/musicplayer/ReverbPreset;

    const/4 v1, 0x0

    const-string v2, "None"

    const-string v3, "NONE"

    invoke-direct {v0, v3, v1, v2, v1}, Lcom/example/musicplayer/ReverbPreset;-><init>(Ljava/lang/String;ILjava/lang/String;S)V

    sput-object v0, Lcom/example/musicplayer/ReverbPreset;->NONE:Lcom/example/musicplayer/ReverbPreset;

    .line 27
    new-instance v0, Lcom/example/musicplayer/ReverbPreset;

    const/4 v1, 0x1

    const-string v2, "Small Room"

    const-string v3, "SMALL_ROOM"

    invoke-direct {v0, v3, v1, v2, v1}, Lcom/example/musicplayer/ReverbPreset;-><init>(Ljava/lang/String;ILjava/lang/String;S)V

    sput-object v0, Lcom/example/musicplayer/ReverbPreset;->SMALL_ROOM:Lcom/example/musicplayer/ReverbPreset;

    .line 28
    new-instance v0, Lcom/example/musicplayer/ReverbPreset;

    const/4 v1, 0x2

    const-string v2, "Medium Room"

    const-string v3, "MEDIUM_ROOM"

    invoke-direct {v0, v3, v1, v2, v1}, Lcom/example/musicplayer/ReverbPreset;-><init>(Ljava/lang/String;ILjava/lang/String;S)V

    sput-object v0, Lcom/example/musicplayer/ReverbPreset;->MEDIUM_ROOM:Lcom/example/musicplayer/ReverbPreset;

    .line 29
    new-instance v0, Lcom/example/musicplayer/ReverbPreset;

    const/4 v1, 0x3

    const-string v2, "Large Room"

    const-string v3, "LARGE_ROOM"

    invoke-direct {v0, v3, v1, v2, v1}, Lcom/example/musicplayer/ReverbPreset;-><init>(Ljava/lang/String;ILjava/lang/String;S)V

    sput-object v0, Lcom/example/musicplayer/ReverbPreset;->LARGE_ROOM:Lcom/example/musicplayer/ReverbPreset;

    .line 30
    new-instance v0, Lcom/example/musicplayer/ReverbPreset;

    const-string v1, "Plate"

    const/4 v2, 0x6

    const-string v3, "PLATE"

    const/4 v4, 0x4

    invoke-direct {v0, v3, v4, v1, v2}, Lcom/example/musicplayer/ReverbPreset;-><init>(Ljava/lang/String;ILjava/lang/String;S)V

    sput-object v0, Lcom/example/musicplayer/ReverbPreset;->PLATE:Lcom/example/musicplayer/ReverbPreset;

    invoke-static {}, Lcom/example/musicplayer/ReverbPreset;->$values()[Lcom/example/musicplayer/ReverbPreset;

    move-result-object v0

    sput-object v0, Lcom/example/musicplayer/ReverbPreset;->$VALUES:[Lcom/example/musicplayer/ReverbPreset;

    check-cast v0, [Ljava/lang/Enum;

    invoke-static {v0}, Lkotlin/enums/EnumEntriesKt;->enumEntries([Ljava/lang/Enum;)Lkotlin/enums/EnumEntries;

    move-result-object v0

    sput-object v0, Lcom/example/musicplayer/ReverbPreset;->$ENTRIES:Lkotlin/enums/EnumEntries;

    return-void
.end method

.method private constructor <init>(Ljava/lang/String;ILjava/lang/String;S)V
    .registers 5
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/lang/String;",
            "S)V"
        }
    .end annotation

    .line 25
    invoke-direct {p0, p1, p2}, Ljava/lang/Enum;-><init>(Ljava/lang/String;I)V

    iput-object p3, p0, Lcom/example/musicplayer/ReverbPreset;->label:Ljava/lang/String;

    iput-short p4, p0, Lcom/example/musicplayer/ReverbPreset;->preset:S

    return-void
.end method

.method public static getEntries()Lkotlin/enums/EnumEntries;
    .registers 1
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()",
            "Lkotlin/enums/EnumEntries<",
            "Lcom/example/musicplayer/ReverbPreset;",
            ">;"
        }
    .end annotation

    sget-object v0, Lcom/example/musicplayer/ReverbPreset;->$ENTRIES:Lkotlin/enums/EnumEntries;

    return-object v0
.end method

.method public static valueOf(Ljava/lang/String;)Lcom/example/musicplayer/ReverbPreset;
    .registers 2

    const-class v0, Lcom/example/musicplayer/ReverbPreset;

    invoke-static {v0, p0}, Ljava/lang/Enum;->valueOf(Ljava/lang/Class;Ljava/lang/String;)Ljava/lang/Enum;

    move-result-object p0

    check-cast p0, Lcom/example/musicplayer/ReverbPreset;

    return-object p0
.end method

.method public static values()[Lcom/example/musicplayer/ReverbPreset;
    .registers 1

    sget-object v0, Lcom/example/musicplayer/ReverbPreset;->$VALUES:[Lcom/example/musicplayer/ReverbPreset;

    invoke-virtual {v0}, Ljava/lang/Object;->clone()Ljava/lang/Object;

    move-result-object v0

    check-cast v0, [Lcom/example/musicplayer/ReverbPreset;

    return-object v0
.end method


# virtual methods
.method public final getLabel()Ljava/lang/String;
    .registers 2

    .line 25
    iget-object v0, p0, Lcom/example/musicplayer/ReverbPreset;->label:Ljava/lang/String;

    return-object v0
.end method

.method public final getPreset()S
    .registers 2

    .line 25
    iget-short v0, p0, Lcom/example/musicplayer/ReverbPreset;->preset:S

    return v0
.end method
