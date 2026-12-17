$ErrorActionPreference = "Stop"
$root = "C:\Users\kmric\waze_mod"
$src  = "$root\waze_src"
$modDir = "$src\smali_classes9\com\waze\mod"
New-Item -ItemType Directory -Force -Path $modDir | Out-Null

# 1. Write StopSignToggle.smali (Settings > Map display > Reports toggle)
@'
.class public Lcom/waze/mod/StopSignToggle;
.super Ljava/lang/Object;
.implements Lcom/waze/settings/tree/c/b;

.method public constructor <init>()V
    .locals 0
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V
    return-void
.end method

.method public static createNode()Lcom/waze/settings/tree/s;
    .locals 8
    new-instance v0, Lcom/waze/settings/tree/s;
    const-string v1, "mod_stop_signs"
    const-string v2, "MOD_STOP_SIGNS"
    const-string v3, "Stop signs"
    invoke-static {v3}, Lcom/waze/ui/t/h;->f(Ljava/lang/String;)Lcom/waze/ui/aa/n;
    move-result-object v3
    const v4, 0x7f080893
    invoke-static {v4}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;
    move-result-object v4
    invoke-static {v4}, Lcom/waze/reports_v2/presentation/a/g;->n(Ljava/lang/Integer;)Lcom/waze/settings/tree/d;
    move-result-object v4
    new-instance v5, Lcom/waze/mod/StopSignToggle;
    invoke-direct {v5}, Lcom/waze/mod/StopSignToggle;-><init>()V
    const/4 v6, 0x0
    const/4 v7, 0x0
    invoke-direct/range {v0 .. v7}, Lcom/waze/settings/tree/s;-><init>(Ljava/lang/String;Ljava/lang/String;Lcom/waze/ui/aa/n;Lcom/waze/settings/tree/d;Lcom/waze/settings/tree/c/b;Lcom/waze/settings/tree/c/b;Lg/h/a/p;)V
    return-object v0
.end method

.method public Q()Z
    .locals 1
    invoke-static {}, Lcom/waze/mod/StopSignManager;->isEnabled()Z
    move-result v0
    return v0
.end method

.method public R(Landroid/view/View;Z)V
    .locals 0
    invoke-static {p2}, Lcom/waze/mod/StopSignManager;->setEnabled(Z)V
    return-void
.end method

.method public S(Landroid/view/View;Z)Z
    .locals 1
    invoke-static {p2}, Lcom/waze/mod/StopSignManager;->setEnabled(Z)V
    const/4 v0, 0x1
    return v0
.end method
'@ | Set-Content "$modDir\StopSignToggle.smali" -Encoding UTF8

# 2. Write StopSignManager$QueryTask.smali (Background SQLite + JNI refresh)
@'
.class Lcom/waze/mod/StopSignManager$QueryTask;
.super Ljava/lang/Object;
.implements Ljava/lang/Runnable;

.field private final latE6:I
.field private final lonE6:I

.method constructor <init>(II)V
    .locals 0
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V
    iput p1, p0, Lcom/waze/mod/StopSignManager$QueryTask;->latE6:I
    iput p2, p0, Lcom/waze/mod/StopSignManager$QueryTask;->lonE6:I
    return-void
.end method

.method public run()V
    .locals 2
    :try_start_0
    iget v0, p0, Lcom/waze/mod/StopSignManager$QueryTask;->latE6:I
    iget v1, p0, Lcom/waze/mod/StopSignManager$QueryTask;->lonE6:I
    invoke-static {v0, v1}, Lcom/waze/mod/StopSignManager;->queryAndRefresh(II)V
    :try_end_0
    .catch Ljava/lang/Throwable; {:try_start_0 .. :try_end_0} :catch_0
    :catch_0
    return-void
.end method
'@ | Set-Content "$modDir\StopSignManager`$QueryTask.smali" -Encoding UTF8

# 3. Write StopSignManager.smali (SQLite, ARGB_8888 NativeBitmap, WeakReference map cache)
@'
.class public Lcom/waze/mod/StopSignManager;
.super Ljava/lang/Object;

.field private static appContext:Landroid/content/Context;
.field private static db:Landroid/database/sqlite/SQLiteDatabase;
.field private static iconBitmap:Lcom/waze/jni/protos/NativeBitmap;
.field private static volatile cachedMarkers:Ljava/util/List;
.field private static lastQueryLatE6:I
.field private static lastQueryLonE6:I
.field private static executor:Ljava/util/concurrent/ExecutorService;
.field private static mapCache:Ljava/util/concurrent/ConcurrentHashMap;
.field private static contentCache:Ljava/util/concurrent/ConcurrentHashMap;

.method static constructor <clinit>()V
    .locals 1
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
    const-string v4, "stop_signs.db"
    invoke-direct {v2, v3, v4}, Ljava/io/File;-><init>(Ljava/io/File;Ljava/lang/String;)V
    invoke-virtual {v2}, Ljava/io/File;->exists()Z
    move-result v3
    if-nez v3, :cond_3
    invoke-virtual {v1}, Landroid/content/Context;->getAssets()Landroid/content/res/AssetManager;
    move-result-object v1
    const-string v3, "stop_signs.db"
    invoke-virtual {v1, v3}, Landroid/content/res/AssetManager;->open(Ljava/lang/String;)Ljava/io/InputStream;
    move-result-object v1
    new-instance v3, Ljava/io/FileOutputStream;
    invoke-direct {v3, v2}, Ljava/io/FileOutputStream;-><init>(Ljava/io/File;)V
    const/16 v4, 0x2000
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

.method private static declared-synchronized ensureBitmap()Lcom/waze/jni/protos/NativeBitmap;
    .locals 5
    const-class v0, Lcom/waze/mod/StopSignManager;
    monitor-enter v0
    :try_start_0
    sget-object v1, Lcom/waze/mod/StopSignManager;->iconBitmap:Lcom/waze/jni/protos/NativeBitmap;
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
    invoke-virtual {v1}, Landroid/content/Context;->getAssets()Landroid/content/res/AssetManager;
    move-result-object v1
    const-string v2, "stop_sign@3x.png"
    invoke-virtual {v1, v2}, Landroid/content/res/AssetManager;->open(Ljava/lang/String;)Ljava/io/InputStream;
    move-result-object v1
    new-instance v2, Landroid/graphics/BitmapFactory$Options;
    invoke-direct {v2}, Landroid/graphics/BitmapFactory$Options;-><init>()V
    sget-object v3, Landroid/graphics/Bitmap$Config;->ARGB_8888:Landroid/graphics/Bitmap$Config;
    iput-object v3, v2, Landroid/graphics/BitmapFactory$Options;->inPreferredConfig:Landroid/graphics/Bitmap$Config;
    const/4 v3, 0x0
    invoke-static {v1, v3, v2}, Landroid/graphics/BitmapFactory;->decodeStream(Ljava/io/InputStream;Landroid/graphics/Rect;Landroid/graphics/BitmapFactory$Options;)Landroid/graphics/Bitmap;
    move-result-object v2
    invoke-virtual {v1}, Ljava/io/InputStream;->close()V
    invoke-static {v2}, Lcom/waze/map/g/e;->c(Landroid/graphics/Bitmap;)Lcom/waze/jni/protos/NativeBitmap;
    move-result-object v1
    sput-object v1, Lcom/waze/mod/StopSignManager;->iconBitmap:Lcom/waze/jni/protos/NativeBitmap;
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

.method public static injectMarkers(Lcom/waze/map/WazeMapNativeManager;Ljava/lang/String;Lcom/waze/jni/protos/map/MapContent;)Lcom/waze/jni/protos/map/MapContent;
    .locals 2
    :try_start_0
    sget-object v0, Lcom/waze/mod/StopSignManager;->mapCache:Ljava/util/concurrent/ConcurrentHashMap;
    new-instance v1, Ljava/lang/ref/WeakReference;
    invoke-direct {v1, p0}, Ljava/lang/ref/WeakReference;-><init>(Ljava/lang/Object;)V
    invoke-virtual {v0, p1, v1}, Ljava/util/concurrent/ConcurrentHashMap;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;
    sget-object v0, Lcom/waze/mod/StopSignManager;->contentCache:Ljava/util/concurrent/ConcurrentHashMap;
    invoke-virtual {v0, p1, p2}, Ljava/util/concurrent/ConcurrentHashMap;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;
    invoke-static {}, Lcom/waze/mod/StopSignManager;->isEnabled()Z
    move-result v0
    if-nez v0, :cond_0
    return-object p2
    :cond_0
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
    const/16 v3, 0x3e8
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

.method static queryAndRefresh(II)V
    .locals 12
    invoke-static {}, Lcom/waze/mod/StopSignManager;->isEnabled()Z
    move-result v0
    if-nez v0, :cond_0
    invoke-static {}, Ljava/util/Collections;->emptyList()Ljava/util/List;
    move-result-object v0
    sput-object v0, Lcom/waze/mod/StopSignManager;->cachedMarkers:Ljava/util/List;
    return-void
    :cond_0
    invoke-static {}, Lcom/waze/mod/StopSignManager;->ensureDb()Landroid/database/sqlite/SQLiteDatabase;
    move-result-object v0
    invoke-static {}, Lcom/waze/mod/StopSignManager;->ensureBitmap()Lcom/waze/jni/protos/NativeBitmap;
    move-result-object v1
    if-eqz v0, :cond_5
    if-nez v1, :cond_1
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
    const-string v3, "SELECT id, lat_e6, lon_e6 FROM stop_signs WHERE lat_e6 BETWEEN ? AND ? AND lon_e6 BETWEEN ? AND ? LIMIT 20"
    invoke-virtual {v0, v3, v2}, Landroid/database/sqlite/SQLiteDatabase;->rawQuery(Ljava/lang/String;[Ljava/lang/String;)Landroid/database/Cursor;
    move-result-object v0
    new-instance v2, Ljava/util/ArrayList;
    invoke-direct {v2}, Ljava/util/ArrayList;-><init>()V
    :goto_0
    invoke-interface {v0}, Landroid/database/Cursor;->moveToNext()Z
    move-result v3
    if-eqz v3, :cond_2
    invoke-interface {v0, v4}, Landroid/database/Cursor;->getLong(I)J
    move-result-wide v7
    invoke-interface {v0, v5}, Landroid/database/Cursor;->getInt(I)I
    move-result v3
    invoke-interface {v0, v6}, Landroid/database/Cursor;->getInt(I)I
    move-result v9
    invoke-static {}, Lcom/waze/jni/protos/Position$IntPosition;->newBuilder()Lcom/waze/jni/protos/Position$IntPosition$Builder;
    move-result-object v10
    invoke-virtual {v10, v3}, Lcom/waze/jni/protos/Position$IntPosition$Builder;->setLatitude(I)Lcom/waze/jni/protos/Position$IntPosition$Builder;
    invoke-virtual {v10, v9}, Lcom/waze/jni/protos/Position$IntPosition$Builder;->setLongitude(I)Lcom/waze/jni/protos/Position$IntPosition$Builder;
    invoke-virtual {v10}, Lcom/google/w/dm;->build()Lcom/google/w/du;
    move-result-object v3
    check-cast v3, Lcom/waze/jni/protos/Position$IntPosition;
    invoke-static {}, Lcom/waze/jni/protos/map/Marker;->newBuilder()Lcom/waze/jni/protos/map/Marker$Builder;
    move-result-object v9
    new-instance v10, Ljava/lang/StringBuilder;
    const-string v11, "mod_stop_"
    invoke-direct {v10, v11}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V
    invoke-virtual {v10, v7, v8}, Ljava/lang/StringBuilder;->append(J)Ljava/lang/StringBuilder;
    invoke-virtual {v10}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;
    move-result-object v7
    invoke-virtual {v9, v7}, Lcom/waze/jni/protos/map/Marker$Builder;->setId(Ljava/lang/String;)Lcom/waze/jni/protos/map/Marker$Builder;
    invoke-virtual {v9, v1}, Lcom/waze/jni/protos/map/Marker$Builder;->setImage(Lcom/waze/jni/protos/NativeBitmap;)Lcom/waze/jni/protos/map/Marker$Builder;
    invoke-virtual {v9, v3}, Lcom/waze/jni/protos/map/Marker$Builder;->setPosition(Lcom/waze/jni/protos/Position$IntPosition;)Lcom/waze/jni/protos/map/Marker$Builder;
    sget-object v3, Lcom/waze/jni/protos/map/Marker$Alignment;->CENTER:Lcom/waze/jni/protos/map/Marker$Alignment;
    invoke-virtual {v9, v3}, Lcom/waze/jni/protos/map/Marker$Builder;->setAlignment(Lcom/waze/jni/protos/map/Marker$Alignment;)Lcom/waze/jni/protos/map/Marker$Builder;
    sget-object v3, Lcom/waze/jni/protos/map/Marker$Priority;->ALERTS:Lcom/waze/jni/protos/map/Marker$Priority;
    invoke-virtual {v9, v3}, Lcom/waze/jni/protos/map/Marker$Builder;->setPriority(Lcom/waze/jni/protos/map/Marker$Priority;)Lcom/waze/jni/protos/map/Marker$Builder;
    const/high16 v3, 0x3f800000
    invoke-virtual {v9, v3}, Lcom/waze/jni/protos/map/Marker$Builder;->setScale(F)Lcom/waze/jni/protos/map/Marker$Builder;
    invoke-virtual {v9}, Lcom/google/w/dm;->build()Lcom/google/w/du;
    move-result-object v3
    check-cast v3, Lcom/waze/jni/protos/map/Marker;
    invoke-interface {v2, v3}, Ljava/util/List;->add(Ljava/lang/Object;)Z
    goto :goto_0
    :cond_2
    invoke-interface {v0}, Landroid/database/Cursor;->close()V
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
'@ | Set-Content "$modDir\StopSignManager.smali" -Encoding UTF8

# 4. Patch WazeMobileApplication.smali (init Context)
$appFile = (Get-ChildItem "$src\smali*\com\waze\mobile\WazeMobileApplication.smali" | Select-Object -First 1).FullName
$c = Get-Content $appFile -Raw
if ($c -notmatch 'StopSignManager;->init') {
    $c = $c -replace '(invoke-super \{p0\}, [^;]+;->onCreate\(\)V)', "`$1`n    invoke-static {p0}, Lcom/waze/mod/StopSignManager;->init(Landroid/content/Context;)V"
    Set-Content $appFile $c -NoNewline -Encoding UTF8
    Write-Host "Patched WazeMobileApplication.smali" -ForegroundColor Green
}

# 5. Patch fp.smali (inject markers right before toByteArray)
$fpFile = "$src\smali_classes6\com\waze\map\fp.smali"
$c = Get-Content $fpFile -Raw
if ($c -notmatch 'StopSignManager;->injectMarkers') {
    $c = $c -replace '(invoke-virtual \{p0\}, Lcom/google/w/c;->toByteArray\(\)\[B)', "invoke-static {p1, v0, p0}, Lcom/waze/mod/StopSignManager;->injectMarkers(Lcom/waze/map/WazeMapNativeManager;Ljava/lang/String;Lcom/waze/jni/protos/map/MapContent;)Lcom/waze/jni/protos/map/MapContent;`n    move-result-object p0`n    `$1"
    Set-Content $fpFile $c -NoNewline -Encoding UTF8
    Write-Host "Patched fp.smali" -ForegroundColor Green
}

# 6. Patch br.smali (100m live location refresh hook)
$brFile = "$src\smali_classes6\com\waze\location\br.smali"
$c = Get-Content $brFile -Raw
if ($c -notmatch 'StopSignManager;->onLocation') {
    $c = $c -replace '(\.method[^\n]+ n\(Landroid/location/Location;\)V\r?\n\s+\.locals \d+)', "`$1`n    invoke-static {p1}, Lcom/waze/mod/StopSignManager;->onLocation(Landroid/location/Location;)V"
    Set-Content $brFile $c -NoNewline -Encoding UTF8
    Write-Host "Patched br.smali" -ForegroundColor Green
}

# 7. Patch gf.smali (Add "Stop signs" toggle to Settings > Map display > Reports)
$gfFile = "$src\smali_classes7\com\waze\settings\gf.smali"
$c = Get-Content $gfFile -Raw
if ($c -notmatch 'StopSignToggle;->createNode') {
    $c = $c -replace '(const/16 v1, 0xe\r?\n\s+move/from16 v30, v6\r?\n\s+new-array v6, v1, \[Lcom/waze/settings/tree/f;)', ($_.Value -replace '0xe','0xf')
    $c = $c -replace 'const/16 v1, 0xe(\r?\n\s+move/from16 v30, v6\r?\n\s+new-array v6, v1, \[Lcom/waze/settings/tree/f;)', 'const/16 v1, 0xf$1'
    $c = $c -replace '(const/16 v36, 0xd\r?\n\s+aput-object v1, v6, v36)', "`$1`n    invoke-static {}, Lcom/waze/mod/StopSignToggle;->createNode()Lcom/waze/settings/tree/s;`n    move-result-object v1`n    const/16 v36, 0xe`n    aput-object v1, v6, v36"
    Set-Content $gfFile $c -NoNewline -Encoding UTF8
    Write-Host "Patched gf.smali" -ForegroundColor Green
}

# 8. Bump versionCode in apktool.yml
$ymlFile = "$src\apktool.yml"
$y = Get-Content $ymlFile -Raw
if ($y -match 'versionCode:\s*(\d+)') {
    $newVer = [int]$Matches[1] + 1
    $y = $y -replace 'versionCode:\s*\d+', "versionCode: $newVer"
    Set-Content $ymlFile $y -NoNewline -Encoding UTF8
    Write-Host "Bumped versionCode to $newVer" -ForegroundColor Green
}

# 9. Rebuild, Zipalign, Sign & Install In-Place
Write-Host "Building APK..." -ForegroundColor Cyan
apktool b $src -o "$root\waze_unsigned.apk"
zipalign -f -p 4 "$root\waze_unsigned.apk" "$root\waze_aligned.apk"
Write-Host "Signing with $root\waze_mod.jks (enter keystore password if prompted)..." -ForegroundColor Cyan
apksigner sign --ks "$root\waze_mod.jks" "$root\waze_aligned.apk"
apksigner verify "$root\waze_aligned.apk"
Write-Host "Installing in-place (preserves login & voice packs)..." -ForegroundColor Cyan
adb install -r -i "com.android.vending" "$root\waze_aligned.apk"
Write-Host "Done!" -ForegroundColor Green