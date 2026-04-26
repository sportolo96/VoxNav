# VoxNav Concrete UI Design Plan (MVP)

Date: 2026-04-26  
Scope: Execution-ready mobile UI plan for web-only MVP

## 1. Device Baselines
- Primary design frame: `390 x 844` (iPhone baseline).
- Secondary check frame: `360 x 800` (Android baseline).
- Safe-area handling is mandatory on top and bottom.
- Layout must keep the same component order on both platforms.

## 2. Global Layout Rules
- 8-point spacing grid.
- Horizontal page padding: `16`.
- Vertical rhythm blocks: `8`, `12`, `16`, `20`.
- Minimum touch target: `56 x 56`.
- Core order is fixed:
  1. Top browser bar
  2. WebView
  3. Agent panel
  4. Voice dock
- Keep one dominant primary action in the bottom zone for easy one-hand access.
- No essential task step may require two-finger or precision gesture input.

## 3. Main Screen Concrete Dimensions
Baseline height references for `390 x 844`:
- Top browser bar: `56` height.
- Sensitive banner (when active): `28` height, directly under top bar.
- Voice dock: `92` height.
- Agent panel:
  - Collapsed: `84` height.
  - Expanded: `220` height max (internal scroll after that).
- WebView gets all remaining vertical space.

Stack behavior:
- Default state: agent panel collapsed.
- On new response: agent panel auto-expands to content, max `220`.
- On user scroll in WebView: agent panel returns to collapsed if no blocking prompt.

## 4. Screen-by-Screen Plan
### 4.1 Browser Session (Primary)
Top bar slots:
- Left: lock icon + domain.
- Center: session state text (`Active`, `Listening`, `Processing`).
- Right: quick actions (`Tabs`, `Menu`).

Agent panel content order:
1. Last user command
2. Agent interpretation
3. Current action/result line
4. Clarification chips if needed

Voice dock content:
- Large mic button in center-left.
- State waveform in center.
- Transcript preview line under waveform.
- Right utility icon for manual text input fallback.
- Voice safety commands always available: `Stop now`, `Cancel action`.
- Manual override status pill appears when fallback input is active.

### 4.2 Sensitive Input Mode Active
- Full-width red banner under top bar with lock icon and text:
  - `Sensitive Input Active`
  - `Cloud capture paused`
- Voice dock label switches to:
  - `Local input only`
- Agent panel disables cloud-analysis hints while active.

### 4.3 Approval Modal (Blocking)
Modal size:
- Width: `calc(100% - 24)`
- Corner radius: `18`
- Max height: `70%`

Section order:
1. Title: action summary
2. Domain + target context
3. Risk chip (`Send`, `Submit`, `Payment-like`)
4. Impact sentence in plain language
5. Action row: `Cancel` (secondary), `Approve` (primary warning style)

Behavior:
- Background content frozen.
- Dismiss via explicit button only.
- Swipe-down close is disabled.

### 4.4 Voice Error State
- Inline error card appears at top of agent panel.
- Card structure:
  - Error title
  - One-sentence cause
  - `Retry` primary action
  - `Use text input` secondary action

### 4.5 Completion Summary
- Bottom sheet after `done` or `failed`.
- Content:
  - Session status badge
  - Three-line timeline summary
  - Primary CTA: `Start new session`
  - Secondary CTA: `Close`

MVP control note:
- No user-facing `Export` or `Replay` button in this flow.
- If data export exists later, it belongs to post-MVP settings, not primary completion UI.

## 5. Component Variants
### 5.1 Voice Button
States:
- `idle`: solid primary.
- `listening`: gradient ring pulse.
- `processing`: rotating subtle indicator.
- `error`: semantic error border + icon.

### 5.2 Agent Message Row
Variants:
- info
- action
- clarification
- warning
- success

Each row uses:
- icon
- single headline
- max 2 body lines before expand.

### 5.3 Risk Chips
Chip types:
- `send`: warning
- `submit`: warning
- `payment-like`: error

## 6. Motion Plan
- Screen entry: `180ms` ease-out.
- Agent panel expand/collapse: `140ms` ease-in-out.
- Voice pulse: `1200ms` loop while listening.
- Approval modal open/close: `160ms`.
- Reduce motion setting must remove pulse and heavy transitions.

## 7. Typography And Copy Usage
- Headlines: `Sora`.
- Body and controls: `Manrope`.
- Diagnostic labels: `JetBrains Mono`.

Copy rules:
- Use short, clear sentences.
- One action per line in agent panel.
- Risk actions use explicit verbs (`Send now`, `Submit form`, `Confirm payment action`).
- Localization rule:
  - Device Hungarian -> Hungarian copy set.
  - Any non-Hungarian device language -> English copy set.
  - Runtime locale switch must wait for safe boundary when blocking modal/sensitive flow is active.

## 8. Accessibility Execution
- Contrast at least WCAG AA.
- All icons require text label pair.
- Screen reader order follows visual order.
- Voice state changes must trigger accessibility announcements.
- Approval modal first focus goes to summary text, then actions.
- Motion-reduced mode is first-class, not optional.
- Primary actions stay in thumb-reachable bottom area.
- Avoid multi-step control clusters that require high precision tapping.
- Sensitive mode enter/exit must announce spoken status.
- Blocking risky-action modal must include spoken summary equivalent.

## 9. Design Handoff Deliverables
Required Figma pages:
1. `Foundations` (tokens, type, spacing, icons)
2. `Components` (all states/variants)
3. `Screens` (all MVP screens and states)
4. `Flows` (command loop, approval loop, sensitive loop)
5. `Proto` (tap-through critical journeys)

Required exports:
- SVG icons
- State screenshots for QA
- Redline measurements for top bar, agent panel, voice dock, modal
Note: this section describes design handoff exports, not in-app user export controls.

## 10. Acceptance Checklist
- All 5 MVP screens designed with concrete dimensions.
- Sensitive mode is visually unmistakable.
- Risky action always routes through approval modal.
- Voice states are visible without ambiguity.
- Layout remains stable on both baseline device sizes.
