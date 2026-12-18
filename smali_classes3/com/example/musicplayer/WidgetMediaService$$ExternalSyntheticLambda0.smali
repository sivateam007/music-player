.class public final synthetic Lcom/example/musicplayer/WidgetMediaService$$ExternalSyntheticLambda0;
.super Ljava/lang/Object;
.source "D8$$SyntheticClass"

# interfaces
.implements Ljava/lang/Runnable;


# instance fields
.field public final synthetic f$0:Lcom/example/musicplayer/WidgetMediaService;


# direct methods
.method public synthetic constructor <init>(Lcom/example/musicplayer/WidgetMediaService;)V
    .registers 2

    .line 0
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-object p1, p0, Lcom/example/musicplayer/WidgetMediaService$$ExternalSyntheticLambda0;->f$0:Lcom/example/musicplayer/WidgetMediaService;

    return-void
.end method


# virtual methods
.method public final run()V
    .registers 2

    .line 0
    iget-object v0, p0, Lcom/example/musicplayer/WidgetMediaService$$ExternalSyntheticLambda0;->f$0:Lcom/example/musicplayer/WidgetMediaService;

    invoke-static {v0}, Lcom/example/musicplayer/WidgetMediaService;->onCreate$lambda$0(Lcom/example/musicplayer/WidgetMediaService;)V

    return-void
.end method
