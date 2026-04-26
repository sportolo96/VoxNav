# VoxNav

VoxNav is a voice-first, interactive agent browser mobile app where the user and AI work together inside a live browser session, with assistive-first MVP focus for blind/low-vision and mobility-impaired users.

Current repository status:
- Planning-first MVP phase (web-only scope).
- Documentation is the primary source of truth.
- No document version splitting before MVP completion.

## Confirmed MVP Stack
- Mobile app: React Native + TypeScript
- Backend API: Node.js + TypeScript
- Browser worker: Playwright + TypeScript
- Data: PostgreSQL + Redis
- Infra: AWS (`dev` + `main` logical stacks on one EC2 host for phase 1)

## Core Planning Documents
- `docs/planning/PRD.md`
- `docs/planning/KPI-event-mapping.md`
- `docs/planning/Pilot-task-target-catalog.md`
- `docs/planning/MVP-screen-flow-state-machine.md`
- `docs/planning/Architecture-mobile-backend-worker.md`
- `docs/planning/AWS-network-topology.md`
- `docs/planning/Engineering-standards-quality-gates.md`
- `docs/planning/Security-privacy-policy-baseline.md`
- `docs/planning/8-week-milestone-plan-KPIs.md`

## UI Planning
- `docs/ui/UI-design-system.md`
- `docs/ui/MVP-screen-blueprint.md`
- `docs/ui/Concrete-design-plans.md`
- `docs/ui/Figma-frames-components-state-binding.md`

## Workflow Rules
- `AGENTS.md`
- `workflow/docs-maintenance.md`
- `workflow/feature-implementation.md`
- `workflow/git-delivery.md`

## Docker Baseline
The project includes Docker scaffolding for `api`, `worker`, `redis`, and `postgres` services as an MVP foundation.

## Quick Commands
```bash
make docker-build
make docker-start
make docker-ps
make quality
```
