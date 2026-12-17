.class public Lcom/waze/mod/StopSignToggle;
.super Ljava/lang/Object;
.implements Lcom/waze/settings/tree/c/b;

.method public constructor <init>()V
    .locals 0
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V
    return-void
.end method

.method public static createNode()Lcom/waze/settings/tree/s;
    .locals 8
    new-instance v0, Lcom/waze/settings/tree/s;
    const-string v1, "mod_stop_signs"
    const-string v2, "MOD_STOP_SIGNS"
    const-string v3, "Stop signs"
    invoke-static {v3}, Lcom/waze/ui/t/h;->f(Ljava/lang/String;)Lcom/waze/ui/aa/n;
    move-result-object v3
    const v4, 0x7f080893
    invoke-static {v4}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;
    move-result-object v4
    invoke-static {v4}, Lcom/waze/reports_v2/presentation/a/g;->n(Ljava/lang/Integer;)Lcom/waze/settings/tree/d;
    move-result-object v4
    new-instance v5, Lcom/waze/mod/StopSignToggle;
    invoke-direct {v5}, Lcom/waze/mod/StopSignToggle;-><init>()V
    const/4 v6, 0x0
    const/4 v7, 0x0
    invoke-direct/range {v0 .. v7}, Lcom/waze/settings/tree/s;-><init>(Ljava/lang/String;Ljava/lang/String;Lcom/waze/ui/aa/n;Lcom/waze/settings/tree/d;Lcom/waze/settings/tree/c/b;Lcom/waze/settings/tree/c/b;Lg/h/a/p;)V
    return-object v0
.end method

.method public Q()Z
    .locals 1
    invoke-static {}, Lcom/waze/mod/StopSignManager;->isEnabled()Z
    move-result v0
    return v0
.end method

.method public R(Landroid/view/View;Z)V
    .locals 0
    invoke-static {p2}, Lcom/waze/mod/StopSignManager;->setEnabled(Z)V
    return-void
.end method

.method public S(Landroid/view/View;Z)Z
    .locals 1
    invoke-static {p2}, Lcom/waze/mod/StopSignManager;->setEnabled(Z)V
    const/4 v0, 0x1
    return v0
.end method
