# AGENTS

## Workflow Source
- Project workflow rules are defined in `workflow/*.md`.
- Every new task must follow the relevant workflow file.

## Planning Mode Rule
- Until MVP completion, documentation stays as one living set.
- Do not create parallel version branches of the same planning docs.

## Documentation Rule
- Any behavior, architecture, API, security, runtime, or UX flow change must include related updates in `docs/`.
- If planning assumptions change, update all files in `docs/planning/` and all files in `docs/ui/` in the same change set.
- For behavior-level changes, `README.md` updates are mandatory in the same change set.
- If runtime or developer workflow changes, update `Makefile`, `Dockerfile`, and `docker-compose.yml` as needed in the same change set.

## Runtime Agents
- Voice Agent: interprets user intent from voice command/transcript.
- Action Agent: maps intent to allowed web actions with guardrails.
- Safety Agent: enforces sensitive-input boundaries and high-impact confirmation.

## Scope Rule
- Browser-session UX is mandatory for MVP.
- Sensitive credentials must never be sent to LLM services.

## Engineering Rule
- Backend implementation must follow strict DDD + CQRS.
- Runtime implementation must be TypeScript-first for MVP.
- Use strict language best practices for the selected stack.
- Do not keep dead code.
- Do not introduce avoidable code duplication.
- Quality gate commands are mandatory before delivery.
