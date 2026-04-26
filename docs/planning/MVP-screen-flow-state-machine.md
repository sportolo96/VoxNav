# VoxNav MVP Screen Flow + State Machine

Date: 2026-04-26  
Scope: Mobile app, web-only MVP, browser-session UX

## 1. MVP Main Screen (Browser-First)
Main screen layout elements:
- URL bar (domain visibility + secure state indicator).
- WebView (primary interaction canvas).
- Voice bar (mic button, waveform, transcript snippet, capture state).
- Agent panel (agent response, planned action, execution status, clarify prompts).
- Sensitive Input indicator (persistent badge/banner when active).
- Accessibility feedback layer (screen-reader announcements + spoken state confirmations).

## 2. Screen Flow (MVP)
```mermaid
flowchart TD
    A["Launch App"] --> B["Start/Resume Browser Session"]
    B --> C["Main Browser Screen"]
    C --> D["Voice Capture: Listening"]
    D --> E["Processing Command"]
    E --> F{"Sensitive Context Triggered?"}
    F -- "Yes" --> G["Sensitive Input Mode Active"]
    G --> H["Local Dictation or Manual Input"]
    H --> I["auth_completed Signal"]
    I --> C
    F -- "No" --> J{"High-Impact Action?"}
    J -- "Yes" --> K["Approval Modal"]
    K -->|Approve| L["Execute Action"]
    K -->|Reject| C
    J -- "No" --> L["Execute Action"]
    L --> M["Agent Feedback + Updated Transcript"]
    M --> C
    C --> N["Done/Failed End State"]
```

## 3. Voice Capture States
- `idle`: ready for command input.
- `listening`: recording user speech.
- `processing`: transcription + intent parsing + action planning.
- `error`: capture/transcription failure with retry affordance.

State transition rules:
- `idle -> listening`: user taps mic/voice trigger.
- `listening -> processing`: user stops speaking or VAD timeout.
- `processing -> idle`: action result rendered and no further prompt needed.
- Any state -> `error`: audio permission, ASR timeout, or processing failure.
- `error -> idle`: user retries or clears error.

Global voice safety commands (always active):
- `Stop now` -> immediately halt pending action and return to `idle`.
- `Cancel action` -> discard current pending high-impact execution path.

## 4. Approval Modal Flow (Risky Actions)
Actions requiring explicit confirmation:
- Send-like actions (messages/forms with irreversible effects).
- Submit-like actions (final form submission).
- Payment-like actions (checkout/pay/order confirm).

Modal requirements:
- Show action summary in plain language.
- Show target website/domain and target element/context.
- Offer `Approve` and `Cancel`.
- Default focus on non-destructive option.
- Log event as `approval_required`, then `approval_approved` or `approval_rejected`.
- Include spoken summary path for non-visual confirmation.

## 5. Sensitive Input Mode Flow
Trigger rules (any true activates mode):
- Password/OTP field detection.
- Known authentication route/pattern detection.
- Explicit user “enter secure mode” action.

While active:
- No screenshot upload.
- No DOM upload.
- No cloud transcript.
- Login inputs via local dictation or manual typing only.

Resume signal:
- `auth_completed` (no credential payload) returns session to standard agent loop.
- Enter/exit status must be announced for non-visual users.

## 6. Localization Runtime Rule
- Resolve language on startup using device locale:
  - Hungarian device locale -> `HU`
  - Any non-Hungarian device locale -> `EN`
- On app foreground/resume:
  - Apply locale change immediately only when no blocking flow is active.
  - If approval modal or sensitive mode is active, defer locale switch until safe boundary.
- Locale changes must never interrupt high-impact confirmation flow or sensitive input flow.

## 7. Session State Machine (Execution-Level)
```mermaid
flowchart LR
    START["START"] --> READY["SESSION_READY"]
    READY --> LISTENING["LISTENING"]:::state
    LISTENING --> PROCESSING["PROCESSING"]:::state
    PROCESSING --> SENSITIVE["SENSITIVE_INPUT"]:::state
    SENSITIVE --> READY
    PROCESSING --> APPROVAL["APPROVAL_PENDING"]:::state
    APPROVAL --> EXEC["EXECUTING"]:::state
    APPROVAL --> READY
    PROCESSING --> EXEC
    EXEC --> READY
    PROCESSING --> CLARIFY["NEEDS_CLARIFICATION"]:::state
    CLARIFY --> LISTENING
    EXEC --> FAILED["FAILED"]:::terminal
    READY --> COMPLETED["COMPLETED"]:::terminal
    FAILED --> END["END"]
    COMPLETED --> END

    classDef state fill:#EFF6FF,stroke:#0F6FFF,color:#0F172A;
    classDef terminal fill:#F1F5F9,stroke:#64748B,color:#0F172A;
```

## 8. UX Acceptance Mapping
- Main browser-first wireframe components are defined.
- Voice capture states `idle/listening/processing/error` are defined.
- Explicit risky-action approval flow is defined.
- Sensitive Input Mode behavior and resume signal are defined.
- Voice safety escape commands are defined.
- Non-visual confirmation and status announcement requirements are defined.
- Locale switching safety boundaries are defined.
- Manual override markers for KPI attribution are defined.
