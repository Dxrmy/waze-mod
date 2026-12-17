$ErrorActionPreference = "Stop"
$root   = "C:\Users\kmric\waze_mod"
$src    = "$root\waze_src"
$bt     = "C:\Android\Sdk\build-tools\34.0.0"

Write-Host "Building Phase B: Stop Sign Zoom Cutoff + Bearing Cone + Soft Chime..." -ForegroundColor Cyan
apktool b $src -o "$root\waze_unsigned.apk"
if ($LASTEXITCODE -ne 0) { throw "apktool b failed" }
& "$bt\zipalign.exe" -f -p 4 "$root\waze_unsigned.apk" "$root\waze_aligned.apk"
& "$bt\apksigner.bat" sign --ks "$root\waze_mod.jks" --ks-pass pass:wazemod123 "$root\waze_aligned.apk"
& "$bt\apksigner.bat" verify "$root\waze_aligned.apk"

$dev = (adb devices | Select-String '^\S+\s+device$' | ForEach-Object { ($_ -split '\s+')[0] } | Select-Object -First 1)
if ($dev) {
    adb -s $dev install -r -i "com.android.vending" "$root\waze_aligned.apk"
}
