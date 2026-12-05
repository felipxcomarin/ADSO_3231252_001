# Publicación de la Wiki nativa

Las páginas fuente se mantienen en [docs/wiki](wiki/Home.md). GitHub utiliza un repositorio Git separado para la Wiki; publicar archivos en main no actualiza automáticamente la pestaña Wiki.

## Preparación

Abrir [Wiki](https://github.com/felipxcomarin/ADSO_3231252_001/wiki). Si aparece Create the first page, crear una página Home y guardarla. Asegurarse de tener acceso de escritura con Git y Git Credential Manager.

## Windows / PowerShell

Desde una copia actualizada de main:

```powershell
powershell -NoProfile -File .\docs\Publish-Wiki.ps1
```

El script crea copias temporales del repositorio principal y de la Wiki, adapta enlaces locales, prepara los archivos y muestra el resumen de cambios. Escribir YES solo después de revisar el diff. No elimina otras páginas ni fuerza el push. Si la Wiki aún no está inicializada, crear la primera página y volver a ejecutar.

## Git Bash / Linux / macOS

Desde un clon actualizado de main, en la raíz del repositorio:

```bash
git clone https://github.com/felipxcomarin/ADSO_3231252_001.wiki.git sigcmi-wiki
cp docs/wiki/*.md sigcmi-wiki/
cd sigcmi-wiki
# Adaptar enlaces a los nombres de páginas nativas.
for f in *.md; do
  sed -i.bak -E 's/\]\(([A-Za-z][A-Za-z0-9_-]*)\.md\)/](\1)/g' "$f"
  rm -- "$f.bak"
done
git add -- '*.md'
git diff --cached
git commit -m "Publish SIGCMI documentation"
git push
```

Revisar y combinar páginas preexistentes antes de reemplazarlas. La navegación lateral se define en _Sidebar.md. No introducir tokens en comandos ni guardar credenciales en archivos.

