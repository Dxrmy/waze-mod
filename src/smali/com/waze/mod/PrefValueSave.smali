.class public Lcom/waze/mod/PrefValueSave;
.super Ljava/lang/Object;
.implements Landroid/content/DialogInterface$OnClickListener;

.field private final node:Lcom/waze/mod/PrefValueNode;
.field private final view:Lcom/waze/settings/tree/views/p;
.field private final editText:Landroid/widget/EditText;
.field private final isDelete:Z

.method public constructor <init>(Lcom/waze/mod/PrefValueNode;Lcom/waze/settings/tree/views/p;Landroid/widget/EditText;Z)V
    .locals 0
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V
    iput-object p1, p0, Lcom/waze/mod/PrefValueSave;->node:Lcom/waze/mod/PrefValueNode;
    iput-object p2, p0, Lcom/waze/mod/PrefValueSave;->view:Lcom/waze/settings/tree/views/p;
    iput-object p3, p0, Lcom/waze/mod/PrefValueSave;->editText:Landroid/widget/EditText;
    iput-boolean p4, p0, Lcom/waze/mod/PrefValueSave;->isDelete:Z
    return-void
.end method

.method public onClick(Landroid/content/DialogInterface;I)V
    .locals 9
    iget-object v0, p0, Lcom/waze/mod/PrefValueSave;->editText:Landroid/widget/EditText;
    invoke-virtual {v0}, Landroid/widget/EditText;->getContext()Landroid/content/Context;
    move-result-object v0
    :try_start_0
    iget-object v1, p0, Lcom/waze/mod/PrefValueSave;->node:Lcom/waze/mod/PrefValueNode;
    iget-object v2, v1, Lcom/waze/mod/PrefValueNode;->prefName:Ljava/lang/String;
    const/4 v3, 0x0
    invoke-virtual {v0, v2, v3}, Landroid/content/Context;->getSharedPreferences(Ljava/lang/String;I)Landroid/content/SharedPreferences;
    move-result-object v2
    invoke-interface {v2}, Landroid/content/SharedPreferences;->edit()Landroid/content/SharedPreferences$Editor;
    move-result-object v1
    iget-object v2, p0, Lcom/waze/mod/PrefValueSave;->node:Lcom/waze/mod/PrefValueNode;
    iget-object v2, v2, Lcom/waze/mod/PrefValueNode;->key:Ljava/lang/String;
    iget-boolean v3, p0, Lcom/waze/mod/PrefValueSave;->isDelete:Z
    if-eqz v3, :cond_save
    invoke-interface {v1, v2}, Landroid/content/SharedPreferences$Editor;->remove(Ljava/lang/String;)Landroid/content/SharedPreferences$Editor;
    invoke-interface {v1}, Landroid/content/SharedPreferences$Editor;->apply()V
    iget-object v3, p0, Lcom/waze/mod/PrefValueSave;->view:Lcom/waze/settings/tree/views/p;
    if-eqz v3, :skip_del_v
    const-string v4, "[Deleted]"
    invoke-virtual {v3, v4}, Lcom/waze/settings/tree/views/WazeSettingsView;->P(Ljava/lang/String;)V
    :skip_del_v
    return-void
    :cond_save
    iget-object v3, p0, Lcom/waze/mod/PrefValueSave;->editText:Landroid/widget/EditText;
    invoke-virtual {v3}, Landroid/widget/EditText;->getText()Landroid/text/Editable;
    move-result-object v3
    invoke-virtual {v3}, Ljava/lang/Object;->toString()Ljava/lang/String;
    move-result-object v3
    iget-object v4, p0, Lcom/waze/mod/PrefValueSave;->node:Lcom/waze/mod/PrefValueNode;
    iget v4, v4, Lcom/waze/mod/PrefValueNode;->typeCode:I
    const/4 v5, 0x1
    if-ne v4, v5, :cond_long
    invoke-virtual {v3}, Ljava/lang/String;->trim()Ljava/lang/String;
    move-result-object v3
    invoke-static {v3}, Ljava/lang/Integer;->parseInt(Ljava/lang/String;)I
    move-result v5
    invoke-interface {v1, v2, v5}, Landroid/content/SharedPreferences$Editor;->putInt(Ljava/lang/String;I)Landroid/content/SharedPreferences$Editor;
    goto :cond_apply
    :cond_long
    const/4 v5, 0x2
    if-ne v4, v5, :cond_float
    invoke-virtual {v3}, Ljava/lang/String;->trim()Ljava/lang/String;
    move-result-object v3
    invoke-static {v3}, Ljava/lang/Long;->parseLong(Ljava/lang/String;)J
    move-result-wide v5
    invoke-interface {v1, v2, v5, v6}, Landroid/content/SharedPreferences$Editor;->putLong(Ljava/lang/String;J)Landroid/content/SharedPreferences$Editor;
    goto :cond_apply
    :cond_float
    const/4 v5, 0x3
    if-ne v4, v5, :cond_set
    invoke-virtual {v3}, Ljava/lang/String;->trim()Ljava/lang/String;
    move-result-object v3
    invoke-static {v3}, Ljava/lang/Float;->parseFloat(Ljava/lang/String;)F
    move-result v5
    invoke-interface {v1, v2, v5}, Landroid/content/SharedPreferences$Editor;->putFloat(Ljava/lang/String;F)Landroid/content/SharedPreferences$Editor;
    goto :cond_apply
    :cond_set
    const/4 v5, 0x4
    if-ne v4, v5, :cond_str
    new-instance v5, Ljava/util/HashSet;
    invoke-direct {v5}, Ljava/util/HashSet;-><init>()V
    const-string v6, "\n"
    invoke-virtual {v3, v6}, Ljava/lang/String;->split(Ljava/lang/String;)[Ljava/lang/String;
    move-result-object v3
    array-length v4, v3
    const/4 v6, 0x0
    :loop_set
    if-ge v6, v4, :done_set
    aget-object v7, v3, v6
    invoke-virtual {v7}, Ljava/lang/String;->isEmpty()Z
    move-result v8
    if-nez v8, :skip_set
    invoke-virtual {v5, v7}, Ljava/util/HashSet;->add(Ljava/lang/Object;)Z
    :skip_set
    add-int/lit8 v6, v6, 0x1
    goto :loop_set
    :done_set
    invoke-interface {v1, v2, v5}, Landroid/content/SharedPreferences$Editor;->putStringSet(Ljava/lang/String;Ljava/util/Set;)Landroid/content/SharedPreferences$Editor;
    goto :cond_apply
    :cond_str
    invoke-interface {v1, v2, v3}, Landroid/content/SharedPreferences$Editor;->putString(Ljava/lang/String;Ljava/lang/String;)Landroid/content/SharedPreferences$Editor;
    :cond_apply
    invoke-interface {v1}, Landroid/content/SharedPreferences$Editor;->apply()V
    const-string v3, "waze_mod_prefs"
    iget-object v4, p0, Lcom/waze/mod/PrefValueSave;->node:Lcom/waze/mod/PrefValueNode;
    iget-object v4, v4, Lcom/waze/mod/PrefValueNode;->prefName:Ljava/lang/String;
    invoke-virtual {v3, v4}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z
    move-result v3
    if-eqz v3, :cond_no_reapply
    invoke-static {}, Lcom/waze/mod/ModConfigHelper;->reapply()V
    :cond_no_reapply
    iget-object v3, p0, Lcom/waze/mod/PrefValueSave;->view:Lcom/waze/settings/tree/views/p;
    if-eqz v3, :skip_sav_v
    iget-object v4, p0, Lcom/waze/mod/PrefValueSave;->node:Lcom/waze/mod/PrefValueNode;
    invoke-virtual {v4}, Lcom/waze/mod/PrefValueNode;->formatValue()Ljava/lang/String;
    move-result-object v4
    invoke-virtual {v3, v4}, Lcom/waze/settings/tree/views/WazeSettingsView;->P(Ljava/lang/String;)V
    :skip_sav_v
    :try_end_0
    .catch Ljava/lang/Throwable; {:try_start_0 .. :try_end_0} :catch_0
    return-void
    :catch_0
    const-string v1, "Invalid value format"
    const/4 v2, 0x0
    invoke-static {v0, v1, v2}, Landroid/widget/Toast;->makeText(Landroid/content/Context;Ljava/lang/CharSequence;I)Landroid/widget/Toast;
    move-result-object v1
    invoke-virtual {v1}, Landroid/widget/Toast;->show()V
    return-void
.end method
