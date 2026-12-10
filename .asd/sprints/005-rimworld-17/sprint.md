---
responsibility:
  owns: sprint scope, goal, top-level acceptance criteria
  excludes: task breakdown, design decisions, code, audit findings
  delegates_to: plan.md, audit.md
---

# Sprint 005-rimworld-17

## Goal

Update the project for RimWorld 1.7, including both build configurations, game references, frameworks and dependencies. Preserve previous version directories except for the user-authorized correction of the merged Simplified Chinese translation in 1.6.

## Acceptance

- AC-1: Debug and Release build the project against the installed RimWorld 1.7 assemblies and produce the mod assembly under `1.7/Assemblies`.
- AC-2: The mod declares 1.7 support and includes the required version-specific resources in `1.7`, preserving existing supported versions.
- AC-3: Frameworks and project dependencies are updated to current versions compatible with RimWorld 1.7 and the installed Harmony runtime; tests use AwesomeAssertions.
- AC-4: Code and tests are adapted as needed for RimWorld 1.7; the impacted and full test suites pass, and the available game startup validation is performed.
- AC-5: Existing files in `1.6`, `1.5` and earlier version directories remain unchanged, except for necessary key and XML corrections to the Simplified Chinese translation merged from PR #1 in `1.6`.
- AC-6: Build and usage documentation reflects the updated game and dependency requirements.
- AC-7: Correct the Simplified Chinese translation merged from PR #1 in `1.6` and add it to `1.7`, reconciling XML and translation keys with current English resources as needed.

## Out of scope

- Changes to existing version directories other than the authorized translation correction.
- Unrelated feature work.
