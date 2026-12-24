---
name: construir
description: Construye o cambia código con plan corto, rama aparte, pruebas y aprobación antes de pasar a main.
argument-hint: "[qué quieres construir, o el número de una tarea]"
---

Pedido: $ARGUMENTS

1. Lee `docs/proyecto.md` y solo el código necesario. Si el proyecto está sin definir, propone `/nuevo-proyecto`.
2. Escribe un plan de máximo 6 líneas: qué cambia, qué no, qué reglas obligatorias toca, y cómo se comprobará. Si es un cambio grande o
   difícil de deshacer, espera aprobación. Si es pequeño, sigue.
3. Trabaja en una rama aparte, creada desde el `main` más reciente. Si la sesión ya te asignó una, usa esa.
4. Haz la versión más simple que cumpla. No agregues cosas que no se pidieron.
5. Agrega pruebas de lo importante a `scripts/pruebas.sh` (créalo si no existe) y corre
   `bash scripts/verificar.sh`. Si se ve en pantalla, ábrelo y mira que funcione. Nunca quites una prueba
   para que pase.
6. Haz commit y push de la rama. Anota las decisiones en la bitácora.
7. Comprueba que cumple las reglas obligatorias. Muestra qué cambió, qué probaste, qué no probaste y cómo verlo. Pregunta si se pasa a `main`, y hazlo
   solo con un sí.
