.class public final synthetic Lcom/example/musicplayer/MainActivityKt$$ExternalSyntheticLambda161;
.super Ljava/lang/Object;
.source "D8$$SyntheticClass"

# interfaces
.implements Lkotlin/jvm/functions/Function0;


# instance fields
.field public final synthetic f$0:Lkotlin/jvm/functions/Function1;

.field public final synthetic f$1:Lcom/example/musicplayer/ReverbPreset;


# direct methods
.method public synthetic constructor <init>(Lkotlin/jvm/functions/Function1;Lcom/example/musicplayer/ReverbPreset;)V
    .registers 3

    .line 0
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-object p1, p0, Lcom/example/musicplayer/MainActivityKt$$ExternalSyntheticLambda161;->f$0:Lkotlin/jvm/functions/Function1;

    iput-object p2, p0, Lcom/example/musicplayer/MainActivityKt$$ExternalSyntheticLambda161;->f$1:Lcom/example/musicplayer/ReverbPreset;

    return-void
.end method


# virtual methods
.method public final invoke()Ljava/lang/Object;
    .registers 3

    .line 0
    iget-object v0, p0, Lcom/example/musicplayer/MainActivityKt$$ExternalSyntheticLambda161;->f$0:Lkotlin/jvm/functions/Function1;

    iget-object v1, p0, Lcom/example/musicplayer/MainActivityKt$$ExternalSyntheticLambda161;->f$1:Lcom/example/musicplayer/ReverbPreset;

    invoke-static {v0, v1}, Lcom/example/musicplayer/MainActivityKt;->SettingsScreen$lambda$662$lambda$661$lambda$660$lambda$645$lambda$644$lambda$642$lambda$641(Lkotlin/jvm/functions/Function1;Lcom/example/musicplayer/ReverbPreset;)Lkotlin/Unit;

    move-result-object v0

    return-object v0
.end method
