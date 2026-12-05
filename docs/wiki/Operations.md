# Operación y mantenimiento

## Integraciones

- Correo: helpers/emails.js usa Nodemailer (SMTP); la entrega depende de la configuración del proveedor.
- WhatsApp: helpers/cronRecordatorios.js consulta citas confirmadas próximas y usa helpers/whatsapp.js. Ejecuta una comprobación por minuto en horario de Bogotá, enviando dentro de las 24 horas previas.
- PDF: helpers/pdfGenerator.js.
- Limpieza de cuentas sin confirmar: helpers/limpiarCuentasNoConfirmadas.js, iniciado desde index.js.

| Incidencia | Verificar |
| --- | --- |
| Servidor no inicia | PostgreSQL, puerto, .env y migraciones |
| Correo no llega | SMTP, configuración y URL de retorno |
| Médico no accede | Estado de cuenta y aprobación |
| No guarda historia | Cita confirmada, asignación, campos y firma |
| Borrado no se completa | Rol, confirmación, dependencias y transacción |
| CSS no refleja cambios | npm run css |
| Idioma incompleto | public/js/i18n-catalog.js y preferences.js |

Mantener entornos separados, respaldos cifrados, política de acceso a logs y pruebas de recuperación. No almacenar datos privados en el repositorio ni registrar secretos en incidencias.
