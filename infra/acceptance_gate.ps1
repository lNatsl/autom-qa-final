$ErrorActionPreference = "Stop"
Write-Host "Running Acceptance Gate..."
Start-Sleep -Seconds 2
try {
  $response = (Invoke-WebRequest -Uri "http://localhost:8080/actuator/health" -UseBasicParsing -TimeoutSec 10).Content
} catch {
  Write-Error "No se pudo consultar healthcheck: $_"
  exit 1
}
if ($response -notmatch '"status"\s*:\s*"UP"') {
  Write-Error "Healthcheck DOWN. Respuesta: $response"
  exit 1
}
cmd /c "mvn -B -Dtest=""**/*E2E.java"" -DfailIfNoTests=false test"
if ($LASTEXITCODE -ne 0) {
  Write-Error "E2E fallaron"
  exit 1
}
Write-Host "Acceptance Gate PASSED"
