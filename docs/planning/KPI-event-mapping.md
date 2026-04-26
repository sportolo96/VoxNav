# VoxNav KPI Event Mapping (MVP)

Date: 2026-04-26  
Scope: Event-level measurement contract for pilot KPI calculation

## 1. Purpose
This document defines exactly which timeline events are used to calculate each KPI. This avoids ambiguity between product, engineering, and analytics during pilot evaluation.

## 2. Mapping Table
| KPI | Formula | Required events | Calculation notes |
|---|---|---|---|
| Task success rate | `completed / session_started` | `session_started`, `completed` | Unit: session. Exclude sessions missing `session_started`. |
| Assistance-free completion rate | `completed_without_manual_handoff / completed` | `completed`, `manual_handoff_required` | A completed session counts only if no `manual_handoff_required` occurred before completion. |
| Voice-only completion rate | `voice_only_completed / completed` | `completed`, `manual_handoff_required`, `manual_override_started`, `manual_override_ended`, `sensitive_mode_entered`, `sensitive_mode_exited` | Voice-only means no manual handoff and no manual override with `is_planned_exception=false`. Planned exception in MVP: `auth_sensitive_input` override inside active sensitive mode only. |
| Handoff rate | `manual_handoff_required / session_started` | `session_started`, `manual_handoff_required` | Multiple handoff events in one session count as one handed-off session. |
| Average time-to-complete | `avg(completed.timestamp - first_user_command.timestamp)` | `user_command`, `completed` | Compared against each participant's manual baseline on the same use-case class. |
| Approval completion rate | `(approval_approved + approval_rejected) / approval_required` | `approval_required`, `approval_approved`, `approval_rejected` | Measures decision completion, not approval positivity. |
| Approval friction | `approvals_per_task` and `avg(approval_decision_time)` | `approval_required`, `approval_approved`, `approval_rejected`, `completed` | Decision time measured from `approval_required` to terminal approval decision event. |
| Cost per session | `sum(session_cost_estimate) / completed` | `completed` (+ per-event `cost_estimate`) | `cost_estimate` is aggregated by `session_id` from timeline payloads. |
| Accessibility incident rate | `sessions_with_accessibility_incident / session_started` | `session_started`, `accessibility_incident` | Count a session once even if multiple accessibility incidents occur. |

## 3. Event Semantics Guardrails
- `manual_handoff_required` payload contract:
  - `reason_code`: one of `captcha_block`, `unsupported_site_class`, `low_action_confidence`, `accessibility_blocker`, `policy_block`, `user_requested`
  - `was_user_initiated`: boolean
  - `recommended_next_step`: short machine-readable hint id
- `manual_override_started` payload contract:
  - `reason_code`: one of `auth_sensitive_input`, `permission_recovery`, `error_recovery`, `accessibility_fallback`, `user_preference`
  - `is_planned_exception`: boolean
  - `channel`: one of `typed_text`, `touch_navigation`, `assistive_tech_control`
  - `trigger_actor`: one of `user`, `system`
- `manual_override_ended` payload contract:
  - `duration_ms`: integer
  - `resolved_by`: one of `user`, `system`
- `accessibility_incident` payload contract:
  - `category`: one of `label_missing`, `focus_order`, `announcement_missing`, `contrast_issue`, `touch_target_too_small`, `other`
  - `severity`: one of `low`, `medium`, `high`, `critical`
  - `is_blocking`: boolean
  - `surface`: one of `voice_dock`, `agent_panel`, `approval_modal`, `sensitive_banner`, `other`
- `completed` and `failed` are terminal and mutually exclusive per session.
- KPI reporting window and timezone must be explicitly stated in each report export.
- KPI rollups must deduplicate by `session_id` before aggregation.

## 4. Acceptance
- Product, backend, and analytics owners approve this mapping before implementation.
- Any KPI definition change requires synchronized updates to:
  - `docs/planning/PRD.md`
  - `docs/planning/8-week-milestone-plan-KPIs.md`
  - this file
