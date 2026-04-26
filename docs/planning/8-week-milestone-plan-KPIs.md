# VoxNav 8-Week Milestone Plan With KPIs (MVP, Web-Only)

Date: 2026-04-26  
Mode: Planning

## 1. KPI Definitions
- Task success rate: completed tasks / started tasks.
- Assistance-free completion rate: completed tasks without helper takeover / completed tasks.
- Voice-only completion rate: completed tasks with no `manual_handoff_required` and no `manual_override_started` where `is_planned_exception=false` / completed tasks.
- Handoff rate: sessions handed to manual control / total sessions.
- Average time-to-complete: mean duration from first command to done, compared to each participant's own manual baseline on the same task class.
- Approval friction: approvals per task + approval completion time.
- Cost per session: total AI + infra cost / completed sessions.
- Accessibility incident rate: blocked sessions caused by missing labels/focus/order/readout issues / total sessions.

Target corridor for pilot readiness:
- Task success rate: >= 70%.
- Assistance-free completion rate: >= 60%.
- Voice-only completion rate: >= 50%.
- Handoff rate: <= 25%.
- Avg time-to-complete improvement vs per-user manual baseline: >= 20%.
- Approval completion rate: >= 90%.
- Cost per session (base-case): <= $0.20.
- Accessibility incident rate: <= 5%.

## 2. Week-by-Week Milestones
### Week 1: Product Freeze and Success Criteria
Deliverables:
- PRD finalized.
- In-MVP / Out-of-MVP freeze signed off.
- Approved command set and ambiguity policy.
- Supported vs non-guaranteed website class list approved for launch messaging.
- KPI-to-event mapping table approved as implementation contract.
- Payload enum freeze approved for `manual_handoff_required`, `manual_override_started`, and `accessibility_incident`.

KPI focus:
- KPI formulas and instrumentation requirements documented.

### Week 2: UX Flow and State Definitions
Deliverables:
- Browser-first MVP screen flow approved.
- Voice capture states approved (`idle`, `listening`, `processing`, `error`).
- High-impact approval modal flow approved.
- Voice-only completion path and no-precision-tap rule validated in flows.
- Localization behavior frozen:
  - Device Hungarian -> app Hungarian.
  - Any non-Hungarian device language -> app English.
  - Runtime language change applies only at safe boundary (deferred during approval/sensitive mode).

KPI focus:
- Approval friction and accessibility incident measurement design finalized.

### Week 3: Sensitive Input Mode Policy Finalization
Deliverables:
- Trigger rules approved.
- Sensitive mode hard constraints documented (no screenshot/DOM/cloud transcript).
- `auth_completed` resume signaling defined.

KPI focus:
- Sensitive-mode false-positive/false-negative tracking plan defined.

### Week 4: Architecture and API Contracts
Deliverables:
- Mobile/backend/worker component architecture approved.
- AWS network topology plan approved (`dev` + `main`, cost guardrails).
- Session lifecycle API contract draft approved.
- Session timeline schema + event taxonomy approved.

KPI focus:
- End-to-end event coverage map for all KPI signals finalized.

### Week 5: Security, Privacy, and Compliance Baseline
Deliverables:
- AuthN/AuthZ baseline signed off.
- Rate-limit and abuse-control policy approved.
- Data retention + redaction baseline approved.
- Accessibility checklist draft approved.
- Sensitive mode and screen-reader announcement test protocol approved.

KPI focus:
- Security and privacy quality gates mapped to release criteria.

### Week 6: Pricing and Unit Economics
Deliverables:
- 3-tier pricing hypothesis documented.
- Best/base/worst unit economics model documented.
- Usage caps linked to cost/session protection strategy.
- Assistive-first positioning and pilot packaging validated with target cohort feedback.

KPI focus:
- Cost/session forecast bounds validated for pilot volume assumptions.

### Week 7: Pilot Plan and Readiness Review
Deliverables:
- Pilot protocol for 10-20 users finalized.
- Top 3 MVP use cases locked for testing:
  - web form completion
  - content reading and summarization
  - web service navigation
- Pilot task target catalog approved (`docs/planning/Pilot-task-target-catalog.md`).
- Test scripts and success/failure labeling rubric approved.
- Cohort composition lock: blind/low-vision and mobility-impaired users included by design.
- Pilot recruitment channels confirmed (accessibility organizations, caregiver networks, direct referrals).

KPI focus:
- Baseline target thresholds and go/no-go criteria approved.

### Week 8: Pilot Execution and Decision Gate
Deliverables:
- Pilot run completed with KPI report.
- Findings: success drivers, failure buckets, privacy incidents (if any).
- Scale, iterate, or narrow decision memo.

KPI focus:
- Measured values vs targets across all core KPIs.

## 3. Pilot Plan (10-20 Users)
- Cohort: initial assistive-first ICP users with recurring web workflows.
- Accessibility composition target:
  - At least 50% blind/low-vision participants.
  - At least 30% mobility-impaired participants.
  - Categories may overlap for the same participant.
- Session mix: at least 3 prioritized MVP use cases per user.
- Session mix rule:
  - each participant runs all 3 locked MVP use cases at least once.
- Data captured: timeline events, approvals, completion outcomes, intervention points, accessibility incidents, cost/session.
- Data captured must include structured payloads for:
  - `manual_handoff_required.reason_code`
  - `manual_override_started.reason_code`
  - `accessibility_incident.category`
- Output: KPI dashboard + qualitative trust/usability feedback.

## 4. Go/No-Go Gate (Post Week 8)
Go criteria:
- All safety/privacy hard constraints satisfied.
- KPI corridor met or near-met with clear remediation path.
- Cost/session supports base-case pricing hypothesis.
- Accessibility incident rate within target corridor with no unresolved critical blockers.

No-go / Iterate criteria:
- Persistent failure in sensitive-mode trust boundaries.
- Task success below threshold without short-term fix path.
- Cost/session unsustainable under base-case usage.
- Repeated accessibility-critical failures (voice-only path, screen-reader order, confirmation clarity).
