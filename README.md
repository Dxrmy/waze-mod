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
