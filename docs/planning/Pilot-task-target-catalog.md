# VoxNav Pilot Task Target Catalog (MVP)

Date: 2026-04-26  
Scope: Deterministic pilot task targets for KPI-comparable validation

## 1. Purpose
This catalog locks the exact task targets used in MVP pilot runs. The goal is repeatable KPI measurement across users and sessions without third-party site drift.

## 2. Locked MVP Pilot Tasks
1. Web form completion
2. Content reading and summarization
3. Web service navigation

Each pilot participant must execute all 3 tasks at least once.

## 3. Primary Deterministic Targets (Required)
Best-practice rule:
- KPI baseline runs use controlled fixture pages under VoxNav-owned test surfaces.
- Fixture pages remain stable during the full pilot window.

Target set:
- Task 1: `fixture_form_basic_v1`
  - Flow: open page -> fill fields -> submit confirmation modal -> complete
  - Success condition: `completed` with no validation errors
- Task 2: `fixture_article_read_v1`
  - Flow: open page -> read visible content -> summarize
  - Success condition: summary generated from visible text block and completion event recorded
- Task 3: `fixture_service_flow_v1`
  - Flow: open page -> navigate multi-step menu/sections by voice -> reach target section
  - Success condition: target section reached with auditable action trail

## 4. External Probe Targets (Optional Secondary)
Best-practice rule:
- External pages are shadow validation only and do not replace fixture KPI baseline.
- External probe failures are logged separately from baseline KPI gate decisions.

Probe method:
- Keep 1-2 real-world pages per task class as compatibility signal.
- Revalidate probe pages weekly; if structure drift occurs, rotate probe list without changing baseline fixtures.

## 5. Language Coverage Rule
- Every locked task is tested in both UI language modes:
  - Hungarian device locale -> Hungarian UI
  - Non-Hungarian device locale -> English UI

## 6. Governance
- Any target-catalog change requires synchronized updates to:
  - `docs/planning/PRD.md`
  - `docs/planning/8-week-milestone-plan-KPIs.md`
  - this file
