p = r'D:\music player\project 1\smali_classes3\com\example\musicplayer\AudioClarityManager.smali'
s = open(p, encoding='utf-8-sig').read()

def method_slice(name):
    start = s.index('.method ' + name)
    # find the method header line end, then the matching .end method
    end = s.index('.end method', start) + len('.end method')
    return start, end

def patch(name, pairs):
    global s
    start, end = method_slice(name)
    body = s[start:end]
    for old, new, count in pairs:
        assert body.count(old) == count, (name, old, body.count(old))
        body = body.replace(old, new, count)
    s = s[:start] + body + s[end:]
    print('patched', name)

# bass boost ceiling and level-boost: 300/250/200 -> 200/150/100, level boost 400 -> 200
patch('private final applyBassLevelInternal()V', [
    ('const/16 v0, 0xc8', 'const/16 v0, 0x64', 1),
    ('const/16 v0, 0xfa', 'const/16 v0, 0x96', 1),
    ('const/16 v0, 0x12c', 'const/16 v0, 0xc8', 1),
    ('const/16 v3, 0x190', 'const/16 v3, 0xc8', 1),
])

# loudness enhancer target gain: 200 -> 100 mB
patch('private final applyAllEffects()V', [
    ('const/16 v4, 0xc8', 'const/16 v4, 0x64', 1),
])

# MBC makeup/post gain: 6.0 -> 2.0 dB, 3.0 -> 1.0 dB
patch('private final applyMbcSettings()V', [
    ('const/high16 v6, 0x40c00000', 'const/high16 v6, 0x40000000', 1),
    ('const/high16 v6, 0x40400000', 'const/high16 v6, 0x3f800000', 1),
])

open(p, 'w', encoding='utf-8').write(s)
print('written')
