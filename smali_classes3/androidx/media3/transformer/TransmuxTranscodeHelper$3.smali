.class Landroidx/media3/transformer/TransmuxTranscodeHelper$3;
.super Ljava/lang/Thread;
.source "TransmuxTranscodeHelper.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Landroidx/media3/transformer/TransmuxTranscodeHelper;->copyFileAsync(Ljava/io/File;Ljava/io/File;)Lcom/google/common/util/concurrent/ListenableFuture;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic val$copyFileSettableFuture:Lcom/google/common/util/concurrent/SettableFuture;

.field final synthetic val$destination:Ljava/io/File;

.field final synthetic val$source:Ljava/io/File;


# direct methods
.method constructor <init>(Ljava/lang/String;Lcom/google/common/util/concurrent/SettableFuture;Ljava/io/File;Ljava/io/File;)V
    .registers 5

    .line 326
    iput-object p2, p0, Landroidx/media3/transformer/TransmuxTranscodeHelper$3;->val$copyFileSettableFuture:Lcom/google/common/util/concurrent/SettableFuture;

    iput-object p3, p0, Landroidx/media3/transformer/TransmuxTranscodeHelper$3;->val$source:Ljava/io/File;

    iput-object p4, p0, Landroidx/media3/transformer/TransmuxTranscodeHelper$3;->val$destination:Ljava/io/File;

    invoke-direct {p0, p1}, Ljava/lang/Thread;-><init>(Ljava/lang/String;)V

    return-void
.end method


# virtual methods
.method public run()V
    .registers 6

    .line 329
    iget-object v0, p0, Landroidx/media3/transformer/TransmuxTranscodeHelper$3;->val$copyFileSettableFuture:Lcom/google/common/util/concurrent/SettableFuture;

    invoke-virtual {v0}, Lcom/google/common/util/concurrent/SettableFuture;->isCancelled()Z

    move-result v0

    if-eqz v0, :cond_9

    goto :goto_4b

    :cond_9
    const/4 v0, 0x0

    .line 335
    :try_start_a
    new-instance v1, Ljava/io/FileInputStream;

    iget-object v2, p0, Landroidx/media3/transformer/TransmuxTranscodeHelper$3;->val$source:Ljava/io/File;

    invoke-direct {v1, v2}, Ljava/io/FileInputStream;-><init>(Ljava/io/File;)V
    :try_end_11
    .catch Ljava/lang/Exception; {:try_start_a .. :try_end_11} :catch_38
    .catchall {:try_start_a .. :try_end_11} :catchall_33

    .line 336
    :try_start_11
    new-instance v2, Ljava/io/FileOutputStream;

    iget-object v3, p0, Landroidx/media3/transformer/TransmuxTranscodeHelper$3;->val$destination:Ljava/io/File;

    invoke-direct {v2, v3}, Ljava/io/FileOutputStream;-><init>(Ljava/io/File;)V
    :try_end_18
    .catch Ljava/lang/Exception; {:try_start_11 .. :try_end_18} :catch_2e
    .catchall {:try_start_11 .. :try_end_18} :catchall_29

    .line 337
    :try_start_18
    invoke-static {v1, v2}, Lcom/google/common/io/ByteStreams;->copy(Ljava/io/InputStream;Ljava/io/OutputStream;)J

    .line 338
    iget-object v3, p0, Landroidx/media3/transformer/TransmuxTranscodeHelper$3;->val$copyFileSettableFuture:Lcom/google/common/util/concurrent/SettableFuture;

    invoke-virtual {v3, v0}, Lcom/google/common/util/concurrent/SettableFuture;->set(Ljava/lang/Object;)Z
    :try_end_20
    .catch Ljava/lang/Exception; {:try_start_18 .. :try_end_20} :catch_27
    .catchall {:try_start_18 .. :try_end_20} :catchall_4c

    .line 344
    :try_start_20
    invoke-virtual {v1}, Ljava/io/InputStream;->close()V

    .line 347
    invoke-virtual {v2}, Ljava/io/OutputStream;->close()V
    :try_end_26
    .catch Ljava/io/IOException; {:try_start_20 .. :try_end_26} :catch_4b

    return-void

    :catch_27
    move-exception v0

    goto :goto_3c

    :catchall_29
    move-exception v2

    move-object v4, v2

    move-object v2, v0

    move-object v0, v4

    goto :goto_4d

    :catch_2e
    move-exception v2

    move-object v4, v2

    move-object v2, v0

    move-object v0, v4

    goto :goto_3c

    :catchall_33
    move-exception v1

    move-object v2, v0

    move-object v0, v1

    move-object v1, v2

    goto :goto_4d

    :catch_38
    move-exception v1

    move-object v2, v0

    move-object v0, v1

    move-object v1, v2

    .line 340
    :goto_3c
    :try_start_3c
    iget-object v3, p0, Landroidx/media3/transformer/TransmuxTranscodeHelper$3;->val$copyFileSettableFuture:Lcom/google/common/util/concurrent/SettableFuture;

    invoke-virtual {v3, v0}, Lcom/google/common/util/concurrent/SettableFuture;->setException(Ljava/lang/Throwable;)Z
    :try_end_41
    .catchall {:try_start_3c .. :try_end_41} :catchall_4c

    if-eqz v1, :cond_46

    .line 344
    :try_start_43
    invoke-virtual {v1}, Ljava/io/InputStream;->close()V

    :cond_46
    if-eqz v2, :cond_4b

    .line 347
    invoke-virtual {v2}, Ljava/io/OutputStream;->close()V
    :try_end_4b
    .catch Ljava/io/IOException; {:try_start_43 .. :try_end_4b} :catch_4b

    :catch_4b
    :cond_4b
    :goto_4b
    return-void

    :catchall_4c
    move-exception v0

    :goto_4d
    if-eqz v1, :cond_52

    .line 344
    :try_start_4f
    invoke-virtual {v1}, Ljava/io/InputStream;->close()V

    :cond_52
    if-eqz v2, :cond_57

    .line 347
    invoke-virtual {v2}, Ljava/io/OutputStream;->close()V
    :try_end_57
    .catch Ljava/io/IOException; {:try_start_4f .. :try_end_57} :catch_57

    .line 354
    :catch_57
    :cond_57
    throw v0
.end method
