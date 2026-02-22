# Contexto

Este proyecto nace para resolver un problema estructural:

Coordinar GPT (generador de tareas) y Claude (implementador) bajo un plan cerrado,
evitando loops infinitos, mejoras no solicitadas y expansión de alcance.

El sistema se basa en:

- PROJECT_PLAN cerrado
- Project Completion Verifier (PCV)
- Archivo de estado inmutable
- Comando de terminación irreversible
