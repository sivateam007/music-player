p = r'D:\music player\project 1\smali_classes3\com\example\musicplayer\MainActivityKt.smali'
s = open(p, encoding='utf-8-sig').read()

# ------------------------------------------------------------------ 1. drop the Bookmark button from the effects row
start = s.index('    :goto_1124\n')
album = s.index('    sget-object v13, Landroidx/compose/material/icons/Icons;->INSTANCE:Landroidx/compose/material/icons/Icons;\n', start)
removed = s[start:album]
assert 'BookmarkStore;->getBookmarkIcon' in removed
assert 'ControlIconButton-FHprtrg' in removed
s = s[:start] + '    :goto_1124\n' + s[album:]
print('removed bookmark button from effects row:', len(removed), 'chars')

# ------------------------------------------------------------------ 2. add mark + clear icon buttons to the top row
anchor = """    invoke-static/range {v4 .. v12}, Landroidx/compose/material3/IconButtonKt;->IconButton(Lkotlin/jvm/functions/Function0;Landroidx/compose/ui/Modifier;ZLandroidx/compose/material3/IconButtonColors;Landroidx/compose/foundation/interaction/MutableInteractionSource;Lkotlin/jvm/functions/Function2;Landroidx/compose/runtime/Composer;II)V

    .line 911
"""
assert s.count(anchor) == 1, s.count(anchor)

block = """    invoke-static/range {v4 .. v12}, Landroidx/compose/material3/IconButtonKt;->IconButton(Lkotlin/jvm/functions/Function0;Landroidx/compose/ui/Modifier;ZLandroidx/compose/material3/IconButtonColors;Landroidx/compose/foundation/interaction/MutableInteractionSource;Lkotlin/jvm/functions/Function2;Landroidx/compose/runtime/Composer;II)V

    new-instance v4, Lcom/example/musicplayer/BookmarkToggle;

    invoke-direct {v4}, Lcom/example/musicplayer/BookmarkToggle;-><init>()V

    const/4 v5, 0x0

    const/4 v6, 0x0

    const/4 v7, 0x0

    const/4 v8, 0x0

    sget-object v9, Lcom/example/musicplayer/BookmarkIconContent;->MARK:Lcom/example/musicplayer/BookmarkIconContent;

    check-cast v9, Lkotlin/jvm/functions/Function2;

    move-object/from16 v10, p32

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

    move-object/from16 v10, p32

    const/high16 v11, 0x30000

    const/16 v12, 0x1e

    invoke-static/range {v4 .. v12}, Landroidx/compose/material3/IconButtonKt;->IconButton(Lkotlin/jvm/functions/Function0;Landroidx/compose/ui/Modifier;ZLandroidx/compose/material3/IconButtonColors;Landroidx/compose/foundation/interaction/MutableInteractionSource;Lkotlin/jvm/functions/Function2;Landroidx/compose/runtime/Composer;II)V

    .line 911
"""
s = s.replace(anchor, block)
open(p, 'w', encoding='utf-8').write(s)
print('top row buttons added')

# ------------------------------------------------------------------ 3. viewmodel: hand the controller to BookmarkStore
p = r'D:\music player\project 1\smali_classes3\com\example\musicplayer\MusicViewModel.smali'
s = open(p, encoding='utf-8-sig').read()
old = """    invoke-static {v3, v4}, Lcom/example/musicplayer/BookmarkStore;->setCurrentSongId(J)V
"""
new = """    invoke-static {v3, v4}, Lcom/example/musicplayer/BookmarkStore;->setCurrentSongId(J)V

    invoke-static {v0}, Lcom/example/musicplayer/BookmarkStore;->setController(Landroidx/media3/session/MediaController;)V
"""
assert s.count(old) == 1
s = s.replace(old, new)
open(p, 'w', encoding='utf-8').write(s)
print('viewmodel controller hook added')
