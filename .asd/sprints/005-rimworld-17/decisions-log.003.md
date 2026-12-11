---
responsibility:
  owns: approved decisions for THIS sprint
  excludes: cross-sprint/durable decisions, sprint state, review notes
  delegates_to: docs/** + adr fold targets (durable design decisions), CHANGELOG.md (releases), .asd/project/stubs.md (standing open defects), .asd/project/retro-backlog.md (retro row dispositions), state.json (state), reviews/ (verdicts)
---

# Decisions Log

Per-sprint, append-only. Never edited or removed. Created at `scope`, rotated at phase entry (`.asd/rules/artifact-layout.md` "Decisions log"), archived with the sprint.

## Entry format

```markdown
## YYYY-MM-DD — <one-line summary>

- **Decision**: <what was decided> (≤3 sentences)
- **Rationale**: <why> (≤3 sentences)
- **Affected docs**: <links> (unrestricted)
```

A no-op skip, other zero-content decision, dispatch routing line or failed-dispatch reconstruction uses the one-line form instead:

```markdown
- YYYY-MM-DD — <phase> skipped: <reason>
- YYYY-MM-DD — route <taskIds>: <tier>, dispatch HEAD <sha>[; risk <declaration>]
- YYYY-MM-DD — reconstruction: landed <ids>; re-dispatched <ids>
- YYYY-MM-DD — stall: <agent> <dispatch ids>
- YYYY-MM-DD — cleanup checkpoint <sha>
- YYYY-MM-DD — cleanup: removed <paths/symbols>; reverted <ids or none>; verified <build, lint, tests @sha>
```

## Durability rule

A decision whose value must survive this sprint's archival is ALSO written into an existing persistent home — a `docs/` fold target, `CHANGELOG.md`, `.asd/project/stubs.md`, or `.asd/project/retro-backlog.md` (retro row dispositions). Never invent a new document type for this. This log records that the decision was made; the persistent home is what a later sprint can still read.

## Entries

<!-- entries appended below this line -->

- 2026-12-11 — route Task 2: standard, dispatch HEAD fcaa512; risk change: translation-key correctness
- 2026-12-11 — route Task 1: escalated, dispatch HEAD fcaa512; risk change: cross-domain
- 2026-12-11 — route Task 3: standard, dispatch HEAD 0c11465; risk change: documentation accuracy
- 2026-12-11 — reconstruction: landed Task 1 at 761bda4, Task 2 at adbda74, Task 3 at 14b5554; re-dispatched none. Their shared solution build/lint remains pending after Task 4; production Debug/Release and translation checks passed.
- 2026-12-11 — route Task 4: standard, dispatch HEAD 761bda4
- 2026-12-11 — Task 4 completed in d7c8d21; test discovery 187, 184 passed and 3 existing skips in both configurations. Shared lint remains pending.
- 2026-12-11 — integration updates project-owned commands and guidance for the installed SDK and approved NUnit/AwesomeAssertions versions; resolves the observed formatting and inspection failures.
- 2026-12-11 — initial implementation assessed: Tasks 1–4 cover AC-1 through AC-7; Debug and Release solution builds and `dotnet format` pass, ReSharper inspection reports no warnings/errors. Existing tests found 184 passing and 3 historical skips. No new stubs. Final impacted and full-suite verification follows.
- 2026-12-11 — verified configuration switching Release → Debug → Release: each output matches its configuration; DLL hash differences were caused by embedded Git revision metadata.
- 2026-12-11 — quality waiver: user approved `CheckNamespace` suppression only in `Source/LordKuper.Common.Tests/RimWorldResolverSetup.cs`; the global NUnit fixture must register the assembly-wide resolver.
- 2026-12-11 — impl-review wave-1/iter-01: finding 1 resolved by user-approved waiver; finding 2 routed to impl review-fix.
- 2026-12-11 — route review-fix 2: escalated, dispatch HEAD 0e05674; risk change: cross-domain
- 2026-12-11 — impl fix for wave-1/iter-01: findings resolved. Finding 1 has the scoped user waiver; finding 2 fixed in 4973c1b and requires tester verification of success and zero-discovery failure.
- 2026-12-12 — reused full impacted suite at 80675e1259b51f29f7435ff3ef8cf72df6743000: only test-plan evidence changed since that run; 184 passed, 3 skipped.
- 2026-12-12 — impl-review DoD met: combined APPROVE in wave-1/iter-02; reused full suite at 80675e1259b51f29f7435ff3ef8cf72df6743000 after verifying only sprint bookkeeping changed through ebaca072574297838258f75c4ebacde4423bfc7f.
- 2026-12-11 — route D-1: escalated, dispatch HEAD aa41f6d; risk change: cross-domain
- 2026-12-11 — reconstruction: landed D-1 in a347958 with test-plan status fixed in 50085e0; re-dispatched none. Full coverage validation returns to impl-test.
- 2026-12-11 — impl test-fix: defects D-1 resolved
- 2026-12-10 — impl-test: defects D-1 → impl test-fix (digest 215cbb79af736c2e1aa51035acc42114bc4d493890b257d4e47a432b7a6919b6)
- 2026-12-10 — impl-test: impacted set green (184 passed, 3 skipped), 0/0 tests
- 2026-12-11 — impl-test: impacted set green (184 passed, 3 skipped), 0/0 tests
