<#
.SYNOPSIS
    Windows activation check.
.DESCRIPTION
    Checks Windows activation status.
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
cscript //nologo "$env:WINDIR\System32\slmgr.vbs" /xpr 2>$null