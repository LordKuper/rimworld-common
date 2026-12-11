---
responsibility:
  owns: append-only chronology of sprint decisions
  excludes: sprint state and review notes
  delegates_to: state.json
---

# Decisions Log

## 2026-12-10 — Workflow choice

- **Decision**: Use Lite, requested by the user.
- **Rationale**: The user selected this workflow for the RimWorld 1.7 update.

## 2026-12-10 — Dependency approach

- **Decision**: Use installed RimWorld 1.7 assemblies and migrate the assertions library to AwesomeAssertions 9.
- **Rationale**: User selected these options after considering local game references, RimRef, and assertion-library licensing.

## 2026-12-10 — Intake evidence

- **Decision**: Retro candidates and open project issues are empty; PR #1 remains for user disposition. The legacy project has no .asd/project/stubs.md; stubs-due could not read it.
- **Rationale**: Intake checks at 14917e6; investigate existing TODOs during audit.

## 2026-12-10 — Translation added to scope

- **Decision**: Add PR #1's Simplified Chinese translation to `1.7` without changing `1.6`; reconcile it with current resources.
- **Rationale**: User accepted the proposed scope conceptually and requested the translation. PR #1's XML has a mismatched opening and closing tag, so it requires correction before use. AC-7 starts with 0 review iterations and 0 fix rounds.

## 2026-12-11 — Merge and correct translation

- **Decision**: Merge PR #1, correct its translation keys and XML in `1.6`, and carry the corrected translation into `1.7`. Other historical files remain unchanged.
- **Rationale**: User explicitly requested the translation for 1.6 and its correction after merge. AC-5 and AC-7 have 0 review iterations and 0 fix rounds.

## 2026-12-11 — Scope and PR disposition

- **Decision**: Accept the scope with the translation refinement; merge PR #1. The merge landed at aa322e7433693148c35c97d81fb5109aa54d8c48.
- **Rationale**: The user accepted the scope and explicitly requested the merge and correction. AC-1 through AC-7 have 0 review iterations and 0 fix rounds.

## 2026-12-11 — Audit handoff

- **Decision**: Advance to planning under adaptive policy.
- **Rationale**: Audit identifies the existing build, tests, translation defect, documentation and migration risks; the requested scope and the post-merge legacy-file exception are explicit.
