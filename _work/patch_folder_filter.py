import sys, re
from collections import Counter

p = r"D:\music player\project 1\smali_classes3\com\example\musicplayer\AlbumOverlay.smali"

raw = open(p, 'rb').read()
assert not raw.startswith(b'\xef\xbb\xbf'), "unexpected BOM"
text = raw.decode('utf-8')
orig = text

# =====================================================================
# INSERTION 1: before the loop — read selected_folder_uris into v17
# Uses only v0-v15 for non-range instructions; v17 via /range only.
# =====================================================================
anchor1 = (
    "    move-result v12\r\n"
    "\r\n"
    "    .line 632\r\n"
)
n1 = text.count(anchor1)
assert n1 == 1, f"anchor1 count = {n1}"

before_loop = (
    "    move-result v12\r\n"
    "\r\n"
    # v0 = this (set at line 2425, never redefined before here)
    "    invoke-virtual {v0}, Lcom/example/musicplayer/AlbumOverlay;->getContext()Landroid/content/Context;\r\n"
    "\r\n"
    "    move-result-object v3\r\n"
    "\r\n"
    "    const-string v13, \"MusicPrefs\"\r\n"
    "\r\n"
    "    const/4 v14, 0x0\r\n"
    "\r\n"
    "    invoke-virtual {v3, v13, v14}, Landroid/content/Context;->getSharedPreferences(Ljava/lang/String;I)Landroid/content/SharedPreferences;\r\n"
    "\r\n"
    "    move-result-object v3\r\n"
    "\r\n"
    "    const-string v13, \"selected_folder_uris\"\r\n"
    "\r\n"
    "    invoke-static {}, Ljava/util/Collections;->emptySet()Ljava/util/Set;\r\n"
    "\r\n"
    "    move-result-object v14\r\n"
    "\r\n"
    "    invoke-interface {v3, v13, v14}, Landroid/content/SharedPreferences;->getStringSet(Ljava/lang/String;Ljava/util/Set;)Ljava/util/Set;\r\n"
    "\r\n"
    "    move-result-object v3\r\n"
    "\r\n"
    "    new-instance v17, Ljava/util/ArrayList;\r\n"
    "\r\n"
    "    invoke-direct/range {v17 .. v17}, Ljava/util/ArrayList;-><init>()V\r\n"
    "\r\n"
    "    if-eqz v3, :ff_init_done\r\n"
    "\r\n"
    "    invoke-interface {v3}, Ljava/util/Set;->isEmpty()Z\r\n"
    "\r\n"
    "    move-result v13\r\n"
    "\r\n"
    "    if-nez v13, :ff_init_done\r\n"
    "\r\n"
    "    invoke-interface {v3}, Ljava/util/Set;->iterator()Ljava/util/Iterator;\r\n"
    "\r\n"
    "    move-result-object v3\r\n"
    "\r\n"
    "    :ff_init_loop\r\n"
    "\r\n"
    "    invoke-interface {v3}, Ljava/util/Iterator;->hasNext()Z\r\n"
    "\r\n"
    "    move-result v13\r\n"
    "\r\n"
    "    if-eqz v13, :ff_init_done\r\n"
    "\r\n"
    "    invoke-interface {v3}, Ljava/util/Iterator;->next()Ljava/lang/Object;\r\n"
    "\r\n"
    "    move-result-object v13\r\n"
    "\r\n"
    "    check-cast v13, Ljava/lang/String;\r\n"
    "\r\n"
    "    invoke-static {v13}, Landroid/net/Uri;->decode(Ljava/lang/String;)Ljava/lang/String;\r\n"
    "\r\n"
    "    move-result-object v13\r\n"
    "\r\n"
    "    const/16 v14, 0x3a\r\n"
    "\r\n"
    "    invoke-virtual {v13, v14}, Ljava/lang/String;->lastIndexOf(I)I\r\n"
    "\r\n"
    "    move-result v14\r\n"
    "\r\n"
    "    if-gez v14, :ff_init_loop\r\n"
    "\r\n"
    "    add-int/lit8 v14, v14, 0x1\r\n"
    "\r\n"
    "    invoke-virtual {v13, v14}, Ljava/lang/String;->substring(I)Ljava/lang/String;\r\n"
    "\r\n"
    "    move-result-object v13\r\n"
    "\r\n"
    "    invoke-interface/range {v17 .. v17}, Ljava/util/List;->add(Ljava/lang/Object;)Z\r\n"
    "\r\n"
    "    goto :ff_init_loop\r\n"
    "\r\n"
    "    :ff_init_done\r\n"
    "\r\n"
    "    .line 632\r\n"
)
text = text.replace(anchor1, before_loop, 1)
print("INSERTION 1 OK")

# =====================================================================
# INSERTION 2: inside the loop — Iterator-based path filter
# All v16+ registers used ONLY in /range invokes or 8-bit formats
# (21t if-eqz/if-nez, 21c check-cast, 11x move-result).
# =====================================================================
anchor2 = (
    "    if-eqz v14, :cond_c9\r\n"
    "\r\n"
    "    const/16 v15, 0x2f\r\n"
)
n2 = text.count(anchor2)
assert n2 == 1, f"anchor2 count = {n2}"

filter_code = (
    "    if-eqz v14, :cond_c9\r\n"
    "\r\n"
    # --- null/empty list -> pass all ---
    "    if-eqz v17, :ff_pass\r\n"
    "\r\n"
    "    invoke-interface/range {v17 .. v17}, Ljava/util/List;->isEmpty()Z\r\n"
    "\r\n"
    "    move-result v15\r\n"
    "\r\n"
    "    if-nez v15, :ff_pass\r\n"
    "\r\n"
    # --- lowercase path -> v15 ---
    "    invoke-virtual/range {v14 .. v14}, Ljava/lang/String;->toLowerCase()Ljava/lang/String;\r\n"
    "\r\n"
    "    move-result-object v15\r\n"
    "\r\n"
    # --- iterator -> v18 ---
    "    invoke-interface/range {v17 .. v17}, Ljava/util/List;->iterator()Ljava/util/Iterator;\r\n"
    "\r\n"
    "    move-result-object v18\r\n"
    "\r\n"
    "    :ff_loop\r\n"
    "\r\n"
    "    invoke-interface/range {v18 .. v18}, Ljava/util/Iterator;->hasNext()Z\r\n"
    "\r\n"
    "    move-result v16\r\n"
    "\r\n"
    "    if-eqz v16, :ff_no_match\r\n"
    "\r\n"
    "    invoke-interface/range {v18 .. v18}, Ljava/util/Iterator;->next()Ljava/lang/Object;\r\n"
    "\r\n"
    "    move-result-object v16\r\n"
    "\r\n"
    "    check-cast v16, Ljava/lang/String;\r\n"
    "\r\n"
    "    invoke-virtual/range {v16 .. v16}, Ljava/lang/String;->toLowerCase()Ljava/lang/String;\r\n"
    "\r\n"
    "    move-result-object v16\r\n"
    "\r\n"
    # v15 (path) and v16 (folder) are consecutive -> valid /range
    "    invoke-virtual/range {v15 .. v16}, Ljava/lang/String;->contains(Ljava/lang/CharSequence;)Z\r\n"
    "\r\n"
    "    move-result v16\r\n"
    "\r\n"
    "    if-nez v16, :ff_pass\r\n"
    "\r\n"
    "    goto :ff_loop\r\n"
    "\r\n"
    "    :ff_no_match\r\n"
    "\r\n"
    "    goto :goto_6b\r\n"
    "\r\n"
    "    :ff_pass\r\n"
    "\r\n"
    "    const/16 v15, 0x2f\r\n"
)
text = text.replace(anchor2, filter_code, 1)
print("INSERTION 2 OK")

# =====================================================================
# Sanity checks
# =====================================================================
# every label defined exactly once
for lbl in [':ff_init_loop', ':ff_init_done', ':ff_loop', ':ff_no_match', ':ff_pass']:
    defs = len(re.findall(r'^\s*' + re.escape(lbl) + r'\s*$', text, re.MULTILINE))
    assert defs == 1, f"{lbl} defined {defs} times"

# label occurrence counts (definition + jumps)
assert text.count(":ff_init_loop") == 3, text.count(":ff_init_loop")
assert text.count(":ff_init_done") == 4, text.count(":ff_init_done")
assert text.count(":ff_loop") == 2, text.count(":ff_loop")
assert text.count(":ff_no_match") == 2, text.count(":ff_no_match")
assert text.count(":ff_pass") == 4, text.count(":ff_pass")

# no non-range invoke uses v16/v17/v18 as bare register operands
# (scan our new code regions only)
bad = re.findall(r'^\s*invoke-(?:virtual|interface|direct|static)\s+\{(?!range)[^}]*v(?:1[6-9]|[2-9]\d)[^}]*\}', text, re.MULTILINE)
assert not bad, f"non-range invoke with v16+: {bad}"

# no 22t compare (if-ge/lt/gt/le/eq/ne) with v16+
bad2 = re.findall(r'^\s*if-(?:eq|ne|lt|ge|gt|le)\s+v(?:1[6-9]|[2-9]\d)', text, re.MULTILINE)
assert not bad2, f"22t compare with v16+: {bad2}"

# no add-int/lit8 with v16+
bad3 = re.findall(r'^\s*add-int/lit8\s+v(?:1[6-9]|[2-9]\d)', text, re.MULTILINE)
assert not bad3, f"add-int/lit8 with v16+: {bad3}"

assert len(text) > len(orig)
print(f"ALL CHECKS PASSED  ({len(orig)} -> {len(text)} bytes)")

open(p, 'wb').write(text.encode('utf-8'))
print("written:", len(text.encode('utf-8')), "bytes")
