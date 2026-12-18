.class public final synthetic Lcom/example/musicplayer/MusicViewModel$$ExternalSyntheticLambda7;
.super Ljava/lang/Object;
.source "D8$$SyntheticClass"

# interfaces
.implements Ljava/util/Comparator;


# direct methods
.method public synthetic constructor <init>()V
    .registers 1

    .line 0
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public final compare(Ljava/lang/Object;Ljava/lang/Object;)I
    .registers 3

    .line 0
    check-cast p1, Lcom/example/musicplayer/Song;

    check-cast p2, Lcom/example/musicplayer/Song;

    invoke-static {p1, p2}, Lcom/example/musicplayer/MusicViewModel;->sortComparator$lambda$7(Lcom/example/musicplayer/Song;Lcom/example/musicplayer/Song;)I

    move-result p1

    return p1
.end method
