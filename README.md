# SIGCMI — Sistema de Gestión de Citas Médicas

![Node.js](https://img.shields.io/badge/Node.js-runtime-339933?logo=node.js&logoColor=white) ![Express](https://img.shields.io/badge/Express-5-222222?logo=express) ![PostgreSQL](https://img.shields.io/badge/PostgreSQL-database-4169E1?logo=postgresql&logoColor=white) ![Sequelize](https://img.shields.io/badge/Sequelize-6-52B0E7?logo=sequelize&logoColor=white) ![Pug](https://img.shields.io/badge/Pug-3-A86454?logo=pug&logoColor=white) ![Jest](https://img.shields.io/badge/Jest-testing-C21325?logo=jest&logoColor=white)

Proyecto académico de Análisis y Desarrollo de Software (ADSO), ficha 3231252. Plataforma web para gestionar citas, agendas médicas, cuentas e historias clínicas con interfaces diferenciadas por rol.

**Código ejecutable:** [PUG_TRANSFER](https://github.com/felipxcomarin/ADSO_3231252_001/tree/PUG_TRANSFER) · **Historias de usuario:** [Issues](https://github.com/felipxcomarin/ADSO_3231252_001/issues) · **Origen:** [ADSO001](https://github.com/ADSO001/ADSO_3231252_001)

## Funcionalidades

| Módulo | Alcance |
| --- | --- |
| Acceso | Registro, confirmación, inicio de sesión y recuperación de contraseña |
| Pacientes | Panel, agenda, solicitud y gestión de citas, consulta clínica |
| Médicos | Aprobación, agenda, decisión sobre citas, historia clínica con firma |
| Administración | Indicadores, gestión de pacientes, médicos, horarios y cuentas |
| Superadministración | Eliminación individual de citas e historias con auditoría |
| Comunicación | Correo SMTP y recordatorios de citas mediante WhatsApp |
| Experiencia | Tema claro/oscuro y cinco idiomas |
| Documentación clínica | Exportación de historias a PDF |

## Inicio rápido

```bash
git clone --branch PUG_TRANSFER https://github.com/felipxcomarin/ADSO_3231252_001.git
cd ADSO_3231252_001
npm ci
# Crear .env local y configurar PostgreSQL. Ver guía de instalación.
npm start
```

Abrir [http://localhost:3000/mainview](http://localhost:3000/mainview). Usar exclusivamente una base local con datos ficticios.

## Arquitectura

```mermaid
flowchart LR
  U[Navegador] --> E[Express]
  E --> M[Middlewares]
  M --> C[Controladores]
  C --> V[Vistas Pug]
  C --> S[Sequelize]
  S --> D[(PostgreSQL)]
  C --> H[Helpers: SMTP, WhatsApp, PDF]
```

## Centro de documentación

[Wiki de GitHub](https://github.com/felipxcomarin/ADSO_3231252_001/wiki) · [Documentación versionada](docs/wiki/Home.md) · [Guía de publicación](docs/WIKI-PUBLISHING.md)

| Documento | Contenido |
| --- | --- |
| [Instalación](docs/wiki/Installation.md) | Entorno, comandos y migraciones |
| [Arquitectura](docs/wiki/Architecture.md) | MVC, componentes, secuencia y despliegue |
| [Base de datos](docs/wiki/Database.md) | ERD, estados y relaciones |
| [Rutas y permisos](docs/wiki/Routes-and-Permissions.md) | Endpoints y roles |
| [Manual de usuario](docs/wiki/User-Manual.md) | Operación por rol |
| [Seguridad](docs/wiki/Security.md) | Controles y revisión de privacidad |
| [Pruebas](docs/wiki/Testing.md) | Plan de validación y suite existente |
| [Operación](docs/wiki/Operations.md) | Integraciones, soporte y mantenimiento |
| [Ramas e historias](docs/wiki/Traceability.md) | Trazabilidad de las 28 ramas originales |
| [Publicación de Wiki](docs/WIKI-PUBLISHING.md) | Páginas Markdown y procedimiento |
| [English overview](docs/README.en.md) | English project summary |

Consulta también [CONTRIBUTING](CONTRIBUTING.md), [SECURITY](SECURITY.md) y [CHANGELOG](CHANGELOG.md).

**Estado:** documentación basada en la inspección estática de PUG_TRANSFER (commit d6ae0f211b807c71e2a7f535635aad14901b4fc3). No constituye certificación clínica ni resultados de pruebas ejecutadas. Las ramas históricas son referencias del proceso, no versiones necesariamente funcionales.
