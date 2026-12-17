.class public Lcom/waze/mod/PrefValueNode;
.super Lcom/waze/settings/tree/f;

.field public final prefName:Ljava/lang/String;
.field public final key:Ljava/lang/String;
.field public final typeCode:I
.field public final readOnly:Z

.method public constructor <init>(Ljava/lang/String;Ljava/lang/String;IZ)V
    .locals 9
    invoke-static {}, Lcom/waze/mod/SharedPrefsMenu;->nextId()Ljava/lang/String;
    move-result-object v1
    sget-object v2, Lcom/waze/settings/bj;->a:Lcom/waze/settings/bj;
    const-string v3, "MOD_SP_VAL"
    invoke-static {p2}, Lcom/waze/mod/SharedPrefsMenu;->friendlyKeyTitle(Ljava/lang/String;)Ljava/lang/String;
    move-result-object v4
    invoke-static {v4}, Lcom/waze/ui/t/h;->f(Ljava/lang/String;)Lcom/waze/ui/aa/n;
    move-result-object v4
    const/4 v5, 0x0
    sget-object v6, Lcom/waze/settings/tree/c;->a:Lcom/waze/settings/tree/c;
    const/4 v7, 0x0
    const/16 v8, 0x1d0
    move-object v0, p0
    invoke-direct/range {v0 .. v8}, Lcom/waze/settings/tree/f;-><init>(Ljava/lang/String;Lcom/waze/settings/bj;Ljava/lang/String;Lcom/waze/ui/aa/n;Lcom/waze/ui/aa/n;Lcom/waze/settings/tree/d;Lcom/waze/settings/tree/c/c;I)V
    iput-object p1, p0, Lcom/waze/mod/PrefValueNode;->prefName:Ljava/lang/String;
    iput-object p2, p0, Lcom/waze/mod/PrefValueNode;->key:Ljava/lang/String;
    iput p3, p0, Lcom/waze/mod/PrefValueNode;->typeCode:I
    iput-boolean p4, p0, Lcom/waze/mod/PrefValueNode;->readOnly:Z
    return-void
.end method

.method protected O(Lcom/waze/settings/cx;)Landroid/view/View;
    .locals 3
    invoke-interface {p1}, Lcom/waze/settings/cx;->i()Landroid/content/Context;
    move-result-object v0
    new-instance v1, Lcom/waze/settings/tree/views/p;
    const/4 v2, 0x0
    invoke-direct {v1, v0, v2, v2}, Lcom/waze/settings/tree/views/p;-><init>(Landroid/content/Context;[B[C)V
    iget-object v2, p0, Lcom/waze/mod/PrefValueNode;->key:Ljava/lang/String;
    invoke-static {v2}, Lcom/waze/mod/SharedPrefsMenu;->friendlyKeyTitle(Ljava/lang/String;)Ljava/lang/String;
    move-result-object v2
    invoke-virtual {v1, v2}, Lcom/waze/settings/tree/views/WazeSettingsView;->A(Ljava/lang/String;)V
    invoke-virtual {p0}, Lcom/waze/mod/PrefValueNode;->formatValue()Ljava/lang/String;
    move-result-object v2
    invoke-virtual {v1, v2}, Lcom/waze/settings/tree/views/WazeSettingsView;->P(Ljava/lang/String;)V
    const/4 v2, 0x0
    invoke-virtual {v1, v2}, Lcom/waze/settings/tree/views/WazeSettingsView;->B(I)V
    new-instance v2, Lcom/waze/mod/PrefValueClick;
    invoke-direct {v2, p0, v1}, Lcom/waze/mod/PrefValueClick;-><init>(Lcom/waze/mod/PrefValueNode;Lcom/waze/settings/tree/views/p;)V
    invoke-virtual {v1, v2}, Lcom/waze/settings/tree/views/p;->setOnClickListener(Landroid/view/View$OnClickListener;)V
    return-object v1
.end method

.method public typeName()Ljava/lang/String;
    .locals 2
    iget v0, p0, Lcom/waze/mod/PrefValueNode;->typeCode:I
    const/4 v1, 0x1
    if-ne v0, v1, :cond_long
    const-string v0, "Int"
    return-object v0
    :cond_long
    const/4 v1, 0x2
    if-ne v0, v1, :cond_float
    const-string v0, "Long"
    return-object v0
    :cond_float
    const/4 v1, 0x3
    if-ne v0, v1, :cond_set
    const-string v0, "Float"
    return-object v0
    :cond_set
    const/4 v1, 0x4
    if-ne v0, v1, :cond_bool
    const-string v0, "Set"
    return-object v0
    :cond_bool
    const/4 v1, 0x5
    if-ne v0, v1, :cond_str
    const-string v0, "Bool"
    return-object v0
    :cond_str
    const-string v0, "String"
    return-object v0
.end method

.method public readRawString()Ljava/lang/String;
    .locals 4
    :try_start_0
    sget-object v0, Lcom/waze/ll;->a:Lcom/waze/lc;
    invoke-virtual {v0}, Lcom/waze/lc;->a()Landroid/content/Context;
    move-result-object v0
    iget-object v1, p0, Lcom/waze/mod/PrefValueNode;->prefName:Ljava/lang/String;
    const/4 v2, 0x0
    invoke-virtual {v0, v1, v2}, Landroid/content/Context;->getSharedPreferences(Ljava/lang/String;I)Landroid/content/SharedPreferences;
    move-result-object v0
    invoke-interface {v0}, Landroid/content/SharedPreferences;->getAll()Ljava/util/Map;
    move-result-object v0
    iget-object v1, p0, Lcom/waze/mod/PrefValueNode;->key:Ljava/lang/String;
    invoke-interface {v0, v1}, Ljava/util/Map;->get(Ljava/lang/Object;)Ljava/lang/Object;
    move-result-object v0
    if-nez v0, :cond_not_null
    const-string v0, ""
    return-object v0
    :cond_not_null
    instance-of v1, v0, Ljava/util/Set;
    if-eqz v1, :cond_not_set
    check-cast v0, Ljava/util/Set;
    new-instance v1, Ljava/lang/StringBuilder;
    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V
    invoke-interface {v0}, Ljava/util/Set;->iterator()Ljava/util/Iterator;
    move-result-object v0
    const/4 v2, 0x1
    :loop_s
    invoke-interface {v0}, Ljava/util/Iterator;->hasNext()Z
    move-result v3
    if-eqz v3, :done_s
    if-nez v2, :first_s
    const-string v3, "\n"
    invoke-virtual {v1, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;
    :first_s
    const/4 v2, 0x0
    invoke-interface {v0}, Ljava/util/Iterator;->next()Ljava/lang/Object;
    move-result-object v3
    invoke-static {v3}, Ljava/lang/String;->valueOf(Ljava/lang/Object;)Ljava/lang/String;
    move-result-object v3
    invoke-virtual {v1, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;
    goto :loop_s
    :done_s
    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;
    move-result-object v0
    return-object v0
    :cond_not_set
    invoke-static {v0}, Ljava/lang/String;->valueOf(Ljava/lang/Object;)Ljava/lang/String;
    move-result-object v0
    return-object v0
    :try_end_0
    .catch Ljava/lang/Throwable; {:try_start_0 .. :try_end_0} :catch_0
    :catch_0
    const-string v0, ""
    return-object v0
.end method

.method public formatValue()Ljava/lang/String;
    .locals 4
    invoke-virtual {p0}, Lcom/waze/mod/PrefValueNode;->readRawString()Ljava/lang/String;
    move-result-object v0
    iget-object v1, p0, Lcom/waze/mod/PrefValueNode;->key:Ljava/lang/String;
    invoke-static {v1}, Lcom/waze/mod/SharedPrefsMenu;->friendlyKeyDesc(Ljava/lang/String;)Ljava/lang/String;
    move-result-object v1
    if-eqz v1, :cond_default
    iget v3, p0, Lcom/waze/mod/PrefValueNode;->typeCode:I
    const/4 v2, 0x1
    if-ne v3, v2, :cond_sep_str
    const-string v3, " m • "
    goto :cond_sep_ok
    :cond_sep_str
    const-string v3, " • "
    :cond_sep_ok
    new-instance v2, Ljava/lang/StringBuilder;
    invoke-direct {v2, v0}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V
    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;
    invoke-virtual {v2, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;
    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;
    move-result-object v0
    return-object v0
    :cond_default
    const-string v1, "\n"
    const-string v2, ", "
    invoke-virtual {v0, v1, v2}, Ljava/lang/String;->replace(Ljava/lang/CharSequence;Ljava/lang/CharSequence;)Ljava/lang/String;
    move-result-object v0
    invoke-virtual {v0}, Ljava/lang/String;->length()I
    move-result v1
    const/16 v2, 0x64
    if-le v1, v2, :cond_short
    const/4 v1, 0x0
    invoke-virtual {v0, v1, v2}, Ljava/lang/String;->substring(II)Ljava/lang/String;
    move-result-object v0
    new-instance v1, Ljava/lang/StringBuilder;
    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V
    invoke-virtual {v1, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;
    const-string v2, "..."
    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;
    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;
    move-result-object v0
    :cond_short
    new-instance v1, Ljava/lang/StringBuilder;
    const-string v2, "["
    invoke-direct {v1, v2}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V
    invoke-virtual {p0}, Lcom/waze/mod/PrefValueNode;->typeName()Ljava/lang/String;
    move-result-object v2
    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;
    iget-boolean v2, p0, Lcom/waze/mod/PrefValueNode;->readOnly:Z
    if-eqz v2, :cond_rw
    const-string v2, " • Read-Only] "
    goto :cond_app
    :cond_rw
    const-string v2, "] "
    :cond_app
    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;
    invoke-virtual {v1, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;
    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;
    move-result-object v0
    return-object v0
.end method
