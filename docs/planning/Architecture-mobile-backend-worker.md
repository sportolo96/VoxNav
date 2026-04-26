# VoxNav MVP Architecture (Mobile + Backend + Worker)

Date: 2026-04-26  
Scope: Web-only MVP, browser-session UX

## 1. Architecture Goals
- Clear responsibility split across mobile, backend API/orchestrator, and execution worker.
- Predictable and auditable session lifecycle.
- Privacy-preserving sensitive input handling.
- Cost-optimized runtime (DOM/text-first, vision fallback only when needed).
- Accessibility-first runtime behavior for blind/low-vision and mobility-impaired users.

## 2. Component Diagram
```mermaid
flowchart LR
    U["User"] --> M["Mobile App\n(WebView + Voice UI + Local Sensitive Mode)"]
    M --> B["Backend API / Session Orchestrator"]
    B --> O["Agent Orchestration Service\n(Intent + Planning + Guardrails)"]
    O --> W["Worker\n(Playwright Executor + DOM/Text Extractor + Vision Fallback)"]
    W --> T["Session Timeline Store"]
    B --> T
    O --> T
    M <-->|"Realtime events/status"| B
```

## 3. Confirmed Stack
- Mobile app: React Native + TypeScript.
- Backend API and orchestration: Node.js + TypeScript.
- Worker executor: Playwright + TypeScript.
- Data services: PostgreSQL + Redis.

## 4. Responsibility Split
Mobile app:
- Browser-first UI and live webview rendering.
- Voice capture/transcript UX states.
- Sensitive Input Mode enforcement on device.
- Approval prompts for high-impact actions.
- Session event display to user.
- Screen-reader and spoken status announcements for critical state transitions.
- Voice-path parity for core controls (no mandatory precision gesture dependency).
- Emit `manual_override_started` and `manual_override_ended` events for KPI attribution.
- Localization resolution on startup:
  - Device language Hungarian -> UI in Hungarian.
  - Any non-Hungarian device language -> UI in English.
- Runtime locale-change handling:
  - Re-evaluate locale on app foreground/resume.
  - If no blocking flow is active, apply language switch immediately and emit `locale_changed`.
  - If approval modal or sensitive mode is active, defer switch until that flow closes and emit `locale_change_deferred`.

Backend API / orchestrator:
- Session lifecycle ownership (create, command intake, approval routing, close).
- AuthN/AuthZ checks, rate limiting, abuse controls.
- Event ingestion, timeline persistence, observability hooks.
- Realtime event streaming to mobile clients.

Worker:
- Deterministic browser actions (`navigate`, `click`, `scroll`, `type`).
- Page understanding pipeline (DOM/text extraction first).
- Vision fallback only on explicit criteria.
- Action result packaging + failure reasons.
- Compatibility boundary enforcement for unsupported site classes with explicit handoff reasons.

## 5. Runtime Behavior (Command Path)
1. Mobile sends command to backend with active `session_id`.
2. Backend validates auth, session status, and policy guards.
3. Orchestrator resolves intent and action plan.
4. If high-impact action, backend emits `approval_required` and waits.
5. After approval (or for safe action), worker executes action.
6. Worker returns result + extracted text/context.
7. Backend appends timeline events and streams updates to mobile.

## 6. DOM/Text-First With Vision Fallback Criteria
Default path:
- Use Playwright-accessible DOM/text extraction.
- Use visible text + structural cues for read/summarize.

Fallback to vision only if:
- Required target lacks reliable DOM/text anchors.
- Canvas/image-driven UI blocks text-first interaction.
- Text extraction confidence below threshold.

Fail-safe user handoff if:
- CAPTCHA or anti-bot challenge blocks deterministic action path.
- Accessibility metadata is insufficient for confident safe action.

## 7. Session Lifecycle API Draft
Base path: `/v1`

Session lifecycle:
- `POST /sessions` -> create session.
- `GET /sessions/{session_id}` -> get current session status.
- `POST /sessions/{session_id}/commands` -> submit voice command text/intent.
- `POST /sessions/{session_id}/approvals/{approval_id}` -> approve/reject risky action.
- `POST /sessions/{session_id}/signals/auth-completed` -> exit sensitive mode without credential payload.
- `POST /sessions/{session_id}/close` -> close session.

Observability:
- `GET /sessions/{session_id}/timeline` -> ordered event history.
- `GET /sessions/{session_id}/stream` -> realtime event stream channel.

## 8. Session Timeline Schema (Draft)
Required fields:
- `event_id` (UUID)
- `session_id` (UUID)
- `timestamp` (ISO-8601 UTC)
- `event_type` (enum)
- `actor` (`user`, `agent`, `system`, `worker`)
- `correlation_id` (command/action grouping)
- `payload` (redacted JSON)

Optional fields:
- `action_type`
- `approval_id`
- `latency_ms`
- `cost_estimate`
- `error_code`
- `reason_code`
- `severity`
- `is_planned_exception`

## 9. Event Taxonomy (Draft)
Core events:
- `session_started`
- `user_command`
- `agent_plan`
- `clarification_requested`
- `approval_required`
- `approval_approved`
- `approval_rejected`
- `action_executed`
- `action_failed`
- `sensitive_mode_entered`
- `sensitive_mode_exited`
- `completed`
- `failed`
- `session_closed`
- `accessibility_incident`
- `manual_handoff_required`
- `manual_override_started`
- `manual_override_ended`
- `locale_changed`
- `locale_change_deferred`

## 10. Critical Event Payload Contracts
- `manual_handoff_required` must include `reason_code`, `was_user_initiated`, and `recommended_next_step`.
- `accessibility_incident` must include `category`, `severity`, `is_blocking`, and `surface`.
- `manual_override_started` must include `reason_code`, `is_planned_exception`, `channel`, and `trigger_actor`.
- Detailed KPI payload constraints and enums are defined in `docs/planning/KPI-event-mapping.md`.

## 11. Acceptance Mapping
- Component split (mobile/backend/worker) is explicit.
- API contract draft for session lifecycle is defined.
- Session timeline schema is defined.
- Event taxonomy includes required traceability events.

## 12. Network Topology Reference
- Detailed AWS network plan: `docs/planning/AWS-network-topology.md`
