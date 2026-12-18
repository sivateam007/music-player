.class final Landroidx/media3/exoplayer/util/SntpClient$NtpTimeLoadable;
.super Ljava/lang/Object;
.source "SntpClient.java"

# interfaces
.implements Landroidx/media3/exoplayer/upstream/Loader$Loadable;


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Landroidx/media3/exoplayer/util/SntpClient;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x1a
    name = "NtpTimeLoadable"
.end annotation


# direct methods
.method private constructor <init>()V
    .registers 1

    .line 369
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method

.method synthetic constructor <init>(Landroidx/media3/exoplayer/util/SntpClient$1;)V
    .registers 2

    .line 369
    invoke-direct {p0}, Landroidx/media3/exoplayer/util/SntpClient$NtpTimeLoadable;-><init>()V

    return-void
.end method


# virtual methods
.method public cancelLoad()V
    .registers 1

    return-void
.end method

.method public load()V
    .registers 7
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    .line 377
    # getter for: Landroidx/media3/exoplayer/util/SntpClient;->loaderLock:Ljava/lang/Object;
    invoke-static {}, Landroidx/media3/exoplayer/util/SntpClient;->access$100()Ljava/lang/Object;

    move-result-object v0

    monitor-enter v0

    .line 378
    :try_start_5
    # getter for: Landroidx/media3/exoplayer/util/SntpClient;->valueLock:Ljava/lang/Object;
    invoke-static {}, Landroidx/media3/exoplayer/util/SntpClient;->access$200()Ljava/lang/Object;

    move-result-object v1

    monitor-enter v1
    :try_end_a
    .catchall {:try_start_5 .. :try_end_a} :catchall_34

    .line 379
    :try_start_a
    # getter for: Landroidx/media3/exoplayer/util/SntpClient;->isInitialized:Z
    invoke-static {}, Landroidx/media3/exoplayer/util/SntpClient;->access$300()Z

    move-result v2

    if-eqz v2, :cond_13

    .line 380
    monitor-exit v1
    :try_end_11
    .catchall {:try_start_a .. :try_end_11} :catchall_31

    :try_start_11
    monitor-exit v0
    :try_end_12
    .catchall {:try_start_11 .. :try_end_12} :catchall_34

    return-void

    .line 382
    :cond_13
    :try_start_13
    monitor-exit v1
    :try_end_14
    .catchall {:try_start_13 .. :try_end_14} :catchall_31

    .line 383
    :try_start_14
    # invokes: Landroidx/media3/exoplayer/util/SntpClient;->loadNtpTimeOffsetMs()J
    invoke-static {}, Landroidx/media3/exoplayer/util/SntpClient;->access$400()J

    move-result-wide v1

    .line 384
    # getter for: Landroidx/media3/exoplayer/util/SntpClient;->valueLock:Ljava/lang/Object;
    invoke-static {}, Landroidx/media3/exoplayer/util/SntpClient;->access$200()Ljava/lang/Object;

    move-result-object v3

    monitor-enter v3
    :try_end_1d
    .catchall {:try_start_14 .. :try_end_1d} :catchall_34

    .line 385
    :try_start_1d
    invoke-static {}, Landroid/os/SystemClock;->elapsedRealtime()J

    move-result-wide v4

    # setter for: Landroidx/media3/exoplayer/util/SntpClient;->lastUpdateElapsedRealtime:J
    invoke-static {v4, v5}, Landroidx/media3/exoplayer/util/SntpClient;->access$502(J)J

    .line 386
    # setter for: Landroidx/media3/exoplayer/util/SntpClient;->elapsedRealtimeOffsetMs:J
    invoke-static {v1, v2}, Landroidx/media3/exoplayer/util/SntpClient;->access$602(J)J

    const/4 v1, 0x1

    .line 387
    # setter for: Landroidx/media3/exoplayer/util/SntpClient;->isInitialized:Z
    invoke-static {v1}, Landroidx/media3/exoplayer/util/SntpClient;->access$302(Z)Z

    .line 388
    monitor-exit v3
    :try_end_2c
    .catchall {:try_start_1d .. :try_end_2c} :catchall_2e

    .line 389
    :try_start_2c
    monitor-exit v0
    :try_end_2d
    .catchall {:try_start_2c .. :try_end_2d} :catchall_34

    return-void

    :catchall_2e
    move-exception v1

    .line 388
    :try_start_2f
    monitor-exit v3
    :try_end_30
    .catchall {:try_start_2f .. :try_end_30} :catchall_2e

    :try_start_30
    throw v1
    :try_end_31
    .catchall {:try_start_30 .. :try_end_31} :catchall_34

    :catchall_31
    move-exception v2

    .line 382
    :try_start_32
    monitor-exit v1
    :try_end_33
    .catchall {:try_start_32 .. :try_end_33} :catchall_31

    :try_start_33
    throw v2

    :catchall_34
    move-exception v1

    .line 389
    monitor-exit v0
    :try_end_36
    .catchall {:try_start_33 .. :try_end_36} :catchall_34

    throw v1
.end method
