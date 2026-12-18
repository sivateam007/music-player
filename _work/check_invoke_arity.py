import re, sys

# Static invoke-arity checker for smali.
# Compares register count of each invoke against the method prototype,
# counting wide types (J, D) as 2 registers and receivers for non-static calls.

INV = re.compile(
    r'^\s*invoke-(?P<kind>virtual|direct|static|interface|super|polymorphic|custom)'
    r'(?P<range>/range)?\s+\{(?P<regs>[^}]*)\},\s*(?P<target>.+?)\s*$'
)

WIDE = set('JD')

def param_registers(params):
    """Number of registers needed for a parameter type string."""
    n = 0
    i = 0
    while i < len(params):
        c = params[i]
        if c == '[':
            i += 1
            continue          # array of anything = 1 register
        if c == 'L':
            i = params.index(';', i) + 1
            n += 1
            continue
        # primitive
        n += 2 if c in WIDE else 1
        i += 1
    return n

def proto_of(target):
    """Extract (params, is-static-ish) from 'Lfoo;->name(ILjava/lang/String;)V'."""
    # strip leading class descriptor up to last ';' or '}'
    idx = target.rfind(';->')
    if idx < 0:
        return None
    rest = target[idx + 3:]
    paren = rest.find('(')
    if paren < 0:
        return None
    close = rest.find(')', paren)
    if close < 0:
        return None
    return rest[paren + 1:close]

def count_regs(spec, is_range):
    spec = spec.strip()
    if is_range:
        m = re.match(r'^([vp])(\d+)\s*\.\.\s*([vp])(\d+)$', spec)
        if not m:
            return None
        return int(m.group(4)) - int(m.group(2)) + 1
    return len([r for r in spec.split(',') if r.strip()])

def check_file(path):
    bad = []
    total = 0
    with open(path, 'r', encoding='utf-8', errors='replace') as f:
        for ln, line in enumerate(f, 1):
            m = INV.match(line)
            if not m:
                continue
            kind = m.group('kind')
            if kind in ('polymorphic', 'custom'):
                continue
            total += 1
            params = proto_of(m.group('target'))
            if params is None:
                bad.append((ln, line.strip(), 'no descriptor'))
                continue
            expected = param_registers(params) + (0 if kind == 'static' else 1)
            got = count_regs(m.group('regs'), bool(m.group('range')))
            if got is None:
                bad.append((ln, line.strip(), 'unparsed regs'))
                continue
            if got != expected:
                bad.append((ln, line.strip(), f'regs={got} expected={expected}'))
    return total, bad

grand_bad = 0
for path in sys.argv[1:]:
    total, bad = check_file(path)
    grand_bad += len(bad)
    print(f"{path}: {total} invokes checked, {len(bad)} MISMATCHES")
    for ln, line, why in bad[:40]:
        print(f"  {ln}: [{why}] {line[:160]}")
print("TOTAL MISMATCHES:", grand_bad)
sys.exit(1 if grand_bad else 0)
