# Seguridad y privacidad

## Controles observados

- Autenticación y estado de cuenta mediante middleware/protegerRuta.js; roles mediante rutaAdmin, rutaMedico y rutaSuperadmin.
- CSRF en app.js y validación tras Multer en registro médico multipart; cabeceras HTTP básicas y X-Powered-By desactivada.
- Protección de documentos antes de express.static; no sustituye revisar privacidad de todo el repositorio.
- Tokens criptográficos, controles de cookie en producción y política de consulta clínica.
- Eliminación individual reservada al superadmin y registro de auditoría.
- Validación de firma y protección de exportación PDF según el flujo clínico.

## Verificación previa a despliegue

Comprobar autorización por objeto, CSRF, sesiones bajo HTTPS, validación de archivos, límites de peticiones, concurrencia de reservas, minimización de datos, retención, copias de seguridad y dependencias. Las pruebas deben realizarse en un entorno aislado.

## Reglas de publicación

No publicar .env, claves, documentos de verificación, fotografías privadas, archivos clínicos o registros de pacientes. El árbol actual incluye archivos de carga versionados; corresponde al equipo comprobar su naturaleza y gestionar cualquier información privada de forma autorizada. No se reproducen esos archivos en esta documentación.

El proyecto no cuenta con una certificación clínica o de seguridad derivada de esta revisión. Reportar problemas en privado.
