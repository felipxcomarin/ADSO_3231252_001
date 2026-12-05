# Calidad y pruebas

```bash
npm test
node tests/manual/preferencias-check.mjs
node tests/manual/superadmin-check.mjs
```

Jest con módulos ES y Supertest. Usar configuración de prueba y base ficticia; revisar los scripts manuales antes de ejecutarlos. No se ejecutó la suite en esta revisión.

| Grupo | Archivos |
| --- | --- |
| Sesión | autenticacion.test.js, autenticacion-permitir.test.js, estado-cuenta-sesion.test.js |
| Roles | rol-admin.test.js, rol-medico.test.js, seguridad.test.js |
| HTTP | servidor.test.js, errores.test.js, usuarios.test.js, medical.test.js |
| Cuenta | perfil-contacto.test.js, eliminar-cuenta.test.js |
| Utilidades | helpers.test.js, favicon.test.js, upload.test.js |
| Manual | manual/preferencias-check.mjs, manual/superadmin-check.mjs |

## Matriz propuesta (sin ejecutar)

| ID | Caso | Resultado esperado |
| --- | --- | --- |
| QA01 | Anónimo consulta panel administrativo | Acceso denegado o redirección |
| QA02 | Credenciales válidas y cuenta activa | Panel según rol |
| QA03 | Cuenta desactivada con sesión previa | Sesión invalidada |
| QA04 | Paciente intenta consultar historia ajena | Acceso denegado |
| QA05 | Médico intenta gestionar cita ajena | Operación rechazada |
| QA06 | Reservas simultáneas para la misma franja | Sin doble reserva |
| QA07 | Firma ausente | No se completa la atención |
| QA08 | Historia para cita no confirmada | Rechazo sin guardar |
| QA09 | Historia válida para cita confirmada | Historia registrada y cita completada |
| QA10 | Segunda historia para una misma cita | Rechazo |
| QA11 | Admin ordinario intenta borrado privilegiado | Acceso denegado |
| QA12 | Fallo en transacción de borrado | Rollback |
| QA13 | Archivo no permitido | Rechazo |
| QA14 | PDF autorizado | Documento correcto |
| QA15 | Cambio de idioma y tema al navegar | Preferencias persistentes |
| QA16 | Token vencido o reutilizado | Rechazo |
| QA17 | Cuenta eliminada | Historia preservada según política |
| QA18 | POST protegido sin CSRF válido | Rechazo |

Registrar commit, entorno, datos ficticios, pasos, esperado, observado, evidencia anonimizada y estado. No cerrar issues por inspección estática.
