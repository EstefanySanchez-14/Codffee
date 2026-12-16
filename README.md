# Codffee

Aplicación web full stack para pedidos de una cafetería. Incluye flujos de cliente, personal y administración, con frontend React y API Spring Boot.

## Tecnologías

- React, Vite, React Router y Axios
- Java y Spring Boot, Spring Security y JPA/Hibernate
- MySQL, Docker Compose y OpenAPI/Swagger

## Requisitos

Docker Desktop con Docker Compose, Node.js y npm. Para ejecutar el backend fuera de Docker, instala el JDK requerido por `codffee-backend/pom.xml`.

## Configuración local

1. Copia `codffee-backend/.env.example` a `codffee-backend/.env`.
2. Cambia las contraseñas locales y `JWT_SECRET` por valores propios. No publiques `.env`.
3. (Opcional) Configura una cuenta de correo de pruebas; deja las credenciales vacías si no usarás esa función.
4. Copia `codffee-frontend/.env.example` a `codffee-frontend/.env`.
5. Levanta la base de datos y API:

   ```bash
   cd codffee-backend
   docker compose up --build
   ```

6. En otra terminal, inicia el frontend:

   ```bash
   cd codffee-frontend
   npm ci
   npm run dev
   ```

Vite queda en `http://localhost:5173`; la API corre en `http://localhost:8080`. Swagger está en `/swagger-ui/index.html` cuando el backend está activo.

## Datos de demostración

El backend inicializa registros de desarrollo. Revisa `DataInitializer` y cambia usuarios o contraseñas de demostración antes de desplegar. No uses datos de clientes reales.

## Publicación

No subas `.env`, contraseñas de correo, secretos JWT ni credenciales de base de datos. Los ejemplos incluidos no contienen credenciales reales.
