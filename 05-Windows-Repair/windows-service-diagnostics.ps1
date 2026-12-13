<#
.SYNOPSIS
    Windows service diagnostics.
.DESCRIPTION
    Checks the status of important Windows services.
.AUTHOR
    PC Utility Library
.VERSION
    1.0.0
.REQUIREMENTS
    Windows 10/11, PowerShell 5.1+
.SAFETY
    Read-only.
#>
param([switch]$WhatIf)
$svcs = 'wuauserv','bits','cryptsvc','Spooler','AudioEndpointBuilder','BFE','Dnscache'
Get-Service $svcs -ErrorAction SilentlyContinue | Select-Object Name, Status, StartType | Format-Table -AutoSize