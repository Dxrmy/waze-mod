.class public Lcom/waze/mod/SharedPrefsMenu;
.super Ljava/lang/Object;

.field private static idSeq:I

.method public static nextId()Ljava/lang/String;
    .locals 3
    sget v0, Lcom/waze/mod/SharedPrefsMenu;->idSeq:I
    add-int/lit8 v0, v0, 0x1
    sput v0, Lcom/waze/mod/SharedPrefsMenu;->idSeq:I
    new-instance v1, Ljava/lang/StringBuilder;
    const-string v2, "sp_n_"
    invoke-direct {v1, v2}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V
    invoke-virtual {v1, v0}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;
    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;
    move-result-object v0
    return-object v0
.end method

.method public static appendTo(Ljava/util/List;)Ljava/util/List;
    .locals 2
    new-instance v0, Ljava/util/ArrayList;
    invoke-direct {v0, p0}, Ljava/util/ArrayList;-><init>(Ljava/util/Collection;)V
    :try_start_0
    invoke-static {}, Lcom/waze/mod/SharedPrefsMenu;->createRootNode()Lcom/waze/settings/tree/d/o;
    move-result-object v1
    if-eqz v1, :cond_done
    invoke-interface {v0, v1}, Ljava/util/List;->add(Ljava/lang/Object;)Z
    :cond_done
    :try_end_0
    .catch Ljava/lang/Throwable; {:try_start_0 .. :try_end_0} :catch_0
    :catch_0
    return-object v0
.end method

.method public static createRootNodePublic()Lcom/waze/settings/tree/d/o;
    .locals 1
    invoke-static {}, Lcom/waze/mod/SharedPrefsMenu;->createRootNode()Lcom/waze/settings/tree/d/o;
    move-result-object v0
    return-object v0
.end method

.method private static createRootNode()Lcom/waze/settings/tree/d/o;
    .locals 11
    sget-object v0, Lcom/waze/ll;->a:Lcom/waze/lc;
    invoke-virtual {v0}, Lcom/waze/lc;->a()Landroid/content/Context;
    move-result-object v0
    if-nez v0, :cond_ctx
    const/4 v0, 0x0
    return-object v0
    :cond_ctx
    invoke-virtual {v0}, Landroid/content/Context;->getApplicationInfo()Landroid/content/pm/ApplicationInfo;
    move-result-object v1
    iget-object v1, v1, Landroid/content/pm/ApplicationInfo;->dataDir:Ljava/lang/String;
    new-instance v2, Ljava/io/File;
    const-string v3, "shared_prefs"
    invoke-direct {v2, v1, v3}, Ljava/io/File;-><init>(Ljava/lang/String;Ljava/lang/String;)V
    invoke-virtual {v2}, Ljava/io/File;->listFiles()[Ljava/io/File;
    move-result-object v2
    new-instance v3, Ljava/util/ArrayList;
    invoke-direct {v3}, Ljava/util/ArrayList;-><init>()V
    if-eqz v2, :done_files
    array-length v4, v2
    const/4 v5, 0x0
    :loop_files
    if-ge v5, v4, :done_files
    aget-object v6, v2, v5
    invoke-virtual {v6}, Ljava/io/File;->getName()Ljava/lang/String;
    move-result-object v6
    const-string v7, ".xml"
    invoke-virtual {v6, v7}, Ljava/lang/String;->endsWith(Ljava/lang/String;)Z
    move-result v7
    if-eqz v7, :next_file
    invoke-virtual {v6}, Ljava/lang/String;->length()I
    move-result v7
    add-int/lit8 v7, v7, -0x4
    const/4 v8, 0x0
    invoke-virtual {v6, v8, v7}, Ljava/lang/String;->substring(II)Ljava/lang/String;
    move-result-object v6
    invoke-interface {v3, v6}, Ljava/util/List;->add(Ljava/lang/Object;)Z
    :next_file
    add-int/lit8 v5, v5, 0x1
    goto :loop_files
    :done_files
    invoke-static {v3}, Ljava/util/Collections;->sort(Ljava/util/List;)V
    new-instance v4, Ljava/util/ArrayList;
    invoke-direct {v4}, Ljava/util/ArrayList;-><init>()V
    new-instance v5, Lcom/waze/mod/RestartAppNode;
    invoke-direct {v5}, Lcom/waze/mod/RestartAppNode;-><init>()V
    invoke-interface {v4, v5}, Ljava/util/List;->add(Ljava/lang/Object;)Z
    new-instance v5, Ljava/util/ArrayList;
    invoke-direct {v5}, Ljava/util/ArrayList;-><init>()V
    invoke-interface {v3}, Ljava/util/List;->iterator()Ljava/util/Iterator;
    move-result-object v6
    :loop_build
    invoke-interface {v6}, Ljava/util/Iterator;->hasNext()Z
    move-result v7
    if-eqz v7, :done_build
    invoke-interface {v6}, Ljava/util/Iterator;->next()Ljava/lang/Object;
    move-result-object v7
    check-cast v7, Ljava/lang/String;
    invoke-static {v7}, Lcom/waze/mod/SharedPrefsMenu;->isEditable(Ljava/lang/String;)Z
    move-result v8
    if-eqz v8, :cond_ro
    const/4 v9, 0x0
    invoke-static {v0, v7, v9}, Lcom/waze/mod/SharedPrefsMenu;->createFileNode(Landroid/content/Context;Ljava/lang/String;Z)Lcom/waze/settings/tree/d/o;
    move-result-object v8
    if-eqz v8, :loop_build
    const-string v9, "waze_mod_prefs"
    invoke-virtual {v7, v9}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z
    move-result v9
    if-eqz v9, :cond_add_ed
    const/4 v9, 0x1
    invoke-interface {v4, v9, v8}, Ljava/util/List;->add(ILjava/lang/Object;)V
    goto :loop_build
    :cond_add_ed
    invoke-interface {v4, v8}, Ljava/util/List;->add(Ljava/lang/Object;)Z
    goto :loop_build
    :cond_ro
    const/4 v9, 0x1
    invoke-static {v0, v7, v9}, Lcom/waze/mod/SharedPrefsMenu;->createFileNode(Landroid/content/Context;Ljava/lang/String;Z)Lcom/waze/settings/tree/d/o;
    move-result-object v8
    if-eqz v8, :loop_build
    invoke-interface {v5, v8}, Ljava/util/List;->add(Ljava/lang/Object;)Z
    goto :loop_build
    :done_build
    invoke-interface {v5}, Ljava/util/List;->isEmpty()Z
    move-result v6
    if-nez v6, :cond_root
    invoke-static {v5}, Lcom/waze/mod/SharedPrefsMenu;->wrapReadOnly(Ljava/util/List;)Lcom/waze/mod/LabeledFolderNode;
    move-result-object v6
    invoke-interface {v4, v6}, Ljava/util/List;->add(Ljava/lang/Object;)Z
    :cond_root
    new-instance v0, Lcom/waze/mod/LabeledFolderNode;
    const-string v1, "mod_shared_prefs"
    const-string v2, "MOD_SHARED_PREFS"
    const-string v3, "Shared Prefs"
    invoke-static {v3}, Lcom/waze/ui/t/h;->f(Ljava/lang/String;)Lcom/waze/ui/aa/n;
    move-result-object v3
    const-string v5, "Edit Waze & mod prefs + restart app (system files locked)"
    invoke-direct/range {v0 .. v5}, Lcom/waze/mod/LabeledFolderNode;-><init>(Ljava/lang/String;Ljava/lang/String;Lcom/waze/ui/aa/n;Ljava/util/List;Ljava/lang/String;)V
    return-object v0
.end method

.method private static wrapReadOnly(Ljava/util/List;)Lcom/waze/mod/LabeledFolderNode;
    .locals 7
    move-object v4, p0
    new-instance v3, Ljava/lang/StringBuilder;
    const-string v1, "System & SDK (Read-Only) ("
    invoke-direct {v3, v1}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V
    invoke-interface {v4}, Ljava/util/List;->size()I
    move-result v1
    invoke-virtual {v3, v1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;
    const-string v1, ")"
    invoke-virtual {v3, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;
    invoke-virtual {v3}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;
    move-result-object v3
    invoke-static {v3}, Lcom/waze/ui/t/h;->f(Ljava/lang/String;)Lcom/waze/ui/aa/n;
    move-result-object v3
    new-instance v0, Lcom/waze/mod/LabeledFolderNode;
    const-string v1, "mod_sp_readonly"
    const-string v2, "MOD_SP_RO"
    const-string v5, "Auth, keys, Firebase & Google SDK files • Locked read-only for safety"
    invoke-direct/range {v0 .. v5}, Lcom/waze/mod/LabeledFolderNode;-><init>(Ljava/lang/String;Ljava/lang/String;Lcom/waze/ui/aa/n;Ljava/util/List;Ljava/lang/String;)V
    return-object v0
.end method

.method private static makePageNode(Lcom/waze/ui/aa/n;Ljava/util/List;Ljava/lang/String;)Lcom/waze/mod/LabeledFolderNode;
    .locals 6
    new-instance v0, Lcom/waze/mod/LabeledFolderNode;
    invoke-static {}, Lcom/waze/mod/SharedPrefsMenu;->nextId()Ljava/lang/String;
    move-result-object v1
    const-string v2, "MOD_SP_PAGE"
    move-object v3, p0
    move-object v4, p1
    move-object v5, p2
    invoke-direct/range {v0 .. v5}, Lcom/waze/mod/LabeledFolderNode;-><init>(Ljava/lang/String;Ljava/lang/String;Lcom/waze/ui/aa/n;Ljava/util/List;Ljava/lang/String;)V
    return-object v0
.end method

.method private static paginateIfLarge(Ljava/util/List;Ljava/util/List;)Ljava/util/List;
    .locals 11
    invoke-interface {p1}, Ljava/util/List;->size()I
    move-result v1
    const/16 v2, 0x3c
    if-gt v1, v2, :cond_page
    return-object p1
    :cond_page
    new-instance v0, Ljava/util/ArrayList;
    invoke-direct {v0}, Ljava/util/ArrayList;-><init>()V
    const/4 v2, 0x0
    :loop_pg
    if-ge v2, v1, :done_pg
    add-int/lit8 v3, v2, 0x32
    if-le v3, v1, :end_ok
    move v3, v1
    :end_ok
    new-instance v9, Ljava/util/ArrayList;
    invoke-interface {p1, v2, v3}, Ljava/util/List;->subList(II)Ljava/util/List;
    move-result-object v4
    invoke-direct {v9, v4}, Ljava/util/ArrayList;-><init>(Ljava/util/Collection;)V
    add-int/lit8 v4, v2, 0x1
    new-instance v5, Ljava/lang/StringBuilder;
    const-string v6, "Keys "
    invoke-direct {v5, v6}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V
    invoke-virtual {v5, v4}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;
    const-string v6, " - "
    invoke-virtual {v5, v6}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;
    invoke-virtual {v5, v3}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;
    invoke-virtual {v5}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;
    move-result-object v5
    invoke-static {v5}, Lcom/waze/ui/t/h;->f(Ljava/lang/String;)Lcom/waze/ui/aa/n;
    move-result-object v8
    invoke-interface {p0, v2}, Ljava/util/List;->get(I)Ljava/lang/Object;
    move-result-object v4
    check-cast v4, Ljava/lang/String;
    add-int/lit8 v5, v3, -0x1
    invoke-interface {p0, v5}, Ljava/util/List;->get(I)Ljava/lang/Object;
    move-result-object v5
    check-cast v5, Ljava/lang/String;
    new-instance v6, Ljava/lang/StringBuilder;
    invoke-direct {v6, v4}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V
    const-string v7, "  →  "
    invoke-virtual {v6, v7}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;
    invoke-virtual {v6, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;
    invoke-virtual {v6}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;
    move-result-object v10
    invoke-static {v8, v9, v10}, Lcom/waze/mod/SharedPrefsMenu;->makePageNode(Lcom/waze/ui/aa/n;Ljava/util/List;Ljava/lang/String;)Lcom/waze/mod/LabeledFolderNode;
    move-result-object v4
    invoke-interface {v0, v4}, Ljava/util/List;->add(Ljava/lang/Object;)Z
    move v2, v3
    goto :loop_pg
    :done_pg
    return-object v0
.end method

.method private static createFileNode(Landroid/content/Context;Ljava/lang/String;Z)Lcom/waze/settings/tree/d/o;
    .locals 10
    :try_start_0
    const/4 v0, 0x0
    invoke-virtual {p0, p1, v0}, Landroid/content/Context;->getSharedPreferences(Ljava/lang/String;I)Landroid/content/SharedPreferences;
    move-result-object v0
    invoke-interface {v0}, Landroid/content/SharedPreferences;->getAll()Ljava/util/Map;
    move-result-object v0
    new-instance v1, Ljava/util/ArrayList;
    invoke-interface {v0}, Ljava/util/Map;->keySet()Ljava/util/Set;
    move-result-object v2
    invoke-direct {v1, v2}, Ljava/util/ArrayList;-><init>(Ljava/util/Collection;)V
    invoke-static {v1}, Ljava/util/Collections;->sort(Ljava/util/List;)V
    new-instance v2, Ljava/util/ArrayList;
    invoke-direct {v2}, Ljava/util/ArrayList;-><init>()V
    invoke-interface {v1}, Ljava/util/List;->iterator()Ljava/util/Iterator;
    move-result-object v3
    :loop_keys
    invoke-interface {v3}, Ljava/util/Iterator;->hasNext()Z
    move-result v4
    if-eqz v4, :done_keys
    invoke-interface {v3}, Ljava/util/Iterator;->next()Ljava/lang/Object;
    move-result-object v4
    check-cast v4, Ljava/lang/String;
    invoke-interface {v0, v4}, Ljava/util/Map;->get(Ljava/lang/Object;)Ljava/lang/Object;
    move-result-object v5
    instance-of v6, v5, Ljava/lang/Boolean;
    if-eqz v6, :cond_val
    if-nez p2, :ro_bool
    invoke-static {}, Lcom/waze/mod/SharedPrefsMenu;->nextId()Ljava/lang/String;
    move-result-object v6
    new-instance v7, Lcom/waze/mod/PrefBoolHandler;
    invoke-direct {v7, p1, v4}, Lcom/waze/mod/PrefBoolHandler;-><init>(Ljava/lang/String;Ljava/lang/String;)V
    invoke-static {v4}, Lcom/waze/mod/SharedPrefsMenu;->friendlyKeyTitle(Ljava/lang/String;)Ljava/lang/String;
    move-result-object v5
    new-instance v8, Lcom/waze/settings/tree/d/t;
    const-string v9, "MOD_SP_BOOL"
    invoke-direct {v8, v6, v5, v9, v7}, Lcom/waze/settings/tree/d/t;-><init>(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Lcom/waze/settings/tree/c/b;)V
    invoke-interface {v2, v8}, Ljava/util/List;->add(Ljava/lang/Object;)Z
    goto :loop_keys
    :ro_bool
    const/4 v6, 0x5
    goto :mk_val
    :cond_val
    instance-of v6, v5, Ljava/lang/Integer;
    if-eqz v6, :chk_long
    const/4 v6, 0x1
    goto :mk_val
    :chk_long
    instance-of v6, v5, Ljava/lang/Long;
    if-eqz v6, :chk_float
    const/4 v6, 0x2
    goto :mk_val
    :chk_float
    instance-of v6, v5, Ljava/lang/Float;
    if-eqz v6, :chk_set
    const/4 v6, 0x3
    goto :mk_val
    :chk_set
    instance-of v6, v5, Ljava/util/Set;
    if-eqz v6, :chk_str
    const/4 v6, 0x4
    goto :mk_val
    :chk_str
    const/4 v6, 0x0
    :mk_val
    new-instance v7, Lcom/waze/mod/PrefValueNode;
    invoke-direct {v7, p1, v4, v6, p2}, Lcom/waze/mod/PrefValueNode;-><init>(Ljava/lang/String;Ljava/lang/String;IZ)V
    invoke-interface {v2, v7}, Ljava/util/List;->add(Ljava/lang/Object;)Z
    goto :loop_keys
    :done_keys
    invoke-interface {v2}, Ljava/util/List;->size()I
    move-result v6
    invoke-static {v1, v2}, Lcom/waze/mod/SharedPrefsMenu;->paginateIfLarge(Ljava/util/List;Ljava/util/List;)Ljava/util/List;
    move-result-object v4
    const/16 v7, 0x1e
    if-le v6, v7, :no_search_row
    new-instance v7, Ljava/util/ArrayList;
    invoke-direct {v7, v4}, Ljava/util/ArrayList;-><init>(Ljava/util/Collection;)V
    new-instance v4, Lcom/waze/mod/PrefSearchNode;
    invoke-direct {v4, p1, p2}, Lcom/waze/mod/PrefSearchNode;-><init>(Ljava/lang/String;Z)V
    const/4 v5, 0x0
    invoke-interface {v7, v5, v4}, Ljava/util/List;->add(ILjava/lang/Object;)V
    move-object v4, v7
    :no_search_row
    invoke-static {}, Lcom/waze/mod/SharedPrefsMenu;->nextId()Ljava/lang/String;
    move-result-object v1
    invoke-static {p1}, Lcom/waze/mod/SharedPrefsMenu;->friendlyTitle(Ljava/lang/String;)Ljava/lang/String;
    move-result-object v5
    new-instance v3, Ljava/lang/StringBuilder;
    invoke-direct {v3, v5}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V
    const-string v7, " ("
    invoke-virtual {v3, v7}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;
    invoke-virtual {v3, v6}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;
    const-string v7, ")"
    invoke-virtual {v3, v7}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;
    invoke-virtual {v3}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;
    move-result-object v3
    invoke-static {v3}, Lcom/waze/ui/t/h;->f(Ljava/lang/String;)Lcom/waze/ui/aa/n;
    move-result-object v3
    invoke-static {p1}, Lcom/waze/mod/SharedPrefsMenu;->friendlyDesc(Ljava/lang/String;)Ljava/lang/String;
    move-result-object v5
    new-instance v0, Lcom/waze/mod/LabeledFolderNode;
    const-string v2, "MOD_SP_FILE"
    invoke-direct/range {v0 .. v5}, Lcom/waze/mod/LabeledFolderNode;-><init>(Ljava/lang/String;Ljava/lang/String;Lcom/waze/ui/aa/n;Ljava/util/List;Ljava/lang/String;)V
    return-object v0
    :try_end_0
    .catch Ljava/lang/Throwable; {:try_start_0 .. :try_end_0} :catch_0
    :catch_0
    const/4 v0, 0x0
    return-object v0
.end method

.method private static isEditable(Ljava/lang/String;)Z
    .locals 2
    const/4 v1, 0x1
    const-string v0, "waze_mod_prefs"
    invoke-virtual {p0, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z
    move-result v0
    if-eqz v0, :e1
    return v1
    :e1
    const-string v0, "com.waze.config.offline"
    invoke-virtual {p0, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z
    move-result v0
    if-eqz v0, :e2
    return v1
    :e2
    const-string v0, "com.waze.display_settings"
    invoke-virtual {p0, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z
    move-result v0
    if-eqz v0, :e3
    return v1
    :e3
    const-string v0, "com.waze.app_icon"
    invoke-virtual {p0, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z
    move-result v0
    if-eqz v0, :e4
    return v1
    :e4
    const-string v0, "com.waze.parked"
    invoke-virtual {p0, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z
    move-result v0
    if-eqz v0, :e5
    return v1
    :e5
    const-string v0, "com.waze.red_dot"
    invoke-virtual {p0, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z
    move-result v0
    if-eqz v0, :e6
    return v1
    :e6
    const-string v0, "com.waze_preferences"
    invoke-virtual {p0, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z
    move-result v0
    if-eqz v0, :e7
    return v1
    :e7
    const-string v0, "WAZE MAIN PREFS"
    invoke-virtual {p0, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z
    move-result v0
    if-eqz v0, :e8
    return v1
    :e8
    const-string v0, "pref.privacy"
    invoke-virtual {p0, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z
    move-result v0
    if-eqz v0, :e9
    return v1
    :e9
    const-string v0, "com.waze.sdk.scopes"
    invoke-virtual {p0, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z
    move-result v0
    if-eqz v0, :e10
    return v1
    :e10
    const/4 v0, 0x0
    return v0
.end method

.method private static friendlyTitle(Ljava/lang/String;)Ljava/lang/String;
    .locals 2
    const-string v0, "waze_mod_prefs"
    invoke-virtual {p0, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z
    move-result v1
    if-eqz v1, :t1
    const-string v0, "Mod Settings"
    return-object v0
    :t1
    const-string v0, "com.waze.config.offline"
    invoke-virtual {p0, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z
    move-result v1
    if-eqz v1, :t2
    const-string v0, "Waze Feature Flags & Config"
    return-object v0
    :t2
    const-string v0, "com.waze.display_settings"
    invoke-virtual {p0, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z
    move-result v1
    if-eqz v1, :t3
    const-string v0, "Display Settings"
    return-object v0
    :t3
    const-string v0, "com.waze.app_icon"
    invoke-virtual {p0, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z
    move-result v1
    if-eqz v1, :t4
    const-string v0, "App Icon"
    return-object v0
    :t4
    const-string v0, "com.waze.parked"
    invoke-virtual {p0, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z
    move-result v1
    if-eqz v1, :t5
    const-string v0, "Parked Car Location"
    return-object v0
    :t5
    const-string v0, "com.waze.red_dot"
    invoke-virtual {p0, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z
    move-result v1
    if-eqz v1, :t6
    const-string v0, "Unread Badge Dots"
    return-object v0
    :t6
    const-string v0, "WAZE MAIN PREFS"
    invoke-virtual {p0, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z
    move-result v1
    if-eqz v1, :t7
    const-string v0, "Waze Main Prefs"
    return-object v0
    :t7
    const-string v0, "com.waze_preferences"
    invoke-virtual {p0, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z
    move-result v1
    if-eqz v1, :t8
    const-string v0, "Default App Preferences"
    return-object v0
    :t8
    const-string v0, "com.waze.sdk.scopes"
    invoke-virtual {p0, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z
    move-result v1
    if-eqz v1, :t9
    const-string v0, "Audio & Partner SDK Scopes"
    return-object v0
    :t9
    const-string v0, "pref.privacy"
    invoke-virtual {p0, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z
    move-result v1
    if-eqz v1, :t10
    const-string v0, "Privacy & Consent"
    return-object v0
    :t10
    const-string v0, "waze.WebUrlPermissions"
    invoke-virtual {p0, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z
    move-result v1
    if-eqz v1, :t11
    const-string v0, "In-App Web Permissions"
    return-object v0
    :t11
    const-string v0, "waze.WebUrlUsages"
    invoke-virtual {p0, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z
    move-result v1
    if-eqz v1, :t12
    const-string v0, "In-App Web Usage Log"
    return-object v0
    :t12
    const-string v0, "com.waze.authentication"
    invoke-virtual {p0, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z
    move-result v1
    if-eqz v1, :t13
    const-string v0, "Account & Login State"
    return-object v0
    :t13
    const-string v0, "com.waze.appuid"
    invoke-virtual {p0, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z
    move-result v1
    if-eqz v1, :t14
    const-string v0, "App Install ID"
    return-object v0
    :t14
    const-string v0, "com.waze.Keys"
    invoke-virtual {p0, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z
    move-result v1
    if-eqz v1, :t15
    const-string v0, "Internal Crypto & API Keys"
    return-object v0
    :t15
    const-string v0, "referrer"
    invoke-virtual {p0, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z
    move-result v1
    if-eqz v1, :t16
    const-string v0, "Install Referrer"
    return-object v0
    :t16
    const-string v0, "com.google.android.apps.ridematch.utils.preferences"
    invoke-virtual {p0, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z
    move-result v1
    if-eqz v1, :t17
    const-string v0, "Waze Carpool (Legacy)"
    return-object v0
    :t17
    const-string v0, "WebViewChromiumPrefs"
    invoke-virtual {p0, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z
    move-result v1
    if-eqz v1, :t18
    const-string v0, "Built-in Browser (WebView)"
    return-object v0
    :t18
    const-string v0, "com.google.android.gms.appid"
    invoke-virtual {p0, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z
    move-result v1
    if-eqz v1, :t19
    const-string v0, "Google Play Services App ID"
    return-object v0
    :t19
    const-string v0, "com.google.firebase.crashlytics"
    invoke-virtual {p0, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z
    move-result v1
    if-eqz v1, :t20
    const-string v0, "Crash Reporting (Crashlytics)"
    return-object v0
    :t20
    const-string v0, "com.google.firebase.messaging"
    invoke-virtual {p0, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z
    move-result v1
    if-eqz v1, :t21
    const-string v0, "Push Notifications (FCM)"
    return-object v0
    :t21
    const-string v0, "FirebaseHeartBeat"
    invoke-virtual {p0, v0}, Ljava/lang/String;->startsWith(Ljava/lang/String;)Z
    move-result v1
    if-eqz v1, :t22
    const-string v0, "Firebase Heartbeat Telemetry"
    return-object v0
    :t22
    const-string v0, "frc_"
    invoke-virtual {p0, v0}, Ljava/lang/String;->startsWith(Ljava/lang/String;)Z
    move-result v1
    if-eqz v1, :t23
    const-string v0, "Firebase Performance Config"
    return-object v0
    :t23
    const-string v0, "OriginVisitLogger"
    invoke-virtual {p0, v0}, Ljava/lang/String;->contains(Ljava/lang/CharSequence;)Z
    move-result v1
    if-eqz v1, :t24
    const-string v0, "Ad Visit Logger"
    return-object v0
    :t24
    return-object p0
.end method

.method private static friendlyDesc(Ljava/lang/String;)Ljava/lang/String;
    .locals 2
    const-string v0, "waze_mod_prefs"
    invoke-virtual {p0, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z
    move-result v1
    if-eqz v1, :d1
    const-string v0, "Custom mod toggles & live alert distances • No restart needed"
    return-object v0
    :d1
    const-string v0, "com.waze.config.offline"
    invoke-virtual {p0, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z
    move-result v1
    if-eqz v1, :d2
    const-string v0, "Cached Waze feature flags & alert configs • Restart required"
    return-object v0
    :d2
    const-string v0, "com.waze.display_settings"
    invoke-virtual {p0, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z
    move-result v1
    if-eqz v1, :d3
    const-string v0, "Screen & map display state • Restart required"
    return-object v0
    :d3
    const-string v0, "com.waze.app_icon"
    invoke-virtual {p0, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z
    move-result v1
    if-eqz v1, :d4
    const-string v0, "Selected Waze launcher icon • Restart required"
    return-object v0
    :d4
    const-string v0, "com.waze.parked"
    invoke-virtual {p0, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z
    move-result v1
    if-eqz v1, :d5
    const-string v0, "Saved parked car pin & timestamp • Restart required"
    return-object v0
    :d5
    const-string v0, "com.waze.red_dot"
    invoke-virtual {p0, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z
    move-result v1
    if-eqz v1, :d6
    const-string v0, "Unread menu badge dot flags • Restart required"
    return-object v0
    :d6
    const-string v0, "WAZE MAIN PREFS"
    invoke-virtual {p0, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z
    move-result v1
    if-eqz v1, :d7
    const-string v0, "Legacy Android prefs (User-Agent) • Restart required"
    return-object v0
    :d7
    const-string v0, "com.waze_preferences"
    invoke-virtual {p0, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z
    move-result v1
    if-eqz v1, :d8
    const-string v0, "Default Android app preferences • Restart required"
    return-object v0
    :d8
    const-string v0, "com.waze.sdk.scopes"
    invoke-virtual {p0, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z
    move-result v1
    if-eqz v1, :d9
    const-string v0, "Music & partner audio SDK permissions • Restart required"
    return-object v0
    :d9
    const-string v0, "pref.privacy"
    invoke-virtual {p0, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z
    move-result v1
    if-eqz v1, :d10
    const-string v0, "GDPR & privacy consent flags • Restart required"
    return-object v0
    :d10
    const-string v0, "waze.WebUrlPermissions"
    invoke-virtual {p0, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z
    move-result v1
    if-eqz v1, :d11
    const-string v0, "Allowed in-app web domains • Read-Only"
    return-object v0
    :d11
    const-string v0, "waze.WebUrlUsages"
    invoke-virtual {p0, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z
    move-result v1
    if-eqz v1, :d12
    const-string v0, "In-app web domain usage counters • Read-Only"
    return-object v0
    :d12
    const-string v0, "com.waze.authentication"
    invoke-virtual {p0, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z
    move-result v1
    if-eqz v1, :d13
    const-string v0, "Login & session tokens • Read-Only (editing breaks login)"
    return-object v0
    :d13
    const-string v0, "com.waze.appuid"
    invoke-virtual {p0, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z
    move-result v1
    if-eqz v1, :d14
    const-string v0, "Unique install/device ID • Read-Only (editing breaks sync)"
    return-object v0
    :d14
    const-string v0, "com.waze.Keys"
    invoke-virtual {p0, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z
    move-result v1
    if-eqz v1, :d15
    const-string v0, "Internal crypto/API keys • Read-Only (editing breaks API)"
    return-object v0
    :d15
    const-string v0, "referrer"
    invoke-virtual {p0, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z
    move-result v1
    if-eqz v1, :d16
    const-string v0, "Play Store install attribution tag • Read-Only"
    return-object v0
    :d16
    const-string v0, "com.google.android.apps.ridematch.utils.preferences"
    invoke-virtual {p0, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z
    move-result v1
    if-eqz v1, :d17
    const-string v0, "Deprecated Waze Carpool leftover • Read-Only"
    return-object v0
    :d17
    const-string v0, "WebViewChromiumPrefs"
    invoke-virtual {p0, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z
    move-result v1
    if-eqz v1, :d18
    const-string v0, "Chromium WebView engine state • Read-Only"
    return-object v0
    :d18
    const-string v0, "com.google.android.gms.appid"
    invoke-virtual {p0, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z
    move-result v1
    if-eqz v1, :d19
    const-string v0, "Google Play Services token • Read-Only"
    return-object v0
    :d19
    const-string v0, "com.google.firebase.crashlytics"
    invoke-virtual {p0, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z
    move-result v1
    if-eqz v1, :d20
    const-string v0, "Firebase crash-reporting state • Read-Only"
    return-object v0
    :d20
    const-string v0, "com.google.firebase.messaging"
    invoke-virtual {p0, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z
    move-result v1
    if-eqz v1, :d21
    const-string v0, "Firebase push notification tokens • Read-Only"
    return-object v0
    :d21
    const-string v0, "FirebaseHeartBeat"
    invoke-virtual {p0, v0}, Ljava/lang/String;->startsWith(Ljava/lang/String;)Z
    move-result v1
    if-eqz v1, :d22
    const-string v0, "Firebase telemetry ping timestamps • Read-Only"
    return-object v0
    :d22
    const-string v0, "frc_"
    invoke-virtual {p0, v0}, Ljava/lang/String;->startsWith(Ljava/lang/String;)Z
    move-result v1
    if-eqz v1, :d23
    const-string v0, "Firebase remote performance flags • Read-Only"
    return-object v0
    :d23
    const-string v0, "OriginVisitLogger"
    invoke-virtual {p0, v0}, Ljava/lang/String;->contains(Ljava/lang/CharSequence;)Z
    move-result v1
    if-eqz v1, :d24
    const-string v0, "Ad / sponsored pin visit telemetry • Read-Only"
    return-object v0
    :d24
    new-instance v0, Ljava/lang/StringBuilder;
    invoke-direct {v0, p0}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V
    const-string v1, " • Read-Only (unlisted system file)"
    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;
    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;
    move-result-object v0
    return-object v0
.end method

.method public static friendlyKeyTitle(Ljava/lang/String;)Ljava/lang/String;
    .locals 2
    const-string v0, "mod_show_stop_signs"
    invoke-virtual {p0, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z
    move-result v1
    if-eqz v1, :k1
    const-string v0, "Show OSM Stop Signs"
    return-object v0
    :k1
    const-string v0, "alert_heavy_traffic_m"
    invoke-virtual {p0, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z
    move-result v1
    if-eqz v1, :k2
    const-string v0, "Heavy Traffic Alert Distance"
    return-object v0
    :k2
    const-string v0, "alert_accident_m"
    invoke-virtual {p0, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z
    move-result v1
    if-eqz v1, :k3
    const-string v0, "Accident Alert Distance"
    return-object v0
    :k3
    const-string v0, "alert_police_m"
    invoke-virtual {p0, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z
    move-result v1
    if-eqz v1, :k4
    const-string v0, "Police Alert Distance"
    return-object v0
    :k4
    const-string v0, "alert_enforcement_freeway_m"
    invoke-virtual {p0, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z
    move-result v1
    if-eqz v1, :k5
    const-string v0, "Camera Distance (Motorway)"
    return-object v0
    :k5
    const-string v0, "alert_enforcement_highway_m"
    invoke-virtual {p0, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z
    move-result v1
    if-eqz v1, :k6
    const-string v0, "Camera Distance (A-Road / Highway)"
    return-object v0
    :k6
    const-string v0, "alert_enforcement_streets_m"
    invoke-virtual {p0, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z
    move-result v1
    if-eqz v1, :k7
    const-string v0, "Camera Distance (Local Streets)"
    return-object v0
    :k7
    const-string v0, "alert_hazard_m"
    invoke-virtual {p0, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z
    move-result v1
    if-eqz v1, :k8
    const-string v0, "Hazard Alert Distance"
    return-object v0
    :k8
    const-string v0, "alert_aa_headsup_freeway_m"
    invoke-virtual {p0, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z
    move-result v1
    if-eqz v1, :k9
    const-string v0, "Android Auto Heads-Up (Motorway)"
    return-object v0
    :k9
    const-string v0, "alert_aa_headsup_normal_m"
    invoke-virtual {p0, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z
    move-result v1
    if-eqz v1, :k10
    const-string v0, "Android Auto Heads-Up (Normal Roads)"
    return-object v0
    :k10
    const-string v0, "alert_nearing_destination_m"
    invoke-virtual {p0, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z
    move-result v1
    if-eqz v1, :k11
    const-string v0, "Nearing Destination Banner Distance"
    return-object v0
    :k11
    const-string v0, "mod_speed_limits"
    invoke-virtual {p0, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z
    move-result v1
    if-eqz v1, :k12
    const-string v0, "Speed Limits (Always Show + Drop Warnings)"
    return-object v0
    :k12
    const-string v0, "mod_cam_chime_below_limit"
    invoke-virtual {p0, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z
    move-result v1
    if-eqz v1, :k13
    const-string v0, "Camera Chime Below Speed Limit"
    return-object v0
    :k13
    const-string v0, "mod_high_refresh_rate"
    invoke-virtual {p0, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z
    move-result v1
    if-eqz v1, :k14
    const-string v0, "Allow High Refresh Rate (120 Hz)"
    return-object v0
    :k14
    const-string v0, "mod_show_fps"
    invoke-virtual {p0, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z
    move-result v1
    if-eqz v1, :k15
    const-string v0, "Show Live FPS Counter"
    return-object v0
    :k15
    const-string v0, "mod_always_show_speedo"
    invoke-virtual {p0, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z
    move-result v1
    if-eqz v1, :k16
    const-string v0, "Always Show Speedometer"
    return-object v0
    :k16
    const-string v0, "mod_bigger_pins"
    invoke-virtual {p0, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z
    move-result v1
    if-eqz v1, :k17
    const-string v0, "Bigger Map & Alert Pins"
    return-object v0
    :k17
    const-string v0, "mod_any_audio_partner"
    invoke-virtual {p0, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z
    move-result v1
    if-eqz v1, :k18
    const-string v0, "Any Audio App as Partner (Restart)"
    return-object v0
    :k18
    const-string v0, "mod_audio_partner_pkg"
    invoke-virtual {p0, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z
    move-result v1
    if-eqz v1, :k19
    const-string v0, "Audio Partner Package Name"
    return-object v0
    :k19
    const-string v0, "mod_aa_traffic_meter"
    invoke-virtual {p0, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z
    move-result v1
    if-eqz v1, :k20
    const-string v0, "Android Auto: Traffic Meter (Restart)"
    return-object v0
    :k20
    const-string v0, "mod_aa_smooth_car"
    invoke-virtual {p0, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z
    move-result v1
    if-eqz v1, :k21
    const-string v0, "Android Auto: Smoother Map & Car Trip (Restart)"
    return-object v0
    :k21
    const-string v0, "mod_car_map_zoom"
    invoke-virtual {p0, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z
    move-result v1
    if-eqz v1, :k22
    const-string v0, "Android Auto: Immersive Car Map Zoom"
    return-object v0
    :k22
    const-string v0, "mod_lane_guidance"
    invoke-virtual {p0, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z
    move-result v1
    if-eqz v1, :k23
    const-string v0, "Lane Guidance (Incl. Straight-Ahead)"
    return-object v0
    :k23
    const-string v0, "mod_brief_voice"
    invoke-virtual {p0, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z
    move-result v1
    if-eqz v1, :k24
    const-string v0, "Brief Voice Guidance"
    return-object v0
    :k24
    const-string v0, "mod_extra_map_info"
    invoke-virtual {p0, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z
    move-result v1
    if-eqz v1, :k25
    const-string v0, "Extra Map Info (Compass + Toll Prices)"
    return-object v0
    :k25
    const-string v0, "mod_lock_auto_zoom"
    invoke-virtual {p0, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z
    move-result v1
    if-eqz v1, :k26
    const-string v0, "Lock Auto-Zoom (Prevent Reset)"
    return-object v0
    :k26
    const-string v0, "mod_disable_resume_drive"
    invoke-virtual {p0, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z
    move-result v1
    if-eqz v1, :k27
    const-string v0, "Disable Resume Drive Prompt"
    return-object v0
    :k27
    const-string v0, "mod_unlock_keep_mood"
    invoke-virtual {p0, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z
    move-result v1
    if-eqz v1, :k28
    const-string v0, "Unlock Moods & Keep After Restart"
    return-object v0
    :k28
    const-string v0, "mod_saved_mood"
    invoke-virtual {p0, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z
    move-result v1
    if-eqz v1, :k29
    const-string v0, "Locked Driver Mood ID"
    return-object v0
    :k29
    const-string v0, "mod_no_telemetry"
    invoke-virtual {p0, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z
    move-result v1
    if-eqz v1, :k30
    const-string v0, "No Telemetry & No Usage Stats"
    return-object v0
    :k30
    const-string v0, "mod_keep_alive"
    invoke-virtual {p0, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z
    move-result v1
    if-eqz v1, :k31
    const-string v0, "Keep Waze Alive in Background (30m)"
    return-object v0
    :k31
    const-string v0, "mod_oled_night_map"
    invoke-virtual {p0, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z
    move-result v1
    if-eqz v1, :k32
    const-string v0, "OLED Pure Black Night Map (Restart)"
    return-object v0
    :k32
    const-string v0, "mod_oled_splash"
    invoke-virtual {p0, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z
    move-result v1
    if-eqz v1, :k33
    const-string v0, "OLED Pure Black Launch Screen (Restart)"
    return-object v0
    :k33
    const-string v0, "mod_stop_bearing_filter"
    invoke-virtual {p0, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z
    move-result v1
    if-eqz v1, :k34
    const-string v0, "OSM Stop Sign Forward Cone Filter (±35°)"
    return-object v0
    :k34
    const-string v0, "mod_stop_chime"
    invoke-virtual {p0, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z
    move-result v1
    if-eqz v1, :k35
    const-string v0, "OSM Stop Sign Approach Chime (Default Beep)"
    return-object v0
    :k35
    const-string v0, "mod_stop_max_zoom"
    invoke-virtual {p0, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z
    move-result v1
    if-eqz v1, :k36
    const-string v0, "OSM Pin Max Zoom-Out Level"
    return-object v0
    :k36
    const-string v0, "mod_voice_preview_enabled"
    invoke-virtual {p0, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z
    move-result v1
    if-eqz v1, :k37
    const-string v0, "Voice Previewer in Voice & Sound"
    return-object v0
    :k37
    const-string v0, "mod_show_bus_gates"
    invoke-virtual {p0, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z
    move-result v1
    if-eqz v1, :k38
    const-string v0, "Show OSM Bus Gates & Traps"
    return-object v0
    :k38
    const-string v0, "mod_show_zebra_crossings"
    invoke-virtual {p0, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z
    move-result v1
    if-eqz v1, :k39
    const-string v0, "Show OSM Zebra Crossings"
    return-object v0
    :k39
    const-string v0, "mod_show_speed_bumps"
    invoke-virtual {p0, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z
    move-result v1
    if-eqz v1, :k40
    const-string v0, "Show OSM Side-Road Speed Bumps"
    return-object v0
    :k40
    const-string v0, "mod_show_mini_roundabouts"
    invoke-virtual {p0, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z
    move-result v1
    if-eqz v1, :k41
    const-string v0, "Show OSM Mini-Roundabouts"
    return-object v0
    :k41
    const-string v0, "mod_chime_file"
    invoke-virtual {p0, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z
    move-result v1
    if-eqz v1, :k42
    const-string v0, "OSM Stop Sign Chime Sound"
    return-object v0
    :k42
    return-object p0
.end method

.method public static friendlyKeyDesc(Ljava/lang/String;)Ljava/lang/String;
    .locals 2
    const-string v0, "alert_heavy_traffic_m"
    invoke-virtual {p0, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z
    move-result v1
    if-eqz v1, :kd1
    const-string v0, "Heavy traffic jam warning • Live"
    return-object v0
    :kd1
    const-string v0, "alert_accident_m"
    invoke-virtual {p0, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z
    move-result v1
    if-eqz v1, :kd2
    const-string v0, "Crash & accident warning • Live"
    return-object v0
    :kd2
    const-string v0, "alert_police_m"
    invoke-virtual {p0, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z
    move-result v1
    if-eqz v1, :kd3
    const-string v0, "Driver-reported police & mobile vans • Live"
    return-object v0
    :kd3
    const-string v0, "alert_enforcement_freeway_m"
    invoke-virtual {p0, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z
    move-result v1
    if-eqz v1, :kd4
    const-string v0, "Speed & enforcement cams on motorways • Live"
    return-object v0
    :kd4
    const-string v0, "alert_enforcement_highway_m"
    invoke-virtual {p0, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z
    move-result v1
    if-eqz v1, :kd5
    const-string v0, "Speed & enforcement cams on major roads • Live"
    return-object v0
    :kd5
    const-string v0, "alert_enforcement_streets_m"
    invoke-virtual {p0, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z
    move-result v1
    if-eqz v1, :kd6
    const-string v0, "Speed & enforcement cams on urban streets • Live"
    return-object v0
    :kd6
    const-string v0, "alert_hazard_m"
    invoke-virtual {p0, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z
    move-result v1
    if-eqz v1, :kd7
    const-string v0, "Road hazards & debris warning • Live"
    return-object v0
    :kd7
    const-string v0, "alert_aa_headsup_freeway_m"
    invoke-virtual {p0, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z
    move-result v1
    if-eqz v1, :kd8
    const-string v0, "Android Auto card distance (motorways) • Live"
    return-object v0
    :kd8
    const-string v0, "alert_aa_headsup_normal_m"
    invoke-virtual {p0, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z
    move-result v1
    if-eqz v1, :kd9
    const-string v0, "Android Auto card distance (normal roads) • Live"
    return-object v0
    :kd9
    const-string v0, "alert_nearing_destination_m"
    invoke-virtual {p0, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z
    move-result v1
    if-eqz v1, :kd10
    const-string v0, "Arrival card distance (0 = disabled) • Live"
    return-object v0
    :kd10
    const-string v0, "mod_audio_partner_pkg"
    invoke-virtual {p0, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z
    move-result v1
    if-eqz v1, :kd11
    const-string v0, "Package name for Any Audio App partner • Restart"
    return-object v0
    :kd11
    const-string v0, "mod_saved_mood"
    invoke-virtual {p0, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z
    move-result v1
    if-eqz v1, :kd12
    const-string v0, "Mood ID restored on launch (empty = auto) • Restart"
    return-object v0
    :kd12
    const-string v0, "mod_stop_max_zoom"
    invoke-virtual {p0, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z
    move-result v1
    if-eqz v1, :kd13
    const-string v0, "Hide OSM pins when zoomed out past level (0.005) • Live"
    return-object v0
    :kd13
    const-string v0, "mod_chime_file"
    invoke-virtual {p0, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z
    move-result v1
    if-eqz v1, :kd14
    const-string v0, "Built-in chime filename (see Voice Previewer) • Live"
    return-object v0
    :kd14
    const/4 v0, 0x0
    return-object v0
.end method