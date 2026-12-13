# disk-space.ps1 — shows free space per drive and warns when low.
# Run: powershell -ExecutionPolicy Bypass -File windows\disk-space.ps1

param([int]$WarnGB = 10)

Get-PSDrive -PSProvider FileSystem | ForEach-Object {
    $freeGB = [math]::Round($_.Free / 1GB, 2)
    $totalGB = [math]::Round(($_.Free + $_.Used) / 1GB, 2)
    $status = if ($freeGB -lt $WarnGB) { "LOW" } else { "OK" }
    Write-Host "$($_.Name): $freeGB GB free of $totalGB GB [$status]"
}
