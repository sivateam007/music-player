.class public final enum Lcom/example/musicplayer/EffectLevel;
.super Ljava/lang/Enum;
.source "AudioClarityManager.kt"


# annotations
.annotation system Ldalvik/annotation/Signature;
    value = {
        "Ljava/lang/Enum<",
        "Lcom/example/musicplayer/EffectLevel;",
        ">;"
    }
.end annotation

.annotation runtime Lkotlin/Metadata;
    d1 = {
        "\u0000\u0012\n\u0002\u0018\u0002\n\u0002\u0010\u0010\n\u0000\n\u0002\u0010\u000e\n\u0002\u0008\t\u0008\u0086\u0081\u0002\u0018\u00002\u0008\u0012\u0004\u0012\u00020\u00000\u0001B\u0011\u0008\u0002\u0012\u0006\u0010\u0002\u001a\u00020\u0003\u00a2\u0006\u0004\u0008\u0004\u0010\u0005R\u0011\u0010\u0002\u001a\u00020\u0003\u00a2\u0006\u0008\n\u0000\u001a\u0004\u0008\u0006\u0010\u0007j\u0002\u0008\u0008j\u0002\u0008\tj\u0002\u0008\nj\u0002\u0008\u000b\u00a8\u0006\u000c"
    }
    d2 = {
        "Lcom/example/musicplayer/EffectLevel;",
        "",
        "label",
        "",
        "<init>",
        "(Ljava/lang/String;ILjava/lang/String;)V",
        "getLabel",
        "()Ljava/lang/String;",
        "OFF",
        "LOW",
        "MED",
        "HIGH",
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

.field private static final synthetic $VALUES:[Lcom/example/musicplayer/EffectLevel;

.field public static final enum HIGH:Lcom/example/musicplayer/EffectLevel;

.field public static final enum LOW:Lcom/example/musicplayer/EffectLevel;

.field public static final enum MED:Lcom/example/musicplayer/EffectLevel;

.field public static final enum OFF:Lcom/example/musicplayer/EffectLevel;


# instance fields
.field private final label:Ljava/lang/String;


# direct methods
.method private static final synthetic $values()[Lcom/example/musicplayer/EffectLevel;
    .registers 4

    sget-object v0, Lcom/example/musicplayer/EffectLevel;->OFF:Lcom/example/musicplayer/EffectLevel;

    sget-object v1, Lcom/example/musicplayer/EffectLevel;->LOW:Lcom/example/musicplayer/EffectLevel;

    sget-object v2, Lcom/example/musicplayer/EffectLevel;->MED:Lcom/example/musicplayer/EffectLevel;

    sget-object v3, Lcom/example/musicplayer/EffectLevel;->HIGH:Lcom/example/musicplayer/EffectLevel;

    filled-new-array {v0, v1, v2, v3}, [Lcom/example/musicplayer/EffectLevel;

    move-result-object v0

    return-object v0
.end method

.method static constructor <clinit>()V
    .registers 4

    .line 22
    new-instance v0, Lcom/example/musicplayer/EffectLevel;

    const/4 v1, 0x0

    const-string v2, "Off"

    const-string v3, "OFF"

    invoke-direct {v0, v3, v1, v2}, Lcom/example/musicplayer/EffectLevel;-><init>(Ljava/lang/String;ILjava/lang/String;)V

    sput-object v0, Lcom/example/musicplayer/EffectLevel;->OFF:Lcom/example/musicplayer/EffectLevel;

    new-instance v0, Lcom/example/musicplayer/EffectLevel;

    const/4 v1, 0x1

    const-string v2, "Low"

    const-string v3, "LOW"

    invoke-direct {v0, v3, v1, v2}, Lcom/example/musicplayer/EffectLevel;-><init>(Ljava/lang/String;ILjava/lang/String;)V

    sput-object v0, Lcom/example/musicplayer/EffectLevel;->LOW:Lcom/example/musicplayer/EffectLevel;

    new-instance v0, Lcom/example/musicplayer/EffectLevel;

    const/4 v1, 0x2

    const-string v2, "Med"

    const-string v3, "MED"

    invoke-direct {v0, v3, v1, v2}, Lcom/example/musicplayer/EffectLevel;-><init>(Ljava/lang/String;ILjava/lang/String;)V

    sput-object v0, Lcom/example/musicplayer/EffectLevel;->MED:Lcom/example/musicplayer/EffectLevel;

    new-instance v0, Lcom/example/musicplayer/EffectLevel;

    const/4 v1, 0x3

    const-string v2, "High"

    const-string v3, "HIGH"

    invoke-direct {v0, v3, v1, v2}, Lcom/example/musicplayer/EffectLevel;-><init>(Ljava/lang/String;ILjava/lang/String;)V

    sput-object v0, Lcom/example/musicplayer/EffectLevel;->HIGH:Lcom/example/musicplayer/EffectLevel;

    invoke-static {}, Lcom/example/musicplayer/EffectLevel;->$values()[Lcom/example/musicplayer/EffectLevel;

    move-result-object v0

    sput-object v0, Lcom/example/musicplayer/EffectLevel;->$VALUES:[Lcom/example/musicplayer/EffectLevel;

    check-cast v0, [Ljava/lang/Enum;

    invoke-static {v0}, Lkotlin/enums/EnumEntriesKt;->enumEntries([Ljava/lang/Enum;)Lkotlin/enums/EnumEntries;

    move-result-object v0

    sput-object v0, Lcom/example/musicplayer/EffectLevel;->$ENTRIES:Lkotlin/enums/EnumEntries;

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

    .line 21
    invoke-direct {p0, p1, p2}, Ljava/lang/Enum;-><init>(Ljava/lang/String;I)V

    iput-object p3, p0, Lcom/example/musicplayer/EffectLevel;->label:Ljava/lang/String;

    return-void
.end method

.method public static getEntries()Lkotlin/enums/EnumEntries;
    .registers 1
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()",
            "Lkotlin/enums/EnumEntries<",
            "Lcom/example/musicplayer/EffectLevel;",
            ">;"
        }
    .end annotation

    sget-object v0, Lcom/example/musicplayer/EffectLevel;->$ENTRIES:Lkotlin/enums/EnumEntries;

    return-object v0
.end method

.method public static valueOf(Ljava/lang/String;)Lcom/example/musicplayer/EffectLevel;
    .registers 2

    const-class v0, Lcom/example/musicplayer/EffectLevel;

    invoke-static {v0, p0}, Ljava/lang/Enum;->valueOf(Ljava/lang/Class;Ljava/lang/String;)Ljava/lang/Enum;

    move-result-object p0

    check-cast p0, Lcom/example/musicplayer/EffectLevel;

    return-object p0
.end method

.method public static values()[Lcom/example/musicplayer/EffectLevel;
    .registers 1

    sget-object v0, Lcom/example/musicplayer/EffectLevel;->$VALUES:[Lcom/example/musicplayer/EffectLevel;

    invoke-virtual {v0}, Ljava/lang/Object;->clone()Ljava/lang/Object;

    move-result-object v0

    check-cast v0, [Lcom/example/musicplayer/EffectLevel;

    return-object v0
.end method


# virtual methods
.method public final getLabel()Ljava/lang/String;
    .registers 2

    .line 21
    iget-object v0, p0, Lcom/example/musicplayer/EffectLevel;->label:Ljava/lang/String;

    return-object v0
.end method
