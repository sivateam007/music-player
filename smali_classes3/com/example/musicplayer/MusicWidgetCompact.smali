.class public final Lcom/example/musicplayer/MusicWidgetCompact;
.super Landroidx/glance/appwidget/GlanceAppWidget;
.source "MusicWidget.kt"


# annotations
.annotation runtime Lkotlin/Metadata;
    d1 = {
        "\u0000 \n\u0002\u0018\u0002\n\u0002\u0018\u0002\n\u0002\u0008\u0003\n\u0002\u0010\u0002\n\u0000\n\u0002\u0018\u0002\n\u0000\n\u0002\u0018\u0002\n\u0002\u0008\u0002\u0008\u0007\u0018\u00002\u00020\u0001B\u0007\u00a2\u0006\u0004\u0008\u0002\u0010\u0003J\u001e\u0010\u0004\u001a\u00020\u00052\u0006\u0010\u0006\u001a\u00020\u00072\u0006\u0010\u0008\u001a\u00020\tH\u0096@\u00a2\u0006\u0002\u0010\n\u00a8\u0006\u000b"
    }
    d2 = {
        "Lcom/example/musicplayer/MusicWidgetCompact;",
        "Landroidx/glance/appwidget/GlanceAppWidget;",
        "<init>",
        "()V",
        "provideGlance",
        "",
        "context",
        "Landroid/content/Context;",
        "id",
        "Landroidx/glance/GlanceId;",
        "(Landroid/content/Context;Landroidx/glance/GlanceId;Lkotlin/coroutines/Continuation;)Ljava/lang/Object;",
        "app"
    }
    k = 0x1
    mv = {
        0x2,
        0x2,
        0x0
    }
    xi = 0x30
.end annotation


# static fields
.field public static final $stable:I


# direct methods
.method static constructor <clinit>()V
    .registers 1

    sget v0, Landroidx/glance/appwidget/GlanceAppWidget;->$stable:I

    sput v0, Lcom/example/musicplayer/MusicWidgetCompact;->$stable:I

    return-void
.end method

.method public constructor <init>()V
    .registers 4

    const/4 v0, 0x1

    const/4 v1, 0x0

    const/4 v2, 0x0

    .line 44
    invoke-direct {p0, v2, v0, v1}, Landroidx/glance/appwidget/GlanceAppWidget;-><init>(IILkotlin/jvm/internal/DefaultConstructorMarker;)V

    return-void
.end method

.method static final provideGlance$lambda$1(Landroid/content/SharedPreferences;Landroidx/compose/runtime/Composer;I)Lkotlin/Unit;
    .registers 7

    const-string v0, "C47@1755L73,47@1743L85:MusicWidget.kt#wq2qxh"

    invoke-static {p1, v0}, Landroidx/compose/runtime/ComposerKt;->sourceInformation(Landroidx/compose/runtime/Composer;Ljava/lang/String;)V

    and-int/lit8 v0, p2, 0x3

    const/4 v1, 0x2

    const/4 v2, 0x1

    if-eq v0, v1, :cond_d

    move v0, v2

    goto :goto_e

    :cond_d
    const/4 v0, 0x0

    :goto_e
    and-int/lit8 v1, p2, 0x1

    invoke-interface {p1, v0, v1}, Landroidx/compose/runtime/Composer;->shouldExecute(ZI)Z

    move-result v0

    if-eqz v0, :cond_45

    invoke-static {}, Landroidx/compose/runtime/ComposerKt;->isTraceInProgress()Z

    move-result v0

    if-eqz v0, :cond_25

    const/4 v0, -0x1

    const-string v1, "com.example.musicplayer.MusicWidgetCompact.provideGlance.<anonymous> (MusicWidget.kt:47)"

    const v3, -0x4a3d22d2

    invoke-static {v3, p2, v0, v1}, Landroidx/compose/runtime/ComposerKt;->traceEventStart(IIILjava/lang/String;)V

    .line 48
    :cond_25
    new-instance p2, Lcom/example/musicplayer/MusicWidgetCompact$$ExternalSyntheticLambda0;

    invoke-direct {p2, p0}, Lcom/example/musicplayer/MusicWidgetCompact$$ExternalSyntheticLambda0;-><init>(Landroid/content/SharedPreferences;)V

    const/16 p0, 0x36

    const v0, -0x1ccd511b

    invoke-static {v0, v2, p2, p1, p0}, Landroidx/compose/runtime/internal/ComposableLambdaKt;->rememberComposableLambda(IZLjava/lang/Object;Landroidx/compose/runtime/Composer;I)Landroidx/compose/runtime/internal/ComposableLambda;

    move-result-object p0

    check-cast p0, Lkotlin/jvm/functions/Function2;

    const/16 p2, 0x30

    const/4 v0, 0x0

    invoke-static {v0, p0, p1, p2, v2}, Landroidx/glance/GlanceThemeKt;->GlanceTheme(Landroidx/glance/color/ColorProviders;Lkotlin/jvm/functions/Function2;Landroidx/compose/runtime/Composer;II)V

    invoke-static {}, Landroidx/compose/runtime/ComposerKt;->isTraceInProgress()Z

    move-result p0

    if-eqz p0, :cond_48

    invoke-static {}, Landroidx/compose/runtime/ComposerKt;->traceEventEnd()V

    goto :goto_48

    .line 47
    :cond_45
    invoke-interface {p1}, Landroidx/compose/runtime/Composer;->skipToGroupEnd()V

    .line 51
    :cond_48
    :goto_48
    sget-object p0, Lkotlin/Unit;->INSTANCE:Lkotlin/Unit;

    return-object p0
.end method

.method static final provideGlance$lambda$1$lambda$0(Landroid/content/SharedPreferences;Landroidx/compose/runtime/Composer;I)Lkotlin/Unit;
    .registers 6

    const-string v0, "C48@1773L41:MusicWidget.kt#wq2qxh"

    invoke-static {p1, v0}, Landroidx/compose/runtime/ComposerKt;->sourceInformation(Landroidx/compose/runtime/Composer;Ljava/lang/String;)V

    and-int/lit8 v0, p2, 0x3

    const/4 v1, 0x2

    if-eq v0, v1, :cond_c

    const/4 v0, 0x1

    goto :goto_d

    :cond_c
    const/4 v0, 0x0

    :goto_d
    and-int/lit8 v1, p2, 0x1

    invoke-interface {p1, v0, v1}, Landroidx/compose/runtime/Composer;->shouldExecute(ZI)Z

    move-result v0

    if-eqz v0, :cond_38

    invoke-static {}, Landroidx/compose/runtime/ComposerKt;->isTraceInProgress()Z

    move-result v0

    if-eqz v0, :cond_24

    const/4 v0, -0x1

    const-string v1, "com.example.musicplayer.MusicWidgetCompact.provideGlance.<anonymous>.<anonymous> (MusicWidget.kt:48)"

    const v2, -0x1ccd511b

    invoke-static {v2, p2, v0, v1}, Landroidx/compose/runtime/ComposerKt;->traceEventStart(IIILjava/lang/String;)V

    .line 49
    :cond_24
    invoke-static {p0}, Lkotlin/jvm/internal/Intrinsics;->checkNotNull(Ljava/lang/Object;)V

    sget-object p2, Lcom/example/musicplayer/WidgetStyle;->COMPACT:Lcom/example/musicplayer/WidgetStyle;

    const/16 v0, 0x30

    invoke-static {p0, p2, p1, v0}, Lcom/example/musicplayer/MusicWidgetKt;->WidgetContent(Landroid/content/SharedPreferences;Lcom/example/musicplayer/WidgetStyle;Landroidx/compose/runtime/Composer;I)V

    invoke-static {}, Landroidx/compose/runtime/ComposerKt;->isTraceInProgress()Z

    move-result p0

    if-eqz p0, :cond_3b

    invoke-static {}, Landroidx/compose/runtime/ComposerKt;->traceEventEnd()V

    goto :goto_3b

    .line 48
    :cond_38
    invoke-interface {p1}, Landroidx/compose/runtime/Composer;->skipToGroupEnd()V

    .line 50
    :cond_3b
    :goto_3b
    sget-object p0, Lkotlin/Unit;->INSTANCE:Lkotlin/Unit;

    return-object p0
.end method


# virtual methods
.method public provideGlance(Landroid/content/Context;Landroidx/glance/GlanceId;Lkotlin/coroutines/Continuation;)Ljava/lang/Object;
    .registers 10
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Landroid/content/Context;",
            "Landroidx/glance/GlanceId;",
            "Lkotlin/coroutines/Continuation<",
            "-",
            "Lkotlin/Unit;",
            ">;)",
            "Ljava/lang/Object;"
        }
    .end annotation

    instance-of v0, p3, Lcom/example/musicplayer/MusicWidgetCompact$provideGlance$1;

    if-eqz v0, :cond_14

    move-object v0, p3

    check-cast v0, Lcom/example/musicplayer/MusicWidgetCompact$provideGlance$1;

    iget v1, v0, Lcom/example/musicplayer/MusicWidgetCompact$provideGlance$1;->label:I

    const/high16 v2, -0x80000000

    and-int/2addr v1, v2

    if-eqz v1, :cond_14

    iget p3, v0, Lcom/example/musicplayer/MusicWidgetCompact$provideGlance$1;->label:I

    sub-int/2addr p3, v2

    iput p3, v0, Lcom/example/musicplayer/MusicWidgetCompact$provideGlance$1;->label:I

    goto :goto_19

    :cond_14
    new-instance v0, Lcom/example/musicplayer/MusicWidgetCompact$provideGlance$1;

    invoke-direct {v0, p0, p3}, Lcom/example/musicplayer/MusicWidgetCompact$provideGlance$1;-><init>(Lcom/example/musicplayer/MusicWidgetCompact;Lkotlin/coroutines/Continuation;)V

    :goto_19
    iget-object p3, v0, Lcom/example/musicplayer/MusicWidgetCompact$provideGlance$1;->result:Ljava/lang/Object;

    invoke-static {}, Lkotlin/coroutines/intrinsics/IntrinsicsKt;->getCOROUTINE_SUSPENDED()Ljava/lang/Object;

    move-result-object v1

    .line 45
    iget v2, v0, Lcom/example/musicplayer/MusicWidgetCompact$provideGlance$1;->label:I

    const/4 v3, 0x1

    if-eqz v2, :cond_3e

    if-eq v2, v3, :cond_2e

    new-instance p1, Ljava/lang/IllegalStateException;

    const-string p2, "call to \'resume\' before \'invoke\' with coroutine"

    invoke-direct {p1, p2}, Ljava/lang/IllegalStateException;-><init>(Ljava/lang/String;)V

    throw p1

    :cond_2e
    iget-object p1, v0, Lcom/example/musicplayer/MusicWidgetCompact$provideGlance$1;->L$2:Ljava/lang/Object;

    check-cast p1, Landroid/content/SharedPreferences;

    iget-object p1, v0, Lcom/example/musicplayer/MusicWidgetCompact$provideGlance$1;->L$1:Ljava/lang/Object;

    check-cast p1, Landroidx/glance/GlanceId;

    iget-object p1, v0, Lcom/example/musicplayer/MusicWidgetCompact$provideGlance$1;->L$0:Ljava/lang/Object;

    check-cast p1, Landroid/content/Context;

    invoke-static {p3}, Lkotlin/ResultKt;->throwOnFailure(Ljava/lang/Object;)V

    goto :goto_74

    :cond_3e
    invoke-static {p3}, Lkotlin/ResultKt;->throwOnFailure(Ljava/lang/Object;)V

    .line 46
    const-string p3, "MusicPrefs"

    const/4 v2, 0x0

    invoke-virtual {p1, p3, v2}, Landroid/content/Context;->getSharedPreferences(Ljava/lang/String;I)Landroid/content/SharedPreferences;

    move-result-object p3

    .line 47
    move-object v2, p0

    check-cast v2, Landroidx/glance/appwidget/GlanceAppWidget;

    new-instance v4, Lcom/example/musicplayer/MusicWidgetCompact$$ExternalSyntheticLambda1;

    invoke-direct {v4, p3}, Lcom/example/musicplayer/MusicWidgetCompact$$ExternalSyntheticLambda1;-><init>(Landroid/content/SharedPreferences;)V

    const v5, -0x4a3d22d2

    invoke-static {v5, v3, v4}, Landroidx/compose/runtime/internal/ComposableLambdaKt;->composableLambdaInstance(IZLjava/lang/Object;)Landroidx/compose/runtime/internal/ComposableLambda;

    move-result-object v4

    check-cast v4, Lkotlin/jvm/functions/Function2;

    invoke-static {p1}, Lkotlin/coroutines/jvm/internal/SpillingKt;->nullOutSpilledVariable(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object p1

    iput-object p1, v0, Lcom/example/musicplayer/MusicWidgetCompact$provideGlance$1;->L$0:Ljava/lang/Object;

    invoke-static {p2}, Lkotlin/coroutines/jvm/internal/SpillingKt;->nullOutSpilledVariable(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object p1

    iput-object p1, v0, Lcom/example/musicplayer/MusicWidgetCompact$provideGlance$1;->L$1:Ljava/lang/Object;

    invoke-static {p3}, Lkotlin/coroutines/jvm/internal/SpillingKt;->nullOutSpilledVariable(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object p1

    iput-object p1, v0, Lcom/example/musicplayer/MusicWidgetCompact$provideGlance$1;->L$2:Ljava/lang/Object;

    iput v3, v0, Lcom/example/musicplayer/MusicWidgetCompact$provideGlance$1;->label:I

    invoke-static {v2, v4, v0}, Landroidx/glance/appwidget/GlanceAppWidgetKt;->provideContent(Landroidx/glance/appwidget/GlanceAppWidget;Lkotlin/jvm/functions/Function2;Lkotlin/coroutines/Continuation;)Ljava/lang/Object;

    move-result-object p1

    if-ne p1, v1, :cond_74

    return-object v1

    :cond_74
    :goto_74
    new-instance p1, Lkotlin/KotlinNothingValueException;

    invoke-direct {p1}, Lkotlin/KotlinNothingValueException;-><init>()V

    throw p1
.end method
