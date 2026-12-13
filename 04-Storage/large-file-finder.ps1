<#
.SYNOPSIS
    Large file finder.
.DESCRIPTION
    Finds files exceeding a specified size.
.AUTHOR
    PC Utility Library
.VERSION
    1.0.0
.REQUIREMENTS
    Windows 10/11, PowerShell 5.1+
.SAFETY
    Read-only.
#>
param([string]$Path='.', [int]$MinMB=100)
Get-ChildItem $Path -Recurse -File -ErrorAction SilentlyContinue | Where-Object { $_.Length -gt ($MinMB*1MB) } | Select-Object FullName, @{N='Size(MB)';E={[math]::Round($_.Length/1MB,1)}} | Sort-Object 'Size(MB)' -Descending | Format-Table -AutoSize