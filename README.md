# Talking LLMs for Develop

Infraestructura interna para coordinar GPT y Claude en el desarrollo de sistemas bajo un plan cerrado y finito.

Este proyecto NO es un producto.
Es una herramienta de fábrica para cerrar desarrollos de forma:

- Contractual
- Versionada
- Determinista (en el runtime final)
- Auto-terminable

El desarrollo se considera finalizado cuando:

1. PROJECT_PLAN.md está 100% en DONE.
2. El Project Completion Verifier declara TERMINATED.
3. El estado global del proyecto cambia a TERMINATED.

Después de TERMINATED:
- No se crean nuevas iteraciones.
- No se generan nuevos tickets.
- No se agregan nuevas fases.
