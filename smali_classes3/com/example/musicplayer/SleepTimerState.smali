.class public final Lcom/example/musicplayer/SleepTimerState;
.super Ljava/lang/Object;
.source "MusicService.kt"


# annotations
.annotation runtime Lkotlin/Metadata;
    d1 = {
        "\u0000$\n\u0002\u0018\u0002\n\u0002\u0010\u0000\n\u0000\n\u0002\u0010\u000b\n\u0000\n\u0002\u0010\t\n\u0002\u0008\u000f\n\u0002\u0010\u0008\n\u0000\n\u0002\u0010\u000e\n\u0000\u0008\u0087\u0008\u0018\u00002\u00020\u0001B%\u0012\u0008\u0008\u0002\u0010\u0002\u001a\u00020\u0003\u0012\u0008\u0008\u0002\u0010\u0004\u001a\u00020\u0005\u0012\u0008\u0008\u0002\u0010\u0006\u001a\u00020\u0005\u00a2\u0006\u0004\u0008\u0007\u0010\u0008J\t\u0010\u000e\u001a\u00020\u0003H\u00c6\u0003J\t\u0010\u000f\u001a\u00020\u0005H\u00c6\u0003J\t\u0010\u0010\u001a\u00020\u0005H\u00c6\u0003J\'\u0010\u0011\u001a\u00020\u00002\u0008\u0008\u0002\u0010\u0002\u001a\u00020\u00032\u0008\u0008\u0002\u0010\u0004\u001a\u00020\u00052\u0008\u0008\u0002\u0010\u0006\u001a\u00020\u0005H\u00c6\u0001J\u0013\u0010\u0012\u001a\u00020\u00032\u0008\u0010\u0013\u001a\u0004\u0018\u00010\u0001H\u00d6\u0003J\t\u0010\u0014\u001a\u00020\u0015H\u00d6\u0001J\t\u0010\u0016\u001a\u00020\u0017H\u00d6\u0001R\u0011\u0010\u0002\u001a\u00020\u0003\u00a2\u0006\u0008\n\u0000\u001a\u0004\u0008\t\u0010\nR\u0011\u0010\u0004\u001a\u00020\u0005\u00a2\u0006\u0008\n\u0000\u001a\u0004\u0008\u000b\u0010\u000cR\u0011\u0010\u0006\u001a\u00020\u0005\u00a2\u0006\u0008\n\u0000\u001a\u0004\u0008\r\u0010\u000c\u00a8\u0006\u0018"
    }
    d2 = {
        "Lcom/example/musicplayer/SleepTimerState;",
        "",
        "enabled",
        "",
        "endTimeMs",
        "",
        "remainingMs",
        "<init>",
        "(ZJJ)V",
        "getEnabled",
        "()Z",
        "getEndTimeMs",
        "()J",
        "getRemainingMs",
        "component1",
        "component2",
        "component3",
        "copy",
        "equals",
        "other",
        "hashCode",
        "",
        "toString",
        "",
        "app"
    }
    k = 0x1
    mv = {
        0x2,
        0x2,
        0x0
    }
    xi = 0x30
.end annotation


# static fields
.field public static final $stable:I


# instance fields
.field private final enabled:Z

.field private final endTimeMs:J

.field private final remainingMs:J


# direct methods
.method static constructor <clinit>()V
    .registers 0

    return-void
.end method

.method public constructor <init>()V
    .registers 9

    const/4 v6, 0x7

    const/4 v7, 0x0

    const/4 v1, 0x0

    const-wide/16 v2, 0x0

    const-wide/16 v4, 0x0

    move-object v0, p0

    invoke-direct/range {v0 .. v7}, Lcom/example/musicplayer/SleepTimerState;-><init>(ZJJILkotlin/jvm/internal/DefaultConstructorMarker;)V

    return-void
.end method

.method public constructor <init>(ZJJ)V
    .registers 6

    .line 25
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 26
    iput-boolean p1, p0, Lcom/example/musicplayer/SleepTimerState;->enabled:Z

    .line 27
    iput-wide p2, p0, Lcom/example/musicplayer/SleepTimerState;->endTimeMs:J

    .line 28
    iput-wide p4, p0, Lcom/example/musicplayer/SleepTimerState;->remainingMs:J

    return-void
.end method

.method public synthetic constructor <init>(ZJJILkotlin/jvm/internal/DefaultConstructorMarker;)V
    .registers 10

    and-int/lit8 p7, p6, 0x1

    if-eqz p7, :cond_5

    const/4 p1, 0x0

    :cond_5
    and-int/lit8 p7, p6, 0x2

    const-wide/16 v0, 0x0

    if-eqz p7, :cond_c

    move-wide p2, v0

    :cond_c
    and-int/lit8 p6, p6, 0x4

    if-eqz p6, :cond_12

    move-wide p6, v0

    goto :goto_13

    :cond_12
    move-wide p6, p4

    :goto_13
    move-wide p4, p2

    move-object p2, p0

    move p3, p1

    .line 25
    invoke-direct/range {p2 .. p7}, Lcom/example/musicplayer/SleepTimerState;-><init>(ZJJ)V

    return-void
.end method

.method public static synthetic copy$default(Lcom/example/musicplayer/SleepTimerState;ZJJILjava/lang/Object;)Lcom/example/musicplayer/SleepTimerState;
    .registers 8

    and-int/lit8 p7, p6, 0x1

    if-eqz p7, :cond_6

    iget-boolean p1, p0, Lcom/example/musicplayer/SleepTimerState;->enabled:Z

    :cond_6
    and-int/lit8 p7, p6, 0x2

    if-eqz p7, :cond_c

    iget-wide p2, p0, Lcom/example/musicplayer/SleepTimerState;->endTimeMs:J

    :cond_c
    and-int/lit8 p6, p6, 0x4

    if-eqz p6, :cond_12

    iget-wide p4, p0, Lcom/example/musicplayer/SleepTimerState;->remainingMs:J

    :cond_12
    move-wide p6, p4

    move-wide p4, p2

    move-object p2, p0

    move p3, p1

    invoke-virtual/range {p2 .. p7}, Lcom/example/musicplayer/SleepTimerState;->copy(ZJJ)Lcom/example/musicplayer/SleepTimerState;

    move-result-object p0

    return-object p0
.end method


# virtual methods
.method public final component1()Z
    .registers 2

    iget-boolean v0, p0, Lcom/example/musicplayer/SleepTimerState;->enabled:Z

    return v0
.end method

.method public final component2()J
    .registers 3

    iget-wide v0, p0, Lcom/example/musicplayer/SleepTimerState;->endTimeMs:J

    return-wide v0
.end method

.method public final component3()J
    .registers 3

    iget-wide v0, p0, Lcom/example/musicplayer/SleepTimerState;->remainingMs:J

    return-wide v0
.end method

.method public final copy(ZJJ)Lcom/example/musicplayer/SleepTimerState;
    .registers 12

    new-instance v0, Lcom/example/musicplayer/SleepTimerState;

    move v1, p1

    move-wide v2, p2

    move-wide v4, p4

    invoke-direct/range {v0 .. v5}, Lcom/example/musicplayer/SleepTimerState;-><init>(ZJJ)V

    return-object v0
.end method

.method public equals(Ljava/lang/Object;)Z
    .registers 9

    const/4 v0, 0x1

    if-ne p0, p1, :cond_4

    return v0

    :cond_4
    instance-of v1, p1, Lcom/example/musicplayer/SleepTimerState;

    const/4 v2, 0x0

    if-nez v1, :cond_a

    return v2

    :cond_a
    check-cast p1, Lcom/example/musicplayer/SleepTimerState;

    iget-boolean v1, p0, Lcom/example/musicplayer/SleepTimerState;->enabled:Z

    iget-boolean v3, p1, Lcom/example/musicplayer/SleepTimerState;->enabled:Z

    if-eq v1, v3, :cond_13

    return v2

    :cond_13
    iget-wide v3, p0, Lcom/example/musicplayer/SleepTimerState;->endTimeMs:J

    iget-wide v5, p1, Lcom/example/musicplayer/SleepTimerState;->endTimeMs:J

    cmp-long v1, v3, v5

    if-eqz v1, :cond_1c

    return v2

    :cond_1c
    iget-wide v3, p0, Lcom/example/musicplayer/SleepTimerState;->remainingMs:J

    iget-wide v5, p1, Lcom/example/musicplayer/SleepTimerState;->remainingMs:J

    cmp-long p1, v3, v5

    if-eqz p1, :cond_25

    return v2

    :cond_25
    return v0
.end method

.method public final getEnabled()Z
    .registers 2

    .line 26
    iget-boolean v0, p0, Lcom/example/musicplayer/SleepTimerState;->enabled:Z

    return v0
.end method

.method public final getEndTimeMs()J
    .registers 3

    .line 27
    iget-wide v0, p0, Lcom/example/musicplayer/SleepTimerState;->endTimeMs:J

    return-wide v0
.end method

.method public final getRemainingMs()J
    .registers 3

    .line 28
    iget-wide v0, p0, Lcom/example/musicplayer/SleepTimerState;->remainingMs:J

    return-wide v0
.end method

.method public hashCode()I
    .registers 4

    iget-boolean v0, p0, Lcom/example/musicplayer/SleepTimerState;->enabled:Z

    invoke-static {v0}, Ljava/lang/Boolean;->hashCode(Z)I

    move-result v0

    mul-int/lit8 v0, v0, 0x1f

    iget-wide v1, p0, Lcom/example/musicplayer/SleepTimerState;->endTimeMs:J

    invoke-static {v1, v2}, Ljava/lang/Long;->hashCode(J)I

    move-result v1

    add-int/2addr v0, v1

    mul-int/lit8 v0, v0, 0x1f

    iget-wide v1, p0, Lcom/example/musicplayer/SleepTimerState;->remainingMs:J

    invoke-static {v1, v2}, Ljava/lang/Long;->hashCode(J)I

    move-result v1

    add-int/2addr v0, v1

    return v0
.end method

.method public toString()Ljava/lang/String;
    .registers 8

    iget-boolean v0, p0, Lcom/example/musicplayer/SleepTimerState;->enabled:Z

    iget-wide v1, p0, Lcom/example/musicplayer/SleepTimerState;->endTimeMs:J

    iget-wide v3, p0, Lcom/example/musicplayer/SleepTimerState;->remainingMs:J

    new-instance v5, Ljava/lang/StringBuilder;

    const-string v6, "SleepTimerState(enabled="

    invoke-direct {v5, v6}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v5, v0}, Ljava/lang/StringBuilder;->append(Z)Ljava/lang/StringBuilder;

    move-result-object v0

    const-string v5, ", endTimeMs="

    invoke-virtual {v0, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0, v1, v2}, Ljava/lang/StringBuilder;->append(J)Ljava/lang/StringBuilder;

    move-result-object v0

    const-string v1, ", remainingMs="

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0, v3, v4}, Ljava/lang/StringBuilder;->append(J)Ljava/lang/StringBuilder;

    move-result-object v0

    const-string v1, ")"

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    return-object v0
.end method
