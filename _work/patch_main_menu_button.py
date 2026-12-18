import io, sys

p = r"D:\music player\project 1\smali_classes3\com\example\musicplayer\MainActivityKt.smali"

raw = open(p, 'rb').read()
assert not raw.startswith(b'\xef\xbb\xbf'), "unexpected BOM"
text = raw.decode('utf-8')

# --- anchor: the merge label :goto_af1 immediately followed by the p0 guard ---
anchor = "    :goto_af1\r\n    if-nez p0, :cond_b54\r\n"
n = text.count(anchor)
assert n == 1, f"anchor count = {n}"

# --- the button block -------------------------------------------------------
# Mirrors the working header IconButton at line 34040:
#   arg1 onClick           = AlbumLauncher            (Function0)
#   arg2 modifier          = null
#   arg3 Z                 = 0          (identical to every existing button)
#   arg4 IconButtonColors  = null
#   arg5 interactionSource = null
#   arg6 content           = BookmarkIconContent.ALBUMS (Function2)
#   arg7 composer          = v6  (composer on BOTH search-shown / search-hidden paths)
#   arg8  changed          = 0x30006   (menu button's value -> body always executes)
#   arg9  changed1         = 0x1e
# Registers v14..v22 are dead for the rest of this method on both paths,
# so a single invoke-static/range over them touches nothing live.
# No start/endReplaceGroup is added: IconButton owns its restart group
# (startRestartGroup with a compile-time key inside IconButtonKt).
block = (
    "    :goto_af1\r\n"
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
    "    if-nez p0, :cond_b54\r\n"
)

text = text.replace(anchor, block)

# --- sanity checks ----------------------------------------------------------
# original file had 0 AlbumLauncher refs; the block contains 2 (decl + <init>)
assert text.count("AlbumLauncher") == 2, text.count("AlbumLauncher")
assert text.count("    :goto_af1\r\n") == 1
# group balance unchanged: no new startReplaceGroup / endReplaceGroup added
assert text.count("startReplaceGroup") == raw.decode('utf-8').count("startReplaceGroup")
assert text.count("endReplaceGroup") == raw.decode('utf-8').count("endReplaceGroup")

open(p, 'wb').write(text.encode('utf-8'))
print("patched OK")
print("size:", len(text.encode('utf-8')), "bytes")
