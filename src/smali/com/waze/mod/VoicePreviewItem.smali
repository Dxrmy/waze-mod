.class public Lcom/waze/mod/VoicePreviewItem;
.super Lcom/waze/settings/tree/f;
.implements Landroid/view/View$OnClickListener;

.field private final titleText:Ljava/lang/String;
.field private final subText:Ljava/lang/String;
.field private final filePath:Ljava/lang/String;

.method public constructor <init>(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)V
    .locals 9
    invoke-static {}, Lcom/waze/mod/SharedPrefsMenu;->nextId()Ljava/lang/String;
    move-result-object v1
    sget-object v2, Lcom/waze/settings/bj;->a:Lcom/waze/settings/bj;
    const-string v3, "MOD_VOICE_PREV"
    invoke-static {p1}, Lcom/waze/ui/t/h;->f(Ljava/lang/String;)Lcom/waze/ui/aa/n;
    move-result-object v4
    const/4 v5, 0x0
    sget-object v6, Lcom/waze/settings/tree/c;->a:Lcom/waze/settings/tree/c;
    const/4 v7, 0x0
    const/16 v8, 0x1d0
    move-object v0, p0
    invoke-direct/range {v0 .. v8}, Lcom/waze/settings/tree/f;-><init>(Ljava/lang/String;Lcom/waze/settings/bj;Ljava/lang/String;Lcom/waze/ui/aa/n;Lcom/waze/ui/aa/n;Lcom/waze/settings/tree/d;Lcom/waze/settings/tree/c/c;I)V
    iput-object p1, p0, Lcom/waze/mod/VoicePreviewItem;->titleText:Ljava/lang/String;
    iput-object p2, p0, Lcom/waze/mod/VoicePreviewItem;->subText:Ljava/lang/String;
    iput-object p3, p0, Lcom/waze/mod/VoicePreviewItem;->filePath:Ljava/lang/String;
    return-void
.end method

.method protected O(Lcom/waze/settings/cx;)Landroid/view/View;
    .locals 3
    invoke-interface {p1}, Lcom/waze/settings/cx;->i()Landroid/content/Context;
    move-result-object v0
    new-instance v1, Lcom/waze/settings/tree/views/p;
    const/4 v2, 0x0
    invoke-direct {v1, v0, v2, v2}, Lcom/waze/settings/tree/views/p;-><init>(Landroid/content/Context;[B[C)V
    iget-object v2, p0, Lcom/waze/mod/VoicePreviewItem;->titleText:Ljava/lang/String;
    invoke-virtual {v1, v2}, Lcom/waze/settings/tree/views/WazeSettingsView;->A(Ljava/lang/String;)V
    iget-object v2, p0, Lcom/waze/mod/VoicePreviewItem;->subText:Ljava/lang/String;
    invoke-virtual {v1, v2}, Lcom/waze/settings/tree/views/WazeSettingsView;->P(Ljava/lang/String;)V
    const/4 v2, 0x0
    invoke-virtual {v1, v2}, Lcom/waze/settings/tree/views/WazeSettingsView;->B(I)V
    invoke-virtual {v1, p0}, Lcom/waze/settings/tree/views/p;->setOnClickListener(Landroid/view/View$OnClickListener;)V
    return-object v1
.end method

.method public onClick(Landroid/view/View;)V
    .locals 3
    invoke-virtual {p1}, Landroid/view/View;->getContext()Landroid/content/Context;
    move-result-object v0
    iget-object v1, p0, Lcom/waze/mod/VoicePreviewItem;->filePath:Ljava/lang/String;
    if-nez v1, :chk_asset
    invoke-static {v0}, Lcom/waze/mod/StopSignAudio;->playDefaultChime(Landroid/content/Context;)V
    return-void
    :chk_asset
    const-string v2, "asset:"
    invoke-virtual {v1, v2}, Ljava/lang/String;->startsWith(Ljava/lang/String;)Z
    move-result v2
    if-eqz v2, :play_file
    const/4 v2, 0x6
    invoke-virtual {v1, v2}, Ljava/lang/String;->substring(I)Ljava/lang/String;
    move-result-object v1
    invoke-static {v0, v1}, Lcom/waze/mod/StopSignAudio;->playAssetSound(Landroid/content/Context;Ljava/lang/String;)V
    return-void
    :play_file
    invoke-static {v0, v1}, Lcom/waze/mod/StopSignAudio;->playVoiceFile(Landroid/content/Context;Ljava/lang/String;)V
    return-void
.end method
