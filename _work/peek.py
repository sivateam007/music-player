import io

p = r'D:\music player\project 1\smali_classes3\com\example\musicplayer\MusicViewModel.smali'
lines = open(p, encoding='utf-8-sig').readlines()
print(''.join(lines[2195:2245]))
print('=== builder usages ===')
keys = ['MediaItem$Builder', 'MediaMetadata$Builder', 'MediaItem;->build', 'MediaMetadata;->build', 'setMediaId', 'setUri', 'setMediaMetadata']
for i, l in enumerate(lines):
    if any(k in l for k in keys):
        print(i + 1, l.strip()[:170])
