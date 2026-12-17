param(
    [string]$AdbTarget = "192.168.1.160:40277",
    [int]$DelaySeconds = 8,
    [int]$StartAt = 1
)

$readmeUrl = "https://raw.githubusercontent.com/pipeeeeees/waze-voicepack-links/main/README.md"
Write-Host "Fetching voicepack list from GitHub..."
$readme = Invoke-RestMethod -Uri $readmeUrl

$packs = @()
foreach ($line in ($readme -split "`n")) {
    if ($line -match '^\|\s*([^|]+?)\s*\|\s*\[Link\]\((https://waze\.com/ul\?acvp=[^)]+)\)') {
        $packs += [PSCustomObject]@{
            Name = $Matches[1].Trim()
            Url  = $Matches[2].Trim()
        }
    }
}

Write-Host "Found $($packs.Count) voicepacks. Connecting to $AdbTarget..."
adb connect $AdbTarget | Out-Null

for ($i = $StartAt - 1; $i -lt $packs.Count; $i++) {
    $num = $i + 1
    $pack = $packs[$i]
    if ($pack.Url -match 'acvp=([^&]+)') {
        $id = $Matches[1]
        $status = try { (Invoke-WebRequest -Uri "https://voice-prompts-ipv6.waze.com/$id.tar.gz" -Method Head -UseBasicParsing -ErrorAction Stop).StatusCode } catch { 403 }
        if ($status -ne 200) {
            Write-Host "[$num/$($packs.Count)] SKIP (HTTP $status): $($pack.Name)" -ForegroundColor DarkGray
            continue
        }
    }
    Write-Host "[$num/$($packs.Count)] $($pack.Name) -> $($pack.Url)" -ForegroundColor Cyan
    adb -s $AdbTarget shell am start -a android.intent.action.VIEW -d "$($pack.Url)" com.waze | Out-Null
    if ($num -lt $packs.Count) {
        Start-Sleep -Seconds $DelaySeconds
    }
}

Write-Host "Done!" -ForegroundColor Green
