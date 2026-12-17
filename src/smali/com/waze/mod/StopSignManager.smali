.class public Lcom/waze/mod/StopSignManager;
.super Ljava/lang/Object;

.field private static appContext:Landroid/content/Context;
.field private static db:Landroid/database/sqlite/SQLiteDatabase;
.field private static iconBitmaps:[Lcom/waze/jni/protos/NativeBitmap;
.field private static volatile cachedMarkers:Ljava/util/List;
.field private static lastQueryLatE6:I
.field private static lastQueryLonE6:I
.field private static volatile lastBearingDeg:F
.field private static volatile lastSpeedMps:F
.field private static executor:Ljava/util/concurrent/ExecutorService;
.field private static mapCache:Ljava/util/concurrent/ConcurrentHashMap;
.field private static contentCache:Ljava/util/concurrent/ConcurrentHashMap;

.method static constructor <clinit>()V
    .locals 1
    const/4 v0, 0x6
    new-array v0, v0, [Lcom/waze/jni/protos/NativeBitmap;
    sput-object v0, Lcom/waze/mod/StopSignManager;->iconBitmaps:[Lcom/waze/jni/protos/NativeBitmap;
    invoke-static {}, Ljava/util/Collections;->emptyList()Ljava/util/List;
    move-result-object v0
    sput-object v0, Lcom/waze/mod/StopSignManager;->cachedMarkers:Ljava/util/List;
    invoke-static {}, Ljava/util/concurrent/Executors;->newSingleThreadExecutor()Ljava/util/concurrent/ExecutorService;
    move-result-object v0
    sput-object v0, Lcom/waze/mod/StopSignManager;->executor:Ljava/util/concurrent/ExecutorService;
    new-instance v0, Ljava/util/concurrent/ConcurrentHashMap;
    invoke-direct {v0}, Ljava/util/concurrent/ConcurrentHashMap;-><init>()V
    sput-object v0, Lcom/waze/mod/StopSignManager;->mapCache:Ljava/util/concurrent/ConcurrentHashMap;
    new-instance v0, Ljava/util/concurrent/ConcurrentHashMap;
    invoke-direct {v0}, Ljava/util/concurrent/ConcurrentHashMap;-><init>()V
    sput-object v0, Lcom/waze/mod/StopSignManager;->contentCache:Ljava/util/concurrent/ConcurrentHashMap;
    return-void
.end method

.method public static init(Landroid/content/Context;)V
    .locals 1
    if-eqz p0, :cond_0
    invoke-virtual {p0}, Landroid/content/Context;->getApplicationContext()Landroid/content/Context;
    move-result-object v0
    sput-object v0, Lcom/waze/mod/StopSignManager;->appContext:Landroid/content/Context;
    :cond_0
    return-void
.end method

.method public static isEnabled()Z
    .locals 4
    const/4 v0, 0x1
    sget-object v1, Lcom/waze/mod/StopSignManager;->appContext:Landroid/content/Context;
    if-nez v1, :cond_0
    return v0
    :cond_0
    const-string v2, "waze_mod_prefs"
    const/4 v3, 0x0
    invoke-virtual {v1, v2, v3}, Landroid/content/Context;->getSharedPreferences(Ljava/lang/String;I)Landroid/content/SharedPreferences;
    move-result-object v1
    const-string v2, "mod_show_stop_signs"
    invoke-interface {v1, v2, v0}, Landroid/content/SharedPreferences;->getBoolean(Ljava/lang/String;Z)Z
    move-result v0
    return v0
.end method

.method private static buildTypeClause()Ljava/lang/String;
    .locals 3
    new-instance v0, Ljava/lang/StringBuilder;
    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V
    invoke-static {}, Lcom/waze/mod/StopSignManager;->isEnabled()Z
    move-result v1
    if-eqz v1, :t2
    const-string v1, "1"
    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;
    :t2
    sget-boolean v1, Lcom/waze/mod/ModConfigHelper;->showBusGates:Z
    if-eqz v1, :t3
    invoke-virtual {v0}, Ljava/lang/StringBuilder;->length()I
    move-result v2
    if-lez v2, :a2
    const-string v2, ","
    invoke-virtual {v0, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;
    :a2
    const-string v1, "2"
    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;
    :t3
    sget-boolean v1, Lcom/waze/mod/ModConfigHelper;->showZebras:Z
    if-eqz v1, :t4
    invoke-virtual {v0}, Ljava/lang/StringBuilder;->length()I
    move-result v2
    if-lez v2, :a3
    const-string v2, ","
    invoke-virtual {v0, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;
    :a3
    const-string v1, "3"
    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;
    :t4
    sget-boolean v1, Lcom/waze/mod/ModConfigHelper;->showSpeedBumps:Z
    if-eqz v1, :t5
    invoke-virtual {v0}, Ljava/lang/StringBuilder;->length()I
    move-result v2
    if-lez v2, :a4
    const-string v2, ","
    invoke-virtual {v0, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;
    :a4
    const-string v1, "4"
    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;
    :t5
    sget-boolean v1, Lcom/waze/mod/ModConfigHelper;->showMiniRoundabouts:Z
    if-eqz v1, :done
    invoke-virtual {v0}, Ljava/lang/StringBuilder;->length()I
    move-result v2
    if-lez v2, :a5
    const-string v2, ","
    invoke-virtual {v0, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;
    :a5
    const-string v1, "5"
    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;
    :done
    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;
    move-result-object v0
    return-object v0
.end method

.method public static forceRefresh()V
    .locals 4
    sget v0, Lcom/waze/mod/StopSignManager;->lastQueryLatE6:I
    sget v1, Lcom/waze/mod/StopSignManager;->lastQueryLonE6:I
    if-eqz v0, :done
    sget-object v2, Lcom/waze/mod/StopSignManager;->executor:Ljava/util/concurrent/ExecutorService;
    new-instance v3, Lcom/waze/mod/StopSignManager$QueryTask;
    invoke-direct {v3, v0, v1}, Lcom/waze/mod/StopSignManager$QueryTask;-><init>(II)V
    invoke-interface {v2, v3}, Ljava/util/concurrent/ExecutorService;->execute(Ljava/lang/Runnable;)V
    :done
    return-void
.end method

.method public static setEnabled(Z)V
    .locals 3
    sget-object v0, Lcom/waze/mod/StopSignManager;->appContext:Landroid/content/Context;
    if-nez v0, :cond_0
    return-void
    :cond_0
    const-string v1, "waze_mod_prefs"
    const/4 v2, 0x0
    invoke-virtual {v0, v1, v2}, Landroid/content/Context;->getSharedPreferences(Ljava/lang/String;I)Landroid/content/SharedPreferences;
    move-result-object v0
    invoke-interface {v0}, Landroid/content/SharedPreferences;->edit()Landroid/content/SharedPreferences$Editor;
    move-result-object v0
    const-string v1, "mod_show_stop_signs"
    invoke-interface {v0, v1, p0}, Landroid/content/SharedPreferences$Editor;->putBoolean(Ljava/lang/String;Z)Landroid/content/SharedPreferences$Editor;
    move-result-object v0
    invoke-interface {v0}, Landroid/content/SharedPreferences$Editor;->apply()V
    invoke-static {}, Lcom/waze/mod/StopSignManager;->forceRefresh()V
    return-void
.end method

.method private static declared-synchronized ensureDb()Landroid/database/sqlite/SQLiteDatabase;
    .locals 7
    const-class v0, Lcom/waze/mod/StopSignManager;
    monitor-enter v0
    :try_start_0
    sget-object v1, Lcom/waze/mod/StopSignManager;->db:Landroid/database/sqlite/SQLiteDatabase;
    if-eqz v1, :cond_0
    monitor-exit v0
    return-object v1
    :cond_0
    sget-object v1, Lcom/waze/mod/StopSignManager;->appContext:Landroid/content/Context;
    if-nez v1, :cond_1
    const/4 v1, 0x0
    monitor-exit v0
    return-object v1
    :cond_1
    new-instance v2, Ljava/io/File;
    invoke-virtual {v1}, Landroid/content/Context;->getFilesDir()Ljava/io/File;
    move-result-object v3
    const-string v4, "osm_features.db"
    invoke-direct {v2, v3, v4}, Ljava/io/File;-><init>(Ljava/io/File;Ljava/lang/String;)V
    invoke-virtual {v2}, Ljava/io/File;->exists()Z
    move-result v3
    if-nez v3, :cond_3
    invoke-virtual {v1}, Landroid/content/Context;->getAssets()Landroid/content/res/AssetManager;
    move-result-object v1
    const-string v3, "osm_features.db"
    invoke-virtual {v1, v3}, Landroid/content/res/AssetManager;->open(Ljava/lang/String;)Ljava/io/InputStream;
    move-result-object v1
    new-instance v3, Ljava/io/FileOutputStream;
    invoke-direct {v3, v2}, Ljava/io/FileOutputStream;-><init>(Ljava/io/File;)V
    const/16 v4, 0x4000
    new-array v4, v4, [B
    :goto_0
    invoke-virtual {v1, v4}, Ljava/io/InputStream;->read([B)I
    move-result v5
    const/4 v6, -0x1
    if-eq v5, v6, :cond_2
    const/4 v6, 0x0
    invoke-virtual {v3, v4, v6, v5}, Ljava/io/FileOutputStream;->write([BII)V
    goto :goto_0
    :cond_2
    invoke-virtual {v3}, Ljava/io/FileOutputStream;->close()V
    invoke-virtual {v1}, Ljava/io/InputStream;->close()V
    :cond_3
    invoke-virtual {v2}, Ljava/io/File;->getAbsolutePath()Ljava/lang/String;
    move-result-object v1
    const/4 v2, 0x0
    const/4 v3, 0x1
    invoke-static {v1, v2, v3}, Landroid/database/sqlite/SQLiteDatabase;->openDatabase(Ljava/lang/String;Landroid/database/sqlite/SQLiteDatabase$CursorFactory;I)Landroid/database/sqlite/SQLiteDatabase;
    move-result-object v1
    sput-object v1, Lcom/waze/mod/StopSignManager;->db:Landroid/database/sqlite/SQLiteDatabase;
    :try_end_0
    .catch Ljava/lang/Throwable; {:try_start_0 .. :try_end_0} :catch_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0
    monitor-exit v0
    return-object v1
    :catch_0
    const/4 v1, 0x0
    monitor-exit v0
    return-object v1
    :catchall_0
    move-exception v1
    monitor-exit v0
    throw v1
.end method

.method private static declared-synchronized ensureBitmapForType(I)Lcom/waze/jni/protos/NativeBitmap;
    .locals 5
    const-class v0, Lcom/waze/mod/StopSignManager;
    monitor-enter v0
    :try_start_0
    const/4 v1, 0x1
    if-lt p0, v1, :bad_t
    const/4 v1, 0x5
    if-le p0, v1, :ok_t
    :bad_t
    const/4 v1, 0x0
    monitor-exit v0
    return-object v1
    :ok_t
    sget-object v1, Lcom/waze/mod/StopSignManager;->iconBitmaps:[Lcom/waze/jni/protos/NativeBitmap;
    aget-object v2, v1, p0
    if-eqz v2, :load_bmp
    monitor-exit v0
    return-object v2
    :load_bmp
    sget-object v2, Lcom/waze/mod/StopSignManager;->appContext:Landroid/content/Context;
    if-nez v2, :has_ctx
    const/4 v2, 0x0
    monitor-exit v0
    return-object v2
    :has_ctx
    const/4 v3, 0x1
    if-ne p0, v3, :c2
    const-string v3, "stop_sign@3x.png"
    goto :got_n
    :c2
    const/4 v3, 0x2
    if-ne p0, v3, :c3
    const-string v3, "bus_gate@3x.png"
    goto :got_n
    :c3
    const/4 v3, 0x3
    if-ne p0, v3, :c4
    const-string v3, "zebra_crossing@3x.png"
    goto :got_n
    :c4
    const/4 v3, 0x4
    if-ne p0, v3, :c5
    const-string v3, "speed_bump@3x.png"
    goto :got_n
    :c5
    const-string v3, "mini_roundabout@3x.png"
    :got_n
    invoke-virtual {v2}, Landroid/content/Context;->getAssets()Landroid/content/res/AssetManager;
    move-result-object v2
    invoke-virtual {v2, v3}, Landroid/content/res/AssetManager;->open(Ljava/lang/String;)Ljava/io/InputStream;
    move-result-object v2
    new-instance v3, Landroid/graphics/BitmapFactory$Options;
    invoke-direct {v3}, Landroid/graphics/BitmapFactory$Options;-><init>()V
    sget-object v4, Landroid/graphics/Bitmap$Config;->ARGB_8888:Landroid/graphics/Bitmap$Config;
    iput-object v4, v3, Landroid/graphics/BitmapFactory$Options;->inPreferredConfig:Landroid/graphics/Bitmap$Config;
    const/4 v4, 0x0
    invoke-static {v2, v4, v3}, Landroid/graphics/BitmapFactory;->decodeStream(Ljava/io/InputStream;Landroid/graphics/Rect;Landroid/graphics/BitmapFactory$Options;)Landroid/graphics/Bitmap;
    move-result-object v3
    invoke-virtual {v2}, Ljava/io/InputStream;->close()V
    invoke-static {v3}, Lcom/waze/map/g/e;->c(Landroid/graphics/Bitmap;)Lcom/waze/jni/protos/NativeBitmap;
    move-result-object v2
    aput-object v2, v1, p0
    :try_end_0
    .catch Ljava/lang/Throwable; {:try_start_0 .. :try_end_0} :catch_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0
    monitor-exit v0
    return-object v2
    :catch_0
    const/4 v1, 0x0
    monitor-exit v0
    return-object v1
    :catchall_0
    move-exception v1
    monitor-exit v0
    throw v1
.end method

.method public static injectMarkers(Lcom/waze/map/WazeMapNativeManager;Ljava/lang/String;Lcom/waze/jni/protos/map/MapContent;)Lcom/waze/jni/protos/map/MapContent;
    .locals 2
    :try_start_0
    sget-object v0, Lcom/waze/mod/StopSignManager;->mapCache:Ljava/util/concurrent/ConcurrentHashMap;
    new-instance v1, Ljava/lang/ref/WeakReference;
    invoke-direct {v1, p0}, Ljava/lang/ref/WeakReference;-><init>(Ljava/lang/Object;)V
    invoke-virtual {v0, p1, v1}, Ljava/util/concurrent/ConcurrentHashMap;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;
    sget-object v0, Lcom/waze/mod/StopSignManager;->contentCache:Ljava/util/concurrent/ConcurrentHashMap;
    invoke-virtual {v0, p1, p2}, Ljava/util/concurrent/ConcurrentHashMap;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;
    sget-object v0, Lcom/waze/mod/StopSignManager;->cachedMarkers:Ljava/util/List;
    if-eqz v0, :cond_1
    invoke-interface {v0}, Ljava/util/List;->isEmpty()Z
    move-result v1
    if-nez v1, :cond_1
    invoke-static {p2}, Lcom/waze/jni/protos/map/MapContent;->newBuilder(Lcom/waze/jni/protos/map/MapContent;)Lcom/waze/jni/protos/map/MapContent$Builder;
    move-result-object v1
    invoke-virtual {v1, v0}, Lcom/waze/jni/protos/map/MapContent$Builder;->addAllMarkers(Ljava/lang/Iterable;)Lcom/waze/jni/protos/map/MapContent$Builder;
    invoke-virtual {v1}, Lcom/google/w/dm;->build()Lcom/google/w/du;
    move-result-object v0
    check-cast v0, Lcom/waze/jni/protos/map/MapContent;
    return-object v0
    :cond_1
    :try_end_0
    .catch Ljava/lang/Throwable; {:try_start_0 .. :try_end_0} :catch_0
    :catch_0
    return-object p2
.end method

.method public static onLocation(Landroid/location/Location;)V
    .locals 5
    if-nez p0, :cond_0
    return-void
    :cond_0
    invoke-virtual {p0}, Landroid/location/Location;->getBearing()F
    move-result v0
    sput v0, Lcom/waze/mod/StopSignManager;->lastBearingDeg:F
    invoke-virtual {p0}, Landroid/location/Location;->getSpeed()F
    move-result v0
    sput v0, Lcom/waze/mod/StopSignManager;->lastSpeedMps:F
    invoke-virtual {p0}, Landroid/location/Location;->getLatitude()D
    move-result-wide v0
    const-wide v2, 0x412e848000000000L
    mul-double/2addr v0, v2
    double-to-int v0, v0
    invoke-virtual {p0}, Landroid/location/Location;->getLongitude()D
    move-result-wide v2
    const-wide v4, 0x412e848000000000L
    mul-double/2addr v2, v4
    double-to-int v1, v2
    sget v2, Lcom/waze/mod/StopSignManager;->lastQueryLatE6:I
    if-eqz v2, :cond_1
    sub-int v2, v0, v2
    invoke-static {v2}, Ljava/lang/Math;->abs(I)I
    move-result v2
    sget v3, Lcom/waze/mod/StopSignManager;->lastQueryLonE6:I
    sub-int v3, v1, v3
    invoke-static {v3}, Ljava/lang/Math;->abs(I)I
    move-result v3
    add-int/2addr v2, v3
    sget-boolean v3, Lcom/waze/mod/ModConfigHelper;->stopChime:Z
    if-nez v3, :tight_th
    sget-boolean v3, Lcom/waze/mod/ModConfigHelper;->stopBearingFilter:Z
    if-eqz v3, :loose_th
    :tight_th
    const/16 v3, 0xfa
    goto :chk_th
    :loose_th
    const/16 v3, 0x3e8
    :chk_th
    if-ge v2, v3, :cond_1
    return-void
    :cond_1
    sput v0, Lcom/waze/mod/StopSignManager;->lastQueryLatE6:I
    sput v1, Lcom/waze/mod/StopSignManager;->lastQueryLonE6:I
    sget-object v2, Lcom/waze/mod/StopSignManager;->executor:Ljava/util/concurrent/ExecutorService;
    new-instance v3, Lcom/waze/mod/StopSignManager$QueryTask;
    invoke-direct {v3, v0, v1}, Lcom/waze/mod/StopSignManager$QueryTask;-><init>(II)V
    invoke-interface {v2, v3}, Ljava/util/concurrent/ExecutorService;->execute(Ljava/lang/Runnable;)V
    return-void
.end method

.method private static buildMarkerForType(JIII)Lcom/waze/jni/protos/map/Marker;
    .locals 5
    invoke-static {p2}, Lcom/waze/mod/StopSignManager;->ensureBitmapForType(I)Lcom/waze/jni/protos/NativeBitmap;
    move-result-object v4
    if-nez v4, :has_bmp
    const/4 v0, 0x0
    return-object v0
    :has_bmp
    invoke-static {}, Lcom/waze/jni/protos/Position$IntPosition;->newBuilder()Lcom/waze/jni/protos/Position$IntPosition$Builder;
    move-result-object v0
    invoke-virtual {v0, p3}, Lcom/waze/jni/protos/Position$IntPosition$Builder;->setLatitude(I)Lcom/waze/jni/protos/Position$IntPosition$Builder;
    invoke-virtual {v0, p4}, Lcom/waze/jni/protos/Position$IntPosition$Builder;->setLongitude(I)Lcom/waze/jni/protos/Position$IntPosition$Builder;
    invoke-virtual {v0}, Lcom/google/w/dm;->build()Lcom/google/w/du;
    move-result-object v0
    check-cast v0, Lcom/waze/jni/protos/Position$IntPosition;
    invoke-static {}, Lcom/waze/jni/protos/map/ZoomLevelDisplayRange;->newBuilder()Lcom/waze/jni/protos/map/ZoomLevelDisplayRange$Builder;
    move-result-object v1
    const/4 v2, 0x0
    invoke-virtual {v1, v2}, Lcom/waze/jni/protos/map/ZoomLevelDisplayRange$Builder;->setMinZoomLevel(F)Lcom/waze/jni/protos/map/ZoomLevelDisplayRange$Builder;
    sget v2, Lcom/waze/mod/ModConfigHelper;->stopMaxZoom:F
    invoke-virtual {v1, v2}, Lcom/waze/jni/protos/map/ZoomLevelDisplayRange$Builder;->setMaxZoomLevel(F)Lcom/waze/jni/protos/map/ZoomLevelDisplayRange$Builder;
    invoke-virtual {v1}, Lcom/google/w/dm;->build()Lcom/google/w/du;
    move-result-object v1
    check-cast v1, Lcom/waze/jni/protos/map/ZoomLevelDisplayRange;
    invoke-static {}, Lcom/waze/jni/protos/map/Marker;->newBuilder()Lcom/waze/jni/protos/map/Marker$Builder;
    move-result-object v2
    new-instance v3, Ljava/lang/StringBuilder;
    invoke-direct {v3}, Ljava/lang/StringBuilder;-><init>()V
    invoke-virtual {v3, p2}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;
    const/16 v4, 0x5f
    invoke-virtual {v3, v4}, Ljava/lang/StringBuilder;->append(C)Ljava/lang/StringBuilder;
    invoke-virtual {v3, p0, p1}, Ljava/lang/StringBuilder;->append(J)Ljava/lang/StringBuilder;
    invoke-virtual {v3}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;
    move-result-object v3
    invoke-virtual {v2, v3}, Lcom/waze/jni/protos/map/Marker$Builder;->setId(Ljava/lang/String;)Lcom/waze/jni/protos/map/Marker$Builder;
    invoke-static {p2}, Lcom/waze/mod/StopSignManager;->ensureBitmapForType(I)Lcom/waze/jni/protos/NativeBitmap;
    move-result-object v3
    invoke-virtual {v2, v3}, Lcom/waze/jni/protos/map/Marker$Builder;->setImage(Lcom/waze/jni/protos/NativeBitmap;)Lcom/waze/jni/protos/map/Marker$Builder;
    invoke-virtual {v2, v0}, Lcom/waze/jni/protos/map/Marker$Builder;->setPosition(Lcom/waze/jni/protos/Position$IntPosition;)Lcom/waze/jni/protos/map/Marker$Builder;
    invoke-virtual {v2, v1}, Lcom/waze/jni/protos/map/Marker$Builder;->setZoomLevelDisplayRange(Lcom/waze/jni/protos/map/ZoomLevelDisplayRange;)Lcom/waze/jni/protos/map/Marker$Builder;
    sget-object v0, Lcom/waze/jni/protos/map/Marker$Alignment;->CENTER:Lcom/waze/jni/protos/map/Marker$Alignment;
    invoke-virtual {v2, v0}, Lcom/waze/jni/protos/map/Marker$Builder;->setAlignment(Lcom/waze/jni/protos/map/Marker$Alignment;)Lcom/waze/jni/protos/map/Marker$Builder;
    sget-object v0, Lcom/waze/jni/protos/map/Marker$Priority;->ALERTS:Lcom/waze/jni/protos/map/Marker$Priority;
    invoke-virtual {v2, v0}, Lcom/waze/jni/protos/map/Marker$Builder;->setPriority(Lcom/waze/jni/protos/map/Marker$Priority;)Lcom/waze/jni/protos/map/Marker$Builder;
    sget-boolean v0, Lcom/waze/mod/ModConfigHelper;->biggerPins:Z
    if-eqz v0, :pin_1x
    const v0, 0x3faccccd
    goto :pin_sc
    :pin_1x
    const/high16 v0, 0x3f800000
    :pin_sc
    invoke-virtual {v2, v0}, Lcom/waze/jni/protos/map/Marker$Builder;->setScale(F)Lcom/waze/jni/protos/map/Marker$Builder;
    invoke-virtual {v2}, Lcom/google/w/dm;->build()Lcom/google/w/du;
    move-result-object v0
    check-cast v0, Lcom/waze/jni/protos/map/Marker;
    return-object v0
.end method

.method private static evalStopFromLast(II[F)Z
    .locals 6
    sget v0, Lcom/waze/mod/StopSignManager;->lastQueryLatE6:I
    sget v1, Lcom/waze/mod/StopSignManager;->lastQueryLonE6:I
    move v2, p0
    move v3, p1
    sget v4, Lcom/waze/mod/StopSignManager;->lastBearingDeg:F
    move-object v5, p2
    invoke-static/range {v0 .. v5}, Lcom/waze/mod/StopSignAudio;->evalBearingAndDist(IIIIF[F)Z
    move-result v0
    return v0
.end method

.method private static maybeChimeLast(JFZ)V
    .locals 6
    sget-object v0, Lcom/waze/mod/StopSignManager;->appContext:Landroid/content/Context;
    move-wide v1, p0
    move v3, p2
    move v4, p3
    sget v5, Lcom/waze/mod/StopSignManager;->lastSpeedMps:F
    invoke-static/range {v0 .. v5}, Lcom/waze/mod/StopSignAudio;->checkAndChime(Landroid/content/Context;JFZF)V
    return-void
.end method

.method static queryAndRefresh(II)V
    .locals 14
    invoke-static {}, Lcom/waze/mod/StopSignManager;->buildTypeClause()Ljava/lang/String;
    move-result-object v1
    invoke-virtual {v1}, Ljava/lang/String;->isEmpty()Z
    move-result v0
    if-eqz v0, :cond_0
    invoke-static {}, Ljava/util/Collections;->emptyList()Ljava/util/List;
    move-result-object v2
    goto/16 :cond_refresh
    :cond_0
    invoke-static {}, Lcom/waze/mod/StopSignManager;->ensureDb()Landroid/database/sqlite/SQLiteDatabase;
    move-result-object v0
    if-nez v0, :cond_1
    goto/16 :goto_2
    :cond_1
    const/4 v2, 0x4
    new-array v2, v2, [Ljava/lang/String;
    add-int/lit16 v3, p0, -0x1388
    invoke-static {v3}, Ljava/lang/String;->valueOf(I)Ljava/lang/String;
    move-result-object v3
    const/4 v4, 0x0
    aput-object v3, v2, v4
    add-int/lit16 v3, p0, 0x1388
    invoke-static {v3}, Ljava/lang/String;->valueOf(I)Ljava/lang/String;
    move-result-object v3
    const/4 v5, 0x1
    aput-object v3, v2, v5
    add-int/lit16 v3, p1, -0x1f40
    invoke-static {v3}, Ljava/lang/String;->valueOf(I)Ljava/lang/String;
    move-result-object v3
    const/4 v6, 0x2
    aput-object v3, v2, v6
    add-int/lit16 v3, p1, 0x1f40
    invoke-static {v3}, Ljava/lang/String;->valueOf(I)Ljava/lang/String;
    move-result-object v3
    const/4 v7, 0x3
    aput-object v3, v2, v7
    new-instance v3, Ljava/lang/StringBuilder;
    const-string v7, "SELECT id, type, lat_e6, lon_e6 FROM road_features WHERE type IN ("
    invoke-direct {v3, v7}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V
    invoke-virtual {v3, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;
    const-string v7, ") AND lat_e6 BETWEEN ? AND ? AND lon_e6 BETWEEN ? AND ? LIMIT 25"
    invoke-virtual {v3, v7}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;
    invoke-virtual {v3}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;
    move-result-object v3
    invoke-virtual {v0, v3, v2}, Landroid/database/sqlite/SQLiteDatabase;->rawQuery(Ljava/lang/String;[Ljava/lang/String;)Landroid/database/Cursor;
    move-result-object v0
    new-instance v2, Ljava/util/ArrayList;
    invoke-direct {v2}, Ljava/util/ArrayList;-><init>()V
    new-array v3, v6, [F
    :goto_0
    invoke-interface {v0}, Landroid/database/Cursor;->moveToNext()Z
    move-result v7
    if-eqz v7, :cond_2
    invoke-interface {v0, v4}, Landroid/database/Cursor;->getLong(I)J
    move-result-wide v7
    invoke-interface {v0, v5}, Landroid/database/Cursor;->getInt(I)I
    move-result v1
    invoke-interface {v0, v6}, Landroid/database/Cursor;->getInt(I)I
    move-result v9
    const/4 v11, 0x3
    invoke-interface {v0, v11}, Landroid/database/Cursor;->getInt(I)I
    move-result v10
    invoke-static {v9, v10, v3}, Lcom/waze/mod/StopSignManager;->evalStopFromLast(II[F)Z
    move-result v11
    aget v12, v3, v4
    sget v13, Lcom/waze/mod/StopSignManager;->lastSpeedMps:F
    sget-boolean v4, Lcom/waze/mod/ModConfigHelper;->stopBearingFilter:Z
    if-eqz v4, :pass_cone
    const/high16 v4, 0x40000000
    cmpl-float v4, v13, v4
    if-lez v4, :slow_cone
    if-nez v11, :pass_cone
    const/4 v4, 0x0
    goto :goto_0
    :slow_cone
    const/high16 v4, 0x43340000
    cmpl-float v4, v12, v4
    if-lez v4, :pass_cone
    const/4 v4, 0x0
    goto :goto_0
    :pass_cone
    const/4 v4, 0x0
    if-ne v1, v5, :skip_chime
    invoke-static {v7, v8, v12, v11}, Lcom/waze/mod/StopSignManager;->maybeChimeLast(JFZ)V
    :skip_chime
    invoke-static {v7, v8, v1, v9, v10}, Lcom/waze/mod/StopSignManager;->buildMarkerForType(JIII)Lcom/waze/jni/protos/map/Marker;
    move-result-object v7
    if-eqz v7, :goto_0
    invoke-interface {v2, v7}, Ljava/util/List;->add(Ljava/lang/Object;)Z
    goto :goto_0
    :cond_2
    invoke-interface {v0}, Landroid/database/Cursor;->close()V
    :cond_refresh
    sput-object v2, Lcom/waze/mod/StopSignManager;->cachedMarkers:Ljava/util/List;
    sget-object v0, Lcom/waze/mod/StopSignManager;->mapCache:Ljava/util/concurrent/ConcurrentHashMap;
    invoke-virtual {v0}, Ljava/util/concurrent/ConcurrentHashMap;->keySet()Ljava/util/Set;
    move-result-object v0
    invoke-interface {v0}, Ljava/util/Set;->iterator()Ljava/util/Iterator;
    move-result-object v0
    :goto_1
    invoke-interface {v0}, Ljava/util/Iterator;->hasNext()Z
    move-result v1
    if-eqz v1, :cond_5
    invoke-interface {v0}, Ljava/util/Iterator;->next()Ljava/lang/Object;
    move-result-object v1
    check-cast v1, Ljava/lang/String;
    sget-object v3, Lcom/waze/mod/StopSignManager;->mapCache:Ljava/util/concurrent/ConcurrentHashMap;
    invoke-virtual {v3, v1}, Ljava/util/concurrent/ConcurrentHashMap;->get(Ljava/lang/Object;)Ljava/lang/Object;
    move-result-object v3
    check-cast v3, Ljava/lang/ref/WeakReference;
    if-eqz v3, :cond_4
    invoke-virtual {v3}, Ljava/lang/ref/WeakReference;->get()Ljava/lang/Object;
    move-result-object v3
    check-cast v3, Lcom/waze/map/WazeMapNativeManager;
    if-eqz v3, :cond_4
    sget-object v4, Lcom/waze/mod/StopSignManager;->contentCache:Ljava/util/concurrent/ConcurrentHashMap;
    invoke-virtual {v4, v1}, Ljava/util/concurrent/ConcurrentHashMap;->get(Ljava/lang/Object;)Ljava/lang/Object;
    move-result-object v4
    check-cast v4, Lcom/waze/jni/protos/map/MapContent;
    if-eqz v4, :cond_3
    :try_start_0
    invoke-static {v4}, Lcom/waze/jni/protos/map/MapContent;->newBuilder(Lcom/waze/jni/protos/map/MapContent;)Lcom/waze/jni/protos/map/MapContent$Builder;
    move-result-object v4
    invoke-virtual {v4, v2}, Lcom/waze/jni/protos/map/MapContent$Builder;->addAllMarkers(Ljava/lang/Iterable;)Lcom/waze/jni/protos/map/MapContent$Builder;
    invoke-virtual {v4}, Lcom/google/w/dm;->build()Lcom/google/w/du;
    move-result-object v4
    check-cast v4, Lcom/waze/jni/protos/map/MapContent;
    invoke-virtual {v4}, Lcom/google/w/c;->toByteArray()[B
    move-result-object v4
    invoke-virtual {v3, v1, v4}, Lcom/waze/map/WazeMapNativeManager;->prepareMapContentNTV(Ljava/lang/String;[B)V
    invoke-virtual {v3, v1}, Lcom/waze/map/WazeMapNativeManager;->updateMapContentNTV(Ljava/lang/String;)V
    :try_end_0
    .catch Ljava/lang/Throwable; {:try_start_0 .. :try_end_0} :catch_0
    :catch_0
    :cond_3
    goto :goto_1
    :cond_4
    sget-object v3, Lcom/waze/mod/StopSignManager;->mapCache:Ljava/util/concurrent/ConcurrentHashMap;
    invoke-virtual {v3, v1}, Ljava/util/concurrent/ConcurrentHashMap;->remove(Ljava/lang/Object;)Ljava/lang/Object;
    goto :goto_1
    :cond_5
    :goto_2
    return-void
.end method
