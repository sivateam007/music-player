p = r'D:\music player\project 1\smali_classes3\com\example\musicplayer\MainActivityKt.smali'
s = open(p, encoding='utf-8-sig').read()

# ---------------------------------------------------------------- 1. drop the invisible row insertion
start = s.index('    const-string v4, "SubQ"\n')
launcher = s.index('new-instance v4, Lcom/example/musicplayer/AlbumLauncher;', start)
invoke = s.index('invoke-static/range {v4 .. v12}, Landroidx/compose/material3/IconButtonKt;->IconButton', launcher)
end = s.index('\n', s.index(')V', invoke)) + 1
removed = s[start:end]
assert 'BookmarkIconContent;->MARK' in removed and 'AlbumLauncher' in removed
s = s[:start] + s[end:]
print('invisible insertion removed:', len(removed), 'chars')

# ---------------------------------------------------------------- 2. call the helper just before the Lyrics button
anchor = '    new-instance v8, Lcom/example/musicplayer/MainActivityKt$$ExternalSyntheticLambda215;\n'
assert s.count(anchor) == 1, s.count(anchor)
insert = """    invoke-static {v10, v7}, Lcom/example/musicplayer/BookmarkUi;->renderButtons(Landroidx/compose/runtime/Composer;I)V

""" + anchor
s = s.replace(anchor, insert)
open(p, 'w', encoding='utf-8').write(s)
print('renderButtons call inserted before Lyrics')
