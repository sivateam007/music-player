import re
f = r"D:\music player\project 1\smali_classes3\com\example\musicplayer\MainActivityKt.smali"
lines = open(f, encoding='utf-8-sig').read().split('\n')

def expand(txt):
    regs=set()
    for m in re.finditer(r'\{(v\d+|p\d+) \.\. (v\d+|p\d+)\}', txt):
        a,b=m.group(1),m.group(2)
        pre=a[0]; i,j=int(a[1:]),int(b[1:])
        for k in range(min(i,j),max(i,j)+1): regs.add(f'{pre}{k}')
    txt2=re.sub(r'\{(v\d+|p\d+) \.\. (v\d+|p\d+)\}','',txt)
    for m in re.finditer(r'(?<![A-Za-z0-9_$])([vp]\d+)(?![A-Za-z0-9_$])', txt2):
        regs.add(m.group(1))
    return regs

DEF=re.compile(r'^\s*(move[\w/-]*|const[\w/-]*|new-instance|sget[\w/-]*|move-result[\w/-]*|filled-new-array[\w/-]*)\s+([vp]\d+)\b')

# Search-hidden path: 34196 jumps to 34466, then falls through 34473..34622
# Check: on that path, are v14-v22 / p14-p22 used before being redefined?
PATH_START = 34466  # :cond_aea (search hidden)
PATH_END   = 34622  # method end
print(f"--- search-hidden path {PATH_START}..{PATH_END} ---")
for r in [f'v{n}' for n in range(14,23)] + [f'p{n}' for n in range(14,23)]:
    first_use=None; first_redef=None
    for i in range(PATH_START-1, PATH_END):
        t=lines[i].strip()
        if not t or t.startswith('.line') or t.startswith('#'): continue
        m=DEF.match(t)
        if m and m.group(2)==r:
            if first_redef is None: first_redef=i+1
            continue
        if r in expand(t):
            if first_use is None: first_use=i+1
    if first_redef and (not first_use or first_redef<=first_use):
        st="DEAD (redef before use)"
    elif first_use:
        st=f"*** LIVE (used at {first_use} BEFORE redef {first_redef}) ***"
    else:
        st="unused"
    print(f"  {r}: redef={first_redef} use={first_use} -> {st}")
