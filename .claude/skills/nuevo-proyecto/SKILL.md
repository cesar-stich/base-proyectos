---
name: nuevo-proyecto
description: Define un proyecto recién creado desde la plantilla. Hace pocas preguntas y llena los archivos.
argument-hint: "[qué quieres hacer]"
---

Lo que ya se dijo: $ARGUMENTS

1. Si `docs/proyecto.md` ya está definido, dilo y pregunta si se quiere cambiar. No lo pises.
2. Pide la información que ya exista: bases del hackathon, pedido del cliente, enlaces o archivos. Si la dio,
   guárdala siguiendo `.claude/skills/contexto/SKILL.md` y no preguntes lo que ya está ahí.
3. Pregunta solo lo que falte, todo en un mensaje: qué es y qué problema resuelve, para quién, qué no debe
   hacer, cuándo está listo y si hay fecha límite. Si no sabe de tecnología, recomienda una simple con su motivo.
4. Llena `docs/proyecto.md`. Lo que no se sabe va como "falta definir".
5. Cambia `README.md` por uno del proyecto: qué es, cómo se ejecuta y enlace a `docs/bitacora.md`.
6. Actualiza la bitácora con las decisiones y sus motivos, y haz commit y push.
7. Responde con un resumen de 5 líneas y **un** siguiente paso. No empieces a programar.
