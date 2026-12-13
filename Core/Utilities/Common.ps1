# Common.ps1 — shared helpers for PC Utility Library scripts.
# Usage: . .\Core\Utilities\Common.ps1

function Test-Admin {
    ([Security.Principal.WindowsPrincipal][Security.Principal.WindowsIdentity]::GetCurrent()).IsInRole([Security.Principal.WindowsBuiltInRole]::Administrator)
}

function Confirm-Action {
    param([string]$Message)
    $ans = Read-Host "$Message (y/N)"
    return $ans -match '^[yY]$'
}