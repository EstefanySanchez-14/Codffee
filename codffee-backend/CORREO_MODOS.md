# Modos de correo de Codffee

El backend puede ejecutarse con Mailpit para pruebas locales o con Gmail para
enviar mensajes reales. Antes de cambiar de modo, detén los contenedores del
modo anterior.

## Modo Mailpit

No utiliza credenciales personales y no envía mensajes a Internet.

```powershell
.\iniciar-mailpit.ps1
```

Después de ejecutar un envío, abre el buzón local:

```text
http://localhost:8025
```

Este es el modo recomendado durante el desarrollo.

## Modo Gmail

Utiliza las variables `SPRING_MAIL_*` guardadas en el archivo local `.env`.
La contraseña debe ser una contraseña de aplicación de Google, no la
contraseña normal de la cuenta.

```powershell
.\iniciar-gmail.ps1
```

Este es el modo que debe utilizarse para la práctica y las capturas donde se
demuestra la recepción de un correo real.

## Probar el envío

Con cualquiera de los dos modos:

1. Abre `http://localhost:8080/swagger-ui/index.html`.
2. Busca `POST /api/correos/prueba`.
3. Escribe el correo destinatario.
4. Ejecuta la solicitud.

También puede probarse directamente desde PowerShell:

```powershell
.\probar-correo.ps1 -Destinatario "tu_correo@gmail.com"
```

En modo Mailpit, el destinatario puede ser cualquier dirección porque el
mensaje queda capturado localmente. En modo Gmail debe ser una dirección real.

## Consultar registros

```powershell
docker logs -f codffee-backend
```
