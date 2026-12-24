#!/usr/bin/env bash
# Revisión única del proyecto. La usan Claude y GitHub en cada cambio.
cd "$(dirname "$0")/.." || exit 1
fallas=0

env=$(git ls-files | grep -E '(^|/)\.env($|\.)' | grep -vE '\.(example|sample)$')
if [ -n "$env" ]; then echo "FALLA: archivo de claves en el repo: $env"; fallas=1; fi

# Muestra solo el archivo, nunca la clave.
claves=$(git grep -lIE 'sk-[A-Za-z0-9_-]{20,}|gh[pousr]_[A-Za-z0-9]{30,}|github_pat_[A-Za-z0-9_]{30,}|AKIA[0-9A-Z]{16}|AIza[0-9A-Za-z_-]{35}|-----BEGIN [A-Z ]*PRIVATE KEY-----')
if [ -n "$claves" ]; then echo "FALLA: posible clave dentro de: $claves"; fallas=1; fi

if [ -f scripts/pruebas.sh ]; then
  bash scripts/pruebas.sh || { echo "FALLA: las pruebas del proyecto"; fallas=1; }
else
  echo "AVISO: el proyecto todavía no tiene pruebas (scripts/pruebas.sh)."
fi

[ "$fallas" -eq 0 ] && echo "OK: revisión terminada sin fallas."
exit "$fallas"
