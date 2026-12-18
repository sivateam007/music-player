p = r'D:\music player\project 1\smali_classes3\com\example\musicplayer\MainActivityKt.smali'
s = open(p, encoding='utf-8-sig').read()

# ---------------------------------------------------------------- 1. effect buttons: icons only
for label in ('"A-B Loop"', '"Trim"', '"Sleep"', '"Speed"'):
    old = 'const-string v0, ' + label if label != '"A-B Loop"' else 'const-string v4, ' + label
    assert s.count(old) == 1, (label, s.count(old))
    s = s.replace(old, old.split(',')[0] + ', ""')
print('labels emptied')

# ---------------------------------------------------------------- 2. bookmark markers under the timer row
anchor = """    invoke-static {v10}, Landroidx/compose/runtime/ComposerKt;->sourceInformationMarkerEnd(Landroidx/compose/runtime/Composer;)V

    .line 908
"""
assert s.count(anchor) == 1, s.count(anchor)
insert = """    invoke-static {v10}, Landroidx/compose/runtime/ComposerKt;->sourceInformationMarkerEnd(Landroidx/compose/runtime/Composer;)V

    invoke-static {v10}, Lcom/example/musicplayer/BookmarkUi;->renderMarkers(Landroidx/compose/runtime/Composer;)V

    .line 908
"""
s = s.replace(anchor, insert)
open(p, 'w', encoding='utf-8').write(s)
print('renderMarkers call inserted')
