<#
.SYNOPSIS
    File extension analyzer.
.DESCRIPTION
    Reports file types and their storage usage.
.AUTHOR
    PC Utility Library
.VERSION
    1.0.0
.REQUIREMENTS
    Windows 10/11, PowerShell 5.1+
.SAFETY
    Read-only.
#>
param([string]$Path='.')
Get-ChildItem $Path -Recurse -File -ErrorAction SilentlyContinue | Group-Object Extension | Select-Object Name, Count, @{N='SizeMB';E={[math]::Round(($_.Group | Measure-Object Length -Sum).Sum/1MB,1)}} | Sort-Object SizeMB -Descending | Format-Table -AutoSize