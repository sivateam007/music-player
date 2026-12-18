p = r"D:\music player\project 1\smali_classes3\com\example\musicplayer\MainActivityKt.smali"
text = open(p, 'rb').read().decode('utf-8')
# find the LABEL definition (line starting with spaces + :goto_af1)
import re
for m in re.finditer(r'\n    :goto_af1\r\n', text):
    i = m.start()
    print(f"LABEL at {i}:")
    print(repr(text[i:i+300]))
    print()
