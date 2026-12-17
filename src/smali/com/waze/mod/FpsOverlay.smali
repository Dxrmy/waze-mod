.class public Lcom/waze/mod/FpsOverlay;
.super Ljava/lang/Object;
.implements Landroid/app/Application$ActivityLifecycleCallbacks;
.implements Ljava/lang/Runnable;

.field private static instance:Lcom/waze/mod/FpsOverlay;
.field private static mainHandler:Landroid/os/Handler;
.field private static currentActivity:Ljava/lang/ref/WeakReference;
.field private static badgeView:Landroid/widget/TextView;
.field private static windowStart:J
.field private static frameCount:I
.field private static lastFps:I

.method public constructor <init>()V
    .locals 0
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V
    return-void
.end method

.method public static register(Landroid/app/Application;)V
    .locals 2
    if-nez p0, :cond_go
    return-void
    :cond_go
    sget-object v0, Lcom/waze/mod/FpsOverlay;->instance:Lcom/waze/mod/FpsOverlay;
    if-nez v0, :cond_done
    new-instance v0, Lcom/waze/mod/FpsOverlay;
    invoke-direct {v0}, Lcom/waze/mod/FpsOverlay;-><init>()V
    sput-object v0, Lcom/waze/mod/FpsOverlay;->instance:Lcom/waze/mod/FpsOverlay;
    new-instance v1, Landroid/os/Handler;
    invoke-static {}, Landroid/os/Looper;->getMainLooper()Landroid/os/Looper;
    move-result-object v0
    invoke-direct {v1, v0}, Landroid/os/Handler;-><init>(Landroid/os/Looper;)V
    sput-object v1, Lcom/waze/mod/FpsOverlay;->mainHandler:Landroid/os/Handler;
    sget-object v0, Lcom/waze/mod/FpsOverlay;->instance:Lcom/waze/mod/FpsOverlay;
    invoke-virtual {p0, v0}, Landroid/app/Application;->registerActivityLifecycleCallbacks(Landroid/app/Application$ActivityLifecycleCallbacks;)V
    :cond_done
    return-void
.end method

.method public static setVisible(Z)V
    .locals 2
    sget-object v0, Lcom/waze/mod/FpsOverlay;->mainHandler:Landroid/os/Handler;
    sget-object v1, Lcom/waze/mod/FpsOverlay;->instance:Lcom/waze/mod/FpsOverlay;
    if-eqz v0, :cond_done
    if-eqz v1, :cond_done
    invoke-virtual {v0, v1}, Landroid/os/Handler;->post(Ljava/lang/Runnable;)Z
    :cond_done
    return-void
.end method

.method public static onFrame(J)V
    .locals 6
    sget-wide v0, Lcom/waze/mod/FpsOverlay;->windowStart:J
    const-wide/16 v2, 0x0
    cmp-long v4, v0, v2
    if-nez v4, :cond_running
    sput-wide p0, Lcom/waze/mod/FpsOverlay;->windowStart:J
    const/4 v0, 0x1
    sput v0, Lcom/waze/mod/FpsOverlay;->frameCount:I
    return-void
    :cond_running
    sget v2, Lcom/waze/mod/FpsOverlay;->frameCount:I
    add-int/lit8 v2, v2, 0x1
    sput v2, Lcom/waze/mod/FpsOverlay;->frameCount:I
    sub-long v4, p0, v0
    const-wide/16 v0, 0x1f4
    cmp-long v3, v4, v0
    if-ltz v3, :cond_done
    int-to-long v0, v2
    const-wide/16 v2, 0x3e8
    mul-long/2addr v0, v2
    div-long/2addr v0, v4
    long-to-int v0, v0
    sput v0, Lcom/waze/mod/FpsOverlay;->lastFps:I
    const/4 v0, 0x0
    sput v0, Lcom/waze/mod/FpsOverlay;->frameCount:I
    sput-wide p0, Lcom/waze/mod/FpsOverlay;->windowStart:J
    sget-object v0, Lcom/waze/mod/FpsOverlay;->mainHandler:Landroid/os/Handler;
    sget-object v1, Lcom/waze/mod/FpsOverlay;->instance:Lcom/waze/mod/FpsOverlay;
    if-eqz v0, :cond_done
    if-eqz v1, :cond_done
    invoke-virtual {v0, v1}, Landroid/os/Handler;->post(Ljava/lang/Runnable;)Z
    :cond_done
    return-void
.end method

.method public run()V
    .locals 7
    :try_start_0
    sget-object v0, Lcom/waze/mod/FpsOverlay;->currentActivity:Ljava/lang/ref/WeakReference;
    if-nez v0, :cond_ref
    return-void
    :cond_ref
    invoke-virtual {v0}, Ljava/lang/ref/WeakReference;->get()Ljava/lang/Object;
    move-result-object v0
    check-cast v0, Landroid/app/Activity;
    if-eqz v0, :cond_done
    invoke-virtual {v0}, Landroid/app/Activity;->isFinishing()Z
    move-result v1
    if-eqz v1, :cond_alive
    return-void
    :cond_alive
    sget-boolean v1, Lcom/waze/mod/ModConfigHelper;->showFps:Z
    if-nez v1, :cond_show
    sget-object v1, Lcom/waze/mod/FpsOverlay;->badgeView:Landroid/widget/TextView;
    if-eqz v1, :cond_done
    const/16 v2, 0x8
    invoke-virtual {v1, v2}, Landroid/widget/TextView;->setVisibility(I)V
    return-void
    :cond_show
    const v1, 0x1020002
    invoke-virtual {v0, v1}, Landroid/app/Activity;->findViewById(I)Landroid/view/View;
    move-result-object v1
    instance-of v2, v1, Landroid/widget/FrameLayout;
    if-nez v2, :cond_root
    return-void
    :cond_root
    check-cast v1, Landroid/widget/FrameLayout;
    sget-object v2, Lcom/waze/mod/FpsOverlay;->badgeView:Landroid/widget/TextView;
    if-eqz v2, :cond_create
    invoke-virtual {v2}, Landroid/widget/TextView;->getParent()Landroid/view/ViewParent;
    move-result-object v3
    if-eq v3, v1, :cond_update
    instance-of v4, v3, Landroid/view/ViewGroup;
    if-eqz v4, :cond_create
    check-cast v3, Landroid/view/ViewGroup;
    invoke-virtual {v3, v2}, Landroid/view/ViewGroup;->removeView(Landroid/view/View;)V
    :cond_create
    new-instance v2, Landroid/widget/TextView;
    invoke-direct {v2, v0}, Landroid/widget/TextView;-><init>(Landroid/content/Context;)V
    const v3, -0xff0078
    invoke-virtual {v2, v3}, Landroid/widget/TextView;->setTextColor(I)V
    const v3, -0x50000000
    invoke-virtual {v2, v3}, Landroid/widget/TextView;->setBackgroundColor(I)V
    const/high16 v3, 0x41400000
    invoke-virtual {v2, v3}, Landroid/widget/TextView;->setTextSize(F)V
    sget-object v3, Landroid/graphics/Typeface;->DEFAULT_BOLD:Landroid/graphics/Typeface;
    invoke-virtual {v2, v3}, Landroid/widget/TextView;->setTypeface(Landroid/graphics/Typeface;)V
    const/16 v3, 0x12
    const/16 v4, 0x8
    invoke-virtual {v2, v3, v4, v3, v4}, Landroid/widget/TextView;->setPadding(IIII)V
    const/4 v3, 0x0
    invoke-virtual {v2, v3}, Landroid/widget/TextView;->setClickable(Z)V
    invoke-virtual {v2, v3}, Landroid/widget/TextView;->setFocusable(Z)V
    new-instance v3, Landroid/widget/FrameLayout$LayoutParams;
    const/4 v4, -0x2
    const/16 v5, 0x35
    invoke-direct {v3, v4, v4, v5}, Landroid/widget/FrameLayout$LayoutParams;-><init>(III)V
    const/16 v4, 0x8c
    iput v4, v3, Landroid/widget/FrameLayout$LayoutParams;->topMargin:I
    const/16 v4, 0x18
    iput v4, v3, Landroid/widget/FrameLayout$LayoutParams;->rightMargin:I
    invoke-virtual {v1, v2, v3}, Landroid/widget/FrameLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V
    sput-object v2, Lcom/waze/mod/FpsOverlay;->badgeView:Landroid/widget/TextView;
    :cond_update
    const/4 v3, 0x0
    invoke-virtual {v2, v3}, Landroid/widget/TextView;->setVisibility(I)V
    new-instance v3, Ljava/lang/StringBuilder;
    invoke-direct {v3}, Ljava/lang/StringBuilder;-><init>()V
    sget v4, Lcom/waze/mod/FpsOverlay;->lastFps:I
    invoke-virtual {v3, v4}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;
    const-string v4, " FPS"
    invoke-virtual {v3, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;
    invoke-virtual {v3}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;
    move-result-object v3
    invoke-virtual {v2, v3}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V
    :cond_done
    :try_end_0
    .catch Ljava/lang/Throwable; {:try_start_0 .. :try_end_0} :catch_0
    :catch_0
    return-void
.end method

.method public onActivityCreated(Landroid/app/Activity;Landroid/os/Bundle;)V
    .locals 0
    return-void
.end method

.method public onActivityStarted(Landroid/app/Activity;)V
    .locals 0
    return-void
.end method

.method public onActivityResumed(Landroid/app/Activity;)V
    .locals 1
    new-instance v0, Ljava/lang/ref/WeakReference;
    invoke-direct {v0, p1}, Ljava/lang/ref/WeakReference;-><init>(Ljava/lang/Object;)V
    sput-object v0, Lcom/waze/mod/FpsOverlay;->currentActivity:Ljava/lang/ref/WeakReference;
    sget-boolean v0, Lcom/waze/mod/ModConfigHelper;->showFps:Z
    if-eqz v0, :cond_done
    const/4 v0, 0x1
    invoke-static {v0}, Lcom/waze/mod/FpsOverlay;->setVisible(Z)V
    :cond_done
    return-void
.end method

.method public onActivityPaused(Landroid/app/Activity;)V
    .locals 0
    return-void
.end method

.method public onActivityStopped(Landroid/app/Activity;)V
    .locals 0
    return-void
.end method

.method public onActivitySaveInstanceState(Landroid/app/Activity;Landroid/os/Bundle;)V
    .locals 0
    return-void
.end method

.method public onActivityDestroyed(Landroid/app/Activity;)V
    .locals 2
    sget-object v0, Lcom/waze/mod/FpsOverlay;->badgeView:Landroid/widget/TextView;
    if-eqz v0, :cond_done
    invoke-virtual {v0}, Landroid/widget/TextView;->getContext()Landroid/content/Context;
    move-result-object v1
    if-ne v1, p1, :cond_done
    const/4 v0, 0x0
    sput-object v0, Lcom/waze/mod/FpsOverlay;->badgeView:Landroid/widget/TextView;
    :cond_done
    return-void
.end method
