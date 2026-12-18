.class public final Lcom/example/musicplayer/BookmarkUi;
.super Ljava/lang/Object;


# direct methods
.method public constructor <init>()V
    .registers 1

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method

.method public static final render(Landroidx/compose/runtime/Composer;II)V
    .registers 12

    if-eqz p2, :bookmark

    const/4 v8, 0x1

    if-eq p2, v8, :clear

    sget-object v0, Landroidx/compose/material/icons/Icons;->INSTANCE:Landroidx/compose/material/icons/Icons;

    invoke-virtual {v0}, Landroidx/compose/material/icons/Icons;->getDefault()Landroidx/compose/material/icons/Icons$Filled;

    move-result-object v0

    invoke-static {v0}, Landroidx/compose/material/icons/filled/AlbumKt;->getAlbum(Landroidx/compose/material/icons/Icons$Filled;)Landroidx/compose/ui/graphics/vector/ImageVector;

    move-result-object v0

    const-string v1, "Albums"

    goto :icon_ready

    :bookmark
    invoke-static {}, Lcom/example/musicplayer/BookmarkStore;->getBookmarkIcon()Landroidx/compose/ui/graphics/vector/ImageVector;

    move-result-object v0

    invoke-static {}, Lcom/example/musicplayer/BookmarkStore;->getBookmarkLabel()Ljava/lang/String;

    move-result-object v1

    goto :icon_ready

    :clear
    invoke-static {}, Lcom/example/musicplayer/BookmarkStore;->getClearIcon()Landroidx/compose/ui/graphics/vector/ImageVector;

    move-result-object v0

    const-string v1, "Clear bookmarks"

    :icon_ready
    sget-object v2, Landroidx/compose/ui/Modifier;->Companion:Landroidx/compose/ui/Modifier$Companion;

    check-cast v2, Landroidx/compose/ui/Modifier;

    const/16 v3, 0x1a

    int-to-float v3, v3

    invoke-static {v3}, Landroidx/compose/ui/unit/Dp;->constructor-impl(F)F

    move-result v3

    invoke-static {v2, v3}, Landroidx/compose/foundation/layout/SizeKt;->size-3ABfNKs(Landroidx/compose/ui/Modifier;F)Landroidx/compose/ui/Modifier;

    move-result-object v2

    sget-object v3, Landroidx/compose/material3/MaterialTheme;->INSTANCE:Landroidx/compose/material3/MaterialTheme;

    sget v4, Landroidx/compose/material3/MaterialTheme;->$stable:I

    invoke-virtual {v3, p0, v4}, Landroidx/compose/material3/MaterialTheme;->getColorScheme(Landroidx/compose/runtime/Composer;I)Landroidx/compose/material3/ColorScheme;

    move-result-object v3

    invoke-virtual {v3}, Landroidx/compose/material3/ColorScheme;->getPrimary-0d7_KjU()J

    move-result-wide v3

    const/16 v6, 0x1b0

    const/4 v7, 0x0

    move-object v5, p0

    invoke-static/range {v0 .. v7}, Landroidx/compose/material3/IconKt;->Icon-ww6aTOc(Landroidx/compose/ui/graphics/vector/ImageVector;Ljava/lang/String;Landroidx/compose/ui/Modifier;JLandroidx/compose/runtime/Composer;II)V

    return-void
.end method

.method public static final renderButtons(Landroidx/compose/runtime/Composer;I)V
    .registers 20

    new-instance v4, Lcom/example/musicplayer/BookmarkToggle;

    invoke-direct {v4}, Lcom/example/musicplayer/BookmarkToggle;-><init>()V

    const/4 v5, 0x0

    const/4 v6, 0x0

    const/4 v7, 0x0

    const/4 v8, 0x0

    sget-object v9, Lcom/example/musicplayer/BookmarkIconContent;->MARK:Lcom/example/musicplayer/BookmarkIconContent;

    check-cast v9, Lkotlin/jvm/functions/Function2;

    move-object/from16 v10, p0

    const/high16 v11, 0x30000

    const/16 v12, 0x1e

    invoke-static/range {v4 .. v12}, Landroidx/compose/material3/IconButtonKt;->IconButton(Lkotlin/jvm/functions/Function0;Landroidx/compose/ui/Modifier;ZLandroidx/compose/material3/IconButtonColors;Landroidx/compose/foundation/interaction/MutableInteractionSource;Lkotlin/jvm/functions/Function2;Landroidx/compose/runtime/Composer;II)V

    new-instance v4, Lcom/example/musicplayer/BookmarkClear;

    invoke-direct {v4}, Lcom/example/musicplayer/BookmarkClear;-><init>()V

    const/4 v5, 0x0

    const/4 v6, 0x0

    const/4 v7, 0x0

    const/4 v8, 0x0

    sget-object v9, Lcom/example/musicplayer/BookmarkIconContent;->CLEAR:Lcom/example/musicplayer/BookmarkIconContent;

    check-cast v9, Lkotlin/jvm/functions/Function2;

    move-object/from16 v10, p0

    const/high16 v11, 0x30000

    const/16 v12, 0x1e

    invoke-static/range {v4 .. v12}, Landroidx/compose/material3/IconButtonKt;->IconButton(Lkotlin/jvm/functions/Function0;Landroidx/compose/ui/Modifier;ZLandroidx/compose/material3/IconButtonColors;Landroidx/compose/foundation/interaction/MutableInteractionSource;Lkotlin/jvm/functions/Function2;Landroidx/compose/runtime/Composer;II)V

    return-void
.end method

.method public static final renderMarkers(Landroidx/compose/runtime/Composer;)V
    .registers 30

    invoke-static {}, Lcom/example/musicplayer/BookmarkStore;->getCurrentBookmarksText()Ljava/lang/String;

    move-result-object v4

    const/16 v12, 0xc

    invoke-static {v12}, Landroidx/compose/ui/unit/TextUnitKt;->getSp(I)J

    move-result-wide v12

    move-wide v8, v12

    sget-object v14, Landroidx/compose/ui/text/font/FontWeight;->Companion:Landroidx/compose/ui/text/font/FontWeight$Companion;

    invoke-virtual {v14}, Landroidx/compose/ui/text/font/FontWeight$Companion;->getMedium()Landroidx/compose/ui/text/font/FontWeight;

    move-result-object v11

    const/4 v5, 0x0

    const-wide/16 v6, 0x0

    const/4 v10, 0x0

    const/4 v12, 0x0

    const-wide/16 v13, 0x0

    const/4 v15, 0x0

    const/16 v16, 0x0

    const-wide/16 v17, 0x0

    const/16 v19, 0x0

    const/16 v20, 0x0

    const/16 v21, 0x0

    const/16 v22, 0x0

    const/16 v23, 0x0

    const/16 v24, 0x0

    move-object/from16 v25, p0

    const v26, 0x30c00

    const/16 v27, 0x0

    const v28, 0x1ffd6

    invoke-static/range {v4 .. v28}, Landroidx/compose/material3/TextKt;->Text--4IGK_g(Ljava/lang/String;Landroidx/compose/ui/Modifier;JJLandroidx/compose/ui/text/font/FontStyle;Landroidx/compose/ui/text/font/FontWeight;Landroidx/compose/ui/text/font/FontFamily;JLandroidx/compose/ui/text/style/TextDecoration;Landroidx/compose/ui/text/style/TextAlign;JIZIILkotlin/jvm/functions/Function1;Landroidx/compose/ui/text/TextStyle;Landroidx/compose/runtime/Composer;III)V

    return-void
.end method