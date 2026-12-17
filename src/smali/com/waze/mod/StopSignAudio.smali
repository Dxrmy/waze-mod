.class public Lcom/waze/mod/StopSignAudio;
.super Ljava/lang/Object;
.implements Landroid/media/MediaPlayer$OnCompletionListener;

.field private static activePlayer:Landroid/media/MediaPlayer;
.field private static activeAm:Landroid/media/AudioManager;
.field private static activeReq:Landroid/media/AudioFocusRequest;
.field private static cooldowns:Ljava/util/concurrent/ConcurrentHashMap;
.field private static instance:Lcom/waze/mod/StopSignAudio;

.method static constructor <clinit>()V
    .locals 1
    new-instance v0, Ljava/util/concurrent/ConcurrentHashMap;
    invoke-direct {v0}, Ljava/util/concurrent/ConcurrentHashMap;-><init>()V
    sput-object v0, Lcom/waze/mod/StopSignAudio;->cooldowns:Ljava/util/concurrent/ConcurrentHashMap;
    new-instance v0, Lcom/waze/mod/StopSignAudio;
    invoke-direct {v0}, Lcom/waze/mod/StopSignAudio;-><init>()V
    sput-object v0, Lcom/waze/mod/StopSignAudio;->instance:Lcom/waze/mod/StopSignAudio;
    return-void
.end method

.method public constructor <init>()V
    .locals 0
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V
    return-void
.end method

.method public static evalBearingAndDist(IIIIF[F)Z
    .locals 10
    const-wide v8, 0x412e848000000000L
    int-to-double v0, p0
    div-double/2addr v0, v8
    int-to-double v2, p1
    div-double/2addr v2, v8
    int-to-double v4, p2
    div-double/2addr v4, v8
    int-to-double v6, p3
    div-double/2addr v6, v8
    move-object v8, p5
    invoke-static/range {v0 .. v8}, Landroid/location/Location;->distanceBetween(DDDD[F)V
    const/4 v0, 0x1
    aget v1, p5, v0
    sub-float/2addr v1, p4
    const/high16 v2, 0x43b40000
    rem-float/2addr v1, v2
    const/high16 v3, 0x43340000
    cmpl-float v4, v1, v3
    if-lez v4, :chk_neg
    sub-float/2addr v1, v2
    goto :chk_abs
    :chk_neg
    const/high16 v3, -0x3ccc0000
    cmpg-float v4, v1, v3
    if-gez v4, :chk_abs
    add-float/2addr v1, v2
    :chk_abs
    invoke-static {v1}, Ljava/lang/Math;->abs(F)F
    move-result v1
    const/high16 v2, 0x420c0000
    cmpg-float v1, v1, v2
    if-gtz v1, :not_ahead
    return v0
    :not_ahead
    const/4 v0, 0x0
    return v0
.end method

.method public static checkAndChime(Landroid/content/Context;JFZF)V
    .locals 8
    sget-boolean v0, Lcom/waze/mod/ModConfigHelper;->stopChime:Z
    if-eqz v0, :done
    if-eqz p4, :done
    const v0, 0x400ccccd
    cmpl-float v0, p5, v0
    if-lez v0, :done
    const/high16 v0, 0x43160000
    cmpg-float v0, p3, v0
    if-gtz v0, :done
    invoke-static {}, Landroid/os/SystemClock;->elapsedRealtime()J
    move-result-wide v0
    invoke-static {p1, p2}, Ljava/lang/Long;->valueOf(J)Ljava/lang/Long;
    move-result-object v2
    sget-object v3, Lcom/waze/mod/StopSignAudio;->cooldowns:Ljava/util/concurrent/ConcurrentHashMap;
    invoke-virtual {v3, v2}, Ljava/util/concurrent/ConcurrentHashMap;->get(Ljava/lang/Object;)Ljava/lang/Object;
    move-result-object v3
    check-cast v3, Ljava/lang/Long;
    if-eqz v3, :do_chime
    invoke-virtual {v3}, Ljava/lang/Long;->longValue()J
    move-result-wide v3
    sub-long v3, v0, v3
    const-wide/32 v5, 0x1d4c0
    cmp-long v3, v3, v5
    if-gez v3, :do_chime
    return-void
    :do_chime
    sget-object v3, Lcom/waze/mod/StopSignAudio;->cooldowns:Ljava/util/concurrent/ConcurrentHashMap;
    invoke-static {v0, v1}, Ljava/lang/Long;->valueOf(J)Ljava/lang/Long;
    move-result-object v0
    invoke-virtual {v3, v2, v0}, Ljava/util/concurrent/ConcurrentHashMap;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;
    invoke-static {p0}, Lcom/waze/mod/StopSignAudio;->playDefaultChime(Landroid/content/Context;)V
    :done
    return-void
.end method

.method private static stopCurrent()V
    .locals 3
    :try_start_0
    sget-object v0, Lcom/waze/mod/StopSignAudio;->activePlayer:Landroid/media/MediaPlayer;
    const/4 v1, 0x0
    if-eqz v0, :no_mp
    sput-object v1, Lcom/waze/mod/StopSignAudio;->activePlayer:Landroid/media/MediaPlayer;
    invoke-virtual {v0}, Landroid/media/MediaPlayer;->stop()V
    invoke-virtual {v0}, Landroid/media/MediaPlayer;->release()V
    :no_mp
    sget-object v0, Lcom/waze/mod/StopSignAudio;->activeAm:Landroid/media/AudioManager;
    sget-object v2, Lcom/waze/mod/StopSignAudio;->activeReq:Landroid/media/AudioFocusRequest;
    if-eqz v0, :no_af
    if-eqz v2, :no_af
    sput-object v1, Lcom/waze/mod/StopSignAudio;->activeReq:Landroid/media/AudioFocusRequest;
    invoke-virtual {v0, v2}, Landroid/media/AudioManager;->abandonAudioFocusRequest(Landroid/media/AudioFocusRequest;)I
    :no_af
    :try_end_0
    .catch Ljava/lang/Throwable; {:try_start_0 .. :try_end_0} :catch_0
    :catch_0
    return-void
.end method

.method private static prepareAudio(Landroid/content/Context;)Landroid/media/AudioAttributes;
    .locals 4
    new-instance v0, Landroid/media/AudioAttributes$Builder;
    invoke-direct {v0}, Landroid/media/AudioAttributes$Builder;-><init>()V
    const/16 v1, 0xc
    invoke-virtual {v0, v1}, Landroid/media/AudioAttributes$Builder;->setUsage(I)Landroid/media/AudioAttributes$Builder;
    const/4 v1, 0x1
    invoke-virtual {v0, v1}, Landroid/media/AudioAttributes$Builder;->setContentType(I)Landroid/media/AudioAttributes$Builder;
    invoke-virtual {v0}, Landroid/media/AudioAttributes$Builder;->build()Landroid/media/AudioAttributes;
    move-result-object v0
    :try_start_0
    const-string v1, "audio"
    invoke-virtual {p0, v1}, Landroid/content/Context;->getSystemService(Ljava/lang/String;)Ljava/lang/Object;
    move-result-object v1
    check-cast v1, Landroid/media/AudioManager;
    if-eqz v1, :done_af
    new-instance v2, Landroid/media/AudioFocusRequest$Builder;
    const/4 v3, 0x3
    invoke-direct {v2, v3}, Landroid/media/AudioFocusRequest$Builder;-><init>(I)V
    invoke-virtual {v2, v0}, Landroid/media/AudioFocusRequest$Builder;->setAudioAttributes(Landroid/media/AudioAttributes;)Landroid/media/AudioFocusRequest$Builder;
    invoke-virtual {v2}, Landroid/media/AudioFocusRequest$Builder;->build()Landroid/media/AudioFocusRequest;
    move-result-object v2
    invoke-virtual {v1, v2}, Landroid/media/AudioManager;->requestAudioFocus(Landroid/media/AudioFocusRequest;)I
    sput-object v1, Lcom/waze/mod/StopSignAudio;->activeAm:Landroid/media/AudioManager;
    sput-object v2, Lcom/waze/mod/StopSignAudio;->activeReq:Landroid/media/AudioFocusRequest;
    :done_af
    :try_end_0
    .catch Ljava/lang/Throwable; {:try_start_0 .. :try_end_0} :catch_0
    :catch_0
    return-object v0
.end method

.method public static declared-synchronized playAssetSound(Landroid/content/Context;Ljava/lang/String;)V
    .locals 7
    const-class v0, Lcom/waze/mod/StopSignAudio;
    monitor-enter v0
    if-eqz p0, :done
    if-nez p1, :go
    :done
    monitor-exit v0
    return-void
    :go
    :try_start_0
    new-instance v1, Ljava/lang/StringBuilder;
    const-string v2, "mod_snd_"
    invoke-direct {v1, v2}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V
    invoke-virtual {p1}, Ljava/lang/String;->hashCode()I
    move-result v2
    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;
    const-string v2, ".mp3"
    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;
    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;
    move-result-object v2
    new-instance v1, Ljava/io/File;
    invoke-virtual {p0}, Landroid/content/Context;->getFilesDir()Ljava/io/File;
    move-result-object v3
    invoke-direct {v1, v3, v2}, Ljava/io/File;-><init>(Ljava/io/File;Ljava/lang/String;)V
    invoke-virtual {v1}, Ljava/io/File;->exists()Z
    move-result v2
    if-nez v2, :play_f
    invoke-virtual {p0}, Landroid/content/Context;->getAssets()Landroid/content/res/AssetManager;
    move-result-object v2
    invoke-virtual {v2, p1}, Landroid/content/res/AssetManager;->open(Ljava/lang/String;)Ljava/io/InputStream;
    move-result-object v2
    new-instance v3, Ljava/io/FileOutputStream;
    invoke-direct {v3, v1}, Ljava/io/FileOutputStream;-><init>(Ljava/io/File;)V
    const/16 v4, 0x1000
    new-array v4, v4, [B
    :copy_loop
    invoke-virtual {v2, v4}, Ljava/io/InputStream;->read([B)I
    move-result v5
    const/4 v6, -0x1
    if-eq v5, v6, :copy_done
    const/4 v6, 0x0
    invoke-virtual {v3, v4, v6, v5}, Ljava/io/FileOutputStream;->write([BII)V
    goto :copy_loop
    :copy_done
    invoke-virtual {v3}, Ljava/io/FileOutputStream;->close()V
    invoke-virtual {v2}, Ljava/io/InputStream;->close()V
    :play_f
    invoke-virtual {v1}, Ljava/io/File;->getAbsolutePath()Ljava/lang/String;
    move-result-object v1
    invoke-static {p0, v1}, Lcom/waze/mod/StopSignAudio;->playVoiceFile(Landroid/content/Context;Ljava/lang/String;)V
    :try_end_0
    .catch Ljava/lang/Throwable; {:try_start_0 .. :try_end_0} :catch_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0
    :catch_0
    monitor-exit v0
    return-void
    :catchall_0
    move-exception v1
    monitor-exit v0
    throw v1
.end method

.method public static declared-synchronized playDefaultChime(Landroid/content/Context;)V
    .locals 4
    const-class v0, Lcom/waze/mod/StopSignAudio;
    monitor-enter v0
    if-nez p0, :go
    monitor-exit v0
    return-void
    :go
    :try_start_0
    const-string v1, "waze_mod_prefs"
    const/4 v2, 0x0
    invoke-virtual {p0, v1, v2}, Landroid/content/Context;->getSharedPreferences(Ljava/lang/String;I)Landroid/content/SharedPreferences;
    move-result-object v1
    const-string v2, "mod_chime_file"
    const-string v3, "ping2.mp3"
    invoke-interface {v1, v2, v3}, Landroid/content/SharedPreferences;->getString(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;
    move-result-object v1
    if-eqz v1, :def_f
    invoke-virtual {v1}, Ljava/lang/String;->trim()Ljava/lang/String;
    move-result-object v1
    invoke-virtual {v1}, Ljava/lang/String;->isEmpty()Z
    move-result v2
    if-eqz v2, :has_f
    :def_f
    const-string v1, "ping2.mp3"
    :has_f
    new-instance v2, Ljava/lang/StringBuilder;
    const-string v3, "res/sound/common/"
    invoke-direct {v2, v3}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V
    invoke-virtual {v2, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;
    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;
    move-result-object v1
    invoke-static {p0, v1}, Lcom/waze/mod/StopSignAudio;->playAssetSound(Landroid/content/Context;Ljava/lang/String;)V
    :try_end_0
    .catch Ljava/lang/Throwable; {:try_start_0 .. :try_end_0} :catch_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0
    :catch_0
    monitor-exit v0
    return-void
    :catchall_0
    move-exception v1
    monitor-exit v0
    throw v1
.end method

.method public static declared-synchronized playVoiceFile(Landroid/content/Context;Ljava/lang/String;)V
    .locals 4
    const-class v0, Lcom/waze/mod/StopSignAudio;
    monitor-enter v0
    if-eqz p0, :done
    if-nez p1, :go
    :done
    monitor-exit v0
    return-void
    :go
    :try_start_0
    invoke-static {}, Lcom/waze/mod/StopSignAudio;->stopCurrent()V
    invoke-static {p0}, Lcom/waze/mod/StopSignAudio;->prepareAudio(Landroid/content/Context;)Landroid/media/AudioAttributes;
    move-result-object v1
    new-instance v2, Landroid/media/MediaPlayer;
    invoke-direct {v2}, Landroid/media/MediaPlayer;-><init>()V
    invoke-virtual {v2, v1}, Landroid/media/MediaPlayer;->setAudioAttributes(Landroid/media/AudioAttributes;)V
    invoke-virtual {v2, p1}, Landroid/media/MediaPlayer;->setDataSource(Ljava/lang/String;)V
    sget-object v1, Lcom/waze/mod/StopSignAudio;->instance:Lcom/waze/mod/StopSignAudio;
    invoke-virtual {v2, v1}, Landroid/media/MediaPlayer;->setOnCompletionListener(Landroid/media/MediaPlayer$OnCompletionListener;)V
    invoke-virtual {v2}, Landroid/media/MediaPlayer;->prepare()V
    sput-object v2, Lcom/waze/mod/StopSignAudio;->activePlayer:Landroid/media/MediaPlayer;
    invoke-virtual {v2}, Landroid/media/MediaPlayer;->start()V
    :try_end_0
    .catch Ljava/lang/Throwable; {:try_start_0 .. :try_end_0} :catch_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0
    :catch_0
    monitor-exit v0
    return-void
    :catchall_0
    move-exception v1
    monitor-exit v0
    throw v1
.end method

.method public onCompletion(Landroid/media/MediaPlayer;)V
    .locals 0
    invoke-static {}, Lcom/waze/mod/StopSignAudio;->stopCurrent()V
    return-void
.end method
