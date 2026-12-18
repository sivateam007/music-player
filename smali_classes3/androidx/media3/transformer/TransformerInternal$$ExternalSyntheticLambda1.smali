.class public final synthetic Landroidx/media3/transformer/TransformerInternal$$ExternalSyntheticLambda1;
.super Ljava/lang/Object;
.source "D8$$SyntheticClass"

# interfaces
.implements Ljava/lang/Runnable;


# instance fields
.field public final synthetic f$0:Landroid/os/HandlerThread;


# direct methods
.method public synthetic constructor <init>(Landroid/os/HandlerThread;)V
    .registers 2

    .line 0
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-object p1, p0, Landroidx/media3/transformer/TransformerInternal$$ExternalSyntheticLambda1;->f$0:Landroid/os/HandlerThread;

    return-void
.end method


# virtual methods
.method public final run()V
    .registers 2

    .line 0
    iget-object v0, p0, Landroidx/media3/transformer/TransformerInternal$$ExternalSyntheticLambda1;->f$0:Landroid/os/HandlerThread;

    invoke-static {v0}, Landroidx/media3/transformer/TransformerInternal;->$r8$lambda$zXm_U_Ws2Z9OFGF_sNmhMbMffiQ(Landroid/os/HandlerThread;)Z

    return-void
.end method
