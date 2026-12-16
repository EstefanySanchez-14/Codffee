$ErrorActionPreference = "Stop"

Write-Host "Deteniendo contenedores anteriores..." -ForegroundColor Cyan
docker compose -f docker-compose.yml -f docker-compose.gmail.yml down

Write-Host "Iniciando Codffee con Mailpit..." -ForegroundColor Cyan
docker compose -f docker-compose.yml -f docker-compose.mailpit.yml up --build -d

Write-Host ""
Write-Host "Modo Mailpit iniciado." -ForegroundColor Green
Write-Host "Swagger: http://localhost:8080/swagger-ui/index.html"
Write-Host "Buzon local: http://localhost:8025"
