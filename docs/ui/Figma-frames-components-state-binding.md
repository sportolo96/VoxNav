# VoxNav Figma Frames, Component Naming, And API/State Binding

Date: 2026-04-26  
Scope: Dev-ready UI handoff contract for MVP

## 1. Figma File Structure And Frame List
Figma file name:
- `VoxNav_MVP_UI`

Page list (fixed order):
1. `00_Cover`
2. `01_Foundations`
3. `02_Components`
4. `03_Screens`
5. `04_Flows`
6. `05_Handoff`

### 1.1 Screen Frame Naming Convention
Pattern:
- `SCR-{screenNumber}_{screenName}_{state}_{device}`

Device suffix:
- `IOS390x844`
- `AND360x800`

Required frames:
1. `SCR-01_MainSession_idle_IOS390x844`
2. `SCR-01_MainSession_listening_IOS390x844`
3. `SCR-01_MainSession_processing_IOS390x844`
4. `SCR-01_MainSession_error_IOS390x844`
5. `SCR-02_SensitiveInput_active_IOS390x844`
6. `SCR-03_ApprovalModal_open_IOS390x844`
7. `SCR-04_CompletionSummary_completed_IOS390x844`
8. `SCR-04_CompletionSummary_failed_IOS390x844`
9. Same 8 frames duplicated with `AND360x800` suffix.

### 1.2 Flow Frames
Required flow frames:
1. `FLOW-01_CommandLoop`
2. `FLOW-02_ApprovalLoop`
3. `FLOW-03_SensitiveModeLoop`
4. `FLOW-04_ErrorRecoveryLoop`

## 2. Component Naming Convention
### 2.1 Figma Component Naming
Pattern:
- `VN/{Layer}/{Component}/{Variant}`

Examples:
- `VN/Foundation/Color/Primary`
- `VN/Foundation/Typography/Body16`
- `VN/Navigation/TopBar/Default`
- `VN/Voice/VoiceButton/Listening`
- `VN/Voice/ManualOverridePill/Active`
- `VN/Agent/Panel/Expanded`
- `VN/Modal/Approval/Open`
- `VN/Banner/Sensitive/Active`

### 2.2 Code Component Naming
Pattern:
- PascalCase names in code.
- File names match component names.

Examples:
- `BrowserTopBar.tsx`
- `WebViewport.tsx`
- `AgentPanel.tsx`
- `VoiceDock.tsx`
- `ManualOverridePill.tsx`
- `ApprovalModal.tsx`
- `SensitiveModeBanner.tsx`
- `CompletionBottomSheet.tsx`

### 2.3 Token Naming
Pattern:
- `category.group.name`

Examples:
- `color.brand.primary`
- `color.voice.gradientStart`
- `space.16`
- `radius.modal.18`
- `motion.voice.pulse.1200`

## 3. Screen-To-API Binding Plan
Base path:
- `/v1`

### 3.1 Main Session Screen
Read:
- `GET /sessions/{session_id}`
- `GET /sessions/{session_id}/stream`

Write:
- `POST /sessions/{session_id}/commands`

UI update events:
- `user_command`
- `agent_plan`
- `action_executed`
- `action_failed`
- `clarification_requested`
- `manual_override_started`
- `manual_override_ended`

### 3.2 Approval Modal
Trigger event:
- `approval_required`

Write:
- `POST /sessions/{session_id}/approvals/{approval_id}`
  - payload decision: `approve` or `reject`

UI update events:
- `approval_approved`
- `approval_rejected`

### 3.3 Sensitive Input Mode
Trigger events:
- `sensitive_mode_entered`
- local detection rules from client

Write on exit:
- `POST /sessions/{session_id}/signals/auth-completed`

UI update event:
- `sensitive_mode_exited`

### 3.4 Completion Summary
Read:
- `GET /sessions/{session_id}/timeline`

Write on close:
- `POST /sessions/{session_id}/close`

Terminal events:
- `completed`
- `failed`
- `session_closed`

MVP control scope:
- Completion view includes `Start new session` and `Close`.
- Do not include user-facing `Export` or `Replay` controls in MVP frames.

## 4. UI State Model (Client)
State slices:
1. `sessionState`
2. `voiceState`
3. `agentState`
4. `approvalState`
5. `sensitiveState`
6. `timelineState`
7. `accessibilityState`
8. `localizationState`

### 4.1 sessionState
Fields:
- `sessionId: string | null`
- `status: 'ready' | 'active' | 'completed' | 'failed' | 'closed'`
- `currentUrl: string`

### 4.2 voiceState
Fields:
- `captureState: 'idle' | 'listening' | 'processing' | 'error'`
- `transcriptPreview: string`
- `lastError: string | null`
- `isManualOverrideActive: boolean`
- `manualOverrideReason: string | null`

### 4.3 agentState
Fields:
- `lastUserCommand: string`
- `agentMessage: string`
- `currentAction: 'navigate' | 'click' | 'scroll' | 'type' | 'read_visible' | 'summarize' | 'done' | 'failed' | null`
- `needsClarification: boolean`
- `clarificationOptions: string[]`

### 4.4 approvalState
Fields:
- `isOpen: boolean`
- `approvalId: string | null`
- `riskType: 'send' | 'submit' | 'payment-like' | null`
- `summary: string`
- `targetDomain: string`

### 4.5 sensitiveState
Fields:
- `isActive: boolean`
- `trigger: 'password_field' | 'otp_field' | 'auth_url' | 'manual' | null`
- `cloudCapturePaused: boolean`

### 4.6 timelineState
Fields:
- `events: TimelineEvent[]`
- `lastEventType: string | null`

### 4.7 accessibilityState
Fields:
- `lastAnnouncement: string | null`
- `screenReaderEnabled: boolean`
- `voiceSafetyCommandAvailable: boolean`

### 4.8 localizationState
Fields:
- `resolvedLocale: 'hu' | 'en'`
- `deviceLocale: string`

Resolution rule:
- If `deviceLocale` is Hungarian, set `resolvedLocale` to `hu`.
- For every non-Hungarian `deviceLocale`, set `resolvedLocale` to `en`.
- On runtime locale change:
  - apply immediately only in non-blocking state
  - if approval modal or sensitive mode is active, defer and apply after safe boundary

## 5. Screen-To-State Binding Table
### 5.1 Main Session Screen
Reads:
- `sessionState`
- `voiceState`
- `agentState`
- `sensitiveState`

Writes:
- `voiceState.captureState`
- `voiceState.isManualOverrideActive`
- `agentState.lastUserCommand`
- `agentState.agentMessage`

### 5.2 Approval Modal
Reads:
- `approvalState`

Writes:
- `approvalState.isOpen`
- `approvalState.approvalId`

### 5.3 Sensitive Input State
Reads:
- `sensitiveState`

Writes:
- `sensitiveState.isActive`
- `sensitiveState.cloudCapturePaused`

### 5.4 Completion Summary
Reads:
- `sessionState.status`
- `timelineState.events`

Writes:
- `sessionState.status`

## 6. Event-To-UI Contract
Mapping:
- `session_started` -> create UI session context.
- `user_command` -> show user command row.
- `agent_plan` -> update agent panel action line.
- `clarification_requested` -> show clarification chips.
- `approval_required` -> open approval modal.
- `action_executed` -> show success line in agent panel.
- `action_failed` -> show error card and retry path.
- `sensitive_mode_entered` -> show red sensitive banner and local-input mode.
- `sensitive_mode_exited` -> hide sensitive banner and resume standard loop.
- `accessibility_incident` -> show recovery guidance and log in timeline panel.
- `manual_handoff_required` -> show explicit handoff reason and safe next step.
- `manual_override_started` -> show manual override status marker for KPI attribution.
- `manual_override_ended` -> clear manual override status marker.
- `locale_changed` -> rerender localized copy after safe boundary check.
- `locale_change_deferred` -> keep current locale until blocking flow ends, then apply pending locale.
- `completed` -> open completion bottom sheet.
- `failed` -> open failure bottom sheet.

## 7. Handoff Acceptance Checklist
- All required Figma pages and frames are present with exact names.
- All required components follow `VN/...` naming.
- API endpoint usage matches architecture contract exactly.
- UI state model matches screen behavior and event mapping.
- No undocumented screen state is introduced.
- No disallowed MVP controls (`Export`, `Replay`) appear in completion frames.
