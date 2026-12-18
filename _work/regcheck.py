import re
f = r"D:\music player\project 1\smali_classes3\com\example\musicplayer\AlbumOverlay.smali"
lines = open(f, encoding='utf-8-sig').read().split('\n')

# find queryAlbums method boundaries
start = end = None
for i, l in enumerate(lines):
    if '.method' in l and 'queryAlbums' in l:
        start = i+1
    elif start and '.end method' in l:
        end = i+1
        break
print(f"queryAlbums: lines {start}..{end}")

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

DEF=re.compile(r'^\s*(move[\w/-]*|const[\w/-]*|new-instance|sget[\w/-]*|move-result[\w/-]*|filled-new-array[\w/-]*|iget[\w/-]*|aput[\w/-]*|invoke-direct[\w/-]*\s+\{[^}*\}]*\},\s*\S+;-><init>)\s+([vp]\d+)\b')

# find first def and last use of each register in the method
for n in range(0, 25):
    r = f'v{n}'
    first_def = None; last_use = None
    for i in range(start-1, end):
        t = lines[i].strip()
        if not t or t.startswith('.line') or t.startswith('#') or t.startswith('.registers'): continue
        m = DEF.match(t)
        if m and m.group(2)==r and first_def is None:
            first_def = i+1
        if r in expand(t):
            last_use = i+1
    if first_def is None and last_use is None:
        print(f"  {r}: NEVER USED")
    else:
        print(f"  {r}: first_def={first_def} last_use={last_use}")
