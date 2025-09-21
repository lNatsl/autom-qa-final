param([string]$BlueTag="autom-qa-final:blue",
      [string]$GreenTag="autom-qa-final:green",
      [ValidateSet("Blue","Green")] [string]$Target = "Green")
$ErrorActionPreference = "Stop"
Write-Host "Blue=$BlueTag, Green=$GreenTag, Target=$Target"
docker run -d --name app-green -p 8081:8080 $GreenTag 2>$null | Out-Null
Start-Sleep -Seconds 2
Write-Host "Simulando switch de tráfico: :8081 -> :8080"
docker stop app 2>$null | Out-Null
docker rm app 2>$null | Out-Null
docker rename app-green app 2>$null
docker container ls --format "table {{.Names}}\t{{.Ports}}"
Write-Host "Switch completado"
