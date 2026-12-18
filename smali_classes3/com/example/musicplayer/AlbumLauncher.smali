.class public final Lcom/example/musicplayer/AlbumLauncher;
.super Ljava/lang/Object;
.implements Lkotlin/jvm/functions/Function0;


# direct methods
.method public constructor <init>()V
    .registers 1
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V
    return-void
.end method


# virtual methods
.method public final invoke()Ljava/lang/Object;
    .registers 1
    invoke-static {}, Lcom/example/musicplayer/AlbumOverlay;->open()V
    sget-object v0, Lkotlin/Unit;->INSTANCE:Lkotlin/Unit;
    return-object v0
.end method
