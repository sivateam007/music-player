.class public final enum Lcom/example/musicplayer/WidgetStyle;
.super Ljava/lang/Enum;
.source "MusicWidget.kt"


# annotations
.annotation system Ldalvik/annotation/Signature;
    value = {
        "Ljava/lang/Enum<",
        "Lcom/example/musicplayer/WidgetStyle;",
        ">;"
    }
.end annotation

.annotation runtime Lkotlin/Metadata;
    d1 = {
        "\u0000\u000c\n\u0002\u0018\u0002\n\u0002\u0010\u0010\n\u0002\u0008\u0006\u0008\u0086\u0081\u0002\u0018\u00002\u0008\u0012\u0004\u0012\u00020\u00000\u0001B\t\u0008\u0002\u00a2\u0006\u0004\u0008\u0002\u0010\u0003j\u0002\u0008\u0004j\u0002\u0008\u0005j\u0002\u0008\u0006\u00a8\u0006\u0007"
    }
    d2 = {
        "Lcom/example/musicplayer/WidgetStyle;",
        "",
        "<init>",
        "(Ljava/lang/String;I)V",
        "COMPACT",
        "MEDIUM",
        "LARGE",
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

.field private static final synthetic $VALUES:[Lcom/example/musicplayer/WidgetStyle;

.field public static final enum COMPACT:Lcom/example/musicplayer/WidgetStyle;

.field public static final enum LARGE:Lcom/example/musicplayer/WidgetStyle;

.field public static final enum MEDIUM:Lcom/example/musicplayer/WidgetStyle;


# direct methods
.method private static final synthetic $values()[Lcom/example/musicplayer/WidgetStyle;
    .registers 3

    sget-object v0, Lcom/example/musicplayer/WidgetStyle;->COMPACT:Lcom/example/musicplayer/WidgetStyle;

    sget-object v1, Lcom/example/musicplayer/WidgetStyle;->MEDIUM:Lcom/example/musicplayer/WidgetStyle;

    sget-object v2, Lcom/example/musicplayer/WidgetStyle;->LARGE:Lcom/example/musicplayer/WidgetStyle;

    filled-new-array {v0, v1, v2}, [Lcom/example/musicplayer/WidgetStyle;

    move-result-object v0

    return-object v0
.end method

.method static constructor <clinit>()V
    .registers 3

    .line 77
    new-instance v0, Lcom/example/musicplayer/WidgetStyle;

    const-string v1, "COMPACT"

    const/4 v2, 0x0

    invoke-direct {v0, v1, v2}, Lcom/example/musicplayer/WidgetStyle;-><init>(Ljava/lang/String;I)V

    sput-object v0, Lcom/example/musicplayer/WidgetStyle;->COMPACT:Lcom/example/musicplayer/WidgetStyle;

    new-instance v0, Lcom/example/musicplayer/WidgetStyle;

    const-string v1, "MEDIUM"

    const/4 v2, 0x1

    invoke-direct {v0, v1, v2}, Lcom/example/musicplayer/WidgetStyle;-><init>(Ljava/lang/String;I)V

    sput-object v0, Lcom/example/musicplayer/WidgetStyle;->MEDIUM:Lcom/example/musicplayer/WidgetStyle;

    new-instance v0, Lcom/example/musicplayer/WidgetStyle;

    const-string v1, "LARGE"

    const/4 v2, 0x2

    invoke-direct {v0, v1, v2}, Lcom/example/musicplayer/WidgetStyle;-><init>(Ljava/lang/String;I)V

    sput-object v0, Lcom/example/musicplayer/WidgetStyle;->LARGE:Lcom/example/musicplayer/WidgetStyle;

    invoke-static {}, Lcom/example/musicplayer/WidgetStyle;->$values()[Lcom/example/musicplayer/WidgetStyle;

    move-result-object v0

    sput-object v0, Lcom/example/musicplayer/WidgetStyle;->$VALUES:[Lcom/example/musicplayer/WidgetStyle;

    check-cast v0, [Ljava/lang/Enum;

    invoke-static {v0}, Lkotlin/enums/EnumEntriesKt;->enumEntries([Ljava/lang/Enum;)Lkotlin/enums/EnumEntries;

    move-result-object v0

    sput-object v0, Lcom/example/musicplayer/WidgetStyle;->$ENTRIES:Lkotlin/enums/EnumEntries;

    return-void
.end method

.method private constructor <init>(Ljava/lang/String;I)V
    .registers 3
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()V"
        }
    .end annotation

    .line 77
    invoke-direct {p0, p1, p2}, Ljava/lang/Enum;-><init>(Ljava/lang/String;I)V

    return-void
.end method

.method public static getEntries()Lkotlin/enums/EnumEntries;
    .registers 1
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()",
            "Lkotlin/enums/EnumEntries<",
            "Lcom/example/musicplayer/WidgetStyle;",
            ">;"
        }
    .end annotation

    sget-object v0, Lcom/example/musicplayer/WidgetStyle;->$ENTRIES:Lkotlin/enums/EnumEntries;

    return-object v0
.end method

.method public static valueOf(Ljava/lang/String;)Lcom/example/musicplayer/WidgetStyle;
    .registers 2

    const-class v0, Lcom/example/musicplayer/WidgetStyle;

    invoke-static {v0, p0}, Ljava/lang/Enum;->valueOf(Ljava/lang/Class;Ljava/lang/String;)Ljava/lang/Enum;

    move-result-object p0

    check-cast p0, Lcom/example/musicplayer/WidgetStyle;

    return-object p0
.end method

.method public static values()[Lcom/example/musicplayer/WidgetStyle;
    .registers 1

    sget-object v0, Lcom/example/musicplayer/WidgetStyle;->$VALUES:[Lcom/example/musicplayer/WidgetStyle;

    invoke-virtual {v0}, Ljava/lang/Object;->clone()Ljava/lang/Object;

    move-result-object v0

    check-cast v0, [Lcom/example/musicplayer/WidgetStyle;

    return-object v0
.end method
