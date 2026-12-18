.class public final synthetic Lcom/example/musicplayer/MainActivityKt$$ExternalSyntheticLambda171;
.super Ljava/lang/Object;
.source "D8$$SyntheticClass"

# interfaces
.implements Lkotlin/jvm/functions/Function1;


# instance fields
.field public final synthetic f$0:Lkotlin/jvm/functions/Function2;

.field public final synthetic f$1:I


# direct methods
.method public synthetic constructor <init>(Lkotlin/jvm/functions/Function2;I)V
    .registers 3

    .line 0
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-object p1, p0, Lcom/example/musicplayer/MainActivityKt$$ExternalSyntheticLambda171;->f$0:Lkotlin/jvm/functions/Function2;

    iput p2, p0, Lcom/example/musicplayer/MainActivityKt$$ExternalSyntheticLambda171;->f$1:I

    return-void
.end method


# virtual methods
.method public final invoke(Ljava/lang/Object;)Ljava/lang/Object;
    .registers 4

    .line 0
    iget-object v0, p0, Lcom/example/musicplayer/MainActivityKt$$ExternalSyntheticLambda171;->f$0:Lkotlin/jvm/functions/Function2;

    iget v1, p0, Lcom/example/musicplayer/MainActivityKt$$ExternalSyntheticLambda171;->f$1:I

    check-cast p1, Ljava/lang/Float;

    invoke-virtual {p1}, Ljava/lang/Float;->floatValue()F

    move-result p1

    invoke-static {v0, v1, p1}, Lcom/example/musicplayer/MainActivityKt;->SettingsEqualizer$lambda$676$lambda$675$lambda$674(Lkotlin/jvm/functions/Function2;IF)Lkotlin/Unit;

    move-result-object p1

    return-object p1
.end method
