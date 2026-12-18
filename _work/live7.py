import re
f = r"D:\music player\project 1\smali_classes3\com\example\musicplayer\MainActivityKt.smali"
lines = open(f, encoding='utf-8-sig').read().split('\n')
END = 34622
after = 34153

def expand(txt):
    """return set of registers referenced, expanding {vA .. vB} ranges"""
    regs=set()
    for m in re.finditer(r'\{(v\d+|p\d+) \.\. (v\d+|p\d+)\}', txt):
        a,b=m.group(1),m.group(2)
        pre=a[0]; i,j=int(a[1:]),int(b[1:])
        for k in range(min(i,j),max(i,j)+1): regs.add(f'{pre}{k}')
    # remove range text then find plain regs
    txt2=re.sub(r'\{(v\d+|p\d+) \.\. (v\d+|p\d+)\}','',txt)
    for m in re.finditer(r'(?<![A-Za-z0-9_$])([vp]\d+)(?![A-Za-z0-9_$])', txt2):
        regs.add(m.group(1))
    return regs

DEF=re.compile(r'^\s*(move[\w/-]*|const[\w/-]*|new-instance|sget[\w/-]*|move-result[\w/-]*|filled-new-array[\w/-]*)\s+([vp]\d+)\b')
print(f"--- PROPER liveness after {after} .. {END} (ranges expanded) ---")
for n in range(0,30):
    r=f'v{n}'
    first_use=None; first_redef=None; last_def=None
    for i in range(after-1, END):
        t=lines[i].strip()
        if not t or t.startswith('.line') or t.startswith('#'): continue
        m=DEF.match(t)
        if m and m.group(2)==r:
            if first_redef is None: first_redef=i+1
            continue
        if r in expand(t):
            if first_use is None: first_use=i+1
    for i in range(after-2, max(after-150,0), -1):
        t=lines[i].strip()
        m=DEF.match(t)
        if m and m.group(2)==r: last_def=i+1; break
    st="DEAD" if (first_redef and (not first_use or first_redef<=first_use)) else ("LIVE" if first_use else "unused")
    print(f"  {r}: last_def={last_def} use={first_use} redef={first_redef} -> {st}")
