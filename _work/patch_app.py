import io

# ------------------------------------------------------------------ 1. compose buttons
p = r'D:\music player\project 1\smali_classes3\com\example\musicplayer\MainActivityKt.smali'
s = open(p, encoding='utf-8-sig').read()

anchor = """    :goto_1124
    sget-object v3, Landroidx/compose/ui/Modifier;->Companion:Landroidx/compose/ui/Modifier$Companion;
"""
assert s.count(anchor) == 1, s.count(anchor)

bookmark_block = """    :goto_1124
    invoke-static {}, Lcom/example/musicplayer/BookmarkStore;->getBookmarkIcon()Landroidx/compose/ui/graphics/vector/ImageVector;

    move-result-object v13

    sget-object v14, Landroidx/compose/ui/Modifier;->Companion:Landroidx/compose/ui/Modifier$Companion;

    check-cast v14, Landroidx/compose/ui/Modifier;

    invoke-static/range {v25 .. v25}, Landroidx/compose/ui/unit/Dp;->constructor-impl(F)F

    move-result v15

    invoke-static {v14, v15}, Landroidx/compose/foundation/layout/SizeKt;->size-3ABfNKs(Landroidx/compose/ui/Modifier;F)Landroidx/compose/ui/Modifier;

    move-result-object v14

    new-instance v16, Lcom/example/musicplayer/BookmarkToggle;

    invoke-direct {v16}, Lcom/example/musicplayer/BookmarkToggle;-><init>()V

    const v17, 0x30030

    const/16 v18, 0x8

    const-string v19, "Bookmark"

    const/4 v20, 0x0

    move-object/from16 p0, v13

    move-object/from16 p1, v19

    move-object/from16 p2, v16

    move-object/from16 p3, v20

    move-wide/from16 p4, v1

    move-object/from16 p6, v14

    move-object/from16 p7, v10

    move/from16 p8, v17

    move/from16 p9, v18

    invoke-static/range {p0 .. p9}, Lcom/example/musicplayer/MainActivityKt;->ControlIconButton-FHprtrg(Landroidx/compose/ui/graphics/vector/ImageVector;Ljava/lang/String;Lkotlin/jvm/functions/Function0;Lkotlin/jvm/functions/Function0;JLandroidx/compose/ui/Modifier;Landroidx/compose/runtime/Composer;II)V

    sget-object v13, Landroidx/compose/material/icons/Icons;->INSTANCE:Landroidx/compose/material/icons/Icons;

    invoke-virtual {v13}, Landroidx/compose/material/icons/Icons;->getDefault()Landroidx/compose/material/icons/Icons$Filled;

    move-result-object v13

    invoke-static {v13}, Landroidx/compose/material/icons/filled/AlbumKt;->getAlbum(Landroidx/compose/material/icons/Icons$Filled;)Landroidx/compose/ui/graphics/vector/ImageVector;

    move-result-object v13

    sget-object v14, Landroidx/compose/ui/Modifier;->Companion:Landroidx/compose/ui/Modifier$Companion;

    check-cast v14, Landroidx/compose/ui/Modifier;

    invoke-static/range {v25 .. v25}, Landroidx/compose/ui/unit/Dp;->constructor-impl(F)F

    move-result v15

    invoke-static {v14, v15}, Landroidx/compose/foundation/layout/SizeKt;->size-3ABfNKs(Landroidx/compose/ui/Modifier;F)Landroidx/compose/ui/Modifier;

    move-result-object v14

    new-instance v16, Lcom/example/musicplayer/AlbumLauncher;

    invoke-direct {v16}, Lcom/example/musicplayer/AlbumLauncher;-><init>()V

    const v17, 0x30030

    const/16 v18, 0x8

    const-string v19, "Albums"

    const/4 v20, 0x0

    move-object/from16 p0, v13

    move-object/from16 p1, v19

    move-object/from16 p2, v16

    move-object/from16 p3, v20

    move-wide/from16 p4, v1

    move-object/from16 p6, v14

    move-object/from16 p7, v10

    move/from16 p8, v17

    move/from16 p9, v18

    invoke-static/range {p0 .. p9}, Lcom/example/musicplayer/MainActivityKt;->ControlIconButton-FHprtrg(Landroidx/compose/ui/graphics/vector/ImageVector;Ljava/lang/String;Lkotlin/jvm/functions/Function0;Lkotlin/jvm/functions/Function0;JLandroidx/compose/ui/Modifier;Landroidx/compose/runtime/Composer;II)V

    sget-object v3, Landroidx/compose/ui/Modifier;->Companion:Landroidx/compose/ui/Modifier$Companion;
"""

s = s.replace(anchor, bookmark_block)
open(p, 'w', encoding='utf-8').write(s)
print('MainActivityKt patched:', s.count('BookmarkStore;->getBookmarkIcon'), s.count('AlbumKt;->getAlbum'))

# ------------------------------------------------------------------ 2. application init
p = r'D:\music player\project 1\smali_classes3\com\example\musicplayer\MusicApplication.smali'
s = open(p, encoding='utf-8-sig').read()
old = """    .line 11
    invoke-direct {p0}, Lcom/example/musicplayer/MusicApplication;->installMediaButtonCrashGuard()V

    return-void
.end method"""
new = """    .line 11
    invoke-direct {p0}, Lcom/example/musicplayer/MusicApplication;->installMediaButtonCrashGuard()V

    invoke-static {p0}, Lcom/example/musicplayer/BookmarkStore;->init(Landroid/content/Context;)V

    invoke-static {p0}, Lcom/example/musicplayer/AlbumOverlay;->install(Landroid/app/Application;)V

    return-void
.end method"""
assert s.count(old) == 1
s = s.replace(old, new)
open(p, 'w', encoding='utf-8').write(s)
print('MusicApplication patched')

# ------------------------------------------------------------------ 3. current song -> bookmark store
p = r'D:\music player\project 1\smali_classes3\com\example\musicplayer\MusicViewModel.smali'
s = open(p, encoding='utf-8-sig').read()
old = """    .line 1018
    iget-object v1, p0, Lcom/example/musicplayer/MusicViewModel;->_currentSong:Landroidx/compose/runtime/MutableState;

    invoke-interface {v1, v2}, Landroidx/compose/runtime/MutableState;->setValue(Ljava/lang/Object;)V
"""
new = """    .line 1018
    iget-object v1, p0, Lcom/example/musicplayer/MusicViewModel;->_currentSong:Landroidx/compose/runtime/MutableState;

    invoke-interface {v1, v2}, Landroidx/compose/runtime/MutableState;->setValue(Ljava/lang/Object;)V

    invoke-virtual {v2}, Lcom/example/musicplayer/Song;->getId()J

    move-result-wide v3

    invoke-static {v3, v4}, Lcom/example/musicplayer/BookmarkStore;->setCurrentSongId(J)V
"""
assert s.count(old) == 1
s = s.replace(old, new)
open(p, 'w', encoding='utf-8').write(s)
print('MusicViewModel patched')
