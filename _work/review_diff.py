import difflib

pairs = [
    ('_work/decoded/smali_classes3/com/example/musicplayer/AudioClarityManager.smali',
     'smali_classes3/com/example/musicplayer/AudioClarityManager.smali'),
    ('_work/decoded/smali_classes3/com/example/musicplayer/MainActivityKt.smali',
     'smali_classes3/com/example/musicplayer/MainActivityKt.smali'),
    ('_work/decoded/smali_classes3/com/example/musicplayer/MusicViewModel.smali',
     'smali_classes3/com/example/musicplayer/MusicViewModel.smali'),
    ('_work/decoded/smali_classes3/com/example/musicplayer/MusicApplication.smali',
     'smali_classes3/com/example/musicplayer/MusicApplication.smali'),
]

for orig, new in pairs:
    a = open(orig, encoding='utf-8-sig').read().splitlines()
    b = open(new, encoding='utf-8-sig').read().splitlines()
    d = list(difflib.unified_diff(a, b, fromfile=orig, tofile=new, lineterm='', n=2))
    print('=' * 100)
    print(new, '- hunks:', sum(1 for line in d if line.startswith('@@')))
    for line in d:
        print(line)
