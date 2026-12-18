import zlib, struct, hashlib, sys
p = r"D:\music player\project 1\_work\classes3_final.dex"
d = open(p,'rb').read()
print("size:", len(d))
print("magic:", d[:8])
assert d[:4] == b'dex\n' and d[7] == 0, "bad magic"
checksum = struct.unpack('<I', d[8:12])[0]
calc = zlib.adler32(d[12:]) & 0xFFFFFFFF
print("header checksum:", hex(checksum), "calculated:", hex(calc), "MATCH" if checksum==calc else "*** MISMATCH ***")
sig = d[12:32]
calc_sig = hashlib.sha1(d[32:]).digest()
print("sha1 sig:", "MATCH" if sig==calc_sig else "*** MISMATCH ***")
file_size = struct.unpack('<I', d[32:36])[0]
print("header file_size:", file_size, "actual:", len(d), "MATCH" if file_size==len(d) else "*** MISMATCH ***")
ok = (checksum==calc) and (sig==calc_sig) and (file_size==len(d))
print("VALID" if ok else "INVALID")
sys.exit(0 if ok else 1)
