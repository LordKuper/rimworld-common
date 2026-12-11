---
responsibility:
  owns: task breakdown, task status, sprint-specific completion checks
  excludes: requirements, code, review findings, standing definition of done
  delegates_to: sprint.md, reviews/
---

# Plan

## Overview

Migrate both projects and the test host to RimWorld 1.7 and .NET 10 using the installed game assemblies, correct the merged translation, and update build documentation. Sources and versions are recorded in [research.md](./research.md). The pre-migration Release build passed using cached 1.6 assemblies with its output redirected to `.asd/tmp/baseline-build` to protect historical release files.

## Definition of Done

Standing DoD applies (`sprint-lifecycle.md` "Plan file format"). Both configurations must build without writing older version directories; XML must parse and translation keys must be compared. Compare historical directories against commit `aa322e7433693148c35c97d81fb5109aa54d8c48`, allowing only the authorized Chinese translation correction.

### Task 1: Migrate build and runtime references
Material risk: change: cross-domain
- [x] Update `Source/Directory.Build.props` and production project build configuration to use .NET 10 and installed 1.7 assemblies; update Harmony to match the installed runtime. AC-1, AC-3, AC-4.
- [x] Adapt production code to changed APIs as needed and keep game/Harmony dependencies out of the shipped output. Build Debug and Release with temporary outputs and verify the configured default path is `1.7/Assemblies`; verify the actual output at the integration gate. AC-1, AC-3, AC-4, AC-5.

### Task 2: Update game resources and metadata
Material risk: change: translation-key correctness
- [x] Correct the mismatched Chinese XML key in `1.6/Languages/ChineseSimplified/Keyed/Common_Keyed.xml`; compare keys and placeholders with English without altering other old-version files. Copy version-specific resources into `1.7`, including the corrected Chinese translation; add 1.7 to `About/About.xml`. AC-2, AC-5, AC-7.

### Task 3: Update build guidance
Material risk: change: documentation accuracy
- [x] Update `README.md` and applicable project-owned build guidance to describe the installed-game path, .NET 10, both configurations, dependencies and 1.7 output. AC-1, AC-3, AC-6.

### Task 4: Adapt existing tests
Material risk: change: test-host compatibility
Test-only: Source/LordKuper.Common.Tests/**
- [x] Migrate test project configuration, assembly resolver and existing test callers to .NET 10, installed game assemblies and current compatible test packages including AwesomeAssertions, preserving assertions and verifying test discovery. AC-3, AC-4.

## Risks
- Runtime integration and optional mod integration require validation in the installed game; report any remaining manual coverage.
- Translation keys may lag English; preserve the translator's text and avoid inventing translations.

## Dependencies

| Wave | Tasks |
|---|---|
| 1 | 1, 2, 3 |
| 2 | 4 |

- Task 4 follows Task 1; build the production project after Task 1, then the combined solution after Task 4.
- Integration: update `.asd/project/commands.yaml` and the project-owned common and coding guidance to reflect the selected SDK and dependencies; resolve solution formatting and inspection failures, then verify both build configurations and track the Release payload.

## Decision coverage

| Decision | Covered by |
|---|---|
| Target RimWorld 1.7 with Debug and Release output in 1.7 | AC-1, AC-2; Tasks 1–3 |
| Update all compatible frameworks and dependencies; use installed game and AwesomeAssertions | AC-3, AC-4; Tasks 1, 3, 4 |
| Merge PR #1 and correct its 1.6 translation, carry it into 1.7; protect other legacy files | AC-5, AC-7; Task 2 |
