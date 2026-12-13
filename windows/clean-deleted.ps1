# clean-deleted.ps1 — wipe traces of deleted files and their markers on Windows.
# Run as Administrator: powershell -ExecutionPolicy Bypass -File windows\clean-deleted.ps1
# WARNING: destructive. Clears Recycle Bin, temp files, shadow copies, free space, and USN journal.

param(
    [switch]$Force
)

# Require admin
$isAdmin = ([Security.Principal.WindowsPrincipal][Security.Principal.WindowsIdentity]::GetCurrent()).IsInRole([Security.Principal.WindowsBuiltInRole]::Administrator)
if (-not $isAdmin) {
    Write-Error "Run this script as Administrator."
    exit 1
}

if (-not $Force) {
    $answer = Read-Host "This will permanently wipe deleted-file traces. Continue? (y/N)"
    if ($answer -notmatch '^[yY]$') { Write-Host "Cancelled."; exit 0 }
}

# 1. Empty Recycle Bin
try {
    Clear-RecycleBin -Force -ErrorAction Stop
    Write-Host "Recycle Bin emptied."
} catch {
    # Fallback for systems where Clear-RecycleBin fails
    Get-PSDrive -PSProvider FileSystem | ForEach-Object {
        $rb = Join-Path $_.Root '$Recycle.Bin'
        if (Test-Path $rb) {
            Get-ChildItem -Path $rb -Force -ErrorAction SilentlyContinue | Remove-Item -Recurse -Force -ErrorAction SilentlyContinue
        }
    }
    Write-Host "Recycle Bin cleared."
}

# 2. Clear temp folders
$tempPaths = @($env:TEMP, "$env:WINDIR\Temp", "$env:LOCALAPPDATA\Temp")
foreach ($p in $tempPaths) {
    if (Test-Path $p) {
        Get-ChildItem -Path $p -Recurse -Force -ErrorAction SilentlyContinue | Remove-Item -Recurse -Force -ErrorAction SilentlyContinue
        Write-Host "Cleared: $p"
    }
}

# 3. Delete volume shadow copies
try { vssadmin delete shadows /all /quiet | Out-Null; Write-Host "Shadow copies deleted." } catch { Write-Warning "Shadow copies: $_" }

# 4. Wipe free space (cipher built into Windows)
$drive = (Get-Location).Drive.Name
if (-not $drive) { $drive = "C" }
Write-Host "Wiping free space on $drive`: (this may take a while)..."
cipher /w:"$drive`:\" | Out-Null
Write-Host "Free space wiped."

# 5. Clear USN journal (file change log)
try { fsutil usn deletejournal /d "$drive`:" | Out-Null; Write-Host "USN journal cleared." } catch { Write-Warning "USN journal: $_" }

Write-Host "Done."
