.class final Lcom/google/common/base/Internal;
.super Ljava/lang/Object;
.source "Internal.java"


# annotations
.annotation runtime Lcom/google/common/base/ElementTypesAreNonnullByDefault;
.end annotation


# direct methods
.method private constructor <init>()V
    .registers 1

    .line 52
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method

.method static toNanosSaturated(Ljava/time/Duration;)J
    .registers 3
    .annotation system Ldalvik/annotation/MethodParameters;
        accessFlags = {
            0x0
        }
        names = {
            "duration"
        }
    .end annotation

    .line 46
    :try_start_0
    invoke-virtual {p0}, Ljava/time/Duration;->toNanos()J

    move-result-wide v0
    :try_end_4
    .catch Ljava/lang/ArithmeticException; {:try_start_0 .. :try_end_4} :catch_5

    return-wide v0

    .line 48
    :catch_5
    invoke-virtual {p0}, Ljava/time/Duration;->isNegative()Z

    move-result p0

    if-eqz p0, :cond_e

    const-wide/high16 v0, -0x8000000000000000L

    goto :goto_13

    :cond_e
    const-wide v0, 0x7fffffffffffffffL

    :goto_13
    return-wide v0
.end method
