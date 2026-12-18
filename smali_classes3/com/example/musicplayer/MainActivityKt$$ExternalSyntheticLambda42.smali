.class public final synthetic Lcom/example/musicplayer/MainActivityKt$$ExternalSyntheticLambda42;
.super Ljava/lang/Object;
.source "D8$$SyntheticClass"

# interfaces
.implements Lkotlin/jvm/functions/Function2;


# instance fields
.field public final synthetic f$0:Lkotlin/jvm/functions/Function0;

.field public final synthetic f$1:Lcom/example/musicplayer/HeadphoneType;

.field public final synthetic f$2:Ljava/lang/String;

.field public final synthetic f$3:Z

.field public final synthetic f$4:Lkotlin/jvm/functions/Function0;


# direct methods
.method public synthetic constructor <init>(Lkotlin/jvm/functions/Function0;Lcom/example/musicplayer/HeadphoneType;Ljava/lang/String;ZLkotlin/jvm/functions/Function0;)V
    .registers 6

    .line 0
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-object p1, p0, Lcom/example/musicplayer/MainActivityKt$$ExternalSyntheticLambda42;->f$0:Lkotlin/jvm/functions/Function0;

    iput-object p2, p0, Lcom/example/musicplayer/MainActivityKt$$ExternalSyntheticLambda42;->f$1:Lcom/example/musicplayer/HeadphoneType;

    iput-object p3, p0, Lcom/example/musicplayer/MainActivityKt$$ExternalSyntheticLambda42;->f$2:Ljava/lang/String;

    iput-boolean p4, p0, Lcom/example/musicplayer/MainActivityKt$$ExternalSyntheticLambda42;->f$3:Z

    iput-object p5, p0, Lcom/example/musicplayer/MainActivityKt$$ExternalSyntheticLambda42;->f$4:Lkotlin/jvm/functions/Function0;

    return-void
.end method


# virtual methods
.method public final invoke(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;
    .registers 10

    .line 0
    iget-object v0, p0, Lcom/example/musicplayer/MainActivityKt$$ExternalSyntheticLambda42;->f$0:Lkotlin/jvm/functions/Function0;

    iget-object v1, p0, Lcom/example/musicplayer/MainActivityKt$$ExternalSyntheticLambda42;->f$1:Lcom/example/musicplayer/HeadphoneType;

    iget-object v2, p0, Lcom/example/musicplayer/MainActivityKt$$ExternalSyntheticLambda42;->f$2:Ljava/lang/String;

    iget-boolean v3, p0, Lcom/example/musicplayer/MainActivityKt$$ExternalSyntheticLambda42;->f$3:Z

    iget-object v4, p0, Lcom/example/musicplayer/MainActivityKt$$ExternalSyntheticLambda42;->f$4:Lkotlin/jvm/functions/Function0;

    move-object v5, p1

    check-cast v5, Landroidx/compose/runtime/Composer;

    check-cast p2, Ljava/lang/Integer;

    invoke-virtual {p2}, Ljava/lang/Integer;->intValue()I

    move-result v6

    invoke-static/range {v0 .. v6}, Lcom/example/musicplayer/MainActivityKt;->SettingsScreen$lambda$662$lambda$661$lambda$608(Lkotlin/jvm/functions/Function0;Lcom/example/musicplayer/HeadphoneType;Ljava/lang/String;ZLkotlin/jvm/functions/Function0;Landroidx/compose/runtime/Composer;I)Lkotlin/Unit;

    move-result-object p1

    return-object p1
.end method
