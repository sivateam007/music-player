import re
f = r"D:\music player\project 1\smali_classes3\com\example\musicplayer\MainActivityKt.smali"
lines = open(f, encoding='utf-8-sig').read().split('\n')
# region of interest: header row. Insertion candidates: after 31891 (uncond) and after 32067
# Analyze v4..v12 def/use between line 31460 (after param setup) and 32070
def lineno(i): return i+1
# build list of (line_no, stripped)
regs = [f'v{n}' for n in range(4,13)]
# find defs and uses in 31460..32075
def is_def(r, txt):
    # move-object vX / const vX / new-instance vX / sget-object vX / move-result vX / move/from16 vX / check-cast doesn't def
    return bool(re.search(r'(?<![\w])'+r+r'\s*,', txt) and re.match(r'\s*(move[\w/-]*|const[\w/-]*|new-instance|sget[\w/-]*|move-result[\w/-]*)\s+'+r+r'\b', txt))
for r in regs:
    defs=[]; uses=[]
    for i in range(31459, 32075):
        t = lines[i].strip()
        if not t or t.startswith('.line') or t.startswith('#'): continue
        # def: target register is r
        m = re.match(r'\s*(move[\w/-]*|const[\w/-]*|new-instance|sget[\w/-]*|move-result[\w/-]*)\s+'+r+r'\b', t)
        if m: defs.append(lineno(i))
        # use: r appears in operand (not as def target)
        if re.search(r'(?<![\w])'+r+r'(?![\w])', t) and not m:
            uses.append(lineno(i))
    print(f"{r}: last_def_before_31891={max([d for d in defs if d<31891], default=None)}  first_use_after_31891={min([u for u in uses if u>31891], default=None)}  first_def_after_31891={min([d for d in defs if d>31891], default=None)}")
