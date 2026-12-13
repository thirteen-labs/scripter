<#
.SYNOPSIS
    Port connection checker.
.DESCRIPTION
    Checks whether specified remote ports are reachable. Supports multiple hosts and ports.
.AUTHOR
    PC Utility Library
.VERSION
    1.1.0
.REQUIREMENTS
    Windows 10/11, PowerShell 5.1+
.SAFETY
    Read-only.
#>
[CmdletBinding()]
param(
    [string[]]$Target = @('example.com'),
    [int[]]$Port = @(80, 443),
    [int]$TimeoutMs = 3000
)

Write-Host "=== Port Connection Checker ===" -ForegroundColor Cyan
$results = foreach ($t in $Target) {
    foreach ($p in $Port) {
        $client = New-Object System.Net.Sockets.TcpClient
        $sw = [System.Diagnostics.Stopwatch]::StartNew()
        try {
            $iar = $client.BeginConnect($t, $p, $null, $null)
            $ok = $iar.AsyncWaitHandle.WaitOne($TimeoutMs, $false)
            if ($ok -and $client.Connected) {
                $client.EndConnect($iar)
                $status = "OPEN"
            } else {
                $status = "CLOSED/FILTERED"
            }
        } catch {
            $status = "ERROR: $($_.Exception.Message)"
        } finally {
            $client.Close()
            $sw.Stop()
        }
        [PSCustomObject]@{
            Target = $t
            Port = $p
            Status = $status
            TimeMs = $sw.ElapsedMilliseconds
        }
    }
}
$results | Format-Table -AutoSize
$open = ($results | Where-Object { $_.Status -eq 'OPEN' }).Count
Write-Host "Open: $open / $($results.Count)"
Write-Host "=== Done ===" -ForegroundColor Cyan