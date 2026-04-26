# Feature Implementation Workflow

## Scope
Implementation work for mobile app, backend API, worker runtime, and session observability in TypeScript-first stack.

## Steps
1. Confirm change scope against MVP boundaries in `docs/planning/PRD.md`.
2. Define API contract updates before implementation.
3. Define domain model and use cases with strict DDD + CQRS structure.
4. Implement with clear split: mobile, backend, worker responsibilities and strict language best practices.
5. Add tests for domain logic and key integration paths.
6. Keep tests isolated from real AI calls and external network dependency where possible.
7. Run quality gates before commit (`make lint`, `make typecheck`, `make format-check`, `make test`, `make quality`).
8. If an environment variable is added, changed, or removed, update both `.env` and `.env.example` in the same change set.
9. If an environment variable becomes unnecessary before the first stable release, remove it from `.env` and `.env.example`.
10. Until the first stable release, do not keep deprecated code paths for unused behavior; remove unused code directly.
11. If implementation changes runtime behavior or developer workflow, update `Makefile`, `Dockerfile`, and `docker-compose.yml` as needed in the same change set.
12. Update docs and `README.md` immediately when development changes behavior, scope, UX, architecture, security, runtime assumptions, or runtime tooling.
13. If planning-level assumptions change, update every planning document in `docs/planning/` and every screen/UI planning document in `docs/ui/` in the same change set.
14. If KPI/event semantics change, update `docs/planning/KPI-event-mapping.md` and related payload contracts in architecture docs in the same change set.
15. Confirm no duplicate versioning of planning docs was introduced.
16. Prevent code duplication and dead code in every change set; refactor or remove immediately instead of deferring.

## Required Result
- Reproducible local runtime.
- Traceable session timeline and events.
- Cohesive code and documentation updates in one change set.
- No dead code and no intentional code duplication left in the changed scope.
