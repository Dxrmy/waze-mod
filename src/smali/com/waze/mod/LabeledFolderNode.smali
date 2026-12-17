.class public Lcom/waze/mod/LabeledFolderNode;
.super Lcom/waze/settings/tree/d/o;

.field private final subtitle:Ljava/lang/String;

.method public constructor <init>(Ljava/lang/String;Ljava/lang/String;Lcom/waze/ui/aa/n;Ljava/util/List;Ljava/lang/String;)V
    .locals 7
    move-object v0, p0
    move-object v1, p1
    move-object v2, p2
    move-object v3, p3
    const/4 v4, 0x0
    move-object v5, p4
    const/16 v6, 0x18
    invoke-direct/range {v0 .. v6}, Lcom/waze/settings/tree/d/o;-><init>(Ljava/lang/String;Ljava/lang/String;Lcom/waze/ui/aa/n;Lcom/waze/settings/tree/d;Ljava/util/List;I)V
    iput-object p5, p0, Lcom/waze/mod/LabeledFolderNode;->subtitle:Ljava/lang/String;
    return-void
.end method

.method protected O(Lcom/waze/settings/cx;)Landroid/view/View;
    .locals 3
    invoke-super {p0, p1}, Lcom/waze/settings/tree/d/o;->O(Lcom/waze/settings/cx;)Landroid/view/View;
    move-result-object v0
    instance-of v1, v0, Lcom/waze/settings/tree/views/WazeSettingsView;
    if-eqz v1, :cond_done
    move-object v1, v0
    check-cast v1, Lcom/waze/settings/tree/views/WazeSettingsView;
    iget-object v2, p0, Lcom/waze/mod/LabeledFolderNode;->subtitle:Ljava/lang/String;
    invoke-virtual {v1, v2}, Lcom/waze/settings/tree/views/WazeSettingsView;->P(Ljava/lang/String;)V
    :cond_done
    return-object v0
.end method
