<#
.SYNOPSIS
    DNS diagnostics.
.DESCRIPTION
    Tests DNS resolution and identifies lookup failures.
.AUTHOR
    PC Utility Library
.VERSION
    1.0.0
.REQUIREMENTS
    Windows 10/11, PowerShell 5.1+
.SAFETY
    Read-only.
#>
param([string]$Host='example.com')
Resolve-DnsName $Host -ErrorAction SilentlyContinue | Format-Table -AutoSize