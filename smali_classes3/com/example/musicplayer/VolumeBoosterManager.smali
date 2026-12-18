.class public final Lcom/example/musicplayer/VolumeBoosterManager;
.super Ljava/lang/Object;
.source "VolumeBoosterManager.kt"


# annotations
.annotation runtime Lkotlin/Metadata;
    d1 = {
        "\u00008\n\u0002\u0018\u0002\n\u0002\u0010\u0000\n\u0000\n\u0002\u0018\u0002\n\u0002\u0008\u0003\n\u0002\u0018\u0002\n\u0002\u0008\u0002\n\u0002\u0018\u0002\n\u0000\n\u0002\u0010\u000b\n\u0002\u0008\u0002\n\u0002\u0010\u0007\n\u0002\u0008\t\n\u0002\u0010\u0002\n\u0002\u0008\u000f\u0008\u0007\u0018\u00002\u00020\u0001B\u000f\u0012\u0006\u0010\u0002\u001a\u00020\u0003\u00a2\u0006\u0004\u0008\u0004\u0010\u0005J\u0006\u0010\u0018\u001a\u00020\u0019J\u0008\u0010\u001a\u001a\u00020\u0019H\u0002J\u0008\u0010\u001b\u001a\u00020\u0019H\u0002J\u0006\u0010\u001c\u001a\u00020\u000cJ\u0006\u0010\u001d\u001a\u00020\u0019J\u0006\u0010\u001e\u001a\u00020\u0019J\u000e\u0010\u001f\u001a\u00020\u00192\u0006\u0010 \u001a\u00020\u000fJ\u000e\u0010!\u001a\u00020\u00192\u0006\u0010\"\u001a\u00020\u000fJ\u0006\u0010#\u001a\u00020\u000fJ\u0008\u0010$\u001a\u00020\u0019H\u0002J\u0010\u0010%\u001a\u00020\u00192\u0006\u0010&\u001a\u00020\u000fH\u0002J\u0006\u0010\'\u001a\u00020\u0019R\u000e\u0010\u0002\u001a\u00020\u0003X\u0082\u0004\u00a2\u0006\u0002\n\u0000R\u0016\u0010\u0006\u001a\n \u0008*\u0004\u0018\u00010\u00070\u0007X\u0082\u0004\u00a2\u0006\u0002\n\u0000R\u0010\u0010\t\u001a\u0004\u0018\u00010\nX\u0082\u000e\u00a2\u0006\u0002\n\u0000R\u001e\u0010\r\u001a\u00020\u000c2\u0006\u0010\u000b\u001a\u00020\u000c@BX\u0086\u000e\u00a2\u0006\u0008\n\u0000\u001a\u0004\u0008\r\u0010\u000eR\u001e\u0010\u0010\u001a\u00020\u000f2\u0006\u0010\u000b\u001a\u00020\u000f@BX\u0086\u000e\u00a2\u0006\u0008\n\u0000\u001a\u0004\u0008\u0011\u0010\u0012R\u001e\u0010\u0013\u001a\u00020\u000f2\u0006\u0010\u000b\u001a\u00020\u000f@BX\u0086\u000e\u00a2\u0006\u0008\n\u0000\u001a\u0004\u0008\u0014\u0010\u0012R\u000e\u0010\u0015\u001a\u00020\u000fX\u0082\u000e\u00a2\u0006\u0002\n\u0000R\u0011\u0010\u0016\u001a\u00020\u000c8F\u00a2\u0006\u0006\u001a\u0004\u0008\u0017\u0010\u000e\u00a8\u0006("
    }
    d2 = {
        "Lcom/example/musicplayer/VolumeBoosterManager;",
        "",
        "context",
        "Landroid/content/Context;",
        "<init>",
        "(Landroid/content/Context;)V",
        "prefs",
        "Landroid/content/SharedPreferences;",
        "kotlin.jvm.PlatformType",
        "dynamicsProcessing",
        "Landroid/media/audiofx/DynamicsProcessing;",
        "value",
        "",
        "isEnabled",
        "()Z",
        "",
        "boostPercent",
        "getBoostPercent",
        "()F",
        "boostCap",
        "getBoostCap",
        "currentGain",
        "supported",
        "getSupported",
        "initialize",
        "",
        "loadAllPrefs",
        "ensureEngine",
        "toggle",
        "enable",
        "disable",
        "setBoostPercent",
        "percent",
        "setBoostCap",
        "cap",
        "currentBoostDb",
        "applyBoost",
        "applyGain",
        "gainDb",
        "release",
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
.field public static final $stable:I = 0x8


# instance fields
.field private volatile boostCap:F

.field private volatile boostPercent:F

.field private final context:Landroid/content/Context;

.field private volatile currentGain:F

.field private dynamicsProcessing:Landroid/media/audiofx/DynamicsProcessing;

.field private volatile isEnabled:Z

.field private final prefs:Landroid/content/SharedPreferences;


# direct methods
.method static constructor <clinit>()V
    .registers 0

    return-void
.end method

.method public constructor <init>(Landroid/content/Context;)V
    .registers 4

    const-string v0, "context"

    invoke-static {p1, v0}, Lkotlin/jvm/internal/Intrinsics;->checkNotNullParameter(Ljava/lang/Object;Ljava/lang/String;)V

    .line 10
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-object p1, p0, Lcom/example/musicplayer/VolumeBoosterManager;->context:Landroid/content/Context;

    .line 12
    const-string v0, "VolumeBoosterPrefs"

    const/4 v1, 0x0

    invoke-virtual {p1, v0, v1}, Landroid/content/Context;->getSharedPreferences(Ljava/lang/String;I)Landroid/content/SharedPreferences;

    move-result-object p1

    iput-object p1, p0, Lcom/example/musicplayer/VolumeBoosterManager;->prefs:Landroid/content/SharedPreferences;

    const/high16 p1, 0x41400000    # 12.0f

    .line 22
    iput p1, p0, Lcom/example/musicplayer/VolumeBoosterManager;->boostCap:F

    return-void
.end method

.method private final applyBoost()V
    .registers 2

    .line 96
    iget-boolean v0, p0, Lcom/example/musicplayer/VolumeBoosterManager;->isEnabled:Z

    if-nez v0, :cond_9

    const/4 v0, 0x0

    .line 97
    invoke-direct {p0, v0}, Lcom/example/musicplayer/VolumeBoosterManager;->applyGain(F)V

    return-void

    .line 100
    :cond_9
    invoke-direct {p0}, Lcom/example/musicplayer/VolumeBoosterManager;->ensureEngine()V

    .line 101
    invoke-virtual {p0}, Lcom/example/musicplayer/VolumeBoosterManager;->currentBoostDb()F

    move-result v0

    invoke-direct {p0, v0}, Lcom/example/musicplayer/VolumeBoosterManager;->applyGain(F)V

    return-void
.end method

.method private final applyGain(F)V
    .registers 6

    .line 105
    const-string v0, "VolumeBooster"

    .line 0
    const-string v1, "Input gain set to "

    .line 105
    iget v2, p0, Lcom/example/musicplayer/VolumeBoosterManager;->currentGain:F

    sub-float/2addr v2, p1

    invoke-static {v2}, Ljava/lang/Math;->abs(F)F

    move-result v2

    const v3, 0x3dcccccd    # 0.1f

    cmpg-float v2, v2, v3

    if-gez v2, :cond_17

    iget-object v2, p0, Lcom/example/musicplayer/VolumeBoosterManager;->dynamicsProcessing:Landroid/media/audiofx/DynamicsProcessing;

    if-eqz v2, :cond_17

    goto :goto_1b

    .line 106
    :cond_17
    iget-object v2, p0, Lcom/example/musicplayer/VolumeBoosterManager;->dynamicsProcessing:Landroid/media/audiofx/DynamicsProcessing;

    if-nez v2, :cond_1c

    :goto_1b
    return-void

    .line 107
    :cond_1c
    iput p1, p0, Lcom/example/musicplayer/VolumeBoosterManager;->currentGain:F

    .line 109
    :try_start_1e
    invoke-virtual {v2, p1}, Landroid/media/audiofx/DynamicsProcessing;->setInputGainAllChannelsTo(F)V

    .line 110
    iget-boolean v3, p0, Lcom/example/musicplayer/VolumeBoosterManager;->isEnabled:Z

    if-eqz v3, :cond_2c

    const/4 v3, 0x0

    cmpl-float v3, p1, v3

    if-lez v3, :cond_2c

    const/4 v3, 0x1

    goto :goto_2d

    :cond_2c
    const/4 v3, 0x0

    :goto_2d
    invoke-virtual {v2, v3}, Landroid/media/audiofx/DynamicsProcessing;->setEnabled(Z)I

    .line 111
    invoke-virtual {v2}, Landroid/media/audiofx/DynamicsProcessing;->getEnabled()Z

    move-result v2

    new-instance v3, Ljava/lang/StringBuilder;

    invoke-direct {v3, v1}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v3, p1}, Ljava/lang/StringBuilder;->append(F)Ljava/lang/StringBuilder;

    move-result-object p1

    const-string v1, "dB enabled="

    invoke-virtual {p1, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p1

    invoke-virtual {p1, v2}, Ljava/lang/StringBuilder;->append(Z)Ljava/lang/StringBuilder;

    move-result-object p1

    invoke-virtual {p1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    invoke-static {v0, p1}, Landroid/util/Log;->i(Ljava/lang/String;Ljava/lang/String;)I
    :try_end_4e
    .catch Ljava/lang/Exception; {:try_start_1e .. :try_end_4e} :catch_4f

    return-void

    :catch_4f
    move-exception p1

    .line 113
    const-string v1, "Error applying gain"

    check-cast p1, Ljava/lang/Throwable;

    invoke-static {v0, v1, p1}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;Ljava/lang/Throwable;)I

    return-void
.end method

.method private final ensureEngine()V
    .registers 13

    .line 44
    const-string v1, "VolumeBooster"

    iget-object v0, p0, Lcom/example/musicplayer/VolumeBoosterManager;->dynamicsProcessing:Landroid/media/audiofx/DynamicsProcessing;

    if-eqz v0, :cond_7

    return-void

    .line 46
    :cond_7
    :try_start_7
    new-instance v2, Landroid/media/audiofx/DynamicsProcessing$Config$Builder;

    const/4 v10, 0x0

    const/4 v11, 0x1

    const/4 v3, 0x0

    const/4 v4, 0x2

    const/4 v5, 0x0

    const/4 v6, 0x0

    const/4 v7, 0x0

    const/4 v8, 0x0

    const/4 v9, 0x0

    invoke-direct/range {v2 .. v11}, Landroid/media/audiofx/DynamicsProcessing$Config$Builder;-><init>(IIZIZIZIZ)V

    .line 49
    invoke-virtual {v2}, Landroid/media/audiofx/DynamicsProcessing$Config$Builder;->build()Landroid/media/audiofx/DynamicsProcessing$Config;

    move-result-object v0

    .line 51
    new-instance v2, Landroid/media/audiofx/DynamicsProcessing$Limiter;

    const/high16 v9, -0x3f400000    # -6.0f

    const/4 v10, 0x0

    const/4 v3, 0x1

    const/4 v4, 0x1

    const/4 v5, 0x0

    const/high16 v6, 0x40a00000    # 5.0f

    const/high16 v7, 0x437a0000    # 250.0f

    const/high16 v8, 0x41000000    # 8.0f

    invoke-direct/range {v2 .. v10}, Landroid/media/audiofx/DynamicsProcessing$Limiter;-><init>(ZZIFFFFF)V

    .line 50
    invoke-virtual {v0, v2}, Landroid/media/audiofx/DynamicsProcessing$Config;->setLimiterAllChannelsTo(Landroid/media/audiofx/DynamicsProcessing$Limiter;)V

    .line 56
    new-instance v2, Landroid/media/audiofx/DynamicsProcessing;

    const/4 v3, 0x0

    invoke-direct {v2, v3, v3, v0}, Landroid/media/audiofx/DynamicsProcessing;-><init>(IILandroid/media/audiofx/DynamicsProcessing$Config;)V

    iput-object v2, p0, Lcom/example/musicplayer/VolumeBoosterManager;->dynamicsProcessing:Landroid/media/audiofx/DynamicsProcessing;

    .line 57
    const-string v0, "DynamicsProcessing created on global output session with limiter"

    invoke-static {v1, v0}, Landroid/util/Log;->i(Ljava/lang/String;Ljava/lang/String;)I
    :try_end_3a
    .catch Ljava/lang/Exception; {:try_start_7 .. :try_end_3a} :catch_3b

    return-void

    :catch_3b
    move-exception v0

    .line 59
    const-string v2, "Failed to create DynamicsProcessing"

    check-cast v0, Ljava/lang/Throwable;

    invoke-static {v1, v2, v0}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;Ljava/lang/Throwable;)I

    const/4 v0, 0x0

    .line 60
    iput-object v0, p0, Lcom/example/musicplayer/VolumeBoosterManager;->dynamicsProcessing:Landroid/media/audiofx/DynamicsProcessing;

    return-void
.end method

.method private final loadAllPrefs()V
    .registers 4

    .line 38
    iget-object v0, p0, Lcom/example/musicplayer/VolumeBoosterManager;->prefs:Landroid/content/SharedPreferences;

    const-string v1, "enabled"

    const/4 v2, 0x0

    invoke-interface {v0, v1, v2}, Landroid/content/SharedPreferences;->getBoolean(Ljava/lang/String;Z)Z

    move-result v0

    iput-boolean v0, p0, Lcom/example/musicplayer/VolumeBoosterManager;->isEnabled:Z

    .line 39
    iget-object v0, p0, Lcom/example/musicplayer/VolumeBoosterManager;->prefs:Landroid/content/SharedPreferences;

    const-string v1, "boost_percent"

    const/4 v2, 0x0

    invoke-interface {v0, v1, v2}, Landroid/content/SharedPreferences;->getFloat(Ljava/lang/String;F)F

    move-result v0

    iput v0, p0, Lcom/example/musicplayer/VolumeBoosterManager;->boostPercent:F

    .line 40
    iget-object v0, p0, Lcom/example/musicplayer/VolumeBoosterManager;->prefs:Landroid/content/SharedPreferences;

    const-string v1, "boost_cap"

    const/high16 v2, 0x41400000    # 12.0f

    invoke-interface {v0, v1, v2}, Landroid/content/SharedPreferences;->getFloat(Ljava/lang/String;F)F

    move-result v0

    iput v0, p0, Lcom/example/musicplayer/VolumeBoosterManager;->boostCap:F

    return-void
.end method


# virtual methods
.method public final currentBoostDb()F
    .registers 3

    .line 93
    iget v0, p0, Lcom/example/musicplayer/VolumeBoosterManager;->boostPercent:F

    const/4 v1, 0x0

    cmpg-float v0, v0, v1

    if-nez v0, :cond_8

    return v1

    :cond_8
    iget v0, p0, Lcom/example/musicplayer/VolumeBoosterManager;->boostCap:F

    iget v1, p0, Lcom/example/musicplayer/VolumeBoosterManager;->boostPercent:F

    mul-float/2addr v0, v1

    const/high16 v1, 0x42c80000    # 100.0f

    div-float/2addr v0, v1

    return v0
.end method

.method public final disable()V
    .registers 4

    const/4 v0, 0x0

    .line 76
    iput-boolean v0, p0, Lcom/example/musicplayer/VolumeBoosterManager;->isEnabled:Z

    .line 77
    iget-object v1, p0, Lcom/example/musicplayer/VolumeBoosterManager;->prefs:Landroid/content/SharedPreferences;

    invoke-interface {v1}, Landroid/content/SharedPreferences;->edit()Landroid/content/SharedPreferences$Editor;

    move-result-object v1

    const-string v2, "enabled"

    invoke-interface {v1, v2, v0}, Landroid/content/SharedPreferences$Editor;->putBoolean(Ljava/lang/String;Z)Landroid/content/SharedPreferences$Editor;

    move-result-object v0

    invoke-interface {v0}, Landroid/content/SharedPreferences$Editor;->apply()V

    const/4 v0, 0x0

    .line 78
    invoke-direct {p0, v0}, Lcom/example/musicplayer/VolumeBoosterManager;->applyGain(F)V

    return-void
.end method

.method public final enable()V
    .registers 4

    const/4 v0, 0x1

    .line 70
    iput-boolean v0, p0, Lcom/example/musicplayer/VolumeBoosterManager;->isEnabled:Z

    .line 71
    iget-object v1, p0, Lcom/example/musicplayer/VolumeBoosterManager;->prefs:Landroid/content/SharedPreferences;

    invoke-interface {v1}, Landroid/content/SharedPreferences;->edit()Landroid/content/SharedPreferences$Editor;

    move-result-object v1

    const-string v2, "enabled"

    invoke-interface {v1, v2, v0}, Landroid/content/SharedPreferences$Editor;->putBoolean(Ljava/lang/String;Z)Landroid/content/SharedPreferences$Editor;

    move-result-object v0

    invoke-interface {v0}, Landroid/content/SharedPreferences$Editor;->apply()V

    .line 72
    invoke-direct {p0}, Lcom/example/musicplayer/VolumeBoosterManager;->applyBoost()V

    return-void
.end method

.method public final getBoostCap()F
    .registers 2

    .line 22
    iget v0, p0, Lcom/example/musicplayer/VolumeBoosterManager;->boostCap:F

    return v0
.end method

.method public final getBoostPercent()F
    .registers 2

    .line 19
    iget v0, p0, Lcom/example/musicplayer/VolumeBoosterManager;->boostPercent:F

    return v0
.end method

.method public final getSupported()Z
    .registers 3

    .line 28
    sget v0, Landroid/os/Build$VERSION;->SDK_INT:I

    const/16 v1, 0x1c

    if-lt v0, v1, :cond_8

    const/4 v0, 0x1

    return v0

    :cond_8
    const/4 v0, 0x0

    return v0
.end method

.method public final initialize()V
    .registers 2

    .line 31
    invoke-direct {p0}, Lcom/example/musicplayer/VolumeBoosterManager;->loadAllPrefs()V

    .line 32
    iget-boolean v0, p0, Lcom/example/musicplayer/VolumeBoosterManager;->isEnabled:Z

    if-eqz v0, :cond_a

    .line 33
    invoke-direct {p0}, Lcom/example/musicplayer/VolumeBoosterManager;->applyBoost()V

    :cond_a
    return-void
.end method

.method public final isEnabled()Z
    .registers 2

    .line 16
    iget-boolean v0, p0, Lcom/example/musicplayer/VolumeBoosterManager;->isEnabled:Z

    return v0
.end method

.method public final release()V
    .registers 3

    .line 119
    :try_start_0
    iget-object v0, p0, Lcom/example/musicplayer/VolumeBoosterManager;->dynamicsProcessing:Landroid/media/audiofx/DynamicsProcessing;

    if-eqz v0, :cond_7

    invoke-virtual {v0}, Landroid/media/audiofx/DynamicsProcessing;->release()V
    :try_end_7
    .catch Ljava/lang/Exception; {:try_start_0 .. :try_end_7} :catch_7

    :catch_7
    :cond_7
    const/4 v0, 0x0

    .line 121
    iput-object v0, p0, Lcom/example/musicplayer/VolumeBoosterManager;->dynamicsProcessing:Landroid/media/audiofx/DynamicsProcessing;

    const/4 v0, 0x0

    .line 122
    iput v0, p0, Lcom/example/musicplayer/VolumeBoosterManager;->currentGain:F

    .line 123
    const-string v0, "VolumeBooster"

    const-string v1, "Released"

    invoke-static {v0, v1}, Landroid/util/Log;->i(Ljava/lang/String;Ljava/lang/String;)I

    return-void
.end method

.method public final setBoostCap(F)V
    .registers 4

    .line 88
    iput p1, p0, Lcom/example/musicplayer/VolumeBoosterManager;->boostCap:F

    .line 89
    iget-object p1, p0, Lcom/example/musicplayer/VolumeBoosterManager;->prefs:Landroid/content/SharedPreferences;

    invoke-interface {p1}, Landroid/content/SharedPreferences;->edit()Landroid/content/SharedPreferences$Editor;

    move-result-object p1

    const-string v0, "boost_cap"

    iget v1, p0, Lcom/example/musicplayer/VolumeBoosterManager;->boostCap:F

    invoke-interface {p1, v0, v1}, Landroid/content/SharedPreferences$Editor;->putFloat(Ljava/lang/String;F)Landroid/content/SharedPreferences$Editor;

    move-result-object p1

    invoke-interface {p1}, Landroid/content/SharedPreferences$Editor;->apply()V

    .line 90
    invoke-direct {p0}, Lcom/example/musicplayer/VolumeBoosterManager;->applyBoost()V

    return-void
.end method

.method public final setBoostPercent(F)V
    .registers 4

    const/4 v0, 0x0

    const/high16 v1, 0x42c80000    # 100.0f

    .line 82
    invoke-static {p1, v0, v1}, Lkotlin/ranges/RangesKt;->coerceIn(FFF)F

    move-result p1

    iput p1, p0, Lcom/example/musicplayer/VolumeBoosterManager;->boostPercent:F

    .line 83
    iget-object p1, p0, Lcom/example/musicplayer/VolumeBoosterManager;->prefs:Landroid/content/SharedPreferences;

    invoke-interface {p1}, Landroid/content/SharedPreferences;->edit()Landroid/content/SharedPreferences$Editor;

    move-result-object p1

    const-string v0, "boost_percent"

    iget v1, p0, Lcom/example/musicplayer/VolumeBoosterManager;->boostPercent:F

    invoke-interface {p1, v0, v1}, Landroid/content/SharedPreferences$Editor;->putFloat(Ljava/lang/String;F)Landroid/content/SharedPreferences$Editor;

    move-result-object p1

    invoke-interface {p1}, Landroid/content/SharedPreferences$Editor;->apply()V

    .line 84
    invoke-direct {p0}, Lcom/example/musicplayer/VolumeBoosterManager;->applyBoost()V

    return-void
.end method

.method public final toggle()Z
    .registers 2

    .line 65
    iget-boolean v0, p0, Lcom/example/musicplayer/VolumeBoosterManager;->isEnabled:Z

    if-eqz v0, :cond_8

    invoke-virtual {p0}, Lcom/example/musicplayer/VolumeBoosterManager;->disable()V

    goto :goto_b

    :cond_8
    invoke-virtual {p0}, Lcom/example/musicplayer/VolumeBoosterManager;->enable()V

    .line 66
    :goto_b
    iget-boolean v0, p0, Lcom/example/musicplayer/VolumeBoosterManager;->isEnabled:Z

    return v0
.end method
