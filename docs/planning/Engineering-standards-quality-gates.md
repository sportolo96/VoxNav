# VoxNav Engineering Standards And Quality Gates

Date: 2026-04-26  
Scope: MVP development rules for backend and runtime quality

## 1. Engineering Principles
- Backend development follows strict DDD + CQRS.
- Keep clear boundaries between domain, application, infrastructure, and presentation layers.
- Use strict best practices of the selected language/framework.
- Prefer composition and clear contracts over ad-hoc coupling.

## 2. Confirmed Stack Policy
- TypeScript-first implementation is mandatory for MVP runtime code.
- Mobile app: React Native + TypeScript.
- Backend API and worker: Node.js + TypeScript.
- New runtime modules must use strict TypeScript configuration.

## 3. Mandatory Code Health Rules
- No avoidable code duplication in the changed scope.
- No dead code in the changed scope.
- No temporary deprecated fallback path before the first stable release.
- If behavior is removed, remove related unused code and unused configuration.

## 4. Quality Gate Commands
Required checks before commit/push:
- `make lint`
- `make typecheck`
- `make format-check`
- `make test`
- `make quality`

Autofix path:
- `make quality-fix`

## 5. Minimum Tooling Baseline
- ESLint for lint checks.
- TypeScript compiler (`tsc`) for type checks.
- Prettier for format checks.
- Automated tests for changed scope.

## 6. Workflow Integration
- Implementation workflow enforces DDD + CQRS and quality gates.
- Delivery workflow blocks changes that skip quality checks.
- Documentation must be updated when standards or gates change.

## 7. Required NPM Scripts
- `lint`
- `typecheck`
- `format:check`
- `format`
- `test`
