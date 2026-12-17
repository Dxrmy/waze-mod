.class public Lcom/waze/mod/PrefSearchPick;
.super Ljava/lang/Object;
.implements Landroid/content/DialogInterface$OnClickListener;

.field private final ctx:Landroid/content/Context;
.field private final prefName:Ljava/lang/String;
.field private final readOnly:Z
.field private final keys:[Ljava/lang/String;

.method public constructor <init>(Landroid/content/Context;Ljava/lang/String;Z[Ljava/lang/String;)V
    .locals 0
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V
    iput-object p1, p0, Lcom/waze/mod/PrefSearchPick;->ctx:Landroid/content/Context;
    iput-object p2, p0, Lcom/waze/mod/PrefSearchPick;->prefName:Ljava/lang/String;
    iput-boolean p3, p0, Lcom/waze/mod/PrefSearchPick;->readOnly:Z
    iput-object p4, p0, Lcom/waze/mod/PrefSearchPick;->keys:[Ljava/lang/String;
    return-void
.end method

.method public onClick(Landroid/content/DialogInterface;I)V
    .locals 7
    :try_start_0
    iget-object v0, p0, Lcom/waze/mod/PrefSearchPick;->keys:[Ljava/lang/String;
    aget-object v1, v0, p2
    iget-object v0, p0, Lcom/waze/mod/PrefSearchPick;->ctx:Landroid/content/Context;
    iget-object v2, p0, Lcom/waze/mod/PrefSearchPick;->prefName:Ljava/lang/String;
    const/4 v3, 0x0
    invoke-virtual {v0, v2, v3}, Landroid/content/Context;->getSharedPreferences(Ljava/lang/String;I)Landroid/content/SharedPreferences;
    move-result-object v3
    invoke-interface {v3}, Landroid/content/SharedPreferences;->getAll()Ljava/util/Map;
    move-result-object v4
    invoke-interface {v4, v1}, Ljava/util/Map;->get(Ljava/lang/Object;)Ljava/lang/Object;
    move-result-object v4
    iget-boolean v5, p0, Lcom/waze/mod/PrefSearchPick;->readOnly:Z
    instance-of v6, v4, Ljava/lang/Boolean;
    if-eqz v6, :cond_not_bool
    if-nez v5, :cond_ro_bool
    check-cast v4, Ljava/lang/Boolean;
    invoke-virtual {v4}, Ljava/lang/Boolean;->booleanValue()Z
    move-result v4
    xor-int/lit8 v4, v4, 0x1
    invoke-interface {v3}, Landroid/content/SharedPreferences;->edit()Landroid/content/SharedPreferences$Editor;
    move-result-object v3
    invoke-interface {v3, v1, v4}, Landroid/content/SharedPreferences$Editor;->putBoolean(Ljava/lang/String;Z)Landroid/content/SharedPreferences$Editor;
    move-result-object v3
    invoke-interface {v3}, Landroid/content/SharedPreferences$Editor;->apply()V
    new-instance v3, Ljava/lang/StringBuilder;
    invoke-direct {v3, v1}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V
    const-string v5, " = "
    invoke-virtual {v3, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;
    invoke-virtual {v3, v4}, Ljava/lang/StringBuilder;->append(Z)Ljava/lang/StringBuilder;
    invoke-virtual {v3}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;
    move-result-object v3
    const/4 v4, 0x0
    invoke-static {v0, v3, v4}, Landroid/widget/Toast;->makeText(Landroid/content/Context;Ljava/lang/CharSequence;I)Landroid/widget/Toast;
    move-result-object v3
    invoke-virtual {v3}, Landroid/widget/Toast;->show()V
    return-void
    :cond_ro_bool
    const/4 v6, 0x5
    goto :cond_open
    :cond_not_bool
    instance-of v6, v4, Ljava/lang/Integer;
    if-eqz v6, :chk_l
    const/4 v6, 0x1
    goto :cond_open
    :chk_l
    instance-of v6, v4, Ljava/lang/Long;
    if-eqz v6, :chk_f
    const/4 v6, 0x2
    goto :cond_open
    :chk_f
    instance-of v6, v4, Ljava/lang/Float;
    if-eqz v6, :chk_s
    const/4 v6, 0x3
    goto :cond_open
    :chk_s
    instance-of v6, v4, Ljava/util/Set;
    if-eqz v6, :chk_str
    const/4 v6, 0x4
    goto :cond_open
    :chk_str
    const/4 v6, 0x0
    :cond_open
    new-instance v3, Lcom/waze/mod/PrefValueNode;
    invoke-direct {v3, v2, v1, v6, v5}, Lcom/waze/mod/PrefValueNode;-><init>(Ljava/lang/String;Ljava/lang/String;IZ)V
    new-instance v4, Lcom/waze/mod/PrefValueClick;
    const/4 v5, 0x0
    invoke-direct {v4, v3, v5}, Lcom/waze/mod/PrefValueClick;-><init>(Lcom/waze/mod/PrefValueNode;Lcom/waze/settings/tree/views/p;)V
    new-instance v5, Landroid/view/View;
    invoke-direct {v5, v0}, Landroid/view/View;-><init>(Landroid/content/Context;)V
    invoke-virtual {v4, v5}, Lcom/waze/mod/PrefValueClick;->onClick(Landroid/view/View;)V
    :try_end_0
    .catch Ljava/lang/Throwable; {:try_start_0 .. :try_end_0} :catch_0
    :catch_0
    return-void
.end method
