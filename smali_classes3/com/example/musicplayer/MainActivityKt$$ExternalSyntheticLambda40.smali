.class public final synthetic Lcom/example/musicplayer/MainActivityKt$$ExternalSyntheticLambda40;
.super Ljava/lang/Object;
.source "D8$$SyntheticClass"

# interfaces
.implements Lkotlin/jvm/functions/Function2;


# instance fields
.field public final synthetic f$0:Lkotlin/jvm/functions/Function0;

.field public final synthetic f$1:Lkotlin/jvm/functions/Function0;

.field public final synthetic f$2:Landroidx/compose/ui/Modifier;

.field public final synthetic f$3:Z

.field public final synthetic f$4:Landroidx/compose/ui/graphics/Shape;

.field public final synthetic f$5:Landroidx/compose/material3/ButtonColors;

.field public final synthetic f$6:Lkotlin/jvm/functions/Function3;

.field public final synthetic f$7:I

.field public final synthetic f$8:I


# direct methods
.method public synthetic constructor <init>(Lkotlin/jvm/functions/Function0;Lkotlin/jvm/functions/Function0;Landroidx/compose/ui/Modifier;ZLandroidx/compose/ui/graphics/Shape;Landroidx/compose/material3/ButtonColors;Lkotlin/jvm/functions/Function3;II)V
    .registers 10

    .line 0
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-object p1, p0, Lcom/example/musicplayer/MainActivityKt$$ExternalSyntheticLambda40;->f$0:Lkotlin/jvm/functions/Function0;

    iput-object p2, p0, Lcom/example/musicplayer/MainActivityKt$$ExternalSyntheticLambda40;->f$1:Lkotlin/jvm/functions/Function0;

    iput-object p3, p0, Lcom/example/musicplayer/MainActivityKt$$ExternalSyntheticLambda40;->f$2:Landroidx/compose/ui/Modifier;

    iput-boolean p4, p0, Lcom/example/musicplayer/MainActivityKt$$ExternalSyntheticLambda40;->f$3:Z

    iput-object p5, p0, Lcom/example/musicplayer/MainActivityKt$$ExternalSyntheticLambda40;->f$4:Landroidx/compose/ui/graphics/Shape;

    iput-object p6, p0, Lcom/example/musicplayer/MainActivityKt$$ExternalSyntheticLambda40;->f$5:Landroidx/compose/material3/ButtonColors;

    iput-object p7, p0, Lcom/example/musicplayer/MainActivityKt$$ExternalSyntheticLambda40;->f$6:Lkotlin/jvm/functions/Function3;

    iput p8, p0, Lcom/example/musicplayer/MainActivityKt$$ExternalSyntheticLambda40;->f$7:I

    iput p9, p0, Lcom/example/musicplayer/MainActivityKt$$ExternalSyntheticLambda40;->f$8:I

    return-void
.end method


# virtual methods
.method public final invoke(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;
    .registers 14

    .line 0
    iget-object v0, p0, Lcom/example/musicplayer/MainActivityKt$$ExternalSyntheticLambda40;->f$0:Lkotlin/jvm/functions/Function0;

    iget-object v1, p0, Lcom/example/musicplayer/MainActivityKt$$ExternalSyntheticLambda40;->f$1:Lkotlin/jvm/functions/Function0;

    iget-object v2, p0, Lcom/example/musicplayer/MainActivityKt$$ExternalSyntheticLambda40;->f$2:Landroidx/compose/ui/Modifier;

    iget-boolean v3, p0, Lcom/example/musicplayer/MainActivityKt$$ExternalSyntheticLambda40;->f$3:Z

    iget-object v4, p0, Lcom/example/musicplayer/MainActivityKt$$ExternalSyntheticLambda40;->f$4:Landroidx/compose/ui/graphics/Shape;

    iget-object v5, p0, Lcom/example/musicplayer/MainActivityKt$$ExternalSyntheticLambda40;->f$5:Landroidx/compose/material3/ButtonColors;

    iget-object v6, p0, Lcom/example/musicplayer/MainActivityKt$$ExternalSyntheticLambda40;->f$6:Lkotlin/jvm/functions/Function3;

    iget v7, p0, Lcom/example/musicplayer/MainActivityKt$$ExternalSyntheticLambda40;->f$7:I

    iget v8, p0, Lcom/example/musicplayer/MainActivityKt$$ExternalSyntheticLambda40;->f$8:I

    move-object v9, p1

    check-cast v9, Landroidx/compose/runtime/Composer;

    check-cast p2, Ljava/lang/Integer;

    invoke-virtual {p2}, Ljava/lang/Integer;->intValue()I

    move-result v10

    invoke-static/range {v0 .. v10}, Lcom/example/musicplayer/MainActivityKt;->Button$lambda$693(Lkotlin/jvm/functions/Function0;Lkotlin/jvm/functions/Function0;Landroidx/compose/ui/Modifier;ZLandroidx/compose/ui/graphics/Shape;Landroidx/compose/material3/ButtonColors;Lkotlin/jvm/functions/Function3;IILandroidx/compose/runtime/Composer;I)Lkotlin/Unit;

    move-result-object p1

    return-object p1
.end method
