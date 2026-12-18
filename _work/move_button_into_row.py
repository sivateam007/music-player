import sys

p = r"D:\music player\project 1\smali_classes3\com\example\musicplayer\MainActivityKt.smali"

raw = open(p, 'rb').read()
assert not raw.startswith(b'\xef\xbb\xbf'), "unexpected BOM"
text = raw.decode('utf-8')

# =====================================================================
# STEP 1: REMOVE the block currently after :goto_af1
# =====================================================================
# File blank lines are bare \r\n (no leading spaces).
remove_from = (
    "    :goto_af1\r\n"
    "\r\n"
    "    new-instance v14, Lcom/example/musicplayer/AlbumLauncher;\r\n"
)
remove_to = (
    "    invoke-static/range {v14 .. v22}, Landroidx/compose/material3/IconButtonKt;->IconButton(Lkotlin/jvm/functions/Function0;Landroidx/compose/ui/Modifier;ZLandroidx/compose/material3/IconButtonColors;Landroidx/compose/foundation/interaction/MutableInteractionSource;Lkotlin/jvm/functions/Function2;Landroidx/compose/runtime/Composer;II)V\r\n"
    "\r\n"
    "    if-nez p0, :cond_b54\r\n"
)

i = text.find(remove_from)
assert i >= 0, "remove_from anchor not found"
j = text.find(remove_to, i)
assert j >= 0, "remove_to anchor not found"
j += len(remove_to)

assert text.count("AlbumLauncher") == 2, f"AlbumLauncher count = {text.count('AlbumLauncher')}"

original = "    :goto_af1\r\n    if-nez p0, :cond_b54\r\n"
text = text[:i] + original + text[j:]

assert text.count("AlbumLauncher") == 0, f"still has {text.count('AlbumLauncher')} AlbumLauncher refs"
assert text.count("    :goto_af1\r\n    if-nez p0, :cond_b54\r\n") == 1, "restore anchor not unique"
print("STEP 1 OK: block removed from :goto_af1")

# =====================================================================
# STEP 2: INSERT the block inside the header Row, after the Sort dropdown
# =====================================================================
insert_after = (
    "    invoke-static {v6}, Landroidx/compose/runtime/ComposerKt;->sourceInformationMarkerEnd(Landroidx/compose/runtime/Composer;)V\r\n"
    "\r\n"
    "    .line 3547\r\n"
)
n = text.count(insert_after)
assert n == 1, f"insert anchor count = {n}"

block = (
    "    invoke-static {v6}, Landroidx/compose/runtime/ComposerKt;->sourceInformationMarkerEnd(Landroidx/compose/runtime/Composer;)V\r\n"
    "\r\n"
    "    new-instance v14, Lcom/example/musicplayer/AlbumLauncher;\r\n"
    "\r\n"
    "    invoke-direct {v14}, Lcom/example/musicplayer/AlbumLauncher;-><init>()V\r\n"
    "\r\n"
    "    const/4 v15, 0x0\r\n"
    "\r\n"
    "    const/16 v16, 0x0\r\n"
    "\r\n"
    "    const/16 v17, 0x0\r\n"
    "\r\n"
    "    const/16 v18, 0x0\r\n"
    "\r\n"
    "    sget-object v19, Lcom/example/musicplayer/BookmarkIconContent;->ALBUMS:Lcom/example/musicplayer/BookmarkIconContent;\r\n"
    "\r\n"
    "    check-cast v19, Lkotlin/jvm/functions/Function2;\r\n"
    "\r\n"
    "    move-object/from16 v20, v6\r\n"
    "\r\n"
    "    const v21, 0x30006\r\n"
    "\r\n"
    "    const/16 v22, 0x1e\r\n"
    "\r\n"
    "    invoke-static/range {v14 .. v22}, Landroidx/compose/material3/IconButtonKt;->IconButton(Lkotlin/jvm/functions/Function0;Landroidx/compose/ui/Modifier;ZLandroidx/compose/material3/IconButtonColors;Landroidx/compose/foundation/interaction/MutableInteractionSource;Lkotlin/jvm/functions/Function2;Landroidx/compose/runtime/Composer;II)V\r\n"
    "\r\n"
    "    .line 3547\r\n"
)

text = text.replace(insert_after, block, 1)

assert text.count("AlbumLauncher") == 2, f"AlbumLauncher count = {text.count('AlbumLauncher')}"
print("STEP 2 OK: block inserted after Sort dropdown, inside header Row")

# =====================================================================
# Sanity checks
# =====================================================================
orig_text = raw.decode('utf-8')
assert text.count("startReplaceGroup") == orig_text.count("startReplaceGroup"), "startReplaceGroup count changed"
assert text.count("endReplaceGroup") == orig_text.count("endReplaceGroup"), "endReplaceGroup count changed"
assert text.count("new-instance v14, Lcom/example/musicplayer/AlbumLauncher;") == 1
assert text.count("    :goto_af1\r\n    if-nez p0, :cond_b54\r\n") == 1
print("ALL CHECKS PASSED")

open(p, 'wb').write(text.encode('utf-8'))
print("written:", len(text.encode('utf-8')), "bytes")
