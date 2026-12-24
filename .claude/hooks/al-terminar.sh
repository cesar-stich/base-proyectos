#!/usr/bin/env bash
# Antes de terminar: avisa a Claude, una sola vez, si quedó algo sin subir.
entrada=$(cat)
printf '%s' "$entrada" | grep -qE '"stop_hook_active"[[:space:]]*:[[:space:]]*true' && exit 0
cd "$CLAUDE_PROJECT_DIR" || exit 0
git remote get-url origin >/dev/null 2>&1 || exit 0

falta=""
[ -n "$(git status --porcelain)" ] && falta="hay cambios sin commit"
[ -n "$(git log -n 1 --format=%h HEAD --not --remotes 2>/dev/null)" ] && falta="${falta:+$falta y }hay commits sin subir"
[ -z "$falta" ] && exit 0

echo "Antes de terminar: $falta. Guarda y sube lo que corresponda según CLAUDE.md. Si algo debe quedar sin subir, dilo en una línea. Si tu mensaje tenía una pregunta, repítela." >&2
exit 2
