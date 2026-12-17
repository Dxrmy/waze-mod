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
