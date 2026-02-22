# Arquitectura General

Componentes principales:

1. PROJECT_PLAN.md
   Fuente contractual de entregables.

2. factory/.factory/project_state.yaml
   Fuente de verdad del estado global (ACTIVE | TERMINATED).

3. Project Completion Verifier (PCV)
   Script único que determina si el proyecto está ACTIVE o TERMINATED.

4. terminate_project.ps1
   Evento irreversible que cambia el estado a TERMINATED.

Flujo:

ACTIVE → Iteraciones GPT/Claude → Todos los entregables DONE → TERMINATED
