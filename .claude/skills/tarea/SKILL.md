---
name: tarea
description: Hace una tarea de docs/tareas/, o la crea si se describe con texto. Uso, /tarea 002 o /tarea y lo que se necesita.
argument-hint: "[número, o qué necesitas]"
---

Pedido: $ARGUMENTS

Haz `git pull --ff-only` y mira qué te dieron:

- **Un número:** lee solo esa tarea y lo que indique. Si ya terminó, resume qué cambia para el proyecto. Si
  necesita el navegador del usuario y no lo tienes, da el comando `/tarea NNN` para la laptop. Si puedes
  hacerla, ponla "en curso" y hazla.
- **Un texto:** crea la tarea con la plantilla de `docs/tareas/README.md`. Hazla si puedes. Si no, súbela.
- **Nada:** lista las tareas sin terminar.

Al terminar una, revisa punto por punto "Listo cuando", escribe el resultado con enlaces, di qué no se pudo
hacer, actualiza estado y bitácora, y haz commit y push.
