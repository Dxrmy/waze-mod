.class public Lcom/waze/mod/RestartAppNode;
.super Lcom/waze/settings/tree/f;
.implements Landroid/view/View$OnClickListener;

.method public constructor <init>()V
    .locals 9
    move-object v0, p0
    const-string v1, "mod_sp_restart"
    sget-object v2, Lcom/waze/settings/bj;->a:Lcom/waze/settings/bj;
    const-string v3, "MOD_SP_RESTART"
    const-string v4, "Restart Waze"
    invoke-static {v4}, Lcom/waze/ui/t/h;->f(Ljava/lang/String;)Lcom/waze/ui/aa/n;
    move-result-object v4
    const/4 v5, 0x0
    sget-object v6, Lcom/waze/settings/tree/c;->a:Lcom/waze/settings/tree/c;
    const/4 v7, 0x0
    const/16 v8, 0x1d0
    invoke-direct/range {v0 .. v8}, Lcom/waze/settings/tree/f;-><init>(Ljava/lang/String;Lcom/waze/settings/bj;Ljava/lang/String;Lcom/waze/ui/aa/n;Lcom/waze/ui/aa/n;Lcom/waze/settings/tree/d;Lcom/waze/settings/tree/c/c;I)V
    return-void
.end method

.method protected O(Lcom/waze/settings/cx;)Landroid/view/View;
    .locals 3
    invoke-interface {p1}, Lcom/waze/settings/cx;->i()Landroid/content/Context;
    move-result-object v0
    new-instance v1, Lcom/waze/settings/tree/views/p;
    const/4 v2, 0x0
    invoke-direct {v1, v0, v2, v2}, Lcom/waze/settings/tree/views/p;-><init>(Landroid/content/Context;[B[C)V
    const-string v2, "Restart Waze"
    invoke-virtual {v1, v2}, Lcom/waze/settings/tree/views/WazeSettingsView;->A(Ljava/lang/String;)V
    const-string v2, "Tap to relaunch Waze and apply changes requiring a restart"
    invoke-virtual {v1, v2}, Lcom/waze/settings/tree/views/WazeSettingsView;->P(Ljava/lang/String;)V
    const/4 v2, 0x0
    invoke-virtual {v1, v2}, Lcom/waze/settings/tree/views/WazeSettingsView;->B(I)V
    invoke-virtual {v1, p0}, Lcom/waze/settings/tree/views/p;->setOnClickListener(Landroid/view/View$OnClickListener;)V
    return-object v1
.end method

.method public onClick(Landroid/view/View;)V
    .locals 3
    :try_start_0
    invoke-virtual {p1}, Landroid/view/View;->getContext()Landroid/content/Context;
    move-result-object v0
    invoke-virtual {v0}, Landroid/content/Context;->getPackageManager()Landroid/content/pm/PackageManager;
    move-result-object v1
    invoke-virtual {v0}, Landroid/content/Context;->getPackageName()Ljava/lang/String;
    move-result-object v2
    invoke-virtual {v1, v2}, Landroid/content/pm/PackageManager;->getLaunchIntentForPackage(Ljava/lang/String;)Landroid/content/Intent;
    move-result-object v1
    if-eqz v1, :cond_done
    invoke-virtual {v1}, Landroid/content/Intent;->getComponent()Landroid/content/ComponentName;
    move-result-object v1
    invoke-static {v1}, Landroid/content/Intent;->makeRestartActivityTask(Landroid/content/ComponentName;)Landroid/content/Intent;
    move-result-object v1
    invoke-virtual {v0, v1}, Landroid/content/Context;->startActivity(Landroid/content/Intent;)V
    invoke-static {}, Ljava/lang/Runtime;->getRuntime()Ljava/lang/Runtime;
    move-result-object v1
    const/4 v2, 0x0
    invoke-virtual {v1, v2}, Ljava/lang/Runtime;->exit(I)V
    :cond_done
    :try_end_0
    .catch Ljava/lang/Throwable; {:try_start_0 .. :try_end_0} :catch_0
    :catch_0
    return-void
.end method
