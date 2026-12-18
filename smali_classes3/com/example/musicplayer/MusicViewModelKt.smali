.class public final Lcom/example/musicplayer/MusicViewModelKt;
.super Ljava/lang/Object;
.source "MusicViewModel.kt"


# annotations
.annotation system Ldalvik/annotation/SourceDebugExtension;
    value = "SMAP\nMusicViewModel.kt\nKotlin\n*S Kotlin\n*F\n+ 1 MusicViewModel.kt\ncom/example/musicplayer/MusicViewModelKt\n+ 2 fake.kt\nkotlin/jvm/internal/FakeKt\n*L\n1#1,1269:1\n1#2:1270\n*E\n"
.end annotation

.annotation runtime Lkotlin/Metadata;
    d1 = {
        "\u0000\u0014\n\u0000\n\u0002\u0018\u0002\n\u0000\n\u0002\u0010\u000e\n\u0000\n\u0002\u0018\u0002\n\u0000\u001a\u0010\u0010\u0000\u001a\u00020\u00012\u0006\u0010\u0002\u001a\u00020\u0003H\u0002\u001a\u0010\u0010\u0004\u001a\u00020\u00052\u0006\u0010\u0002\u001a\u00020\u0003H\u0002\u00a8\u0006\u0006"
    }
    d2 = {
        "parseSortMode",
        "Lcom/example/musicplayer/SortMode;",
        "name",
        "",
        "parseThemeMode",
        "Lcom/example/musicplayer/ui/theme/ThemeMode;",
        "app"
    }
    k = 0x2
    mv = {
        0x2,
        0x2,
        0x0
    }
    xi = 0x30
.end annotation


# direct methods
.method public static final synthetic access$parseSortMode(Ljava/lang/String;)Lcom/example/musicplayer/SortMode;
    .registers 1

    .line 1
    invoke-static {p0}, Lcom/example/musicplayer/MusicViewModelKt;->parseSortMode(Ljava/lang/String;)Lcom/example/musicplayer/SortMode;

    move-result-object p0

    return-object p0
.end method

.method public static final synthetic access$parseThemeMode(Ljava/lang/String;)Lcom/example/musicplayer/ui/theme/ThemeMode;
    .registers 1

    .line 1
    invoke-static {p0}, Lcom/example/musicplayer/MusicViewModelKt;->parseThemeMode(Ljava/lang/String;)Lcom/example/musicplayer/ui/theme/ThemeMode;

    move-result-object p0

    return-object p0
.end method

.method private static final parseSortMode(Ljava/lang/String;)Lcom/example/musicplayer/SortMode;
    .registers 3

    .line 48
    :try_start_0
    sget-object v0, Lkotlin/Result;->Companion:Lkotlin/Result$Companion;

    invoke-static {p0}, Lcom/example/musicplayer/SortMode;->valueOf(Ljava/lang/String;)Lcom/example/musicplayer/SortMode;

    move-result-object p0

    invoke-static {p0}, Lkotlin/Result;->constructor-impl(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object p0
    :try_end_a
    .catchall {:try_start_0 .. :try_end_a} :catchall_b

    goto :goto_16

    :catchall_b
    move-exception p0

    sget-object v0, Lkotlin/Result;->Companion:Lkotlin/Result$Companion;

    invoke-static {p0}, Lkotlin/ResultKt;->createFailure(Ljava/lang/Throwable;)Ljava/lang/Object;

    move-result-object p0

    invoke-static {p0}, Lkotlin/Result;->constructor-impl(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object p0

    :goto_16
    sget-object v0, Lcom/example/musicplayer/SortMode;->TITLE_ASC:Lcom/example/musicplayer/SortMode;

    invoke-static {p0}, Lkotlin/Result;->isFailure-impl(Ljava/lang/Object;)Z

    move-result v1

    if-eqz v1, :cond_1f

    move-object p0, v0

    :cond_1f
    check-cast p0, Lcom/example/musicplayer/SortMode;

    return-object p0
.end method

.method private static final parseThemeMode(Ljava/lang/String;)Lcom/example/musicplayer/ui/theme/ThemeMode;
    .registers 3

    .line 52
    :try_start_0
    sget-object v0, Lkotlin/Result;->Companion:Lkotlin/Result$Companion;

    invoke-static {p0}, Lcom/example/musicplayer/ui/theme/ThemeMode;->valueOf(Ljava/lang/String;)Lcom/example/musicplayer/ui/theme/ThemeMode;

    move-result-object p0

    invoke-static {p0}, Lkotlin/Result;->constructor-impl(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object p0
    :try_end_a
    .catchall {:try_start_0 .. :try_end_a} :catchall_b

    goto :goto_16

    :catchall_b
    move-exception p0

    sget-object v0, Lkotlin/Result;->Companion:Lkotlin/Result$Companion;

    invoke-static {p0}, Lkotlin/ResultKt;->createFailure(Ljava/lang/Throwable;)Ljava/lang/Object;

    move-result-object p0

    invoke-static {p0}, Lkotlin/Result;->constructor-impl(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object p0

    :goto_16
    sget-object v0, Lcom/example/musicplayer/ui/theme/ThemeMode;->SYSTEM:Lcom/example/musicplayer/ui/theme/ThemeMode;

    invoke-static {p0}, Lkotlin/Result;->isFailure-impl(Ljava/lang/Object;)Z

    move-result v1

    if-eqz v1, :cond_1f

    move-object p0, v0

    :cond_1f
    check-cast p0, Lcom/example/musicplayer/ui/theme/ThemeMode;

    return-object p0
.end method
