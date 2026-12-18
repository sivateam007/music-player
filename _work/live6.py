import re
f = r"D:\music player\project 1\smali_classes3\com\example\musicplayer\MainActivityKt.smali"
lines = open(f, encoding='utf-8-sig').read().split('\n')
END = 34622
for after in (34153,):
    print(f"--- liveness after {after} ---")
    for n in range(0,30):
        r=f'v{n}'; first_use=None; first_redef=None; last_def=None
        for i in range(after-1, END):
            t=lines[i].strip()
            if not t or t.startswith('.line') or t.startswith('#'): continue
            m=re.match(r'\s*(move[\w/-]*|const[\w/-]*|new-instance|sget[\w/-]*|move-result[\w/-]*)\s+'+r+r'\b', t)
            if m:
                if first_redef is None: first_redef=i+1
            elif re.search(r'(?<![A-Za-z0-9_])'+r+r'(?![A-Za-z0-9_])', t):
                if first_use is None: first_use=i+1
        for i in range(after-2, max(after-150,0), -1):
            t=lines[i].strip()
            if re.match(r'\s*(move[\w/-]*|const[\w/-]*|new-instance|sget[\w/-]*|move-result[\w/-]*)\s+'+r+r'\b', t):
                last_def=i+1; break
        st = "DEAD" if (first_redef and (not first_use or first_redef<=first_use)) else ("LIVE" if first_use else "unused")
        print(f"  {r}: last_def={last_def} use={first_use} redef={first_redef} -> {st}")
