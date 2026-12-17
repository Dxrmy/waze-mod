.class public Lcom/waze/mod/PrefValueClick;
.super Ljava/lang/Object;
.implements Landroid/view/View$OnClickListener;

.field private final node:Lcom/waze/mod/PrefValueNode;
.field private final view:Lcom/waze/settings/tree/views/p;

.method public constructor <init>(Lcom/waze/mod/PrefValueNode;Lcom/waze/settings/tree/views/p;)V
    .locals 0
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V
    iput-object p1, p0, Lcom/waze/mod/PrefValueClick;->node:Lcom/waze/mod/PrefValueNode;
    iput-object p2, p0, Lcom/waze/mod/PrefValueClick;->view:Lcom/waze/settings/tree/views/p;
    return-void
.end method

.method public onClick(Landroid/view/View;)V
    .locals 6
    :try_start_0
    invoke-virtual {p1}, Landroid/view/View;->getContext()Landroid/content/Context;
    move-result-object v0
    iget-object v1, p0, Lcom/waze/mod/PrefValueClick;->node:Lcom/waze/mod/PrefValueNode;
    iget-boolean v2, v1, Lcom/waze/mod/PrefValueNode;->readOnly:Z
    if-eqz v2, :cond_edit
    new-instance v2, Landroid/app/AlertDialog$Builder;
    invoke-direct {v2, v0}, Landroid/app/AlertDialog$Builder;-><init>(Landroid/content/Context;)V
    iget-object v3, v1, Lcom/waze/mod/PrefValueNode;->key:Ljava/lang/String;
    invoke-virtual {v2, v3}, Landroid/app/AlertDialog$Builder;->setTitle(Ljava/lang/CharSequence;)Landroid/app/AlertDialog$Builder;
    new-instance v3, Ljava/lang/StringBuilder;
    const-string v4, "Read-Only ("
    invoke-direct {v3, v4}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V
    invoke-virtual {v1}, Lcom/waze/mod/PrefValueNode;->typeName()Ljava/lang/String;
    move-result-object v4
    invoke-virtual {v3, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;
    const-string v4, ")\nFile: "
    invoke-virtual {v3, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;
    iget-object v4, v1, Lcom/waze/mod/PrefValueNode;->prefName:Ljava/lang/String;
    invoke-virtual {v3, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;
    const-string v4, "\n\nValue:\n"
    invoke-virtual {v3, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;
    invoke-virtual {v1}, Lcom/waze/mod/PrefValueNode;->readRawString()Ljava/lang/String;
    move-result-object v4
    invoke-virtual {v3, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;
    invoke-virtual {v3}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;
    move-result-object v3
    invoke-virtual {v2, v3}, Landroid/app/AlertDialog$Builder;->setMessage(Ljava/lang/CharSequence;)Landroid/app/AlertDialog$Builder;
    const-string v3, "Close"
    const/4 v4, 0x0
    invoke-virtual {v2, v3, v4}, Landroid/app/AlertDialog$Builder;->setPositiveButton(Ljava/lang/CharSequence;Landroid/content/DialogInterface$OnClickListener;)Landroid/app/AlertDialog$Builder;
    invoke-virtual {v2}, Landroid/app/AlertDialog$Builder;->show()Landroid/app/AlertDialog;
    return-void
    :cond_edit
    new-instance v1, Landroid/widget/EditText;
    invoke-direct {v1, v0}, Landroid/widget/EditText;-><init>(Landroid/content/Context;)V
    iget-object v2, p0, Lcom/waze/mod/PrefValueClick;->node:Lcom/waze/mod/PrefValueNode;
    invoke-virtual {v2}, Lcom/waze/mod/PrefValueNode;->readRawString()Ljava/lang/String;
    move-result-object v2
    invoke-virtual {v1, v2}, Landroid/widget/EditText;->setText(Ljava/lang/CharSequence;)V
    iget-object v2, p0, Lcom/waze/mod/PrefValueClick;->node:Lcom/waze/mod/PrefValueNode;
    iget v2, v2, Lcom/waze/mod/PrefValueNode;->typeCode:I
    const/4 v3, 0x1
    if-eq v2, v3, :cond_int
    const/4 v3, 0x2
    if-ne v2, v3, :cond_chk_float
    :cond_int
    const/16 v3, 0x1002
    goto :set_input
    :cond_chk_float
    const/4 v3, 0x3
    if-ne v2, v3, :cond_text
    const/16 v3, 0x3002
    goto :set_input
    :cond_text
    const v3, 0x20001
    :set_input
    invoke-virtual {v1, v3}, Landroid/widget/EditText;->setInputType(I)V
    const/16 v2, 0x30
    const/16 v3, 0x18
    invoke-virtual {v1, v2, v3, v2, v3}, Landroid/widget/EditText;->setPadding(IIII)V
    new-instance v2, Landroid/app/AlertDialog$Builder;
    invoke-direct {v2, v0}, Landroid/app/AlertDialog$Builder;-><init>(Landroid/content/Context;)V
    iget-object v3, p0, Lcom/waze/mod/PrefValueClick;->node:Lcom/waze/mod/PrefValueNode;
    iget-object v3, v3, Lcom/waze/mod/PrefValueNode;->key:Ljava/lang/String;
    invoke-static {v3}, Lcom/waze/mod/SharedPrefsMenu;->friendlyKeyTitle(Ljava/lang/String;)Ljava/lang/String;
    move-result-object v3
    invoke-virtual {v2, v3}, Landroid/app/AlertDialog$Builder;->setTitle(Ljava/lang/CharSequence;)Landroid/app/AlertDialog$Builder;
    new-instance v3, Ljava/lang/StringBuilder;
    const-string v4, "File: "
    invoke-direct {v3, v4}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V
    iget-object v4, p0, Lcom/waze/mod/PrefValueClick;->node:Lcom/waze/mod/PrefValueNode;
    iget-object v4, v4, Lcom/waze/mod/PrefValueNode;->prefName:Ljava/lang/String;
    invoke-virtual {v3, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;
    const-string v4, " ("
    invoke-virtual {v3, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;
    iget-object v4, p0, Lcom/waze/mod/PrefValueClick;->node:Lcom/waze/mod/PrefValueNode;
    invoke-virtual {v4}, Lcom/waze/mod/PrefValueNode;->typeName()Ljava/lang/String;
    move-result-object v4
    invoke-virtual {v3, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;
    const-string v4, ")"
    invoke-virtual {v3, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;
    invoke-virtual {v3}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;
    move-result-object v3
    invoke-virtual {v2, v3}, Landroid/app/AlertDialog$Builder;->setMessage(Ljava/lang/CharSequence;)Landroid/app/AlertDialog$Builder;
    invoke-virtual {v2, v1}, Landroid/app/AlertDialog$Builder;->setView(Landroid/view/View;)Landroid/app/AlertDialog$Builder;
    const-string v3, "Save"
    new-instance v4, Lcom/waze/mod/PrefValueSave;
    iget-object v5, p0, Lcom/waze/mod/PrefValueClick;->node:Lcom/waze/mod/PrefValueNode;
    iget-object v0, p0, Lcom/waze/mod/PrefValueClick;->view:Lcom/waze/settings/tree/views/p;
    const/4 p1, 0x0
    invoke-direct {v4, v5, v0, v1, p1}, Lcom/waze/mod/PrefValueSave;-><init>(Lcom/waze/mod/PrefValueNode;Lcom/waze/settings/tree/views/p;Landroid/widget/EditText;Z)V
    invoke-virtual {v2, v3, v4}, Landroid/app/AlertDialog$Builder;->setPositiveButton(Ljava/lang/CharSequence;Landroid/content/DialogInterface$OnClickListener;)Landroid/app/AlertDialog$Builder;
    const-string v3, "Delete"
    new-instance v4, Lcom/waze/mod/PrefValueSave;
    const/4 p1, 0x1
    invoke-direct {v4, v5, v0, v1, p1}, Lcom/waze/mod/PrefValueSave;-><init>(Lcom/waze/mod/PrefValueNode;Lcom/waze/settings/tree/views/p;Landroid/widget/EditText;Z)V
    invoke-virtual {v2, v3, v4}, Landroid/app/AlertDialog$Builder;->setNeutralButton(Ljava/lang/CharSequence;Landroid/content/DialogInterface$OnClickListener;)Landroid/app/AlertDialog$Builder;
    const-string v3, "Cancel"
    const/4 v4, 0x0
    invoke-virtual {v2, v3, v4}, Landroid/app/AlertDialog$Builder;->setNegativeButton(Ljava/lang/CharSequence;Landroid/content/DialogInterface$OnClickListener;)Landroid/app/AlertDialog$Builder;
    invoke-virtual {v2}, Landroid/app/AlertDialog$Builder;->show()Landroid/app/AlertDialog;
    :try_end_0
    .catch Ljava/lang/Throwable; {:try_start_0 .. :try_end_0} :catch_0
    :catch_0
    return-void
.end method
