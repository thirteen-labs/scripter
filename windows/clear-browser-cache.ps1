# clear-browser-cache.ps1 — clears cache and temp files for Chrome, Edge, and Firefox.
# Run: powershell -ExecutionPolicy Bypass -File windows\clear-browser-cache.ps1

$paths = @(
    "$env:LOCALAPPDATA\Google\Chrome\User Data\Default\Cache",
    "$env:LOCALAPPDATA\Google\Chrome\User Data\Default\Code Cache",
    "$env:LOCALAPPDATA\Microsoft\Edge\User Data\Default\Cache",
    "$env:LOCALAPPDATA\Microsoft\Edge\User Data\Default\Code Cache",
    "$env:APPDATA\Mozilla\Firefox\Profiles"
)

foreach ($p in $paths) {
    if (Test-Path $p) {
        if ($p -like "*Profiles") {
            Get-ChildItem $p -Directory | ForEach-Object {
                $cache = Join-Path $_.FullName "cache2"
                if (Test-Path $cache) { Remove-Item "$cache\*" -Recurse -Force -ErrorAction SilentlyContinue }
            }
        } else {
            Remove-Item "$p\*" -Recurse -Force -ErrorAction SilentlyContinue
        }
        Write-Host "Cleared: $p"
    }
}
Write-Host "Done."
