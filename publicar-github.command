#!/bin/bash
set -e
cd "$(dirname "$0")"
export PATH="/opt/homebrew/bin:/usr/local/bin:$PATH"
command -v gh >/dev/null || brew install gh
command -v git >/dev/null || { echo 'Instala Git primero'; exit 1; }
gh auth status || gh auth login --hostname github.com --web --git-protocol https
gh auth setup-git
OWNER=$(gh api user --jq .login)
REPO="$OWNER/perseos-tv-home"
echo "Destino: $REPO (privado)"
if gh repo view "$REPO" >/dev/null 2>&1; then echo 'El repositorio ya existe. No se sobreescribirá. Usa una rama y PR para futuras versiones.'; exit 1; fi
STAGE=$(mktemp -d)
trap 'rm -rf "$STAGE"' EXIT
# Solo archivos conocidos, nunca el almacén privado local.
for P in src res assets docs wiki releases README.md CHANGELOG.md AndroidManifest.xml instalar.command restaurar.command device.command publicar-github.command .gitignore; do cp -R "$P" "$STAGE/"; done
cd "$STAGE"
git init -b main
git -c user.name='PerseOS TV' -c user.email="$(gh api user --jq .id)+$OWNER@users.noreply.github.com" add .
git -c user.name='PerseOS TV' -c user.email="$(gh api user --jq .id)+$OWNER@users.noreply.github.com" commit -m 'PerseOS TV Home 1.4.0-rc1 and stable 1.3.0 archive'
gh repo create "$REPO" --private --source=. --remote=origin --push
git tag v1.4.0-rc1 && git push origin v1.4.0-rc1
# Native wiki requires support on plan and first page created in web UI.
if git clone "https://github.com/$REPO.wiki.git" "$STAGE/native-wiki" 2>/dev/null; then
 cp wiki/*.md "$STAGE/native-wiki/"
 (cd "$STAGE/native-wiki"; git add .; if ! git diff --cached --quiet; then git -c user.name='PerseOS TV' -c user.email="$OWNER@users.noreply.github.com" commit -m 'Documentación inicial'; git push; fi)
else
 echo "Wiki nativa pendiente: habilita Wiki y crea Home desde https://github.com/$REPO/wiki si tu plan lo permite. Documentación completa disponible en wiki/."
fi
if gh api --method POST "repos/$REPO/pages" -f 'source[branch]=main' -f 'source[path]=/docs' >/dev/null 2>&1; then
 echo 'GitHub Pages solicitado; publicación depende de GitHub.'
else echo 'GitHub Pages no habilitado; el sitio está en docs/index.html. Un repo privado puede requerir un plan compatible.'; fi
printf 'Repositorio: https://github.com/%s\n' "$REPO"
