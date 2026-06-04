param(
  [switch]$Detached,
  [switch]$SkipBadIpsPublish
)

$ErrorActionPreference = "Stop"
$root = Split-Path -Parent $MyInvocation.MyCommand.Path

if (-not $SkipBadIpsPublish) {
  $badIpsBuild = Join-Path (Join-Path $root "ipchecker-findbadips") "build.ps1"
  & $badIpsBuild
}

$composeArgs = @("up", "--build")
if ($Detached) {
  $composeArgs += "-d"
}

if (Get-Command "docker-compose" -ErrorAction SilentlyContinue) {
  & docker-compose @composeArgs
} else {
  & docker compose @composeArgs
}
