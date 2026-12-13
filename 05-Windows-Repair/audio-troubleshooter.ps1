<#
.SYNOPSIS
    Audio troubleshooter.
.DESCRIPTION
    Diagnoses common Windows audio service and device problems.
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
Get-Service Audiosrv, AudioEndpointBuilder | Select-Object Name, Status
Get-PnpDevice -Class MEDIA -ErrorAction SilentlyContinue | Select-Object FriendlyName, Status