p = r'D:\music player\project 1\smali_classes3\com\example\musicplayer\MainActivityKt.smali'
s = open(p, encoding='utf-8-sig').read()

# ---------------------------------------------------------------- 1. restore the effects row (drop Albums)
start = s.index('    :goto_1124\n')
launcher = s.index('new-instance v5, Lcom/example/musicplayer/AlbumLauncher;', start)
invoke = s.index('invoke-static/range {p0 .. p9}, Lcom/example/musicplayer/MainActivityKt;->ControlIconButton-FHprtrg', launcher)
end = s.index('\n', s.index(')V', invoke)) + 1
removed = s[start:end]
assert 'AlbumLauncher' in removed and 'ControlIconButton-FHprtrg' in removed
s = s[:start] + '    :goto_1124\n' + s[end:]
print('effects row restored:', len(removed), 'chars removed')

# ---------------------------------------------------------------- 2. add Albums to the top row
anchor = """    sget-object v9, Lcom/example/musicplayer/BookmarkIconContent;->CLEAR:Lcom/example/musicplayer/BookmarkIconContent;

    check-cast v9, Lkotlin/jvm/functions/Function2;

    move-object/from16 v10, p32

    const/high16 v11, 0x30000

    const/16 v12, 0x1e

    invoke-static/range {v4 .. v12}, Landroidx/compose/material3/IconButtonKt;->IconButton(Lkotlin/jvm/functions/Function0;Landroidx/compose/ui/Modifier;ZLandroidx/compose/material3/IconButtonColors;Landroidx/compose/foundation/interaction/MutableInteractionSource;Lkotlin/jvm/functions/Function2;Landroidx/compose/runtime/Composer;II)V
"""
assert s.count(anchor) == 1, s.count(anchor)

addition = anchor + """
    new-instance v4, Lcom/example/musicplayer/AlbumLauncher;

    invoke-direct {v4}, Lcom/example/musicplayer/AlbumLauncher;-><init>()V

    const/4 v5, 0x0

    const/4 v6, 0x0

    const/4 v7, 0x0

    const/4 v8, 0x0

    sget-object v9, Lcom/example/musicplayer/BookmarkIconContent;->ALBUMS:Lcom/example/musicplayer/BookmarkIconContent;

    check-cast v9, Lkotlin/jvm/functions/Function2;

    move-object/from16 v10, p32

    const/high16 v11, 0x30000

    const/16 v12, 0x1e

    invoke-static/range {v4 .. v12}, Landroidx/compose/material3/IconButtonKt;->IconButton(Lkotlin/jvm/functions/Function0;Landroidx/compose/ui/Modifier;ZLandroidx/compose/material3/IconButtonColors;Landroidx/compose/foundation/interaction/MutableInteractionSource;Lkotlin/jvm/functions/Function2;Landroidx/compose/runtime/Composer;II)V
"""
s = s.replace(anchor, addition)
open(p, 'w', encoding='utf-8').write(s)
print('albums button added to top row')
