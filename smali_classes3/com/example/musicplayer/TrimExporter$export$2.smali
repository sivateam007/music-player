.class final Lcom/example/musicplayer/TrimExporter$export$2;
.super Lkotlin/coroutines/jvm/internal/SuspendLambda;
.source "TrimExporter.kt"

# interfaces
.implements Lkotlin/jvm/functions/Function2;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/example/musicplayer/TrimExporter;->export(Landroid/content/Context;Lcom/example/musicplayer/Song;JJLkotlin/jvm/functions/Function1;Lkotlin/coroutines/Continuation;)Ljava/lang/Object;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x18
    name = null
.end annotation

.annotation system Ldalvik/annotation/Signature;
    value = {
        "Lkotlin/coroutines/jvm/internal/SuspendLambda;",
        "Lkotlin/jvm/functions/Function2<",
        "Lkotlinx/coroutines/CoroutineScope;",
        "Lkotlin/coroutines/Continuation<",
        "-",
        "Ljava/io/File;",
        ">;",
        "Ljava/lang/Object;",
        ">;"
    }
.end annotation

.annotation runtime Lkotlin/Metadata;
    d1 = {
        "\u0000\n\n\u0000\n\u0002\u0018\u0002\n\u0002\u0018\u0002\u0010\u0000\u001a\u00020\u0001*\u00020\u0002H\n"
    }
    d2 = {
        "<anonymous>",
        "Ljava/io/File;",
        "Lkotlinx/coroutines/CoroutineScope;"
    }
    k = 0x3
    mv = {
        0x2,
        0x2,
        0x0
    }
    xi = 0x30
.end annotation

.annotation runtime Lkotlin/coroutines/jvm/internal/DebugMetadata;
    c = "com.example.musicplayer.TrimExporter$export$2"
    f = "TrimExporter.kt"
    i = {
        0x0,
        0x0,
        0x0,
        0x0,
        0x0,
        0x0,
        0x0,
        0x1,
        0x1,
        0x1,
        0x1,
        0x1,
        0x1,
        0x1
    }
    l = {
        0x49,
        0x4d
    }
    m = "invokeSuspend"
    n = {
        "tempFile",
        "done",
        "transformer",
        "encoderFactory",
        "sourceItem",
        "edited",
        "holder",
        "tempFile",
        "done",
        "transformer",
        "encoderFactory",
        "sourceItem",
        "edited",
        "holder"
    }
    s = {
        "L$0",
        "L$1",
        "L$2",
        "L$3",
        "L$4",
        "L$5",
        "L$6",
        "L$0",
        "L$1",
        "L$2",
        "L$3",
        "L$4",
        "L$5",
        "L$6"
    }
.end annotation


# instance fields
.field final synthetic $context:Landroid/content/Context;

.field final synthetic $endMs:J

.field final synthetic $onProgress:Lkotlin/jvm/functions/Function1;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Lkotlin/jvm/functions/Function1<",
            "Ljava/lang/Float;",
            "Lkotlin/Unit;",
            ">;"
        }
    .end annotation
.end field

.field final synthetic $song:Lcom/example/musicplayer/Song;

.field final synthetic $startMs:J

.field L$0:Ljava/lang/Object;

.field L$1:Ljava/lang/Object;

.field L$2:Ljava/lang/Object;

.field L$3:Ljava/lang/Object;

.field L$4:Ljava/lang/Object;

.field L$5:Ljava/lang/Object;

.field L$6:Ljava/lang/Object;

.field label:I


# direct methods
.method constructor <init>(Landroid/content/Context;Lcom/example/musicplayer/Song;JJLkotlin/jvm/functions/Function1;Lkotlin/coroutines/Continuation;)V
    .registers 9
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Landroid/content/Context;",
            "Lcom/example/musicplayer/Song;",
            "JJ",
            "Lkotlin/jvm/functions/Function1<",
            "-",
            "Ljava/lang/Float;",
            "Lkotlin/Unit;",
            ">;",
            "Lkotlin/coroutines/Continuation<",
            "-",
            "Lcom/example/musicplayer/TrimExporter$export$2;",
            ">;)V"
        }
    .end annotation

    iput-object p1, p0, Lcom/example/musicplayer/TrimExporter$export$2;->$context:Landroid/content/Context;

    iput-object p2, p0, Lcom/example/musicplayer/TrimExporter$export$2;->$song:Lcom/example/musicplayer/Song;

    iput-wide p3, p0, Lcom/example/musicplayer/TrimExporter$export$2;->$startMs:J

    iput-wide p5, p0, Lcom/example/musicplayer/TrimExporter$export$2;->$endMs:J

    iput-object p7, p0, Lcom/example/musicplayer/TrimExporter$export$2;->$onProgress:Lkotlin/jvm/functions/Function1;

    const/4 p1, 0x2

    invoke-direct {p0, p1, p8}, Lkotlin/coroutines/jvm/internal/SuspendLambda;-><init>(ILkotlin/coroutines/Continuation;)V

    return-void
.end method


# virtual methods
.method public final create(Ljava/lang/Object;Lkotlin/coroutines/Continuation;)Lkotlin/coroutines/Continuation;
    .registers 12
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/lang/Object;",
            "Lkotlin/coroutines/Continuation<",
            "*>;)",
            "Lkotlin/coroutines/Continuation<",
            "Lkotlin/Unit;",
            ">;"
        }
    .end annotation

    new-instance v0, Lcom/example/musicplayer/TrimExporter$export$2;

    iget-object v1, p0, Lcom/example/musicplayer/TrimExporter$export$2;->$context:Landroid/content/Context;

    iget-object v2, p0, Lcom/example/musicplayer/TrimExporter$export$2;->$song:Lcom/example/musicplayer/Song;

    iget-wide v3, p0, Lcom/example/musicplayer/TrimExporter$export$2;->$startMs:J

    iget-wide v5, p0, Lcom/example/musicplayer/TrimExporter$export$2;->$endMs:J

    iget-object v7, p0, Lcom/example/musicplayer/TrimExporter$export$2;->$onProgress:Lkotlin/jvm/functions/Function1;

    move-object v8, p2

    invoke-direct/range {v0 .. v8}, Lcom/example/musicplayer/TrimExporter$export$2;-><init>(Landroid/content/Context;Lcom/example/musicplayer/Song;JJLkotlin/jvm/functions/Function1;Lkotlin/coroutines/Continuation;)V

    check-cast v0, Lkotlin/coroutines/Continuation;

    return-object v0
.end method

.method public bridge synthetic invoke(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;
    .registers 3

    check-cast p1, Lkotlinx/coroutines/CoroutineScope;

    check-cast p2, Lkotlin/coroutines/Continuation;

    invoke-virtual {p0, p1, p2}, Lcom/example/musicplayer/TrimExporter$export$2;->invoke(Lkotlinx/coroutines/CoroutineScope;Lkotlin/coroutines/Continuation;)Ljava/lang/Object;

    move-result-object p1

    return-object p1
.end method

.method public final invoke(Lkotlinx/coroutines/CoroutineScope;Lkotlin/coroutines/Continuation;)Ljava/lang/Object;
    .registers 3
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Lkotlinx/coroutines/CoroutineScope;",
            "Lkotlin/coroutines/Continuation<",
            "-",
            "Ljava/io/File;",
            ">;)",
            "Ljava/lang/Object;"
        }
    .end annotation

    invoke-virtual {p0, p1, p2}, Lcom/example/musicplayer/TrimExporter$export$2;->create(Ljava/lang/Object;Lkotlin/coroutines/Continuation;)Lkotlin/coroutines/Continuation;

    move-result-object p1

    check-cast p1, Lcom/example/musicplayer/TrimExporter$export$2;

    sget-object p2, Lkotlin/Unit;->INSTANCE:Lkotlin/Unit;

    invoke-virtual {p1, p2}, Lcom/example/musicplayer/TrimExporter$export$2;->invokeSuspend(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object p1

    return-object p1
.end method

.method public final invokeSuspend(Ljava/lang/Object;)Ljava/lang/Object;
    .registers 15

    const-string v0, "build(...)"

    invoke-static {}, Lkotlin/coroutines/intrinsics/IntrinsicsKt;->getCOROUTINE_SUSPENDED()Ljava/lang/Object;

    move-result-object v1

    .line 40
    iget v2, p0, Lcom/example/musicplayer/TrimExporter$export$2;->label:I

    const/4 v3, 0x2

    const/4 v4, 0x1

    if-eqz v2, :cond_74

    if-eq v2, v4, :cond_42

    if-ne v2, v3, :cond_3a

    iget-object v0, p0, Lcom/example/musicplayer/TrimExporter$export$2;->L$6:Ljava/lang/Object;

    check-cast v0, Landroidx/media3/transformer/ProgressHolder;

    iget-object v0, p0, Lcom/example/musicplayer/TrimExporter$export$2;->L$5:Ljava/lang/Object;

    check-cast v0, Landroidx/media3/transformer/EditedMediaItem;

    iget-object v0, p0, Lcom/example/musicplayer/TrimExporter$export$2;->L$4:Ljava/lang/Object;

    check-cast v0, Landroidx/media3/common/MediaItem;

    iget-object v0, p0, Lcom/example/musicplayer/TrimExporter$export$2;->L$3:Ljava/lang/Object;

    check-cast v0, Landroidx/media3/transformer/DefaultEncoderFactory;

    iget-object v0, p0, Lcom/example/musicplayer/TrimExporter$export$2;->L$2:Ljava/lang/Object;

    check-cast v0, Landroidx/media3/transformer/Transformer;

    iget-object v1, p0, Lcom/example/musicplayer/TrimExporter$export$2;->L$1:Ljava/lang/Object;

    check-cast v1, Lkotlinx/coroutines/CompletableDeferred;

    iget-object v1, p0, Lcom/example/musicplayer/TrimExporter$export$2;->L$0:Ljava/lang/Object;

    check-cast v1, Ljava/io/File;

    :try_start_2c
    invoke-static {p1}, Lkotlin/ResultKt;->throwOnFailure(Ljava/lang/Object;)V
    :try_end_2f
    .catch Lcom/example/musicplayer/TrimExporter$TrimException; {:try_start_2c .. :try_end_2f} :catch_37
    .catch Ljava/lang/Exception; {:try_start_2c .. :try_end_2f} :catch_34
    .catchall {:try_start_2c .. :try_end_2f} :catchall_31

    goto/16 :goto_1a0

    :catchall_31
    move-exception p1

    goto/16 :goto_1ea

    :catch_34
    move-exception p1

    goto/16 :goto_1c6

    :catch_37
    move-exception p1

    goto/16 :goto_1e9

    :cond_3a
    new-instance p1, Ljava/lang/IllegalStateException;

    const-string v0, "call to \'resume\' before \'invoke\' with coroutine"

    invoke-direct {p1, v0}, Ljava/lang/IllegalStateException;-><init>(Ljava/lang/String;)V

    throw p1

    :cond_42
    iget-object v0, p0, Lcom/example/musicplayer/TrimExporter$export$2;->L$6:Ljava/lang/Object;

    check-cast v0, Landroidx/media3/transformer/ProgressHolder;

    iget-object v2, p0, Lcom/example/musicplayer/TrimExporter$export$2;->L$5:Ljava/lang/Object;

    check-cast v2, Landroidx/media3/transformer/EditedMediaItem;

    iget-object v5, p0, Lcom/example/musicplayer/TrimExporter$export$2;->L$4:Ljava/lang/Object;

    check-cast v5, Landroidx/media3/common/MediaItem;

    iget-object v6, p0, Lcom/example/musicplayer/TrimExporter$export$2;->L$3:Ljava/lang/Object;

    check-cast v6, Landroidx/media3/transformer/DefaultEncoderFactory;

    iget-object v7, p0, Lcom/example/musicplayer/TrimExporter$export$2;->L$2:Ljava/lang/Object;

    check-cast v7, Landroidx/media3/transformer/Transformer;

    iget-object v8, p0, Lcom/example/musicplayer/TrimExporter$export$2;->L$1:Ljava/lang/Object;

    check-cast v8, Lkotlinx/coroutines/CompletableDeferred;

    iget-object v9, p0, Lcom/example/musicplayer/TrimExporter$export$2;->L$0:Ljava/lang/Object;

    check-cast v9, Ljava/io/File;

    :try_start_5e
    invoke-static {p1}, Lkotlin/ResultKt;->throwOnFailure(Ljava/lang/Object;)V
    :try_end_61
    .catch Lcom/example/musicplayer/TrimExporter$TrimException; {:try_start_5e .. :try_end_61} :catch_70
    .catch Ljava/lang/Exception; {:try_start_5e .. :try_end_61} :catch_6c
    .catchall {:try_start_5e .. :try_end_61} :catchall_68

    move-object p1, v0

    move-object v0, v7

    move-object v7, v8

    move-object v8, v2

    move-object v2, v9

    goto/16 :goto_15c

    :catchall_68
    move-exception p1

    move-object v0, v7

    goto/16 :goto_1ea

    :catch_6c
    move-exception p1

    move-object v0, v7

    goto/16 :goto_1c6

    :catch_70
    move-exception p1

    move-object v0, v7

    goto/16 :goto_1e9

    :cond_74
    invoke-static {p1}, Lkotlin/ResultKt;->throwOnFailure(Ljava/lang/Object;)V

    .line 41
    new-instance p1, Ljava/io/File;

    iget-object v2, p0, Lcom/example/musicplayer/TrimExporter$export$2;->$context:Landroid/content/Context;

    invoke-virtual {v2}, Landroid/content/Context;->getCacheDir()Ljava/io/File;

    move-result-object v2

    iget-object v5, p0, Lcom/example/musicplayer/TrimExporter$export$2;->$song:Lcom/example/musicplayer/Song;

    invoke-virtual {v5}, Lcom/example/musicplayer/Song;->getId()J

    move-result-wide v5

    new-instance v7, Ljava/lang/StringBuilder;

    const-string v8, "trim_preview_"

    invoke-direct {v7, v8}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v7, v5, v6}, Ljava/lang/StringBuilder;->append(J)Ljava/lang/StringBuilder;

    move-result-object v5

    const-string v6, ".m4a"

    invoke-virtual {v5, v6}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v5

    invoke-virtual {v5}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v5

    invoke-direct {p1, v2, v5}, Ljava/io/File;-><init>(Ljava/io/File;Ljava/lang/String;)V

    const/4 v2, 0x0

    .line 42
    invoke-static {v2, v4, v2}, Lkotlinx/coroutines/CompletableDeferredKt;->CompletableDeferred$default(Lkotlinx/coroutines/Job;ILjava/lang/Object;)Lkotlinx/coroutines/CompletableDeferred;

    move-result-object v5

    .line 45
    :try_start_a2
    new-instance v6, Landroidx/media3/transformer/DefaultEncoderFactory$Builder;

    iget-object v7, p0, Lcom/example/musicplayer/TrimExporter$export$2;->$context:Landroid/content/Context;

    invoke-direct {v6, v7}, Landroidx/media3/transformer/DefaultEncoderFactory$Builder;-><init>(Landroid/content/Context;)V

    .line 47
    new-instance v7, Landroidx/media3/transformer/AudioEncoderSettings$Builder;

    invoke-direct {v7}, Landroidx/media3/transformer/AudioEncoderSettings$Builder;-><init>()V

    const v8, 0x3e800

    invoke-virtual {v7, v8}, Landroidx/media3/transformer/AudioEncoderSettings$Builder;->setBitrate(I)Landroidx/media3/transformer/AudioEncoderSettings$Builder;

    move-result-object v7

    invoke-virtual {v7}, Landroidx/media3/transformer/AudioEncoderSettings$Builder;->build()Landroidx/media3/transformer/AudioEncoderSettings;

    move-result-object v7

    .line 46
    invoke-virtual {v6, v7}, Landroidx/media3/transformer/DefaultEncoderFactory$Builder;->setRequestedAudioEncoderSettings(Landroidx/media3/transformer/AudioEncoderSettings;)Landroidx/media3/transformer/DefaultEncoderFactory$Builder;

    move-result-object v6

    .line 49
    invoke-virtual {v6}, Landroidx/media3/transformer/DefaultEncoderFactory$Builder;->build()Landroidx/media3/transformer/DefaultEncoderFactory;

    move-result-object v6

    invoke-static {v6, v0}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullExpressionValue(Ljava/lang/Object;Ljava/lang/String;)V

    .line 50
    new-instance v7, Landroidx/media3/transformer/Transformer$Builder;

    iget-object v8, p0, Lcom/example/musicplayer/TrimExporter$export$2;->$context:Landroid/content/Context;

    invoke-direct {v7, v8}, Landroidx/media3/transformer/Transformer$Builder;-><init>(Landroid/content/Context;)V

    move-object v8, v6

    check-cast v8, Landroidx/media3/transformer/Codec$EncoderFactory;

    invoke-virtual {v7, v8}, Landroidx/media3/transformer/Transformer$Builder;->setEncoderFactory(Landroidx/media3/transformer/Codec$EncoderFactory;)Landroidx/media3/transformer/Transformer$Builder;

    move-result-object v7

    invoke-virtual {v7}, Landroidx/media3/transformer/Transformer$Builder;->build()Landroidx/media3/transformer/Transformer;

    move-result-object v2

    .line 51
    new-instance v7, Landroidx/media3/common/MediaItem$Builder;

    invoke-direct {v7}, Landroidx/media3/common/MediaItem$Builder;-><init>()V

    .line 52
    iget-object v8, p0, Lcom/example/musicplayer/TrimExporter$export$2;->$song:Lcom/example/musicplayer/Song;

    invoke-virtual {v8}, Lcom/example/musicplayer/Song;->getContentUri()Landroid/net/Uri;

    move-result-object v8

    invoke-virtual {v7, v8}, Landroidx/media3/common/MediaItem$Builder;->setUri(Landroid/net/Uri;)Landroidx/media3/common/MediaItem$Builder;

    move-result-object v7

    .line 54
    new-instance v8, Landroidx/media3/common/MediaItem$ClippingConfiguration$Builder;

    invoke-direct {v8}, Landroidx/media3/common/MediaItem$ClippingConfiguration$Builder;-><init>()V

    .line 55
    iget-wide v9, p0, Lcom/example/musicplayer/TrimExporter$export$2;->$startMs:J

    invoke-virtual {v8, v9, v10}, Landroidx/media3/common/MediaItem$ClippingConfiguration$Builder;->setStartPositionMs(J)Landroidx/media3/common/MediaItem$ClippingConfiguration$Builder;

    move-result-object v8

    .line 56
    iget-wide v9, p0, Lcom/example/musicplayer/TrimExporter$export$2;->$endMs:J

    invoke-virtual {v8, v9, v10}, Landroidx/media3/common/MediaItem$ClippingConfiguration$Builder;->setEndPositionMs(J)Landroidx/media3/common/MediaItem$ClippingConfiguration$Builder;

    move-result-object v8

    .line 57
    invoke-virtual {v8}, Landroidx/media3/common/MediaItem$ClippingConfiguration$Builder;->build()Landroidx/media3/common/MediaItem$ClippingConfiguration;

    move-result-object v8

    .line 53
    invoke-virtual {v7, v8}, Landroidx/media3/common/MediaItem$Builder;->setClippingConfiguration(Landroidx/media3/common/MediaItem$ClippingConfiguration;)Landroidx/media3/common/MediaItem$Builder;

    move-result-object v7

    .line 59
    invoke-virtual {v7}, Landroidx/media3/common/MediaItem$Builder;->build()Landroidx/media3/common/MediaItem;

    move-result-object v7

    invoke-static {v7, v0}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullExpressionValue(Ljava/lang/Object;Ljava/lang/String;)V

    .line 60
    new-instance v8, Landroidx/media3/transformer/EditedMediaItem$Builder;

    invoke-direct {v8, v7}, Landroidx/media3/transformer/EditedMediaItem$Builder;-><init>(Landroidx/media3/common/MediaItem;)V

    invoke-virtual {v8}, Landroidx/media3/transformer/EditedMediaItem$Builder;->build()Landroidx/media3/transformer/EditedMediaItem;

    move-result-object v8

    invoke-static {v8, v0}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullExpressionValue(Ljava/lang/Object;Ljava/lang/String;)V

    .line 61
    new-instance v0, Lcom/example/musicplayer/TrimExporter$export$2$1;

    invoke-direct {v0, v5}, Lcom/example/musicplayer/TrimExporter$export$2$1;-><init>(Lkotlinx/coroutines/CompletableDeferred;)V

    check-cast v0, Landroidx/media3/transformer/Transformer$Listener;

    invoke-virtual {v2, v0}, Landroidx/media3/transformer/Transformer;->addListener(Landroidx/media3/transformer/Transformer$Listener;)V

    .line 70
    invoke-virtual {p1}, Ljava/io/File;->getAbsolutePath()Ljava/lang/String;

    move-result-object v0

    invoke-virtual {v2, v8, v0}, Landroidx/media3/transformer/Transformer;->start(Landroidx/media3/transformer/EditedMediaItem;Ljava/lang/String;)V

    .line 71
    new-instance v0, Landroidx/media3/transformer/ProgressHolder;

    invoke-direct {v0}, Landroidx/media3/transformer/ProgressHolder;-><init>()V
    :try_end_127
    .catch Lcom/example/musicplayer/TrimExporter$TrimException; {:try_start_a2 .. :try_end_127} :catch_1e7
    .catch Ljava/lang/Exception; {:try_start_a2 .. :try_end_127} :catch_1c4
    .catchall {:try_start_a2 .. :try_end_127} :catchall_1c1

    move-object v12, v2

    move-object v2, p1

    move-object p1, v0

    move-object v0, v12

    move-object v12, v7

    move-object v7, v5

    move-object v5, v12

    .line 72
    :cond_12e
    :goto_12e
    :try_start_12e
    invoke-interface {v7}, Lkotlinx/coroutines/CompletableDeferred;->isCompleted()Z

    move-result v9

    if-nez v9, :cond_171

    .line 73
    move-object v9, p0

    check-cast v9, Lkotlin/coroutines/Continuation;

    iput-object v2, p0, Lcom/example/musicplayer/TrimExporter$export$2;->L$0:Ljava/lang/Object;

    iput-object v7, p0, Lcom/example/musicplayer/TrimExporter$export$2;->L$1:Ljava/lang/Object;

    iput-object v0, p0, Lcom/example/musicplayer/TrimExporter$export$2;->L$2:Ljava/lang/Object;

    invoke-static {v6}, Lkotlin/coroutines/jvm/internal/SpillingKt;->nullOutSpilledVariable(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v10

    iput-object v10, p0, Lcom/example/musicplayer/TrimExporter$export$2;->L$3:Ljava/lang/Object;

    invoke-static {v5}, Lkotlin/coroutines/jvm/internal/SpillingKt;->nullOutSpilledVariable(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v10

    iput-object v10, p0, Lcom/example/musicplayer/TrimExporter$export$2;->L$4:Ljava/lang/Object;

    invoke-static {v8}, Lkotlin/coroutines/jvm/internal/SpillingKt;->nullOutSpilledVariable(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v10

    iput-object v10, p0, Lcom/example/musicplayer/TrimExporter$export$2;->L$5:Ljava/lang/Object;

    iput-object p1, p0, Lcom/example/musicplayer/TrimExporter$export$2;->L$6:Ljava/lang/Object;

    iput v4, p0, Lcom/example/musicplayer/TrimExporter$export$2;->label:I

    const-wide/16 v10, 0x64

    invoke-static {v10, v11, v9}, Lkotlinx/coroutines/DelayKt;->delay(JLkotlin/coroutines/Continuation;)Ljava/lang/Object;

    move-result-object v9

    if-ne v9, v1, :cond_15c

    goto :goto_19e

    .line 74
    :cond_15c
    :goto_15c
    invoke-virtual {v0, p1}, Landroidx/media3/transformer/Transformer;->getProgress(Landroidx/media3/transformer/ProgressHolder;)I

    move-result v9

    const/4 v10, -0x1

    if-eq v9, v10, :cond_12e

    .line 75
    iget-object v10, p0, Lcom/example/musicplayer/TrimExporter$export$2;->$onProgress:Lkotlin/jvm/functions/Function1;

    int-to-float v9, v9

    const/high16 v11, 0x42c80000    # 100.0f

    div-float/2addr v9, v11

    invoke-static {v9}, Lkotlin/coroutines/jvm/internal/Boxing;->boxFloat(F)Ljava/lang/Float;

    move-result-object v9

    invoke-interface {v10, v9}, Lkotlin/jvm/functions/Function1;->invoke(Ljava/lang/Object;)Ljava/lang/Object;

    goto :goto_12e

    .line 77
    :cond_171
    move-object v4, p0

    check-cast v4, Lkotlin/coroutines/Continuation;

    iput-object v2, p0, Lcom/example/musicplayer/TrimExporter$export$2;->L$0:Ljava/lang/Object;

    invoke-static {v7}, Lkotlin/coroutines/jvm/internal/SpillingKt;->nullOutSpilledVariable(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v9

    iput-object v9, p0, Lcom/example/musicplayer/TrimExporter$export$2;->L$1:Ljava/lang/Object;

    iput-object v0, p0, Lcom/example/musicplayer/TrimExporter$export$2;->L$2:Ljava/lang/Object;

    invoke-static {v6}, Lkotlin/coroutines/jvm/internal/SpillingKt;->nullOutSpilledVariable(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v6

    iput-object v6, p0, Lcom/example/musicplayer/TrimExporter$export$2;->L$3:Ljava/lang/Object;

    invoke-static {v5}, Lkotlin/coroutines/jvm/internal/SpillingKt;->nullOutSpilledVariable(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v5

    iput-object v5, p0, Lcom/example/musicplayer/TrimExporter$export$2;->L$4:Ljava/lang/Object;

    invoke-static {v8}, Lkotlin/coroutines/jvm/internal/SpillingKt;->nullOutSpilledVariable(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v5

    iput-object v5, p0, Lcom/example/musicplayer/TrimExporter$export$2;->L$5:Ljava/lang/Object;

    invoke-static {p1}, Lkotlin/coroutines/jvm/internal/SpillingKt;->nullOutSpilledVariable(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object p1

    iput-object p1, p0, Lcom/example/musicplayer/TrimExporter$export$2;->L$6:Ljava/lang/Object;

    iput v3, p0, Lcom/example/musicplayer/TrimExporter$export$2;->label:I

    invoke-interface {v7, v4}, Lkotlinx/coroutines/CompletableDeferred;->await(Lkotlin/coroutines/Continuation;)Ljava/lang/Object;

    move-result-object p1

    if-ne p1, v1, :cond_19f

    :goto_19e
    return-object v1

    :cond_19f
    move-object v1, v2

    :goto_1a0
    check-cast p1, Ljava/lang/Boolean;

    invoke-virtual {p1}, Ljava/lang/Boolean;->booleanValue()Z

    move-result p1

    if-eqz p1, :cond_1b9

    .line 80
    iget-object p1, p0, Lcom/example/musicplayer/TrimExporter$export$2;->$onProgress:Lkotlin/jvm/functions/Function1;

    const/high16 v2, 0x3f800000    # 1.0f

    invoke-static {v2}, Lkotlin/coroutines/jvm/internal/Boxing;->boxFloat(F)Ljava/lang/Float;

    move-result-object v2

    invoke-interface {p1, v2}, Lkotlin/jvm/functions/Function1;->invoke(Ljava/lang/Object;)Ljava/lang/Object;
    :try_end_1b3
    .catch Lcom/example/musicplayer/TrimExporter$TrimException; {:try_start_12e .. :try_end_1b3} :catch_37
    .catch Ljava/lang/Exception; {:try_start_12e .. :try_end_1b3} :catch_34
    .catchall {:try_start_12e .. :try_end_1b3} :catchall_31

    if-eqz v0, :cond_1b8

    .line 87
    invoke-virtual {v0}, Landroidx/media3/transformer/Transformer;->cancel()V

    :cond_1b8
    return-object v1

    .line 78
    :cond_1b9
    :try_start_1b9
    new-instance p1, Lcom/example/musicplayer/TrimExporter$TrimException;

    const-string v1, "Trimming failed. Try a different range."

    invoke-direct {p1, v1}, Lcom/example/musicplayer/TrimExporter$TrimException;-><init>(Ljava/lang/String;)V

    throw p1
    :try_end_1c1
    .catch Lcom/example/musicplayer/TrimExporter$TrimException; {:try_start_1b9 .. :try_end_1c1} :catch_37
    .catch Ljava/lang/Exception; {:try_start_1b9 .. :try_end_1c1} :catch_34
    .catchall {:try_start_1b9 .. :try_end_1c1} :catchall_31

    :catchall_1c1
    move-exception p1

    move-object v0, v2

    goto :goto_1ea

    :catch_1c4
    move-exception p1

    move-object v0, v2

    .line 85
    :goto_1c6
    :try_start_1c6
    new-instance v1, Lcom/example/musicplayer/TrimExporter$TrimException;

    invoke-virtual {p1}, Ljava/lang/Exception;->getMessage()Ljava/lang/String;

    move-result-object p1

    if-nez p1, :cond_1d0

    const-string p1, "unknown error"

    :cond_1d0
    new-instance v2, Ljava/lang/StringBuilder;

    invoke-direct {v2}, Ljava/lang/StringBuilder;-><init>()V

    const-string v3, "Trimming failed: "

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v2

    invoke-virtual {v2, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p1

    invoke-virtual {p1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    invoke-direct {v1, p1}, Lcom/example/musicplayer/TrimExporter$TrimException;-><init>(Ljava/lang/String;)V

    throw v1

    :catch_1e7
    move-exception p1

    move-object v0, v2

    .line 83
    :goto_1e9
    throw p1
    :try_end_1ea
    .catchall {:try_start_1c6 .. :try_end_1ea} :catchall_31

    :goto_1ea
    if-eqz v0, :cond_1ef

    .line 87
    invoke-virtual {v0}, Landroidx/media3/transformer/Transformer;->cancel()V

    :cond_1ef
    throw p1
.end method
