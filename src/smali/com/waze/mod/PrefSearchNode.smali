.class public Lcom/waze/mod/PrefSearchNode;
.super Lcom/waze/settings/tree/f;
.implements Landroid/view/View$OnClickListener;

.field private final prefName:Ljava/lang/String;
.field private final readOnly:Z
.field private page:Lcom/waze/settings/cx;
.field private barView:Landroid/widget/LinearLayout;
.field private searchInput:Landroid/widget/EditText;
.field private resetBtn:Landroid/widget/Button;
.field private savedOriginals:Ljava/util/List;

.method public constructor <init>(Ljava/lang/String;Z)V
    .locals 9
    invoke-static {}, Lcom/waze/mod/SharedPrefsMenu;->nextId()Ljava/lang/String;
    move-result-object v1
    sget-object v2, Lcom/waze/settings/bj;->a:Lcom/waze/settings/bj;
    const-string v3, "MOD_SP_SEARCH"
    const-string v4, "Search"
    invoke-static {v4}, Lcom/waze/ui/t/h;->f(Ljava/lang/String;)Lcom/waze/ui/aa/n;
    move-result-object v4
    const/4 v5, 0x0
    sget-object v6, Lcom/waze/settings/tree/c;->a:Lcom/waze/settings/tree/c;
    const/4 v7, 0x0
    const/16 v8, 0x1d0
    move-object v0, p0
    invoke-direct/range {v0 .. v8}, Lcom/waze/settings/tree/f;-><init>(Ljava/lang/String;Lcom/waze/settings/bj;Ljava/lang/String;Lcom/waze/ui/aa/n;Lcom/waze/ui/aa/n;Lcom/waze/settings/tree/d;Lcom/waze/settings/tree/c/c;I)V
    iput-object p1, p0, Lcom/waze/mod/PrefSearchNode;->prefName:Ljava/lang/String;
    iput-boolean p2, p0, Lcom/waze/mod/PrefSearchNode;->readOnly:Z
    return-void
.end method

.method protected O(Lcom/waze/settings/cx;)Landroid/view/View;
    .locals 6
    iput-object p1, p0, Lcom/waze/mod/PrefSearchNode;->page:Lcom/waze/settings/cx;
    const/4 v0, 0x0
    iput-object v0, p0, Lcom/waze/mod/PrefSearchNode;->savedOriginals:Ljava/util/List;
    invoke-interface {p1}, Lcom/waze/settings/cx;->i()Landroid/content/Context;
    move-result-object v0
    new-instance v1, Landroid/widget/LinearLayout;
    invoke-direct {v1, v0}, Landroid/widget/LinearLayout;-><init>(Landroid/content/Context;)V
    const/4 v2, 0x0
    invoke-virtual {v1, v2}, Landroid/widget/LinearLayout;->setOrientation(I)V
    const/16 v2, 0x18
    const/16 v3, 0x10
    invoke-virtual {v1, v2, v3, v2, v3}, Landroid/widget/LinearLayout;->setPadding(IIII)V
    new-instance v2, Landroid/widget/EditText;
    invoke-direct {v2, v0}, Landroid/widget/EditText;-><init>(Landroid/content/Context;)V
    const-string v3, "Search keys (e.g. CAMERA, ZOOM)..."
    invoke-virtual {v2, v3}, Landroid/widget/EditText;->setHint(Ljava/lang/CharSequence;)V
    const/4 v3, 0x1
    invoke-virtual {v2, v3}, Landroid/widget/EditText;->setSingleLine(Z)V
    new-instance v3, Landroid/widget/LinearLayout$LayoutParams;
    const/4 v4, 0x0
    const/4 v5, -0x2
    const/high16 v0, 0x3f800000
    invoke-direct {v3, v4, v5, v0}, Landroid/widget/LinearLayout$LayoutParams;-><init>(IIF)V
    invoke-virtual {v1, v2, v3}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V
    iput-object v2, p0, Lcom/waze/mod/PrefSearchNode;->searchInput:Landroid/widget/EditText;
    invoke-interface {p1}, Lcom/waze/settings/cx;->i()Landroid/content/Context;
    move-result-object v0
    new-instance v3, Landroid/widget/Button;
    invoke-direct {v3, v0}, Landroid/widget/Button;-><init>(Landroid/content/Context;)V
    const-string v4, "Search"
    invoke-virtual {v3, v4}, Landroid/widget/Button;->setText(Ljava/lang/CharSequence;)V
    invoke-virtual {v3, p0}, Landroid/widget/Button;->setOnClickListener(Landroid/view/View$OnClickListener;)V
    invoke-virtual {v1, v3}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V
    new-instance v3, Landroid/widget/Button;
    invoke-direct {v3, v0}, Landroid/widget/Button;-><init>(Landroid/content/Context;)V
    const-string v4, "Clear"
    invoke-virtual {v3, v4}, Landroid/widget/Button;->setText(Ljava/lang/CharSequence;)V
    invoke-virtual {v3, p0}, Landroid/widget/Button;->setOnClickListener(Landroid/view/View$OnClickListener;)V
    iput-object v3, p0, Lcom/waze/mod/PrefSearchNode;->resetBtn:Landroid/widget/Button;
    invoke-virtual {v1, v3}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V
    iput-object v1, p0, Lcom/waze/mod/PrefSearchNode;->barView:Landroid/widget/LinearLayout;
    return-object v1
.end method

.method public onClick(Landroid/view/View;)V
    .locals 12
    :try_start_0
    iget-object v0, p0, Lcom/waze/mod/PrefSearchNode;->barView:Landroid/widget/LinearLayout;
    if-nez v0, :has_bar
    return-void
    :has_bar
    invoke-virtual {v0}, Landroid/widget/LinearLayout;->getParent()Landroid/view/ViewParent;
    move-result-object v1
    instance-of v2, v1, Landroid/view/ViewGroup;
    if-nez v2, :has_parent
    return-void
    :has_parent
    check-cast v1, Landroid/view/ViewGroup;
    invoke-virtual {v0}, Landroid/widget/LinearLayout;->getContext()Landroid/content/Context;
    move-result-object v2
    const-string v3, "input_method"
    invoke-virtual {v2, v3}, Landroid/content/Context;->getSystemService(Ljava/lang/String;)Ljava/lang/Object;
    move-result-object v3
    check-cast v3, Landroid/view/inputmethod/InputMethodManager;
    if-eqz v3, :no_imm
    invoke-virtual {v0}, Landroid/widget/LinearLayout;->getWindowToken()Landroid/os/IBinder;
    move-result-object v4
    const/4 v5, 0x0
    invoke-virtual {v3, v4, v5}, Landroid/view/inputmethod/InputMethodManager;->hideSoftInputFromWindow(Landroid/os/IBinder;I)Z
    :no_imm
    iget-object v3, p0, Lcom/waze/mod/PrefSearchNode;->savedOriginals:Ljava/util/List;
    if-nez v3, :already_saved
    new-instance v3, Ljava/util/ArrayList;
    invoke-direct {v3}, Ljava/util/ArrayList;-><init>()V
    invoke-virtual {v1}, Landroid/view/ViewGroup;->getChildCount()I
    move-result v4
    const/4 v5, 0x1
    :save_loop
    if-ge v5, v4, :save_done
    invoke-virtual {v1, v5}, Landroid/view/ViewGroup;->getChildAt(I)Landroid/view/View;
    move-result-object v6
    invoke-interface {v3, v6}, Ljava/util/List;->add(Ljava/lang/Object;)Z
    add-int/lit8 v5, v5, 0x1
    goto :save_loop
    :save_done
    iput-object v3, p0, Lcom/waze/mod/PrefSearchNode;->savedOriginals:Ljava/util/List;
    :already_saved
    :clear_loop
    invoke-virtual {v1}, Landroid/view/ViewGroup;->getChildCount()I
    move-result v4
    const/4 v5, 0x1
    if-le v4, v5, :clear_done
    invoke-virtual {v1, v5}, Landroid/view/ViewGroup;->removeViewAt(I)V
    goto :clear_loop
    :clear_done
    iget-object v4, p0, Lcom/waze/mod/PrefSearchNode;->resetBtn:Landroid/widget/Button;
    if-ne p1, v4, :do_search
    iget-object v4, p0, Lcom/waze/mod/PrefSearchNode;->searchInput:Landroid/widget/EditText;
    const-string v5, ""
    invoke-virtual {v4, v5}, Landroid/widget/EditText;->setText(Ljava/lang/CharSequence;)V
    goto :restore_orig
    :do_search
    iget-object v4, p0, Lcom/waze/mod/PrefSearchNode;->searchInput:Landroid/widget/EditText;
    invoke-virtual {v4}, Landroid/widget/EditText;->getText()Landroid/text/Editable;
    move-result-object v4
    invoke-virtual {v4}, Ljava/lang/Object;->toString()Ljava/lang/String;
    move-result-object v4
    invoke-virtual {v4}, Ljava/lang/String;->trim()Ljava/lang/String;
    move-result-object v4
    invoke-virtual {v4}, Ljava/lang/String;->toLowerCase()Ljava/lang/String;
    move-result-object v4
    invoke-virtual {v4}, Ljava/lang/String;->isEmpty()Z
    move-result v5
    if-eqz v5, :run_query
    :restore_orig
    invoke-interface {v3}, Ljava/util/List;->iterator()Ljava/util/Iterator;
    move-result-object v4
    :rest_loop
    invoke-interface {v4}, Ljava/util/Iterator;->hasNext()Z
    move-result v5
    if-eqz v5, :done
    invoke-interface {v4}, Ljava/util/Iterator;->next()Ljava/lang/Object;
    move-result-object v5
    check-cast v5, Landroid/view/View;
    invoke-virtual {v1, v5}, Landroid/view/ViewGroup;->addView(Landroid/view/View;)V
    goto :rest_loop
    :run_query
    iget-object v5, p0, Lcom/waze/mod/PrefSearchNode;->prefName:Ljava/lang/String;
    const/4 v6, 0x0
    invoke-virtual {v2, v5, v6}, Landroid/content/Context;->getSharedPreferences(Ljava/lang/String;I)Landroid/content/SharedPreferences;
    move-result-object v5
    invoke-interface {v5}, Landroid/content/SharedPreferences;->getAll()Ljava/util/Map;
    move-result-object v5
    new-instance v6, Ljava/util/ArrayList;
    invoke-interface {v5}, Ljava/util/Map;->keySet()Ljava/util/Set;
    move-result-object v7
    invoke-direct {v6, v7}, Ljava/util/ArrayList;-><init>(Ljava/util/Collection;)V
    invoke-static {v6}, Ljava/util/Collections;->sort(Ljava/util/List;)V
    invoke-interface {v6}, Ljava/util/List;->iterator()Ljava/util/Iterator;
    move-result-object v6
    const/4 v7, 0x0
    :q_loop
    invoke-interface {v6}, Ljava/util/Iterator;->hasNext()Z
    move-result v8
    if-eqz v8, :q_done
    const/16 v8, 0x3c
    if-ge v7, v8, :q_done
    invoke-interface {v6}, Ljava/util/Iterator;->next()Ljava/lang/Object;
    move-result-object v8
    check-cast v8, Ljava/lang/String;
    invoke-virtual {v8}, Ljava/lang/String;->toLowerCase()Ljava/lang/String;
    move-result-object v9
    invoke-virtual {v9, v4}, Ljava/lang/String;->contains(Ljava/lang/CharSequence;)Z
    move-result v9
    if-eqz v9, :q_loop
    invoke-interface {v5, v8}, Ljava/util/Map;->get(Ljava/lang/Object;)Ljava/lang/Object;
    move-result-object v9
    iget-boolean v10, p0, Lcom/waze/mod/PrefSearchNode;->readOnly:Z
    instance-of v11, v9, Ljava/lang/Boolean;
    if-eqz v11, :not_b
    if-nez v10, :ro_b
    new-instance v9, Lcom/waze/mod/PrefBoolHandler;
    iget-object v10, p0, Lcom/waze/mod/PrefSearchNode;->prefName:Ljava/lang/String;
    invoke-direct {v9, v10, v8}, Lcom/waze/mod/PrefBoolHandler;-><init>(Ljava/lang/String;Ljava/lang/String;)V
    new-instance v10, Lcom/waze/settings/tree/d/t;
    invoke-static {}, Lcom/waze/mod/SharedPrefsMenu;->nextId()Ljava/lang/String;
    move-result-object v11
    const-string v3, "MOD_SP_BOOL"
    invoke-direct {v10, v11, v8, v3, v9}, Lcom/waze/settings/tree/d/t;-><init>(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Lcom/waze/settings/tree/c/b;)V
    iget-object v9, p0, Lcom/waze/mod/PrefSearchNode;->page:Lcom/waze/settings/cx;
    invoke-static {v9, v10}, Lcom/waze/settings/w;->n(Lcom/waze/settings/cx;Lcom/waze/settings/tree/f;)Landroid/view/View;
    move-result-object v9
    invoke-virtual {v1, v9}, Landroid/view/ViewGroup;->addView(Landroid/view/View;)V
    add-int/lit8 v7, v7, 0x1
    goto :q_loop
    :ro_b
    const/4 v11, 0x5
    goto :add_val
    :not_b
    instance-of v11, v9, Ljava/lang/Integer;
    if-eqz v11, :c_l
    const/4 v11, 0x1
    goto :add_val
    :c_l
    instance-of v11, v9, Ljava/lang/Long;
    if-eqz v11, :c_f
    const/4 v11, 0x2
    goto :add_val
    :c_f
    instance-of v11, v9, Ljava/lang/Float;
    if-eqz v11, :c_s
    const/4 v11, 0x3
    goto :add_val
    :c_s
    instance-of v11, v9, Ljava/util/Set;
    if-eqz v11, :c_str
    const/4 v11, 0x4
    goto :add_val
    :c_str
    const/4 v11, 0x0
    :add_val
    new-instance v9, Lcom/waze/mod/PrefValueNode;
    iget-object v3, p0, Lcom/waze/mod/PrefSearchNode;->prefName:Ljava/lang/String;
    invoke-direct {v9, v3, v8, v11, v10}, Lcom/waze/mod/PrefValueNode;-><init>(Ljava/lang/String;Ljava/lang/String;IZ)V
    iget-object v8, p0, Lcom/waze/mod/PrefSearchNode;->page:Lcom/waze/settings/cx;
    invoke-virtual {v9, v8}, Lcom/waze/mod/PrefValueNode;->O(Lcom/waze/settings/cx;)Landroid/view/View;
    move-result-object v8
    invoke-virtual {v1, v8}, Landroid/view/ViewGroup;->addView(Landroid/view/View;)V
    add-int/lit8 v7, v7, 0x1
    goto :q_loop
    :q_done
    if-nez v7, :done
    new-instance v4, Landroid/widget/TextView;
    invoke-direct {v4, v2}, Landroid/widget/TextView;-><init>(Landroid/content/Context;)V
    const-string v5, "No matching keys found."
    invoke-virtual {v4, v5}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V
    const/16 v5, 0x30
    invoke-virtual {v4, v5, v5, v5, v5}, Landroid/widget/TextView;->setPadding(IIII)V
    invoke-virtual {v1, v4}, Landroid/view/ViewGroup;->addView(Landroid/view/View;)V
    :done
    :try_end_0
    .catch Ljava/lang/Throwable; {:try_start_0 .. :try_end_0} :catch_0
    :catch_0
    return-void
.end method
