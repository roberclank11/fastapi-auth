# 🔐 Autenticación con Google en FastAPI

Este proyecto es una aplicación web construida con **FastAPI** que permite a los usuarios iniciar sesión usando **Google OAuth2**. Utiliza sesiones para gestionar el estado de autenticación del usuario y Jinja2 para renderizar plantillas HTML dinámicas.

---

## 🚀 Funcionalidades

- Login con Google mediante OAuth2
- Manejo de sesiones con `SessionMiddleware`
- Renderizado de páginas con `Jinja2Templates`
- Rutas protegidas según si el usuario está autenticado


---

## ⚙️ Configuración

### 1. Crear proyecto en Google Cloud

- Accede a la consola de desarrolladores de Google para configurar el proyecto y las credenciales OAuth 2.0:
  👉 [Ir a Google Cloud Console](https://console.cloud.google.com/auth/overview?inv=1&invt=Ab4zZw&project=slickpatch)

- Activa la API **"Google+ API"** o **"People API"** si es necesario.
- Crea una **pantalla de consentimiento OAuth**.
- Crea unas **credenciales OAuth** del tipo *ID de cliente de aplicación web*.

> Agrega el siguiente URI de redirección autorizado:
