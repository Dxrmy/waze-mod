.class public Lcom/waze/mod/VoicePreviewMenu;
.super Ljava/lang/Object;

.method private static readSetName(Ljava/io/File;)Ljava/lang/String;
    .locals 5
    :try_start_0
    new-instance v0, Ljava/io/File;
    const-string v1, "metadata.json"
    invoke-direct {v0, p0, v1}, Ljava/io/File;-><init>(Ljava/io/File;Ljava/lang/String;)V
    invoke-virtual {v0}, Ljava/io/File;->exists()Z
    move-result v1
    if-eqz v1, :fallback
    new-instance v1, Ljava/io/FileInputStream;
    invoke-direct {v1, v0}, Ljava/io/FileInputStream;-><init>(Ljava/io/File;)V
    invoke-virtual {v0}, Ljava/io/File;->length()J
    move-result-wide v2
    long-to-int v0, v2
    new-array v0, v0, [B
    invoke-virtual {v1, v0}, Ljava/io/FileInputStream;->read([B)I
    invoke-virtual {v1}, Ljava/io/FileInputStream;->close()V
    new-instance v1, Ljava/lang/String;
    const-string v2, "UTF-8"
    invoke-direct {v1, v0, v2}, Ljava/lang/String;-><init>([BLjava/lang/String;)V
    const-string v2, "\"set_name\"\\s*:\\s*\"([^\"]+)\""
    invoke-static {v2}, Ljava/util/regex/Pattern;->compile(Ljava/lang/String;)Ljava/util/regex/Pattern;
    move-result-object v2
    invoke-virtual {v2, v1}, Ljava/util/regex/Pattern;->matcher(Ljava/lang/CharSequence;)Ljava/util/regex/Matcher;
    move-result-object v1
    invoke-virtual {v1}, Ljava/util/regex/Matcher;->find()Z
    move-result v2
    if-eqz v2, :fallback
    const/4 v2, 0x1
    invoke-virtual {v1, v2}, Ljava/util/regex/Matcher;->group(I)Ljava/lang/String;
    move-result-object v1
    if-eqz v1, :fallback
    invoke-virtual {v1}, Ljava/lang/String;->isEmpty()Z
    move-result v2
    if-nez v2, :fallback
    return-object v1
    :try_end_0
    .catch Ljava/lang/Throwable; {:try_start_0 .. :try_end_0} :catch_0
    :catch_0
    :fallback
    invoke-virtual {p0}, Ljava/io/File;->getName()Ljava/lang/String;
    move-result-object v0
    return-object v0
.end method

.method private static isAudioFile(Ljava/io/File;)Z
    .locals 2
    invoke-virtual {p0}, Ljava/io/File;->isFile()Z
    move-result v0
    if-eqz v0, :no
    invoke-virtual {p0}, Ljava/io/File;->getName()Ljava/lang/String;
    move-result-object v0
    invoke-virtual {v0}, Ljava/lang/String;->toLowerCase()Ljava/lang/String;
    move-result-object v0
    const-string v1, ".mp3"
    invoke-virtual {v0, v1}, Ljava/lang/String;->endsWith(Ljava/lang/String;)Z
    move-result v1
    if-nez v1, :yes
    const-string v1, ".bin"
    invoke-virtual {v0, v1}, Ljava/lang/String;->endsWith(Ljava/lang/String;)Z
    move-result v1
    if-nez v1, :yes
    const-string v1, ".ogg"
    invoke-virtual {v0, v1}, Ljava/lang/String;->endsWith(Ljava/lang/String;)Z
    move-result v1
    if-nez v1, :yes
    const-string v1, ".wav"
    invoke-virtual {v0, v1}, Ljava/lang/String;->endsWith(Ljava/lang/String;)Z
    move-result v1
    if-eqz v1, :no
    :yes
    const/4 v0, 0x1
    return v0
    :no
    const/4 v0, 0x0
    return v0
.end method

.method private static hasDirectAudio(Ljava/io/File;)Z
    .locals 5
    invoke-virtual {p0}, Ljava/io/File;->listFiles()[Ljava/io/File;
    move-result-object v0
    const/4 v1, 0x0
    if-nez v0, :go
    return v1
    :go
    array-length v2, v0
    const/4 v3, 0x0
    :loop
    if-ge v3, v2, :done
    aget-object v4, v0, v3
    invoke-static {v4}, Lcom/waze/mod/VoicePreviewMenu;->isAudioFile(Ljava/io/File;)Z
    move-result v4
    if-eqz v4, :next
    const/4 v1, 0x1
    return v1
    :next
    add-int/lit8 v3, v3, 0x1
    goto :loop
    :done
    return v1
.end method

.method private static collectAudioFiles(Ljava/io/File;Ljava/util/List;)V
    .locals 5
    invoke-virtual {p0}, Ljava/io/File;->listFiles()[Ljava/io/File;
    move-result-object v0
    if-nez v0, :go
    return-void
    :go
    array-length v1, v0
    const/4 v2, 0x0
    :loop
    if-ge v2, v1, :done
    aget-object v3, v0, v2
    invoke-virtual {v3}, Ljava/io/File;->isDirectory()Z
    move-result v4
    if-eqz v4, :chk_f
    invoke-static {v3, p1}, Lcom/waze/mod/VoicePreviewMenu;->collectAudioFiles(Ljava/io/File;Ljava/util/List;)V
    goto :next
    :chk_f
    invoke-static {v3}, Lcom/waze/mod/VoicePreviewMenu;->isAudioFile(Ljava/io/File;)Z
    move-result v4
    if-eqz v4, :next
    invoke-interface {p1, v3}, Ljava/util/List;->add(Ljava/lang/Object;)Z
    :next
    add-int/lit8 v2, v2, 0x1
    goto :loop
    :done
    return-void
.end method

.method private static scanDir(Ljava/io/File;Ljava/util/Map;)V
    .locals 6
    if-eqz p0, :done
    invoke-virtual {p0}, Ljava/io/File;->exists()Z
    move-result v0
    if-nez v0, :go
    return-void
    :go
    invoke-virtual {p0}, Ljava/io/File;->listFiles()[Ljava/io/File;
    move-result-object v0
    if-nez v0, :has
    return-void
    :has
    array-length v1, v0
    const/4 v2, 0x0
    :loop
    if-ge v2, v1, :done
    aget-object v3, v0, v2
    invoke-virtual {v3}, Ljava/io/File;->isDirectory()Z
    move-result v4
    if-eqz v4, :next
    invoke-virtual {v3}, Ljava/io/File;->getName()Ljava/lang/String;
    move-result-object v4
    const-string v5, "common"
    invoke-virtual {v4, v5}, Ljava/lang/String;->equalsIgnoreCase(Ljava/lang/String;)Z
    move-result v5
    if-nez v5, :next
    invoke-static {v3}, Lcom/waze/mod/VoicePreviewMenu;->hasDirectAudio(Ljava/io/File;)Z
    move-result v5
    if-eqz v5, :scan_sub
    invoke-static {v3}, Lcom/waze/mod/VoicePreviewMenu;->readSetName(Ljava/io/File;)Ljava/lang/String;
    move-result-object v5
    invoke-interface {p1, v5, v3}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;
    goto :next
    :scan_sub
    invoke-static {v3, p1}, Lcom/waze/mod/VoicePreviewMenu;->scanDir(Ljava/io/File;Ljava/util/Map;)V
    :next
    add-int/lit8 v2, v2, 0x1
    goto :loop
    :done
    return-void
.end method

.method private static createPackFolder(Ljava/lang/String;Ljava/io/File;)Lcom/waze/mod/LabeledFolderNode;
    .locals 8
    new-instance v0, Ljava/util/ArrayList;
    invoke-direct {v0}, Ljava/util/ArrayList;-><init>()V
    invoke-static {p1, v0}, Lcom/waze/mod/VoicePreviewMenu;->collectAudioFiles(Ljava/io/File;Ljava/util/List;)V
    invoke-static {v0}, Ljava/util/Collections;->sort(Ljava/util/List;)V
    new-instance v4, Ljava/util/ArrayList;
    invoke-direct {v4}, Ljava/util/ArrayList;-><init>()V
    invoke-interface {v0}, Ljava/util/List;->iterator()Ljava/util/Iterator;
    move-result-object v1
    :loop_c
    invoke-interface {v1}, Ljava/util/Iterator;->hasNext()Z
    move-result v2
    if-eqz v2, :done_c
    invoke-interface {v1}, Ljava/util/Iterator;->next()Ljava/lang/Object;
    move-result-object v2
    check-cast v2, Ljava/io/File;
    new-instance v3, Ljava/lang/StringBuilder;
    const-string v5, "▶  "
    invoke-direct {v3, v5}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V
    invoke-virtual {v2}, Ljava/io/File;->getName()Ljava/lang/String;
    move-result-object v5
    invoke-virtual {v3, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;
    invoke-virtual {v3}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;
    move-result-object v3
    new-instance v5, Ljava/lang/StringBuilder;
    invoke-direct {v5, p0}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V
    const-string v6, " • "
    invoke-virtual {v5, v6}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;
    invoke-virtual {v2}, Ljava/io/File;->length()J
    move-result-wide v6
    invoke-virtual {v5, v6, v7}, Ljava/lang/StringBuilder;->append(J)Ljava/lang/StringBuilder;
    const-string v6, " B"
    invoke-virtual {v5, v6}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;
    invoke-virtual {v5}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;
    move-result-object v5
    new-instance v6, Lcom/waze/mod/VoicePreviewItem;
    invoke-virtual {v2}, Ljava/io/File;->getAbsolutePath()Ljava/lang/String;
    move-result-object v2
    invoke-direct {v6, v3, v5, v2}, Lcom/waze/mod/VoicePreviewItem;-><init>(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)V
    invoke-interface {v4, v6}, Ljava/util/List;->add(Ljava/lang/Object;)Z
    goto :loop_c
    :done_c
    invoke-static {}, Lcom/waze/mod/SharedPrefsMenu;->nextId()Ljava/lang/String;
    move-result-object v1
    const-string v2, "MOD_VOICE_PACK"
    new-instance v3, Ljava/lang/StringBuilder;
    invoke-direct {v3, p0}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V
    const-string v5, " ("
    invoke-virtual {v3, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;
    invoke-interface {v4}, Ljava/util/List;->size()I
    move-result v5
    invoke-virtual {v3, v5}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;
    const-string v5, ")"
    invoke-virtual {v3, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;
    invoke-virtual {v3}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;
    move-result-object v3
    invoke-static {v3}, Lcom/waze/ui/t/h;->f(Ljava/lang/String;)Lcom/waze/ui/aa/n;
    move-result-object v3
    new-instance v5, Ljava/lang/StringBuilder;
    const-string v6, "Tap to play all "
    invoke-direct {v5, v6}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V
    invoke-interface {v4}, Ljava/util/List;->size()I
    move-result v6
    invoke-virtual {v5, v6}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;
    const-string v6, " clips • "
    invoke-virtual {v5, v6}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;
    invoke-virtual {p1}, Ljava/io/File;->getName()Ljava/lang/String;
    move-result-object v6
    invoke-virtual {v5, v6}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;
    invoke-virtual {v5}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;
    move-result-object v5
    new-instance v0, Lcom/waze/mod/LabeledFolderNode;
    invoke-direct/range {v0 .. v5}, Lcom/waze/mod/LabeledFolderNode;-><init>(Ljava/lang/String;Ljava/lang/String;Lcom/waze/ui/aa/n;Ljava/util/List;Ljava/lang/String;)V
    return-object v0
.end method

.method private static addChimeRow(Ljava/util/List;Ljava/lang/String;Ljava/lang/String;)V
    .locals 4
    new-instance v0, Ljava/lang/StringBuilder;
    const-string v1, "▶  "
    invoke-direct {v0, v1}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V
    invoke-virtual {v0, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;
    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;
    move-result-object v0
    new-instance v1, Ljava/lang/StringBuilder;
    const-string v2, "asset:res/sound/common/"
    invoke-direct {v1, v2}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V
    invoke-virtual {v1, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;
    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;
    move-result-object v1
    new-instance v2, Lcom/waze/mod/VoicePreviewItem;
    invoke-direct {v2, v0, p2, v1}, Lcom/waze/mod/VoicePreviewItem;-><init>(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)V
    invoke-interface {p0, v2}, Ljava/util/List;->add(Ljava/lang/Object;)Z
    return-void
.end method

.method private static createChimesFolder()Lcom/waze/mod/LabeledFolderNode;
    .locals 6
    new-instance v4, Ljava/util/ArrayList;
    invoke-direct {v4}, Ljava/util/ArrayList;-><init>()V
    const-string v0, "ping2.mp3"
    const-string v1, "Soft navigation ping (default OSM stop sign chime)"
    invoke-static {v4, v0, v1}, Lcom/waze/mod/VoicePreviewMenu;->addChimeRow(Ljava/util/List;Ljava/lang/String;Ljava/lang/String;)V
    const-string v0, "ping.mp3"
    const-string v1, "Standard Waze alert ping"
    invoke-static {v4, v0, v1}, Lcom/waze/mod/VoicePreviewMenu;->addChimeRow(Ljava/util/List;Ljava/lang/String;Ljava/lang/String;)V
    const-string v0, "reminder.mp3"
    const-string v1, "Reminder chime"
    invoke-static {v4, v0, v1}, Lcom/waze/mod/VoicePreviewMenu;->addChimeRow(Ljava/util/List;Ljava/lang/String;Ljava/lang/String;)V
    const-string v0, "speed_limit.mp3"
    const-string v1, "Speed limit warning sound"
    invoke-static {v4, v0, v1}, Lcom/waze/mod/VoicePreviewMenu;->addChimeRow(Ljava/util/List;Ljava/lang/String;Ljava/lang/String;)V
    const-string v0, "voice_guidance_beep.mp3"
    const-string v1, "Alerts-only beep"
    invoke-static {v4, v0, v1}, Lcom/waze/mod/VoicePreviewMenu;->addChimeRow(Ljava/util/List;Ljava/lang/String;Ljava/lang/String;)V
    const-string v0, "local_beep_fallback.mp3"
    const-string v1, "Short fallback beep"
    invoke-static {v4, v0, v1}, Lcom/waze/mod/VoicePreviewMenu;->addChimeRow(Ljava/util/List;Ljava/lang/String;Ljava/lang/String;)V
    const-string v0, "feedback_on_alerts.mp3"
    const-string v1, "Alert feedback chime"
    invoke-static {v4, v0, v1}, Lcom/waze/mod/VoicePreviewMenu;->addChimeRow(Ljava/util/List;Ljava/lang/String;Ljava/lang/String;)V
    const-string v0, "click.mp3"
    const-string v1, "Subtle UI click"
    invoke-static {v4, v0, v1}, Lcom/waze/mod/VoicePreviewMenu;->addChimeRow(Ljava/util/List;Ljava/lang/String;Ljava/lang/String;)V
    const-string v0, "beepbeep.mp3"
    const-string v1, "Car horn beep-beep"
    invoke-static {v4, v0, v1}, Lcom/waze/mod/VoicePreviewMenu;->addChimeRow(Ljava/util/List;Ljava/lang/String;Ljava/lang/String;)V
    new-instance v0, Lcom/waze/mod/LabeledFolderNode;
    invoke-static {}, Lcom/waze/mod/SharedPrefsMenu;->nextId()Ljava/lang/String;
    move-result-object v1
    const-string v2, "MOD_CHIMES"
    const-string v3, "Waze Built-in Chimes (9)"
    invoke-static {v3}, Lcom/waze/ui/t/h;->f(Ljava/lang/String;)Lcom/waze/ui/aa/n;
    move-result-object v3
    const-string v5, "Audition stock Waze chimes & set filename in OSM Road Features"
    invoke-direct/range {v0 .. v5}, Lcom/waze/mod/LabeledFolderNode;-><init>(Ljava/lang/String;Ljava/lang/String;Lcom/waze/ui/aa/n;Ljava/util/List;Ljava/lang/String;)V
    return-object v0
.end method

.method public static createPage()Lcom/waze/mod/LabeledFolderNode;
    .locals 7
    new-instance v4, Ljava/util/ArrayList;
    invoke-direct {v4}, Ljava/util/ArrayList;-><init>()V
    new-instance v0, Lcom/waze/mod/VoicePreviewItem;
    const-string v1, "▶  Test Active OSM Stop Sign Chime"
    const-string v2, "Plays the filename configured in OSM Stop Sign Chime Sound"
    const/4 v3, 0x0
    invoke-direct {v0, v1, v2, v3}, Lcom/waze/mod/VoicePreviewItem;-><init>(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)V
    invoke-interface {v4, v0}, Ljava/util/List;->add(Ljava/lang/Object;)Z
    invoke-static {}, Lcom/waze/mod/VoicePreviewMenu;->createChimesFolder()Lcom/waze/mod/LabeledFolderNode;
    move-result-object v0
    invoke-interface {v4, v0}, Ljava/util/List;->add(Ljava/lang/Object;)Z
    :try_start_0
    sget-object v0, Lcom/waze/ll;->a:Lcom/waze/lc;
    invoke-virtual {v0}, Lcom/waze/lc;->a()Landroid/content/Context;
    move-result-object v0
    if-eqz v0, :build_page
    new-instance v1, Ljava/util/TreeMap;
    sget-object v2, Ljava/lang/String;->CASE_INSENSITIVE_ORDER:Ljava/util/Comparator;
    invoke-direct {v1, v2}, Ljava/util/TreeMap;-><init>(Ljava/util/Comparator;)V
    invoke-virtual {v0}, Landroid/content/Context;->getApplicationInfo()Landroid/content/pm/ApplicationInfo;
    move-result-object v2
    iget-object v2, v2, Landroid/content/pm/ApplicationInfo;->dataDir:Ljava/lang/String;
    new-instance v3, Ljava/io/File;
    const-string v5, "waze/sound"
    invoke-direct {v3, v2, v5}, Ljava/io/File;-><init>(Ljava/lang/String;Ljava/lang/String;)V
    invoke-static {v3, v1}, Lcom/waze/mod/VoicePreviewMenu;->scanDir(Ljava/io/File;Ljava/util/Map;)V
    new-instance v3, Ljava/io/File;
    const-string v5, "waze/custom_prompts"
    invoke-direct {v3, v2, v5}, Ljava/io/File;-><init>(Ljava/lang/String;Ljava/lang/String;)V
    invoke-static {v3, v1}, Lcom/waze/mod/VoicePreviewMenu;->scanDir(Ljava/io/File;Ljava/util/Map;)V
    new-instance v3, Ljava/io/File;
    invoke-virtual {v0}, Landroid/content/Context;->getFilesDir()Ljava/io/File;
    move-result-object v5
    const-string v6, "waze/sound"
    invoke-direct {v3, v5, v6}, Ljava/io/File;-><init>(Ljava/io/File;Ljava/lang/String;)V
    invoke-static {v3, v1}, Lcom/waze/mod/VoicePreviewMenu;->scanDir(Ljava/io/File;Ljava/util/Map;)V
    invoke-interface {v1}, Ljava/util/Map;->entrySet()Ljava/util/Set;
    move-result-object v2
    invoke-interface {v2}, Ljava/util/Set;->iterator()Ljava/util/Iterator;
    move-result-object v2
    :loop_v
    invoke-interface {v2}, Ljava/util/Iterator;->hasNext()Z
    move-result v3
    if-eqz v3, :build_page
    invoke-interface {v2}, Ljava/util/Iterator;->next()Ljava/lang/Object;
    move-result-object v3
    check-cast v3, Ljava/util/Map$Entry;
    invoke-interface {v3}, Ljava/util/Map$Entry;->getKey()Ljava/lang/Object;
    move-result-object v5
    check-cast v5, Ljava/lang/String;
    invoke-interface {v3}, Ljava/util/Map$Entry;->getValue()Ljava/lang/Object;
    move-result-object v3
    check-cast v3, Ljava/io/File;
    invoke-static {v5, v3}, Lcom/waze/mod/VoicePreviewMenu;->createPackFolder(Ljava/lang/String;Ljava/io/File;)Lcom/waze/mod/LabeledFolderNode;
    move-result-object v3
    invoke-interface {v4, v3}, Ljava/util/List;->add(Ljava/lang/Object;)Z
    goto :loop_v
    :try_end_0
    .catch Ljava/lang/Throwable; {:try_start_0 .. :try_end_0} :catch_0
    :catch_0
    :build_page
    new-instance v0, Lcom/waze/mod/LabeledFolderNode;
    invoke-static {}, Lcom/waze/mod/SharedPrefsMenu;->nextId()Ljava/lang/String;
    move-result-object v1
    const-string v2, "MOD_VOICE_PREVIEW"
    const-string v3, "Voice Previewer ▶"
    invoke-static {v3}, Lcom/waze/ui/t/h;->f(Ljava/lang/String;)Lcom/waze/ui/aa/n;
    move-result-object v3
    const-string v5, "Browse & play all audio clips grouped by voice pack + chimes"
    invoke-direct/range {v0 .. v5}, Lcom/waze/mod/LabeledFolderNode;-><init>(Ljava/lang/String;Ljava/lang/String;Lcom/waze/ui/aa/n;Ljava/util/List;Ljava/lang/String;)V
    return-object v0
.end method
