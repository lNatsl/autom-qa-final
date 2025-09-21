param([string]$StableTag="autom-qa-final:stable")
$ErrorActionPreference = "Stop"
Write-Host "Rollback a imagen estable: $StableTag"
docker stop app 2>$null | Out-Null
docker rm app 2>$null | Out-Null
docker run -d --name app -p 8080:8080 $StableTag | Out-Null
Write-Host "OK: rollback completado"
