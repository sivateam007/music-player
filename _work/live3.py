import re
f = r"D:\music player\project 1\smali_classes3\com\example\musicplayer\MainActivityKt.smali"
lines = open(f, encoding='utf-8-sig').read().split('\n')

# --- 1. track replace-group balance across the method (31397..34622) ---
stack = []
marks = {}
for i in range(31396, 34622):
    t = lines[i].strip()
    if 'Composer;->startReplaceGroup' in t:
        key = re.search(r'\{([^}]*)\}', t)
        stack.append((i+1, key.group(1) if key else '?'))
    elif 'Composer;->endReplaceGroup' in t:
        if stack: stack.pop()
        else: print(f"  !! unbalanced endReplaceGroup at {i+1}")
    marks[i+1] = list(stack)

for probe in (34040, 34473, 34460):
    print(f"line {probe}: open replaceGroups = {marks.get(probe)}")

# --- 2. liveness at insertion point (after 34473) ---
def analyze(after, regs):
    print(f"--- liveness after {after} ---")
    for r in regs:
        last_def=None; first_use=None; first_redef=None
        for i in range(after, min(after+200, len(lines))):
            t=lines[i].strip()
            if not t or t.startswith('.line') or t.startswith('#'): continue
            m=re.match(r'\s*(move[\w/-]*|const[\w/-]*|new-instance|sget[\w/-]*|move-result[\w/-]*)\s+'+r+r'\b', t)
            if m:
                if first_redef is None: first_redef=i+1
            elif re.search(r'(?<![A-Za-z0-9_])'+r+r'(?![A-Za-z0-9_])', t):
                if first_use is None: first_use=i+1
        for i in range(after-1, max(after-100,0), -1):
            t=lines[i].strip()
            if re.match(r'\s*(move[\w/-]*|const[\w/-]*|new-instance|sget[\w/-]*|move-result[\w/-]*)\s+'+r+r'\b', t):
                last_def=i+1; break
        st = "DEAD-after" if (first_redef and (not first_use or first_redef<=first_use)) else ("LIVE" if first_use else "unused")
        print(f"  {r}: last_def={last_def} first_use={first_use} first_redef={first_redef} -> {st}")

analyze(34474, [f'v{n}' for n in range(0,30)] + [f'p{n}' for n in range(0,30)])
