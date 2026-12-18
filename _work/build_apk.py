import zipfile, hashlib, shutil, os

base = r'D:\music player\Music.apk'
newdex = r'D:\music player\project 1\_work\classes3_final.dex'
out = r'D:\music player\project 1\_work\unsigned.apk'

replacement = open(newdex, 'rb').read()
print('new classes3.dex', len(replacement), hashlib.md5(replacement).hexdigest())

src = zipfile.ZipFile(base, 'r')
with zipfile.ZipFile(out, 'w') as dst:
    for info in src.infolist():
        data = src.read(info.filename)
        zi = zipfile.ZipInfo(info.filename, date_time=info.date_time)
        zi.compress_type = info.compress_type
        zi.external_attr = info.external_attr
        zi.internal_attr = info.internal_attr
        zi.create_system = info.create_system
        zi.comment = info.comment
        if info.filename == 'classes3.dex':
            data = replacement
        dst.writestr(zi, data)
    dst.comment = src.comment
src.close()

print('written', out, os.path.getsize(out))
z = zipfile.ZipFile(out)
bad = z.testzip()
print('testzip:', bad)
d = z.read('classes3.dex')
print('written classes3.dex', len(d), hashlib.md5(d).hexdigest())
print('entries', len(z.infolist()))
print('arsc method', z.getinfo('resources.arsc').compress_type)
print('manifest method', z.getinfo('AndroidManifest.xml').compress_type)
