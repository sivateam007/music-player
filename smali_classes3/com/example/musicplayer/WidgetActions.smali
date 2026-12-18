.class public final Lcom/example/musicplayer/WidgetActions;
.super Ljava/lang/Object;
.source "MusicWidget.kt"


# annotations
.annotation runtime Lkotlin/Metadata;
    d1 = {
        "\u0000\u0014\n\u0002\u0018\u0002\n\u0002\u0010\u0000\n\u0002\u0008\u0003\n\u0002\u0010\u000e\n\u0002\u0008\u0004\u0008\u00c7\u0002\u0018\u00002\u00020\u0001B\t\u0008\u0002\u00a2\u0006\u0004\u0008\u0002\u0010\u0003R\u000e\u0010\u0004\u001a\u00020\u0005X\u0086T\u00a2\u0006\u0002\n\u0000R\u000e\u0010\u0006\u001a\u00020\u0005X\u0086T\u00a2\u0006\u0002\n\u0000R\u000e\u0010\u0007\u001a\u00020\u0005X\u0086T\u00a2\u0006\u0002\n\u0000R\u000e\u0010\u0008\u001a\u00020\u0005X\u0086T\u00a2\u0006\u0002\n\u0000\u00a8\u0006\t"
    }
    d2 = {
        "Lcom/example/musicplayer/WidgetActions;",
        "",
        "<init>",
        "()V",
        "EXTRA_COMMAND",
        "",
        "CMD_PREV",
        "CMD_PLAY_PAUSE",
        "CMD_NEXT",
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
.field public static final $stable:I = 0x0

.field public static final CMD_NEXT:Ljava/lang/String; = "next"

.field public static final CMD_PLAY_PAUSE:Ljava/lang/String; = "play_pause"

.field public static final CMD_PREV:Ljava/lang/String; = "prev"

.field public static final EXTRA_COMMAND:Ljava/lang/String; = "widget_command"

.field public static final INSTANCE:Lcom/example/musicplayer/WidgetActions;


# direct methods
.method static constructor <clinit>()V
    .registers 1

    new-instance v0, Lcom/example/musicplayer/WidgetActions;

    invoke-direct {v0}, Lcom/example/musicplayer/WidgetActions;-><init>()V

    sput-object v0, Lcom/example/musicplayer/WidgetActions;->INSTANCE:Lcom/example/musicplayer/WidgetActions;

    return-void
.end method

.method private constructor <init>()V
    .registers 1

    .line 37
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method
