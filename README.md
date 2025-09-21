# Examen Final Automatización — Windows + IntelliJ

## Requisitos
- Windows 10/11, **JDK 17**, **Maven 3.9+**, **Docker Desktop (WSL2)**, IntelliJ IDEA.

## Ejecutar local
```powershell
mvn -q test
mvn -q -DskipTests package
java -jar target/autom-qa-final-1.0.0.jar
# Verificar: http://localhost:8080/actuator/health -> {"status":"UP"}
```

## CI (GitHub Actions)
Workflow en `.github/workflows/ci.yml` (runner `windows-latest`): build + unit + integration y artifact Surefire.

## Docker (build de imagen)
```powershell
docker build -t autom-qa-final:1.0.0 .
docker tag autom-qa-final:1.0.0 autom-qa-final:stable
```

## CD local (staging) + Acceptance Gate + Rollback/Blue-Green
```powershell
.\infra\deploy_staging.ps1 -ImageTag "autom-qa-final:1.0.0"
.\infra\acceptance_gate.ps1
# Si falla:
.\infra\rollback.ps1 -StableTag "autom-qa-final:stable"
# Blue-Green (demo):
.\infra\blue_green_switch.ps1 -BlueTag "autom-qa-final:1.0.0" -GreenTag "autom-qa-final:1.0.1" -Target Green
```

## Estructura de pruebas
- **Unit**: `**/*Test.java`
- **Integration**: `**/*IT.java`
- **E2E**: `**/*E2E.java`

## Evidencias sugeridas
1. `mvn test` OK.
2. Workflow verde y artifact Surefire.
3. Logs de deploy/gate/rollback o blue-green.
