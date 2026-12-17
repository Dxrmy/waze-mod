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
