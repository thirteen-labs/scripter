<#
.SYNOPSIS
    Restore point manager.
.DESCRIPTION
    Creates and lists available system restore points.
.AUTHOR
    PC Utility Library
.VERSION
    1.0.0
.REQUIREMENTS
    Windows 10/11, PowerShell 5.1+ (admin)
.SAFETY
    Requires confirmation.
#>
param([switch]$Create)
if ($Create) {
    $ans = Read-Host "Create restore point? (y/N)"
    if ($ans -match '^[yY]$') {
        Checkpoint-Computer -Description "PC-Utility-Library" -RestorePointType "MODIFY_SETTINGS" -ErrorAction SilentlyContinue
        Write-Host "Done."
    }
} else {
    Get-ComputerRestorePoint -ErrorAction SilentlyContinue | Select-Object -First 10 Description, CreationTime | Format-Table -AutoSize
}