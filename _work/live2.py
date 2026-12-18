import re
f = r"D:\music player\project 1\smali_classes3\com\example\musicplayer\MainActivityKt.smali"
lines = open(f, encoding='utf-8-sig').read().split('\n')
# Insertion candidate: after search field line 34455, before endReplaceGroup 34460
# Check liveness of v0..v27 (search used a big range) at point 34458
def analyze(after_line, lo=0, hi=30):
    print(f"--- liveness just after line {after_line} ---")
    for n in range(lo, hi):
        r = f'v{n}'
        last_def = None; first_use = None; first_redef = None
        for i in range(after_line, min(after_line+120, len(lines))):
            t = lines[i].strip()
            if not t or t.startswith('.line') or t.startswith('#'): continue
            m = re.match(r'\s*(move[\w/-]*|const[\w/-]*|new-instance|sget[\w/-]*|move-result[\w/-]*)\s+'+r+r'\b', t)
            if m:
                if first_redef is None: first_redef = i+1
            elif re.search(r'(?<![\w])'+r+r'(?![\w])', t):
                if first_use is None: first_use = i+1
        # last def before insertion
        for i in range(after_line-1, max(after_line-80,0), -1):
            t = lines[i].strip()
            if re.match(r'\s*(move[\w/-]*|const[\w/-]*|new-instance|sget[\w/-]*|move-result[\w/-]*)\s+'+r+r'\b', t):
                last_def = i+1; break
        status = "DEAD-after" if (first_redef and (not first_use or first_redef <= first_use)) else ("LIVE" if first_use else "unused?")
        print(f"  {r}: last_def={last_def} first_use_after={first_use} first_redef_after={first_redef} -> {status}")
analyze(34458, 0, 28)
