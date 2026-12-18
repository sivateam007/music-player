.class public final synthetic Landroidx/media3/transformer/MuxerWrapper$$ExternalSyntheticLambda0;
.super Ljava/lang/Object;
.source "D8$$SyntheticClass"

# interfaces
.implements Ljava/lang/Runnable;


# instance fields
.field public final synthetic f$0:Landroidx/media3/transformer/MuxerWrapper;


# direct methods
.method public synthetic constructor <init>(Landroidx/media3/transformer/MuxerWrapper;)V
    .registers 2

    .line 0
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-object p1, p0, Landroidx/media3/transformer/MuxerWrapper$$ExternalSyntheticLambda0;->f$0:Landroidx/media3/transformer/MuxerWrapper;

    return-void
.end method


# virtual methods
.method public final run()V
    .registers 2

    .line 0
    iget-object v0, p0, Landroidx/media3/transformer/MuxerWrapper$$ExternalSyntheticLambda0;->f$0:Landroidx/media3/transformer/MuxerWrapper;

    invoke-virtual {v0}, Landroidx/media3/transformer/MuxerWrapper;->lambda$resetAbortTimer$0$androidx-media3-transformer-MuxerWrapper()V

    return-void
.end method
