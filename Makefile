.PHONY: docker-env-check docker-build docker-start docker-stop docker-ps docs-check quality-readiness-check lint typecheck format-check format-fix test quality quality-fix

COMPOSE_ENV_FILE := .env
COMPOSE := docker compose --env-file $(COMPOSE_ENV_FILE)

docker-env-check:
	@test -f "$(COMPOSE_ENV_FILE)" || (echo "Missing $(COMPOSE_ENV_FILE). Create it from .env.example first." >&2; exit 1)

docker-build: docker-env-check
	$(COMPOSE) build

docker-start: docker-env-check
	$(COMPOSE) up -d

docker-stop:
	$(COMPOSE) down

docker-ps:
	$(COMPOSE) ps

quality-readiness-check:
	@test -f "package.json" || (echo "Missing package.json. Initialize TypeScript runtime first." >&2; exit 1)
	@command -v npm >/dev/null 2>&1 || (echo "npm is required for quality checks." >&2; exit 1)

lint: quality-readiness-check
	npm run lint

typecheck: quality-readiness-check
	npm run typecheck

format-check: quality-readiness-check
	npm run format:check

format-fix: quality-readiness-check
	npm run format

test: quality-readiness-check
	npm test

quality: lint typecheck format-check test

quality-fix: lint format-fix

docs-check:
	@test -f "docs/planning/PRD.md"
	@test -f "docs/planning/KPI-event-mapping.md"
	@test -f "docs/planning/Pilot-task-target-catalog.md"
	@test -f "docs/planning/MVP-screen-flow-state-machine.md"
	@test -f "docs/planning/Architecture-mobile-backend-worker.md"
	@test -f "docs/planning/AWS-network-topology.md"
	@test -f "docs/planning/Security-privacy-policy-baseline.md"
	@test -f "docs/planning/8-week-milestone-plan-KPIs.md"
	@test -f "docs/planning/Engineering-standards-quality-gates.md"
	@test -f "docs/ui/UI-design-system.md"
	@test -f "docs/ui/MVP-screen-blueprint.md"
	@test -f "docs/ui/Concrete-design-plans.md"
	@test -f "docs/ui/Figma-frames-components-state-binding.md"
