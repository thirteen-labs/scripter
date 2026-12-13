# toggle-theme.ps1 — toggles Windows between dark and light mode.
# Run: powershell -ExecutionPolicy Bypass -File windows\toggle-theme.ps1

$key = "HKCU:\Software\Microsoft\Windows\CurrentVersion\Themes\Personalize"
$cur = (Get-ItemProperty -Path $key -Name AppsUseLightTheme).AppsUseLightTheme
$new = if ($cur -eq 1) { 0 } else { 1 }
Set-ItemProperty -Path $key -Name AppsUseLightTheme -Value $new
Set-ItemProperty -Path $key -Name SystemUsesLightTheme -Value $new
$mode = if ($new -eq 1) { "Light" } else { "Dark" }
Write-Host "Switched to $mode mode. Sign out/in may be needed."
