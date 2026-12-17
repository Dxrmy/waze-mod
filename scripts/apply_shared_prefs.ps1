$ErrorActionPreference = "Stop"
$root    = "C:\Users\kmric\waze_mod"
$repoDir = "C:\Users\kmric\waze-mod-repo"

Write-Host "Creating clean repository staging directory at $repoDir..." -ForegroundColor Cyan
if (Test-Path $repoDir) { 
    Remove-Item -Recurse -Force $repoDir 
}

New-Item -ItemType Directory -Force -Path "$repoDir\src\smali\com\waze\mod" | Out-Null
New-Item -ItemType Directory -Force -Path "$repoDir\assets\icons" | Out-Null
New-Item -ItemType Directory -Force -Path "$repoDir\tools" | Out-Null
New-Item -ItemType Directory -Force -Path "$repoDir\scripts" | Out-Null
New-Item -ItemType Directory -Force -Path "$repoDir\docs" | Out-Null

# 1. Copy custom mod Smali classes
Write-Host "Staging custom Smali classes..." -ForegroundColor Cyan
$smaliSrc = "$root\waze_src\smali_classes9\com\waze\mod"
if (Test-Path $smaliSrc) {
    Copy-Item "$smaliSrc\*.smali" "$repoDir\src\smali\com\waze\mod\" -Force
}

# 2. Copy custom road feature icons
Write-Host "Staging custom 4x supersampled road feature icons..." -ForegroundColor Cyan
Get-ChildItem "$root\waze_src\assets" -Filter "*.png" | Where-Object { 
    $_.Name -match 'stop_sign|bus_gate|zebra_crossing|speed_bump|mini_roundabout' 
} | Copy-Item -Destination "$repoDir\assets\icons\" -Force

# 3. Copy Python generators and data tables
Write-Host "Staging generator tools and data tables..." -ForegroundColor Cyan
if (Test-Path "$root\build_uk_road_features.py") {
    Copy-Item "$root\build_uk_road_features.py" "$repoDir\tools\" -Force
}
if (Test-Path "$root\build_stop_signs_db.py") {
    Copy-Item "$root\build_stop_signs_db.py" "$repoDir\tools\" -Force
}
if (Test-Path "$root\compatible_packs.csv") {
    Copy-Item "$root\compatible_packs.csv" "$repoDir\tools\" -Force
}

# 4. Copy automation scripts
Get-ChildItem $root -Filter "*.ps1" | Where-Object { 
    $_.Name -notmatch 'publish_to_github' 
} | Copy-Item -Destination "$repoDir\scripts\" -Force

# 5. Create .gitignore (strictly blocks keys, binaries, databases, and decompiled tree)
@'
# Keystores & private keys
*.jks
*.keystore
*.p12
*.pem
*.key
*.pk8

# Compiled APKs & Android binaries
*.apk
*.apks
*.xapk
*.dex
*.so

# Large databases
*.db
*.sqlite

# Archives & temporary extractions
*.tar.gz
*.zip
*_tmp/
waze_src/
out/
splits/

# Logs & OS artifacts
*.log
.DS_Store
Thumbs.db
'@ | Set-Content "$repoDir\.gitignore" -Encoding UTF8

# 6. Create Hook Reference (docs/HOOKS.md)
@'
# Waze 5.30 Smali & Native Hook Architecture

This document details the bytecode and native hooks used to inject custom features into Waze v5.30.

## 1. MapContent & Protobuf Injection
* Target Classes: com.waze.map.fb and com.waze.map.fp
* JNI Function: Java_com_waze_map_WazeMapNativeManager_prepareMapContentNTV (offset 0x02bc21b4 in libwaze.so)
* Mechanism: Intercepts MapContent prior to .toByteArray() serialization. Appends custom Marker instances built with raw RGBA_8888 NativeBitmap buffers and ZoomLevelDisplayRange(0.0f, maxZoom).

## 2. Real-Time GPS Location Listener
* Target Method: com.waze.cp.a.b.onLocationChanged(Landroid/location/Location;)V
* Mechanism: Intercepts live GPS coordinates, bearing, and speed. Dispatches an asynchronous bounding-box query to osm_features.db whenever displacement thresholds are met.

## 3. 120 Hz Framerate Limiter Bypass
* Target Class: com.waze.bs.a (frameRateLimiter)
* Target Method: d()Z
* Mechanism: Bypasses the default 30 FPS (0x1e) delay limiter by returning false when mod_high_refresh_rate is active, allowing unthrottled rendering up to 120 Hz.

## 4. Live OpenGL FPS Counter
* Target Method: com.waze.bs.a.e(J)V
* Mechanism: Hooks into the frame timestamp handler called directly from WazeOpenGLRenderer. Calculates elapsed render time over a 500 ms window and draws a badge directly onto the active Activity decor view.

## 5. Settings Tree Integration
* Target Class: com.waze.settings.gf
* Target List: settings_main (v10 list)
* Mechanism: Injects a root LabeledFolderNode ("Waze Mod") directly at the top of the main settings screen, utilizing Waze's native tree/d/n section headers and tree/d/t toggles.
'@ | Set-Content "$repoDir\docs\HOOKS.md" -Encoding UTF8

# 7. Create README.md (no nested backtick fences)
@'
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

## Disclaimer
This repository contains only custom modification source code, tools, and documentation. No proprietary Google/Waze application packages, binaries, or private signing keys are hosted here.
'@ | Set-Content "$repoDir\README.md" -Encoding UTF8

# 8. Initialize Git & Push to GitHub via gh CLI
Write-Host "Initializing git repository and committing..." -ForegroundColor Cyan
Set-Location $repoDir
git init -b main
git config user.name "$(git config --global user.name)"
git config user.email "$(git config --global user.email)"
git add .
git commit -m "Initial commit: Waze Mod v5.30 custom engine, road features, and tools"

Write-Host "`nCreating GitHub repository 'waze-mod' via gh CLI..." -ForegroundColor Cyan
gh repo create waze-mod --public --source=. --remote=origin --push

Write-Host "`nSuccessfully created and pushed waze-mod to GitHub!" -ForegroundColor Green