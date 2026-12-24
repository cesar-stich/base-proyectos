#!/usr/bin/env bash
# Bloquea forzar un push o borrar ramas en GitHub. Salir con 2 impide el comando.
# Es una protección contra descuidos, no una barrera de seguridad completa.
cmd=$(tr '\n' ' ' | grep -oE '"command"[[:space:]]*:[[:space:]]*"([^"\\]|\\.)*"' | head -n 1 | sed 's/\\n/;/g')

if printf '%s' "$cmd" | grep -qE 'git[^;&|]*[[:space:]]push[^;&|]*[[:space:]](--force|--delete|--mirror|-[a-zA-Z]*[fd][a-zA-Z]*([[:space:]"]|$)|\+|:[^[:space:]])'; then
  echo "Bloqueado: forzar un push o borrar ramas en GitHub puede perder trabajo. Si hace falta, que lo haga la persona a mano." >&2
  exit 2
fi
exit 0
