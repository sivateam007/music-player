.class public final synthetic Lcom/example/musicplayer/MainActivityKt$$ExternalSyntheticLambda239;
.super Ljava/lang/Object;
.source "D8$$SyntheticClass"

# interfaces
.implements Lkotlin/jvm/functions/Function1;


# direct methods
.method public synthetic constructor <init>()V
    .registers 1

    .line 0
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public final invoke(Ljava/lang/Object;)Ljava/lang/Object;
    .registers 2

    .line 0
    check-cast p1, Lcom/example/musicplayer/Song;

    invoke-static {p1}, Lcom/example/musicplayer/MainActivityKt;->MusicApp$lambda$519$lambda$518$lambda$418$lambda$417(Lcom/example/musicplayer/Song;)Lkotlin/Unit;

    move-result-object p1

    return-object p1
.end method
