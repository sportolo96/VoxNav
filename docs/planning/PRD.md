# VoxNav PRD (MVP Planning Draft)

Date: 2026-04-26  
Scope: Web-only MVP, browser-session UX

## 1. Product Summary
VoxNav is a voice-first, interactive agent browser mobile app where the user and AI complete live web navigation tasks together inside one active browser session. MVP product direction is assistive-first: the primary target is blind/low-vision and mobility-impaired users who need reliable, low-touch web task completion. The user stays in control through explicit confirmations for high-impact actions and can switch to Sensitive Input Mode for authentication steps where no credential data is sent to LLM services.

## 2. Problem and Value
Many web flows still require fast visual scanning and precise tapping. This creates a daily barrier for blind, low-vision, and mobility-impaired users. VoxNav reduces this barrier by turning voice intent into guided browser actions with spoken and visual feedback, while preserving user control and privacy on sensitive flows.

## 3. Initial ICP and Personas
Primary ICP: smartphone users with accessibility needs who repeatedly complete structured web tasks and benefit from voice-first, low-touch interaction.

Initial personas:
- Blind or low-vision user who relies on voice output and screen reader support.
- Mobility-impaired user who needs larger targets, fewer precision gestures, and hands-free control.
- Caregiver-assisted user who needs predictable, safe high-impact confirmations.

## 4. Top 3 MVP Use Cases
1. Web form completion: fill and submit non-sensitive forms with explicit confirm before final submit.
2. Content reading and summarization: read and summarize visible web content through spoken and textual feedback.
3. Web service navigation: navigate and complete multi-step web flows by voice (find, click, scroll, read) with minimal precise tapping.

## 5. Primary Interaction Loop
1. User speaks command.
2. System transcribes and interprets command.
3. Agent proposes/executes allowed browser action.
4. User receives spoken/text feedback and sees updated state.
5. If action is high-impact, explicit user confirmation is required before execution.
6. Loop continues until user says done or task reaches completed/failed state.

## 6. Supported MVP Command Set (Approved)
User-level command intents:
- Open/navigate: "Go to [URL/site]".
- Find/search: "Search for [query]".
- Click: "Click [visible label/button/link]".
- Scroll: "Scroll up/down [amount]".
- Type: "Type [text] into [field]" (blocked from cloud path in Sensitive Input Mode).
- Read: "Read what is visible".
- Summarize: "Summarize this page/section".
- Clarify: answer follow-up disambiguation questions.
- Finish: "Done", "Stop", "Cancel this action".

Agent runtime action set:
- `navigate`, `click`, `scroll`, `type`, `read_visible`, `summarize`, `done`, `failed`

Ambiguity policy:
- If target/action is ambiguous, agent must ask a follow-up question instead of guessing.

## 7. Scope Boundaries
### In MVP (Frozen)
- Browser-session based UX (no standalone job/task queue UX).
- Web-only flows inside mobile webview/browser engine.
- Voice command loop with transcript and action feedback.
- Sensitive Input Mode for auth contexts:
  - No screenshot upload.
  - No DOM upload.
  - No cloud transcript/credential payload.
  - Local dictation/manual input only.
  - Resume with `auth_completed` signal.
- DOM/text-first page understanding with vision fallback only when needed.
- Explicit confirmation modal for send/submit/payment-like actions.
- Session timeline and event logging for traceability.
- Accessibility hard rules:
  - Every core action has a voice-path alternative.
  - No essential action requires precision multi-touch gesture.
  - Critical state changes are announced for screen readers and spoken feedback.
- Localization policy:
  - MVP supports `HU` and `EN` UI language.
  - If device/app language is Hungarian, UI defaults to Hungarian.
  - For every non-Hungarian device language, UI defaults to English.
  - On device locale change during runtime, switch language only at safe boundary:
    - immediate switch when no blocking flow is active
    - deferred switch when approval modal or sensitive mode is active

### Out of MVP (Frozen)
- Native app automation outside webview.
- Desktop/browser-extension products.
- Multi-agent orchestration.
- Autonomous background task execution without active session context.
- Full RPA integrations and enterprise admin suite.
- Non-web channels (email client APIs, local OS file automation) beyond web interaction.

## 8. Market Focus and Compatibility Boundary
Beachhead positioning for pilot:
- Assistive mobile browsing for repeatable web tasks in accessibility-focused user cohorts.
- Initial distribution hypothesis:
  - Disability community pilot groups and accessibility organizations.
  - Referral-led onboarding through caregivers and support networks.

MVP supported site classes:
- Text-rich content pages with standard DOM.
- Standard HTML form-driven flows.
- Predictable navigation structures with visible labels.

MVP non-guaranteed classes:
- Heavy canvas-only interfaces with poor accessibility metadata.
- Aggressive anti-bot/progressive challenge flows.
- Sites where core flow is blocked by non-bypassable CAPTCHA without user handoff.

## 9. Pilot Validation Target Strategy (Best Practice)
- Primary pilot validation uses controlled fixture pages for deterministic measurements across users.
- External real-world pages are secondary validation only and do not replace fixture-based KPI baselines.
- Locked pilot task targets are defined in `docs/planning/Pilot-task-target-catalog.md`.

## 10. Non-Functional Requirements
- Low-latency command feedback suitable for conversational use.
- Reliable action execution with clear failure states and recovery prompts.
- Secure defaults: authenticated sessions, least-privilege access, abuse protection.
- Accessibility-first operation for voice + visual controls.
- Cost control with DOM/text-first strategy as default.
- Consistent localization behavior with deterministic `HU`/fallback `EN` language selection and safe-boundary runtime switching.

## 11. Confirmed MVP Technology Stack
- Mobile app: React Native + TypeScript.
- Backend API: Node.js + TypeScript.
- Worker runtime: Playwright + TypeScript.
- Data layer: PostgreSQL + Redis.
- Deployment baseline: AWS with one EC2 host and two logical stacks (`dev`, `main`) in phase 1.

## 12. Success KPIs
Primary KPIs:
- Task success rate.
- Assistance-free completion rate (completed without helper takeover).
- Voice-only completion rate (completed with no manual handoff and no non-exception manual override events).
- Handoff rate to manual control.
- Average time-to-complete.
- Approval friction (number and completion rate of approval prompts).
- Cost per session.

Initial KPI targets for MVP pilot:
- Task success rate: >= 70%.
- Assistance-free completion rate: >= 60%.
- Voice-only completion rate: >= 50%.
- Handoff rate: <= 25%.
- Avg time-to-complete vs per-user manual baseline: >= 20% faster on target tasks.
- Approval completion rate: >= 90% (for required approvals).
- Cost/session (AI + infra): <= $0.20 base-case.

## 13. Pricing Hypothesis
Three-tier hypothesis:
- Free: limited monthly sessions + capped commands/session.
- Plus: higher monthly session cap + longer session duration for frequent independent use.
- Care/Org: pooled usage with caregiver or organization-level controls.

Unit economics model:
- Best case: high DOM/text usage, low vision fallback frequency.
- Base case: mixed DOM/text with occasional vision.
- Worst case: high fallback/long sessions; safeguarded by usage caps and throttles.

## 14. Assumptions and Risks
- Web compatibility varies by site complexity and anti-bot constraints.
- Sensitive Input Mode transitions must be highly reliable to maintain trust.
- High-impact approval prompts may add friction if not timed well.
- Cost can rise if fallback-to-vision rate is not tightly controlled.
- Over-broad "works on every website" positioning would damage trust; launch messaging must clearly describe supported and non-guaranteed site classes.

## 15. MVP Exit Criteria
- Scope freeze accepted (In/Out MVP finalized).
- Command set approved.
- Top 3 locked pilot use cases approved exactly as defined in this PRD.
- Pilot task target catalog approved and used for deterministic KPI runs.
- Screen/state flow approved.
- Architecture/API/timeline/event taxonomy approved.
- Critical event payload enums approved (`manual_handoff_required`, `manual_override_started`, `accessibility_incident`).
- Security/privacy baseline approved.
- Accessibility acceptance criteria and pilot KPI instrumentation approved.
- KPI-to-event mapping document approved.
- 8-week execution plan approved.
