# VoxNav Security & Privacy Policy Baseline (MVP)

Date: 2026-04-26  
Scope: Web-only MVP, planning baseline

## 1. Policy Objectives
- Protect user data and session integrity by default.
- Enforce strict privacy boundaries for authentication/credential flows.
- Ensure traceability for security and operational investigations.
- Minimize retained sensitive content while preserving product observability.
- Protect accessibility-critical interaction integrity so blind and mobility-impaired users receive accurate, timely safety feedback.

## 2. Data Classification and Handling
Data classes:
- Public operational metadata (non-sensitive telemetry).
- Session interaction data (commands, action results, event logs).
- Sensitive authentication input (password, OTP, security answers).

Handling baseline:
- Encrypt data in transit (TLS) and at rest.
- Minimize payload collection to what is required for execution and debugging.
- Apply redaction before persistence for user-provided content where feasible.
- Restrict access by role and need-to-know.

## 3. Sensitive Input Mode Policy (Mandatory)
Activation triggers:
- Password/OTP field detection.
- Auth-related URL/pattern detection.
- User manual secure-mode activation.

Enforcement guarantees while active:
- No screenshot upload to LLM services.
- No DOM upload to LLM services.
- No cloud transcript for credential content.
- Local dictation or manual input only.

Exit:
- `auth_completed` signal only, with no credential payload.

User assurance requirements:
- Enter/exit of sensitive mode must always produce visible and spoken status feedback.
- Any blocked cloud operation in sensitive mode must return explicit user-facing reason text.

## 4. AuthN / AuthZ Baseline
Authentication:
- User authentication required for all session APIs.
- Short-lived access tokens with secure refresh flow.
- Device/session binding for active browser session context.

Authorization:
- Session-scoped authorization checks on every endpoint.
- Deny cross-user session access by default.
- Enforce least-privilege internal service permissions.

## 5. Abuse Prevention and Rate Limits
Controls:
- Per-user and per-device request throttling.
- Burst and sustained rate limits on command endpoints.
- Idempotency keys for critical action/approval APIs.
- Challenge or temporary lockout on suspicious traffic patterns.
- Audit logs for abuse events and policy enforcement decisions.

## 6. Redaction and Retention Baseline
Redaction rules:
- Never persist raw password/OTP/security-answer content.
- Redact obvious credential-like strings in logs and analytics.
- Strip sensitive form values from stored payloads.

Retention policy draft:
- Session timeline/events: retain for limited operational window (for example 30 days).
- Aggregated KPI metrics: retain longer in de-identified form.
- Security incident logs: retain per legal/compliance requirement.
- User-initiated deletion/export support planned for post-MVP hardening.

## 7. Accessibility Baseline (MVP)
Checklist:
- Voice and touch alternatives for all primary actions.
- Clear visual indicators for voice state and sensitive mode.
- Approval modals readable by screen readers.
- High-contrast support for critical status indicators.
- Error states include actionable recovery guidance.
- Focus order and announcements must remain deterministic during modal and banner transitions.
- Critical confirmation prompts must be understandable without seeing the screen.

## 8. Accessibility Safety And Trust Controls
- Risky-action confirmations must include spoken summary, domain, and impact sentence.
- "Stop" and "Cancel action" commands must be available as immediate safety escape paths.
- Session failures must provide recovery choice without forcing precision gestures.
- Accessibility-related failures must be logged in timeline taxonomy for remediation.
- Manual handoff and manual override events must carry structured reason codes for auditability and KPI attribution.

## 9. Security Operations Baseline
- Centralized event timeline for forensic reconstruction.
- Security-relevant event taxonomy and alerting thresholds.
- Incident response runbook draft (triage, containment, communication, postmortem).
- Regular threat model review focused on web navigation abuse and prompt injection vectors.

## 10. Compliance Scope Note
This baseline is a planning policy for MVP and is not legal advice or a final compliance certification. Formal legal/privacy review is required before public launch.
