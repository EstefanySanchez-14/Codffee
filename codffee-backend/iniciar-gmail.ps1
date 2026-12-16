$ErrorActionPreference = "Stop"

Write-Host "Deteniendo el modo Mailpit anterior..." -ForegroundColor Cyan
docker compose -f docker-compose.yml -f docker-compose.mailpit.yml down

Write-Host "Iniciando Codffee con Gmail..." -ForegroundColor Cyan
docker compose -f docker-compose.yml -f docker-compose.gmail.yml up --build -d

Write-Host ""
Write-Host "Modo Gmail iniciado." -ForegroundColor Green
Write-Host "Swagger: http://localhost:8080/swagger-ui/index.html"
Write-Host "Logs: docker logs -f codffee-backend"
