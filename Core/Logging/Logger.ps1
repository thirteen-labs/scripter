# Logger.ps1 — simple logging helper for PC Utility Library scripts.
# Usage: . .\Core\Logging\Logger.ps1; Write-Log "message"

function Write-Log {
    param([string]$Message, [string]$Level='INFO')
    $ts = Get-Date -Format "yyyy-MM-dd HH:mm:ss"
    $line = "[$ts] [$Level] $Message"
    Write-Host $line
    $logDir = Join-Path $env:TEMP 'PCUtilityLibrary'
    if (-not (Test-Path $logDir)) { New-Item -ItemType Directory -Path $logDir | Out-Null }
    Add-Content -Path (Join-Path $logDir 'app.log') -Value $line
}