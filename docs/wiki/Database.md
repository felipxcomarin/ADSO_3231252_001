# Modelo de datos y clases

Modelos Sequelize en models/usuarios.js, models/cita.js, models/historiaClinica.js y asociaciones en models/index.js.

```mermaid
erDiagram
  USUARIOS o|--o{ CITAS : paciente
  USUARIOS o|--o{ CITAS : medico
  USUARIOS o|--o{ HISTORIAS_CLINICAS : paciente
  USUARIOS o|--o{ HISTORIAS_CLINICAS : medico
  CITAS o|--o| HISTORIAS_CLINICAS : cita_uuid
  USUARIOS {
    integer id PK
    string email
    string rol
    string estado_cuenta
  }
  CITAS {
    uuid id PK
    integer paciente_id FK
    integer medico_id FK
    date fecha
    time hora
    string estado
  }
  HISTORIAS_CLINICAS {
    integer id PK
    uuid cita_uuid FK
    integer paciente_id FK
    integer medico_id FK
    text diagnostico_principal
    jsonb datos_clinicos
  }
```

## Diagrama de clases conceptual

```mermaid
classDiagram
  class Usuario {
    id
    rol
    email
    estado_cuenta
  }
  class Cita {
    UUID id
    fecha
    hora
    estado
  }
  class HistoriaClinica {
    id
    cita_uuid
    datos_clinicos
    fecha_elaboracion
  }
  Usuario "0..1" --> "*" Cita : paciente o medico
  Usuario "0..1" --> "*" HistoriaClinica : paciente o medico
  Cita "0..1" --> "0..1" HistoriaClinica
```

Cita: pendiente, confirmada, cancelada o completada. Las historias nuevas se vinculan por cita_uuid; los campos clínicos variables se almacenan como JSONB. Los FK de usuario permiten nulos y SET NULL. Se conservan instantáneas archivadas de paciente y médico según el flujo de eliminación de cuenta. La auditoría de eliminaciones privilegiadas se crea mediante migración SQL.

Las cardinalidades describen asociaciones ORM; verificar restricciones reales del esquema legado. No ejecutar borrados ni migraciones sobre información real sin autorización y respaldo.
