.class public Lcom/waze/mod/PrefBoolHandler;
.super Ljava/lang/Object;
.implements Lcom/waze/settings/tree/c/b;

.field private final prefName:Ljava/lang/String;
.field private final key:Ljava/lang/String;

.method public constructor <init>(Ljava/lang/String;Ljava/lang/String;)V
    .locals 0
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V
    iput-object p1, p0, Lcom/waze/mod/PrefBoolHandler;->prefName:Ljava/lang/String;
    iput-object p2, p0, Lcom/waze/mod/PrefBoolHandler;->key:Ljava/lang/String;
    return-void
.end method

.method public Q()Z
    .locals 3
    :try_start_0
    sget-object v0, Lcom/waze/ll;->a:Lcom/waze/lc;
    invoke-virtual {v0}, Lcom/waze/lc;->a()Landroid/content/Context;
    move-result-object v0
    iget-object v1, p0, Lcom/waze/mod/PrefBoolHandler;->prefName:Ljava/lang/String;
    const/4 v2, 0x0
    invoke-virtual {v0, v1, v2}, Landroid/content/Context;->getSharedPreferences(Ljava/lang/String;I)Landroid/content/SharedPreferences;
    move-result-object v0
    iget-object v1, p0, Lcom/waze/mod/PrefBoolHandler;->key:Ljava/lang/String;
    invoke-interface {v0, v1, v2}, Landroid/content/SharedPreferences;->getBoolean(Ljava/lang/String;Z)Z
    move-result v0
    return v0
    :try_end_0
    .catch Ljava/lang/Throwable; {:try_start_0 .. :try_end_0} :catch_0
    :catch_0
    const/4 v0, 0x0
    return v0
.end method

.method public R(Landroid/view/View;Z)V
    .locals 3
    :try_start_0
    const-string v0, "waze_mod_prefs"
    iget-object v1, p0, Lcom/waze/mod/PrefBoolHandler;->prefName:Ljava/lang/String;
    invoke-virtual {v0, v1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z
    move-result v0
    if-eqz v0, :cond_normal
    const-string v0, "mod_show_stop_signs"
    iget-object v1, p0, Lcom/waze/mod/PrefBoolHandler;->key:Ljava/lang/String;
    invoke-virtual {v0, v1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z
    move-result v0
    if-eqz v0, :cond_normal
    invoke-static {p2}, Lcom/waze/mod/StopSignManager;->setEnabled(Z)V
    return-void
    :cond_normal
    sget-object v0, Lcom/waze/ll;->a:Lcom/waze/lc;
    invoke-virtual {v0}, Lcom/waze/lc;->a()Landroid/content/Context;
    move-result-object v0
    iget-object v1, p0, Lcom/waze/mod/PrefBoolHandler;->prefName:Ljava/lang/String;
    const/4 v2, 0x0
    invoke-virtual {v0, v1, v2}, Landroid/content/Context;->getSharedPreferences(Ljava/lang/String;I)Landroid/content/SharedPreferences;
    move-result-object v0
    invoke-interface {v0}, Landroid/content/SharedPreferences;->edit()Landroid/content/SharedPreferences$Editor;
    move-result-object v0
    iget-object v1, p0, Lcom/waze/mod/PrefBoolHandler;->key:Ljava/lang/String;
    invoke-interface {v0, v1, p2}, Landroid/content/SharedPreferences$Editor;->putBoolean(Ljava/lang/String;Z)Landroid/content/SharedPreferences$Editor;
    move-result-object v0
    invoke-interface {v0}, Landroid/content/SharedPreferences$Editor;->apply()V
    const-string v0, "waze_mod_prefs"
    iget-object v1, p0, Lcom/waze/mod/PrefBoolHandler;->prefName:Ljava/lang/String;
    invoke-virtual {v0, v1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z
    move-result v0
    if-eqz v0, :cond_no_re
    invoke-static {}, Lcom/waze/mod/ModConfigHelper;->reapply()V
    :cond_no_re
    :try_end_0
    .catch Ljava/lang/Throwable; {:try_start_0 .. :try_end_0} :catch_0
    :catch_0
    return-void
.end method

.method public S(Landroid/view/View;Z)Z
    .locals 1
    invoke-virtual {p0, p1, p2}, Lcom/waze/mod/PrefBoolHandler;->R(Landroid/view/View;Z)V
    const/4 v0, 0x1
    return v0
.end method
