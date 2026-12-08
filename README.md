# Asistencia Facial · Registro de asistencia con reconocimiento facial

Sistema web que **registra automáticamente la asistencia de los estudiantes** a partir de las imágenes de una cámara IP instalada en el aula. Detecta los rostros con **SSD / Tiny Face Detector**, los compara con los descriptores faciales registrados de cada estudiante y marca su asistencia en la materia correspondiente.

> Proyecto de titulación (Ingeniería en Tecnologías de la Información · ESPOCH Sede Orellana), desplegado en un servidor de la universidad.
> Esta es una **versión pública y limpia** del código: no incluye fotos de personas, capturas de la cámara ni datos reales de la base de datos.

## ✨ Funcionalidades

- **Detección y reconocimiento facial** con [`face-api`](https://github.com/vladmandic/face-api) sobre TensorFlow.js:
  - `SSD MobileNet v1` y `Tiny Face Detector` para detectar rostros (configurable con `TAPO_DETECTOR=ssd|tiny`).
  - `Face Landmark 68` + `Face Recognition` para obtener el descriptor de 128 dimensiones y comparar rostros.
- **Capturas programadas** desde una cámara IP (RTSP + FFmpeg) en tres momentos de cada clase: al inicio, al final del tiempo de gracia y a mitad de la sesión.
- **Roles**: administrador, profesor y estudiante, con autenticación JWT.
- Gestión de **materias, horarios y matrículas**.
- Asistencias como *presente*, *atraso* o *ausente*, con **evidencia fotográfica** que caduca automáticamente.
- Aprobación o rechazo manual de asistencias por parte del profesor.
- **Reportes exportables a Excel**.
- Recuperación de contraseña por correo (SMTP).
- Despliegue con **Docker Compose** (MySQL + API + cliente en Nginx).

## 🧱 Tecnologías

| Capa | Tecnologías |
|------|-------------|
| Frontend | React, Vite, Tailwind CSS, face-api (navegador) |
| Backend | Node.js, Express, JWT, bcrypt, node-cron, ExcelJS, Nodemailer |
| Visión por computador | TensorFlow.js, face-api: SSD MobileNet v1, Tiny Face Detector |
| Base de datos | MySQL / MariaDB |
| Infraestructura | Docker, Docker Compose, Nginx, FFmpeg, cámara IP RTSP |

## 🗂️ Estructura

```
client/            React + Vite (paneles de admin, profesor y estudiante)
  public/models/   Pesos de los modelos para el navegador
server/
  src/routes/      API REST (auth, admin, profesor, estudiante, cámara, evidencias)
  src/storage/tapo Captura RTSP, planificador y procesamiento de rostros
  models/          Pesos de los modelos para Node.js
database/
  schema.sql       Estructura de la base de datos (sin datos)
  demo-data.sql    Datos ficticios para probar
docker-compose.yml
```

## 🚀 Cómo ejecutarlo

### Con Docker

```bash
cp server/.env.example server/.env   # completa las variables (DB_HOST=mysql)
docker compose up --build
```

La base de datos se crea automáticamente con `database/schema.sql` y `database/demo-data.sql`.
El cliente queda en http://localhost:3100.

### En local

```bash
# 1. Base de datos: importa database/schema.sql y database/demo-data.sql en MySQL

# 2. API
cd server
npm install
cp .env.example .env
npm run dev          # http://localhost:4000

# 3. Cliente
cd ../client
npm install
cp .env.example .env
npm run dev          # http://localhost:5173
```

### Usuarios de prueba (datos ficticios)

| Rol | Correo | Contraseña |
|-----|--------|------------|
| Administrador | admin@demo.com | Demo123* |
| Profesor | profesor@demo.com | Demo123* |
| Estudiante | estudiante1@demo.com | Demo123* |

## 🔒 Privacidad

Las imágenes de rostros (`server/data/faces/`), las capturas de la cámara (`server/storage/tapo/`) y los volcados de la base de datos están excluidos del repositorio en `.gitignore`. Ningún dato de esta versión pertenece a una persona real.

## 👥 Autores

- **Danny Arroba**: [@DannyArroba](https://github.com/DannyArroba)
- **Fernando Bravo**: [@fernando-bravox](https://github.com/fernando-bravox)
