.class public final Lcom/example/musicplayer/MusicApplication;
.super Landroid/app/Application;
.source "MusicApplication.kt"


# annotations
.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Lcom/example/musicplayer/MusicApplication$Companion;
    }
.end annotation

.annotation system Ldalvik/annotation/SourceDebugExtension;
    value = "SMAP\nMusicApplication.kt\nKotlin\n*S Kotlin\n*F\n+ 1 MusicApplication.kt\ncom/example/musicplayer/MusicApplication\n+ 2 _Arrays.kt\nkotlin/collections/ArraysKt___ArraysKt\n*L\n1#1,45:1\n12637#2,2:46\n*S KotlinDebug\n*F\n+ 1 MusicApplication.kt\ncom/example/musicplayer/MusicApplication\n*L\n34#1:46,2\n*E\n"
.end annotation

.annotation runtime Lkotlin/Metadata;
    d1 = {
        "\u0000\"\n\u0002\u0018\u0002\n\u0002\u0018\u0002\n\u0002\u0008\u0003\n\u0002\u0010\u0002\n\u0002\u0008\u0002\n\u0002\u0010\u000b\n\u0000\n\u0002\u0010\u0003\n\u0002\u0008\u0002\u0008\u0007\u0018\u0000 \u000b2\u00020\u0001:\u0001\u000bB\u0007\u00a2\u0006\u0004\u0008\u0002\u0010\u0003J\u0008\u0010\u0004\u001a\u00020\u0005H\u0016J\u0008\u0010\u0006\u001a\u00020\u0005H\u0002J\u0010\u0010\u0007\u001a\u00020\u00082\u0006\u0010\t\u001a\u00020\nH\u0002\u00a8\u0006\u000c"
    }
    d2 = {
        "Lcom/example/musicplayer/MusicApplication;",
        "Landroid/app/Application;",
        "<init>",
        "()V",
        "onCreate",
        "",
        "installMediaButtonCrashGuard",
        "isMediaButtonPackageCrash",
        "",
        "throwable",
        "",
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

.field public static final Companion:Lcom/example/musicplayer/MusicApplication$Companion;

.field private static final TAG:Ljava/lang/String; = "MusicApplication"


# direct methods
.method static constructor <clinit>()V
    .registers 2

    new-instance v0, Lcom/example/musicplayer/MusicApplication$Companion;

    const/4 v1, 0x0

    invoke-direct {v0, v1}, Lcom/example/musicplayer/MusicApplication$Companion;-><init>(Lkotlin/jvm/internal/DefaultConstructorMarker;)V

    sput-object v0, Lcom/example/musicplayer/MusicApplication;->Companion:Lcom/example/musicplayer/MusicApplication$Companion;

    const/16 v0, 0x8

    sput v0, Lcom/example/musicplayer/MusicApplication;->$stable:I

    return-void
.end method

.method public constructor <init>()V
    .registers 1

    .line 7
    invoke-direct {p0}, Landroid/app/Application;-><init>()V

    return-void
.end method

.method private final installMediaButtonCrashGuard()V
    .registers 3

    .line 15
    invoke-static {}, Ljava/lang/Thread;->getDefaultUncaughtExceptionHandler()Ljava/lang/Thread$UncaughtExceptionHandler;

    move-result-object v0

    .line 16
    new-instance v1, Lcom/example/musicplayer/MusicApplication$$ExternalSyntheticLambda0;

    invoke-direct {v1, p0, v0}, Lcom/example/musicplayer/MusicApplication$$ExternalSyntheticLambda0;-><init>(Lcom/example/musicplayer/MusicApplication;Ljava/lang/Thread$UncaughtExceptionHandler;)V

    invoke-static {v1}, Ljava/lang/Thread;->setDefaultUncaughtExceptionHandler(Ljava/lang/Thread$UncaughtExceptionHandler;)V

    return-void
.end method

.method static final installMediaButtonCrashGuard$lambda$0(Lcom/example/musicplayer/MusicApplication;Ljava/lang/Thread$UncaughtExceptionHandler;Ljava/lang/Thread;Ljava/lang/Throwable;)V
    .registers 4

    .line 17
    invoke-static {p3}, Lkotlin/jvm/internal/Intrinsics;->checkNotNull(Ljava/lang/Object;)V

    invoke-direct {p0, p3}, Lcom/example/musicplayer/MusicApplication;->isMediaButtonPackageCrash(Ljava/lang/Throwable;)Z

    move-result p0

    if-eqz p0, :cond_1e

    .line 18
    const-string p0, "MusicApplication"

    const-string p1, "Swallowing media3 media-button crash (androidx/media#3214)"

    invoke-static {p0, p1}, Landroid/util/Log;->w(Ljava/lang/String;Ljava/lang/String;)I

    .line 19
    invoke-static {}, Landroid/os/Looper;->getMainLooper()Landroid/os/Looper;

    move-result-object p0

    invoke-virtual {p0}, Landroid/os/Looper;->getThread()Ljava/lang/Thread;

    move-result-object p0

    if-ne p2, p0, :cond_23

    .line 23
    invoke-static {}, Landroid/os/Looper;->loop()V

    return-void

    :cond_1e
    if-eqz p1, :cond_23

    .line 26
    invoke-interface {p1, p2, p3}, Ljava/lang/Thread$UncaughtExceptionHandler;->uncaughtException(Ljava/lang/Thread;Ljava/lang/Throwable;)V

    :cond_23
    return-void
.end method

.method private final isMediaButtonPackageCrash(Ljava/lang/Throwable;)Z
    .registers 9

    .line 32
    instance-of v0, p1, Ljava/lang/IllegalArgumentException;

    const/4 v1, 0x0

    if-nez v0, :cond_6

    return v1

    .line 33
    :cond_6
    invoke-virtual {p1}, Ljava/lang/Throwable;->getMessage()Ljava/lang/String;

    move-result-object v0

    if-eqz v0, :cond_59

    check-cast v0, Ljava/lang/CharSequence;

    const-string v2, "packageName should be nonempty"

    check-cast v2, Ljava/lang/CharSequence;

    const/4 v3, 0x2

    const/4 v4, 0x0

    invoke-static {v0, v2, v1, v3, v4}, Lkotlin/text/StringsKt;->contains$default(Ljava/lang/CharSequence;Ljava/lang/CharSequence;ZILjava/lang/Object;)Z

    move-result v0

    const/4 v2, 0x1

    if-ne v0, v2, :cond_59

    .line 34
    check-cast p1, Ljava/lang/IllegalArgumentException;

    invoke-virtual {p1}, Ljava/lang/IllegalArgumentException;->getStackTrace()[Ljava/lang/StackTraceElement;

    move-result-object p1

    const-string v0, "getStackTrace(...)"

    invoke-static {p1, v0}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullExpressionValue(Ljava/lang/Object;Ljava/lang/String;)V

    check-cast p1, [Ljava/lang/Object;

    .line 46
    array-length v0, p1

    move v3, v1

    :goto_2a
    if-ge v3, v0, :cond_59

    aget-object v4, p1, v3

    check-cast v4, Ljava/lang/StackTraceElement;

    .line 35
    invoke-virtual {v4}, Ljava/lang/StackTraceElement;->getClassName()Ljava/lang/String;

    move-result-object v5

    const-string v6, "androidx.media3.session.MediaSessionLegacyStub"

    invoke-static {v5, v6}, Lkotlin/jvm/internal/Intrinsics;->areEqual(Ljava/lang/Object;Ljava/lang/Object;)Z

    move-result v5

    if-nez v5, :cond_58

    .line 36
    invoke-virtual {v4}, Ljava/lang/StackTraceElement;->getClassName()Ljava/lang/String;

    move-result-object v5

    const-string v6, "androidx.media3.session.legacy.MediaSessionCompat"

    invoke-static {v5, v6}, Lkotlin/jvm/internal/Intrinsics;->areEqual(Ljava/lang/Object;Ljava/lang/Object;)Z

    move-result v5

    if-eqz v5, :cond_55

    .line 37
    invoke-virtual {v4}, Ljava/lang/StackTraceElement;->getMethodName()Ljava/lang/String;

    move-result-object v4

    const-string v5, "getCurrentControllerInfo"

    invoke-static {v4, v5}, Lkotlin/jvm/internal/Intrinsics;->areEqual(Ljava/lang/Object;Ljava/lang/Object;)Z

    move-result v4

    if-eqz v4, :cond_55

    goto :goto_58

    :cond_55
    add-int/lit8 v3, v3, 0x1

    goto :goto_2a

    :cond_58
    :goto_58
    return v2

    :cond_59
    return v1
.end method


# virtual methods
.method public onCreate()V
    .registers 1

    .line 10
    invoke-super {p0}, Landroid/app/Application;->onCreate()V

    .line 11
    invoke-direct {p0}, Lcom/example/musicplayer/MusicApplication;->installMediaButtonCrashGuard()V

    invoke-static {p0}, Lcom/example/musicplayer/BookmarkStore;->init(Landroid/content/Context;)V

    invoke-static {p0}, Lcom/example/musicplayer/AlbumOverlay;->install(Landroid/app/Application;)V

    return-void
.end method
