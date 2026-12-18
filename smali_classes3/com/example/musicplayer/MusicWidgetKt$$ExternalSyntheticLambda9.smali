.class public final synthetic Lcom/example/musicplayer/MusicWidgetKt$$ExternalSyntheticLambda9;
.super Ljava/lang/Object;
.source "D8$$SyntheticClass"

# interfaces
.implements Lkotlin/jvm/functions/Function3;


# instance fields
.field public final synthetic f$0:Ljava/lang/String;

.field public final synthetic f$1:Ljava/lang/String;

.field public final synthetic f$2:Landroidx/glance/action/Action;

.field public final synthetic f$3:Landroidx/glance/action/Action;

.field public final synthetic f$4:Landroidx/glance/action/Action;

.field public final synthetic f$5:Z


# direct methods
.method public synthetic constructor <init>(Ljava/lang/String;Ljava/lang/String;Landroidx/glance/action/Action;Landroidx/glance/action/Action;Landroidx/glance/action/Action;Z)V
    .registers 7

    .line 0
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-object p1, p0, Lcom/example/musicplayer/MusicWidgetKt$$ExternalSyntheticLambda9;->f$0:Ljava/lang/String;

    iput-object p2, p0, Lcom/example/musicplayer/MusicWidgetKt$$ExternalSyntheticLambda9;->f$1:Ljava/lang/String;

    iput-object p3, p0, Lcom/example/musicplayer/MusicWidgetKt$$ExternalSyntheticLambda9;->f$2:Landroidx/glance/action/Action;

    iput-object p4, p0, Lcom/example/musicplayer/MusicWidgetKt$$ExternalSyntheticLambda9;->f$3:Landroidx/glance/action/Action;

    iput-object p5, p0, Lcom/example/musicplayer/MusicWidgetKt$$ExternalSyntheticLambda9;->f$4:Landroidx/glance/action/Action;

    iput-boolean p6, p0, Lcom/example/musicplayer/MusicWidgetKt$$ExternalSyntheticLambda9;->f$5:Z

    return-void
.end method


# virtual methods
.method public final invoke(Ljava/lang/Object;Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;
    .registers 13

    .line 0
    iget-object v0, p0, Lcom/example/musicplayer/MusicWidgetKt$$ExternalSyntheticLambda9;->f$0:Ljava/lang/String;

    iget-object v1, p0, Lcom/example/musicplayer/MusicWidgetKt$$ExternalSyntheticLambda9;->f$1:Ljava/lang/String;

    iget-object v2, p0, Lcom/example/musicplayer/MusicWidgetKt$$ExternalSyntheticLambda9;->f$2:Landroidx/glance/action/Action;

    iget-object v3, p0, Lcom/example/musicplayer/MusicWidgetKt$$ExternalSyntheticLambda9;->f$3:Landroidx/glance/action/Action;

    iget-object v4, p0, Lcom/example/musicplayer/MusicWidgetKt$$ExternalSyntheticLambda9;->f$4:Landroidx/glance/action/Action;

    iget-boolean v5, p0, Lcom/example/musicplayer/MusicWidgetKt$$ExternalSyntheticLambda9;->f$5:Z

    move-object v6, p1

    check-cast v6, Landroidx/glance/layout/ColumnScope;

    move-object v7, p2

    check-cast v7, Landroidx/compose/runtime/Composer;

    check-cast p3, Ljava/lang/Integer;

    invoke-virtual {p3}, Ljava/lang/Integer;->intValue()I

    move-result v8

    invoke-static/range {v0 .. v8}, Lcom/example/musicplayer/MusicWidgetKt;->WidgetContent$lambda$10$lambda$9(Ljava/lang/String;Ljava/lang/String;Landroidx/glance/action/Action;Landroidx/glance/action/Action;Landroidx/glance/action/Action;ZLandroidx/glance/layout/ColumnScope;Landroidx/compose/runtime/Composer;I)Lkotlin/Unit;

    move-result-object p1

    return-object p1
.end method
