# Git Delivery Workflow

## Scope
Source control and delivery process during MVP build phase.

## Rules
1. Work from feature branches only.
2. Keep commits scoped to one cohesive change set.
3. Run required checks before commit/push:
   - `make lint`
   - `make typecheck`
   - `make format-check`
   - `make test`
   - `make quality`
4. Include documentation and planning updates with behavior changes in the same change set.
5. If planning assumptions changed, include synchronized updates to all `docs/planning/*.md` and all `docs/ui/*.md` files in the same change set.
6. If environment variables changed, commit the matching `.env.example` update and local `.env` sync in the same workflow.
7. If runtime setup/build/start/check flow changed, include required updates to `Makefile`, `Dockerfile`, and `docker-compose.yml` in the same change set.
8. Until the first stable release, prefer removing unused code instead of preserving deprecated code paths.
9. Reject changes that introduce avoidable duplication or dead code.
10. Prepare pull request text with Summary, Validation, and Notes sections.

## Required Result
- Traceable delivery path.
- Reproducible validation evidence.
- No drift between implementation and documentation.
