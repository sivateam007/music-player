.class final Lcom/example/musicplayer/AlbumOverlay$RowAdapter;
.super Landroid/widget/BaseAdapter;
.source "AlbumOverlay.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lcom/example/musicplayer/AlbumOverlay;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x12
    name = "RowAdapter"
.end annotation


# instance fields
.field final synthetic this$0:Lcom/example/musicplayer/AlbumOverlay;


# direct methods
.method private constructor <init>(Lcom/example/musicplayer/AlbumOverlay;)V
    .registers 2

    .line 935
    iput-object p1, p0, Lcom/example/musicplayer/AlbumOverlay$RowAdapter;->this$0:Lcom/example/musicplayer/AlbumOverlay;

    invoke-direct {p0}, Landroid/widget/BaseAdapter;-><init>()V

    return-void
.end method

.method synthetic constructor <init>(Lcom/example/musicplayer/AlbumOverlay;Lcom/example/musicplayer/AlbumOverlay$1;)V
    .registers 3

    .line 935
    invoke-direct {p0, p1}, Lcom/example/musicplayer/AlbumOverlay$RowAdapter;-><init>(Lcom/example/musicplayer/AlbumOverlay;)V

    return-void
.end method

.method static synthetic access$3400(Lcom/example/musicplayer/AlbumOverlay$RowAdapter;JJ)V
    .registers 5

    .line 935
    invoke-direct {p0, p1, p2, p3, p4}, Lcom/example/musicplayer/AlbumOverlay$RowAdapter;->confirmRemoveBookmark(JJ)V

    return-void
.end method

.method static synthetic access$3500(Lcom/example/musicplayer/AlbumOverlay$RowAdapter;JJ)V
    .registers 5

    .line 935
    invoke-direct {p0, p1, p2, p3, p4}, Lcom/example/musicplayer/AlbumOverlay$RowAdapter;->removeBookmark(JJ)V

    return-void
.end method

.method private albumRow(I)Landroid/widget/LinearLayout;
    .registers 13

    .line 1104
    iget-object v0, p0, Lcom/example/musicplayer/AlbumOverlay$RowAdapter;->this$0:Lcom/example/musicplayer/AlbumOverlay;

    # getter for: Lcom/example/musicplayer/AlbumOverlay;->albums:Ljava/util/List;
    invoke-static {v0}, Lcom/example/musicplayer/AlbumOverlay;->access$1800(Lcom/example/musicplayer/AlbumOverlay;)Ljava/util/List;

    move-result-object v0

    invoke-interface {v0, p1}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object p1

    check-cast p1, Lcom/example/musicplayer/AlbumOverlay$Album;

    .line 1105
    new-instance v0, Landroid/widget/LinearLayout;

    iget-object v1, p0, Lcom/example/musicplayer/AlbumOverlay$RowAdapter;->this$0:Lcom/example/musicplayer/AlbumOverlay;

    invoke-virtual {v1}, Lcom/example/musicplayer/AlbumOverlay;->getContext()Landroid/content/Context;

    move-result-object v1

    invoke-direct {v0, v1}, Landroid/widget/LinearLayout;-><init>(Landroid/content/Context;)V

    const/4 v1, 0x0

    .line 1106
    invoke-virtual {v0, v1}, Landroid/widget/LinearLayout;->setOrientation(I)V

    const/16 v2, 0x10

    .line 1107
    invoke-virtual {v0, v2}, Landroid/widget/LinearLayout;->setGravity(I)V

    .line 1108
    iget-object v2, p0, Lcom/example/musicplayer/AlbumOverlay$RowAdapter;->this$0:Lcom/example/musicplayer/AlbumOverlay;

    const/16 v3, 0x14

    # invokes: Lcom/example/musicplayer/AlbumOverlay;->dp(I)I
    invoke-static {v2, v3}, Lcom/example/musicplayer/AlbumOverlay;->access$3200(Lcom/example/musicplayer/AlbumOverlay;I)I

    move-result v2

    iget-object v4, p0, Lcom/example/musicplayer/AlbumOverlay$RowAdapter;->this$0:Lcom/example/musicplayer/AlbumOverlay;

    const/16 v5, 0x9

    # invokes: Lcom/example/musicplayer/AlbumOverlay;->dp(I)I
    invoke-static {v4, v5}, Lcom/example/musicplayer/AlbumOverlay;->access$3200(Lcom/example/musicplayer/AlbumOverlay;I)I

    move-result v4

    iget-object v6, p0, Lcom/example/musicplayer/AlbumOverlay$RowAdapter;->this$0:Lcom/example/musicplayer/AlbumOverlay;

    # invokes: Lcom/example/musicplayer/AlbumOverlay;->dp(I)I
    invoke-static {v6, v3}, Lcom/example/musicplayer/AlbumOverlay;->access$3200(Lcom/example/musicplayer/AlbumOverlay;I)I

    move-result v3

    iget-object v6, p0, Lcom/example/musicplayer/AlbumOverlay$RowAdapter;->this$0:Lcom/example/musicplayer/AlbumOverlay;

    # invokes: Lcom/example/musicplayer/AlbumOverlay;->dp(I)I
    invoke-static {v6, v5}, Lcom/example/musicplayer/AlbumOverlay;->access$3200(Lcom/example/musicplayer/AlbumOverlay;I)I

    move-result v5

    invoke-virtual {v0, v2, v4, v3, v5}, Landroid/widget/LinearLayout;->setPadding(IIII)V

    .line 1110
    new-instance v2, Landroid/widget/FrameLayout;

    iget-object v3, p0, Lcom/example/musicplayer/AlbumOverlay$RowAdapter;->this$0:Lcom/example/musicplayer/AlbumOverlay;

    invoke-virtual {v3}, Lcom/example/musicplayer/AlbumOverlay;->getContext()Landroid/content/Context;

    move-result-object v3

    invoke-direct {v2, v3}, Landroid/widget/FrameLayout;-><init>(Landroid/content/Context;)V

    .line 1111
    iget-object v3, p0, Lcom/example/musicplayer/AlbumOverlay$RowAdapter;->this$0:Lcom/example/musicplayer/AlbumOverlay;

    const v4, -0xdfdad2

    const/16 v5, 0xe

    # invokes: Lcom/example/musicplayer/AlbumOverlay;->rounded(II)Landroid/graphics/drawable/GradientDrawable;
    invoke-static {v3, v4, v5}, Lcom/example/musicplayer/AlbumOverlay;->access$3600(Lcom/example/musicplayer/AlbumOverlay;II)Landroid/graphics/drawable/GradientDrawable;

    move-result-object v3

    .line 1112
    invoke-virtual {v2, v3}, Landroid/widget/FrameLayout;->setBackground(Landroid/graphics/drawable/Drawable;)V

    const/4 v3, 0x1

    .line 1113
    invoke-virtual {v2, v3}, Landroid/widget/FrameLayout;->setClipToOutline(Z)V

    .line 1114
    new-instance v4, Landroid/widget/LinearLayout$LayoutParams;

    iget-object v6, p0, Lcom/example/musicplayer/AlbumOverlay$RowAdapter;->this$0:Lcom/example/musicplayer/AlbumOverlay;

    const/16 v7, 0x38

    # invokes: Lcom/example/musicplayer/AlbumOverlay;->dp(I)I
    invoke-static {v6, v7}, Lcom/example/musicplayer/AlbumOverlay;->access$3200(Lcom/example/musicplayer/AlbumOverlay;I)I

    move-result v6

    iget-object v8, p0, Lcom/example/musicplayer/AlbumOverlay$RowAdapter;->this$0:Lcom/example/musicplayer/AlbumOverlay;

    # invokes: Lcom/example/musicplayer/AlbumOverlay;->dp(I)I
    invoke-static {v8, v7}, Lcom/example/musicplayer/AlbumOverlay;->access$3200(Lcom/example/musicplayer/AlbumOverlay;I)I

    move-result v7

    invoke-direct {v4, v6, v7}, Landroid/widget/LinearLayout$LayoutParams;-><init>(II)V

    .line 1115
    invoke-virtual {v0, v2, v4}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    .line 1117
    iget-object v4, p0, Lcom/example/musicplayer/AlbumOverlay$RowAdapter;->this$0:Lcom/example/musicplayer/AlbumOverlay;

    iget-object v6, p1, Lcom/example/musicplayer/AlbumOverlay$Album;->name:Ljava/lang/String;

    invoke-virtual {v6, v1, v3}, Ljava/lang/String;->substring(II)Ljava/lang/String;

    move-result-object v6

    invoke-static {}, Ljava/util/Locale;->getDefault()Ljava/util/Locale;

    move-result-object v7

    invoke-virtual {v6, v7}, Ljava/lang/String;->toUpperCase(Ljava/util/Locale;)Ljava/lang/String;

    move-result-object v6

    const v7, -0x83a301

    const/high16 v8, 0x41b00000    # 22.0f

    # invokes: Lcom/example/musicplayer/AlbumOverlay;->label(Ljava/lang/String;FIZ)Landroid/widget/TextView;
    invoke-static {v4, v6, v8, v7, v3}, Lcom/example/musicplayer/AlbumOverlay;->access$3300(Lcom/example/musicplayer/AlbumOverlay;Ljava/lang/String;FIZ)Landroid/widget/TextView;

    move-result-object v4

    const/16 v6, 0x11

    .line 1118
    invoke-virtual {v4, v6}, Landroid/widget/TextView;->setGravity(I)V

    .line 1119
    new-instance v6, Landroid/widget/FrameLayout$LayoutParams;

    const/4 v7, -0x1

    invoke-direct {v6, v7, v7}, Landroid/widget/FrameLayout$LayoutParams;-><init>(II)V

    invoke-virtual {v2, v4, v6}, Landroid/widget/FrameLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    .line 1122
    iget-object v4, p0, Lcom/example/musicplayer/AlbumOverlay$RowAdapter;->this$0:Lcom/example/musicplayer/AlbumOverlay;

    iget-wide v9, p1, Lcom/example/musicplayer/AlbumOverlay$Album;->artKey:J

    # invokes: Lcom/example/musicplayer/AlbumOverlay;->cachedArt(J)Landroid/graphics/Bitmap;
    invoke-static {v4, v9, v10}, Lcom/example/musicplayer/AlbumOverlay;->access$3700(Lcom/example/musicplayer/AlbumOverlay;J)Landroid/graphics/Bitmap;

    move-result-object v4

    if-eqz v4, :cond_bf

    .line 1124
    new-instance v6, Landroid/widget/ImageView;

    iget-object v9, p0, Lcom/example/musicplayer/AlbumOverlay$RowAdapter;->this$0:Lcom/example/musicplayer/AlbumOverlay;

    invoke-virtual {v9}, Lcom/example/musicplayer/AlbumOverlay;->getContext()Landroid/content/Context;

    move-result-object v9

    invoke-direct {v6, v9}, Landroid/widget/ImageView;-><init>(Landroid/content/Context;)V

    .line 1125
    sget-object v9, Landroid/widget/ImageView$ScaleType;->CENTER_CROP:Landroid/widget/ImageView$ScaleType;

    invoke-virtual {v6, v9}, Landroid/widget/ImageView;->setScaleType(Landroid/widget/ImageView$ScaleType;)V

    .line 1126
    invoke-virtual {v6, v4}, Landroid/widget/ImageView;->setImageBitmap(Landroid/graphics/Bitmap;)V

    .line 1127
    new-instance v4, Landroid/widget/FrameLayout$LayoutParams;

    invoke-direct {v4, v7, v7}, Landroid/widget/FrameLayout$LayoutParams;-><init>(II)V

    invoke-virtual {v2, v6, v4}, Landroid/widget/FrameLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    goto :goto_c6

    .line 1130
    :cond_bf
    iget-object v2, p0, Lcom/example/musicplayer/AlbumOverlay$RowAdapter;->this$0:Lcom/example/musicplayer/AlbumOverlay;

    iget-wide v6, p1, Lcom/example/musicplayer/AlbumOverlay$Album;->artKey:J

    # invokes: Lcom/example/musicplayer/AlbumOverlay;->requestArt(J)V
    invoke-static {v2, v6, v7}, Lcom/example/musicplayer/AlbumOverlay;->access$3800(Lcom/example/musicplayer/AlbumOverlay;J)V

    .line 1133
    :goto_c6
    new-instance v2, Landroid/widget/LinearLayout;

    iget-object v4, p0, Lcom/example/musicplayer/AlbumOverlay$RowAdapter;->this$0:Lcom/example/musicplayer/AlbumOverlay;

    invoke-virtual {v4}, Lcom/example/musicplayer/AlbumOverlay;->getContext()Landroid/content/Context;

    move-result-object v4

    invoke-direct {v2, v4}, Landroid/widget/LinearLayout;-><init>(Landroid/content/Context;)V

    .line 1134
    invoke-virtual {v2, v3}, Landroid/widget/LinearLayout;->setOrientation(I)V

    .line 1135
    new-instance v4, Landroid/widget/LinearLayout$LayoutParams;

    const/4 v6, -0x2

    const/high16 v7, 0x3f800000    # 1.0f

    invoke-direct {v4, v1, v6, v7}, Landroid/widget/LinearLayout$LayoutParams;-><init>(IIF)V

    .line 1137
    iget-object v6, p0, Lcom/example/musicplayer/AlbumOverlay$RowAdapter;->this$0:Lcom/example/musicplayer/AlbumOverlay;

    # invokes: Lcom/example/musicplayer/AlbumOverlay;->dp(I)I
    invoke-static {v6, v5}, Lcom/example/musicplayer/AlbumOverlay;->access$3200(Lcom/example/musicplayer/AlbumOverlay;I)I

    move-result v5

    iput v5, v4, Landroid/widget/LinearLayout$LayoutParams;->leftMargin:I

    .line 1138
    invoke-virtual {v0, v2, v4}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    .line 1140
    iget-object v4, p0, Lcom/example/musicplayer/AlbumOverlay$RowAdapter;->this$0:Lcom/example/musicplayer/AlbumOverlay;

    iget-object v5, p1, Lcom/example/musicplayer/AlbumOverlay$Album;->name:Ljava/lang/String;

    const/high16 v6, 0x41800000    # 16.0f

    const v7, -0xd0b08

    # invokes: Lcom/example/musicplayer/AlbumOverlay;->label(Ljava/lang/String;FIZ)Landroid/widget/TextView;
    invoke-static {v4, v5, v6, v7, v3}, Lcom/example/musicplayer/AlbumOverlay;->access$3300(Lcom/example/musicplayer/AlbumOverlay;Ljava/lang/String;FIZ)Landroid/widget/TextView;

    move-result-object v4

    .line 1141
    invoke-virtual {v4, v3}, Landroid/widget/TextView;->setSingleLine(Z)V

    .line 1142
    sget-object v5, Landroid/text/TextUtils$TruncateAt;->END:Landroid/text/TextUtils$TruncateAt;

    invoke-virtual {v4, v5}, Landroid/widget/TextView;->setEllipsize(Landroid/text/TextUtils$TruncateAt;)V

    .line 1143
    invoke-virtual {v2, v4}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V

    .line 1145
    iget-object v4, p0, Lcom/example/musicplayer/AlbumOverlay$RowAdapter;->this$0:Lcom/example/musicplayer/AlbumOverlay;

    new-instance v5, Ljava/lang/StringBuilder;

    invoke-direct {v5}, Ljava/lang/StringBuilder;-><init>()V

    iget-object v6, p1, Lcom/example/musicplayer/AlbumOverlay$Album;->tracks:Ljava/util/List;

    invoke-interface {v6}, Ljava/util/List;->size()I

    move-result v6

    invoke-virtual {v5, v6}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    iget-object v6, p1, Lcom/example/musicplayer/AlbumOverlay$Album;->tracks:Ljava/util/List;

    invoke-interface {v6}, Ljava/util/List;->size()I

    move-result v6

    if-ne v6, v3, :cond_11a

    const-string v6, " song"

    goto :goto_11c

    :cond_11a
    const-string v6, " songs"

    :goto_11c
    invoke-virtual {v5, v6}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v6, " \u00b7 "

    invoke-virtual {v5, v6}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget-object v6, p1, Lcom/example/musicplayer/AlbumOverlay$Album;->artist:Ljava/lang/String;

    invoke-virtual {v5, v6}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v5}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v5

    const/high16 v6, 0x41480000    # 12.5f

    const v7, -0x655c51

    # invokes: Lcom/example/musicplayer/AlbumOverlay;->label(Ljava/lang/String;FIZ)Landroid/widget/TextView;
    invoke-static {v4, v5, v6, v7, v1}, Lcom/example/musicplayer/AlbumOverlay;->access$3300(Lcom/example/musicplayer/AlbumOverlay;Ljava/lang/String;FIZ)Landroid/widget/TextView;

    move-result-object v4

    .line 1147
    invoke-virtual {v4, v3}, Landroid/widget/TextView;->setSingleLine(Z)V

    .line 1148
    sget-object v3, Landroid/text/TextUtils$TruncateAt;->END:Landroid/text/TextUtils$TruncateAt;

    invoke-virtual {v4, v3}, Landroid/widget/TextView;->setEllipsize(Landroid/text/TextUtils$TruncateAt;)V

    .line 1149
    iget-object v3, p0, Lcom/example/musicplayer/AlbumOverlay$RowAdapter;->this$0:Lcom/example/musicplayer/AlbumOverlay;

    const/4 v5, 0x3

    # invokes: Lcom/example/musicplayer/AlbumOverlay;->dp(I)I
    invoke-static {v3, v5}, Lcom/example/musicplayer/AlbumOverlay;->access$3200(Lcom/example/musicplayer/AlbumOverlay;I)I

    move-result v3

    invoke-virtual {v4, v1, v3, v1, v1}, Landroid/widget/TextView;->setPadding(IIII)V

    .line 1150
    invoke-virtual {v2, v4}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V

    .line 1152
    iget-object v2, p0, Lcom/example/musicplayer/AlbumOverlay$RowAdapter;->this$0:Lcom/example/musicplayer/AlbumOverlay;

    const-string v3, "\u203a"

    # invokes: Lcom/example/musicplayer/AlbumOverlay;->label(Ljava/lang/String;FIZ)Landroid/widget/TextView;
    invoke-static {v2, v3, v8, v7, v1}, Lcom/example/musicplayer/AlbumOverlay;->access$3300(Lcom/example/musicplayer/AlbumOverlay;Ljava/lang/String;FIZ)Landroid/widget/TextView;

    move-result-object v2

    .line 1153
    iget-object v3, p0, Lcom/example/musicplayer/AlbumOverlay$RowAdapter;->this$0:Lcom/example/musicplayer/AlbumOverlay;

    const/16 v4, 0x8

    # invokes: Lcom/example/musicplayer/AlbumOverlay;->dp(I)I
    invoke-static {v3, v4}, Lcom/example/musicplayer/AlbumOverlay;->access$3200(Lcom/example/musicplayer/AlbumOverlay;I)I

    move-result v3

    invoke-virtual {v2, v3, v1, v1, v1}, Landroid/widget/TextView;->setPadding(IIII)V

    .line 1154
    invoke-virtual {v0, v2}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V

    .line 1157
    new-instance v1, Lcom/example/musicplayer/AlbumOverlay$RowAdapter$5;

    invoke-direct {v1, p0, p1}, Lcom/example/musicplayer/AlbumOverlay$RowAdapter$5;-><init>(Lcom/example/musicplayer/AlbumOverlay$RowAdapter;Lcom/example/musicplayer/AlbumOverlay$Album;)V

    invoke-virtual {v0, v1}, Landroid/widget/LinearLayout;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    .line 1163
    new-instance v1, Lcom/example/musicplayer/AlbumOverlay$RowAdapter$6;

    invoke-direct {v1, p0, p1}, Lcom/example/musicplayer/AlbumOverlay$RowAdapter$6;-><init>(Lcom/example/musicplayer/AlbumOverlay$RowAdapter;Lcom/example/musicplayer/AlbumOverlay$Album;)V

    invoke-virtual {v0, v1}, Landroid/widget/LinearLayout;->setOnLongClickListener(Landroid/view/View$OnLongClickListener;)V

    .line 1170
    new-instance p1, Lcom/example/musicplayer/AlbumOverlay$AlbumHolder;

    invoke-direct {p1}, Lcom/example/musicplayer/AlbumOverlay$AlbumHolder;-><init>()V

    invoke-virtual {v0, p1}, Landroid/widget/LinearLayout;->setTag(Ljava/lang/Object;)V

    return-object v0
.end method

.method private artistRow(I)Landroid/widget/LinearLayout;
    .registers 10

    .line 1175
    iget-object v0, p0, Lcom/example/musicplayer/AlbumOverlay$RowAdapter;->this$0:Lcom/example/musicplayer/AlbumOverlay;

    # getter for: Lcom/example/musicplayer/AlbumOverlay;->artists:Ljava/util/List;
    invoke-static {v0}, Lcom/example/musicplayer/AlbumOverlay;->access$2700(Lcom/example/musicplayer/AlbumOverlay;)Ljava/util/List;

    move-result-object v0

    invoke-interface {v0, p1}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object p1

    check-cast p1, Lcom/example/musicplayer/AlbumOverlay$Artist;

    .line 1176
    new-instance v0, Landroid/widget/LinearLayout;

    iget-object v1, p0, Lcom/example/musicplayer/AlbumOverlay$RowAdapter;->this$0:Lcom/example/musicplayer/AlbumOverlay;

    invoke-virtual {v1}, Lcom/example/musicplayer/AlbumOverlay;->getContext()Landroid/content/Context;

    move-result-object v1

    invoke-direct {v0, v1}, Landroid/widget/LinearLayout;-><init>(Landroid/content/Context;)V

    const/4 v1, 0x0

    .line 1177
    invoke-virtual {v0, v1}, Landroid/widget/LinearLayout;->setOrientation(I)V

    const/16 v2, 0x10

    .line 1178
    invoke-virtual {v0, v2}, Landroid/widget/LinearLayout;->setGravity(I)V

    .line 1179
    iget-object v2, p0, Lcom/example/musicplayer/AlbumOverlay$RowAdapter;->this$0:Lcom/example/musicplayer/AlbumOverlay;

    const/16 v3, 0x14

    # invokes: Lcom/example/musicplayer/AlbumOverlay;->dp(I)I
    invoke-static {v2, v3}, Lcom/example/musicplayer/AlbumOverlay;->access$3200(Lcom/example/musicplayer/AlbumOverlay;I)I

    move-result v2

    iget-object v4, p0, Lcom/example/musicplayer/AlbumOverlay$RowAdapter;->this$0:Lcom/example/musicplayer/AlbumOverlay;

    const/16 v5, 0xc

    # invokes: Lcom/example/musicplayer/AlbumOverlay;->dp(I)I
    invoke-static {v4, v5}, Lcom/example/musicplayer/AlbumOverlay;->access$3200(Lcom/example/musicplayer/AlbumOverlay;I)I

    move-result v4

    iget-object v6, p0, Lcom/example/musicplayer/AlbumOverlay$RowAdapter;->this$0:Lcom/example/musicplayer/AlbumOverlay;

    # invokes: Lcom/example/musicplayer/AlbumOverlay;->dp(I)I
    invoke-static {v6, v3}, Lcom/example/musicplayer/AlbumOverlay;->access$3200(Lcom/example/musicplayer/AlbumOverlay;I)I

    move-result v6

    iget-object v7, p0, Lcom/example/musicplayer/AlbumOverlay$RowAdapter;->this$0:Lcom/example/musicplayer/AlbumOverlay;

    # invokes: Lcom/example/musicplayer/AlbumOverlay;->dp(I)I
    invoke-static {v7, v5}, Lcom/example/musicplayer/AlbumOverlay;->access$3200(Lcom/example/musicplayer/AlbumOverlay;I)I

    move-result v5

    invoke-virtual {v0, v2, v4, v6, v5}, Landroid/widget/LinearLayout;->setPadding(IIII)V

    .line 1181
    iget-object v2, p0, Lcom/example/musicplayer/AlbumOverlay$RowAdapter;->this$0:Lcom/example/musicplayer/AlbumOverlay;

    iget-object v4, p1, Lcom/example/musicplayer/AlbumOverlay$Artist;->name:Ljava/lang/String;

    const/4 v5, 0x1

    invoke-virtual {v4, v1, v5}, Ljava/lang/String;->substring(II)Ljava/lang/String;

    move-result-object v4

    invoke-static {}, Ljava/util/Locale;->getDefault()Ljava/util/Locale;

    move-result-object v6

    invoke-virtual {v4, v6}, Ljava/lang/String;->toUpperCase(Ljava/util/Locale;)Ljava/lang/String;

    move-result-object v4

    const/high16 v6, 0x41900000    # 18.0f

    const v7, -0x83a301

    # invokes: Lcom/example/musicplayer/AlbumOverlay;->label(Ljava/lang/String;FIZ)Landroid/widget/TextView;
    invoke-static {v2, v4, v6, v7, v5}, Lcom/example/musicplayer/AlbumOverlay;->access$3300(Lcom/example/musicplayer/AlbumOverlay;Ljava/lang/String;FIZ)Landroid/widget/TextView;

    move-result-object v2

    const/16 v4, 0x11

    .line 1182
    invoke-virtual {v2, v4}, Landroid/widget/TextView;->setGravity(I)V

    .line 1183
    iget-object v4, p0, Lcom/example/musicplayer/AlbumOverlay$RowAdapter;->this$0:Lcom/example/musicplayer/AlbumOverlay;

    const v6, -0xdfdad2

    # invokes: Lcom/example/musicplayer/AlbumOverlay;->rounded(II)Landroid/graphics/drawable/GradientDrawable;
    invoke-static {v4, v6, v3}, Lcom/example/musicplayer/AlbumOverlay;->access$3600(Lcom/example/musicplayer/AlbumOverlay;II)Landroid/graphics/drawable/GradientDrawable;

    move-result-object v3

    invoke-virtual {v2, v3}, Landroid/widget/TextView;->setBackground(Landroid/graphics/drawable/Drawable;)V

    .line 1184
    new-instance v3, Landroid/widget/LinearLayout$LayoutParams;

    iget-object v4, p0, Lcom/example/musicplayer/AlbumOverlay$RowAdapter;->this$0:Lcom/example/musicplayer/AlbumOverlay;

    const/16 v6, 0x28

    # invokes: Lcom/example/musicplayer/AlbumOverlay;->dp(I)I
    invoke-static {v4, v6}, Lcom/example/musicplayer/AlbumOverlay;->access$3200(Lcom/example/musicplayer/AlbumOverlay;I)I

    move-result v4

    iget-object v7, p0, Lcom/example/musicplayer/AlbumOverlay$RowAdapter;->this$0:Lcom/example/musicplayer/AlbumOverlay;

    # invokes: Lcom/example/musicplayer/AlbumOverlay;->dp(I)I
    invoke-static {v7, v6}, Lcom/example/musicplayer/AlbumOverlay;->access$3200(Lcom/example/musicplayer/AlbumOverlay;I)I

    move-result v6

    invoke-direct {v3, v4, v6}, Landroid/widget/LinearLayout$LayoutParams;-><init>(II)V

    invoke-virtual {v0, v2, v3}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    .line 1186
    new-instance v2, Landroid/widget/LinearLayout;

    iget-object v3, p0, Lcom/example/musicplayer/AlbumOverlay$RowAdapter;->this$0:Lcom/example/musicplayer/AlbumOverlay;

    invoke-virtual {v3}, Lcom/example/musicplayer/AlbumOverlay;->getContext()Landroid/content/Context;

    move-result-object v3

    invoke-direct {v2, v3}, Landroid/widget/LinearLayout;-><init>(Landroid/content/Context;)V

    .line 1187
    invoke-virtual {v2, v5}, Landroid/widget/LinearLayout;->setOrientation(I)V

    .line 1188
    new-instance v3, Landroid/widget/LinearLayout$LayoutParams;

    const/4 v4, -0x2

    const/high16 v6, 0x3f800000    # 1.0f

    invoke-direct {v3, v1, v4, v6}, Landroid/widget/LinearLayout$LayoutParams;-><init>(IIF)V

    .line 1190
    iget-object v4, p0, Lcom/example/musicplayer/AlbumOverlay$RowAdapter;->this$0:Lcom/example/musicplayer/AlbumOverlay;

    const/16 v6, 0xe

    # invokes: Lcom/example/musicplayer/AlbumOverlay;->dp(I)I
    invoke-static {v4, v6}, Lcom/example/musicplayer/AlbumOverlay;->access$3200(Lcom/example/musicplayer/AlbumOverlay;I)I

    move-result v4

    iput v4, v3, Landroid/widget/LinearLayout$LayoutParams;->leftMargin:I

    .line 1191
    invoke-virtual {v0, v2, v3}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    .line 1193
    iget-object v3, p0, Lcom/example/musicplayer/AlbumOverlay$RowAdapter;->this$0:Lcom/example/musicplayer/AlbumOverlay;

    iget-object v4, p1, Lcom/example/musicplayer/AlbumOverlay$Artist;->name:Ljava/lang/String;

    const/high16 v6, 0x41800000    # 16.0f

    const v7, -0xd0b08

    # invokes: Lcom/example/musicplayer/AlbumOverlay;->label(Ljava/lang/String;FIZ)Landroid/widget/TextView;
    invoke-static {v3, v4, v6, v7, v5}, Lcom/example/musicplayer/AlbumOverlay;->access$3300(Lcom/example/musicplayer/AlbumOverlay;Ljava/lang/String;FIZ)Landroid/widget/TextView;

    move-result-object v3

    .line 1194
    invoke-virtual {v3, v5}, Landroid/widget/TextView;->setSingleLine(Z)V

    .line 1195
    sget-object v4, Landroid/text/TextUtils$TruncateAt;->END:Landroid/text/TextUtils$TruncateAt;

    invoke-virtual {v3, v4}, Landroid/widget/TextView;->setEllipsize(Landroid/text/TextUtils$TruncateAt;)V

    .line 1196
    invoke-virtual {v2, v3}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V

    .line 1198
    iget-object v3, p0, Lcom/example/musicplayer/AlbumOverlay$RowAdapter;->this$0:Lcom/example/musicplayer/AlbumOverlay;

    new-instance v4, Ljava/lang/StringBuilder;

    invoke-direct {v4}, Ljava/lang/StringBuilder;-><init>()V

    iget-object v6, p1, Lcom/example/musicplayer/AlbumOverlay$Artist;->tracks:Ljava/util/List;

    invoke-interface {v6}, Ljava/util/List;->size()I

    move-result v6

    invoke-virtual {v4, v6}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    iget-object v6, p1, Lcom/example/musicplayer/AlbumOverlay$Artist;->tracks:Ljava/util/List;

    invoke-interface {v6}, Ljava/util/List;->size()I

    move-result v6

    if-ne v6, v5, :cond_d6

    const-string v5, " song"

    goto :goto_d8

    :cond_d6
    const-string v5, " songs"

    :goto_d8
    invoke-virtual {v4, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v4}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v4

    const/high16 v5, 0x41480000    # 12.5f

    const v6, -0x655c51

    # invokes: Lcom/example/musicplayer/AlbumOverlay;->label(Ljava/lang/String;FIZ)Landroid/widget/TextView;
    invoke-static {v3, v4, v5, v6, v1}, Lcom/example/musicplayer/AlbumOverlay;->access$3300(Lcom/example/musicplayer/AlbumOverlay;Ljava/lang/String;FIZ)Landroid/widget/TextView;

    move-result-object v3

    .line 1199
    iget-object v4, p0, Lcom/example/musicplayer/AlbumOverlay$RowAdapter;->this$0:Lcom/example/musicplayer/AlbumOverlay;

    const/4 v5, 0x3

    # invokes: Lcom/example/musicplayer/AlbumOverlay;->dp(I)I
    invoke-static {v4, v5}, Lcom/example/musicplayer/AlbumOverlay;->access$3200(Lcom/example/musicplayer/AlbumOverlay;I)I

    move-result v4

    invoke-virtual {v3, v1, v4, v1, v1}, Landroid/widget/TextView;->setPadding(IIII)V

    .line 1200
    invoke-virtual {v2, v3}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V

    .line 1202
    iget-object v2, p0, Lcom/example/musicplayer/AlbumOverlay$RowAdapter;->this$0:Lcom/example/musicplayer/AlbumOverlay;

    const-string v3, "\u203a"

    const/high16 v4, 0x41b00000    # 22.0f

    # invokes: Lcom/example/musicplayer/AlbumOverlay;->label(Ljava/lang/String;FIZ)Landroid/widget/TextView;
    invoke-static {v2, v3, v4, v6, v1}, Lcom/example/musicplayer/AlbumOverlay;->access$3300(Lcom/example/musicplayer/AlbumOverlay;Ljava/lang/String;FIZ)Landroid/widget/TextView;

    move-result-object v2

    .line 1203
    iget-object v3, p0, Lcom/example/musicplayer/AlbumOverlay$RowAdapter;->this$0:Lcom/example/musicplayer/AlbumOverlay;

    const/16 v4, 0x8

    # invokes: Lcom/example/musicplayer/AlbumOverlay;->dp(I)I
    invoke-static {v3, v4}, Lcom/example/musicplayer/AlbumOverlay;->access$3200(Lcom/example/musicplayer/AlbumOverlay;I)I

    move-result v3

    invoke-virtual {v2, v3, v1, v1, v1}, Landroid/widget/TextView;->setPadding(IIII)V

    .line 1204
    invoke-virtual {v0, v2}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V

    .line 1207
    new-instance v1, Lcom/example/musicplayer/AlbumOverlay$RowAdapter$7;

    invoke-direct {v1, p0, p1}, Lcom/example/musicplayer/AlbumOverlay$RowAdapter$7;-><init>(Lcom/example/musicplayer/AlbumOverlay$RowAdapter;Lcom/example/musicplayer/AlbumOverlay$Artist;)V

    invoke-virtual {v0, v1}, Landroid/widget/LinearLayout;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    .line 1213
    new-instance v1, Lcom/example/musicplayer/AlbumOverlay$RowAdapter$8;

    invoke-direct {v1, p0, p1}, Lcom/example/musicplayer/AlbumOverlay$RowAdapter$8;-><init>(Lcom/example/musicplayer/AlbumOverlay$RowAdapter;Lcom/example/musicplayer/AlbumOverlay$Artist;)V

    invoke-virtual {v0, v1}, Landroid/widget/LinearLayout;->setOnLongClickListener(Landroid/view/View$OnLongClickListener;)V

    return-object v0
.end method

.method private bookmarkRow(I)Landroid/widget/LinearLayout;
    .registers 14

    .line 1005
    iget-object v0, p0, Lcom/example/musicplayer/AlbumOverlay$RowAdapter;->this$0:Lcom/example/musicplayer/AlbumOverlay;

    # invokes: Lcom/example/musicplayer/AlbumOverlay;->bookmarkEntries()Ljava/util/List;
    invoke-static {v0}, Lcom/example/musicplayer/AlbumOverlay;->access$2900(Lcom/example/musicplayer/AlbumOverlay;)Ljava/util/List;

    move-result-object v0

    invoke-interface {v0, p1}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object p1

    check-cast p1, Lcom/example/musicplayer/AlbumOverlay$BookmarkEntry;

    .line 1006
    iget-object v0, p1, Lcom/example/musicplayer/AlbumOverlay$BookmarkEntry;->track:Lcom/example/musicplayer/AlbumOverlay$Track;

    .line 1007
    iget-wide v1, p1, Lcom/example/musicplayer/AlbumOverlay$BookmarkEntry;->position:J

    .line 1008
    new-instance p1, Landroid/widget/LinearLayout;

    iget-object v3, p0, Lcom/example/musicplayer/AlbumOverlay$RowAdapter;->this$0:Lcom/example/musicplayer/AlbumOverlay;

    invoke-virtual {v3}, Lcom/example/musicplayer/AlbumOverlay;->getContext()Landroid/content/Context;

    move-result-object v3

    invoke-direct {p1, v3}, Landroid/widget/LinearLayout;-><init>(Landroid/content/Context;)V

    const/4 v3, 0x0

    .line 1009
    invoke-virtual {p1, v3}, Landroid/widget/LinearLayout;->setOrientation(I)V

    const/16 v4, 0x10

    .line 1010
    invoke-virtual {p1, v4}, Landroid/widget/LinearLayout;->setGravity(I)V

    .line 1011
    iget-object v4, p0, Lcom/example/musicplayer/AlbumOverlay$RowAdapter;->this$0:Lcom/example/musicplayer/AlbumOverlay;

    const/16 v5, 0x14

    # invokes: Lcom/example/musicplayer/AlbumOverlay;->dp(I)I
    invoke-static {v4, v5}, Lcom/example/musicplayer/AlbumOverlay;->access$3200(Lcom/example/musicplayer/AlbumOverlay;I)I

    move-result v4

    iget-object v6, p0, Lcom/example/musicplayer/AlbumOverlay$RowAdapter;->this$0:Lcom/example/musicplayer/AlbumOverlay;

    const/16 v7, 0xa

    # invokes: Lcom/example/musicplayer/AlbumOverlay;->dp(I)I
    invoke-static {v6, v7}, Lcom/example/musicplayer/AlbumOverlay;->access$3200(Lcom/example/musicplayer/AlbumOverlay;I)I

    move-result v6

    iget-object v8, p0, Lcom/example/musicplayer/AlbumOverlay$RowAdapter;->this$0:Lcom/example/musicplayer/AlbumOverlay;

    # invokes: Lcom/example/musicplayer/AlbumOverlay;->dp(I)I
    invoke-static {v8, v5}, Lcom/example/musicplayer/AlbumOverlay;->access$3200(Lcom/example/musicplayer/AlbumOverlay;I)I

    move-result v5

    iget-object v8, p0, Lcom/example/musicplayer/AlbumOverlay$RowAdapter;->this$0:Lcom/example/musicplayer/AlbumOverlay;

    # invokes: Lcom/example/musicplayer/AlbumOverlay;->dp(I)I
    invoke-static {v8, v7}, Lcom/example/musicplayer/AlbumOverlay;->access$3200(Lcom/example/musicplayer/AlbumOverlay;I)I

    move-result v7

    invoke-virtual {p1, v4, v6, v5, v7}, Landroid/widget/LinearLayout;->setPadding(IIII)V

    .line 1013
    iget-object v4, p0, Lcom/example/musicplayer/AlbumOverlay$RowAdapter;->this$0:Lcom/example/musicplayer/AlbumOverlay;

    const/high16 v5, 0x41600000    # 14.0f

    const v6, -0x83a301

    const-string v7, "\ud83d\udd16"

    # invokes: Lcom/example/musicplayer/AlbumOverlay;->label(Ljava/lang/String;FIZ)Landroid/widget/TextView;
    invoke-static {v4, v7, v5, v6, v3}, Lcom/example/musicplayer/AlbumOverlay;->access$3300(Lcom/example/musicplayer/AlbumOverlay;Ljava/lang/String;FIZ)Landroid/widget/TextView;

    move-result-object v4

    .line 1014
    iget-object v5, p0, Lcom/example/musicplayer/AlbumOverlay$RowAdapter;->this$0:Lcom/example/musicplayer/AlbumOverlay;

    const/16 v6, 0xc

    # invokes: Lcom/example/musicplayer/AlbumOverlay;->dp(I)I
    invoke-static {v5, v6}, Lcom/example/musicplayer/AlbumOverlay;->access$3200(Lcom/example/musicplayer/AlbumOverlay;I)I

    move-result v5

    invoke-virtual {v4, v3, v3, v5, v3}, Landroid/widget/TextView;->setPadding(IIII)V

    .line 1015
    invoke-virtual {p1, v4}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V

    .line 1017
    new-instance v4, Landroid/widget/LinearLayout;

    iget-object v5, p0, Lcom/example/musicplayer/AlbumOverlay$RowAdapter;->this$0:Lcom/example/musicplayer/AlbumOverlay;

    invoke-virtual {v5}, Lcom/example/musicplayer/AlbumOverlay;->getContext()Landroid/content/Context;

    move-result-object v5

    invoke-direct {v4, v5}, Landroid/widget/LinearLayout;-><init>(Landroid/content/Context;)V

    const/4 v5, 0x1

    .line 1018
    invoke-virtual {v4, v5}, Landroid/widget/LinearLayout;->setOrientation(I)V

    .line 1019
    new-instance v7, Landroid/widget/LinearLayout$LayoutParams;

    const/4 v8, -0x2

    const/high16 v9, 0x3f800000    # 1.0f

    invoke-direct {v7, v3, v8, v9}, Landroid/widget/LinearLayout$LayoutParams;-><init>(IIF)V

    invoke-virtual {p1, v4, v7}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    .line 1022
    iget-object v7, p0, Lcom/example/musicplayer/AlbumOverlay$RowAdapter;->this$0:Lcom/example/musicplayer/AlbumOverlay;

    iget-object v8, v0, Lcom/example/musicplayer/AlbumOverlay$Track;->title:Ljava/lang/String;

    const/high16 v9, 0x41700000    # 15.0f

    const v10, -0xd0b08

    # invokes: Lcom/example/musicplayer/AlbumOverlay;->label(Ljava/lang/String;FIZ)Landroid/widget/TextView;
    invoke-static {v7, v8, v9, v10, v3}, Lcom/example/musicplayer/AlbumOverlay;->access$3300(Lcom/example/musicplayer/AlbumOverlay;Ljava/lang/String;FIZ)Landroid/widget/TextView;

    move-result-object v7

    .line 1023
    invoke-virtual {v7, v5}, Landroid/widget/TextView;->setSingleLine(Z)V

    .line 1024
    sget-object v8, Landroid/text/TextUtils$TruncateAt;->END:Landroid/text/TextUtils$TruncateAt;

    invoke-virtual {v7, v8}, Landroid/widget/TextView;->setEllipsize(Landroid/text/TextUtils$TruncateAt;)V

    .line 1025
    invoke-virtual {v4, v7}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V

    .line 1027
    iget-object v7, p0, Lcom/example/musicplayer/AlbumOverlay$RowAdapter;->this$0:Lcom/example/musicplayer/AlbumOverlay;

    new-instance v8, Ljava/lang/StringBuilder;

    const-string v9, "Bookmark at "

    invoke-direct {v8, v9}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    # invokes: Lcom/example/musicplayer/AlbumOverlay;->formatDuration(J)Ljava/lang/String;
    invoke-static {v1, v2}, Lcom/example/musicplayer/AlbumOverlay;->access$3000(J)Ljava/lang/String;

    move-result-object v9

    invoke-virtual {v8, v9}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v9, " \u00b7 "

    invoke-virtual {v8, v9}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget-object v9, v0, Lcom/example/musicplayer/AlbumOverlay$Track;->artist:Ljava/lang/String;

    invoke-virtual {v8, v9}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v8}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v8

    const/high16 v9, 0x41400000    # 12.0f

    const v10, -0x655c51

    # invokes: Lcom/example/musicplayer/AlbumOverlay;->label(Ljava/lang/String;FIZ)Landroid/widget/TextView;
    invoke-static {v7, v8, v9, v10, v3}, Lcom/example/musicplayer/AlbumOverlay;->access$3300(Lcom/example/musicplayer/AlbumOverlay;Ljava/lang/String;FIZ)Landroid/widget/TextView;

    move-result-object v7

    .line 1028
    invoke-virtual {v7, v5}, Landroid/widget/TextView;->setSingleLine(Z)V

    .line 1029
    sget-object v8, Landroid/text/TextUtils$TruncateAt;->END:Landroid/text/TextUtils$TruncateAt;

    invoke-virtual {v7, v8}, Landroid/widget/TextView;->setEllipsize(Landroid/text/TextUtils$TruncateAt;)V

    .line 1030
    iget-object v8, p0, Lcom/example/musicplayer/AlbumOverlay$RowAdapter;->this$0:Lcom/example/musicplayer/AlbumOverlay;

    const/4 v11, 0x2

    # invokes: Lcom/example/musicplayer/AlbumOverlay;->dp(I)I
    invoke-static {v8, v11}, Lcom/example/musicplayer/AlbumOverlay;->access$3200(Lcom/example/musicplayer/AlbumOverlay;I)I

    move-result v8

    invoke-virtual {v7, v3, v8, v3, v3}, Landroid/widget/TextView;->setPadding(IIII)V

    .line 1031
    invoke-virtual {v4, v7}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V

    .line 1033
    iget-object v4, p0, Lcom/example/musicplayer/AlbumOverlay$RowAdapter;->this$0:Lcom/example/musicplayer/AlbumOverlay;

    iget-wide v7, v0, Lcom/example/musicplayer/AlbumOverlay$Track;->duration:J

    # invokes: Lcom/example/musicplayer/AlbumOverlay;->formatDuration(J)Ljava/lang/String;
    invoke-static {v7, v8}, Lcom/example/musicplayer/AlbumOverlay;->access$3000(J)Ljava/lang/String;

    move-result-object v7

    # invokes: Lcom/example/musicplayer/AlbumOverlay;->label(Ljava/lang/String;FIZ)Landroid/widget/TextView;
    invoke-static {v4, v7, v9, v10, v3}, Lcom/example/musicplayer/AlbumOverlay;->access$3300(Lcom/example/musicplayer/AlbumOverlay;Ljava/lang/String;FIZ)Landroid/widget/TextView;

    move-result-object v4

    .line 1034
    invoke-virtual {p1, v4}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V

    .line 1036
    iget-object v4, p0, Lcom/example/musicplayer/AlbumOverlay$RowAdapter;->this$0:Lcom/example/musicplayer/AlbumOverlay;

    const-string v7, "\u00d7"

    const/high16 v8, 0x41a00000    # 20.0f

    # invokes: Lcom/example/musicplayer/AlbumOverlay;->label(Ljava/lang/String;FIZ)Landroid/widget/TextView;
    invoke-static {v4, v7, v8, v10, v5}, Lcom/example/musicplayer/AlbumOverlay;->access$3300(Lcom/example/musicplayer/AlbumOverlay;Ljava/lang/String;FIZ)Landroid/widget/TextView;

    move-result-object v4

    .line 1037
    iget-object v5, p0, Lcom/example/musicplayer/AlbumOverlay$RowAdapter;->this$0:Lcom/example/musicplayer/AlbumOverlay;

    # invokes: Lcom/example/musicplayer/AlbumOverlay;->dp(I)I
    invoke-static {v5, v6}, Lcom/example/musicplayer/AlbumOverlay;->access$3200(Lcom/example/musicplayer/AlbumOverlay;I)I

    move-result v5

    iget-object v6, p0, Lcom/example/musicplayer/AlbumOverlay$RowAdapter;->this$0:Lcom/example/musicplayer/AlbumOverlay;

    # invokes: Lcom/example/musicplayer/AlbumOverlay;->dp(I)I
    invoke-static {v6, v11}, Lcom/example/musicplayer/AlbumOverlay;->access$3200(Lcom/example/musicplayer/AlbumOverlay;I)I

    move-result v6

    invoke-virtual {v4, v5, v3, v6, v3}, Landroid/widget/TextView;->setPadding(IIII)V

    .line 1038
    new-instance v3, Lcom/example/musicplayer/AlbumOverlay$RowAdapter$2;

    invoke-direct {v3, p0, v0, v1, v2}, Lcom/example/musicplayer/AlbumOverlay$RowAdapter$2;-><init>(Lcom/example/musicplayer/AlbumOverlay$RowAdapter;Lcom/example/musicplayer/AlbumOverlay$Track;J)V

    invoke-virtual {v4, v3}, Landroid/widget/TextView;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    .line 1044
    invoke-virtual {p1, v4}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V

    .line 1046
    new-instance v3, Lcom/example/musicplayer/AlbumOverlay$RowAdapter$3;

    invoke-direct {v3, p0, v0, v1, v2}, Lcom/example/musicplayer/AlbumOverlay$RowAdapter$3;-><init>(Lcom/example/musicplayer/AlbumOverlay$RowAdapter;Lcom/example/musicplayer/AlbumOverlay$Track;J)V

    invoke-virtual {p1, v3}, Landroid/widget/LinearLayout;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    return-object p1
.end method

.method private buildTrackRow()Landroid/widget/LinearLayout;
    .registers 12

    .line 1275
    new-instance v0, Landroid/widget/LinearLayout;

    iget-object v1, p0, Lcom/example/musicplayer/AlbumOverlay$RowAdapter;->this$0:Lcom/example/musicplayer/AlbumOverlay;

    invoke-virtual {v1}, Lcom/example/musicplayer/AlbumOverlay;->getContext()Landroid/content/Context;

    move-result-object v1

    invoke-direct {v0, v1}, Landroid/widget/LinearLayout;-><init>(Landroid/content/Context;)V

    const/4 v1, 0x0

    .line 1276
    invoke-virtual {v0, v1}, Landroid/widget/LinearLayout;->setOrientation(I)V

    const/16 v2, 0x10

    .line 1277
    invoke-virtual {v0, v2}, Landroid/widget/LinearLayout;->setGravity(I)V

    .line 1278
    iget-object v2, p0, Lcom/example/musicplayer/AlbumOverlay$RowAdapter;->this$0:Lcom/example/musicplayer/AlbumOverlay;

    const/16 v3, 0x14

    # invokes: Lcom/example/musicplayer/AlbumOverlay;->dp(I)I
    invoke-static {v2, v3}, Lcom/example/musicplayer/AlbumOverlay;->access$3200(Lcom/example/musicplayer/AlbumOverlay;I)I

    move-result v2

    iget-object v4, p0, Lcom/example/musicplayer/AlbumOverlay$RowAdapter;->this$0:Lcom/example/musicplayer/AlbumOverlay;

    const/16 v5, 0xa

    # invokes: Lcom/example/musicplayer/AlbumOverlay;->dp(I)I
    invoke-static {v4, v5}, Lcom/example/musicplayer/AlbumOverlay;->access$3200(Lcom/example/musicplayer/AlbumOverlay;I)I

    move-result v4

    iget-object v6, p0, Lcom/example/musicplayer/AlbumOverlay$RowAdapter;->this$0:Lcom/example/musicplayer/AlbumOverlay;

    # invokes: Lcom/example/musicplayer/AlbumOverlay;->dp(I)I
    invoke-static {v6, v3}, Lcom/example/musicplayer/AlbumOverlay;->access$3200(Lcom/example/musicplayer/AlbumOverlay;I)I

    move-result v3

    iget-object v6, p0, Lcom/example/musicplayer/AlbumOverlay$RowAdapter;->this$0:Lcom/example/musicplayer/AlbumOverlay;

    # invokes: Lcom/example/musicplayer/AlbumOverlay;->dp(I)I
    invoke-static {v6, v5}, Lcom/example/musicplayer/AlbumOverlay;->access$3200(Lcom/example/musicplayer/AlbumOverlay;I)I

    move-result v5

    invoke-virtual {v0, v2, v4, v3, v5}, Landroid/widget/LinearLayout;->setPadding(IIII)V

    .line 1279
    invoke-virtual {v0, v1}, Landroid/widget/LinearLayout;->setBackgroundColor(I)V

    .line 1281
    new-instance v2, Lcom/example/musicplayer/AlbumOverlay$TrackHolder;

    invoke-direct {v2}, Lcom/example/musicplayer/AlbumOverlay$TrackHolder;-><init>()V

    .line 1282
    iget-object v3, p0, Lcom/example/musicplayer/AlbumOverlay$RowAdapter;->this$0:Lcom/example/musicplayer/AlbumOverlay;

    const-string v4, ""

    const/high16 v5, 0x41480000    # 12.5f

    const v6, -0x655c51

    const/4 v7, 0x1

    # invokes: Lcom/example/musicplayer/AlbumOverlay;->label(Ljava/lang/String;FIZ)Landroid/widget/TextView;
    invoke-static {v3, v4, v5, v6, v7}, Lcom/example/musicplayer/AlbumOverlay;->access$3300(Lcom/example/musicplayer/AlbumOverlay;Ljava/lang/String;FIZ)Landroid/widget/TextView;

    move-result-object v3

    iput-object v3, v2, Lcom/example/musicplayer/AlbumOverlay$TrackHolder;->index:Landroid/widget/TextView;

    .line 1283
    new-instance v3, Landroid/widget/LinearLayout$LayoutParams;

    iget-object v5, p0, Lcom/example/musicplayer/AlbumOverlay$RowAdapter;->this$0:Lcom/example/musicplayer/AlbumOverlay;

    const/16 v8, 0x1a

    # invokes: Lcom/example/musicplayer/AlbumOverlay;->dp(I)I
    invoke-static {v5, v8}, Lcom/example/musicplayer/AlbumOverlay;->access$3200(Lcom/example/musicplayer/AlbumOverlay;I)I

    move-result v5

    const/4 v8, -0x2

    invoke-direct {v3, v5, v8}, Landroid/widget/LinearLayout$LayoutParams;-><init>(II)V

    .line 1285
    iget-object v5, v2, Lcom/example/musicplayer/AlbumOverlay$TrackHolder;->index:Landroid/widget/TextView;

    invoke-virtual {v0, v5, v3}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    .line 1287
    new-instance v3, Landroid/widget/LinearLayout;

    iget-object v5, p0, Lcom/example/musicplayer/AlbumOverlay$RowAdapter;->this$0:Lcom/example/musicplayer/AlbumOverlay;

    invoke-virtual {v5}, Lcom/example/musicplayer/AlbumOverlay;->getContext()Landroid/content/Context;

    move-result-object v5

    invoke-direct {v3, v5}, Landroid/widget/LinearLayout;-><init>(Landroid/content/Context;)V

    .line 1288
    invoke-virtual {v3, v7}, Landroid/widget/LinearLayout;->setOrientation(I)V

    .line 1289
    new-instance v5, Landroid/widget/LinearLayout$LayoutParams;

    const/high16 v9, 0x3f800000    # 1.0f

    invoke-direct {v5, v1, v8, v9}, Landroid/widget/LinearLayout$LayoutParams;-><init>(IIF)V

    invoke-virtual {v0, v3, v5}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    .line 1292
    iget-object v5, p0, Lcom/example/musicplayer/AlbumOverlay$RowAdapter;->this$0:Lcom/example/musicplayer/AlbumOverlay;

    const/high16 v8, 0x41700000    # 15.0f

    const v9, -0xd0b08

    # invokes: Lcom/example/musicplayer/AlbumOverlay;->label(Ljava/lang/String;FIZ)Landroid/widget/TextView;
    invoke-static {v5, v4, v8, v9, v1}, Lcom/example/musicplayer/AlbumOverlay;->access$3300(Lcom/example/musicplayer/AlbumOverlay;Ljava/lang/String;FIZ)Landroid/widget/TextView;

    move-result-object v5

    iput-object v5, v2, Lcom/example/musicplayer/AlbumOverlay$TrackHolder;->title:Landroid/widget/TextView;

    .line 1293
    iget-object v5, v2, Lcom/example/musicplayer/AlbumOverlay$TrackHolder;->title:Landroid/widget/TextView;

    invoke-virtual {v5, v7}, Landroid/widget/TextView;->setSingleLine(Z)V

    .line 1294
    iget-object v5, v2, Lcom/example/musicplayer/AlbumOverlay$TrackHolder;->title:Landroid/widget/TextView;

    sget-object v8, Landroid/text/TextUtils$TruncateAt;->END:Landroid/text/TextUtils$TruncateAt;

    invoke-virtual {v5, v8}, Landroid/widget/TextView;->setEllipsize(Landroid/text/TextUtils$TruncateAt;)V

    .line 1295
    iget-object v5, v2, Lcom/example/musicplayer/AlbumOverlay$TrackHolder;->title:Landroid/widget/TextView;

    invoke-virtual {v3, v5}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V

    .line 1297
    iget-object v5, p0, Lcom/example/musicplayer/AlbumOverlay$RowAdapter;->this$0:Lcom/example/musicplayer/AlbumOverlay;

    const/high16 v8, 0x41400000    # 12.0f

    # invokes: Lcom/example/musicplayer/AlbumOverlay;->label(Ljava/lang/String;FIZ)Landroid/widget/TextView;
    invoke-static {v5, v4, v8, v6, v1}, Lcom/example/musicplayer/AlbumOverlay;->access$3300(Lcom/example/musicplayer/AlbumOverlay;Ljava/lang/String;FIZ)Landroid/widget/TextView;

    move-result-object v5

    iput-object v5, v2, Lcom/example/musicplayer/AlbumOverlay$TrackHolder;->subtitle:Landroid/widget/TextView;

    .line 1298
    iget-object v5, v2, Lcom/example/musicplayer/AlbumOverlay$TrackHolder;->subtitle:Landroid/widget/TextView;

    invoke-virtual {v5, v7}, Landroid/widget/TextView;->setSingleLine(Z)V

    .line 1299
    iget-object v5, v2, Lcom/example/musicplayer/AlbumOverlay$TrackHolder;->subtitle:Landroid/widget/TextView;

    sget-object v7, Landroid/text/TextUtils$TruncateAt;->END:Landroid/text/TextUtils$TruncateAt;

    invoke-virtual {v5, v7}, Landroid/widget/TextView;->setEllipsize(Landroid/text/TextUtils$TruncateAt;)V

    .line 1300
    iget-object v5, v2, Lcom/example/musicplayer/AlbumOverlay$TrackHolder;->subtitle:Landroid/widget/TextView;

    iget-object v7, p0, Lcom/example/musicplayer/AlbumOverlay$RowAdapter;->this$0:Lcom/example/musicplayer/AlbumOverlay;

    const/4 v9, 0x2

    # invokes: Lcom/example/musicplayer/AlbumOverlay;->dp(I)I
    invoke-static {v7, v9}, Lcom/example/musicplayer/AlbumOverlay;->access$3200(Lcom/example/musicplayer/AlbumOverlay;I)I

    move-result v7

    invoke-virtual {v5, v1, v7, v1, v1}, Landroid/widget/TextView;->setPadding(IIII)V

    .line 1301
    iget-object v5, v2, Lcom/example/musicplayer/AlbumOverlay$TrackHolder;->subtitle:Landroid/widget/TextView;

    invoke-virtual {v3, v5}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V

    .line 1303
    iget-object v3, p0, Lcom/example/musicplayer/AlbumOverlay$RowAdapter;->this$0:Lcom/example/musicplayer/AlbumOverlay;

    const-string v5, "\ud83d\udd16"

    const v7, -0x83a301

    # invokes: Lcom/example/musicplayer/AlbumOverlay;->label(Ljava/lang/String;FIZ)Landroid/widget/TextView;
    invoke-static {v3, v5, v8, v7, v1}, Lcom/example/musicplayer/AlbumOverlay;->access$3300(Lcom/example/musicplayer/AlbumOverlay;Ljava/lang/String;FIZ)Landroid/widget/TextView;

    move-result-object v3

    iput-object v3, v2, Lcom/example/musicplayer/AlbumOverlay$TrackHolder;->marker:Landroid/widget/TextView;

    .line 1304
    iget-object v3, v2, Lcom/example/musicplayer/AlbumOverlay$TrackHolder;->marker:Landroid/widget/TextView;

    iget-object v5, p0, Lcom/example/musicplayer/AlbumOverlay$RowAdapter;->this$0:Lcom/example/musicplayer/AlbumOverlay;

    const/16 v7, 0x8

    # invokes: Lcom/example/musicplayer/AlbumOverlay;->dp(I)I
    invoke-static {v5, v7}, Lcom/example/musicplayer/AlbumOverlay;->access$3200(Lcom/example/musicplayer/AlbumOverlay;I)I

    move-result v5

    iget-object v9, p0, Lcom/example/musicplayer/AlbumOverlay$RowAdapter;->this$0:Lcom/example/musicplayer/AlbumOverlay;

    const/4 v10, 0x6

    # invokes: Lcom/example/musicplayer/AlbumOverlay;->dp(I)I
    invoke-static {v9, v10}, Lcom/example/musicplayer/AlbumOverlay;->access$3200(Lcom/example/musicplayer/AlbumOverlay;I)I

    move-result v9

    invoke-virtual {v3, v5, v1, v9, v1}, Landroid/widget/TextView;->setPadding(IIII)V

    .line 1305
    iget-object v3, v2, Lcom/example/musicplayer/AlbumOverlay$TrackHolder;->marker:Landroid/widget/TextView;

    invoke-virtual {v3, v7}, Landroid/widget/TextView;->setVisibility(I)V

    .line 1306
    iget-object v3, v2, Lcom/example/musicplayer/AlbumOverlay$TrackHolder;->marker:Landroid/widget/TextView;

    invoke-virtual {v0, v3}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V

    .line 1308
    iget-object v3, p0, Lcom/example/musicplayer/AlbumOverlay$RowAdapter;->this$0:Lcom/example/musicplayer/AlbumOverlay;

    # invokes: Lcom/example/musicplayer/AlbumOverlay;->label(Ljava/lang/String;FIZ)Landroid/widget/TextView;
    invoke-static {v3, v4, v8, v6, v1}, Lcom/example/musicplayer/AlbumOverlay;->access$3300(Lcom/example/musicplayer/AlbumOverlay;Ljava/lang/String;FIZ)Landroid/widget/TextView;

    move-result-object v1

    iput-object v1, v2, Lcom/example/musicplayer/AlbumOverlay$TrackHolder;->duration:Landroid/widget/TextView;

    .line 1309
    iget-object v1, v2, Lcom/example/musicplayer/AlbumOverlay$TrackHolder;->duration:Landroid/widget/TextView;

    invoke-virtual {v0, v1}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V

    .line 1311
    invoke-virtual {v0, v2}, Landroid/widget/LinearLayout;->setTag(Ljava/lang/Object;)V

    return-object v0
.end method

.method private confirmRemoveBookmark(JJ)V
    .registers 12

    .line 1058
    new-instance v0, Landroid/app/AlertDialog$Builder;

    iget-object v1, p0, Lcom/example/musicplayer/AlbumOverlay$RowAdapter;->this$0:Lcom/example/musicplayer/AlbumOverlay;

    invoke-virtual {v1}, Lcom/example/musicplayer/AlbumOverlay;->getContext()Landroid/content/Context;

    move-result-object v1

    invoke-direct {v0, v1}, Landroid/app/AlertDialog$Builder;-><init>(Landroid/content/Context;)V

    new-instance v1, Ljava/lang/StringBuilder;

    const-string v2, "Remove bookmark at "

    invoke-direct {v1, v2}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    .line 1059
    # invokes: Lcom/example/musicplayer/AlbumOverlay;->formatDuration(J)Ljava/lang/String;
    invoke-static {p3, p4}, Lcom/example/musicplayer/AlbumOverlay;->access$3000(J)Ljava/lang/String;

    move-result-object v2

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v2, "?"

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v0, v1}, Landroid/app/AlertDialog$Builder;->setTitle(Ljava/lang/CharSequence;)Landroid/app/AlertDialog$Builder;

    move-result-object v0

    new-instance v1, Lcom/example/musicplayer/AlbumOverlay$RowAdapter$4;

    move-object v2, p0

    move-wide v3, p1

    move-wide v5, p3

    invoke-direct/range {v1 .. v6}, Lcom/example/musicplayer/AlbumOverlay$RowAdapter$4;-><init>(Lcom/example/musicplayer/AlbumOverlay$RowAdapter;JJ)V

    .line 1060
    const-string p1, "Remove"

    invoke-virtual {v0, p1, v1}, Landroid/app/AlertDialog$Builder;->setPositiveButton(Ljava/lang/CharSequence;Landroid/content/DialogInterface$OnClickListener;)Landroid/app/AlertDialog$Builder;

    move-result-object p1

    const-string p2, "Cancel"

    const/4 p3, 0x0

    .line 1066
    invoke-virtual {p1, p2, p3}, Landroid/app/AlertDialog$Builder;->setNegativeButton(Ljava/lang/CharSequence;Landroid/content/DialogInterface$OnClickListener;)Landroid/app/AlertDialog$Builder;

    move-result-object p1

    .line 1067
    invoke-virtual {p1}, Landroid/app/AlertDialog$Builder;->show()Landroid/app/AlertDialog;

    return-void
.end method

.method private folderRow(I)Landroid/widget/LinearLayout;
    .registers 10

    .line 1224
    iget-object v0, p0, Lcom/example/musicplayer/AlbumOverlay$RowAdapter;->this$0:Lcom/example/musicplayer/AlbumOverlay;

    # getter for: Lcom/example/musicplayer/AlbumOverlay;->folders:Ljava/util/List;
    invoke-static {v0}, Lcom/example/musicplayer/AlbumOverlay;->access$2800(Lcom/example/musicplayer/AlbumOverlay;)Ljava/util/List;

    move-result-object v0

    invoke-interface {v0, p1}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object p1

    check-cast p1, Lcom/example/musicplayer/AlbumOverlay$Folder;

    .line 1225
    new-instance v0, Landroid/widget/LinearLayout;

    iget-object v1, p0, Lcom/example/musicplayer/AlbumOverlay$RowAdapter;->this$0:Lcom/example/musicplayer/AlbumOverlay;

    invoke-virtual {v1}, Lcom/example/musicplayer/AlbumOverlay;->getContext()Landroid/content/Context;

    move-result-object v1

    invoke-direct {v0, v1}, Landroid/widget/LinearLayout;-><init>(Landroid/content/Context;)V

    const/4 v1, 0x0

    .line 1226
    invoke-virtual {v0, v1}, Landroid/widget/LinearLayout;->setOrientation(I)V

    const/16 v2, 0x10

    .line 1227
    invoke-virtual {v0, v2}, Landroid/widget/LinearLayout;->setGravity(I)V

    .line 1228
    iget-object v2, p0, Lcom/example/musicplayer/AlbumOverlay$RowAdapter;->this$0:Lcom/example/musicplayer/AlbumOverlay;

    const/16 v3, 0x14

    # invokes: Lcom/example/musicplayer/AlbumOverlay;->dp(I)I
    invoke-static {v2, v3}, Lcom/example/musicplayer/AlbumOverlay;->access$3200(Lcom/example/musicplayer/AlbumOverlay;I)I

    move-result v2

    iget-object v4, p0, Lcom/example/musicplayer/AlbumOverlay$RowAdapter;->this$0:Lcom/example/musicplayer/AlbumOverlay;

    const/16 v5, 0xc

    # invokes: Lcom/example/musicplayer/AlbumOverlay;->dp(I)I
    invoke-static {v4, v5}, Lcom/example/musicplayer/AlbumOverlay;->access$3200(Lcom/example/musicplayer/AlbumOverlay;I)I

    move-result v4

    iget-object v6, p0, Lcom/example/musicplayer/AlbumOverlay$RowAdapter;->this$0:Lcom/example/musicplayer/AlbumOverlay;

    # invokes: Lcom/example/musicplayer/AlbumOverlay;->dp(I)I
    invoke-static {v6, v3}, Lcom/example/musicplayer/AlbumOverlay;->access$3200(Lcom/example/musicplayer/AlbumOverlay;I)I

    move-result v3

    iget-object v6, p0, Lcom/example/musicplayer/AlbumOverlay$RowAdapter;->this$0:Lcom/example/musicplayer/AlbumOverlay;

    # invokes: Lcom/example/musicplayer/AlbumOverlay;->dp(I)I
    invoke-static {v6, v5}, Lcom/example/musicplayer/AlbumOverlay;->access$3200(Lcom/example/musicplayer/AlbumOverlay;I)I

    move-result v5

    invoke-virtual {v0, v2, v4, v3, v5}, Landroid/widget/LinearLayout;->setPadding(IIII)V

    .line 1230
    iget-object v2, p0, Lcom/example/musicplayer/AlbumOverlay$RowAdapter;->this$0:Lcom/example/musicplayer/AlbumOverlay;

    const-string v3, "\ud83d\udcc1"

    const/high16 v4, 0x41900000    # 18.0f

    const v5, -0x83a301

    const/4 v6, 0x1

    # invokes: Lcom/example/musicplayer/AlbumOverlay;->label(Ljava/lang/String;FIZ)Landroid/widget/TextView;
    invoke-static {v2, v3, v4, v5, v6}, Lcom/example/musicplayer/AlbumOverlay;->access$3300(Lcom/example/musicplayer/AlbumOverlay;Ljava/lang/String;FIZ)Landroid/widget/TextView;

    move-result-object v2

    const/16 v3, 0x11

    .line 1231
    invoke-virtual {v2, v3}, Landroid/widget/TextView;->setGravity(I)V

    .line 1232
    new-instance v3, Landroid/widget/LinearLayout$LayoutParams;

    iget-object v4, p0, Lcom/example/musicplayer/AlbumOverlay$RowAdapter;->this$0:Lcom/example/musicplayer/AlbumOverlay;

    const/16 v5, 0x28

    # invokes: Lcom/example/musicplayer/AlbumOverlay;->dp(I)I
    invoke-static {v4, v5}, Lcom/example/musicplayer/AlbumOverlay;->access$3200(Lcom/example/musicplayer/AlbumOverlay;I)I

    move-result v4

    iget-object v7, p0, Lcom/example/musicplayer/AlbumOverlay$RowAdapter;->this$0:Lcom/example/musicplayer/AlbumOverlay;

    # invokes: Lcom/example/musicplayer/AlbumOverlay;->dp(I)I
    invoke-static {v7, v5}, Lcom/example/musicplayer/AlbumOverlay;->access$3200(Lcom/example/musicplayer/AlbumOverlay;I)I

    move-result v5

    invoke-direct {v3, v4, v5}, Landroid/widget/LinearLayout$LayoutParams;-><init>(II)V

    invoke-virtual {v0, v2, v3}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    .line 1234
    new-instance v2, Landroid/widget/LinearLayout;

    iget-object v3, p0, Lcom/example/musicplayer/AlbumOverlay$RowAdapter;->this$0:Lcom/example/musicplayer/AlbumOverlay;

    invoke-virtual {v3}, Lcom/example/musicplayer/AlbumOverlay;->getContext()Landroid/content/Context;

    move-result-object v3

    invoke-direct {v2, v3}, Landroid/widget/LinearLayout;-><init>(Landroid/content/Context;)V

    .line 1235
    invoke-virtual {v2, v6}, Landroid/widget/LinearLayout;->setOrientation(I)V

    .line 1236
    new-instance v3, Landroid/widget/LinearLayout$LayoutParams;

    const/4 v4, -0x2

    const/high16 v5, 0x3f800000    # 1.0f

    invoke-direct {v3, v1, v4, v5}, Landroid/widget/LinearLayout$LayoutParams;-><init>(IIF)V

    .line 1238
    iget-object v4, p0, Lcom/example/musicplayer/AlbumOverlay$RowAdapter;->this$0:Lcom/example/musicplayer/AlbumOverlay;

    const/16 v5, 0xe

    # invokes: Lcom/example/musicplayer/AlbumOverlay;->dp(I)I
    invoke-static {v4, v5}, Lcom/example/musicplayer/AlbumOverlay;->access$3200(Lcom/example/musicplayer/AlbumOverlay;I)I

    move-result v4

    iput v4, v3, Landroid/widget/LinearLayout$LayoutParams;->leftMargin:I

    .line 1239
    invoke-virtual {v0, v2, v3}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    .line 1241
    iget-object v3, p0, Lcom/example/musicplayer/AlbumOverlay$RowAdapter;->this$0:Lcom/example/musicplayer/AlbumOverlay;

    iget-object v4, p1, Lcom/example/musicplayer/AlbumOverlay$Folder;->path:Ljava/lang/String;

    # invokes: Lcom/example/musicplayer/AlbumOverlay;->folderName(Ljava/lang/String;)Ljava/lang/String;
    invoke-static {v4}, Lcom/example/musicplayer/AlbumOverlay;->access$4100(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v4

    const/high16 v5, 0x41800000    # 16.0f

    const v7, -0xd0b08

    # invokes: Lcom/example/musicplayer/AlbumOverlay;->label(Ljava/lang/String;FIZ)Landroid/widget/TextView;
    invoke-static {v3, v4, v5, v7, v6}, Lcom/example/musicplayer/AlbumOverlay;->access$3300(Lcom/example/musicplayer/AlbumOverlay;Ljava/lang/String;FIZ)Landroid/widget/TextView;

    move-result-object v3

    .line 1242
    invoke-virtual {v3, v6}, Landroid/widget/TextView;->setSingleLine(Z)V

    .line 1243
    sget-object v4, Landroid/text/TextUtils$TruncateAt;->END:Landroid/text/TextUtils$TruncateAt;

    invoke-virtual {v3, v4}, Landroid/widget/TextView;->setEllipsize(Landroid/text/TextUtils$TruncateAt;)V

    .line 1244
    invoke-virtual {v2, v3}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V

    .line 1246
    iget-object v3, p0, Lcom/example/musicplayer/AlbumOverlay$RowAdapter;->this$0:Lcom/example/musicplayer/AlbumOverlay;

    new-instance v4, Ljava/lang/StringBuilder;

    invoke-direct {v4}, Ljava/lang/StringBuilder;-><init>()V

    iget-object v5, p1, Lcom/example/musicplayer/AlbumOverlay$Folder;->tracks:Ljava/util/List;

    invoke-interface {v5}, Ljava/util/List;->size()I

    move-result v5

    invoke-virtual {v4, v5}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    iget-object v5, p1, Lcom/example/musicplayer/AlbumOverlay$Folder;->tracks:Ljava/util/List;

    invoke-interface {v5}, Ljava/util/List;->size()I

    move-result v5

    if-ne v5, v6, :cond_c2

    const-string v5, " song"

    goto :goto_c4

    :cond_c2
    const-string v5, " songs"

    :goto_c4
    invoke-virtual {v4, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v5, " \u00b7 "

    invoke-virtual {v4, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget-object v5, p1, Lcom/example/musicplayer/AlbumOverlay$Folder;->path:Ljava/lang/String;

    invoke-virtual {v4, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v4}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v4

    const/high16 v5, 0x41380000    # 11.5f

    const v7, -0x655c51

    # invokes: Lcom/example/musicplayer/AlbumOverlay;->label(Ljava/lang/String;FIZ)Landroid/widget/TextView;
    invoke-static {v3, v4, v5, v7, v1}, Lcom/example/musicplayer/AlbumOverlay;->access$3300(Lcom/example/musicplayer/AlbumOverlay;Ljava/lang/String;FIZ)Landroid/widget/TextView;

    move-result-object v3

    .line 1248
    invoke-virtual {v3, v6}, Landroid/widget/TextView;->setSingleLine(Z)V

    .line 1249
    sget-object v4, Landroid/text/TextUtils$TruncateAt;->MIDDLE:Landroid/text/TextUtils$TruncateAt;

    invoke-virtual {v3, v4}, Landroid/widget/TextView;->setEllipsize(Landroid/text/TextUtils$TruncateAt;)V

    .line 1250
    iget-object v4, p0, Lcom/example/musicplayer/AlbumOverlay$RowAdapter;->this$0:Lcom/example/musicplayer/AlbumOverlay;

    const/4 v5, 0x3

    # invokes: Lcom/example/musicplayer/AlbumOverlay;->dp(I)I
    invoke-static {v4, v5}, Lcom/example/musicplayer/AlbumOverlay;->access$3200(Lcom/example/musicplayer/AlbumOverlay;I)I

    move-result v4

    invoke-virtual {v3, v1, v4, v1, v1}, Landroid/widget/TextView;->setPadding(IIII)V

    .line 1251
    invoke-virtual {v2, v3}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V

    .line 1253
    iget-object v2, p0, Lcom/example/musicplayer/AlbumOverlay$RowAdapter;->this$0:Lcom/example/musicplayer/AlbumOverlay;

    const-string v3, "\u203a"

    const/high16 v4, 0x41b00000    # 22.0f

    # invokes: Lcom/example/musicplayer/AlbumOverlay;->label(Ljava/lang/String;FIZ)Landroid/widget/TextView;
    invoke-static {v2, v3, v4, v7, v1}, Lcom/example/musicplayer/AlbumOverlay;->access$3300(Lcom/example/musicplayer/AlbumOverlay;Ljava/lang/String;FIZ)Landroid/widget/TextView;

    move-result-object v2

    .line 1254
    iget-object v3, p0, Lcom/example/musicplayer/AlbumOverlay$RowAdapter;->this$0:Lcom/example/musicplayer/AlbumOverlay;

    const/16 v4, 0x8

    # invokes: Lcom/example/musicplayer/AlbumOverlay;->dp(I)I
    invoke-static {v3, v4}, Lcom/example/musicplayer/AlbumOverlay;->access$3200(Lcom/example/musicplayer/AlbumOverlay;I)I

    move-result v3

    invoke-virtual {v2, v3, v1, v1, v1}, Landroid/widget/TextView;->setPadding(IIII)V

    .line 1255
    invoke-virtual {v0, v2}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V

    .line 1258
    new-instance v1, Lcom/example/musicplayer/AlbumOverlay$RowAdapter$9;

    invoke-direct {v1, p0, p1}, Lcom/example/musicplayer/AlbumOverlay$RowAdapter$9;-><init>(Lcom/example/musicplayer/AlbumOverlay$RowAdapter;Lcom/example/musicplayer/AlbumOverlay$Folder;)V

    invoke-virtual {v0, v1}, Landroid/widget/LinearLayout;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    .line 1264
    new-instance v1, Lcom/example/musicplayer/AlbumOverlay$RowAdapter$10;

    invoke-direct {v1, p0, p1}, Lcom/example/musicplayer/AlbumOverlay$RowAdapter$10;-><init>(Lcom/example/musicplayer/AlbumOverlay$RowAdapter;Lcom/example/musicplayer/AlbumOverlay$Folder;)V

    invoke-virtual {v0, v1}, Landroid/widget/LinearLayout;->setOnLongClickListener(Landroid/view/View$OnLongClickListener;)V

    return-object v0
.end method

.method private removeBookmark(JJ)V
    .registers 10

    .line 1072
    const-string v0, "bookmarked_song_ids"

    .line 0
    const-string v1, "bookmarks_"

    .line 1072
    :try_start_4
    iget-object v2, p0, Lcom/example/musicplayer/AlbumOverlay$RowAdapter;->this$0:Lcom/example/musicplayer/AlbumOverlay;

    invoke-virtual {v2}, Lcom/example/musicplayer/AlbumOverlay;->getContext()Landroid/content/Context;

    move-result-object v2

    const-string v3, "MusicPrefs"

    const/4 v4, 0x0

    .line 1073
    invoke-virtual {v2, v3, v4}, Landroid/content/Context;->getSharedPreferences(Ljava/lang/String;I)Landroid/content/SharedPreferences;

    move-result-object v2

    .line 1074
    new-instance v3, Ljava/lang/StringBuilder;

    invoke-direct {v3, v1}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v3, p1, p2}, Ljava/lang/StringBuilder;->append(J)Ljava/lang/StringBuilder;

    invoke-virtual {v3}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v3

    sget-object v4, Ljava/util/Collections;->EMPTY_SET:Ljava/util/Set;

    invoke-interface {v2, v3, v4}, Landroid/content/SharedPreferences;->getStringSet(Ljava/lang/String;Ljava/util/Set;)Ljava/util/Set;

    move-result-object v3

    .line 1075
    new-instance v4, Ljava/util/HashSet;

    invoke-direct {v4}, Ljava/util/HashSet;-><init>()V

    if-eqz v3, :cond_2d

    .line 1077
    invoke-virtual {v4, v3}, Ljava/util/HashSet;->addAll(Ljava/util/Collection;)Z

    .line 1079
    :cond_2d
    invoke-static {p3, p4}, Ljava/lang/String;->valueOf(J)Ljava/lang/String;

    move-result-object p3

    invoke-virtual {v4, p3}, Ljava/util/HashSet;->remove(Ljava/lang/Object;)Z

    .line 1080
    sget-object p3, Ljava/util/Collections;->EMPTY_SET:Ljava/util/Set;

    invoke-interface {v2, v0, p3}, Landroid/content/SharedPreferences;->getStringSet(Ljava/lang/String;Ljava/util/Set;)Ljava/util/Set;

    move-result-object p3

    .line 1081
    new-instance p4, Ljava/util/HashSet;

    invoke-direct {p4}, Ljava/util/HashSet;-><init>()V

    if-eqz p3, :cond_44

    .line 1083
    invoke-virtual {p4, p3}, Ljava/util/HashSet;->addAll(Ljava/util/Collection;)Z

    .line 1085
    :cond_44
    invoke-interface {v2}, Landroid/content/SharedPreferences;->edit()Landroid/content/SharedPreferences$Editor;

    move-result-object p3

    .line 1086
    invoke-virtual {v4}, Ljava/util/HashSet;->isEmpty()Z

    move-result v2

    if-eqz v2, :cond_65

    .line 1087
    new-instance v2, Ljava/lang/StringBuilder;

    invoke-direct {v2, v1}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v2, p1, p2}, Ljava/lang/StringBuilder;->append(J)Ljava/lang/StringBuilder;

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-interface {p3, v1}, Landroid/content/SharedPreferences$Editor;->remove(Ljava/lang/String;)Landroid/content/SharedPreferences$Editor;

    .line 1088
    invoke-static {p1, p2}, Ljava/lang/String;->valueOf(J)Ljava/lang/String;

    move-result-object p1

    invoke-virtual {p4, p1}, Ljava/util/HashSet;->remove(Ljava/lang/Object;)Z

    goto :goto_74

    .line 1090
    :cond_65
    new-instance v2, Ljava/lang/StringBuilder;

    invoke-direct {v2, v1}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v2, p1, p2}, Ljava/lang/StringBuilder;->append(J)Ljava/lang/StringBuilder;

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    invoke-interface {p3, p1, v4}, Landroid/content/SharedPreferences$Editor;->putStringSet(Ljava/lang/String;Ljava/util/Set;)Landroid/content/SharedPreferences$Editor;

    .line 1092
    :goto_74
    invoke-interface {p3, v0, p4}, Landroid/content/SharedPreferences$Editor;->putStringSet(Ljava/lang/String;Ljava/util/Set;)Landroid/content/SharedPreferences$Editor;

    move-result-object p1

    invoke-interface {p1}, Landroid/content/SharedPreferences$Editor;->apply()V
    :try_end_7b
    .catchall {:try_start_4 .. :try_end_7b} :catchall_88

    .line 1094
    :try_start_7b
    invoke-static {}, Lcom/example/musicplayer/BookmarkStore;->notifyChanged()V
    :try_end_7e
    .catchall {:try_start_7b .. :try_end_7e} :catchall_7e

    .line 1097
    :catchall_7e
    :try_start_7e
    iget-object p1, p0, Lcom/example/musicplayer/AlbumOverlay$RowAdapter;->this$0:Lcom/example/musicplayer/AlbumOverlay;

    # invokes: Lcom/example/musicplayer/AlbumOverlay;->readBookmarks()V
    invoke-static {p1}, Lcom/example/musicplayer/AlbumOverlay;->access$2200(Lcom/example/musicplayer/AlbumOverlay;)V

    .line 1098
    iget-object p1, p0, Lcom/example/musicplayer/AlbumOverlay$RowAdapter;->this$0:Lcom/example/musicplayer/AlbumOverlay;

    # invokes: Lcom/example/musicplayer/AlbumOverlay;->showBookmarks()V
    invoke-static {p1}, Lcom/example/musicplayer/AlbumOverlay;->access$900(Lcom/example/musicplayer/AlbumOverlay;)V
    :try_end_88
    .catchall {:try_start_7e .. :try_end_88} :catchall_88

    :catchall_88
    return-void
.end method


# virtual methods
.method public getCount()I
    .registers 3

    .line 939
    iget-object v0, p0, Lcom/example/musicplayer/AlbumOverlay$RowAdapter;->this$0:Lcom/example/musicplayer/AlbumOverlay;

    # getter for: Lcom/example/musicplayer/AlbumOverlay;->mode:I
    invoke-static {v0}, Lcom/example/musicplayer/AlbumOverlay;->access$1600(Lcom/example/musicplayer/AlbumOverlay;)I

    move-result v0

    if-nez v0, :cond_13

    .line 940
    iget-object v0, p0, Lcom/example/musicplayer/AlbumOverlay$RowAdapter;->this$0:Lcom/example/musicplayer/AlbumOverlay;

    # getter for: Lcom/example/musicplayer/AlbumOverlay;->albums:Ljava/util/List;
    invoke-static {v0}, Lcom/example/musicplayer/AlbumOverlay;->access$1800(Lcom/example/musicplayer/AlbumOverlay;)Ljava/util/List;

    move-result-object v0

    invoke-interface {v0}, Ljava/util/List;->size()I

    move-result v0

    return v0

    .line 942
    :cond_13
    iget-object v0, p0, Lcom/example/musicplayer/AlbumOverlay$RowAdapter;->this$0:Lcom/example/musicplayer/AlbumOverlay;

    # getter for: Lcom/example/musicplayer/AlbumOverlay;->mode:I
    invoke-static {v0}, Lcom/example/musicplayer/AlbumOverlay;->access$1600(Lcom/example/musicplayer/AlbumOverlay;)I

    move-result v0

    const/4 v1, 0x3

    if-ne v0, v1, :cond_27

    .line 943
    iget-object v0, p0, Lcom/example/musicplayer/AlbumOverlay$RowAdapter;->this$0:Lcom/example/musicplayer/AlbumOverlay;

    # getter for: Lcom/example/musicplayer/AlbumOverlay;->artists:Ljava/util/List;
    invoke-static {v0}, Lcom/example/musicplayer/AlbumOverlay;->access$2700(Lcom/example/musicplayer/AlbumOverlay;)Ljava/util/List;

    move-result-object v0

    invoke-interface {v0}, Ljava/util/List;->size()I

    move-result v0

    return v0

    .line 945
    :cond_27
    iget-object v0, p0, Lcom/example/musicplayer/AlbumOverlay$RowAdapter;->this$0:Lcom/example/musicplayer/AlbumOverlay;

    # getter for: Lcom/example/musicplayer/AlbumOverlay;->mode:I
    invoke-static {v0}, Lcom/example/musicplayer/AlbumOverlay;->access$1600(Lcom/example/musicplayer/AlbumOverlay;)I

    move-result v0

    const/4 v1, 0x4

    if-ne v0, v1, :cond_3b

    .line 946
    iget-object v0, p0, Lcom/example/musicplayer/AlbumOverlay$RowAdapter;->this$0:Lcom/example/musicplayer/AlbumOverlay;

    # getter for: Lcom/example/musicplayer/AlbumOverlay;->folders:Ljava/util/List;
    invoke-static {v0}, Lcom/example/musicplayer/AlbumOverlay;->access$2800(Lcom/example/musicplayer/AlbumOverlay;)Ljava/util/List;

    move-result-object v0

    invoke-interface {v0}, Ljava/util/List;->size()I

    move-result v0

    return v0

    .line 948
    :cond_3b
    iget-object v0, p0, Lcom/example/musicplayer/AlbumOverlay$RowAdapter;->this$0:Lcom/example/musicplayer/AlbumOverlay;

    # getter for: Lcom/example/musicplayer/AlbumOverlay;->mode:I
    invoke-static {v0}, Lcom/example/musicplayer/AlbumOverlay;->access$1600(Lcom/example/musicplayer/AlbumOverlay;)I

    move-result v0

    const/4 v1, 0x1

    if-ne v0, v1, :cond_59

    iget-object v0, p0, Lcom/example/musicplayer/AlbumOverlay$RowAdapter;->this$0:Lcom/example/musicplayer/AlbumOverlay;

    # getter for: Lcom/example/musicplayer/AlbumOverlay;->currentAlbum:Lcom/example/musicplayer/AlbumOverlay$Album;
    invoke-static {v0}, Lcom/example/musicplayer/AlbumOverlay;->access$100(Lcom/example/musicplayer/AlbumOverlay;)Lcom/example/musicplayer/AlbumOverlay$Album;

    move-result-object v0

    if-eqz v0, :cond_59

    .line 949
    iget-object v0, p0, Lcom/example/musicplayer/AlbumOverlay$RowAdapter;->this$0:Lcom/example/musicplayer/AlbumOverlay;

    # getter for: Lcom/example/musicplayer/AlbumOverlay;->currentAlbum:Lcom/example/musicplayer/AlbumOverlay$Album;
    invoke-static {v0}, Lcom/example/musicplayer/AlbumOverlay;->access$100(Lcom/example/musicplayer/AlbumOverlay;)Lcom/example/musicplayer/AlbumOverlay$Album;

    move-result-object v0

    iget-object v0, v0, Lcom/example/musicplayer/AlbumOverlay$Album;->tracks:Ljava/util/List;

    invoke-interface {v0}, Ljava/util/List;->size()I

    move-result v0

    return v0

    .line 951
    :cond_59
    iget-object v0, p0, Lcom/example/musicplayer/AlbumOverlay$RowAdapter;->this$0:Lcom/example/musicplayer/AlbumOverlay;

    # getter for: Lcom/example/musicplayer/AlbumOverlay;->mode:I
    invoke-static {v0}, Lcom/example/musicplayer/AlbumOverlay;->access$1600(Lcom/example/musicplayer/AlbumOverlay;)I

    move-result v0

    const/4 v1, 0x2

    if-ne v0, v1, :cond_6d

    .line 952
    iget-object v0, p0, Lcom/example/musicplayer/AlbumOverlay$RowAdapter;->this$0:Lcom/example/musicplayer/AlbumOverlay;

    # invokes: Lcom/example/musicplayer/AlbumOverlay;->bookmarkEntries()Ljava/util/List;
    invoke-static {v0}, Lcom/example/musicplayer/AlbumOverlay;->access$2900(Lcom/example/musicplayer/AlbumOverlay;)Ljava/util/List;

    move-result-object v0

    invoke-interface {v0}, Ljava/util/List;->size()I

    move-result v0

    return v0

    :cond_6d
    const/4 v0, 0x0

    return v0
.end method

.method public getItem(I)Ljava/lang/Object;
    .registers 2

    const/4 p1, 0x0

    return-object p1
.end method

.method public getItemId(I)J
    .registers 4

    int-to-long v0, p1

    return-wide v0
.end method

.method public getView(ILandroid/view/View;Landroid/view/ViewGroup;)Landroid/view/View;
    .registers 9

    .line 969
    iget-object p3, p0, Lcom/example/musicplayer/AlbumOverlay$RowAdapter;->this$0:Lcom/example/musicplayer/AlbumOverlay;

    # getter for: Lcom/example/musicplayer/AlbumOverlay;->mode:I
    invoke-static {p3}, Lcom/example/musicplayer/AlbumOverlay;->access$1600(Lcom/example/musicplayer/AlbumOverlay;)I

    move-result p3

    if-nez p3, :cond_d

    .line 970
    invoke-direct {p0, p1}, Lcom/example/musicplayer/AlbumOverlay$RowAdapter;->albumRow(I)Landroid/widget/LinearLayout;

    move-result-object p1

    return-object p1

    .line 972
    :cond_d
    iget-object p3, p0, Lcom/example/musicplayer/AlbumOverlay$RowAdapter;->this$0:Lcom/example/musicplayer/AlbumOverlay;

    # getter for: Lcom/example/musicplayer/AlbumOverlay;->mode:I
    invoke-static {p3}, Lcom/example/musicplayer/AlbumOverlay;->access$1600(Lcom/example/musicplayer/AlbumOverlay;)I

    move-result p3

    const/4 v0, 0x3

    if-ne p3, v0, :cond_1b

    .line 973
    invoke-direct {p0, p1}, Lcom/example/musicplayer/AlbumOverlay$RowAdapter;->artistRow(I)Landroid/widget/LinearLayout;

    move-result-object p1

    return-object p1

    .line 975
    :cond_1b
    iget-object p3, p0, Lcom/example/musicplayer/AlbumOverlay$RowAdapter;->this$0:Lcom/example/musicplayer/AlbumOverlay;

    # getter for: Lcom/example/musicplayer/AlbumOverlay;->mode:I
    invoke-static {p3}, Lcom/example/musicplayer/AlbumOverlay;->access$1600(Lcom/example/musicplayer/AlbumOverlay;)I

    move-result p3

    const/4 v0, 0x4

    if-ne p3, v0, :cond_29

    .line 976
    invoke-direct {p0, p1}, Lcom/example/musicplayer/AlbumOverlay$RowAdapter;->folderRow(I)Landroid/widget/LinearLayout;

    move-result-object p1

    return-object p1

    .line 978
    :cond_29
    iget-object p3, p0, Lcom/example/musicplayer/AlbumOverlay$RowAdapter;->this$0:Lcom/example/musicplayer/AlbumOverlay;

    # getter for: Lcom/example/musicplayer/AlbumOverlay;->mode:I
    invoke-static {p3}, Lcom/example/musicplayer/AlbumOverlay;->access$1600(Lcom/example/musicplayer/AlbumOverlay;)I

    move-result p3

    const/4 v0, 0x2

    if-ne p3, v0, :cond_37

    .line 979
    invoke-direct {p0, p1}, Lcom/example/musicplayer/AlbumOverlay$RowAdapter;->bookmarkRow(I)Landroid/widget/LinearLayout;

    move-result-object p1

    return-object p1

    .line 981
    :cond_37
    iget-object p3, p0, Lcom/example/musicplayer/AlbumOverlay$RowAdapter;->this$0:Lcom/example/musicplayer/AlbumOverlay;

    # getter for: Lcom/example/musicplayer/AlbumOverlay;->currentAlbum:Lcom/example/musicplayer/AlbumOverlay$Album;
    invoke-static {p3}, Lcom/example/musicplayer/AlbumOverlay;->access$100(Lcom/example/musicplayer/AlbumOverlay;)Lcom/example/musicplayer/AlbumOverlay$Album;

    move-result-object p3

    iget-object p3, p3, Lcom/example/musicplayer/AlbumOverlay$Album;->tracks:Ljava/util/List;

    .line 984
    invoke-interface {p3, p1}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Lcom/example/musicplayer/AlbumOverlay$Track;

    .line 985
    check-cast p2, Landroid/widget/LinearLayout;

    if-eqz p2, :cond_51

    .line 986
    invoke-virtual {p2}, Landroid/widget/LinearLayout;->getTag()Ljava/lang/Object;

    move-result-object v1

    instance-of v1, v1, Lcom/example/musicplayer/AlbumOverlay$TrackHolder;

    if-nez v1, :cond_55

    .line 987
    :cond_51
    invoke-direct {p0}, Lcom/example/musicplayer/AlbumOverlay$RowAdapter;->buildTrackRow()Landroid/widget/LinearLayout;

    move-result-object p2

    .line 989
    :cond_55
    invoke-virtual {p2}, Landroid/widget/LinearLayout;->getTag()Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Lcom/example/musicplayer/AlbumOverlay$TrackHolder;

    .line 990
    iget-object v2, v1, Lcom/example/musicplayer/AlbumOverlay$TrackHolder;->index:Landroid/widget/TextView;

    add-int/lit8 v3, p1, 0x1

    invoke-static {v3}, Ljava/lang/String;->valueOf(I)Ljava/lang/String;

    move-result-object v3

    invoke-virtual {v2, v3}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    .line 991
    iget-object v2, v1, Lcom/example/musicplayer/AlbumOverlay$TrackHolder;->title:Landroid/widget/TextView;

    iget-object v3, v0, Lcom/example/musicplayer/AlbumOverlay$Track;->title:Ljava/lang/String;

    invoke-virtual {v2, v3}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    .line 992
    iget-object v2, v1, Lcom/example/musicplayer/AlbumOverlay$TrackHolder;->subtitle:Landroid/widget/TextView;

    iget-object v3, v0, Lcom/example/musicplayer/AlbumOverlay$Track;->artist:Ljava/lang/String;

    invoke-virtual {v2, v3}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    .line 993
    iget-object v2, v1, Lcom/example/musicplayer/AlbumOverlay$TrackHolder;->duration:Landroid/widget/TextView;

    iget-wide v3, v0, Lcom/example/musicplayer/AlbumOverlay$Track;->duration:J

    # invokes: Lcom/example/musicplayer/AlbumOverlay;->formatDuration(J)Ljava/lang/String;
    invoke-static {v3, v4}, Lcom/example/musicplayer/AlbumOverlay;->access$3000(J)Ljava/lang/String;

    move-result-object v3

    invoke-virtual {v2, v3}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    .line 994
    iget-object v1, v1, Lcom/example/musicplayer/AlbumOverlay$TrackHolder;->marker:Landroid/widget/TextView;

    iget-object v2, p0, Lcom/example/musicplayer/AlbumOverlay$RowAdapter;->this$0:Lcom/example/musicplayer/AlbumOverlay;

    # getter for: Lcom/example/musicplayer/AlbumOverlay;->bookmarkedIds:Ljava/util/Set;
    invoke-static {v2}, Lcom/example/musicplayer/AlbumOverlay;->access$3100(Lcom/example/musicplayer/AlbumOverlay;)Ljava/util/Set;

    move-result-object v2

    iget-wide v3, v0, Lcom/example/musicplayer/AlbumOverlay$Track;->id:J

    invoke-static {v3, v4}, Ljava/lang/Long;->valueOf(J)Ljava/lang/Long;

    move-result-object v0

    invoke-interface {v2, v0}, Ljava/util/Set;->contains(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_95

    const/4 v0, 0x0

    goto :goto_97

    :cond_95
    const/16 v0, 0x8

    :goto_97
    invoke-virtual {v1, v0}, Landroid/widget/TextView;->setVisibility(I)V

    .line 995
    new-instance v0, Lcom/example/musicplayer/AlbumOverlay$RowAdapter$1;

    invoke-direct {v0, p0, p3, p1}, Lcom/example/musicplayer/AlbumOverlay$RowAdapter$1;-><init>(Lcom/example/musicplayer/AlbumOverlay$RowAdapter;Ljava/util/List;I)V

    invoke-virtual {p2, v0}, Landroid/widget/LinearLayout;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    return-object p2
.end method
