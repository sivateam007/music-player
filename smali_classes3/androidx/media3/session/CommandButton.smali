.class public final Landroidx/media3/session/CommandButton;
.super Ljava/lang/Object;
.source "CommandButton.java"


# annotations
.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Landroidx/media3/session/CommandButton$Builder;,
        Landroidx/media3/session/CommandButton$Slot;,
        Landroidx/media3/session/CommandButton$Icon;
    }
.end annotation


# static fields
.field private static final FIELD_DISPLAY_NAME:Ljava/lang/String;

.field private static final FIELD_ENABLED:Ljava/lang/String;

.field private static final FIELD_EXTRAS:Ljava/lang/String;

.field private static final FIELD_ICON:Ljava/lang/String;

.field private static final FIELD_ICON_RES_ID:Ljava/lang/String;

.field private static final FIELD_ICON_URI:Ljava/lang/String;

.field private static final FIELD_PLAYER_COMMAND:Ljava/lang/String;

.field private static final FIELD_SESSION_COMMAND:Ljava/lang/String;

.field private static final FIELD_SLOTS:Ljava/lang/String;

.field public static final ICON_ALBUM:I = 0xe019

.field public static final ICON_ARTIST:I = 0xe01a

.field public static final ICON_BLOCK:I = 0xe14b

.field public static final ICON_BOOKMARK_FILLED:I = 0xfe866

.field public static final ICON_BOOKMARK_UNFILLED:I = 0xe866

.field public static final ICON_CHECK_CIRCLE_FILLED:I = 0xfe86c

.field public static final ICON_CHECK_CIRCLE_UNFILLED:I = 0xe86c

.field public static final ICON_CLOSED_CAPTIONS:I = 0xe01c

.field public static final ICON_CLOSED_CAPTIONS_OFF:I = 0xf1dc

.field public static final ICON_FAST_FORWARD:I = 0xe01f

.field public static final ICON_FEED:I = 0xe0e5

.field public static final ICON_FLAG_FILLED:I = 0xfe153

.field public static final ICON_FLAG_UNFILLED:I = 0xe153

.field public static final ICON_HEART_FILLED:I = 0xfe87d

.field public static final ICON_HEART_UNFILLED:I = 0xe87d

.field public static final ICON_MINUS:I = 0xe15b

.field public static final ICON_MINUS_CIRCLE_FILLED:I = 0xfe148

.field public static final ICON_MINUS_CIRCLE_UNFILLED:I = 0xfe149

.field public static final ICON_NEXT:I = 0xe044

.field public static final ICON_PAUSE:I = 0xe034

.field public static final ICON_PLAY:I = 0xe037

.field public static final ICON_PLAYBACK_SPEED:I = 0xe068

.field public static final ICON_PLAYBACK_SPEED_0_5:I = 0xf4e2

.field public static final ICON_PLAYBACK_SPEED_0_8:I = 0xff4e2

.field public static final ICON_PLAYBACK_SPEED_1_0:I = 0xefcd

.field public static final ICON_PLAYBACK_SPEED_1_2:I = 0xf4e1

.field public static final ICON_PLAYBACK_SPEED_1_5:I = 0xf4e0

.field public static final ICON_PLAYBACK_SPEED_1_8:I = 0xff4e0

.field public static final ICON_PLAYBACK_SPEED_2_0:I = 0xf4eb

.field public static final ICON_PLAYLIST_ADD:I = 0xe03b

.field public static final ICON_PLAYLIST_REMOVE:I = 0xeb80

.field public static final ICON_PLUS:I = 0xe145

.field public static final ICON_PLUS_CIRCLE_FILLED:I = 0xfe147

.field public static final ICON_PLUS_CIRCLE_UNFILLED:I = 0xe147

.field public static final ICON_PREVIOUS:I = 0xe045

.field public static final ICON_QUALITY:I = 0xe429

.field public static final ICON_QUEUE_ADD:I = 0xe05c

.field public static final ICON_QUEUE_NEXT:I = 0xe066

.field public static final ICON_QUEUE_REMOVE:I = 0xe067

.field public static final ICON_RADIO:I = 0xe51e

.field public static final ICON_REPEAT_ALL:I = 0xe040

.field public static final ICON_REPEAT_OFF:I = 0xfe040

.field public static final ICON_REPEAT_ONE:I = 0xe041

.field public static final ICON_REWIND:I = 0xe020

.field public static final ICON_SETTINGS:I = 0xe8b8

.field public static final ICON_SHARE:I = 0xe80d

.field public static final ICON_SHUFFLE_OFF:I = 0xfe044

.field public static final ICON_SHUFFLE_ON:I = 0xe043

.field public static final ICON_SHUFFLE_STAR:I = 0xfe043

.field public static final ICON_SIGNAL:I = 0xf048

.field public static final ICON_SKIP_BACK:I = 0xe042

.field public static final ICON_SKIP_BACK_10:I = 0xe059

.field public static final ICON_SKIP_BACK_15:I = 0xfe059

.field public static final ICON_SKIP_BACK_30:I = 0xe05a

.field public static final ICON_SKIP_BACK_5:I = 0xe05b

.field public static final ICON_SKIP_FORWARD:I = 0xf6f4

.field public static final ICON_SKIP_FORWARD_10:I = 0xe056

.field public static final ICON_SKIP_FORWARD_15:I = 0xfe056

.field public static final ICON_SKIP_FORWARD_30:I = 0xe057

.field public static final ICON_SKIP_FORWARD_5:I = 0xe058

.field public static final ICON_STAR_FILLED:I = 0xfe838

.field public static final ICON_STAR_UNFILLED:I = 0xe838

.field public static final ICON_STOP:I = 0xe047

.field public static final ICON_SUBTITLES:I = 0xe048

.field public static final ICON_SUBTITLES_OFF:I = 0xef72

.field public static final ICON_SYNC:I = 0xe627

.field public static final ICON_THUMB_DOWN_FILLED:I = 0xfe8db

.field public static final ICON_THUMB_DOWN_UNFILLED:I = 0xe8db

.field public static final ICON_THUMB_UP_FILLED:I = 0xfe8dc

.field public static final ICON_THUMB_UP_UNFILLED:I = 0xe8dc

.field public static final ICON_UNDEFINED:I = 0x0

.field public static final ICON_VOLUME_DOWN:I = 0xe04d

.field public static final ICON_VOLUME_OFF:I = 0xe04f

.field public static final ICON_VOLUME_UP:I = 0xe050

.field public static final SLOT_BACK:I = 0x2

.field public static final SLOT_BACK_SECONDARY:I = 0x4

.field public static final SLOT_CENTRAL:I = 0x1

.field public static final SLOT_FORWARD:I = 0x3

.field public static final SLOT_FORWARD_SECONDARY:I = 0x5

.field public static final SLOT_OVERFLOW:I = 0x6


# instance fields
.field public final displayName:Ljava/lang/CharSequence;

.field public final extras:Landroid/os/Bundle;

.field public final icon:I

.field public final iconResId:I

.field public final iconUri:Landroid/net/Uri;

.field public final isEnabled:Z

.field public final playerCommand:I

.field public final sessionCommand:Landroidx/media3/session/SessionCommand;

.field public final slots:Lcom/google/common/primitives/ImmutableIntArray;


# direct methods
.method static constructor <clinit>()V
    .registers 1

    const/4 v0, 0x0

    .line 877
    invoke-static {v0}, Landroidx/media3/common/util/Util;->intToStringMaxRadix(I)Ljava/lang/String;

    move-result-object v0

    sput-object v0, Landroidx/media3/session/CommandButton;->FIELD_SESSION_COMMAND:Ljava/lang/String;

    const/4 v0, 0x1

    .line 878
    invoke-static {v0}, Landroidx/media3/common/util/Util;->intToStringMaxRadix(I)Ljava/lang/String;

    move-result-object v0

    sput-object v0, Landroidx/media3/session/CommandButton;->FIELD_PLAYER_COMMAND:Ljava/lang/String;

    const/4 v0, 0x2

    .line 879
    invoke-static {v0}, Landroidx/media3/common/util/Util;->intToStringMaxRadix(I)Ljava/lang/String;

    move-result-object v0

    sput-object v0, Landroidx/media3/session/CommandButton;->FIELD_ICON_RES_ID:Ljava/lang/String;

    const/4 v0, 0x3

    .line 880
    invoke-static {v0}, Landroidx/media3/common/util/Util;->intToStringMaxRadix(I)Ljava/lang/String;

    move-result-object v0

    sput-object v0, Landroidx/media3/session/CommandButton;->FIELD_DISPLAY_NAME:Ljava/lang/String;

    const/4 v0, 0x4

    .line 881
    invoke-static {v0}, Landroidx/media3/common/util/Util;->intToStringMaxRadix(I)Ljava/lang/String;

    move-result-object v0

    sput-object v0, Landroidx/media3/session/CommandButton;->FIELD_EXTRAS:Ljava/lang/String;

    const/4 v0, 0x5

    .line 882
    invoke-static {v0}, Landroidx/media3/common/util/Util;->intToStringMaxRadix(I)Ljava/lang/String;

    move-result-object v0

    sput-object v0, Landroidx/media3/session/CommandButton;->FIELD_ENABLED:Ljava/lang/String;

    const/4 v0, 0x6

    .line 883
    invoke-static {v0}, Landroidx/media3/common/util/Util;->intToStringMaxRadix(I)Ljava/lang/String;

    move-result-object v0

    sput-object v0, Landroidx/media3/session/CommandButton;->FIELD_ICON_URI:Ljava/lang/String;

    const/4 v0, 0x7

    .line 884
    invoke-static {v0}, Landroidx/media3/common/util/Util;->intToStringMaxRadix(I)Ljava/lang/String;

    move-result-object v0

    sput-object v0, Landroidx/media3/session/CommandButton;->FIELD_ICON:Ljava/lang/String;

    const/16 v0, 0x8

    .line 885
    invoke-static {v0}, Landroidx/media3/common/util/Util;->intToStringMaxRadix(I)Ljava/lang/String;

    move-result-object v0

    sput-object v0, Landroidx/media3/session/CommandButton;->FIELD_SLOTS:Ljava/lang/String;

    return-void
.end method

.method private constructor <init>(Landroidx/media3/session/SessionCommand;IIILandroid/net/Uri;Ljava/lang/CharSequence;Landroid/os/Bundle;ZLcom/google/common/primitives/ImmutableIntArray;)V
    .registers 10

    .line 782
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 783
    iput-object p1, p0, Landroidx/media3/session/CommandButton;->sessionCommand:Landroidx/media3/session/SessionCommand;

    .line 784
    iput p2, p0, Landroidx/media3/session/CommandButton;->playerCommand:I

    .line 785
    iput p3, p0, Landroidx/media3/session/CommandButton;->icon:I

    .line 786
    iput p4, p0, Landroidx/media3/session/CommandButton;->iconResId:I

    .line 787
    iput-object p5, p0, Landroidx/media3/session/CommandButton;->iconUri:Landroid/net/Uri;

    .line 788
    iput-object p6, p0, Landroidx/media3/session/CommandButton;->displayName:Ljava/lang/CharSequence;

    .line 789
    new-instance p1, Landroid/os/Bundle;

    invoke-direct {p1, p7}, Landroid/os/Bundle;-><init>(Landroid/os/Bundle;)V

    iput-object p1, p0, Landroidx/media3/session/CommandButton;->extras:Landroid/os/Bundle;

    .line 790
    iput-boolean p8, p0, Landroidx/media3/session/CommandButton;->isEnabled:Z

    .line 791
    iput-object p9, p0, Landroidx/media3/session/CommandButton;->slots:Lcom/google/common/primitives/ImmutableIntArray;

    return-void
.end method

.method synthetic constructor <init>(Landroidx/media3/session/SessionCommand;IIILandroid/net/Uri;Ljava/lang/CharSequence;Landroid/os/Bundle;ZLcom/google/common/primitives/ImmutableIntArray;Landroidx/media3/session/CommandButton$1;)V
    .registers 11

    .line 51
    invoke-direct/range {p0 .. p9}, Landroidx/media3/session/CommandButton;-><init>(Landroidx/media3/session/SessionCommand;IIILandroid/net/Uri;Ljava/lang/CharSequence;Landroid/os/Bundle;ZLcom/google/common/primitives/ImmutableIntArray;)V

    return-void
.end method

.method static copyWithUnavailableButtonsDisabled(Ljava/util/List;Landroidx/media3/session/SessionCommands;Landroidx/media3/common/Player$Commands;)Lcom/google/common/collect/ImmutableList;
    .registers 8
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/util/List<",
            "Landroidx/media3/session/CommandButton;",
            ">;",
            "Landroidx/media3/session/SessionCommands;",
            "Landroidx/media3/common/Player$Commands;",
            ")",
            "Lcom/google/common/collect/ImmutableList<",
            "Landroidx/media3/session/CommandButton;",
            ">;"
        }
    .end annotation

    .line 849
    new-instance v0, Lcom/google/common/collect/ImmutableList$Builder;

    invoke-direct {v0}, Lcom/google/common/collect/ImmutableList$Builder;-><init>()V

    const/4 v1, 0x0

    move v2, v1

    .line 850
    :goto_7
    invoke-interface {p0}, Ljava/util/List;->size()I

    move-result v3

    if-ge v2, v3, :cond_27

    .line 851
    invoke-interface {p0, v2}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object v3

    check-cast v3, Landroidx/media3/session/CommandButton;

    .line 852
    invoke-static {v3, p1, p2}, Landroidx/media3/session/CommandButton;->isButtonCommandAvailable(Landroidx/media3/session/CommandButton;Landroidx/media3/session/SessionCommands;Landroidx/media3/common/Player$Commands;)Z

    move-result v4

    if-eqz v4, :cond_1d

    .line 853
    invoke-virtual {v0, v3}, Lcom/google/common/collect/ImmutableList$Builder;->add(Ljava/lang/Object;)Lcom/google/common/collect/ImmutableList$Builder;

    goto :goto_24

    .line 855
    :cond_1d
    invoke-virtual {v3, v1}, Landroidx/media3/session/CommandButton;->copyWithIsEnabled(Z)Landroidx/media3/session/CommandButton;

    move-result-object v3

    invoke-virtual {v0, v3}, Lcom/google/common/collect/ImmutableList$Builder;->add(Ljava/lang/Object;)Lcom/google/common/collect/ImmutableList$Builder;

    :goto_24
    add-int/lit8 v2, v2, 0x1

    goto :goto_7

    .line 858
    :cond_27
    invoke-virtual {v0}, Lcom/google/common/collect/ImmutableList$Builder;->build()Lcom/google/common/collect/ImmutableList;

    move-result-object p0

    return-object p0
.end method

.method public static fromBundle(Landroid/os/Bundle;)Landroidx/media3/session/CommandButton;
    .registers 2
    .annotation runtime Ljava/lang/Deprecated;
    .end annotation

    const/4 v0, 0x4

    .line 926
    invoke-static {p0, v0}, Landroidx/media3/session/CommandButton;->fromBundle(Landroid/os/Bundle;I)Landroidx/media3/session/CommandButton;

    move-result-object p0

    return-object p0
.end method

.method public static fromBundle(Landroid/os/Bundle;I)Landroidx/media3/session/CommandButton;
    .registers 13

    .line 932
    sget-object v0, Landroidx/media3/session/CommandButton;->FIELD_SESSION_COMMAND:Ljava/lang/String;

    invoke-virtual {p0, v0}, Landroid/os/Bundle;->getBundle(Ljava/lang/String;)Landroid/os/Bundle;

    move-result-object v0

    if-nez v0, :cond_a

    const/4 v0, 0x0

    goto :goto_e

    .line 935
    :cond_a
    invoke-static {v0}, Landroidx/media3/session/SessionCommand;->fromBundle(Landroid/os/Bundle;)Landroidx/media3/session/SessionCommand;

    move-result-object v0

    .line 937
    :goto_e
    sget-object v1, Landroidx/media3/session/CommandButton;->FIELD_PLAYER_COMMAND:Ljava/lang/String;

    const/4 v2, -0x1

    .line 938
    invoke-virtual {p0, v1, v2}, Landroid/os/Bundle;->getInt(Ljava/lang/String;I)I

    move-result v1

    .line 939
    sget-object v3, Landroidx/media3/session/CommandButton;->FIELD_ICON_RES_ID:Ljava/lang/String;

    const/4 v4, 0x0

    invoke-virtual {p0, v3, v4}, Landroid/os/Bundle;->getInt(Ljava/lang/String;I)I

    move-result v3

    .line 940
    sget-object v5, Landroidx/media3/session/CommandButton;->FIELD_DISPLAY_NAME:Ljava/lang/String;

    const-string v6, ""

    invoke-virtual {p0, v5, v6}, Landroid/os/Bundle;->getCharSequence(Ljava/lang/String;Ljava/lang/CharSequence;)Ljava/lang/CharSequence;

    move-result-object v5

    .line 941
    sget-object v6, Landroidx/media3/session/CommandButton;->FIELD_EXTRAS:Ljava/lang/String;

    invoke-virtual {p0, v6}, Landroid/os/Bundle;->getBundle(Ljava/lang/String;)Landroid/os/Bundle;

    move-result-object v6

    const/4 v7, 0x3

    const/4 v8, 0x1

    if-lt p1, v7, :cond_39

    .line 944
    sget-object p1, Landroidx/media3/session/CommandButton;->FIELD_ENABLED:Ljava/lang/String;

    .line 945
    invoke-virtual {p0, p1, v8}, Landroid/os/Bundle;->getBoolean(Ljava/lang/String;Z)Z

    move-result p1

    if-eqz p1, :cond_37

    goto :goto_39

    :cond_37
    move p1, v4

    goto :goto_3a

    :cond_39
    :goto_39
    move p1, v8

    .line 946
    :goto_3a
    sget-object v7, Landroidx/media3/session/CommandButton;->FIELD_ICON_URI:Ljava/lang/String;

    invoke-virtual {p0, v7}, Landroid/os/Bundle;->getParcelable(Ljava/lang/String;)Landroid/os/Parcelable;

    move-result-object v7

    check-cast v7, Landroid/net/Uri;

    .line 947
    sget-object v9, Landroidx/media3/session/CommandButton;->FIELD_ICON:Ljava/lang/String;

    invoke-virtual {p0, v9, v4}, Landroid/os/Bundle;->getInt(Ljava/lang/String;I)I

    move-result v9

    .line 950
    sget-object v10, Landroidx/media3/session/CommandButton;->FIELD_SLOTS:Ljava/lang/String;

    invoke-virtual {p0, v10}, Landroid/os/Bundle;->getIntArray(Ljava/lang/String;)[I

    move-result-object p0

    .line 951
    new-instance v10, Landroidx/media3/session/CommandButton$Builder;

    invoke-direct {v10, v9, v3}, Landroidx/media3/session/CommandButton$Builder;-><init>(II)V

    if-eqz v0, :cond_58

    .line 953
    invoke-virtual {v10, v0}, Landroidx/media3/session/CommandButton$Builder;->setSessionCommand(Landroidx/media3/session/SessionCommand;)Landroidx/media3/session/CommandButton$Builder;

    :cond_58
    if-eq v1, v2, :cond_5d

    .line 956
    invoke-virtual {v10, v1}, Landroidx/media3/session/CommandButton$Builder;->setPlayerCommand(I)Landroidx/media3/session/CommandButton$Builder;

    :cond_5d
    if-eqz v7, :cond_7a

    .line 959
    invoke-virtual {v7}, Landroid/net/Uri;->getScheme()Ljava/lang/String;

    move-result-object v0

    const-string v1, "content"

    invoke-static {v0, v1}, Lcom/google/common/base/Objects;->equal(Ljava/lang/Object;Ljava/lang/Object;)Z

    move-result v0

    if-nez v0, :cond_77

    .line 960
    invoke-virtual {v7}, Landroid/net/Uri;->getScheme()Ljava/lang/String;

    move-result-object v0

    const-string v1, "android.resource"

    invoke-static {v0, v1}, Lcom/google/common/base/Objects;->equal(Ljava/lang/Object;Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_7a

    .line 961
    :cond_77
    invoke-virtual {v10, v7}, Landroidx/media3/session/CommandButton$Builder;->setIconUri(Landroid/net/Uri;)Landroidx/media3/session/CommandButton$Builder;

    .line 964
    :cond_7a
    invoke-virtual {v10, v5}, Landroidx/media3/session/CommandButton$Builder;->setDisplayName(Ljava/lang/CharSequence;)Landroidx/media3/session/CommandButton$Builder;

    move-result-object v0

    if-nez v6, :cond_82

    .line 965
    sget-object v6, Landroid/os/Bundle;->EMPTY:Landroid/os/Bundle;

    :cond_82
    invoke-virtual {v0, v6}, Landroidx/media3/session/CommandButton$Builder;->setExtras(Landroid/os/Bundle;)Landroidx/media3/session/CommandButton$Builder;

    move-result-object v0

    .line 966
    invoke-virtual {v0, p1}, Landroidx/media3/session/CommandButton$Builder;->setEnabled(Z)Landroidx/media3/session/CommandButton$Builder;

    move-result-object p1

    if-nez p0, :cond_91

    .line 967
    new-array p0, v8, [I

    const/4 v0, 0x6

    aput v0, p0, v4

    :cond_91
    invoke-virtual {p1, p0}, Landroidx/media3/session/CommandButton$Builder;->setSlots([I)Landroidx/media3/session/CommandButton$Builder;

    move-result-object p0

    .line 968
    invoke-virtual {p0}, Landroidx/media3/session/CommandButton$Builder;->build()Landroidx/media3/session/CommandButton;

    move-result-object p0

    return-object p0
.end method

.method public static getDefaultSlot(II)I
    .registers 4

    const/4 v0, 0x1

    if-eq p0, v0, :cond_71

    const v1, 0xe037

    if-eq p1, v1, :cond_71

    const v1, 0xe034

    if-ne p1, v1, :cond_e

    goto :goto_71

    :cond_e
    const/16 v0, 0xb

    if-eq p0, v0, :cond_6f

    const/4 v0, 0x7

    if-eq p0, v0, :cond_6f

    const/4 v0, 0x6

    if-eq p0, v0, :cond_6f

    const v1, 0xe045

    if-eq p1, v1, :cond_6f

    const v1, 0xe020

    if-eq p1, v1, :cond_6f

    const v1, 0xe042

    if-eq p1, v1, :cond_6f

    const v1, 0xe05b

    if-eq p1, v1, :cond_6f

    const v1, 0xe059

    if-eq p1, v1, :cond_6f

    const v1, 0xfe059

    if-eq p1, v1, :cond_6f

    const v1, 0xe05a

    if-ne p1, v1, :cond_3c

    goto :goto_6f

    :cond_3c
    const/16 v1, 0xc

    if-eq p0, v1, :cond_6d

    const/16 v1, 0x9

    if-eq p0, v1, :cond_6d

    const/16 v1, 0x8

    if-eq p0, v1, :cond_6d

    const p0, 0xe044

    if-eq p1, p0, :cond_6d

    const p0, 0xe01f

    if-eq p1, p0, :cond_6d

    const p0, 0xf6f4

    if-eq p1, p0, :cond_6d

    const p0, 0xe058

    if-eq p1, p0, :cond_6d

    const p0, 0xe056

    if-eq p1, p0, :cond_6d

    const p0, 0xfe056

    if-eq p1, p0, :cond_6d

    const p0, 0xe057

    if-ne p1, p0, :cond_6c

    goto :goto_6d

    :cond_6c
    return v0

    :cond_6d
    :goto_6d
    const/4 p0, 0x3

    return p0

    :cond_6f
    :goto_6f
    const/4 p0, 0x2

    return p0

    :cond_71
    :goto_71
    return v0
.end method

.method public static getIconResIdForIconConstant(I)I
    .registers 1

    sparse-switch p0, :sswitch_data_e0

    const/4 p0, 0x0

    return p0

    .line 1084
    :sswitch_5
    sget p0, Landroidx/media3/session/R$drawable;->media3_icon_playback_speed_0_8:I

    return p0

    .line 1092
    :sswitch_8
    sget p0, Landroidx/media3/session/R$drawable;->media3_icon_playback_speed_1_8:I

    return p0

    .line 1040
    :sswitch_b
    sget p0, Landroidx/media3/session/R$drawable;->media3_icon_thumb_up_filled:I

    return p0

    .line 1044
    :sswitch_e
    sget p0, Landroidx/media3/session/R$drawable;->media3_icon_thumb_down_filled:I

    return p0

    .line 1028
    :sswitch_11
    sget p0, Landroidx/media3/session/R$drawable;->media3_icon_heart_filled:I

    return p0

    .line 1076
    :sswitch_14
    sget p0, Landroidx/media3/session/R$drawable;->media3_icon_check_circle_filled:I

    return p0

    .line 1036
    :sswitch_17
    sget p0, Landroidx/media3/session/R$drawable;->media3_icon_bookmark_filled:I

    return p0

    .line 1032
    :sswitch_1a
    sget p0, Landroidx/media3/session/R$drawable;->media3_icon_star_filled:I

    return p0

    .line 1048
    :sswitch_1d
    sget p0, Landroidx/media3/session/R$drawable;->media3_icon_flag_filled:I

    return p0

    .line 1074
    :sswitch_20
    sget p0, Landroidx/media3/session/R$drawable;->media3_icon_minus_circle_unfilled:I

    return p0

    .line 1072
    :sswitch_23
    sget p0, Landroidx/media3/session/R$drawable;->media3_icon_minus_circle_filled:I

    return p0

    .line 1068
    :sswitch_26
    sget p0, Landroidx/media3/session/R$drawable;->media3_icon_plus_circle_filled:I

    return p0

    .line 1008
    :sswitch_29
    sget p0, Landroidx/media3/session/R$drawable;->media3_icon_skip_back_15:I

    return p0

    .line 998
    :sswitch_2c
    sget p0, Landroidx/media3/session/R$drawable;->media3_icon_skip_forward_15:I

    return p0

    .line 1024
    :sswitch_2f
    sget p0, Landroidx/media3/session/R$drawable;->media3_icon_shuffle_off:I

    return p0

    .line 1026
    :sswitch_32
    sget p0, Landroidx/media3/session/R$drawable;->media3_icon_shuffle_star:I

    return p0

    .line 1020
    :sswitch_35
    sget p0, Landroidx/media3/session/R$drawable;->media3_icon_repeat_off:I

    return p0

    .line 992
    :sswitch_38
    sget p0, Landroidx/media3/session/R$drawable;->media3_icon_skip_forward:I

    return p0

    .line 1094
    :sswitch_3b
    sget p0, Landroidx/media3/session/R$drawable;->media3_icon_playback_speed_2_0:I

    return p0

    .line 1082
    :sswitch_3e
    sget p0, Landroidx/media3/session/R$drawable;->media3_icon_playback_speed_0_5:I

    return p0

    .line 1088
    :sswitch_41
    sget p0, Landroidx/media3/session/R$drawable;->media3_icon_playback_speed_1_2:I

    return p0

    .line 1090
    :sswitch_44
    sget p0, Landroidx/media3/session/R$drawable;->media3_icon_playback_speed_1_5:I

    return p0

    .line 1106
    :sswitch_47
    sget p0, Landroidx/media3/session/R$drawable;->media3_icon_closed_captions_off:I

    return p0

    .line 1124
    :sswitch_4a
    sget p0, Landroidx/media3/session/R$drawable;->media3_icon_signal:I

    return p0

    .line 1086
    :sswitch_4d
    sget p0, Landroidx/media3/session/R$drawable;->media3_icon_playback_speed_1_0:I

    return p0

    .line 1102
    :sswitch_50
    sget p0, Landroidx/media3/session/R$drawable;->media3_icon_subtitles_off:I

    return p0

    .line 1058
    :sswitch_53
    sget p0, Landroidx/media3/session/R$drawable;->media3_icon_playlist_remove:I

    return p0

    .line 1042
    :sswitch_56
    sget p0, Landroidx/media3/session/R$drawable;->media3_icon_thumb_up_unfilled:I

    return p0

    .line 1046
    :sswitch_59
    sget p0, Landroidx/media3/session/R$drawable;->media3_icon_thumb_down_unfilled:I

    return p0

    .line 1096
    :sswitch_5c
    sget p0, Landroidx/media3/session/R$drawable;->media3_icon_settings:I

    return p0

    .line 1030
    :sswitch_5f
    sget p0, Landroidx/media3/session/R$drawable;->media3_icon_heart_unfilled:I

    return p0

    .line 1078
    :sswitch_62
    sget p0, Landroidx/media3/session/R$drawable;->media3_icon_check_circle_unfilled:I

    return p0

    .line 1038
    :sswitch_65
    sget p0, Landroidx/media3/session/R$drawable;->media3_icon_bookmark_unfilled:I

    return p0

    .line 1034
    :sswitch_68
    sget p0, Landroidx/media3/session/R$drawable;->media3_icon_star_unfilled:I

    return p0

    .line 1110
    :sswitch_6b
    sget p0, Landroidx/media3/session/R$drawable;->media3_icon_share:I

    return p0

    .line 1108
    :sswitch_6e
    sget p0, Landroidx/media3/session/R$drawable;->media3_icon_sync:I

    return p0

    .line 1122
    :sswitch_71
    sget p0, Landroidx/media3/session/R$drawable;->media3_icon_radio:I

    return p0

    .line 1098
    :sswitch_74
    sget p0, Landroidx/media3/session/R$drawable;->media3_icon_quality:I

    return p0

    .line 1054
    :sswitch_77
    sget p0, Landroidx/media3/session/R$drawable;->media3_icon_minus:I

    return p0

    .line 1050
    :sswitch_7a
    sget p0, Landroidx/media3/session/R$drawable;->media3_icon_flag_unfilled:I

    return p0

    .line 1066
    :sswitch_7d
    sget p0, Landroidx/media3/session/R$drawable;->media3_icon_block:I

    return p0

    .line 1070
    :sswitch_80
    sget p0, Landroidx/media3/session/R$drawable;->media3_icon_plus_circle_unfilled:I

    return p0

    .line 1052
    :sswitch_83
    sget p0, Landroidx/media3/session/R$drawable;->media3_icon_plus:I

    return p0

    .line 1126
    :sswitch_86
    sget p0, Landroidx/media3/session/R$drawable;->media3_icon_feed:I

    return p0

    .line 1080
    :sswitch_89
    sget p0, Landroidx/media3/session/R$drawable;->media3_icon_playback_speed:I

    return p0

    .line 1064
    :sswitch_8c
    sget p0, Landroidx/media3/session/R$drawable;->media3_icon_queue_remove:I

    return p0

    .line 1062
    :sswitch_8f
    sget p0, Landroidx/media3/session/R$drawable;->media3_icon_queue_next:I

    return p0

    .line 1060
    :sswitch_92
    sget p0, Landroidx/media3/session/R$drawable;->media3_icon_queue_add:I

    return p0

    .line 1004
    :sswitch_95
    sget p0, Landroidx/media3/session/R$drawable;->media3_icon_skip_back_5:I

    return p0

    .line 1010
    :sswitch_98
    sget p0, Landroidx/media3/session/R$drawable;->media3_icon_skip_back_30:I

    return p0

    .line 1006
    :sswitch_9b
    sget p0, Landroidx/media3/session/R$drawable;->media3_icon_skip_back_10:I

    return p0

    .line 994
    :sswitch_9e
    sget p0, Landroidx/media3/session/R$drawable;->media3_icon_skip_forward_5:I

    return p0

    .line 1000
    :sswitch_a1
    sget p0, Landroidx/media3/session/R$drawable;->media3_icon_skip_forward_30:I

    return p0

    .line 996
    :sswitch_a4
    sget p0, Landroidx/media3/session/R$drawable;->media3_icon_skip_forward_10:I

    return p0

    .line 1112
    :sswitch_a7
    sget p0, Landroidx/media3/session/R$drawable;->media3_icon_volume_up:I

    return p0

    .line 1116
    :sswitch_aa
    sget p0, Landroidx/media3/session/R$drawable;->media3_icon_volume_off:I

    return p0

    .line 1114
    :sswitch_ad
    sget p0, Landroidx/media3/session/R$drawable;->media3_icon_volume_down:I

    return p0

    .line 1100
    :sswitch_b0
    sget p0, Landroidx/media3/session/R$drawable;->media3_icon_subtitles:I

    return p0

    .line 986
    :sswitch_b3
    sget p0, Landroidx/media3/session/R$drawable;->media3_icon_stop:I

    return p0

    .line 990
    :sswitch_b6
    sget p0, Landroidx/media3/session/R$drawable;->media3_icon_previous:I

    return p0

    .line 988
    :sswitch_b9
    sget p0, Landroidx/media3/session/R$drawable;->media3_icon_next:I

    return p0

    .line 1022
    :sswitch_bc
    sget p0, Landroidx/media3/session/R$drawable;->media3_icon_shuffle_on:I

    return p0

    .line 1002
    :sswitch_bf
    sget p0, Landroidx/media3/session/R$drawable;->media3_icon_skip_back:I

    return p0

    .line 1018
    :sswitch_c2
    sget p0, Landroidx/media3/session/R$drawable;->media3_icon_repeat_one:I

    return p0

    .line 1016
    :sswitch_c5
    sget p0, Landroidx/media3/session/R$drawable;->media3_icon_repeat_all:I

    return p0

    .line 1056
    :sswitch_c8
    sget p0, Landroidx/media3/session/R$drawable;->media3_icon_playlist_add:I

    return p0

    .line 982
    :sswitch_cb
    sget p0, Landroidx/media3/session/R$drawable;->media3_icon_play:I

    return p0

    .line 984
    :sswitch_ce
    sget p0, Landroidx/media3/session/R$drawable;->media3_icon_pause:I

    return p0

    .line 1014
    :sswitch_d1
    sget p0, Landroidx/media3/session/R$drawable;->media3_icon_rewind:I

    return p0

    .line 1012
    :sswitch_d4
    sget p0, Landroidx/media3/session/R$drawable;->media3_icon_fast_forward:I

    return p0

    .line 1104
    :sswitch_d7
    sget p0, Landroidx/media3/session/R$drawable;->media3_icon_closed_captions:I

    return p0

    .line 1118
    :sswitch_da
    sget p0, Landroidx/media3/session/R$drawable;->media3_icon_artist:I

    return p0

    .line 1120
    :sswitch_dd
    sget p0, Landroidx/media3/session/R$drawable;->media3_icon_album:I

    return p0

    :sswitch_data_e0
    .sparse-switch
        0xe019 -> :sswitch_dd
        0xe01a -> :sswitch_da
        0xe01c -> :sswitch_d7
        0xe01f -> :sswitch_d4
        0xe020 -> :sswitch_d1
        0xe034 -> :sswitch_ce
        0xe037 -> :sswitch_cb
        0xe03b -> :sswitch_c8
        0xe040 -> :sswitch_c5
        0xe041 -> :sswitch_c2
        0xe042 -> :sswitch_bf
        0xe043 -> :sswitch_bc
        0xe044 -> :sswitch_b9
        0xe045 -> :sswitch_b6
        0xe047 -> :sswitch_b3
        0xe048 -> :sswitch_b0
        0xe04d -> :sswitch_ad
        0xe04f -> :sswitch_aa
        0xe050 -> :sswitch_a7
        0xe056 -> :sswitch_a4
        0xe057 -> :sswitch_a1
        0xe058 -> :sswitch_9e
        0xe059 -> :sswitch_9b
        0xe05a -> :sswitch_98
        0xe05b -> :sswitch_95
        0xe05c -> :sswitch_92
        0xe066 -> :sswitch_8f
        0xe067 -> :sswitch_8c
        0xe068 -> :sswitch_89
        0xe0e5 -> :sswitch_86
        0xe145 -> :sswitch_83
        0xe147 -> :sswitch_80
        0xe14b -> :sswitch_7d
        0xe153 -> :sswitch_7a
        0xe15b -> :sswitch_77
        0xe429 -> :sswitch_74
        0xe51e -> :sswitch_71
        0xe627 -> :sswitch_6e
        0xe80d -> :sswitch_6b
        0xe838 -> :sswitch_68
        0xe866 -> :sswitch_65
        0xe86c -> :sswitch_62
        0xe87d -> :sswitch_5f
        0xe8b8 -> :sswitch_5c
        0xe8db -> :sswitch_59
        0xe8dc -> :sswitch_56
        0xeb80 -> :sswitch_53
        0xef72 -> :sswitch_50
        0xefcd -> :sswitch_4d
        0xf048 -> :sswitch_4a
        0xf1dc -> :sswitch_47
        0xf4e0 -> :sswitch_44
        0xf4e1 -> :sswitch_41
        0xf4e2 -> :sswitch_3e
        0xf4eb -> :sswitch_3b
        0xf6f4 -> :sswitch_38
        0xfe040 -> :sswitch_35
        0xfe043 -> :sswitch_32
        0xfe044 -> :sswitch_2f
        0xfe056 -> :sswitch_2c
        0xfe059 -> :sswitch_29
        0xfe147 -> :sswitch_26
        0xfe148 -> :sswitch_23
        0xfe149 -> :sswitch_20
        0xfe153 -> :sswitch_1d
        0xfe838 -> :sswitch_1a
        0xfe866 -> :sswitch_17
        0xfe86c -> :sswitch_14
        0xfe87d -> :sswitch_11
        0xfe8db -> :sswitch_e
        0xfe8dc -> :sswitch_b
        0xff4e0 -> :sswitch_8
        0xff4e2 -> :sswitch_5
    .end sparse-switch
.end method

.method static isButtonCommandAvailable(Landroidx/media3/session/CommandButton;Landroidx/media3/session/SessionCommands;Landroidx/media3/common/Player$Commands;)Z
    .registers 4

    .line 872
    iget-object v0, p0, Landroidx/media3/session/CommandButton;->sessionCommand:Landroidx/media3/session/SessionCommand;

    if-eqz v0, :cond_a

    invoke-virtual {p1, v0}, Landroidx/media3/session/SessionCommands;->contains(Landroidx/media3/session/SessionCommand;)Z

    move-result p1

    if-nez p1, :cond_15

    :cond_a
    iget p0, p0, Landroidx/media3/session/CommandButton;->playerCommand:I

    const/4 p1, -0x1

    if-eq p0, p1, :cond_17

    .line 874
    invoke-virtual {p2, p0}, Landroidx/media3/common/Player$Commands;->contains(I)Z

    move-result p0

    if-eqz p0, :cond_17

    :cond_15
    const/4 p0, 0x1

    return p0

    :cond_17
    const/4 p0, 0x0

    return p0
.end method


# virtual methods
.method copyWithIsEnabled(Z)Landroidx/media3/session/CommandButton;
    .registers 13
    .annotation runtime Lcom/google/errorprone/annotations/CheckReturnValue;
    .end annotation

    .line 800
    iget-boolean v0, p0, Landroidx/media3/session/CommandButton;->isEnabled:Z

    if-ne v0, p1, :cond_5

    return-object p0

    .line 803
    :cond_5
    new-instance v1, Landroidx/media3/session/CommandButton;

    iget-object v2, p0, Landroidx/media3/session/CommandButton;->sessionCommand:Landroidx/media3/session/SessionCommand;

    iget v3, p0, Landroidx/media3/session/CommandButton;->playerCommand:I

    iget v4, p0, Landroidx/media3/session/CommandButton;->icon:I

    iget v5, p0, Landroidx/media3/session/CommandButton;->iconResId:I

    iget-object v6, p0, Landroidx/media3/session/CommandButton;->iconUri:Landroid/net/Uri;

    iget-object v7, p0, Landroidx/media3/session/CommandButton;->displayName:Ljava/lang/CharSequence;

    new-instance v8, Landroid/os/Bundle;

    iget-object v0, p0, Landroidx/media3/session/CommandButton;->extras:Landroid/os/Bundle;

    invoke-direct {v8, v0}, Landroid/os/Bundle;-><init>(Landroid/os/Bundle;)V

    iget-object v10, p0, Landroidx/media3/session/CommandButton;->slots:Lcom/google/common/primitives/ImmutableIntArray;

    move v9, p1

    invoke-direct/range {v1 .. v10}, Landroidx/media3/session/CommandButton;-><init>(Landroidx/media3/session/SessionCommand;IIILandroid/net/Uri;Ljava/lang/CharSequence;Landroid/os/Bundle;ZLcom/google/common/primitives/ImmutableIntArray;)V

    return-object v1
.end method

.method public equals(Ljava/lang/Object;)Z
    .registers 6

    const/4 v0, 0x1

    if-ne p0, p1, :cond_4

    return v0

    .line 821
    :cond_4
    instance-of v1, p1, Landroidx/media3/session/CommandButton;

    const/4 v2, 0x0

    if-nez v1, :cond_a

    return v2

    .line 824
    :cond_a
    check-cast p1, Landroidx/media3/session/CommandButton;

    .line 825
    iget-object v1, p0, Landroidx/media3/session/CommandButton;->sessionCommand:Landroidx/media3/session/SessionCommand;

    iget-object v3, p1, Landroidx/media3/session/CommandButton;->sessionCommand:Landroidx/media3/session/SessionCommand;

    invoke-static {v1, v3}, Lcom/google/common/base/Objects;->equal(Ljava/lang/Object;Ljava/lang/Object;)Z

    move-result v1

    if-eqz v1, :cond_4d

    iget v1, p0, Landroidx/media3/session/CommandButton;->playerCommand:I

    iget v3, p1, Landroidx/media3/session/CommandButton;->playerCommand:I

    if-ne v1, v3, :cond_4d

    iget v1, p0, Landroidx/media3/session/CommandButton;->icon:I

    iget v3, p1, Landroidx/media3/session/CommandButton;->icon:I

    if-ne v1, v3, :cond_4d

    iget v1, p0, Landroidx/media3/session/CommandButton;->iconResId:I

    iget v3, p1, Landroidx/media3/session/CommandButton;->iconResId:I

    if-ne v1, v3, :cond_4d

    iget-object v1, p0, Landroidx/media3/session/CommandButton;->iconUri:Landroid/net/Uri;

    iget-object v3, p1, Landroidx/media3/session/CommandButton;->iconUri:Landroid/net/Uri;

    .line 829
    invoke-static {v1, v3}, Lcom/google/common/base/Objects;->equal(Ljava/lang/Object;Ljava/lang/Object;)Z

    move-result v1

    if-eqz v1, :cond_4d

    iget-object v1, p0, Landroidx/media3/session/CommandButton;->displayName:Ljava/lang/CharSequence;

    iget-object v3, p1, Landroidx/media3/session/CommandButton;->displayName:Ljava/lang/CharSequence;

    .line 830
    invoke-static {v1, v3}, Landroid/text/TextUtils;->equals(Ljava/lang/CharSequence;Ljava/lang/CharSequence;)Z

    move-result v1

    if-eqz v1, :cond_4d

    iget-boolean v1, p0, Landroidx/media3/session/CommandButton;->isEnabled:Z

    iget-boolean v3, p1, Landroidx/media3/session/CommandButton;->isEnabled:Z

    if-ne v1, v3, :cond_4d

    iget-object v1, p0, Landroidx/media3/session/CommandButton;->slots:Lcom/google/common/primitives/ImmutableIntArray;

    iget-object p1, p1, Landroidx/media3/session/CommandButton;->slots:Lcom/google/common/primitives/ImmutableIntArray;

    .line 832
    invoke-virtual {v1, p1}, Lcom/google/common/primitives/ImmutableIntArray;->equals(Ljava/lang/Object;)Z

    move-result p1

    if-eqz p1, :cond_4d

    return v0

    :cond_4d
    return v2
.end method

.method public hashCode()I
    .registers 9

    .line 837
    iget-object v0, p0, Landroidx/media3/session/CommandButton;->sessionCommand:Landroidx/media3/session/SessionCommand;

    iget v1, p0, Landroidx/media3/session/CommandButton;->playerCommand:I

    .line 838
    invoke-static {v1}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v1

    iget v2, p0, Landroidx/media3/session/CommandButton;->icon:I

    invoke-static {v2}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v2

    iget v3, p0, Landroidx/media3/session/CommandButton;->iconResId:I

    invoke-static {v3}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v3

    iget-object v4, p0, Landroidx/media3/session/CommandButton;->displayName:Ljava/lang/CharSequence;

    iget-boolean v5, p0, Landroidx/media3/session/CommandButton;->isEnabled:Z

    invoke-static {v5}, Ljava/lang/Boolean;->valueOf(Z)Ljava/lang/Boolean;

    move-result-object v5

    iget-object v6, p0, Landroidx/media3/session/CommandButton;->iconUri:Landroid/net/Uri;

    iget-object v7, p0, Landroidx/media3/session/CommandButton;->slots:Lcom/google/common/primitives/ImmutableIntArray;

    filled-new-array/range {v0 .. v7}, [Ljava/lang/Object;

    move-result-object v0

    .line 837
    invoke-static {v0}, Lcom/google/common/base/Objects;->hashCode([Ljava/lang/Object;)I

    move-result v0

    return v0
.end method

.method public toBundle()Landroid/os/Bundle;
    .registers 4

    .line 889
    new-instance v0, Landroid/os/Bundle;

    invoke-direct {v0}, Landroid/os/Bundle;-><init>()V

    .line 890
    iget-object v1, p0, Landroidx/media3/session/CommandButton;->sessionCommand:Landroidx/media3/session/SessionCommand;

    if-eqz v1, :cond_12

    .line 891
    sget-object v2, Landroidx/media3/session/CommandButton;->FIELD_SESSION_COMMAND:Ljava/lang/String;

    invoke-virtual {v1}, Landroidx/media3/session/SessionCommand;->toBundle()Landroid/os/Bundle;

    move-result-object v1

    invoke-virtual {v0, v2, v1}, Landroid/os/Bundle;->putBundle(Ljava/lang/String;Landroid/os/Bundle;)V

    .line 893
    :cond_12
    iget v1, p0, Landroidx/media3/session/CommandButton;->playerCommand:I

    const/4 v2, -0x1

    if-eq v1, v2, :cond_1c

    .line 894
    sget-object v2, Landroidx/media3/session/CommandButton;->FIELD_PLAYER_COMMAND:Ljava/lang/String;

    invoke-virtual {v0, v2, v1}, Landroid/os/Bundle;->putInt(Ljava/lang/String;I)V

    .line 896
    :cond_1c
    iget v1, p0, Landroidx/media3/session/CommandButton;->icon:I

    if-eqz v1, :cond_25

    .line 897
    sget-object v2, Landroidx/media3/session/CommandButton;->FIELD_ICON:Ljava/lang/String;

    invoke-virtual {v0, v2, v1}, Landroid/os/Bundle;->putInt(Ljava/lang/String;I)V

    .line 899
    :cond_25
    iget v1, p0, Landroidx/media3/session/CommandButton;->iconResId:I

    if-eqz v1, :cond_2e

    .line 900
    sget-object v2, Landroidx/media3/session/CommandButton;->FIELD_ICON_RES_ID:Ljava/lang/String;

    invoke-virtual {v0, v2, v1}, Landroid/os/Bundle;->putInt(Ljava/lang/String;I)V

    .line 902
    :cond_2e
    iget-object v1, p0, Landroidx/media3/session/CommandButton;->displayName:Ljava/lang/CharSequence;

    const-string v2, ""

    if-eq v1, v2, :cond_39

    .line 903
    sget-object v2, Landroidx/media3/session/CommandButton;->FIELD_DISPLAY_NAME:Ljava/lang/String;

    invoke-virtual {v0, v2, v1}, Landroid/os/Bundle;->putCharSequence(Ljava/lang/String;Ljava/lang/CharSequence;)V

    .line 905
    :cond_39
    iget-object v1, p0, Landroidx/media3/session/CommandButton;->extras:Landroid/os/Bundle;

    invoke-virtual {v1}, Landroid/os/Bundle;->isEmpty()Z

    move-result v1

    if-nez v1, :cond_48

    .line 906
    sget-object v1, Landroidx/media3/session/CommandButton;->FIELD_EXTRAS:Ljava/lang/String;

    iget-object v2, p0, Landroidx/media3/session/CommandButton;->extras:Landroid/os/Bundle;

    invoke-virtual {v0, v1, v2}, Landroid/os/Bundle;->putBundle(Ljava/lang/String;Landroid/os/Bundle;)V

    .line 908
    :cond_48
    iget-object v1, p0, Landroidx/media3/session/CommandButton;->iconUri:Landroid/net/Uri;

    if-eqz v1, :cond_51

    .line 909
    sget-object v2, Landroidx/media3/session/CommandButton;->FIELD_ICON_URI:Ljava/lang/String;

    invoke-virtual {v0, v2, v1}, Landroid/os/Bundle;->putParcelable(Ljava/lang/String;Landroid/os/Parcelable;)V

    .line 911
    :cond_51
    iget-boolean v1, p0, Landroidx/media3/session/CommandButton;->isEnabled:Z

    if-nez v1, :cond_5a

    .line 912
    sget-object v2, Landroidx/media3/session/CommandButton;->FIELD_ENABLED:Ljava/lang/String;

    invoke-virtual {v0, v2, v1}, Landroid/os/Bundle;->putBoolean(Ljava/lang/String;Z)V

    .line 914
    :cond_5a
    iget-object v1, p0, Landroidx/media3/session/CommandButton;->slots:Lcom/google/common/primitives/ImmutableIntArray;

    invoke-virtual {v1}, Lcom/google/common/primitives/ImmutableIntArray;->length()I

    move-result v1

    const/4 v2, 0x1

    if-ne v1, v2, :cond_6f

    iget-object v1, p0, Landroidx/media3/session/CommandButton;->slots:Lcom/google/common/primitives/ImmutableIntArray;

    const/4 v2, 0x0

    invoke-virtual {v1, v2}, Lcom/google/common/primitives/ImmutableIntArray;->get(I)I

    move-result v1

    const/4 v2, 0x6

    if-eq v1, v2, :cond_6e

    goto :goto_6f

    :cond_6e
    return-object v0

    .line 915
    :cond_6f
    :goto_6f
    sget-object v1, Landroidx/media3/session/CommandButton;->FIELD_SLOTS:Ljava/lang/String;

    iget-object v2, p0, Landroidx/media3/session/CommandButton;->slots:Lcom/google/common/primitives/ImmutableIntArray;

    invoke-virtual {v2}, Lcom/google/common/primitives/ImmutableIntArray;->toArray()[I

    move-result-object v2

    invoke-virtual {v0, v1, v2}, Landroid/os/Bundle;->putIntArray(Ljava/lang/String;[I)V

    return-object v0
.end method
