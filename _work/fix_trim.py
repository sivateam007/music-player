p = r'D:\music player\project 1\smali_classes3\com\example\musicplayer\AudioClarityManager.smali'
s = open(p, encoding='utf-8-sig').read()

start = s.index('.method private static final trimBands([S)[S')
end = s.index('.end method', start) + len('.end method')

new = '''.method private static final trimBands([S)[S
    .registers 7

    if-nez p0, :ret

    array-length v0, p0

    if-nez v0, :ret

    const/4 v1, 0x0

    const/4 v2, 0x0

    :scan
    if-ge v2, v0, :scan_done

    aget-short v3, p0, v2

    if-le v3, v1, :scan_next

    move v1, v3

    :scan_next
    add-int/lit8 v2, v2, 0x1

    goto :scan

    :scan_done
    if-lez v1, :ret

    const/4 v2, 0x0

    :loop
    if-ge v2, v0, :ret

    aget-short v3, p0, v2

    sub-int/2addr v3, v1

    const/16 v5, -0x4b0

    if-ge v3, v5, :store

    move v3, v5

    :store
    int-to-short v3, v3

    aput-short v3, p0, v2

    add-int/lit8 v2, v2, 0x1

    goto :loop

    :ret
    return-object p0
.end method'''

s = s[:start] + new + s[end:]
open(p, 'w', encoding='utf-8').write(s)
print('trimBands rewritten')
