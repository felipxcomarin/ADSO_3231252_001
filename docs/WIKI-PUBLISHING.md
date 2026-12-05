# Publicación de la Wiki

El contenido está versionado en docs/wiki/. La pestaña Wiki de GitHub utiliza un repositorio Git separado; los archivos no aparecen automáticamente allí.

1. Abrir Wiki del fork y crear la primera página si todavía no existe.
2. Desde un clon de la rama de documentación, ejecutar en Bash:

```bash
git clone https://github.com/felipxcomarin/ADSO_3231252_001.wiki.git sigcmi-wiki
cp docs/wiki/*.md sigcmi-wiki/
cd sigcmi-wiki
git add -- '*.md'
git diff --cached
git commit -m "Publish SIGCMI documentation"
git push
```

Si existen páginas anteriores, revisar y combinar antes de sobrescribir. _Sidebar.md define la navegación. Si la Wiki no está disponible, mantener docs/wiki/ como fuente versionada.
