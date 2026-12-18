.class public final synthetic Lcom/example/musicplayer/MainActivityKt$$ExternalSyntheticLambda80;
.super Ljava/lang/Object;
.source "D8$$SyntheticClass"

# interfaces
.implements Lkotlin/jvm/functions/Function2;


# instance fields
.field public final synthetic f$0:Ljava/lang/String;

.field public final synthetic f$1:Lcom/example/musicplayer/EffectLevel;

.field public final synthetic f$2:Lkotlin/jvm/functions/Function1;

.field public final synthetic f$3:Landroidx/compose/ui/graphics/vector/ImageVector;

.field public final synthetic f$4:Landroidx/compose/ui/Modifier;

.field public final synthetic f$5:I

.field public final synthetic f$6:I


# direct methods
.method public synthetic constructor <init>(Ljava/lang/String;Lcom/example/musicplayer/EffectLevel;Lkotlin/jvm/functions/Function1;Landroidx/compose/ui/graphics/vector/ImageVector;Landroidx/compose/ui/Modifier;II)V
    .registers 8

    .line 0
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-object p1, p0, Lcom/example/musicplayer/MainActivityKt$$ExternalSyntheticLambda80;->f$0:Ljava/lang/String;

    iput-object p2, p0, Lcom/example/musicplayer/MainActivityKt$$ExternalSyntheticLambda80;->f$1:Lcom/example/musicplayer/EffectLevel;

    iput-object p3, p0, Lcom/example/musicplayer/MainActivityKt$$ExternalSyntheticLambda80;->f$2:Lkotlin/jvm/functions/Function1;

    iput-object p4, p0, Lcom/example/musicplayer/MainActivityKt$$ExternalSyntheticLambda80;->f$3:Landroidx/compose/ui/graphics/vector/ImageVector;

    iput-object p5, p0, Lcom/example/musicplayer/MainActivityKt$$ExternalSyntheticLambda80;->f$4:Landroidx/compose/ui/Modifier;

    iput p6, p0, Lcom/example/musicplayer/MainActivityKt$$ExternalSyntheticLambda80;->f$5:I

    iput p7, p0, Lcom/example/musicplayer/MainActivityKt$$ExternalSyntheticLambda80;->f$6:I

    return-void
.end method


# virtual methods
.method public final invoke(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;
    .registers 12

    .line 0
    iget-object v0, p0, Lcom/example/musicplayer/MainActivityKt$$ExternalSyntheticLambda80;->f$0:Ljava/lang/String;

    iget-object v1, p0, Lcom/example/musicplayer/MainActivityKt$$ExternalSyntheticLambda80;->f$1:Lcom/example/musicplayer/EffectLevel;

    iget-object v2, p0, Lcom/example/musicplayer/MainActivityKt$$ExternalSyntheticLambda80;->f$2:Lkotlin/jvm/functions/Function1;

    iget-object v3, p0, Lcom/example/musicplayer/MainActivityKt$$ExternalSyntheticLambda80;->f$3:Landroidx/compose/ui/graphics/vector/ImageVector;

    iget-object v4, p0, Lcom/example/musicplayer/MainActivityKt$$ExternalSyntheticLambda80;->f$4:Landroidx/compose/ui/Modifier;

    iget v5, p0, Lcom/example/musicplayer/MainActivityKt$$ExternalSyntheticLambda80;->f$5:I

    iget v6, p0, Lcom/example/musicplayer/MainActivityKt$$ExternalSyntheticLambda80;->f$6:I

    move-object v7, p1

    check-cast v7, Landroidx/compose/runtime/Composer;

    check-cast p2, Ljava/lang/Integer;

    invoke-virtual {p2}, Ljava/lang/Integer;->intValue()I

    move-result v8

    invoke-static/range {v0 .. v8}, Lcom/example/musicplayer/MainActivityKt;->LevelSelector$lambda$672(Ljava/lang/String;Lcom/example/musicplayer/EffectLevel;Lkotlin/jvm/functions/Function1;Landroidx/compose/ui/graphics/vector/ImageVector;Landroidx/compose/ui/Modifier;IILandroidx/compose/runtime/Composer;I)Lkotlin/Unit;

    move-result-object p1

    return-object p1
.end method
