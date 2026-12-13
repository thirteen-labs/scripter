# backup-folder.ps1 — zips a folder into a date-stamped archive.
# Run: powershell -ExecutionPolicy Bypass -File windows\backup-folder.ps1 -Source C:\data -Dest C:\backups

param(
    [Parameter(Mandatory=$true)][string]$Source,
    [string]$Dest = "$env:USERPROFILE\Desktop"
)

if (-not (Test-Path $Source)) { Write-Error "Source not found: $Source"; exit 1 }
if (-not (Test-Path $Dest)) { New-Item -ItemType Directory -Path $Dest | Out-Null }

$stamp = Get-Date -Format "yyyy-MM-dd_HHmmss"
$name = Split-Path $Source -Leaf
$out = Join-Path $Dest "$name-$stamp.zip"
Compress-Archive -Path "$Source\*" -DestinationPath $out -Force
Write-Host "Created: $out"
