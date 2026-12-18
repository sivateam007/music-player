import zipfile, hashlib, sys
apk = r"D:\music player\project 1\MusicPlayer_updated.apk"
expect = "94c5d0cf67569e5c13c073bf23da149a"
z = zipfile.ZipFile(apk)
d = z.read('classes3.dex')
h = hashlib.md5(d).hexdigest()
print("classes3.dex in APK:", len(d), "bytes, md5", h)
print("matches built dex :", h == expect)
# confirm the new button code is present in the dex
needle = b"AlbumLauncher"
print("AlbumLauncher refs in dex:", d.count(needle))
needle2 = b"BookmarkIconContent"
print("BookmarkIconContent refs  :", d.count(needle2))
bad = z.testzip()
print("zip integrity:", "OK" if bad is None else bad)
z.close()
sys.exit(0 if (h == expect and d.count(needle) > 0 and bad is None) else 1)
