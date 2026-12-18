p = r"D:\music player\project 1\smali_classes3\com\example\musicplayer\MainActivityKt.smali"
text = open(p, 'rb').read().decode('utf-8')
i = text.find(":goto_af1")
print("goto_af1 at:", i)
print(repr(text[i-10:i+200]))
