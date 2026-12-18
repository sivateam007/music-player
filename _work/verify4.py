import zipfile, hashlib
apk = r"D:\music player\project 1\MusicPlayer_updated.apk"
z = zipfile.ZipFile(apk)
d = z.read('classes3.dex')
print("classes3.dex:", len(d), "md5", hashlib.md5(d).hexdigest())
print("AlbumLauncher refs:", d.count(b"AlbumLauncher"))
print("selected_folder_uris refs:", d.count(b"selected_folder_uris"))
print("zip:", "OK" if z.testzip() is None else "BAD")
z.close()
