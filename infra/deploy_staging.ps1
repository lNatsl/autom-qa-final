param([string]$ImageTag="autom-qa-final:1.0.0")
$ErrorActionPreference = "Stop"
Write-Host "Deploy STAGING con imagen: $ImageTag"
docker pull $ImageTag 2>$null
docker stop app 2>$null | Out-Null
docker rm app 2>$null | Out-Null
docker run -d --name app -p 8080:8080 $ImageTag | Out-Null
Write-Host "OK: Staging arriba en http://localhost:8080"
