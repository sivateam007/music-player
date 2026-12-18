import re
f = r"D:\music player\project 1\smali_classes3\com\example\musicplayer\MainActivityKt.smali"
lines = open(f, encoding='utf-8-sig').read().split('\n')

invokes = [i for i in range(31396, 34622) if 'IconButtonKt;->IconButton(' in lines[i]]

def const_val(reg, upto, depth=0):
    if depth > 6: return None
    for j in range(upto, max(upto-45, 0), -1):
        t = lines[j].strip()
        m = re.match(r'const(/high16|/16|/4|/wide16)?\s+'+reg+r',\s*(-?0x[0-9a-fA-F]+|-?\d+)', t)
        if m:
            kind, raw = m.group(1) or '', m.group(2)
            v = int(raw, 16) if raw.lower().startswith('-0x') or raw.lower().startswith('0x') else int(raw)
            if v < 0 and kind == '': v &= 0xFFFFFFFF
            if kind == '/high16': v = (v & 0xFFFF) << 16
            elif kind == '/16': v &= 0xFFFF
            elif kind == '/4': v &= 0xF
            if v >= 0x80000000: v -= 0x100000000
            return f"{raw}{' (high16)' if kind=='/high16' else ''} = {hex(v & 0xFFFFFFFF)}"
        m2 = re.match(r'(?:move|move-object)(?:/from16|/object/from16)?\s+'+reg+r',\s*(v\d+|p\d+)', t)
        if m2:
            return const_val(m2.group(1), j, depth+1) if m2.group(1).startswith('v') else 'param:'+m2.group(1)
    return None

print(f"{'line':>6}  {'range':<14} {'changed (p8)':<26} {'changed1 (p9)'}")
for i in invokes:
    t = lines[i].strip()
    m = re.search(r'\{(\w+) \.\. (\w+)\}', t)
    if not m: continue
    lo, hi = m.group(1), m.group(2)
    pre = lo[0]
    n = int(hi[1:]) - int(lo[1:]) + 1
    regs = [f'{pre}{int(lo[1:])+k}' for k in range(n)]
    ch, ch1 = regs[-2], regs[-1]
    print(f"{i+1:>6}  {lo+'..'+hi:<14} {str(const_val(ch,i)):<26} {const_val(ch1,i)}")
