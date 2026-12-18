.class public final Lcom/example/musicplayer/AlbumOverlay$Track;
.super Ljava/lang/Object;
.source "AlbumOverlay.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lcom/example/musicplayer/AlbumOverlay;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x19
    name = "Track"
.end annotation


# instance fields
.field album:Ljava/lang/String;

.field albumId:J

.field artist:Ljava/lang/String;

.field duration:J

.field folder:Ljava/lang/String;

.field id:J

.field title:Ljava/lang/String;

.field trackNo:I

.field uri:Landroid/net/Uri;


# direct methods
.method public constructor <init>()V
    .registers 1

    .line 107
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method
