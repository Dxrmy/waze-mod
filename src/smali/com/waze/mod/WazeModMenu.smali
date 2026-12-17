.class public Lcom/waze/mod/WazeModMenu;
.super Ljava/lang/Object;

.method public static appendToGeneral(Ljava/util/List;)Ljava/util/List;
    .locals 3
    new-instance v0, Ljava/util/ArrayList;
    invoke-direct {v0, p0}, Ljava/util/ArrayList;-><init>(Ljava/util/Collection;)V
    :try_start_0
    invoke-static {}, Lcom/waze/mod/WazeModMenu;->createModRoot()Lcom/waze/mod/LabeledFolderNode;
    move-result-object v1
    if-eqz v1, :cond_done
    const/4 v2, 0x0
    invoke-interface {v0, v2, v1}, Ljava/util/List;->add(ILjava/lang/Object;)V
    :cond_done
    :try_end_0
    .catch Ljava/lang/Throwable; {:try_start_0 .. :try_end_0} :catch_0
    :catch_0
    return-object v0
.end method

.method private static mkBool(Ljava/lang/String;)Lcom/waze/settings/tree/d/t;
    .locals 5
    invoke-static {}, Lcom/waze/mod/SharedPrefsMenu;->nextId()Ljava/lang/String;
    move-result-object v0
    invoke-static {p0}, Lcom/waze/mod/SharedPrefsMenu;->friendlyKeyTitle(Ljava/lang/String;)Ljava/lang/String;
    move-result-object v1
    new-instance v2, Lcom/waze/mod/PrefBoolHandler;
    const-string v3, "waze_mod_prefs"
    invoke-direct {v2, v3, p0}, Lcom/waze/mod/PrefBoolHandler;-><init>(Ljava/lang/String;Ljava/lang/String;)V
    new-instance v4, Lcom/waze/settings/tree/d/t;
    const-string v3, "MOD_TOGGLE"
    invoke-direct {v4, v0, v1, v3, v2}, Lcom/waze/settings/tree/d/t;-><init>(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Lcom/waze/settings/tree/c/b;)V
    return-object v4
.end method

.method private static mkVal(Ljava/lang/String;I)Lcom/waze/mod/PrefValueNode;
    .locals 3
    new-instance v0, Lcom/waze/mod/PrefValueNode;
    const-string v1, "waze_mod_prefs"
    const/4 v2, 0x0
    invoke-direct {v0, v1, p0, p1, v2}, Lcom/waze/mod/PrefValueNode;-><init>(Ljava/lang/String;Ljava/lang/String;IZ)V
    return-object v0
.end method

.method private static mkSection(Ljava/lang/String;Ljava/util/List;)Lcom/waze/settings/tree/d/n;
    .locals 3
    invoke-static {}, Lcom/waze/mod/SharedPrefsMenu;->nextId()Ljava/lang/String;
    move-result-object v0
    invoke-static {p0}, Lcom/waze/ui/t/h;->f(Ljava/lang/String;)Lcom/waze/ui/aa/n;
    move-result-object v1
    new-instance v2, Lcom/waze/settings/tree/d/n;
    invoke-direct {v2, v0, v1, p1}, Lcom/waze/settings/tree/d/n;-><init>(Ljava/lang/String;Lcom/waze/ui/aa/n;Ljava/util/List;)V
    return-object v2
.end method

.method private static createAlertDistancesPage()Lcom/waze/mod/LabeledFolderNode;
    .locals 7
    new-instance v4, Ljava/util/ArrayList;
    invoke-direct {v4}, Ljava/util/ArrayList;-><init>()V
    const/4 v6, 0x1
    const-string v1, "alert_police_m"
    invoke-static {v1, v6}, Lcom/waze/mod/WazeModMenu;->mkVal(Ljava/lang/String;I)Lcom/waze/mod/PrefValueNode;
    move-result-object v1
    invoke-interface {v4, v1}, Ljava/util/List;->add(Ljava/lang/Object;)Z
    const-string v1, "alert_enforcement_freeway_m"
    invoke-static {v1, v6}, Lcom/waze/mod/WazeModMenu;->mkVal(Ljava/lang/String;I)Lcom/waze/mod/PrefValueNode;
    move-result-object v1
    invoke-interface {v4, v1}, Ljava/util/List;->add(Ljava/lang/Object;)Z
    const-string v1, "alert_enforcement_highway_m"
    invoke-static {v1, v6}, Lcom/waze/mod/WazeModMenu;->mkVal(Ljava/lang/String;I)Lcom/waze/mod/PrefValueNode;
    move-result-object v1
    invoke-interface {v4, v1}, Ljava/util/List;->add(Ljava/lang/Object;)Z
    const-string v1, "alert_enforcement_streets_m"
    invoke-static {v1, v6}, Lcom/waze/mod/WazeModMenu;->mkVal(Ljava/lang/String;I)Lcom/waze/mod/PrefValueNode;
    move-result-object v1
    invoke-interface {v4, v1}, Ljava/util/List;->add(Ljava/lang/Object;)Z
    const-string v1, "alert_heavy_traffic_m"
    invoke-static {v1, v6}, Lcom/waze/mod/WazeModMenu;->mkVal(Ljava/lang/String;I)Lcom/waze/mod/PrefValueNode;
    move-result-object v1
    invoke-interface {v4, v1}, Ljava/util/List;->add(Ljava/lang/Object;)Z
    const-string v1, "alert_accident_m"
    invoke-static {v1, v6}, Lcom/waze/mod/WazeModMenu;->mkVal(Ljava/lang/String;I)Lcom/waze/mod/PrefValueNode;
    move-result-object v1
    invoke-interface {v4, v1}, Ljava/util/List;->add(Ljava/lang/Object;)Z
    const-string v1, "alert_hazard_m"
    invoke-static {v1, v6}, Lcom/waze/mod/WazeModMenu;->mkVal(Ljava/lang/String;I)Lcom/waze/mod/PrefValueNode;
    move-result-object v1
    invoke-interface {v4, v1}, Ljava/util/List;->add(Ljava/lang/Object;)Z
    const-string v1, "alert_aa_headsup_freeway_m"
    invoke-static {v1, v6}, Lcom/waze/mod/WazeModMenu;->mkVal(Ljava/lang/String;I)Lcom/waze/mod/PrefValueNode;
    move-result-object v1
    invoke-interface {v4, v1}, Ljava/util/List;->add(Ljava/lang/Object;)Z
    const-string v1, "alert_aa_headsup_normal_m"
    invoke-static {v1, v6}, Lcom/waze/mod/WazeModMenu;->mkVal(Ljava/lang/String;I)Lcom/waze/mod/PrefValueNode;
    move-result-object v1
    invoke-interface {v4, v1}, Ljava/util/List;->add(Ljava/lang/Object;)Z
    const-string v1, "alert_nearing_destination_m"
    invoke-static {v1, v6}, Lcom/waze/mod/WazeModMenu;->mkVal(Ljava/lang/String;I)Lcom/waze/mod/PrefValueNode;
    move-result-object v1
    invoke-interface {v4, v1}, Ljava/util/List;->add(Ljava/lang/Object;)Z
    new-instance v0, Lcom/waze/mod/LabeledFolderNode;
    invoke-static {}, Lcom/waze/mod/SharedPrefsMenu;->nextId()Ljava/lang/String;
    move-result-object v1
    const-string v2, "MOD_ALERT_DIST"
    const-string v3, "Alert Distances (10)"
    invoke-static {v3}, Lcom/waze/ui/t/h;->f(Ljava/lang/String;)Lcom/waze/ui/aa/n;
    move-result-object v3
    const-string v5, "Custom police, camera, hazard & AA warning ranges • Live"
    invoke-direct/range {v0 .. v5}, Lcom/waze/mod/LabeledFolderNode;-><init>(Ljava/lang/String;Ljava/lang/String;Lcom/waze/ui/aa/n;Ljava/util/List;Ljava/lang/String;)V
    return-object v0
.end method

.method private static createModRoot()Lcom/waze/mod/LabeledFolderNode;
    .locals 7
    new-instance v4, Ljava/util/ArrayList;
    invoke-direct {v4}, Ljava/util/ArrayList;-><init>()V

    # Top Quick Action
    new-instance v1, Lcom/waze/mod/RestartAppNode;
    invoke-direct {v1}, Lcom/waze/mod/RestartAppNode;-><init>()V
    invoke-interface {v4, v1}, Ljava/util/List;->add(Ljava/lang/Object;)Z

        # Section 0: Appearance & Theme
    new-instance v1, Ljava/util/ArrayList;
    invoke-direct {v1}, Ljava/util/ArrayList;-><init>()V
    const-string v2, "mod_oled_night_map"
    invoke-static {v2}, Lcom/waze/mod/WazeModMenu;->mkBool(Ljava/lang/String;)Lcom/waze/settings/tree/d/t;
    move-result-object v2
    invoke-interface {v1, v2}, Ljava/util/List;->add(Ljava/lang/Object;)Z
    const-string v2, "mod_oled_splash"
    invoke-static {v2}, Lcom/waze/mod/WazeModMenu;->mkBool(Ljava/lang/String;)Lcom/waze/settings/tree/d/t;
    move-result-object v2
    invoke-interface {v1, v2}, Ljava/util/List;->add(Ljava/lang/Object;)Z
    const-string v2, "Appearance & Theme"
    invoke-static {v2, v1}, Lcom/waze/mod/WazeModMenu;->mkSection(Ljava/lang/String;Ljava/util/List;)Lcom/waze/settings/tree/d/n;
    move-result-object v1
    invoke-interface {v4, v1}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    # Section 1: Map & Road Features
    new-instance v1, Ljava/util/ArrayList;
    invoke-direct {v1}, Ljava/util/ArrayList;-><init>()V
    const-string v2, "mod_show_stop_signs"
    invoke-static {v2}, Lcom/waze/mod/WazeModMenu;->mkBool(Ljava/lang/String;)Lcom/waze/settings/tree/d/t;
    move-result-object v2
    invoke-interface {v1, v2}, Ljava/util/List;->add(Ljava/lang/Object;)Z
    const-string v2, "mod_stop_bearing_filter"
    invoke-static {v2}, Lcom/waze/mod/WazeModMenu;->mkBool(Ljava/lang/String;)Lcom/waze/settings/tree/d/t;
    move-result-object v2
    invoke-interface {v1, v2}, Ljava/util/List;->add(Ljava/lang/Object;)Z
    const-string v2, "mod_stop_chime"
    invoke-static {v2}, Lcom/waze/mod/WazeModMenu;->mkBool(Ljava/lang/String;)Lcom/waze/settings/tree/d/t;
    move-result-object v2
    invoke-interface {v1, v2}, Ljava/util/List;->add(Ljava/lang/Object;)Z
    const-string v2, "mod_chime_file"
    const/4 v3, 0x0
    invoke-static {v2, v3}, Lcom/waze/mod/WazeModMenu;->mkVal(Ljava/lang/String;I)Lcom/waze/mod/PrefValueNode;
    move-result-object v2
    invoke-interface {v1, v2}, Ljava/util/List;->add(Ljava/lang/Object;)Z
    const-string v2, "mod_stop_max_zoom"
    const/4 v3, 0x3
    invoke-static {v2, v3}, Lcom/waze/mod/WazeModMenu;->mkVal(Ljava/lang/String;I)Lcom/waze/mod/PrefValueNode;
    move-result-object v2
    invoke-interface {v1, v2}, Ljava/util/List;->add(Ljava/lang/Object;)Z
    const-string v2, "mod_show_bus_gates"
    invoke-static {v2}, Lcom/waze/mod/WazeModMenu;->mkBool(Ljava/lang/String;)Lcom/waze/settings/tree/d/t;
    move-result-object v2
    invoke-interface {v1, v2}, Ljava/util/List;->add(Ljava/lang/Object;)Z
    const-string v2, "mod_show_zebra_crossings"
    invoke-static {v2}, Lcom/waze/mod/WazeModMenu;->mkBool(Ljava/lang/String;)Lcom/waze/settings/tree/d/t;
    move-result-object v2
    invoke-interface {v1, v2}, Ljava/util/List;->add(Ljava/lang/Object;)Z
    const-string v2, "mod_show_speed_bumps"
    invoke-static {v2}, Lcom/waze/mod/WazeModMenu;->mkBool(Ljava/lang/String;)Lcom/waze/settings/tree/d/t;
    move-result-object v2
    invoke-interface {v1, v2}, Ljava/util/List;->add(Ljava/lang/Object;)Z
    const-string v2, "mod_show_mini_roundabouts"
    invoke-static {v2}, Lcom/waze/mod/WazeModMenu;->mkBool(Ljava/lang/String;)Lcom/waze/settings/tree/d/t;
    move-result-object v2
    invoke-interface {v1, v2}, Ljava/util/List;->add(Ljava/lang/Object;)Z
    const-string v2, "mod_bigger_pins"
    invoke-static {v2}, Lcom/waze/mod/WazeModMenu;->mkBool(Ljava/lang/String;)Lcom/waze/settings/tree/d/t;
    move-result-object v2
    invoke-interface {v1, v2}, Ljava/util/List;->add(Ljava/lang/Object;)Z
    const-string v2, "mod_extra_map_info"
    invoke-static {v2}, Lcom/waze/mod/WazeModMenu;->mkBool(Ljava/lang/String;)Lcom/waze/settings/tree/d/t;
    move-result-object v2
    invoke-interface {v1, v2}, Ljava/util/List;->add(Ljava/lang/Object;)Z
    const-string v2, "mod_lock_auto_zoom"
    invoke-static {v2}, Lcom/waze/mod/WazeModMenu;->mkBool(Ljava/lang/String;)Lcom/waze/settings/tree/d/t;
    move-result-object v2
    invoke-interface {v1, v2}, Ljava/util/List;->add(Ljava/lang/Object;)Z
    const-string v2, "OSM Road Features & Map"
    invoke-static {v2, v1}, Lcom/waze/mod/WazeModMenu;->mkSection(Ljava/lang/String;Ljava/util/List;)Lcom/waze/settings/tree/d/n;
    move-result-object v1
    invoke-interface {v4, v1}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    # Section 2: Alerts & Speed
    new-instance v1, Ljava/util/ArrayList;
    invoke-direct {v1}, Ljava/util/ArrayList;-><init>()V
    invoke-static {}, Lcom/waze/mod/WazeModMenu;->createAlertDistancesPage()Lcom/waze/mod/LabeledFolderNode;
    move-result-object v2
    invoke-interface {v1, v2}, Ljava/util/List;->add(Ljava/lang/Object;)Z
    const-string v2, "mod_cam_chime_below_limit"
    invoke-static {v2}, Lcom/waze/mod/WazeModMenu;->mkBool(Ljava/lang/String;)Lcom/waze/settings/tree/d/t;
    move-result-object v2
    invoke-interface {v1, v2}, Ljava/util/List;->add(Ljava/lang/Object;)Z
    const-string v2, "mod_speed_limits"
    invoke-static {v2}, Lcom/waze/mod/WazeModMenu;->mkBool(Ljava/lang/String;)Lcom/waze/settings/tree/d/t;
    move-result-object v2
    invoke-interface {v1, v2}, Ljava/util/List;->add(Ljava/lang/Object;)Z
    const-string v2, "mod_always_show_speedo"
    invoke-static {v2}, Lcom/waze/mod/WazeModMenu;->mkBool(Ljava/lang/String;)Lcom/waze/settings/tree/d/t;
    move-result-object v2
    invoke-interface {v1, v2}, Ljava/util/List;->add(Ljava/lang/Object;)Z
    const-string v2, "Alerts & Speed"
    invoke-static {v2, v1}, Lcom/waze/mod/WazeModMenu;->mkSection(Ljava/lang/String;Ljava/util/List;)Lcom/waze/settings/tree/d/n;
    move-result-object v1
    invoke-interface {v4, v1}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    # Section 3: Performance & Driving
    new-instance v1, Ljava/util/ArrayList;
    invoke-direct {v1}, Ljava/util/ArrayList;-><init>()V
    const-string v2, "mod_high_refresh_rate"
    invoke-static {v2}, Lcom/waze/mod/WazeModMenu;->mkBool(Ljava/lang/String;)Lcom/waze/settings/tree/d/t;
    move-result-object v2
    invoke-interface {v1, v2}, Ljava/util/List;->add(Ljava/lang/Object;)Z
    const-string v2, "mod_show_fps"
    invoke-static {v2}, Lcom/waze/mod/WazeModMenu;->mkBool(Ljava/lang/String;)Lcom/waze/settings/tree/d/t;
    move-result-object v2
    invoke-interface {v1, v2}, Ljava/util/List;->add(Ljava/lang/Object;)Z
    const-string v2, "mod_lane_guidance"
    invoke-static {v2}, Lcom/waze/mod/WazeModMenu;->mkBool(Ljava/lang/String;)Lcom/waze/settings/tree/d/t;
    move-result-object v2
    invoke-interface {v1, v2}, Ljava/util/List;->add(Ljava/lang/Object;)Z
    const-string v2, "mod_brief_voice"
    invoke-static {v2}, Lcom/waze/mod/WazeModMenu;->mkBool(Ljava/lang/String;)Lcom/waze/settings/tree/d/t;
    move-result-object v2
    invoke-interface {v1, v2}, Ljava/util/List;->add(Ljava/lang/Object;)Z
    const-string v2, "mod_disable_resume_drive"
    invoke-static {v2}, Lcom/waze/mod/WazeModMenu;->mkBool(Ljava/lang/String;)Lcom/waze/settings/tree/d/t;
    move-result-object v2
    invoke-interface {v1, v2}, Ljava/util/List;->add(Ljava/lang/Object;)Z
    const-string v2, "Performance & Driving"
    invoke-static {v2, v1}, Lcom/waze/mod/WazeModMenu;->mkSection(Ljava/lang/String;Ljava/util/List;)Lcom/waze/settings/tree/d/n;
    move-result-object v1
    invoke-interface {v4, v1}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    # Section 4: Android Auto & Audio
    new-instance v1, Ljava/util/ArrayList;
    invoke-direct {v1}, Ljava/util/ArrayList;-><init>()V
    const-string v2, "mod_aa_traffic_meter"
    invoke-static {v2}, Lcom/waze/mod/WazeModMenu;->mkBool(Ljava/lang/String;)Lcom/waze/settings/tree/d/t;
    move-result-object v2
    invoke-interface {v1, v2}, Ljava/util/List;->add(Ljava/lang/Object;)Z
    const-string v2, "mod_aa_smooth_car"
    invoke-static {v2}, Lcom/waze/mod/WazeModMenu;->mkBool(Ljava/lang/String;)Lcom/waze/settings/tree/d/t;
    move-result-object v2
    invoke-interface {v1, v2}, Ljava/util/List;->add(Ljava/lang/Object;)Z
    const-string v2, "mod_car_map_zoom"
    invoke-static {v2}, Lcom/waze/mod/WazeModMenu;->mkBool(Ljava/lang/String;)Lcom/waze/settings/tree/d/t;
    move-result-object v2
    invoke-interface {v1, v2}, Ljava/util/List;->add(Ljava/lang/Object;)Z
    const-string v2, "mod_any_audio_partner"
    invoke-static {v2}, Lcom/waze/mod/WazeModMenu;->mkBool(Ljava/lang/String;)Lcom/waze/settings/tree/d/t;
    move-result-object v2
    invoke-interface {v1, v2}, Ljava/util/List;->add(Ljava/lang/Object;)Z
    const-string v2, "mod_audio_partner_pkg"
    const/4 v3, 0x0
    invoke-static {v2, v3}, Lcom/waze/mod/WazeModMenu;->mkVal(Ljava/lang/String;I)Lcom/waze/mod/PrefValueNode;
    move-result-object v2
    invoke-interface {v1, v2}, Ljava/util/List;->add(Ljava/lang/Object;)Z
    const-string v2, "Android Auto & Audio"
    invoke-static {v2, v1}, Lcom/waze/mod/WazeModMenu;->mkSection(Ljava/lang/String;Ljava/util/List;)Lcom/waze/settings/tree/d/n;
    move-result-object v1
    invoke-interface {v4, v1}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    # Section 5: Moods & System
    new-instance v1, Ljava/util/ArrayList;
    invoke-direct {v1}, Ljava/util/ArrayList;-><init>()V
    invoke-static {}, Lcom/waze/mod/VoicePreviewMenu;->createPage()Lcom/waze/mod/LabeledFolderNode;
    move-result-object v2
    invoke-interface {v1, v2}, Ljava/util/List;->add(Ljava/lang/Object;)Z
    const-string v2, "mod_unlock_keep_mood"
    invoke-static {v2}, Lcom/waze/mod/WazeModMenu;->mkBool(Ljava/lang/String;)Lcom/waze/settings/tree/d/t;
    move-result-object v2
    invoke-interface {v1, v2}, Ljava/util/List;->add(Ljava/lang/Object;)Z
    const-string v2, "mod_saved_mood"
    const/4 v3, 0x0
    invoke-static {v2, v3}, Lcom/waze/mod/WazeModMenu;->mkVal(Ljava/lang/String;I)Lcom/waze/mod/PrefValueNode;
    move-result-object v2
    invoke-interface {v1, v2}, Ljava/util/List;->add(Ljava/lang/Object;)Z
    const-string v2, "mod_keep_alive"
    invoke-static {v2}, Lcom/waze/mod/WazeModMenu;->mkBool(Ljava/lang/String;)Lcom/waze/settings/tree/d/t;
    move-result-object v2
    invoke-interface {v1, v2}, Ljava/util/List;->add(Ljava/lang/Object;)Z
    const-string v2, "mod_no_telemetry"
    invoke-static {v2}, Lcom/waze/mod/WazeModMenu;->mkBool(Ljava/lang/String;)Lcom/waze/settings/tree/d/t;
    move-result-object v2
    invoke-interface {v1, v2}, Ljava/util/List;->add(Ljava/lang/Object;)Z
    const-string v2, "Voices, Moods & System"
    invoke-static {v2, v1}, Lcom/waze/mod/WazeModMenu;->mkSection(Ljava/lang/String;Ljava/util/List;)Lcom/waze/settings/tree/d/n;
    move-result-object v1
    invoke-interface {v4, v1}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    # Section 6: Advanced (Shared Prefs Explorer)
    new-instance v1, Ljava/util/ArrayList;
    invoke-direct {v1}, Ljava/util/ArrayList;-><init>()V
    invoke-static {}, Lcom/waze/mod/SharedPrefsMenu;->createRootNodePublic()Lcom/waze/settings/tree/d/o;
    move-result-object v2
    if-eqz v2, :cond_no_sp
    invoke-interface {v1, v2}, Ljava/util/List;->add(Ljava/lang/Object;)Z
    :cond_no_sp
    const-string v2, "Advanced"
    invoke-static {v2, v1}, Lcom/waze/mod/WazeModMenu;->mkSection(Ljava/lang/String;Ljava/util/List;)Lcom/waze/settings/tree/d/n;
    move-result-object v1
    invoke-interface {v4, v1}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    new-instance v0, Lcom/waze/mod/LabeledFolderNode;
    const-string v1, "waze_mod_root"
    const-string v2, "WAZE_MOD_ROOT"
    const-string v3, "Waze Mod"
    invoke-static {v3}, Lcom/waze/ui/t/h;->f(Ljava/lang/String;)Lcom/waze/ui/aa/n;
    move-result-object v3
    const-string v5, "Stop signs, 120 Hz, FPS counter, alerts, AA & Shared Prefs"
    invoke-direct/range {v0 .. v5}, Lcom/waze/mod/LabeledFolderNode;-><init>(Ljava/lang/String;Ljava/lang/String;Lcom/waze/ui/aa/n;Ljava/util/List;Ljava/lang/String;)V
    return-object v0
.end method
