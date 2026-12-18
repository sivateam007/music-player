import re
f = r"D:\music player\project 1\smali_classes3\com\example\musicplayer\MainActivityKt.smali"
lines = open(f, encoding='utf-8-sig').read().split('\n')

# find every IconButton invoke in the header method (31397..34622) and extract the changed/changed1
# values by looking at the const assignments feeding the last two registers of the range.
invokes = []
for i in range(31396, 34622):
    if 'IconButtonKt;->IconButton(' in lines[i]:
        invokes.append(i)

def const_val(reg, upto):
    """scan backwards from `upto` for the last const writing `reg`"""
    for j in range(upto, max(upto-40, 0), -1):
        t = lines[j].strip()
        m = re.match(r'const(?:/high16|/16|/4|/wide16|/wide32)?\s+'+reg+r',\s*(-?0x[0-9a-fA-F]+|-?\d+)', t)
        if m:
            return m.group(1)
        m2 = re.match(r'(?:move|move-object|move/from16|move-object/from16)\s+'+reg+r',\s*(v\d+|p\d+)', t)
        if m2:
            return const_val(m2.group(1), j) if m2.group(1).startswith('v') else 'param:'+m2.group(1)
    return None

print(f"{'line':>6}  {'range':<16} {'changed':<12} {'changed1':<10}")
for i in invokes:
    t = lines[i].strip()
    m = re.search(r'\{(\w+) \.\. (\w+)\}', t)
    if not m:
        print(f"{i+1:>6}  NON-RANGE"); continue
    lo, hi = m.group(1), m.group(2)
    # last two regs of range
    def nextreg(r):
        if r.startswith('v'): return 'v'+str(int(r[1:])+1)
        return 'p'+str(int(r[1:])+1)
    if lo.startswith('p'):
        # range pX..pY -> regs are consecutive
        n = int(hi[1:]) - int(lo[1:]) + 1
        regs = [f'p{int(lo[1:])+k}' for k in range(n)]
    else:
        n = int(hi[1:]) - int(lo[1:]) + 1
        regs = [f'v{int(lo[1:])+k}' for k in range(n)]
    ch, ch1 = regs[-2], regs[-1]
    print(f"{i+1:>6}  {lo+'..'+hi:<16} {str(const_val(ch,i)):<12} {str(const_val(ch1,i)):<10}")
