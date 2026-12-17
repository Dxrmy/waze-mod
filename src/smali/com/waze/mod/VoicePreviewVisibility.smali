.class public Lcom/waze/mod/VoicePreviewVisibility;
.super Ljava/lang/Object;
.implements Lcom/waze/settings/tree/c/c;

.method public constructor <init>()V
    .locals 0
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V
    return-void
.end method

.method public a()Z
    .locals 1
    sget-boolean v0, Lcom/waze/mod/ModConfigHelper;->voicePreviewEnabled:Z
    return v0
.end method
