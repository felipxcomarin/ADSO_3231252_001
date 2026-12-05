# Arquitectura, componentes y despliegue

## Contexto

```mermaid
flowchart LR
  P[Paciente] --> A[SIGCMI]
  M[Médico] --> A
  AD[Administrador / Superadmin] --> A
  A --> DB[(PostgreSQL)]
  A --> S[Proveedor SMTP]
  A --> W[WhatsApp Cloud API]
```

## Componentes MVC

```mermaid
flowchart TD
  B[Navegador] --> A[app.js]
  I[index.js] --> A
  I --> D[(PostgreSQL)]
  A --> R[Routes]
  R --> M[Middleware]
  M --> C[Controllers]
  C --> H[Helpers]
  C --> S[Models / Sequelize]
  S --> D
  C --> V[Pug / JSON]
  V --> B
```

| Directorio | Responsabilidad |
| --- | --- |
| index.js / app.js | Inicio, migraciones, tareas, Express, cookies, CSRF y rutas |
| config/ | Conexión y pool PostgreSQL |
| routes/ | Definición de entradas HTTP |
| controllers/ | Flujos de cuentas, citas, médicos e historias |
| middleware/ | Sesión, roles y carga de documentos |
| models/ | Usuario, Cita, HistoriaClinica y asociaciones |
| helpers/ | Correo, firma, tokens, PDF, conservación, recordatorios |
| views/ y public/ | Pug, CSS, JS y recursos |
| database/migrations/ | Cambios de esquema |
| seed/ y tests/ | Datos ficticios y pruebas |

## Secuencia de inicio de sesión

```mermaid
sequenceDiagram
  actor U as Usuario
  participant E as Express
  participant C as Controlador
  participant DB as PostgreSQL
  U->>E: POST /login
  E->>C: Validación de petición
  C->>DB: Consultar cuenta
  DB-->>C: Cuenta y estado
  C-->>U: Cookie de sesión / redirección
  U->>E: GET panel
  E->>DB: Verificar usuario y estado
  E-->>U: Vista permitida o redirección
```

## Despliegue conceptual (propuesto)

```mermaid
flowchart LR
  B[Cliente] -->|HTTPS| R[Proxy inverso]
  R --> N[Proceso Node.js / Express]
  N -->|Conexión privada| D[(PostgreSQL)]
  N --> S[SMTP]
  N --> W[WhatsApp]
  N --> F[Almacenamiento protegido]
```

El proxy HTTPS y el almacenamiento separado son recomendaciones de producción, no infraestructura desplegada que se haya verificado. La aplicación revisada es monolítica.
