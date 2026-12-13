<#
.SYNOPSIS
    Verifies post-cutover TCP reachability for Web and PostgreSQL tiers.
#>
param(
    [Parameter(Mandatory = $true)]
    [string]$WebHost,
    [Parameter(Mandatory = $true)]
    [string]$DbHost,
    [int]$WebPort = 80,
    [int]$DbPort = 5432
)

$ErrorActionPreference = "Stop"

$webTest = Test-NetConnection -ComputerName $WebHost -Port $WebPort -WarningAction SilentlyContinue
$dbTest  = Test-NetConnection -ComputerName $DbHost  -Port $DbPort  -WarningAction SilentlyContinue

[PSCustomObject]@{
    Target      = "Web Tier ($WebHost`:$WebPort)"
    TcpSuccess  = $webTest.TcpTestSucceeded
}, [PSCustomObject]@{
    Target      = "DB Tier ($DbHost`:$DbPort)"
    TcpSuccess  = $dbTest.TcpTestSucceeded
} | Format-Table -AutoSize
