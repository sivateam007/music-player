.class public final synthetic Lcom/example/musicplayer/MainActivityKt$$ExternalSyntheticLambda63;
.super Ljava/lang/Object;
.source "D8$$SyntheticClass"

# interfaces
.implements Lkotlin/jvm/functions/Function0;


# instance fields
.field public final synthetic f$0:Lkotlin/jvm/functions/Function1;

.field public final synthetic f$1:Lcom/example/musicplayer/AudioPreset;


# direct methods
.method public synthetic constructor <init>(Lkotlin/jvm/functions/Function1;Lcom/example/musicplayer/AudioPreset;)V
    .registers 3

    .line 0
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-object p1, p0, Lcom/example/musicplayer/MainActivityKt$$ExternalSyntheticLambda63;->f$0:Lkotlin/jvm/functions/Function1;

    iput-object p2, p0, Lcom/example/musicplayer/MainActivityKt$$ExternalSyntheticLambda63;->f$1:Lcom/example/musicplayer/AudioPreset;

    return-void
.end method


# virtual methods
.method public final invoke()Ljava/lang/Object;
    .registers 3

    .line 0
    iget-object v0, p0, Lcom/example/musicplayer/MainActivityKt$$ExternalSyntheticLambda63;->f$0:Lkotlin/jvm/functions/Function1;

    iget-object v1, p0, Lcom/example/musicplayer/MainActivityKt$$ExternalSyntheticLambda63;->f$1:Lcom/example/musicplayer/AudioPreset;

    invoke-static {v0, v1}, Lcom/example/musicplayer/MainActivityKt;->SettingsScreen$lambda$662$lambda$661$lambda$660$lambda$621$lambda$620$lambda$618$lambda$617(Lkotlin/jvm/functions/Function1;Lcom/example/musicplayer/AudioPreset;)Lkotlin/Unit;

    move-result-object v0

    return-object v0
.end method
