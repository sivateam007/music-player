.class public final synthetic Lcom/example/musicplayer/MainActivityKt$$ExternalSyntheticLambda234;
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

    iput-object p1, p0, Lcom/example/musicplayer/MainActivityKt$$ExternalSyntheticLambda234;->f$0:Lcom/example/musicplayer/MusicViewModel;

    return-void
.end method


# virtual methods
.method public final invoke(Ljava/lang/Object;)Ljava/lang/Object;
    .registers 3

    .line 0
    iget-object v0, p0, Lcom/example/musicplayer/MainActivityKt$$ExternalSyntheticLambda234;->f$0:Lcom/example/musicplayer/MusicViewModel;

    check-cast p1, Lcom/example/musicplayer/ui/theme/ThemeMode;

    invoke-static {v0, p1}, Lcom/example/musicplayer/MainActivityKt;->MusicApp$lambda$519$lambda$518$lambda$412$lambda$411(Lcom/example/musicplayer/MusicViewModel;Lcom/example/musicplayer/ui/theme/ThemeMode;)Lkotlin/Unit;

    move-result-object p1

    return-object p1
.end method
