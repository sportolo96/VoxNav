# Documentation Maintenance Workflow

## Scope
Any change that affects product behavior, UX flows, architecture, security/privacy, runtime setup, or delivery process.

## Mandatory Rule
- A functional or planning change is complete only with documentation updates in the same change set.
- If planning assumptions, scope, KPI, UX flow, architecture, security, or runtime strategy changes, update all planning documents under `docs/planning/` and all screen/UI planning documents under `docs/ui/` in the same change set to keep one synchronized planning set.
- If behavior changes, `README.md` must be updated.
- If a runtime environment key is added, changed, or removed, both `.env` and `.env.example` must be updated in the same change set.
- If an environment key becomes unnecessary before the first stable release, remove it from both `.env` and `.env.example`.
- If runtime setup, build, startup, checks, or service topology changes, update the related `Makefile`, `Dockerfile`, and `docker-compose.yml` files in the same change set.
- `.env.example` must never contain real secrets.
- Documentation and planning files must be kept up to date during development whenever behavior, scope, UX, architecture, security, or runtime assumptions change.

## What To Update
- Product scope or KPI change: `docs/planning/PRD.md` and `docs/planning/8-week-milestone-plan-KPIs.md`.
- KPI formula/event change: `docs/planning/KPI-event-mapping.md` (plus PRD and KPI plan).
- Pilot task target change: `docs/planning/Pilot-task-target-catalog.md` (plus PRD and KPI plan).
- Screen or state-flow change: `docs/planning/MVP-screen-flow-state-machine.md` and `docs/ui/MVP-screen-blueprint.md`.
- Architecture/API/event change: `docs/planning/Architecture-mobile-backend-worker.md`.
- Security/privacy policy change: `docs/planning/Security-privacy-policy-baseline.md`.
- Engineering rules or quality-gate change: `docs/planning/Engineering-standards-quality-gates.md`, `Makefile`, and CI workflow files.
- Visual language change: `docs/ui/UI-design-system.md`.
- Runtime/build/ops change: `Makefile`, `Dockerfile`, `docker-compose.yml`, and related sections in `README.md`.

## MVP Documentation Rule
- Keep one active documentation set during MVP phase.
- Do not create duplicate versions of the same planning document before MVP completion.
- No partial planning updates are allowed: planning and screen documents must stay mutually consistent after every change.
