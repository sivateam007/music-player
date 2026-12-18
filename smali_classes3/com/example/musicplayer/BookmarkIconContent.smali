.class public final Lcom/example/musicplayer/BookmarkIconContent;
.super Ljava/lang/Object;
.source "BookmarkIconContent.java"

# interfaces
.implements Lkotlin/jvm/functions/Function2;


# annotations
.annotation system Ldalvik/annotation/Signature;
    value = {
        "Ljava/lang/Object;",
        "Lkotlin/jvm/functions/Function2<",
        "Landroidx/compose/runtime/Composer;",
        "Ljava/lang/Integer;",
        "Lkotlin/Unit;",
        ">;"
    }
.end annotation


# static fields
.field public static final ALBUMS:Lcom/example/musicplayer/BookmarkIconContent;

.field public static final CLEAR:Lcom/example/musicplayer/BookmarkIconContent;

.field public static final MARK:Lcom/example/musicplayer/BookmarkIconContent;


# instance fields
.field private final kind:I


# direct methods
.method static constructor <clinit>()V
    .registers 2

    .line 10
    new-instance v0, Lcom/example/musicplayer/BookmarkIconContent;

    const/4 v1, 0x0

    invoke-direct {v0, v1}, Lcom/example/musicplayer/BookmarkIconContent;-><init>(I)V

    sput-object v0, Lcom/example/musicplayer/BookmarkIconContent;->MARK:Lcom/example/musicplayer/BookmarkIconContent;

    .line 11
    new-instance v0, Lcom/example/musicplayer/BookmarkIconContent;

    const/4 v1, 0x1

    invoke-direct {v0, v1}, Lcom/example/musicplayer/BookmarkIconContent;-><init>(I)V

    sput-object v0, Lcom/example/musicplayer/BookmarkIconContent;->CLEAR:Lcom/example/musicplayer/BookmarkIconContent;

    .line 12
    new-instance v0, Lcom/example/musicplayer/BookmarkIconContent;

    const/4 v1, 0x2

    invoke-direct {v0, v1}, Lcom/example/musicplayer/BookmarkIconContent;-><init>(I)V

    sput-object v0, Lcom/example/musicplayer/BookmarkIconContent;->ALBUMS:Lcom/example/musicplayer/BookmarkIconContent;

    return-void
.end method

.method private constructor <init>(I)V
    .registers 2

    .line 16
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 17
    iput p1, p0, Lcom/example/musicplayer/BookmarkIconContent;->kind:I

    return-void
.end method


# virtual methods
.method public bridge synthetic invoke(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;
    .registers 3

    .line 8
    check-cast p1, Landroidx/compose/runtime/Composer;

    check-cast p2, Ljava/lang/Integer;

    invoke-virtual {p0, p1, p2}, Lcom/example/musicplayer/BookmarkIconContent;->invoke(Landroidx/compose/runtime/Composer;Ljava/lang/Integer;)Lkotlin/Unit;

    move-result-object p1

    return-object p1
.end method

.method public invoke(Landroidx/compose/runtime/Composer;Ljava/lang/Integer;)Lkotlin/Unit;
    .registers 4

    .line 22
    invoke-virtual {p2}, Ljava/lang/Integer;->intValue()I

    move-result p2

    iget v0, p0, Lcom/example/musicplayer/BookmarkIconContent;->kind:I

    invoke-static {p1, p2, v0}, Lcom/example/musicplayer/BookmarkUi;->render(Landroidx/compose/runtime/Composer;II)V

    .line 23
    sget-object p1, Lkotlin/Unit;->INSTANCE:Lkotlin/Unit;

    return-object p1
.end method
