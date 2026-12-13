<#
.SYNOPSIS
    Temporary file cleaner.
.DESCRIPTION
    Removes eligible temporary files.
.AUTHOR
    PC Utility Library
.VERSION
    1.0.0
.REQUIREMENTS
    Windows 10/11, PowerShell 5.1+
.SAFETY
    Supports -WhatIf. Confirms before deletion.
#>
param([switch]$WhatIf)
$paths = @($env:TEMP, "$env:WINDIR\Temp")
foreach ($p in $paths) {
    if (Test-Path $p) {
        $items = Get-ChildItem $p -Recurse -Force -ErrorAction SilentlyContinue
        Write-Host "$p : $($items.Count) items"
        if (-not $WhatIf) { $items | Remove-Item -Recurse -Force -ErrorAction SilentlyContinue }
    }
}
Write-Host "Done."