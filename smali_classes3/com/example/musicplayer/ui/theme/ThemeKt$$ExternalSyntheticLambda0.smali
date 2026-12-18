.class public final synthetic Lcom/example/musicplayer/ui/theme/ThemeKt$$ExternalSyntheticLambda0;
.super Ljava/lang/Object;
.source "D8$$SyntheticClass"

# interfaces
.implements Lkotlin/jvm/functions/Function2;


# instance fields
.field public final synthetic f$0:Lcom/example/musicplayer/ui/theme/ThemeMode;

.field public final synthetic f$1:Z

.field public final synthetic f$2:Lkotlin/jvm/functions/Function2;

.field public final synthetic f$3:I

.field public final synthetic f$4:I


# direct methods
.method public synthetic constructor <init>(Lcom/example/musicplayer/ui/theme/ThemeMode;ZLkotlin/jvm/functions/Function2;II)V
    .registers 6

    .line 0
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-object p1, p0, Lcom/example/musicplayer/ui/theme/ThemeKt$$ExternalSyntheticLambda0;->f$0:Lcom/example/musicplayer/ui/theme/ThemeMode;

    iput-boolean p2, p0, Lcom/example/musicplayer/ui/theme/ThemeKt$$ExternalSyntheticLambda0;->f$1:Z

    iput-object p3, p0, Lcom/example/musicplayer/ui/theme/ThemeKt$$ExternalSyntheticLambda0;->f$2:Lkotlin/jvm/functions/Function2;

    iput p4, p0, Lcom/example/musicplayer/ui/theme/ThemeKt$$ExternalSyntheticLambda0;->f$3:I

    iput p5, p0, Lcom/example/musicplayer/ui/theme/ThemeKt$$ExternalSyntheticLambda0;->f$4:I

    return-void
.end method


# virtual methods
.method public final invoke(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;
    .registers 10

    .line 0
    iget-object v0, p0, Lcom/example/musicplayer/ui/theme/ThemeKt$$ExternalSyntheticLambda0;->f$0:Lcom/example/musicplayer/ui/theme/ThemeMode;

    iget-boolean v1, p0, Lcom/example/musicplayer/ui/theme/ThemeKt$$ExternalSyntheticLambda0;->f$1:Z

    iget-object v2, p0, Lcom/example/musicplayer/ui/theme/ThemeKt$$ExternalSyntheticLambda0;->f$2:Lkotlin/jvm/functions/Function2;

    iget v3, p0, Lcom/example/musicplayer/ui/theme/ThemeKt$$ExternalSyntheticLambda0;->f$3:I

    iget v4, p0, Lcom/example/musicplayer/ui/theme/ThemeKt$$ExternalSyntheticLambda0;->f$4:I

    move-object v5, p1

    check-cast v5, Landroidx/compose/runtime/Composer;

    check-cast p2, Ljava/lang/Integer;

    invoke-virtual {p2}, Ljava/lang/Integer;->intValue()I

    move-result v6

    invoke-static/range {v0 .. v6}, Lcom/example/musicplayer/ui/theme/ThemeKt;->MusicplayerTheme$lambda$0(Lcom/example/musicplayer/ui/theme/ThemeMode;ZLkotlin/jvm/functions/Function2;IILandroidx/compose/runtime/Composer;I)Lkotlin/Unit;

    move-result-object p1

    return-object p1
.end method
