# Waze Mod (Android Client Enhancements)

A client-side mod for Waze 5.30+ (Android / Android Auto) introducing native offline OpenStreetMap (OSM) road feature injection, in-app configuration management, custom alert distances, 120 Hz support, a real-time OpenGL FPS counter, and voice pack previews.

---

## Features

### 1. 1-Tap Waze Mod Menu
* Directly integrated at the top of the main Settings screen.
* Cleanly categorized with native section headers and dividers on a single scrollable page.

### 2. OSM Road Features Pack (Offline SQLite Injection)
* OSM Stop Signs: Renders UK highway=stop junctions with a ±35° forward bearing cone filter, 0.005 zoom cutoff (auto-hides on zoom out), and an approach chime (ping2.mp3).
* OSM Bus Gates & Traps: Mapped from OpenStreetMap to warn before bus-only restrictions.
* OSM Zebra Crossings: Pedestrian crossing markers.
* OSM Side-Road Speed Bumps: Unmarked traffic calming cushions/tables.
* OSM Mini-Roundabouts: Roundabout navigation markers.
* All new OSM layers default to OFF with individual live toggles.

### 3. Alerts & Speed Management
* Live Alert Distances: 10 configurable warning ranges (Police, Cameras on motorways/highways/streets, Heavy Traffic, Accidents, Hazards, Android Auto Heads-up) editable in-app and applied live without server resets.
* Camera Chime Below Limit: Triggers speed camera audio alerts even when driving below the posted limit.
* Speed Limits: Permanent speed limit sign visibility, limit drop warnings, and incorrect limit reporting.
* Always Show Speedometer: Visible down to 0 mph.

### 4. Performance & Display
* High Refresh Rate (120 Hz): Uncaps Waze's com.waze.bs.a 30/60 FPS frame limiter for smooth scrolling on 120 Hz displays.
* Live OpenGL FPS Counter: Real frame rate badge hooked directly to the render thread.
* OLED Pure Black Theme: #000000 AMOLED night map skin & dark launch screen.

### 5. Voice Previewer
* Integrated browser inside Waze Mod grouping all installed and custom community voice packs by pack name.
* Browse any voice pack to preview all audio clips (StartDrive, Arrive, Police, etc.) without changing your active voice.
* Includes a Built-in Chimes folder to audition stock Waze sound assets.

### 6. Shared Prefs Explorer
* Live in-app inspector for all app XML preferences.
* Sensitive files (auth, tokens, API keys) are safely locked into a System & SDK (Read-Only) folder.
* Inline search bar with instant filtering across all 1,911 feature flags.

---

## Repository Structure

    assets/
      └── icons/                # 4x supersampled Waze-style PNG pins (@1x/@2x/@3x)
    docs/                       # Bytecode hook specifications & method signatures
    scripts/                    # PowerShell build, sign, and patch automation
    src/
      └── smali/com/waze/mod/   # Mod runtime classes
    tools/                      # Python scripts for Overpass API OSM extraction
    .gitignore                  # Security filter preventing credential leaks

---

---

## Bytecode Modifications & Diffs (vs Official Waze 5.30)

Summary of changes across **16 stock files** (`+221` lines added, `-17` lines removed):

| Modified File | Changes | Description |
|---|---|---|
| ` apktool.yml ` | `+3 / -1` | Version code bump & doNotCompress rules for db and mp3 |
| ` assets/res/skins/default/experiment/skin_values.night.lua ` | `+1 / -1` | OLED pure black night map background theme (experiment) |
| ` assets/res/skins/default/skin_values.night.lua ` | `+1 / -1` | OLED pure black night map background theme |
| ` res/drawable/splash_logo.xml ` | `+1 / -1` | OLED dark splash logo window background |
| ` smali_classes5/com/waze/ConfigManager.smali ` | `+151 / -0` | Alert distances, speed camera unblurring & overrides hook |
| ` smali_classes5/com/waze/LaunchActivity.smali ` | `+4 / -0` | Configurable pure black OLED launch screen hook |
| ` smali_classes5/com/waze/mobile/WazeMobileApplication.smali ` | `+3 / -0` | App startup hooks for StopSignManager, ModConfigHelper & FpsOverlay |
| ` smali_classes6/com/waze/bs/a.smali ` | `+12 / -1` | 120 Hz high refresh rate limiter bypass & live OpenGL frame callback |
| ` smali_classes6/com/waze/cp/a/b.smali ` | `+2 / -0` | Live GPS location update listener hook |
| ` smali_classes6/com/waze/jni/protos/AdvilRequest.smali ` | `+5 / -8` | Ad server URL stub (returns blank string) |
| ` smali_classes6/com/waze/map/fp.smali ` | `+2 / -0` | MapContent protobuf injection before native map serialization |
| ` smali_classes6/com/waze/resume_drive/ResumeDriveNativeManager.smali ` | `+5 / -0` | Disable resume drive prompt hook |
| ` smali_classes7/com/waze/settings/ag.smali ` | `+1 / -0` | Stock Waze modification |
| ` smali_classes7/com/waze/settings/gf.smali ` | `+15 / -4` | Waze Mod entry point at top of settings_main menu |
| ` smali_classes7/com/waze/stats/MetricsReporterNativeManager.smali ` | `+5 / -0` | No-telemetry metrics reporting kill switch |
| ` smali_classes7/com/waze/stats/StatsReporterNativeManager.smali ` | `+10 / -0` | No-telemetry analytics reporting kill switch |

### Detailed File Diffs

<details>
<summary><b><code>apktool.yml</code></b> (<code>+3 / -1</code>)</summary>

```diff
--- a/apktool.yml
+++ b/apktool.yml
@@ -7,13 +7,15 @@
   minSdkVersion: 32
   targetSdkVersion: 37
 versionInfo:
-  versionCode: 1030761
+  versionCode: 1990000009
   versionName: 5.30.0.0
 resourcesInfo:
   packageId: 127
   sparseEntries: true
 doNotCompress:
 - arsc
+- db
+- mp3
 - png
 - so
 - wav
```

</details>

<details>
<summary><b><code>assets/res/skins/default/experiment/skin_values.night.lua</code></b> (<code>+1 / -1</code>)</summary>

```diff
--- a/assets/res/skins/default/experiment/skin_values.night.lua
+++ b/assets/res/skins/default/experiment/skin_values.night.lua
@@ -22,7 +22,7 @@
 	white = rgb(0xFFFFFF),
 	red = rgb(0xFF0000),
 
-	map_background = rgb(0x272E3A),
+	map_background = rgb(0x000000),
 	map_missing = rgb(0x60666c),
 
 	labels = rgb(0xCADADC),
```

</details>

<details>
<summary><b><code>assets/res/skins/default/skin_values.night.lua</code></b> (<code>+1 / -1</code>)</summary>

```diff
--- a/assets/res/skins/default/skin_values.night.lua
+++ b/assets/res/skins/default/skin_values.night.lua
@@ -22,7 +22,7 @@
 	white = rgb(0xFFFFFF),
 	red = rgb(0xFF0000),
 
-	map_background = rgb(0x272E3A),
+	map_background = rgb(0x000000),
 	map_missing = rgb(0x60666c),
 
 	labels = rgb(0xCADADC),
```

</details>

<details>
<summary><b><code>res/drawable/splash_logo.xml</code></b> (<code>+1 / -1</code>)</summary>

```diff
--- a/res/drawable/splash_logo.xml
+++ b/res/drawable/splash_logo.xml
@@ -1,6 +1,6 @@
 <?xml version="1.0" encoding="utf-8"?>
 <layer-list
   xmlns:android="http://schemas.android.com/apk/res/android">
-    <item android:drawable="@color/brand_waze" />
+    <item android:drawable="@android:color/black" />
     <item android:gravity="center" android:height="288.0dp" android:width="288.0dp" android:drawable="@drawable/launch_icon_foreground" />
 </layer-list>
```

</details>

<details>
<summary><b><code>smali_classes5/com/waze/ConfigManager.smali</code></b> (<code>+151 / -0</code>)</summary>

```diff
--- a/smali_classes5/com/waze/ConfigManager.smali
+++ b/smali_classes5/com/waze/ConfigManager.smali
@@ -1017,6 +1017,8 @@
     .line 1
     invoke-direct {p0}, Lcom/waze/ConfigManager;->initNativeLayerNTV()V
 
+    invoke-direct {p0}, Lcom/waze/ConfigManager;->applyModOverrides()V
+
     .line 2
     .line 3
     .line 4
@@ -1139,6 +1141,8 @@
 
     .line 46
     :cond_0
+    invoke-direct {p0}, Lcom/waze/ConfigManager;->applyModOverrides()V
+
     return-void
 
     .line 47
@@ -1953,3 +1957,150 @@
     .line 47
     goto :goto_0
 .end method
+
+.method private applyModOverrides()V
+    .locals 2
+
+    # --- Alert Distances (meters) ---
+    sget-object v0, Lcom/waze/config/ConfigValues;->CONFIG_VALUE_ALERTS_HEAVY_TRAFFIC_ALERT_DISTANCE_METERS:Lcom/waze/config/c;
+    const/16 v1, 0xbb8
+    invoke-virtual {p0, v0, v1}, Lcom/waze/ConfigManager;->q(Lcom/waze/config/c;I)V
+
+    sget-object v0, Lcom/waze/config/ConfigValues;->CONFIG_VALUE_ALERTS_ACCIDENT_ALERT_DISTANCE_METERS:Lcom/waze/config/c;
+    const/16 v1, 0x7d0
+    invoke-virtual {p0, v0, v1}, Lcom/waze/ConfigManager;->q(Lcom/waze/config/c;I)V
+
+    sget-object v0, Lcom/waze/config/ConfigValues;->CONFIG_VALUE_ALERTS_ENFORCEMENT_ALERTS_DISTANCE_FREEWAY:Lcom/waze/config/c;
+    const/16 v1, 0x7d0
+    invoke-virtual {p0, v0, v1}, Lcom/waze/ConfigManager;->q(Lcom/waze/config/c;I)V
+
+    sget-object v0, Lcom/waze/config/ConfigValues;->CONFIG_VALUE_ALERTS_ENFORCEMENT_ALERTS_DISTANCE_HIGHWAY:Lcom/waze/config/c;
+    const/16 v1, 0x5dc
+    invoke-virtual {p0, v0, v1}, Lcom/waze/ConfigManager;->q(Lcom/waze/config/c;I)V
+
+    sget-object v0, Lcom/waze/config/ConfigValues;->CONFIG_VALUE_ALERTS_POLICE_ALERT_DISTANCE_METERS:Lcom/waze/config/c;
+    const/16 v1, 0x5dc
+    invoke-virtual {p0, v0, v1}, Lcom/waze/ConfigManager;->q(Lcom/waze/config/c;I)V
+
+    sget-object v0, Lcom/waze/config/ConfigValues;->CONFIG_VALUE_ALERTS_ENFORCEMENT_ALERTS_DISTANCE_STREETS:Lcom/waze/config/c;
+    const/16 v1, 0x3e8
+    invoke-virtual {p0, v0, v1}, Lcom/waze/ConfigManager;->q(Lcom/waze/config/c;I)V
+
+    sget-object v0, Lcom/waze/config/ConfigValues;->CONFIG_VALUE_ALERTS_HAZARD_ALERT_DISTANCE_METERS:Lcom/waze/config/c;
+    const/16 v1, 0x1f4
+    invoke-virtual {p0, v0, v1}, Lcom/waze/ConfigManager;->q(Lcom/waze/config/c;I)V
+
+    # --- Android Auto Heads-Up Distances (meters) ---
+    sget-object v0, Lcom/waze/config/ConfigValues;->CONFIG_VALUE_ANDROID_AUTO_HEADS_UP_DISTANCE_FREEWAY:Lcom/waze/config/c;
+    const/16 v1, 0x7d0
+    invoke-virtual {p0, v0, v1}, Lcom/waze/ConfigManager;->q(Lcom/waze/config/c;I)V
+
+    sget-object v0, Lcom/waze/config/ConfigValues;->CONFIG_VALUE_ANDROID_AUTO_HEADS_UP_DISTANCE_NORMAL:Lcom/waze/config/c;
+    const/16 v1, 0x320
+    invoke-virtual {p0, v0, v1}, Lcom/waze/ConfigManager;->q(Lcom/waze/config/c;I)V
+
+    # --- Decensor Cameras & Enable All Camera Types ---
+    const/4 v1, 0x0
+    sget-object v0, Lcom/waze/config/ConfigValues;->CONFIG_VALUE_DANGER_ZONE_ENABLED:Lcom/waze/config/b;
+    invoke-virtual {p0, v0, v1}, Lcom/waze/ConfigManager;->p(Lcom/waze/config/b;Z)V
+
+    sget-object v0, Lcom/waze/config/ConfigValues;->CONFIG_VALUE_DANGER_ZONE_ALERTS_ENABLED:Lcom/waze/config/b;
+    invoke-virtual {p0, v0, v1}, Lcom/waze/ConfigManager;->p(Lcom/waze/config/b;Z)V
+
+    const/4 v1, 0x1
+    sget-object v0, Lcom/waze/config/ConfigValues;->CONFIG_VALUE_MAP_SHOW_SPEED_CAMS:Lcom/waze/config/b;
+    invoke-virtual {p0, v0, v1}, Lcom/waze/ConfigManager;->p(Lcom/waze/config/b;Z)V
+
+    sget-object v0, Lcom/waze/config/ConfigValues;->CONFIG_VALUE_MAP_SHOW_RED_LIGHT_CAMERAS:Lcom/waze/config/b;
+    invoke-virtual {p0, v0, v1}, Lcom/waze/ConfigManager;->p(Lcom/waze/config/b;Z)V
+
+    sget-object v0, Lcom/waze/config/ConfigValues;->CONFIG_VALUE_MAP_SHOW_SPEED_AND_RED_LIGHT_CAMERAS:Lcom/waze/config/b;
+    invoke-virtual {p0, v0, v1}, Lcom/waze/ConfigManager;->p(Lcom/waze/config/b;Z)V
+
+    sget-object v0, Lcom/waze/config/ConfigValues;->CONFIG_VALUE_MAP_SHOW_BUS_LANE_CAMERAS:Lcom/waze/config/b;
+    invoke-virtual {p0, v0, v1}, Lcom/waze/ConfigManager;->p(Lcom/waze/config/b;Z)V
+
+    sget-object v0, Lcom/waze/config/ConfigValues;->CONFIG_VALUE_MAP_SHOW_CARPOOL_LANE_CAMERAS:Lcom/waze/config/b;
+    invoke-virtual {p0, v0, v1}, Lcom/waze/ConfigManager;->p(Lcom/waze/config/b;Z)V
+
+    sget-object v0, Lcom/waze/config/ConfigValues;->CONFIG_VALUE_MAP_SHOW_HOV_LANE_CAMERAS:Lcom/waze/config/b;
+    invoke-virtual {p0, v0, v1}, Lcom/waze/ConfigManager;->p(Lcom/waze/config/b;Z)V
+
+    sget-object v0, Lcom/waze/config/ConfigValues;->CONFIG_VALUE_MAP_SHOW_STOP_SIGN_CAMERAS:Lcom/waze/config/b;
+    invoke-virtual {p0, v0, v1}, Lcom/waze/ConfigManager;->p(Lcom/waze/config/b;Z)V
+
+    sget-object v0, Lcom/waze/config/ConfigValues;->CONFIG_VALUE_MAP_SHOW_MOBILE_PHONE_CAMERAS:Lcom/waze/config/b;
+    invoke-virtual {p0, v0, v1}, Lcom/waze/ConfigManager;->p(Lcom/waze/config/b;Z)V
+
+    sget-object v0, Lcom/waze/config/ConfigValues;->CONFIG_VALUE_MAP_SHOW_SEATBELT_CAMERAS:Lcom/waze/config/b;
+    invoke-virtual {p0, v0, v1}, Lcom/waze/ConfigManager;->p(Lcom/waze/config/b;Z)V
+
+    sget-object v0, Lcom/waze/config/ConfigValues;->CONFIG_VALUE_MAP_SHOW_NOISE_CAMERAS:Lcom/waze/config/b;
+    invoke-virtual {p0, v0, v1}, Lcom/waze/ConfigManager;->p(Lcom/waze/config/b;Z)V
+
+    sget-object v0, Lcom/waze/config/ConfigValues;->CONFIG_VALUE_MAP_SHOW_SAFE_DISTANCE_CAMERAS:Lcom/waze/config/b;
+    invoke-virtual {p0, v0, v1}, Lcom/waze/ConfigManager;->p(Lcom/waze/config/b;Z)V
+
+    sget-object v0, Lcom/waze/config/ConfigValues;->CONFIG_VALUE_NOTIFICATIONS_ON_ROUTE_SPEED_CAMERAS:Lcom/waze/config/b;
+    invoke-virtual {p0, v0, v1}, Lcom/waze/ConfigManager;->p(Lcom/waze/config/b;Z)V
+
+    sget-object v0, Lcom/waze/config/ConfigValues;->CONFIG_VALUE_NOTIFICATIONS_ON_ROUTE_RED_LIGHT_CAMERAS:Lcom/waze/config/b;
+    invoke-virtual {p0, v0, v1}, Lcom/waze/ConfigManager;->p(Lcom/waze/config/b;Z)V
+
+    sget-object v0, Lcom/waze/config/ConfigValues;->CONFIG_VALUE_NOTIFICATIONS_ON_ROUTE_SPEED_AND_RED_LIGHT_CAMERAS:Lcom/waze/config/b;
+    invoke-virtual {p0, v0, v1}, Lcom/waze/ConfigManager;->p(Lcom/waze/config/b;Z)V
+
+    sget-object v0, Lcom/waze/config/ConfigValues;->CONFIG_VALUE_NOTIFICATIONS_ON_ROUTE_BUS_LANE_CAMERAS:Lcom/waze/config/b;
+    invoke-virtual {p0, v0, v1}, Lcom/waze/ConfigManager;->p(Lcom/waze/config/b;Z)V
+
+    sget-object v0, Lcom/waze/config/ConfigValues;->CONFIG_VALUE_NOTIFICATIONS_ON_ROUTE_CARPOOL_LANE_CAMERAS:Lcom/waze/config/b;
+    invoke-virtual {p0, v0, v1}, Lcom/waze/ConfigManager;->p(Lcom/waze/config/b;Z)V
+
+    sget-object v0, Lcom/waze/config/ConfigValues;->CONFIG_VALUE_NOTIFICATIONS_ON_ROUTE_HOV_LANE_CAMERAS:Lcom/waze/config/b;
+    invoke-virtual {p0, v0, v1}, Lcom/waze/ConfigManager;->p(Lcom/waze/config/b;Z)V
+
+    sget-object v0, Lcom/waze/config/ConfigValues;->CONFIG_VALUE_NOTIFICATIONS_ON_ROUTE_STOP_SIGN_CAMERAS:Lcom/waze/config/b;
+    invoke-virtual {p0, v0, v1}, Lcom/waze/ConfigManager;->p(Lcom/waze/config/b;Z)V
+
+    sget-object v0, Lcom/waze/config/ConfigValues;->CONFIG_VALUE_NOTIFICATIONS_ON_ROUTE_MOBILE_PHONE_CAMERAS:Lcom/waze/config/b;
+    invoke-virtual {p0, v0, v1}, Lcom/waze/ConfigManager;->p(Lcom/waze/config/b;Z)V
+
+    sget-object v0, Lcom/waze/config/ConfigValues;->CONFIG_VALUE_NOTIFICATIONS_ON_ROUTE_SEATBELT_CAMERAS:Lcom/waze/config/b;
+    invoke-virtual {p0, v0, v1}, Lcom/waze/ConfigManager;->p(Lcom/waze/config/b;Z)V
+
+    sget-object v0, Lcom/waze/config/ConfigValues;->CONFIG_VALUE_NOTIFICATIONS_ON_ROUTE_NOISE_CAMERAS:Lcom/waze/config/b;
+    invoke-virtual {p0, v0, v1}, Lcom/waze/ConfigManager;->p(Lcom/waze/config/b;Z)V
+
+    sget-object v0, Lcom/waze/config/ConfigValues;->CONFIG_VALUE_NOTIFICATIONS_ON_ROUTE_SAFE_DISTANCE_CAMERAS:Lcom/waze/config/b;
+    invoke-virtual {p0, v0, v1}, Lcom/waze/ConfigManager;->p(Lcom/waze/config/b;Z)V
+
+    # --- Average Speed Camera Zone Tracker ---
+    sget-object v0, Lcom/waze/config/ConfigValues;->CONFIG_VALUE_AVERAGE_SPEED_CAMERA_FEATURE_ENABLED:Lcom/waze/config/b;
+    invoke-virtual {p0, v0, v1}, Lcom/waze/ConfigManager;->p(Lcom/waze/config/b;Z)V
+
+    sget-object v0, Lcom/waze/config/ConfigValues;->CONFIG_VALUE_AVERAGE_SPEED_CAMERA_RECOMMENDED_SPEED_ENABLED:Lcom/waze/config/b;
+    invoke-virtual {p0, v0, v1}, Lcom/waze/ConfigManager;->p(Lcom/waze/config/b;Z)V
+
+    sget-object v0, Lcom/waze/config/ConfigValues;->CONFIG_VALUE_AVERAGE_SPEED_CAMERA_SPEEDOMETER_ENABLED:Lcom/waze/config/b;
+    invoke-virtual {p0, v0, v1}, Lcom/waze/ConfigManager;->p(Lcom/waze/config/b;Z)V
+
+    # --- Ads, Popups, Banners & Zoom ---
+    sget-object v0, Lcom/waze/config/ConfigValues;->CONFIG_VALUE_BEACONS_POPUP_DISABLED:Lcom/waze/config/b;
+    invoke-virtual {p0, v0, v1}, Lcom/waze/ConfigManager;->p(Lcom/waze/config/b;Z)V
+
+    sget-object v0, Lcom/waze/config/ConfigValues;->CONFIG_VALUE_MAP_ICONS_SHOW_ZOOM_BUTTON:Lcom/waze/config/b;
+    invoke-virtual {p0, v0, v1}, Lcom/waze/ConfigManager;->p(Lcom/waze/config/b;Z)V
+
+    const/4 v1, 0x0
+    sget-object v0, Lcom/waze/config/ConfigValues;->CONFIG_VALUE_AD_EVENTS_FEATURE_ENABLED:Lcom/waze/config/b;
+    invoke-virtual {p0, v0, v1}, Lcom/waze/ConfigManager;->p(Lcom/waze/config/b;Z)V
+
+    sget-object v0, Lcom/waze/config/ConfigValues;->CONFIG_VALUE_ADS_ALLOW_PROFILE_TARGETING:Lcom/waze/config/b;
+    invoke-virtual {p0, v0, v1}, Lcom/waze/ConfigManager;->p(Lcom/waze/config/b;Z)V
+
+    sget-object v0, Lcom/waze/config/ConfigValues;->CONFIG_VALUE_DESTINATION_REPORTING_ACTIVATION_DISTANCE_METERS:Lcom/waze/config/c;
+    invoke-virtual {p0, v0, v1}, Lcom/waze/ConfigManager;->q(Lcom/waze/config/c;I)V
+    invoke-static {p0}, Lcom/waze/mod/ModConfigHelper;->apply(Lcom/waze/ConfigManager;)V
+
+    return-void
+.end method
```

</details>

<details>
<summary><b><code>smali_classes5/com/waze/LaunchActivity.smali</code></b> (<code>+4 / -0</code>)</summary>

```diff
--- a/smali_classes5/com/waze/LaunchActivity.smali
+++ b/smali_classes5/com/waze/LaunchActivity.smali
@@ -53,6 +53,8 @@
     .line 12
     .line 13
     iput-object p2, p0, Lcom/waze/LaunchActivity;->g:Landroid/window/SplashScreenView;
+
+    invoke-static {p2}, Lcom/waze/mod/ModConfigHelper;->tintSplashView(Landroid/view/View;)V
 
     .line 14
     .line 15
@@ -461,6 +463,8 @@
 .method public final onCreate(Landroid/os/Bundle;)V
     .locals 6
 
+    invoke-static {p0}, Lcom/waze/mod/ModConfigHelper;->applySplashTheme(Landroid/app/Activity;)V
+
     .line 1
     invoke-virtual {p0}, Lcom/waze/LaunchActivity;->getWindow()Landroid/view/Window;
```

</details>

<details>
<summary><b><code>smali_classes5/com/waze/mobile/WazeMobileApplication.smali</code></b> (<code>+3 / -0</code>)</summary>

```diff
--- a/smali_classes5/com/waze/mobile/WazeMobileApplication.smali
+++ b/smali_classes5/com/waze/mobile/WazeMobileApplication.smali
@@ -81,6 +81,9 @@
     .line 28
     .line 29
     invoke-super {p0}, Lcom/waze/ll;->onCreate()V
+    invoke-static {p0}, Lcom/waze/mod/StopSignManager;->init(Landroid/content/Context;)V
+    invoke-static {p0}, Lcom/waze/mod/ModConfigHelper;->init(Landroid/content/Context;)V
+    invoke-static {p0}, Lcom/waze/mod/FpsOverlay;->register(Landroid/app/Application;)V
 
     .line 30
     .line 31
```

</details>

<details>
<summary><b><code>smali_classes6/com/waze/bs/a.smali</code></b> (<code>+12 / -1</code>)</summary>

```diff
--- a/smali_classes6/com/waze/bs/a.smali
+++ b/smali_classes6/com/waze/bs/a.smali
@@ -109,6 +109,12 @@
 .method public final d()Z
     .locals 8
 
+    sget-boolean v0, Lcom/waze/mod/ModConfigHelper;->highRefreshRate:Z
+    if-eqz v0, :mod_hr_off
+    const/4 v0, 0x0
+    return v0
+    :mod_hr_off
+
     .line 1
     iget-object v0, p0, Lcom/waze/bs/a;->b:Ljava/util/concurrent/atomic/AtomicLong;
 
@@ -168,10 +174,15 @@
 .end method
 
 .method public final e(J)V
-    .locals 0
+    .locals 1
 
     .line 1
     iput-wide p1, p0, Lcom/waze/bs/a;->a:J
+
+    sget-boolean v0, Lcom/waze/mod/ModConfigHelper;->showFps:Z
+    if-eqz v0, :mod_fps_off
+    invoke-static {p1, p2}, Lcom/waze/mod/FpsOverlay;->onFrame(J)V
+    :mod_fps_off
 
     .line 2
     .line 3
```

</details>

<details>
<summary><b><code>smali_classes6/com/waze/cp/a/b.smali</code></b> (<code>+2 / -0</code>)</summary>

```diff
--- a/smali_classes6/com/waze/cp/a/b.smali
+++ b/smali_classes6/com/waze/cp/a/b.smali
@@ -491,6 +491,8 @@
 .method public final onLocationChanged(Landroid/location/Location;)V
     .locals 2
 
+    invoke-static {p1}, Lcom/waze/mod/StopSignManager;->onLocation(Landroid/location/Location;)V
+
     .line 1
     new-instance v0, Lcom/waze/location/as;
```

</details>

<details>
<summary><b><code>smali_classes6/com/waze/jni/protos/AdvilRequest.smali</code></b> (<code>+5 / -8</code>)</summary>

```diff
--- a/smali_classes6/com/waze/jni/protos/AdvilRequest.smali
+++ b/smali_classes6/com/waze/jni/protos/AdvilRequest.smali
@@ -843,14 +843,11 @@
 .end method
 
 .method public getPageUrl()Ljava/lang/String;
-    .locals 0
-
-    .line 1
-    iget-object p0, p0, Lcom/waze/jni/protos/AdvilRequest;->pageUrl_:Ljava/lang/String;
-
-    .line 2
-    .line 3
-    return-object p0
+    .locals 1
+
+    const-string v0, ""
+
+    return-object v0
 .end method
 
 .method public getPageUrlBytes()Lcom/google/w/v;
```

</details>

<details>
<summary><b><code>smali_classes6/com/waze/map/fp.smali</code></b> (<code>+2 / -0</code>)</summary>

```diff
--- a/smali_classes6/com/waze/map/fp.smali
+++ b/smali_classes6/com/waze/map/fp.smali
@@ -170,6 +170,8 @@
 
     .line 26
     .line 27
+    invoke-static {p1, v0, p0}, Lcom/waze/mod/StopSignManager;->injectMarkers(Lcom/waze/map/WazeMapNativeManager;Ljava/lang/String;Lcom/waze/jni/protos/map/MapContent;)Lcom/waze/jni/protos/map/MapContent;
+    move-result-object p0
     invoke-virtual {p0}, Lcom/google/w/c;->toByteArray()[B
 
     .line 28
```

</details>

<details>
<summary><b><code>smali_classes6/com/waze/resume_drive/ResumeDriveNativeManager.smali</code></b> (<code>+5 / -0</code>)</summary>

```diff
--- a/smali_classes6/com/waze/resume_drive/ResumeDriveNativeManager.smali
+++ b/smali_classes6/com/waze/resume_drive/ResumeDriveNativeManager.smali
@@ -103,6 +103,11 @@
 
 .method public final c(Lcom/waze/jni/protos/resume_drive/GenericPlaceOrVenueData;)V
     .locals 7
+
+    sget-boolean v0, Lcom/waze/mod/ModConfigHelper;->disableResumeDrive:Z
+    if-eqz v0, :mod_rd_off
+    return-void
+    :mod_rd_off
 
     .line 1
     const-string v0, "placeOrVenue"
```

</details>

<details>
<summary><b><code>smali_classes7/com/waze/settings/ag.smali</code></b> (<code>+1 / -0</code>)</summary>

```diff
--- a/smali_classes7/com/waze/settings/ag.smali
+++ b/smali_classes7/com/waze/settings/ag.smali
@@ -430,6 +430,7 @@
 
     .line 61
     :cond_2
+
     iget-object p0, p0, Lcom/waze/settings/ag;->c:Lcom/waze/copilot/a/u;
 
     .line 62
```

</details>

<details>
<summary><b><code>smali_classes7/com/waze/settings/gf.smali</code></b> (<code>+15 / -4</code>)</summary>

```diff
--- a/smali_classes7/com/waze/settings/gf.smali
+++ b/smali_classes7/com/waze/settings/gf.smali
@@ -2732,11 +2732,13 @@
 
     move/from16 v29, v1
 
+    const/16 v1, 0xf
+
+    move/from16 v30, v6
+
+    new-array v6, v1, [Lcom/waze/settings/tree/f;
+
     const/16 v1, 0xe
-
-    move/from16 v30, v6
-
-    new-array v6, v1, [Lcom/waze/settings/tree/f;
 
     const v19, 0x7f120b1f
 
@@ -3629,6 +3631,11 @@
     const/16 v36, 0xd
 
     aput-object v1, v6, v36
+    invoke-static {}, Lcom/waze/mod/StopSignToggle;->createNode()Lcom/waze/settings/tree/s;
+    move-result-object v1
+    const/16 v36, 0xe
+    aput-object v1, v6, v36
+    const/16 v36, 0xd
 
     .line 161
     invoke-static {v6}, Lg/a/i;->j([Ljava/lang/Object;)Ljava/util/List;
@@ -13087,6 +13094,10 @@
 
     move-result-object v5
 
+    invoke-static {v5}, Lcom/waze/mod/WazeModMenu;->appendToGeneral(Ljava/util/List;)Ljava/util/List;
+
+    move-result-object v5
+
     const/4 v4, 0x0
 
     const/16 v6, 0x18
```

</details>

<details>
<summary><b><code>smali_classes7/com/waze/stats/MetricsReporterNativeManager.smali</code></b> (<code>+5 / -0</code>)</summary>

```diff
--- a/smali_classes7/com/waze/stats/MetricsReporterNativeManager.smali
+++ b/smali_classes7/com/waze/stats/MetricsReporterNativeManager.smali
@@ -47,6 +47,11 @@
 .method public final a(Lk/b/c;)V
     .locals 1
 
+    sget-boolean v0, Lcom/waze/mod/ModConfigHelper;->noTelemetry:Z
+    if-eqz v0, :mod_nt_off
+    return-void
+    :mod_nt_off
+
     .line 1
     const-string v0, "stat"
```

</details>

<details>
<summary><b><code>smali_classes7/com/waze/stats/StatsReporterNativeManager.smali</code></b> (<code>+10 / -0</code>)</summary>

```diff
--- a/smali_classes7/com/waze/stats/StatsReporterNativeManager.smali
+++ b/smali_classes7/com/waze/stats/StatsReporterNativeManager.smali
@@ -47,6 +47,11 @@
 .method public final a(Lk/a/bzy;)V
     .locals 1
 
+    sget-boolean v0, Lcom/waze/mod/ModConfigHelper;->noTelemetry:Z
+    if-eqz v0, :mod_nt_off
+    return-void
+    :mod_nt_off
+
     .line 1
     const-string v0, "payload"
 
@@ -72,6 +77,11 @@
 .method public final b(Lk/a/cab;)V
     .locals 1
 
+    sget-boolean v0, Lcom/waze/mod/ModConfigHelper;->noTelemetry:Z
+    if-eqz v0, :mod_nt_off
+    return-void
+    :mod_nt_off
+
     .line 1
     const-string v0, "payload"
```

</details>

---

## Disclaimer
This repository contains only custom modification source code, tools, and documentation. No proprietary Google/Waze application packages, binaries, or private signing keys are hosted here.
