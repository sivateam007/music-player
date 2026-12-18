.class public abstract Landroidx/media3/effect/DrawableOverlay;
.super Landroidx/media3/effect/BitmapOverlay;
.source "DrawableOverlay.java"


# instance fields
.field private lastBitmap:Landroid/graphics/Bitmap;

.field private lastDrawable:Landroid/graphics/drawable/Drawable;


# direct methods
.method public constructor <init>()V
    .registers 1

    .line 35
    invoke-direct {p0}, Landroidx/media3/effect/BitmapOverlay;-><init>()V

    return-void
.end method

.method public static createStaticDrawableOverlay(Landroid/graphics/drawable/Drawable;Landroidx/media3/effect/OverlaySettings;)Landroidx/media3/effect/DrawableOverlay;
    .registers 3

    .line 82
    new-instance v0, Landroidx/media3/effect/DrawableOverlay$1;

    invoke-direct {v0, p0, p1}, Landroidx/media3/effect/DrawableOverlay$1;-><init>(Landroid/graphics/drawable/Drawable;Landroidx/media3/effect/OverlaySettings;)V

    return-object v0
.end method


# virtual methods
.method public getBitmap(J)Landroid/graphics/Bitmap;
    .registers 4

    .line 51
    invoke-virtual {p0, p1, p2}, Landroidx/media3/effect/DrawableOverlay;->getDrawable(J)Landroid/graphics/drawable/Drawable;

    move-result-object p1

    .line 54
    iget-object p2, p0, Landroidx/media3/effect/DrawableOverlay;->lastDrawable:Landroid/graphics/drawable/Drawable;

    invoke-virtual {p1, p2}, Ljava/lang/Object;->equals(Ljava/lang/Object;)Z

    move-result p2

    if-nez p2, :cond_52

    .line 55
    iput-object p1, p0, Landroidx/media3/effect/DrawableOverlay;->lastDrawable:Landroid/graphics/drawable/Drawable;

    .line 56
    iget-object p1, p0, Landroidx/media3/effect/DrawableOverlay;->lastBitmap:Landroid/graphics/Bitmap;

    if-eqz p1, :cond_2c

    .line 57
    invoke-virtual {p1}, Landroid/graphics/Bitmap;->getWidth()I

    move-result p1

    iget-object p2, p0, Landroidx/media3/effect/DrawableOverlay;->lastDrawable:Landroid/graphics/drawable/Drawable;

    invoke-virtual {p2}, Landroid/graphics/drawable/Drawable;->getIntrinsicWidth()I

    move-result p2

    if-ne p1, p2, :cond_2c

    iget-object p1, p0, Landroidx/media3/effect/DrawableOverlay;->lastBitmap:Landroid/graphics/Bitmap;

    .line 58
    invoke-virtual {p1}, Landroid/graphics/Bitmap;->getHeight()I

    move-result p1

    iget-object p2, p0, Landroidx/media3/effect/DrawableOverlay;->lastDrawable:Landroid/graphics/drawable/Drawable;

    invoke-virtual {p2}, Landroid/graphics/drawable/Drawable;->getIntrinsicHeight()I

    move-result p2

    if-eq p1, p2, :cond_40

    .line 59
    :cond_2c
    iget-object p1, p0, Landroidx/media3/effect/DrawableOverlay;->lastDrawable:Landroid/graphics/drawable/Drawable;

    .line 61
    invoke-virtual {p1}, Landroid/graphics/drawable/Drawable;->getIntrinsicWidth()I

    move-result p1

    iget-object p2, p0, Landroidx/media3/effect/DrawableOverlay;->lastDrawable:Landroid/graphics/drawable/Drawable;

    .line 62
    invoke-virtual {p2}, Landroid/graphics/drawable/Drawable;->getIntrinsicHeight()I

    move-result p2

    sget-object v0, Landroid/graphics/Bitmap$Config;->ARGB_8888:Landroid/graphics/Bitmap$Config;

    .line 60
    invoke-static {p1, p2, v0}, Landroid/graphics/Bitmap;->createBitmap(IILandroid/graphics/Bitmap$Config;)Landroid/graphics/Bitmap;

    move-result-object p1

    iput-object p1, p0, Landroidx/media3/effect/DrawableOverlay;->lastBitmap:Landroid/graphics/Bitmap;

    .line 65
    :cond_40
    new-instance p1, Landroid/graphics/Canvas;

    iget-object p2, p0, Landroidx/media3/effect/DrawableOverlay;->lastBitmap:Landroid/graphics/Bitmap;

    invoke-direct {p1, p2}, Landroid/graphics/Canvas;-><init>(Landroid/graphics/Bitmap;)V

    const/4 p2, 0x0

    .line 66
    sget-object v0, Landroid/graphics/PorterDuff$Mode;->CLEAR:Landroid/graphics/PorterDuff$Mode;

    invoke-virtual {p1, p2, v0}, Landroid/graphics/Canvas;->drawColor(ILandroid/graphics/PorterDuff$Mode;)V

    .line 67
    iget-object p2, p0, Landroidx/media3/effect/DrawableOverlay;->lastDrawable:Landroid/graphics/drawable/Drawable;

    invoke-virtual {p2, p1}, Landroid/graphics/drawable/Drawable;->draw(Landroid/graphics/Canvas;)V

    .line 69
    :cond_52
    iget-object p1, p0, Landroidx/media3/effect/DrawableOverlay;->lastBitmap:Landroid/graphics/Bitmap;

    invoke-static {p1}, Landroidx/media3/common/util/Assertions;->checkNotNull(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object p1

    check-cast p1, Landroid/graphics/Bitmap;

    return-object p1
.end method

.method public abstract getDrawable(J)Landroid/graphics/drawable/Drawable;
.end method
