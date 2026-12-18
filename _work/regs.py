import re, sys

path = sys.argv[1]
start = int(sys.argv[2])   # 1-based inclusive
end = int(sys.argv[3])     # 1-based inclusive

with open(path, 'r', encoding='utf-8-sig') as f:
    lines = f.readlines()

def expand(tokens):
    out = set()
    for m in re.finditer(r'\{v(\d+)\s*\.\.\s*v(\d+)\}', tokens):
        a, b = int(m.group(1)), int(m.group(2))
        out.update(range(min(a, b), max(a, b) + 1))
    cleaned = re.sub(r'\{v\d+\s*\.\.\s*v\d+\}', ' ', tokens)
    for m in re.finditer(r'\bv(\d+)\b', cleaned):
        out.add(int(m.group(1)))
    return out

# whole-method analysis: find enclosing method
def method_bounds(idx):
    s = idx
    while s >= 0 and not lines[s].startswith('.method'):
        s -= 1
    e = idx
    while e < len(lines) and not lines[e].startswith('.end method'):
        e += 1
    return s, e

si, ei = method_bounds(start - 1)
print('method lines', si + 1, '-', ei + 1)
print(lines[si].strip())

regs_decl = re.search(r'\.registers\s+(\d+)', ''.join(lines[si:si + 5]))
nregs = int(regs_decl.group(1)) if regs_decl else 0
print('registers:', nregs)

used_whole = set()
used_tail = set()
for i in range(si, ei):
    u = expand(lines[i])
    used_whole |= u
    if i >= start - 1 and i <= end - 1:
        used_tail |= u

# local registers are v0..v(nregs - params). We don't know param count exactly; report free v registers below 64
free_whole = [r for r in range(0, 64) if r not in used_whole]
free_tail = [r for r in range(0, 64) if r not in used_tail]
print('free in whole method:', free_whole)
print('free in tail range:', free_tail)
