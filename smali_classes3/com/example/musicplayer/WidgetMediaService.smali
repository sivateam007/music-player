.class public final Lcom/example/musicplayer/WidgetMediaService;
.super Landroid/app/Service;
.source "WidgetMediaService.kt"


# annotations
.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Lcom/example/musicplayer/WidgetMediaService$Companion;
    }
.end annotation

.annotation system Ldalvik/annotation/SourceDebugExtension;
    value = "SMAP\nWidgetMediaService.kt\nKotlin\n*S Kotlin\n*F\n+ 1 WidgetMediaService.kt\ncom/example/musicplayer/WidgetMediaService\n+ 2 fake.kt\nkotlin/jvm/internal/FakeKt\n*L\n1#1,85:1\n1#2:86\n*E\n"
.end annotation

.annotation runtime Lkotlin/Metadata;
    d1 = {
        "\u0000@\n\u0002\u0018\u0002\n\u0002\u0018\u0002\n\u0002\u0008\u0003\n\u0002\u0018\u0002\n\u0002\u0018\u0002\n\u0002\u0008\u0002\n\u0002\u0010\u000e\n\u0000\n\u0002\u0018\u0002\n\u0000\n\u0002\u0018\u0002\n\u0000\n\u0002\u0010\u0002\n\u0000\n\u0002\u0010\u0008\n\u0002\u0008\u0005\n\u0002\u0018\u0002\n\u0002\u0008\u0003\u0008\u0007\u0018\u0000 \u00192\u00020\u0001:\u0001\u0019B\u0007\u00a2\u0006\u0004\u0008\u0002\u0010\u0003J\u0014\u0010\n\u001a\u0004\u0018\u00010\u000b2\u0008\u0010\u000c\u001a\u0004\u0018\u00010\rH\u0016J\u0008\u0010\u000e\u001a\u00020\u000fH\u0016J\"\u0010\u0010\u001a\u00020\u00112\u0008\u0010\u000c\u001a\u0004\u0018\u00010\r2\u0006\u0010\u0012\u001a\u00020\u00112\u0006\u0010\u0013\u001a\u00020\u0011H\u0016J\u0008\u0010\u0014\u001a\u00020\u000fH\u0002J\u0008\u0010\u0015\u001a\u00020\u000fH\u0002J\u0008\u0010\u0016\u001a\u00020\u0017H\u0002J\u0008\u0010\u0018\u001a\u00020\u000fH\u0016R\u0016\u0010\u0004\u001a\n\u0012\u0004\u0012\u00020\u0006\u0018\u00010\u0005X\u0082\u000e\u00a2\u0006\u0002\n\u0000R\u0010\u0010\u0007\u001a\u0004\u0018\u00010\u0006X\u0082\u000e\u00a2\u0006\u0002\n\u0000R\u0010\u0010\u0008\u001a\u0004\u0018\u00010\tX\u0082\u000e\u00a2\u0006\u0002\n\u0000\u00a8\u0006\u001a"
    }
    d2 = {
        "Lcom/example/musicplayer/WidgetMediaService;",
        "Landroid/app/Service;",
        "<init>",
        "()V",
        "controllerFuture",
        "Lcom/google/common/util/concurrent/ListenableFuture;",
        "Landroidx/media3/session/MediaController;",
        "mediaController",
        "pendingCommand",
        "",
        "onBind",
        "Landroid/os/IBinder;",
        "intent",
        "Landroid/content/Intent;",
        "onCreate",
        "",
        "onStartCommand",
        "",
        "flags",
        "startId",
        "executePendingCommand",
        "createNotificationChannel",
        "buildNotification",
        "Landroid/app/Notification;",
        "onDestroy",
        "Companion",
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
.field public static final $stable:I

.field private static final CHANNEL_ID:Ljava/lang/String; = "widget_control"

.field public static final Companion:Lcom/example/musicplayer/WidgetMediaService$Companion;

.field private static final NOTIFICATION_ID:I = 0x3e9


# instance fields
.field private controllerFuture:Lcom/google/common/util/concurrent/ListenableFuture;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Lcom/google/common/util/concurrent/ListenableFuture<",
            "Landroidx/media3/session/MediaController;",
            ">;"
        }
    .end annotation
.end field

.field private mediaController:Landroidx/media3/session/MediaController;

.field private pendingCommand:Ljava/lang/String;


# direct methods
.method static constructor <clinit>()V
    .registers 2

    new-instance v0, Lcom/example/musicplayer/WidgetMediaService$Companion;

    const/4 v1, 0x0

    invoke-direct {v0, v1}, Lcom/example/musicplayer/WidgetMediaService$Companion;-><init>(Lkotlin/jvm/internal/DefaultConstructorMarker;)V

    sput-object v0, Lcom/example/musicplayer/WidgetMediaService;->Companion:Lcom/example/musicplayer/WidgetMediaService$Companion;

    const/16 v0, 0x8

    sput v0, Lcom/example/musicplayer/WidgetMediaService;->$stable:I

    return-void
.end method

.method public constructor <init>()V
    .registers 1

    .line 17
    invoke-direct {p0}, Landroid/app/Service;-><init>()V

    return-void
.end method

.method private final buildNotification()Landroid/app/Notification;
    .registers 4

    .line 67
    new-instance v0, Landroidx/core/app/NotificationCompat$Builder;

    move-object v1, p0

    check-cast v1, Landroid/content/Context;

    const-string v2, "widget_control"

    invoke-direct {v0, v1, v2}, Landroidx/core/app/NotificationCompat$Builder;-><init>(Landroid/content/Context;Ljava/lang/String;)V

    const v1, 0x1080024

    .line 68
    invoke-virtual {v0, v1}, Landroidx/core/app/NotificationCompat$Builder;->setSmallIcon(I)Landroidx/core/app/NotificationCompat$Builder;

    move-result-object v0

    .line 69
    const-string v1, "MusicPlayer"

    check-cast v1, Ljava/lang/CharSequence;

    invoke-virtual {v0, v1}, Landroidx/core/app/NotificationCompat$Builder;->setContentTitle(Ljava/lang/CharSequence;)Landroidx/core/app/NotificationCompat$Builder;

    move-result-object v0

    .line 70
    const-string v1, "Controlling playback from widget"

    check-cast v1, Ljava/lang/CharSequence;

    invoke-virtual {v0, v1}, Landroidx/core/app/NotificationCompat$Builder;->setContentText(Ljava/lang/CharSequence;)Landroidx/core/app/NotificationCompat$Builder;

    move-result-object v0

    const/4 v1, 0x1

    .line 71
    invoke-virtual {v0, v1}, Landroidx/core/app/NotificationCompat$Builder;->setOngoing(Z)Landroidx/core/app/NotificationCompat$Builder;

    move-result-object v0

    .line 72
    invoke-virtual {v0}, Landroidx/core/app/NotificationCompat$Builder;->build()Landroid/app/Notification;

    move-result-object v0

    const-string v1, "build(...)"

    invoke-static {v0, v1}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullExpressionValue(Ljava/lang/Object;Ljava/lang/String;)V

    return-object v0
.end method

.method private final createNotificationChannel()V
    .registers 6

    .line 60
    const-string v0, "notification"

    invoke-virtual {p0, v0}, Lcom/example/musicplayer/WidgetMediaService;->getSystemService(Ljava/lang/String;)Ljava/lang/Object;

    move-result-object v0

    const-string v1, "null cannot be cast to non-null type android.app.NotificationManager"

    invoke-static {v0, v1}, Lkotlin/jvm/internal/Intrinsics;->checkNotNull(Ljava/lang/Object;Ljava/lang/String;)V

    check-cast v0, Landroid/app/NotificationManager;

    .line 62
    new-instance v1, Landroid/app/NotificationChannel;

    const-string v2, "Music Widget"

    check-cast v2, Ljava/lang/CharSequence;

    const/4 v3, 0x2

    const-string v4, "widget_control"

    invoke-direct {v1, v4, v2, v3}, Landroid/app/NotificationChannel;-><init>(Ljava/lang/String;Ljava/lang/CharSequence;I)V

    .line 61
    invoke-virtual {v0, v1}, Landroid/app/NotificationManager;->createNotificationChannel(Landroid/app/NotificationChannel;)V

    return-void
.end method

.method private final executePendingCommand()V
    .registers 5

    .line 46
    iget-object v0, p0, Lcom/example/musicplayer/WidgetMediaService;->mediaController:Landroidx/media3/session/MediaController;

    if-nez v0, :cond_5

    goto :goto_9

    .line 47
    :cond_5
    iget-object v1, p0, Lcom/example/musicplayer/WidgetMediaService;->pendingCommand:Ljava/lang/String;

    if-nez v1, :cond_a

    :goto_9
    return-void

    :cond_a
    const/4 v2, 0x0

    .line 48
    iput-object v2, p0, Lcom/example/musicplayer/WidgetMediaService;->pendingCommand:Ljava/lang/String;

    .line 49
    invoke-virtual {v1}, Ljava/lang/String;->hashCode()I

    move-result v2

    const v3, 0x338af3

    if-eq v2, v3, :cond_44

    const v3, 0x34a233

    if-eq v2, v3, :cond_38

    const v3, 0x7298dd2b

    if-eq v2, v3, :cond_21

    goto :goto_50

    :cond_21
    const-string v2, "play_pause"

    invoke-virtual {v1, v2}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v1

    if-nez v1, :cond_2a

    goto :goto_50

    .line 52
    :cond_2a
    invoke-virtual {v0}, Landroidx/media3/session/MediaController;->isPlaying()Z

    move-result v1

    if-eqz v1, :cond_34

    invoke-virtual {v0}, Landroidx/media3/session/MediaController;->pause()V

    goto :goto_50

    :cond_34
    invoke-virtual {v0}, Landroidx/media3/session/MediaController;->play()V

    goto :goto_50

    .line 49
    :cond_38
    const-string v2, "prev"

    invoke-virtual {v1, v2}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v1

    if-eqz v1, :cond_50

    .line 50
    invoke-virtual {v0}, Landroidx/media3/session/MediaController;->seekToPrevious()V

    goto :goto_50

    .line 49
    :cond_44
    const-string v2, "next"

    invoke-virtual {v1, v2}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v1

    if-nez v1, :cond_4d

    goto :goto_50

    .line 54
    :cond_4d
    invoke-virtual {v0}, Landroidx/media3/session/MediaController;->seekToNext()V

    .line 56
    :cond_50
    :goto_50
    invoke-virtual {p0}, Lcom/example/musicplayer/WidgetMediaService;->stopSelf()V

    return-void
.end method

.method static final onCreate$lambda$0(Lcom/example/musicplayer/WidgetMediaService;)V
    .registers 2

    .line 31
    iget-object v0, p0, Lcom/example/musicplayer/WidgetMediaService;->controllerFuture:Lcom/google/common/util/concurrent/ListenableFuture;

    if-eqz v0, :cond_b

    invoke-interface {v0}, Lcom/google/common/util/concurrent/ListenableFuture;->get()Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Landroidx/media3/session/MediaController;

    goto :goto_c

    :cond_b
    const/4 v0, 0x0

    :goto_c
    iput-object v0, p0, Lcom/example/musicplayer/WidgetMediaService;->mediaController:Landroidx/media3/session/MediaController;

    .line 32
    invoke-direct {p0}, Lcom/example/musicplayer/WidgetMediaService;->executePendingCommand()V

    return-void
.end method


# virtual methods
.method public onBind(Landroid/content/Intent;)Landroid/os/IBinder;
    .registers 2

    const/4 p1, 0x0

    return-object p1
.end method

.method public onCreate()V
    .registers 5

    .line 26
    invoke-super {p0}, Landroid/app/Service;->onCreate()V

    .line 27
    invoke-direct {p0}, Lcom/example/musicplayer/WidgetMediaService;->createNotificationChannel()V

    .line 28
    new-instance v0, Landroidx/media3/session/SessionToken;

    move-object v1, p0

    check-cast v1, Landroid/content/Context;

    new-instance v2, Landroid/content/ComponentName;

    const-class v3, Lcom/example/musicplayer/MusicService;

    invoke-direct {v2, v1, v3}, Landroid/content/ComponentName;-><init>(Landroid/content/Context;Ljava/lang/Class;)V

    invoke-direct {v0, v1, v2}, Landroidx/media3/session/SessionToken;-><init>(Landroid/content/Context;Landroid/content/ComponentName;)V

    .line 29
    new-instance v2, Landroidx/media3/session/MediaController$Builder;

    invoke-direct {v2, v1, v0}, Landroidx/media3/session/MediaController$Builder;-><init>(Landroid/content/Context;Landroidx/media3/session/SessionToken;)V

    invoke-virtual {v2}, Landroidx/media3/session/MediaController$Builder;->buildAsync()Lcom/google/common/util/concurrent/ListenableFuture;

    move-result-object v0

    iput-object v0, p0, Lcom/example/musicplayer/WidgetMediaService;->controllerFuture:Lcom/google/common/util/concurrent/ListenableFuture;

    if-eqz v0, :cond_2e

    .line 30
    new-instance v1, Lcom/example/musicplayer/WidgetMediaService$$ExternalSyntheticLambda0;

    invoke-direct {v1, p0}, Lcom/example/musicplayer/WidgetMediaService$$ExternalSyntheticLambda0;-><init>(Lcom/example/musicplayer/WidgetMediaService;)V

    .line 33
    invoke-static {}, Lcom/google/common/util/concurrent/MoreExecutors;->directExecutor()Ljava/util/concurrent/Executor;

    move-result-object v2

    .line 30
    invoke-interface {v0, v1, v2}, Lcom/google/common/util/concurrent/ListenableFuture;->addListener(Ljava/lang/Runnable;Ljava/util/concurrent/Executor;)V

    :cond_2e
    return-void
.end method

.method public onDestroy()V
    .registers 2

    .line 76
    iget-object v0, p0, Lcom/example/musicplayer/WidgetMediaService;->controllerFuture:Lcom/google/common/util/concurrent/ListenableFuture;

    if-eqz v0, :cond_9

    check-cast v0, Ljava/util/concurrent/Future;

    invoke-static {v0}, Landroidx/media3/session/MediaController;->releaseFuture(Ljava/util/concurrent/Future;)V

    .line 77
    :cond_9
    invoke-super {p0}, Landroid/app/Service;->onDestroy()V

    return-void
.end method

.method public onStartCommand(Landroid/content/Intent;II)I
    .registers 4

    const/16 p2, 0x3e9

    .line 37
    invoke-direct {p0}, Lcom/example/musicplayer/WidgetMediaService;->buildNotification()Landroid/app/Notification;

    move-result-object p3

    invoke-virtual {p0, p2, p3}, Lcom/example/musicplayer/WidgetMediaService;->startForeground(ILandroid/app/Notification;)V

    if-eqz p1, :cond_16

    .line 38
    invoke-virtual {p1}, Landroid/content/Intent;->getAction()Ljava/lang/String;

    move-result-object p1

    if-eqz p1, :cond_16

    .line 39
    iput-object p1, p0, Lcom/example/musicplayer/WidgetMediaService;->pendingCommand:Ljava/lang/String;

    .line 40
    invoke-direct {p0}, Lcom/example/musicplayer/WidgetMediaService;->executePendingCommand()V

    :cond_16
    const/4 p1, 0x2

    return p1
.end method
