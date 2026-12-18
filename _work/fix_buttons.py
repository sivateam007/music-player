p = r'D:\music player\project 1\smali_classes3\com\example\musicplayer\MainActivityKt.smali'
s = open(p, encoding='utf-8-sig').read()

start_marker = '    :goto_1124\n'
end_marker = '    sget-object v3, Landroidx/compose/ui/Modifier;->Companion:Landroidx/compose/ui/Modifier$Companion;\n'

i = s.index(start_marker)
j = s.index(end_marker, i)

block = """    :goto_1124
    invoke-static {}, Lcom/example/musicplayer/BookmarkStore;->getBookmarkIcon()Landroidx/compose/ui/graphics/vector/ImageVector;

    move-result-object v13

    sget-object v3, Landroidx/compose/ui/Modifier;->Companion:Landroidx/compose/ui/Modifier$Companion;

    check-cast v3, Landroidx/compose/ui/Modifier;

    invoke-static/range {v25 .. v25}, Landroidx/compose/ui/unit/Dp;->constructor-impl(F)F

    move-result v4

    invoke-static {v3, v4}, Landroidx/compose/foundation/layout/SizeKt;->size-3ABfNKs(Landroidx/compose/ui/Modifier;F)Landroidx/compose/ui/Modifier;

    move-result-object v3

    new-instance v5, Lcom/example/musicplayer/BookmarkToggle;

    invoke-direct {v5}, Lcom/example/musicplayer/BookmarkToggle;-><init>()V

    const v16, 0x30030

    const/16 v17, 0x8

    const-string v18, "Bookmark"

    const/4 v6, 0x0

    move-object/from16 p0, v13

    move-object/from16 p6, v3

    move-object/from16 p2, v5

    move-object/from16 p1, v18

    move-object/from16 p3, v6

    move-wide/from16 p4, v1

    move-object/from16 p7, v10

    move/from16 p8, v16

    move/from16 p9, v17

    invoke-static/range {p0 .. p9}, Lcom/example/musicplayer/MainActivityKt;->ControlIconButton-FHprtrg(Landroidx/compose/ui/graphics/vector/ImageVector;Ljava/lang/String;Lkotlin/jvm/functions/Function0;Lkotlin/jvm/functions/Function0;JLandroidx/compose/ui/Modifier;Landroidx/compose/runtime/Composer;II)V

    sget-object v13, Landroidx/compose/material/icons/Icons;->INSTANCE:Landroidx/compose/material/icons/Icons;

    invoke-virtual {v13}, Landroidx/compose/material/icons/Icons;->getDefault()Landroidx/compose/material/icons/Icons$Filled;

    move-result-object v13

    invoke-static {v13}, Landroidx/compose/material/icons/filled/AlbumKt;->getAlbum(Landroidx/compose/material/icons/Icons$Filled;)Landroidx/compose/ui/graphics/vector/ImageVector;

    move-result-object v13

    sget-object v3, Landroidx/compose/ui/Modifier;->Companion:Landroidx/compose/ui/Modifier$Companion;

    check-cast v3, Landroidx/compose/ui/Modifier;

    invoke-static/range {v25 .. v25}, Landroidx/compose/ui/unit/Dp;->constructor-impl(F)F

    move-result v4

    invoke-static {v3, v4}, Landroidx/compose/foundation/layout/SizeKt;->size-3ABfNKs(Landroidx/compose/ui/Modifier;F)Landroidx/compose/ui/Modifier;

    move-result-object v3

    new-instance v5, Lcom/example/musicplayer/AlbumLauncher;

    invoke-direct {v5}, Lcom/example/musicplayer/AlbumLauncher;-><init>()V

    const v16, 0x30030

    const/16 v17, 0x8

    const-string v18, "Albums"

    const/4 v6, 0x0

    move-object/from16 p0, v13

    move-object/from16 p6, v3

    move-object/from16 p2, v5

    move-object/from16 p1, v18

    move-object/from16 p3, v6

    move-wide/from16 p4, v1

    move-object/from16 p7, v10

    move/from16 p8, v16

    move/from16 p9, v17

    invoke-static/range {p0 .. p9}, Lcom/example/musicplayer/MainActivityKt;->ControlIconButton-FHprtrg(Landroidx/compose/ui/graphics/vector/ImageVector;Ljava/lang/String;Lkotlin/jvm/functions/Function0;Lkotlin/jvm/functions/Function0;JLandroidx/compose/ui/Modifier;Landroidx/compose/runtime/Composer;II)V

"""

s = s[:i] + block + s[j:]
open(p, 'w', encoding='utf-8').write(s)
print('rewritten; bookmark refs:', s.count('BookmarkStore;->getBookmarkIcon'), 'album refs:', s.count('AlbumKt;->getAlbum'))
