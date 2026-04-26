# VoxNav MVP Screen Blueprint

Date: 2026-04-26  
Scope: Mobile web-only MVP

## 1. Screen Inventory
1. Browser Session Screen (primary)
2. Approval Modal (blocking risky actions)
3. Sensitive Input Active Screen State
4. Voice Error Recovery State
5. Session Completion Summary

## 2. Primary Screen Layout
```mermaid
flowchart TD
    A["Top Bar\nURL + Lock + Session"] --> B["WebView Area\nLive Website"]
    B --> C["Agent Panel\nPlan + Result + Clarification"]
    C --> D["Voice Bar\nMic + Wave + Transcript"]
```

Structural ratios:
- Top bar: 9%
- WebView: 56%
- Agent panel: 20%
- Voice bar: 15%

## 3. Browser Session Screen Spec
Top bar:
- Domain visibility.
- Session status.
- Sensitive mode status chip.

WebView area:
- Main browsing surface.
- No overlays except critical approval and sensitive banners.

Agent panel:
- Last interpreted command.
- Current action or follow-up question.
- Latest execution result.

Voice bar:
- States: `idle`, `listening`, `processing`, `error`.
- One-tap microphone trigger.
- Transcript preview with truncation and expand.
- Always-available `Stop` voice command for immediate interruption.
- Manual override indicator when fallback input is active.

## 4. Approval Modal Spec
Modal sections:
- Action summary in plain language.
- Target domain and element intent.
- Risk label (`send`, `submit`, `payment-like`).
- Buttons: `Cancel`, `Approve`.

Behavior:
- Blocks background action execution.
- Logs approval decision before continuation.
- Cancelling returns to safe session state.

## 5. Sensitive Input Active State
Entry triggers:
- Password field detected.
- OTP field detected.
- Authentication URL pattern detected.
- User manually enables secure input mode.

UI behavior:
- Persistent red sensitive-mode banner.
- Cloud/agent capture disabled indicator.
- Input controls switch to local dictation/manual typing.

Exit:
- `auth_completed` signal.

## 6. Error Recovery State
Voice/processing error UI:
- Human-readable error title.
- Retry primary CTA.
- Fallback option: manual text command input.
- Maintains current browser state without forced reset.
- Includes spoken recovery guidance for non-visual use.

## 7. Completion Summary
Displayed when user says done or task ends:
- Session status (`completed` or `failed`).
- Short action timeline summary.
- Option to start a new session.
- No user-facing export/replay controls in MVP completion view.

## 8. Scalability-Ready UI Rules
- Keep screen structure static across tasks.
- Reuse the same component set for all flows.
- Add new capabilities by extending panel content, not layout complexity.

## 9. Assistive-First UI Rules
- Every primary user journey must be completable with voice-first flow.
- No required precision tapping for critical path actions.
- Approval and sensitive-mode transitions must expose text + icon + spoken message.
- Localization rule for all screens:
  - Device Hungarian -> Hungarian UI copy.
  - Any non-Hungarian device language -> English UI copy.
  - Runtime locale switch is deferred while approval modal or sensitive mode is active.

## 10. Wireframe Assets
- `docs/assets/voxnav-mvp-mobile-wireframes.png`
- `docs/assets/voxnav-agent-browser-mobile-wireframes.png`
