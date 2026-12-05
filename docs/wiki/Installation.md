# Instalación y configuración

## Requisitos

Node.js LTS compatible con las dependencias, npm, Git y PostgreSQL. El proyecto usa módulos ES, Express 5, Sequelize 6, Pug 3, Tailwind 4 y Jest. No se fija una versión de Node en package.json.

```bash
git clone --branch PUG_TRANSFER https://github.com/felipxcomarin/ADSO_3231252_001.git
cd ADSO_3231252_001
npm ci
```

Crear una base PostgreSQL vacía y un usuario local con permisos limitados. Revisar .env.example y crear .env con valores propios. No copiar secretos de otras instalaciones.

```dotenv
DB_HOST=localhost
DB_PORT=5432
DB_NAME=sigcmi_dev
DB_USER=usuario_local
DB_PASS=<contraseña_local>
PORT=3000
JWT_SECRET=<secreto_aleatorio>
```

Configurar las variables de URL, SMTP y WhatsApp según .env.example y los helpers correspondientes. No usar proveedores reales en pruebas sin autorización.

```bash
npm start
# Desarrollo:
npm run dev
# CSS en modo vigilancia:
npm run css
# Pruebas en entorno aislado:
npm test
```

GET / es una comprobación básica; la interfaz pública está en /mainview. index.js autentica la BD, ejecuta sync y aplica en transacción las migraciones de estado de cuenta, conservación de historial y superadmin. La migración 20261108_ampliar_historia_clinica.sql no aparece en ese bucle; revisar su aplicación en esquemas legados antes de migrar.

## Datos ficticios

Solo sobre una BD de prueba preparada:

```powershell
$env:ALLOW_DEMO_SEED="true"
npm.cmd run seed:demo -- --medicos=5 --pacientes=20
Remove-Item Env:ALLOW_DEMO_SEED
```

En Bash: `ALLOW_DEMO_SEED=true npm run seed:demo -- --medicos=5 --pacientes=20`. El script no crea tablas y bloquea producción. Para superadmin, consultar seed/SUPERADMIN.md y configurar credenciales propias antes de ejecutar npm run seed:superadmin.

El script build:css apunta a src/css/app.css, que no figura en el árbol inspeccionado; revisar esa ruta antes de usarlo. No se ha ejecutado la instalación durante esta revisión.
