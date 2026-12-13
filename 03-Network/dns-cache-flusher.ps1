<#
.SYNOPSIS
    DNS cache flusher.
.DESCRIPTION
    Flushes the Windows DNS resolver cache.
.AUTHOR
    PC Utility Library
.VERSION
    1.0.0
.REQUIREMENTS
    Windows 10/11, PowerShell 5.1+ (admin)
.SAFETY
    Non-destructive.
#>
param([switch]$WhatIf)
ipconfig /flushdns