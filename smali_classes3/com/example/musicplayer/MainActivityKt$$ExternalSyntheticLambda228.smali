.class public final synthetic Lcom/example/musicplayer/MainActivityKt$$ExternalSyntheticLambda228;
.super Ljava/lang/Object;
.source "D8$$SyntheticClass"

# interfaces
.implements Lkotlin/jvm/functions/Function1;


# instance fields
.field public final synthetic f$0:Lcom/example/musicplayer/MusicViewModel;


# direct methods
.method public synthetic constructor <init>(Lcom/example/musicplayer/MusicViewModel;)V
    .registers 2

    .line 0
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-object p1, p0, Lcom/example/musicplayer/MainActivityKt$$ExternalSyntheticLambda228;->f$0:Lcom/example/musicplayer/MusicViewModel;

    return-void
.end method


# virtual methods
.method public final invoke(Ljava/lang/Object;)Ljava/lang/Object;
    .registers 3

    .line 0
    iget-object v0, p0, Lcom/example/musicplayer/MainActivityKt$$ExternalSyntheticLambda228;->f$0:Lcom/example/musicplayer/MusicViewModel;

    check-cast p1, Ljava/lang/Boolean;

    invoke-virtual {p1}, Ljava/lang/Boolean;->booleanValue()Z

    move-result p1

    invoke-static {v0, p1}, Lcom/example/musicplayer/MainActivityKt;->MusicApp$lambda$519$lambda$518$lambda$400$lambda$399(Lcom/example/musicplayer/MusicViewModel;Z)Lkotlin/Unit;

    move-result-object p1

    return-object p1
.end method
