# Rutas y permisos

Inventario de routes/*.js y app.js en PUG_TRANSFER. Todas las rutas se montan desde /. Los controles de negocio de los controladores deben verificarse con pruebas de acceso por objeto.

| Método | Rutas | Control visible |
| --- | --- | --- |
| GET | /, /mainview, /help | Público |
| GET/POST | /login, /pacientRegistration, /forgotPassword | Público; validación |
| GET | /confirmar/:token | Token |
| GET/POST | /forgotPassword/:token | Token de recuperación |
| GET/POST | /medicalRegistration | Registro; multipart y CSRF |
| GET | /formularioMedico | Público |
| GET/POST | /cerrar-sesion | Cierre de sesión |
| GET | /verificar-sesion | Verificación |
| GET | /patientPanel, /paciente/agendar | protegerRuta |
| GET | /medicalPanel, /medico/mi-agenda | rutaMedico; agenda también protegerRuta |
| GET | /adminPanel, /managementDoctors, /physicianManagement | protegerRuta + rutaAdmin |
| GET | /appointmentScheduleAdmin, /doctorsHours | protegerRuta + rutaAdmin |
| GET | /patientManagement, /patientManagement/:id | protegerRuta + rutaAdmin |
| GET | /historiaClinica/:id, /managementSpecialities | protegerRuta + rutaAdmin |
| POST | /aprobar-medico/:id, /rechazar-medico/:id | protegerRuta + rutaAdmin |
| POST | /citas/crear, /citas/:id/cancelar, /citas/:id/reprogramar | protegerRuta + controlador |
| GET/POST | /citas/responder-correo/:token/:decision | Token de decisión |
| POST | /medico/citas/:id/estado, /medico/historia-clinica | protegerRuta + rutaMedico |
| GET | /historia-clinica/:id, /historia-clinica/pdf/:id | protegerRuta + política clínica |
| GET/POST | /mi-perfil | protegerRuta + rol propio |
| GET | /admin/configuracion, /admin/historias-archivadas | protegerRuta + rutaAdmin |
| POST | /admin/cuentas/:id/estado | protegerRuta + rutaAdmin |
| GET/POST | /superadmin/citas/:id/eliminar, /superadmin/historias/:id/eliminar | protegerRuta + rutaSuperadmin |

## Matriz de acceso previsto

| Acción | Paciente | Médico | Admin | Superadmin |
| --- | --- | --- | --- | --- |
| Panel correspondiente | Sí | Sí | Sí | Sí, administrativo |
| Gestionar perfil propio | Sí | Sí | — | — |
| Solicitar citas | Sí | — | — | — |
| Decidir cita asignada | — | Sí | — | — |
| Crear historia y firmar | — | Sí | — | — |
| Consultar historias | Propias | Autorizadas | Sí | Sí |
| Gestionar cuentas y aprobación | — | — | Sí | Sí |
| Eliminar individualmente cita/historia | — | — | No | Sí |

Las rutas protegidas no demuestran por sí mismas que todos los controles negativos estén satisfechos.
