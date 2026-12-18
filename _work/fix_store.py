p = r'newsmali\com\example\musicplayer\BookmarkStore.smali'
s = open(p, encoding='utf-8').read()

start = s.index('.method public static final init(Landroid/content/Context;)V')
end = s.index('.end method', start) + len('.end method')
new = '''.method public static final init(Landroid/content/Context;)V
    .registers 7

    sget-object v0, Lcom/example/musicplayer/BookmarkStore;->prefs:Landroid/content/SharedPreferences;

    if-eqz v0, :done

    invoke-virtual {p0}, Landroid/content/Context;->getApplicationContext()Landroid/content/Context;

    move-result-object v0

    sput-object v0, Lcom/example/musicplayer/BookmarkStore;->appContext:Landroid/content/Context;

    const-string v1, "MusicPrefs"

    const/4 v2, 0x0

    invoke-virtual {p0, v1, v2}, Landroid/content/Context;->getSharedPreferences(Ljava/lang/String;I)Landroid/content/SharedPreferences;

    move-result-object v1

    sput-object v1, Lcom/example/musicplayer/BookmarkStore;->prefs:Landroid/content/SharedPreferences;

    invoke-static {}, Ljava/util/Collections;->emptySet()Ljava/util/Set;

    move-result-object v2

    const-string v3, "bookmarked_song_ids"

    invoke-interface {v1, v3, v2}, Landroid/content/SharedPreferences;->getStringSet(Ljava/lang/String;Ljava/util/Set;)Ljava/util/Set;

    move-result-object v2

    new-instance v3, Ljava/util/HashSet;

    invoke-direct {v3, v2}, Ljava/util/HashSet;-><init>(Ljava/util/Collection;)V

    const/4 v2, 0x0

    const/4 v4, 0x1

    const/4 v5, 0x0

    invoke-static {v3, v2, v4, v5}, Landroidx/compose/runtime/SnapshotStateKt;->mutableStateOf$default(Ljava/lang/Object;Landroidx/compose/runtime/SnapshotMutationPolicy;ILjava/lang/Object;)Landroidx/compose/runtime/MutableState;

    move-result-object v2

    sput-object v2, Lcom/example/musicplayer/BookmarkStore;->state:Landroidx/compose/runtime/MutableState;

    :done
    return-void
.end method'''
s = s[:start] + new + s[end:]
open(p, 'w', encoding='utf-8').write(s)
print('init rewritten, len', len(s))
