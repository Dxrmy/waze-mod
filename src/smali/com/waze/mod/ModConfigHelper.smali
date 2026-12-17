.class public Lcom/waze/mod/ModConfigHelper;
.super Ljava/lang/Object;

.field private static appContext:Landroid/content/Context;
.field private static lastManager:Lcom/waze/ConfigManager;
.field public static volatile highRefreshRate:Z
.field public static volatile noTelemetry:Z
.field public static volatile disableResumeDrive:Z
.field public static volatile biggerPins:Z
.field public static volatile showFps:Z
.field public static volatile stopBearingFilter:Z
.field public static volatile stopChime:Z
.field public static volatile stopMaxZoom:F
.field public static volatile voicePreviewEnabled:Z
.field public static volatile showBusGates:Z
.field public static volatile showZebras:Z
.field public static volatile showSpeedBumps:Z
.field public static volatile showMiniRoundabouts:Z

.method public static init(Landroid/content/Context;)V
    .locals 1
    if-eqz p0, :cond_done
    invoke-virtual {p0}, Landroid/content/Context;->getApplicationContext()Landroid/content/Context;
    move-result-object v0
    sput-object v0, Lcom/waze/mod/ModConfigHelper;->appContext:Landroid/content/Context;
    invoke-static {v0}, Lcom/waze/mod/ModConfigHelper;->seedDefaults(Landroid/content/Context;)V
    invoke-static {v0}, Lcom/waze/mod/ModConfigHelper;->refreshVolatileFlags(Landroid/content/Context;)V
    :cond_done
    return-void
.end method

.method private static refreshVolatileFlags(Landroid/content/Context;)V
    .locals 3
    :try_start_0
    const-string v0, "waze_mod_prefs"
    const/4 v1, 0x0
    invoke-virtual {p0, v0, v1}, Landroid/content/Context;->getSharedPreferences(Ljava/lang/String;I)Landroid/content/SharedPreferences;
    move-result-object v0
    const-string v2, "mod_high_refresh_rate"
    invoke-interface {v0, v2, v1}, Landroid/content/SharedPreferences;->getBoolean(Ljava/lang/String;Z)Z
    move-result v2
    sput-boolean v2, Lcom/waze/mod/ModConfigHelper;->highRefreshRate:Z
    const-string v2, "mod_no_telemetry"
    invoke-interface {v0, v2, v1}, Landroid/content/SharedPreferences;->getBoolean(Ljava/lang/String;Z)Z
    move-result v2
    sput-boolean v2, Lcom/waze/mod/ModConfigHelper;->noTelemetry:Z
    const-string v2, "mod_disable_resume_drive"
    invoke-interface {v0, v2, v1}, Landroid/content/SharedPreferences;->getBoolean(Ljava/lang/String;Z)Z
    move-result v2
    sput-boolean v2, Lcom/waze/mod/ModConfigHelper;->disableResumeDrive:Z
    const-string v2, "mod_bigger_pins"
    invoke-interface {v0, v2, v1}, Landroid/content/SharedPreferences;->getBoolean(Ljava/lang/String;Z)Z
    move-result v2
    sput-boolean v2, Lcom/waze/mod/ModConfigHelper;->biggerPins:Z
    const-string v2, "mod_show_fps"
    invoke-interface {v0, v2, v1}, Landroid/content/SharedPreferences;->getBoolean(Ljava/lang/String;Z)Z
    move-result v2
    sput-boolean v2, Lcom/waze/mod/ModConfigHelper;->showFps:Z
    invoke-static {v2}, Lcom/waze/mod/FpsOverlay;->setVisible(Z)V
    const-string v2, "mod_stop_bearing_filter"
    invoke-interface {v0, v2, v1}, Landroid/content/SharedPreferences;->getBoolean(Ljava/lang/String;Z)Z
    move-result v2
    sput-boolean v2, Lcom/waze/mod/ModConfigHelper;->stopBearingFilter:Z
    const-string v2, "mod_stop_chime"
    invoke-interface {v0, v2, v1}, Landroid/content/SharedPreferences;->getBoolean(Ljava/lang/String;Z)Z
    move-result v2
    sput-boolean v2, Lcom/waze/mod/ModConfigHelper;->stopChime:Z
    const-string v2, "mod_stop_max_zoom"
    const v1, 0x3ba3d70a
    invoke-interface {v0, v2, v1}, Landroid/content/SharedPreferences;->getFloat(Ljava/lang/String;F)F
    move-result v1
    sput v1, Lcom/waze/mod/ModConfigHelper;->stopMaxZoom:F
    const-string v2, "mod_voice_preview_enabled"
    const/4 v1, 0x0
    invoke-interface {v0, v2, v1}, Landroid/content/SharedPreferences;->getBoolean(Ljava/lang/String;Z)Z
    move-result v2
    sput-boolean v2, Lcom/waze/mod/ModConfigHelper;->voicePreviewEnabled:Z
    const-string v2, "mod_show_bus_gates"
    invoke-interface {v0, v2, v1}, Landroid/content/SharedPreferences;->getBoolean(Ljava/lang/String;Z)Z
    move-result v2
    sput-boolean v2, Lcom/waze/mod/ModConfigHelper;->showBusGates:Z
    const-string v2, "mod_show_zebra_crossings"
    invoke-interface {v0, v2, v1}, Landroid/content/SharedPreferences;->getBoolean(Ljava/lang/String;Z)Z
    move-result v2
    sput-boolean v2, Lcom/waze/mod/ModConfigHelper;->showZebras:Z
    const-string v2, "mod_show_speed_bumps"
    invoke-interface {v0, v2, v1}, Landroid/content/SharedPreferences;->getBoolean(Ljava/lang/String;Z)Z
    move-result v2
    sput-boolean v2, Lcom/waze/mod/ModConfigHelper;->showSpeedBumps:Z
    const-string v2, "mod_show_mini_roundabouts"
    invoke-interface {v0, v2, v1}, Landroid/content/SharedPreferences;->getBoolean(Ljava/lang/String;Z)Z
    move-result v2
    sput-boolean v2, Lcom/waze/mod/ModConfigHelper;->showMiniRoundabouts:Z
    const/4 v1, 0x1
    const-string v2, "mod_oled_night_map"
    invoke-interface {v0, v2, v1}, Landroid/content/SharedPreferences;->getBoolean(Ljava/lang/String;Z)Z
    move-result v1
    invoke-static {p0, v1}, Lcom/waze/mod/ModConfigHelper;->applyOledSkin(Landroid/content/Context;Z)V
    :try_end_0
    .catch Ljava/lang/Throwable; {:try_start_0 .. :try_end_0} :catch_0
    :catch_0
    return-void
.end method

.method private static seedInt(Landroid/content/SharedPreferences;Landroid/content/SharedPreferences$Editor;Ljava/lang/String;I)Z
    .locals 1
    invoke-interface {p0, p2}, Landroid/content/SharedPreferences;->contains(Ljava/lang/String;)Z
    move-result v0
    if-nez v0, :cond_ex
    invoke-interface {p1, p2, p3}, Landroid/content/SharedPreferences$Editor;->putInt(Ljava/lang/String;I)Landroid/content/SharedPreferences$Editor;
    const/4 v0, 0x1
    return v0
    :cond_ex
    const/4 v0, 0x0
    return v0
.end method

.method private static seedBool(Landroid/content/SharedPreferences;Landroid/content/SharedPreferences$Editor;Ljava/lang/String;Z)Z
    .locals 1
    invoke-interface {p0, p2}, Landroid/content/SharedPreferences;->contains(Ljava/lang/String;)Z
    move-result v0
    if-nez v0, :cond_ex
    invoke-interface {p1, p2, p3}, Landroid/content/SharedPreferences$Editor;->putBoolean(Ljava/lang/String;Z)Landroid/content/SharedPreferences$Editor;
    const/4 v0, 0x1
    return v0
    :cond_ex
    const/4 v0, 0x0
    return v0
.end method

.method private static seedStr(Landroid/content/SharedPreferences;Landroid/content/SharedPreferences$Editor;Ljava/lang/String;Ljava/lang/String;)Z
    .locals 1
    invoke-interface {p0, p2}, Landroid/content/SharedPreferences;->contains(Ljava/lang/String;)Z
    move-result v0
    if-nez v0, :cond_ex
    invoke-interface {p1, p2, p3}, Landroid/content/SharedPreferences$Editor;->putString(Ljava/lang/String;Ljava/lang/String;)Landroid/content/SharedPreferences$Editor;
    const/4 v0, 0x1
    return v0
    :cond_ex
    const/4 v0, 0x0
    return v0
.end method

.method private static seedDefaults(Landroid/content/Context;)V
    .locals 6
    :try_start_0
    const-string v0, "waze_mod_prefs"
    const/4 v1, 0x0
    invoke-virtual {p0, v0, v1}, Landroid/content/Context;->getSharedPreferences(Ljava/lang/String;I)Landroid/content/SharedPreferences;
    move-result-object v0
    invoke-interface {v0}, Landroid/content/SharedPreferences;->edit()Landroid/content/SharedPreferences$Editor;
    move-result-object v1
    const/4 v2, 0x0

    # --- Existing 10 Alert Distances ---
    const-string v3, "alert_heavy_traffic_m"
    const/16 v4, 0xbb8
    invoke-static {v0, v1, v3, v4}, Lcom/waze/mod/ModConfigHelper;->seedInt(Landroid/content/SharedPreferences;Landroid/content/SharedPreferences$Editor;Ljava/lang/String;I)Z
    move-result v5
    or-int/2addr v2, v5

    const-string v3, "alert_accident_m"
    const/16 v4, 0x7d0
    invoke-static {v0, v1, v3, v4}, Lcom/waze/mod/ModConfigHelper;->seedInt(Landroid/content/SharedPreferences;Landroid/content/SharedPreferences$Editor;Ljava/lang/String;I)Z
    move-result v5
    or-int/2addr v2, v5

    const-string v3, "alert_enforcement_freeway_m"
    const/16 v4, 0x7d0
    invoke-static {v0, v1, v3, v4}, Lcom/waze/mod/ModConfigHelper;->seedInt(Landroid/content/SharedPreferences;Landroid/content/SharedPreferences$Editor;Ljava/lang/String;I)Z
    move-result v5
    or-int/2addr v2, v5

    const-string v3, "alert_enforcement_highway_m"
    const/16 v4, 0x5dc
    invoke-static {v0, v1, v3, v4}, Lcom/waze/mod/ModConfigHelper;->seedInt(Landroid/content/SharedPreferences;Landroid/content/SharedPreferences$Editor;Ljava/lang/String;I)Z
    move-result v5
    or-int/2addr v2, v5

    const-string v3, "alert_police_m"
    const/16 v4, 0x5dc
    invoke-static {v0, v1, v3, v4}, Lcom/waze/mod/ModConfigHelper;->seedInt(Landroid/content/SharedPreferences;Landroid/content/SharedPreferences$Editor;Ljava/lang/String;I)Z
    move-result v5
    or-int/2addr v2, v5

    const-string v3, "alert_enforcement_streets_m"
    const/16 v4, 0x3e8
    invoke-static {v0, v1, v3, v4}, Lcom/waze/mod/ModConfigHelper;->seedInt(Landroid/content/SharedPreferences;Landroid/content/SharedPreferences$Editor;Ljava/lang/String;I)Z
    move-result v5
    or-int/2addr v2, v5

    const-string v3, "alert_hazard_m"
    const/16 v4, 0x1f4
    invoke-static {v0, v1, v3, v4}, Lcom/waze/mod/ModConfigHelper;->seedInt(Landroid/content/SharedPreferences;Landroid/content/SharedPreferences$Editor;Ljava/lang/String;I)Z
    move-result v5
    or-int/2addr v2, v5

    const-string v3, "alert_aa_headsup_freeway_m"
    const/16 v4, 0x7d0
    invoke-static {v0, v1, v3, v4}, Lcom/waze/mod/ModConfigHelper;->seedInt(Landroid/content/SharedPreferences;Landroid/content/SharedPreferences$Editor;Ljava/lang/String;I)Z
    move-result v5
    or-int/2addr v2, v5

    const-string v3, "alert_aa_headsup_normal_m"
    const/16 v4, 0x320
    invoke-static {v0, v1, v3, v4}, Lcom/waze/mod/ModConfigHelper;->seedInt(Landroid/content/SharedPreferences;Landroid/content/SharedPreferences$Editor;Ljava/lang/String;I)Z
    move-result v5
    or-int/2addr v2, v5

    const-string v3, "alert_nearing_destination_m"
    const/4 v4, 0x0
    invoke-static {v0, v1, v3, v4}, Lcom/waze/mod/ModConfigHelper;->seedInt(Landroid/content/SharedPreferences;Landroid/content/SharedPreferences$Editor;Ljava/lang/String;I)Z
    move-result v5
    or-int/2addr v2, v5

    # --- All 18 New Feature Toggles (Default OFF = false) ---
    const/4 v4, 0x0
    const-string v3, "mod_speed_limits"
    invoke-static {v0, v1, v3, v4}, Lcom/waze/mod/ModConfigHelper;->seedBool(Landroid/content/SharedPreferences;Landroid/content/SharedPreferences$Editor;Ljava/lang/String;Z)Z
    move-result v5
    or-int/2addr v2, v5

    const-string v3, "mod_cam_chime_below_limit"
    invoke-static {v0, v1, v3, v4}, Lcom/waze/mod/ModConfigHelper;->seedBool(Landroid/content/SharedPreferences;Landroid/content/SharedPreferences$Editor;Ljava/lang/String;Z)Z
    move-result v5
    or-int/2addr v2, v5

    const-string v3, "mod_high_refresh_rate"
    invoke-static {v0, v1, v3, v4}, Lcom/waze/mod/ModConfigHelper;->seedBool(Landroid/content/SharedPreferences;Landroid/content/SharedPreferences$Editor;Ljava/lang/String;Z)Z
    move-result v5
    or-int/2addr v2, v5

    const-string v3, "mod_show_fps"
    invoke-static {v0, v1, v3, v4}, Lcom/waze/mod/ModConfigHelper;->seedBool(Landroid/content/SharedPreferences;Landroid/content/SharedPreferences$Editor;Ljava/lang/String;Z)Z
    move-result v5
    or-int/2addr v2, v5

    const-string v3, "mod_always_show_speedo"
    invoke-static {v0, v1, v3, v4}, Lcom/waze/mod/ModConfigHelper;->seedBool(Landroid/content/SharedPreferences;Landroid/content/SharedPreferences$Editor;Ljava/lang/String;Z)Z
    move-result v5
    or-int/2addr v2, v5

    const-string v3, "mod_bigger_pins"
    invoke-static {v0, v1, v3, v4}, Lcom/waze/mod/ModConfigHelper;->seedBool(Landroid/content/SharedPreferences;Landroid/content/SharedPreferences$Editor;Ljava/lang/String;Z)Z
    move-result v5
    or-int/2addr v2, v5

    const-string v3, "mod_any_audio_partner"
    invoke-static {v0, v1, v3, v4}, Lcom/waze/mod/ModConfigHelper;->seedBool(Landroid/content/SharedPreferences;Landroid/content/SharedPreferences$Editor;Ljava/lang/String;Z)Z
    move-result v5
    or-int/2addr v2, v5

    const-string v3, "mod_aa_traffic_meter"
    invoke-static {v0, v1, v3, v4}, Lcom/waze/mod/ModConfigHelper;->seedBool(Landroid/content/SharedPreferences;Landroid/content/SharedPreferences$Editor;Ljava/lang/String;Z)Z
    move-result v5
    or-int/2addr v2, v5

    const-string v3, "mod_aa_smooth_car"
    invoke-static {v0, v1, v3, v4}, Lcom/waze/mod/ModConfigHelper;->seedBool(Landroid/content/SharedPreferences;Landroid/content/SharedPreferences$Editor;Ljava/lang/String;Z)Z
    move-result v5
    or-int/2addr v2, v5

    const-string v3, "mod_car_map_zoom"
    invoke-static {v0, v1, v3, v4}, Lcom/waze/mod/ModConfigHelper;->seedBool(Landroid/content/SharedPreferences;Landroid/content/SharedPreferences$Editor;Ljava/lang/String;Z)Z
    move-result v5
    or-int/2addr v2, v5

    const-string v3, "mod_lane_guidance"
    invoke-static {v0, v1, v3, v4}, Lcom/waze/mod/ModConfigHelper;->seedBool(Landroid/content/SharedPreferences;Landroid/content/SharedPreferences$Editor;Ljava/lang/String;Z)Z
    move-result v5
    or-int/2addr v2, v5

    const-string v3, "mod_brief_voice"
    invoke-static {v0, v1, v3, v4}, Lcom/waze/mod/ModConfigHelper;->seedBool(Landroid/content/SharedPreferences;Landroid/content/SharedPreferences$Editor;Ljava/lang/String;Z)Z
    move-result v5
    or-int/2addr v2, v5

    const-string v3, "mod_extra_map_info"
    invoke-static {v0, v1, v3, v4}, Lcom/waze/mod/ModConfigHelper;->seedBool(Landroid/content/SharedPreferences;Landroid/content/SharedPreferences$Editor;Ljava/lang/String;Z)Z
    move-result v5
    or-int/2addr v2, v5

    const-string v3, "mod_lock_auto_zoom"
    invoke-static {v0, v1, v3, v4}, Lcom/waze/mod/ModConfigHelper;->seedBool(Landroid/content/SharedPreferences;Landroid/content/SharedPreferences$Editor;Ljava/lang/String;Z)Z
    move-result v5
    or-int/2addr v2, v5

    const-string v3, "mod_disable_resume_drive"
    invoke-static {v0, v1, v3, v4}, Lcom/waze/mod/ModConfigHelper;->seedBool(Landroid/content/SharedPreferences;Landroid/content/SharedPreferences$Editor;Ljava/lang/String;Z)Z
    move-result v5
    or-int/2addr v2, v5

    const-string v3, "mod_unlock_keep_mood"
    invoke-static {v0, v1, v3, v4}, Lcom/waze/mod/ModConfigHelper;->seedBool(Landroid/content/SharedPreferences;Landroid/content/SharedPreferences$Editor;Ljava/lang/String;Z)Z
    move-result v5
    or-int/2addr v2, v5

    const-string v3, "mod_no_telemetry"
    invoke-static {v0, v1, v3, v4}, Lcom/waze/mod/ModConfigHelper;->seedBool(Landroid/content/SharedPreferences;Landroid/content/SharedPreferences$Editor;Ljava/lang/String;Z)Z
    move-result v5
    or-int/2addr v2, v5

    const-string v3, "mod_keep_alive"
    invoke-static {v0, v1, v3, v4}, Lcom/waze/mod/ModConfigHelper;->seedBool(Landroid/content/SharedPreferences;Landroid/content/SharedPreferences$Editor;Ljava/lang/String;Z)Z
    move-result v5
    or-int/2addr v2, v5
    const-string v3, "mod_stop_bearing_filter"
    invoke-static {v0, v1, v3, v4}, Lcom/waze/mod/ModConfigHelper;->seedBool(Landroid/content/SharedPreferences;Landroid/content/SharedPreferences$Editor;Ljava/lang/String;Z)Z
    move-result v5
    or-int/2addr v2, v5
    const-string v3, "mod_stop_chime"
    invoke-static {v0, v1, v3, v4}, Lcom/waze/mod/ModConfigHelper;->seedBool(Landroid/content/SharedPreferences;Landroid/content/SharedPreferences$Editor;Ljava/lang/String;Z)Z
    move-result v5
    or-int/2addr v2, v5
    const/4 v4, 0x1
    const-string v3, "mod_oled_night_map"
    invoke-static {v0, v1, v3, v4}, Lcom/waze/mod/ModConfigHelper;->seedBool(Landroid/content/SharedPreferences;Landroid/content/SharedPreferences$Editor;Ljava/lang/String;Z)Z
    move-result v5
    or-int/2addr v2, v5
    const-string v3, "mod_oled_splash"
    invoke-static {v0, v1, v3, v4}, Lcom/waze/mod/ModConfigHelper;->seedBool(Landroid/content/SharedPreferences;Landroid/content/SharedPreferences$Editor;Ljava/lang/String;Z)Z
    move-result v5
    or-int/2addr v2, v5
    const/4 v4, 0x0
    const-string v3, "mod_voice_preview_enabled"
    invoke-static {v0, v1, v3, v4}, Lcom/waze/mod/ModConfigHelper;->seedBool(Landroid/content/SharedPreferences;Landroid/content/SharedPreferences$Editor;Ljava/lang/String;Z)Z
    move-result v5
    or-int/2addr v2, v5
    const/4 v4, 0x0
    const-string v3, "mod_show_bus_gates"
    invoke-static {v0, v1, v3, v4}, Lcom/waze/mod/ModConfigHelper;->seedBool(Landroid/content/SharedPreferences;Landroid/content/SharedPreferences$Editor;Ljava/lang/String;Z)Z
    move-result v5
    or-int/2addr v2, v5
    const-string v3, "mod_show_zebra_crossings"
    invoke-static {v0, v1, v3, v4}, Lcom/waze/mod/ModConfigHelper;->seedBool(Landroid/content/SharedPreferences;Landroid/content/SharedPreferences$Editor;Ljava/lang/String;Z)Z
    move-result v5
    or-int/2addr v2, v5
    const-string v3, "mod_show_speed_bumps"
    invoke-static {v0, v1, v3, v4}, Lcom/waze/mod/ModConfigHelper;->seedBool(Landroid/content/SharedPreferences;Landroid/content/SharedPreferences$Editor;Ljava/lang/String;Z)Z
    move-result v5
    or-int/2addr v2, v5
    const-string v3, "mod_show_mini_roundabouts"
    invoke-static {v0, v1, v3, v4}, Lcom/waze/mod/ModConfigHelper;->seedBool(Landroid/content/SharedPreferences;Landroid/content/SharedPreferences$Editor;Ljava/lang/String;Z)Z
    move-result v5
    or-int/2addr v2, v5
    const-string v3, "mod_stop_zoom_v2"
    invoke-interface {v0, v3}, Landroid/content/SharedPreferences;->contains(Ljava/lang/String;)Z
    move-result v4
    if-nez v4, :skip_zmig
    const-string v4, "mod_stop_max_zoom"
    const v5, 0x3ba3d70a
    invoke-interface {v1, v4, v5}, Landroid/content/SharedPreferences$Editor;->putFloat(Ljava/lang/String;F)Landroid/content/SharedPreferences$Editor;
    const/4 v4, 0x1
    invoke-interface {v1, v3, v4}, Landroid/content/SharedPreferences$Editor;->putBoolean(Ljava/lang/String;Z)Landroid/content/SharedPreferences$Editor;
    const/4 v2, 0x1
    :skip_zmig
    const-string v3, "mod_stop_max_zoom"
    const v4, 0x3ba3d70a
    invoke-static {v0, v1, v3, v4}, Lcom/waze/mod/ModConfigHelper;->seedFloat(Landroid/content/SharedPreferences;Landroid/content/SharedPreferences$Editor;Ljava/lang/String;F)Z
    move-result v5
    or-int/2addr v2, v5

    # --- Companion String Configs ---
    const-string v3, "mod_audio_partner_pkg"
    const-string v4, "com.google.android.apps.youtube.music"
    invoke-static {v0, v1, v3, v4}, Lcom/waze/mod/ModConfigHelper;->seedStr(Landroid/content/SharedPreferences;Landroid/content/SharedPreferences$Editor;Ljava/lang/String;Ljava/lang/String;)Z
    move-result v5
    or-int/2addr v2, v5

    const-string v3, "mod_saved_mood"
    const-string v4, ""
    invoke-static {v0, v1, v3, v4}, Lcom/waze/mod/ModConfigHelper;->seedStr(Landroid/content/SharedPreferences;Landroid/content/SharedPreferences$Editor;Ljava/lang/String;Ljava/lang/String;)Z
    move-result v5
    or-int/2addr v2, v5
    const-string v3, "mod_chime_file"
    const-string v4, "ping2.mp3"
    invoke-static {v0, v1, v3, v4}, Lcom/waze/mod/ModConfigHelper;->seedStr(Landroid/content/SharedPreferences;Landroid/content/SharedPreferences$Editor;Ljava/lang/String;Ljava/lang/String;)Z
    move-result v5
    or-int/2addr v2, v5

    if-eqz v2, :cond_done
    invoke-interface {v1}, Landroid/content/SharedPreferences$Editor;->apply()V
    :cond_done
    :try_end_0
    .catch Ljava/lang/Throwable; {:try_start_0 .. :try_end_0} :catch_0
    :catch_0
    return-void
.end method

.method private static applyInt(Lcom/waze/ConfigManager;Landroid/content/SharedPreferences;Ljava/lang/String;ILcom/waze/config/c;)V
    .locals 1
    invoke-interface {p1, p2, p3}, Landroid/content/SharedPreferences;->getInt(Ljava/lang/String;I)I
    move-result v0
    invoke-virtual {p0, p4, v0}, Lcom/waze/ConfigManager;->q(Lcom/waze/config/c;I)V
    return-void
.end method

.method public static apply(Lcom/waze/ConfigManager;)V
    .locals 6
    :try_start_0
    sput-object p0, Lcom/waze/mod/ModConfigHelper;->lastManager:Lcom/waze/ConfigManager;
    sget-object v0, Lcom/waze/mod/ModConfigHelper;->appContext:Landroid/content/Context;
    if-nez v0, :cond_ctx
    sget-object v0, Lcom/waze/ll;->a:Lcom/waze/lc;
    invoke-virtual {v0}, Lcom/waze/lc;->a()Landroid/content/Context;
    move-result-object v0
    :cond_ctx
    if-nez v0, :cond_go
    return-void
    :cond_go
    invoke-static {v0}, Lcom/waze/mod/ModConfigHelper;->seedDefaults(Landroid/content/Context;)V
    invoke-static {v0}, Lcom/waze/mod/ModConfigHelper;->refreshVolatileFlags(Landroid/content/Context;)V
    const-string v1, "waze_mod_prefs"
    const/4 v2, 0x0
    invoke-virtual {v0, v1, v2}, Landroid/content/Context;->getSharedPreferences(Ljava/lang/String;I)Landroid/content/SharedPreferences;
    move-result-object v1

    # --- 10 Alert Distances ---
    const-string v2, "alert_heavy_traffic_m"
    const/16 v3, 0xbb8
    sget-object v4, Lcom/waze/config/ConfigValues;->CONFIG_VALUE_ALERTS_HEAVY_TRAFFIC_ALERT_DISTANCE_METERS:Lcom/waze/config/c;
    invoke-static {p0, v1, v2, v3, v4}, Lcom/waze/mod/ModConfigHelper;->applyInt(Lcom/waze/ConfigManager;Landroid/content/SharedPreferences;Ljava/lang/String;ILcom/waze/config/c;)V

    const-string v2, "alert_accident_m"
    const/16 v3, 0x7d0
    sget-object v4, Lcom/waze/config/ConfigValues;->CONFIG_VALUE_ALERTS_ACCIDENT_ALERT_DISTANCE_METERS:Lcom/waze/config/c;
    invoke-static {p0, v1, v2, v3, v4}, Lcom/waze/mod/ModConfigHelper;->applyInt(Lcom/waze/ConfigManager;Landroid/content/SharedPreferences;Ljava/lang/String;ILcom/waze/config/c;)V

    const-string v2, "alert_enforcement_freeway_m"
    const/16 v3, 0x7d0
    sget-object v4, Lcom/waze/config/ConfigValues;->CONFIG_VALUE_ALERTS_ENFORCEMENT_ALERTS_DISTANCE_FREEWAY:Lcom/waze/config/c;
    invoke-static {p0, v1, v2, v3, v4}, Lcom/waze/mod/ModConfigHelper;->applyInt(Lcom/waze/ConfigManager;Landroid/content/SharedPreferences;Ljava/lang/String;ILcom/waze/config/c;)V

    const-string v2, "alert_enforcement_highway_m"
    const/16 v3, 0x5dc
    sget-object v4, Lcom/waze/config/ConfigValues;->CONFIG_VALUE_ALERTS_ENFORCEMENT_ALERTS_DISTANCE_HIGHWAY:Lcom/waze/config/c;
    invoke-static {p0, v1, v2, v3, v4}, Lcom/waze/mod/ModConfigHelper;->applyInt(Lcom/waze/ConfigManager;Landroid/content/SharedPreferences;Ljava/lang/String;ILcom/waze/config/c;)V

    const-string v2, "alert_police_m"
    const/16 v3, 0x5dc
    sget-object v4, Lcom/waze/config/ConfigValues;->CONFIG_VALUE_ALERTS_POLICE_ALERT_DISTANCE_METERS:Lcom/waze/config/c;
    invoke-static {p0, v1, v2, v3, v4}, Lcom/waze/mod/ModConfigHelper;->applyInt(Lcom/waze/ConfigManager;Landroid/content/SharedPreferences;Ljava/lang/String;ILcom/waze/config/c;)V

    const-string v2, "alert_enforcement_streets_m"
    const/16 v3, 0x3e8
    sget-object v4, Lcom/waze/config/ConfigValues;->CONFIG_VALUE_ALERTS_ENFORCEMENT_ALERTS_DISTANCE_STREETS:Lcom/waze/config/c;
    invoke-static {p0, v1, v2, v3, v4}, Lcom/waze/mod/ModConfigHelper;->applyInt(Lcom/waze/ConfigManager;Landroid/content/SharedPreferences;Ljava/lang/String;ILcom/waze/config/c;)V

    const-string v2, "alert_hazard_m"
    const/16 v3, 0x1f4
    sget-object v4, Lcom/waze/config/ConfigValues;->CONFIG_VALUE_ALERTS_HAZARD_ALERT_DISTANCE_METERS:Lcom/waze/config/c;
    invoke-static {p0, v1, v2, v3, v4}, Lcom/waze/mod/ModConfigHelper;->applyInt(Lcom/waze/ConfigManager;Landroid/content/SharedPreferences;Ljava/lang/String;ILcom/waze/config/c;)V

    const-string v2, "alert_aa_headsup_freeway_m"
    const/16 v3, 0x7d0
    sget-object v4, Lcom/waze/config/ConfigValues;->CONFIG_VALUE_ANDROID_AUTO_HEADS_UP_DISTANCE_FREEWAY:Lcom/waze/config/c;
    invoke-static {p0, v1, v2, v3, v4}, Lcom/waze/mod/ModConfigHelper;->applyInt(Lcom/waze/ConfigManager;Landroid/content/SharedPreferences;Ljava/lang/String;ILcom/waze/config/c;)V

    const-string v2, "alert_aa_headsup_normal_m"
    const/16 v3, 0x320
    sget-object v4, Lcom/waze/config/ConfigValues;->CONFIG_VALUE_ANDROID_AUTO_HEADS_UP_DISTANCE_NORMAL:Lcom/waze/config/c;
    invoke-static {p0, v1, v2, v3, v4}, Lcom/waze/mod/ModConfigHelper;->applyInt(Lcom/waze/ConfigManager;Landroid/content/SharedPreferences;Ljava/lang/String;ILcom/waze/config/c;)V

    const-string v2, "alert_nearing_destination_m"
    const/4 v3, 0x0
    sget-object v4, Lcom/waze/config/ConfigValues;->CONFIG_VALUE_DESTINATION_REPORTING_ACTIVATION_DISTANCE_METERS:Lcom/waze/config/c;
    invoke-static {p0, v1, v2, v3, v4}, Lcom/waze/mod/ModConfigHelper;->applyInt(Lcom/waze/ConfigManager;Landroid/content/SharedPreferences;Ljava/lang/String;ILcom/waze/config/c;)V

    # --- 1. Show FPS Counter (direct bool) ---
    const/4 v5, 0x0
    const-string v2, "mod_show_fps"
    invoke-interface {v1, v2, v5}, Landroid/content/SharedPreferences;->getBoolean(Ljava/lang/String;Z)Z
    move-result v3
    sget-object v4, Lcom/waze/config/ConfigValues;->CONFIG_VALUE_MAP_SHOW_FPS_ENABLED:Lcom/waze/config/b;
    invoke-virtual {p0, v4, v3}, Lcom/waze/ConfigManager;->p(Lcom/waze/config/b;Z)V

    # --- 2. Camera Chime Below Speed Limit (direct bool + all 11 camera sounds) ---
    const-string v2, "mod_cam_chime_below_limit"
    invoke-interface {v1, v2, v5}, Landroid/content/SharedPreferences;->getBoolean(Ljava/lang/String;Z)Z
    move-result v3
    sget-object v4, Lcom/waze/config/ConfigValues;->CONFIG_VALUE_ALERTS_PLAY_SPEED_CAMERA_SOUND_BELOW_SPEED_LIMIT:Lcom/waze/config/b;
    invoke-virtual {p0, v4, v3}, Lcom/waze/ConfigManager;->p(Lcom/waze/config/b;Z)V
    if-eqz v3, :f_speedlim
    sget-object v4, Lcom/waze/config/ConfigValues;->CONFIG_VALUE_NOTIFICATIONS_ON_ROUTE_SPEED_CAMERAS_SOUND_ENABLED:Lcom/waze/config/b;
    invoke-virtual {p0, v4, v3}, Lcom/waze/ConfigManager;->p(Lcom/waze/config/b;Z)V
    sget-object v4, Lcom/waze/config/ConfigValues;->CONFIG_VALUE_NOTIFICATIONS_ON_ROUTE_RED_LIGHT_CAMERAS_SOUND_ENABLED:Lcom/waze/config/b;
    invoke-virtual {p0, v4, v3}, Lcom/waze/ConfigManager;->p(Lcom/waze/config/b;Z)V
    sget-object v4, Lcom/waze/config/ConfigValues;->CONFIG_VALUE_NOTIFICATIONS_ON_ROUTE_SPEED_AND_RED_LIGHT_CAMERAS_SOUND_ENABLED:Lcom/waze/config/b;
    invoke-virtual {p0, v4, v3}, Lcom/waze/ConfigManager;->p(Lcom/waze/config/b;Z)V
    sget-object v4, Lcom/waze/config/ConfigValues;->CONFIG_VALUE_NOTIFICATIONS_ON_ROUTE_BUS_LANE_CAMERAS_SOUND_ENABLED:Lcom/waze/config/b;
    invoke-virtual {p0, v4, v3}, Lcom/waze/ConfigManager;->p(Lcom/waze/config/b;Z)V
    sget-object v4, Lcom/waze/config/ConfigValues;->CONFIG_VALUE_NOTIFICATIONS_ON_ROUTE_CARPOOL_LANE_CAMERAS_SOUND_ENABLED:Lcom/waze/config/b;
    invoke-virtual {p0, v4, v3}, Lcom/waze/ConfigManager;->p(Lcom/waze/config/b;Z)V
    sget-object v4, Lcom/waze/config/ConfigValues;->CONFIG_VALUE_NOTIFICATIONS_ON_ROUTE_HOV_LANE_CAMERAS_SOUND_ENABLED:Lcom/waze/config/b;
    invoke-virtual {p0, v4, v3}, Lcom/waze/ConfigManager;->p(Lcom/waze/config/b;Z)V
    sget-object v4, Lcom/waze/config/ConfigValues;->CONFIG_VALUE_NOTIFICATIONS_ON_ROUTE_STOP_SIGN_CAMERAS_SOUND_ENABLED:Lcom/waze/config/b;
    invoke-virtual {p0, v4, v3}, Lcom/waze/ConfigManager;->p(Lcom/waze/config/b;Z)V
    sget-object v4, Lcom/waze/config/ConfigValues;->CONFIG_VALUE_NOTIFICATIONS_ON_ROUTE_MOBILE_PHONE_CAMERAS_SOUND_ENABLED:Lcom/waze/config/b;
    invoke-virtual {p0, v4, v3}, Lcom/waze/ConfigManager;->p(Lcom/waze/config/b;Z)V
    sget-object v4, Lcom/waze/config/ConfigValues;->CONFIG_VALUE_NOTIFICATIONS_ON_ROUTE_SEATBELT_CAMERAS_SOUND_ENABLED:Lcom/waze/config/b;
    invoke-virtual {p0, v4, v3}, Lcom/waze/ConfigManager;->p(Lcom/waze/config/b;Z)V
    sget-object v4, Lcom/waze/config/ConfigValues;->CONFIG_VALUE_NOTIFICATIONS_ON_ROUTE_NOISE_CAMERAS_SOUND_ENABLED:Lcom/waze/config/b;
    invoke-virtual {p0, v4, v3}, Lcom/waze/ConfigManager;->p(Lcom/waze/config/b;Z)V
    sget-object v4, Lcom/waze/config/ConfigValues;->CONFIG_VALUE_NOTIFICATIONS_ON_ROUTE_SAFE_DISTANCE_CAMERAS_SOUND_ENABLED:Lcom/waze/config/b;
    invoke-virtual {p0, v4, v3}, Lcom/waze/ConfigManager;->p(Lcom/waze/config/b;Z)V

    # --- 3. Speed Limits (Always Show + Drop Warnings + Report) ---
    :f_speedlim
    const-string v2, "mod_speed_limits"
    invoke-interface {v1, v2, v5}, Landroid/content/SharedPreferences;->getBoolean(Ljava/lang/String;Z)Z
    move-result v3
    if-eqz v3, :f_speedo
    sget-object v4, Lcom/waze/config/ConfigValues;->CONFIG_VALUE_MAP_SPEEDOMETER_SPEED_LIMIT_ENABLED:Lcom/waze/config/b;
    invoke-virtual {p0, v4, v3}, Lcom/waze/ConfigManager;->p(Lcom/waze/config/b;Z)V
    sget-object v4, Lcom/waze/config/ConfigValues;->CONFIG_VALUE_MAP_SPEEDOMETER_SPEED_LIMIT_OVERRIDE_ENABLED:Lcom/waze/config/b;
    invoke-virtual {p0, v4, v3}, Lcom/waze/ConfigManager;->p(Lcom/waze/config/b;Z)V
    sget-object v4, Lcom/waze/config/ConfigValues;->CONFIG_VALUE_MAP_SPEEDOMETER_SPEED_LIMIT_SOUNDS:Lcom/waze/config/b;
    invoke-virtual {p0, v4, v3}, Lcom/waze/ConfigManager;->p(Lcom/waze/config/b;Z)V
    sget-object v4, Lcom/waze/config/ConfigValues;->CONFIG_VALUE_NOTIFICATIONS_ON_ROUTE_SPEED_LIMIT_DECREASE:Lcom/waze/config/b;
    invoke-virtual {p0, v4, v3}, Lcom/waze/ConfigManager;->p(Lcom/waze/config/b;Z)V
    sget-object v4, Lcom/waze/config/ConfigValues;->CONFIG_VALUE_ALERTS_SPEED_LIMIT_DECREASE_ALERT_DISTANCE_METERS:Lcom/waze/config/c;
    const/16 v2, 0x190
    invoke-virtual {p0, v4, v2}, Lcom/waze/ConfigManager;->q(Lcom/waze/config/c;I)V

    # --- 4. Always Show Speedometer ---
    :f_speedo
    const-string v2, "mod_always_show_speedo"
    invoke-interface {v1, v2, v5}, Landroid/content/SharedPreferences;->getBoolean(Ljava/lang/String;Z)Z
    move-result v3
    if-eqz v3, :f_pins
    sget-object v4, Lcom/waze/config/ConfigValues;->CONFIG_VALUE_MAP_SHOW_SPEEDOMETER:Lcom/waze/config/b;
    invoke-virtual {p0, v4, v3}, Lcom/waze/ConfigManager;->p(Lcom/waze/config/b;Z)V
    sget-object v4, Lcom/waze/config/ConfigValues;->CONFIG_VALUE_MAP_SPEEDOMETER_MIN_SPEED_KPH:Lcom/waze/config/c;
    invoke-virtual {p0, v4, v5}, Lcom/waze/ConfigManager;->q(Lcom/waze/config/c;I)V

    # --- 5. Bigger Map & Alert Pins ---
    :f_pins
    const-string v2, "mod_bigger_pins"
    invoke-interface {v1, v2, v5}, Landroid/content/SharedPreferences;->getBoolean(Ljava/lang/String;Z)Z
    move-result v3
    if-eqz v3, :f_audio
    sget-object v4, Lcom/waze/config/ConfigValues;->CONFIG_VALUE_GOOGLE_ADS_IN_CAR_PIN_SCALE_FACTOR:Lcom/waze/config/d;
    const-string v2, "1.35"
    invoke-virtual {p0, v4, v2}, Lcom/waze/ConfigManager;->s(Lcom/waze/config/d;Ljava/lang/String;)V
    sget-object v4, Lcom/waze/config/ConfigValues;->CONFIG_VALUE_INSIGHTS_INFRA_MAP_FILTER_TRAFFIC_LIGHTS_ZOOM_OUT_VALUE_THRESHOLD_TIMES_1000000:Lcom/waze/config/c;
    const v2, 0x4c4b40
    invoke-virtual {p0, v4, v2}, Lcom/waze/ConfigManager;->q(Lcom/waze/config/c;I)V

    # --- 6. Any Audio App as Waze Audio Partner ---
    :f_audio
    const-string v2, "mod_any_audio_partner"
    invoke-interface {v1, v2, v5}, Landroid/content/SharedPreferences;->getBoolean(Ljava/lang/String;Z)Z
    move-result v3
    sget-object v4, Lcom/waze/config/ConfigValues;->CONFIG_VALUE_AUDIO_EXTENSION_PARTNER_TESTING:Lcom/waze/config/b;
    invoke-virtual {p0, v4, v3}, Lcom/waze/ConfigManager;->p(Lcom/waze/config/b;Z)V
    if-eqz v3, :f_aatm
    sget-object v4, Lcom/waze/config/ConfigValues;->CONFIG_VALUE_AUDIO_EXTENSION_SDK_FEATURE_ENABLED:Lcom/waze/config/b;
    invoke-virtual {p0, v4, v3}, Lcom/waze/ConfigManager;->p(Lcom/waze/config/b;Z)V
    sget-object v4, Lcom/waze/config/ConfigValues;->CONFIG_VALUE_AUDIO_EXTENSION_SDK_ON:Lcom/waze/config/b;
    invoke-virtual {p0, v4, v3}, Lcom/waze/ConfigManager;->p(Lcom/waze/config/b;Z)V
    const-string v2, "mod_audio_partner_pkg"
    const-string v3, "com.google.android.apps.youtube.music"
    invoke-interface {v1, v2, v3}, Landroid/content/SharedPreferences;->getString(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;
    move-result-object v2
    if-eqz v2, :f_aatm
    sget-object v4, Lcom/waze/config/ConfigValues;->CONFIG_VALUE_AUDIO_EXTENSION_PARTNER_TESTING_PACKAGE_NAME:Lcom/waze/config/d;
    invoke-virtual {p0, v4, v2}, Lcom/waze/ConfigManager;->s(Lcom/waze/config/d;Ljava/lang/String;)V

    # --- 7. Android Auto: Traffic Meter on Car Screen ---
    :f_aatm
    const-string v2, "mod_aa_traffic_meter"
    invoke-interface {v1, v2, v5}, Landroid/content/SharedPreferences;->getBoolean(Ljava/lang/String;Z)Z
    move-result v3
    if-eqz v3, :f_aasmooth
    sget-object v4, Lcom/waze/config/ConfigValues;->CONFIG_VALUE_CAR_LIB_TRAFFIC_METER_FEATURE_ENABLED:Lcom/waze/config/b;
    invoke-virtual {p0, v4, v3}, Lcom/waze/ConfigManager;->p(Lcom/waze/config/b;Z)V

    # --- 8. Android Auto: Smoother Map & Car Trip Enhancements ---
    :f_aasmooth
    const-string v2, "mod_aa_smooth_car"
    invoke-interface {v1, v2, v5}, Landroid/content/SharedPreferences;->getBoolean(Ljava/lang/String;Z)Z
    move-result v3
    if-eqz v3, :f_carzoom
    sget-object v4, Lcom/waze/config/ConfigValues;->CONFIG_VALUE_CAR_LIB_DIRECT_SCREEN_PUSH_ENABLED:Lcom/waze/config/b;
    invoke-virtual {p0, v4, v3}, Lcom/waze/ConfigManager;->p(Lcom/waze/config/b;Z)V
    sget-object v4, Lcom/waze/config/ConfigValues;->CONFIG_VALUE_CAR_LIB_RENDER_ON_START_STOP_ENABLED:Lcom/waze/config/b;
    invoke-virtual {p0, v4, v3}, Lcom/waze/ConfigManager;->p(Lcom/waze/config/b;Z)V
    sget-object v4, Lcom/waze/config/ConfigValues;->CONFIG_VALUE_CAR_LIB_INSTRUMENT_CLUSTER_INSTRUCTIONS_AND_ETA_ENABLED:Lcom/waze/config/b;
    invoke-virtual {p0, v4, v3}, Lcom/waze/ConfigManager;->p(Lcom/waze/config/b;Z)V
    sget-object v4, Lcom/waze/config/ConfigValues;->CONFIG_VALUE_CAR_LIB_CAR_GPS_FILTERING_ENABLED:Lcom/waze/config/b;
    invoke-virtual {p0, v4, v3}, Lcom/waze/ConfigManager;->p(Lcom/waze/config/b;Z)V

    # --- 9. Car Map Zoom (Immersive) ---
    :f_carzoom
    const-string v2, "mod_car_map_zoom"
    invoke-interface {v1, v2, v5}, Landroid/content/SharedPreferences;->getBoolean(Ljava/lang/String;Z)Z
    move-result v3
    if-eqz v3, :f_lane
    sget-object v4, Lcom/waze/config/ConfigValues;->CONFIG_VALUE_WAZE_MAP_ENABLE_IMMERSIVE_ZOOM:Lcom/waze/config/b;
    invoke-virtual {p0, v4, v3}, Lcom/waze/ConfigManager;->p(Lcom/waze/config/b;Z)V

    # --- 10. Lane Guidance (incl. Straight-Ahead Hints) ---
    :f_lane
    const-string v2, "mod_lane_guidance"
    invoke-interface {v1, v2, v5}, Landroid/content/SharedPreferences;->getBoolean(Ljava/lang/String;Z)Z
    move-result v3
    if-eqz v3, :f_brief
    sget-object v4, Lcom/waze/config/ConfigValues;->CONFIG_VALUE_LANE_GUIDANCE_ENABLED:Lcom/waze/config/b;
    invoke-virtual {p0, v4, v3}, Lcom/waze/ConfigManager;->p(Lcom/waze/config/b;Z)V
    sget-object v4, Lcom/waze/config/ConfigValues;->CONFIG_VALUE_LANE_GUIDANCE_USER_ENABLED:Lcom/waze/config/b;
    invoke-virtual {p0, v4, v3}, Lcom/waze/ConfigManager;->p(Lcom/waze/config/b;Z)V
    sget-object v4, Lcom/waze/config/ConfigValues;->CONFIG_VALUE_LANE_GUIDANCE_CONTINUE_STRAIGHT_ENABLED:Lcom/waze/config/b;
    invoke-virtual {p0, v4, v3}, Lcom/waze/ConfigManager;->p(Lcom/waze/config/b;Z)V
    sget-object v4, Lcom/waze/config/ConfigValues;->CONFIG_VALUE_LANE_GUIDANCE_TTS_ENABLED:Lcom/waze/config/b;
    invoke-virtual {p0, v4, v3}, Lcom/waze/ConfigManager;->p(Lcom/waze/config/b;Z)V
    sget-object v4, Lcom/waze/config/ConfigValues;->CONFIG_VALUE_LANE_GUIDANCE_SHOW_INSTURCTION_ICON_WHEN_SHOWING_LANE_GUIDANCE_ON_ROUNDABOUTS:Lcom/waze/config/b;
    invoke-virtual {p0, v4, v3}, Lcom/waze/ConfigManager;->p(Lcom/waze/config/b;Z)V

    # --- 11. Brief Voice Guidance ---
    :f_brief
    const-string v2, "mod_brief_voice"
    invoke-interface {v1, v2, v5}, Landroid/content/SharedPreferences;->getBoolean(Ljava/lang/String;Z)Z
    move-result v3
    sget-object v4, Lcom/waze/config/ConfigValues;->CONFIG_VALUE_BRIEF_VOICE_GUIDANCE_MODE_ENABLED:Lcom/waze/config/b;
    invoke-virtual {p0, v4, v3}, Lcom/waze/ConfigManager;->p(Lcom/waze/config/b;Z)V
    if-eqz v3, :f_extra
    sget-object v4, Lcom/waze/config/ConfigValues;->CONFIG_VALUE_BRIEF_VOICE_GUIDANCE_MODE_FEATURE_ENABLED:Lcom/waze/config/b;
    invoke-virtual {p0, v4, v3}, Lcom/waze/ConfigManager;->p(Lcom/waze/config/b;Z)V

    # --- 12. Extra Map Info (Always Show Compass + Toll Prices) ---
    :f_extra
    const-string v2, "mod_extra_map_info"
    invoke-interface {v1, v2, v5}, Landroid/content/SharedPreferences;->getBoolean(Ljava/lang/String;Z)Z
    move-result v3
    if-eqz v3, :f_autozoom
    sget-object v4, Lcom/waze/config/ConfigValues;->CONFIG_VALUE_MAP_ICONS_SHOW_COMPASS:Lcom/waze/config/b;
    invoke-virtual {p0, v4, v3}, Lcom/waze/ConfigManager;->p(Lcom/waze/config/b;Z)V
    sget-object v4, Lcom/waze/config/ConfigValues;->CONFIG_VALUE_MAP_ICONS_COMPASS_AUTO_SHOW_DELTA_DEGREES:Lcom/waze/config/c;
    invoke-virtual {p0, v4, v5}, Lcom/waze/ConfigManager;->q(Lcom/waze/config/c;I)V
    sget-object v4, Lcom/waze/config/ConfigValues;->CONFIG_VALUE_ROUTING_SHOW_TOLL_PRICE:Lcom/waze/config/b;
    invoke-virtual {p0, v4, v3}, Lcom/waze/ConfigManager;->p(Lcom/waze/config/b;Z)V

    # --- 13. Lock Auto-Zoom ---
    :f_autozoom
    const-string v2, "mod_lock_auto_zoom"
    invoke-interface {v1, v2, v5}, Landroid/content/SharedPreferences;->getBoolean(Ljava/lang/String;Z)Z
    move-result v3
    if-eqz v3, :f_mood
    sget-object v4, Lcom/waze/config/ConfigValues;->CONFIG_VALUE_ROUTING_AUTO_ZOOM:Lcom/waze/config/d;
    const-string v2, "yes"
    invoke-virtual {p0, v4, v2}, Lcom/waze/ConfigManager;->s(Lcom/waze/config/d;Ljava/lang/String;)V

    # --- 14. Unlock Driver Moods & Keep Mood After Restart ---
    :f_mood
    const-string v2, "mod_unlock_keep_mood"
    invoke-interface {v1, v2, v5}, Landroid/content/SharedPreferences;->getBoolean(Ljava/lang/String;Z)Z
    move-result v3
    sget-object v4, Lcom/waze/config/ConfigValues;->CONFIG_VALUE_MOODS_BETA_ENABLED:Lcom/waze/config/b;
    invoke-virtual {p0, v4, v3}, Lcom/waze/ConfigManager;->p(Lcom/waze/config/b;Z)V
    if-eqz v3, :f_telem
    const-string v2, "mod_saved_mood"
    const-string v3, ""
    invoke-interface {v1, v2, v3}, Landroid/content/SharedPreferences;->getString(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;
    move-result-object v2
    sget-object v4, Lcom/waze/config/ConfigValues;->CONFIG_VALUE_USER_MOOD:Lcom/waze/config/d;
    if-eqz v2, :f_mood_cap
    invoke-virtual {v2}, Ljava/lang/String;->isEmpty()Z
    move-result v3
    if-nez v3, :f_mood_cap
    invoke-virtual {p0, v4, v2}, Lcom/waze/ConfigManager;->s(Lcom/waze/config/d;Ljava/lang/String;)V
    goto :f_telem
    :f_mood_cap
    invoke-virtual {p0, v4}, Lcom/waze/ConfigManager;->e(Lcom/waze/config/d;)Ljava/lang/String;
    move-result-object v2
    if-eqz v2, :f_telem
    invoke-virtual {v2}, Ljava/lang/String;->isEmpty()Z
    move-result v3
    if-nez v3, :f_telem
    invoke-interface {v1}, Landroid/content/SharedPreferences;->edit()Landroid/content/SharedPreferences$Editor;
    move-result-object v3
    const-string v4, "mod_saved_mood"
    invoke-interface {v3, v4, v2}, Landroid/content/SharedPreferences$Editor;->putString(Ljava/lang/String;Ljava/lang/String;)Landroid/content/SharedPreferences$Editor;
    move-result-object v3
    invoke-interface {v3}, Landroid/content/SharedPreferences$Editor;->apply()V

    # --- 15. No Telemetry & No Usage Stats ---
    :f_telem
    const-string v2, "mod_no_telemetry"
    invoke-interface {v1, v2, v5}, Landroid/content/SharedPreferences;->getBoolean(Ljava/lang/String;Z)Z
    move-result v3
    if-eqz v3, :f_alive
    sget-object v4, Lcom/waze/config/ConfigValues;->CONFIG_VALUE_ANALYTICS_FIREBASE_PERFORMANCE_ENABLED:Lcom/waze/config/b;
    invoke-virtual {p0, v4, v5}, Lcom/waze/ConfigManager;->p(Lcom/waze/config/b;Z)V
    sget-object v4, Lcom/waze/config/ConfigValues;->CONFIG_VALUE_ANALYTICS_FIREBASE_PERFORMANCE_SIMULATOR_ENABLED:Lcom/waze/config/b;
    invoke-virtual {p0, v4, v5}, Lcom/waze/ConfigManager;->p(Lcom/waze/config/b;Z)V
    sget-object v4, Lcom/waze/config/ConfigValues;->CONFIG_VALUE_ANALYTICS_PRIMES_PERFORMANCE_ENABLED:Lcom/waze/config/b;
    invoke-virtual {p0, v4, v5}, Lcom/waze/ConfigManager;->p(Lcom/waze/config/b;Z)V
    sget-object v4, Lcom/waze/config/ConfigValues;->CONFIG_VALUE_ANALYTICS_ANDROID_CPP_THREAD_RESPONSIVENESS_MONITORING:Lcom/waze/config/b;
    invoke-virtual {p0, v4, v5}, Lcom/waze/ConfigManager;->p(Lcom/waze/config/b;Z)V
    sget-object v4, Lcom/waze/config/ConfigValues;->CONFIG_VALUE_ANALYTICS_ANDROID_MAIN_THREAD_RESPONSIVENESS_MONITORING:Lcom/waze/config/b;
    invoke-virtual {p0, v4, v5}, Lcom/waze/ConfigManager;->p(Lcom/waze/config/b;Z)V
    sget-object v4, Lcom/waze/config/ConfigValues;->CONFIG_VALUE_ANDROID_AUTO_LOG_ON_GET_TEMPLATE_DELAY_TO_FIREBASE:Lcom/waze/config/b;
    invoke-virtual {p0, v4, v5}, Lcom/waze/ConfigManager;->p(Lcom/waze/config/b;Z)V
    sget-object v4, Lcom/waze/config/ConfigValues;->CONFIG_VALUE_MAP_PERFORMANCE_FRAME_RATE_MEASURE_ENABLED:Lcom/waze/config/b;
    invoke-virtual {p0, v4, v5}, Lcom/waze/ConfigManager;->p(Lcom/waze/config/b;Z)V
    sget-object v4, Lcom/waze/config/ConfigValues;->CONFIG_VALUE_CONFIG_REPORT_PREFERENCES_STAT_ENABLED:Lcom/waze/config/b;
    invoke-virtual {p0, v4, v5}, Lcom/waze/ConfigManager;->p(Lcom/waze/config/b;Z)V

    # --- 16. Keep Waze Alive in Background ---
    :f_alive
    const-string v2, "mod_keep_alive"
    invoke-interface {v1, v2, v5}, Landroid/content/SharedPreferences;->getBoolean(Ljava/lang/String;Z)Z
    move-result v3
    if-eqz v3, :f_done
    sget-object v4, Lcom/waze/config/ConfigValues;->CONFIG_VALUE_AAP_SHUTDOWN_DEFERRING_ENABLED:Lcom/waze/config/b;
    invoke-virtual {p0, v4, v3}, Lcom/waze/ConfigManager;->p(Lcom/waze/config/b;Z)V
    sget-object v4, Lcom/waze/config/ConfigValues;->CONFIG_VALUE_AAP_SHUTDOWN_DELAY_ON_MAIN_SERVICE_DESTROY_MS:Lcom/waze/config/c;
    const v2, 0x1b7740
    invoke-virtual {p0, v4, v2}, Lcom/waze/ConfigManager;->q(Lcom/waze/config/c;I)V
    sget-object v4, Lcom/waze/config/ConfigValues;->CONFIG_VALUE_AAOS_SHUTDOWN_ENABLED:Lcom/waze/config/b;
    invoke-virtual {p0, v4, v5}, Lcom/waze/ConfigManager;->p(Lcom/waze/config/b;Z)V
    sget-object v4, Lcom/waze/config/ConfigValues;->CONFIG_VALUE_CAR_LIB_INSTRUMENT_CLUSTER_KEEP_APP_IN_FOREGROUND_ENABLED:Lcom/waze/config/b;
    invoke-virtual {p0, v4, v3}, Lcom/waze/ConfigManager;->p(Lcom/waze/config/b;Z)V
    :f_done
    :try_end_0
    .catch Ljava/lang/Throwable; {:try_start_0 .. :try_end_0} :catch_0
    :catch_0
    return-void
.end method

.method public static reapply()V
    .locals 1
    sget-object v0, Lcom/waze/mod/ModConfigHelper;->appContext:Landroid/content/Context;
    if-eqz v0, :cond_cm
    invoke-static {v0}, Lcom/waze/mod/ModConfigHelper;->refreshVolatileFlags(Landroid/content/Context;)V
    :cond_cm
    sget-object v0, Lcom/waze/mod/ModConfigHelper;->lastManager:Lcom/waze/ConfigManager;
    if-eqz v0, :cond_done
    invoke-static {v0}, Lcom/waze/mod/ModConfigHelper;->apply(Lcom/waze/ConfigManager;)V
    invoke-static {}, Lcom/waze/mod/StopSignManager;->forceRefresh()V
    :cond_done
    return-void
.end method

.method private static seedFloat(Landroid/content/SharedPreferences;Landroid/content/SharedPreferences$Editor;Ljava/lang/String;F)Z
    .locals 1
    invoke-interface {p0, p2}, Landroid/content/SharedPreferences;->contains(Ljava/lang/String;)Z
    move-result v0
    if-nez v0, :ex
    invoke-interface {p1, p2, p3}, Landroid/content/SharedPreferences$Editor;->putFloat(Ljava/lang/String;F)Landroid/content/SharedPreferences$Editor;
    const/4 v0, 0x1
    return v0
    :ex
    const/4 v0, 0x0
    return v0
.end method

.method public static applySplashTheme(Landroid/app/Activity;)V
    .locals 4
    :try_start_0
    const-string v0, "waze_mod_prefs"
    const/4 v1, 0x0
    invoke-virtual {p0, v0, v1}, Landroid/app/Activity;->getSharedPreferences(Ljava/lang/String;I)Landroid/content/SharedPreferences;
    move-result-object v0
    const-string v1, "mod_oled_splash"
    const/4 v2, 0x1
    invoke-interface {v0, v1, v2}, Landroid/content/SharedPreferences;->getBoolean(Ljava/lang/String;Z)Z
    move-result v0
    if-eqz v0, :stock_col
    const/high16 v1, -0x1000000
    goto :set_col
    :stock_col
    const v1, -0xcc3301
    :set_col
    invoke-virtual {p0}, Landroid/app/Activity;->getWindow()Landroid/view/Window;
    move-result-object v2
    new-instance v3, Landroid/graphics/drawable/ColorDrawable;
    invoke-direct {v3, v1}, Landroid/graphics/drawable/ColorDrawable;-><init>(I)V
    invoke-virtual {v2, v3}, Landroid/view/Window;->setBackgroundDrawable(Landroid/graphics/drawable/Drawable;)V
    invoke-virtual {v2, v1}, Landroid/view/Window;->setStatusBarColor(I)V
    invoke-virtual {v2, v1}, Landroid/view/Window;->setNavigationBarColor(I)V
    :try_end_0
    .catch Ljava/lang/Throwable; {:try_start_0 .. :try_end_0} :catch_0
    :catch_0
    return-void
.end method

.method public static tintSplashView(Landroid/view/View;)V
    .locals 3
    :try_start_0
    if-nez p0, :go
    return-void
    :go
    invoke-virtual {p0}, Landroid/view/View;->getContext()Landroid/content/Context;
    move-result-object v0
    const-string v1, "waze_mod_prefs"
    const/4 v2, 0x0
    invoke-virtual {v0, v1, v2}, Landroid/content/Context;->getSharedPreferences(Ljava/lang/String;I)Landroid/content/SharedPreferences;
    move-result-object v0
    const-string v1, "mod_oled_splash"
    const/4 v2, 0x1
    invoke-interface {v0, v1, v2}, Landroid/content/SharedPreferences;->getBoolean(Ljava/lang/String;Z)Z
    move-result v0
    if-eqz v0, :stock_c
    const/high16 v1, -0x1000000
    goto :set_c
    :stock_c
    const v1, -0xcc3301
    :set_c
    invoke-virtual {p0, v1}, Landroid/view/View;->setBackgroundColor(I)V
    :try_end_0
    .catch Ljava/lang/Throwable; {:try_start_0 .. :try_end_0} :catch_0
    :catch_0
    return-void
.end method

.method private static patchLuaFile(Ljava/io/File;Ljava/lang/String;Ljava/lang/String;)V
    .locals 5
    :try_start_0
    new-instance v0, Ljava/io/FileInputStream;
    invoke-direct {v0, p0}, Ljava/io/FileInputStream;-><init>(Ljava/io/File;)V
    invoke-virtual {p0}, Ljava/io/File;->length()J
    move-result-wide v1
    long-to-int v1, v1
    new-array v1, v1, [B
    invoke-virtual {v0, v1}, Ljava/io/FileInputStream;->read([B)I
    invoke-virtual {v0}, Ljava/io/FileInputStream;->close()V
    new-instance v0, Ljava/lang/String;
    const-string v2, "UTF-8"
    invoke-direct {v0, v1, v2}, Ljava/lang/String;-><init>([BLjava/lang/String;)V
    invoke-virtual {v0, p1}, Ljava/lang/String;->contains(Ljava/lang/CharSequence;)Z
    move-result v3
    if-eqz v3, :done
    invoke-virtual {v0, p1, p2}, Ljava/lang/String;->replace(Ljava/lang/CharSequence;Ljava/lang/CharSequence;)Ljava/lang/String;
    move-result-object v0
    new-instance v3, Ljava/io/FileOutputStream;
    invoke-direct {v3, p0}, Ljava/io/FileOutputStream;-><init>(Ljava/io/File;)V
    invoke-virtual {v0, v2}, Ljava/lang/String;->getBytes(Ljava/lang/String;)[B
    move-result-object v4
    invoke-virtual {v3, v4}, Ljava/io/FileOutputStream;->write([B)V
    invoke-virtual {v3}, Ljava/io/FileOutputStream;->close()V
    :done
    :try_end_0
    .catch Ljava/lang/Throwable; {:try_start_0 .. :try_end_0} :catch_0
    :catch_0
    return-void
.end method

.method private static patchLuaDir(Ljava/io/File;Ljava/lang/String;Ljava/lang/String;)V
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
    if-eqz v4, :chk_file
    invoke-static {v3, p1, p2}, Lcom/waze/mod/ModConfigHelper;->patchLuaDir(Ljava/io/File;Ljava/lang/String;Ljava/lang/String;)V
    goto :next
    :chk_file
    invoke-virtual {v3}, Ljava/io/File;->getName()Ljava/lang/String;
    move-result-object v4
    const-string v5, "skin_values.night.lua"
    invoke-virtual {v4, v5}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z
    move-result v4
    if-eqz v4, :next
    invoke-static {v3, p1, p2}, Lcom/waze/mod/ModConfigHelper;->patchLuaFile(Ljava/io/File;Ljava/lang/String;Ljava/lang/String;)V
    :next
    add-int/lit8 v2, v2, 0x1
    goto :loop
    :done
    return-void
.end method

.method public static applyOledSkin(Landroid/content/Context;Z)V
    .locals 4
    :try_start_0
    if-eqz p1, :stock_skin
    const-string v0, "map_background = rgb(0x272E3A)"
    const-string v1, "map_background = rgb(0x000000)"
    goto :do_patch
    :stock_skin
    const-string v0, "map_background = rgb(0x000000)"
    const-string v1, "map_background = rgb(0x272E3A)"
    :do_patch
    invoke-virtual {p0}, Landroid/content/Context;->getApplicationInfo()Landroid/content/pm/ApplicationInfo;
    move-result-object v2
    iget-object v2, v2, Landroid/content/pm/ApplicationInfo;->dataDir:Ljava/lang/String;
    new-instance v3, Ljava/io/File;
    const-string p1, "waze/skins"
    invoke-direct {v3, v2, p1}, Ljava/io/File;-><init>(Ljava/lang/String;Ljava/lang/String;)V
    invoke-static {v3, v0, v1}, Lcom/waze/mod/ModConfigHelper;->patchLuaDir(Ljava/io/File;Ljava/lang/String;Ljava/lang/String;)V
    new-instance v3, Ljava/io/File;
    invoke-virtual {p0}, Landroid/content/Context;->getFilesDir()Ljava/io/File;
    move-result-object p0
    const-string p1, "waze/skins"
    invoke-direct {v3, p0, p1}, Ljava/io/File;-><init>(Ljava/io/File;Ljava/lang/String;)V
    invoke-static {v3, v0, v1}, Lcom/waze/mod/ModConfigHelper;->patchLuaDir(Ljava/io/File;Ljava/lang/String;Ljava/lang/String;)V
    :try_end_0
    .catch Ljava/lang/Throwable; {:try_start_0 .. :try_end_0} :catch_0
    :catch_0
    return-void
.end method