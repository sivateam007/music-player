.class public final synthetic Lcom/example/musicplayer/MainActivityKt$$ExternalSyntheticLambda184;
.super Ljava/lang/Object;
.source "D8$$SyntheticClass"

# interfaces
.implements Lkotlin/jvm/functions/Function0;


# instance fields
.field public final synthetic f$0:Lcom/example/musicplayer/MusicViewModel;

.field public final synthetic f$1:I

.field public final synthetic f$2:Landroidx/compose/runtime/MutableState;


# direct methods
.method public synthetic constructor <init>(Lcom/example/musicplayer/MusicViewModel;ILandroidx/compose/runtime/MutableState;)V
    .registers 4

    .line 0
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-object p1, p0, Lcom/example/musicplayer/MainActivityKt$$ExternalSyntheticLambda184;->f$0:Lcom/example/musicplayer/MusicViewModel;

    iput p2, p0, Lcom/example/musicplayer/MainActivityKt$$ExternalSyntheticLambda184;->f$1:I

    iput-object p3, p0, Lcom/example/musicplayer/MainActivityKt$$ExternalSyntheticLambda184;->f$2:Landroidx/compose/runtime/MutableState;

    return-void
.end method


# virtual methods
.method public final invoke()Ljava/lang/Object;
    .registers 4

    .line 0
    iget-object v0, p0, Lcom/example/musicplayer/MainActivityKt$$ExternalSyntheticLambda184;->f$0:Lcom/example/musicplayer/MusicViewModel;

    iget v1, p0, Lcom/example/musicplayer/MainActivityKt$$ExternalSyntheticLambda184;->f$1:I

    iget-object v2, p0, Lcom/example/musicplayer/MainActivityKt$$ExternalSyntheticLambda184;->f$2:Landroidx/compose/runtime/MutableState;

    invoke-static {v0, v1, v2}, Lcom/example/musicplayer/MainActivityKt;->MusicApp$lambda$519$lambda$518$lambda$506$lambda$505$lambda$502$lambda$500$lambda$499(Lcom/example/musicplayer/MusicViewModel;ILandroidx/compose/runtime/MutableState;)Lkotlin/Unit;

    move-result-object v0

    return-object v0
.end method
