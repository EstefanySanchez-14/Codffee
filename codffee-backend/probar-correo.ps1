param(
    [Parameter(Mandatory = $true)]
    [ValidatePattern("^[^@\s]+@[^@\s]+\.[^@\s]+$")]
    [string]$Destinatario
)

$ErrorActionPreference = "Stop"
$destino = [System.Uri]::EscapeDataString($Destinatario)
$url = "http://localhost:8080/api/correos/prueba?destinatario=$destino"

Write-Host "Enviando correo de prueba a $Destinatario..." -ForegroundColor Cyan
$respuesta = Invoke-RestMethod -Method Post -Uri $url

Write-Host $respuesta -ForegroundColor Green
