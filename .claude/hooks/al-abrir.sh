#!/usr/bin/env bash
# Al abrir la sesión: trae lo último sin forzar nada y muestra el comienzo de la bitácora.
cd "$CLAUDE_PROJECT_DIR" || exit 0
export GIT_TERMINAL_PROMPT=0

if git remote get-url origin >/dev/null 2>&1; then
  if ! git fetch -q origin 2>/dev/null; then
    echo "AVISO: no se pudo descargar lo último de GitHub. Puede faltar información reciente."
  else
    if [ -n "$(git status --porcelain)" ]; then
      echo "AVISO: hay cambios locales sin guardar, así que no se actualizó la carpeta."
    elif git rev-parse -q --verify '@{u}' >/dev/null 2>&1; then
      git merge -q --ff-only '@{u}' >/dev/null 2>&1 ||
        echo "AVISO: esta rama y la de GitHub tienen cambios distintos. Revísalo sin forzar."
    fi
    if git rev-parse -q --verify origin/main >/dev/null 2>&1; then
      n=$(git rev-list --count HEAD..origin/main)
      [ "$n" -gt 0 ] && echo "AVISO: a esta rama le faltan $n cambios de main."
    fi
  fi
fi

echo "Rama actual: $(git branch --show-current)"
echo "Comienzo de docs/bitacora.md:"
head -n 45 docs/bitacora.md 2>/dev/null
exit 0
