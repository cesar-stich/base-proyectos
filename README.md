# Base para proyectos

Plantilla para trabajar cualquier proyecto de software con Claude Code, desde la nube y desde la laptop.
El repo es la memoria: lo que no está aquí, la siguiente sesión no lo sabe.

## Empezar un proyecto

1. En GitHub: **Use this template**, **Create a new repository**, y elegir si es privado.
2. En la laptop, una sola vez: `git clone` del repo nuevo.
3. Clic derecho en `abrir-claude.bat`, **Mostrar más opciones**, **Enviar a**, **Escritorio (crear acceso directo)**.
4. Abrirlo, aceptar que se confía en la carpeta y escribir `/nuevo-proyecto`.

En la nube: abrir una sesión nueva y elegir el repo.

**Con un repo vacío**, en una sesión abierta en ese repo:

```text
Copia en este repo todos los archivos de https://github.com/cesar-stich/base-proyectos, incluidos los
ocultos como .claude y .github. Haz commit y súbelo a main. Después lee CLAUDE.md y sigue
.claude/skills/nuevo-proyecto/SKILL.md para definir mi proyecto. Esta es la información del proyecto:

(pegar aquí las bases, reglas y enlaces)
```

Al terminar, abrir una sesión nueva para que carguen los comandos y candados.

## Comandos

| Comando | Qué hace |
| --- | --- |
| `/nuevo-proyecto` | Define el proyecto y llena los archivos |
| `/empezar` | Dice en qué quedamos y qué sigue |
| `/contexto` y la información | Guarda bases, reglas o enlaces, y saca lo obligatorio |
| `/idea` y la idea | La ordena, busca parecidas y la guarda |
| `/tarea 002`, o `/tarea` y lo que necesitas | Hace o crea una tarea |
| `/construir` y qué | Plan, rama aparte, pruebas y aprobación |
| `/cerrar` | Guarda todo antes de `/clear` |

## Qué pasa solo

- **Al abrir:** descarga lo último y carga el comienzo de la bitácora.
- **Al terminar:** si quedó algo sin subir, Claude recibe un aviso.
- **Bloqueado:** forzar un push, borrar ramas en GitHub y leer archivos de claves (`.env`).
- **Con pregunta:** borrar carpetas o descartar cambios.
- **En cada push:** GitHub corre `scripts/verificar.sh`.

Los candados evitan descuidos; no son seguridad completa. En Windows necesitan Git for Windows.

## Costumbres

- Un lado a la vez: guardar en la laptop o la nube antes de pasar al otro.
- Una conversación por tema: `/cerrar` y luego `/clear`. Es lo que más tokens ahorra.
- Reglas cortas: `CLAUDE.md` se carga siempre. Agregar una regla solo cuando algo falló.
- Los proyectos ya creados no cambian cuando se mejora esta plantilla.
