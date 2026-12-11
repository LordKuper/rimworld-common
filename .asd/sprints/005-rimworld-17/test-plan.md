---
responsibility:
  owns: test approach for sprint change scope, removal reasons, no-test decisions, suite run result, code defects found by tests, manual-verification spec
  excludes: task breakdown, requirements, review verdicts, code, change surface
  delegates_to: plan.md (tasks), persistent docs (requirements), reviews/impl/wave-<K>/iter-NN/quality.md (verdict)
---

# Test plan — sprint 005-rimworld-17

## Entry log

| Entry | HEAD analysed | Scope |
|---|---|---|
| 1 | 03656f29 | full change surface |
| 2 | f58087b4 | delta since entry 1 |
| 3 | d43b0378 | delta since entry 2 |

## Risk → check decisions

| Change | Material risk | Chosen check | Decision | Reason |
|---|---|---|---|---|
| Coverage publication guard (AC-3, AC-6, combined finding 2) | A successful process exit with zero discovered tests or zero visits could replace valid coverage | Configured coverage command on the current checkout and two seeded scenarios on a Git archive in scratch, exercising real VSTest and AltCover | none | The end-to-end command exercises discovery, instrumentation, collection, cleanup and publication. Both seeded cases publish a zero-line report on the previous script and fail safely on the fixed script. No NUnit test can exercise this boundary without starting the existing tooling. |

## Removed tests

| Test | Reason | In change scope |
|---|---|---|

## Added tests

| Test | Gap proof | Regression proof |
|---|---|---|

## Suite run

- Command: `dotnet test Source/LordKuper.Common.Tests/LordKuper.Common.Tests.csproj -p:OutDir=D:/Projects/rimworld-common/.asd/tmp/005-test-entry3/` — exit 0.
- Scope: full
- Scope evidence: Unfiltered pre-strategy run of the complete test project. The coverage wrapper invokes that project. The code, test, build configuration, and release paths had zero staged, unstaged, or untracked changes before and after the run. The shipped DLL hash was unchanged.
- Result: pass — 184 passed, 0 failed, 3 skipped, 187 total, exit 0.
- Lint / build: pass — `dotnet format Source/LordKuper.Common.slnx --verify-no-changes --severity warn` (exit 0) and `dotnet build Source/LordKuper.Common.slnx -c Release -p:OutDir=D:/Projects/rimworld-common/.asd/tmp/005-release-entry3/` (exit 0, 0 warnings, 0 errors). ReSharper solution inspection with the verified build performed separately exited 0 and reported 0 errors and warnings.
- HEAD: 80675e1259b51f29f7435ff3ef8cf72df6743000
- Terminal full-suite reuse: the full run at `80675e1259b51f29f7435ff3ef8cf72df6743000` was reused after wave 1 iteration 2 approval; only sprint bookkeeping changed through `ebaca072574297838258f75c4ebacde4423bfc7f`.

### Coverage evidence

- Success: `powershell -ExecutionPolicy Bypass -File scripts/coverage.ps1` exited 0 with 184 passes and three existing skips. It produced a fresh Cobertura report with 467 covered points out of 1082 and 621 visits. The shipped DLL hash was unchanged and the temporary directory was removed.
- Seeded cases: ran `powershell -ExecutionPolicy Bypass -File .asd/tmp/005-coverage-entry3/snapshot/scripts/coverage.ps1` against a Git archive of the code and script. The isolated copy started with the successful report. Only scratch settings and test inputs were changed.
- Zero discovery: configured the nonmatching filter `FullyQualifiedName=LordKuper.Common.Tests.NonexistentCoverageProbe`. The current script stopped at VSTest with `Coverage test run failed (exit code 1).`. The previous script (`4973c1b^`) exited 0 and published a zero-line report.
- Zero visits: configured the filter `FullyQualifiedName=LordKuper.Common.Tests.CoverageProbeTests.DoesNotTouchTheInstrumentedAssembly`, selecting one passing scratch fixture that only called AwesomeAssertions. VSTest passed and AltCover collected zero visits. The current script exited 1 with `AltCover produced no covered lines. The previous report was retained.`. The previous script exited 0 and published a zero-line report.
- Both fixed-script failures preserved the byte-for-byte report and removed the temporary coverage directory. The old script also removed its temporary directory in both controls. Checked HEAD: `80675e1259b51f29f7435ff3ef8cf72df6743000`.

### In-game startup evidence

- Working directory: `.asd/tmp/005-headless/game`, copied from the installed game with the installed local Mods folder excluded.
- Command: `RimWorld.exe -Headless "-mod=brrainz.harmony;lordkuper.common" "-savedatafolder=<repo>/.asd/tmp/005-headless/save" -console -Verbose`.
- Matched the isolated mod DLL hash against the tracked `1.7/Assemblies/LordKuper.Common.dll`. The game logged the requested mod list, `LordKuper.Common: Initializing (v.1.7.0.0)...`, and `Texture cache cleanup`. Stopped the isolated game after observing startup. The profile generated its own configuration under scratch. Logs are at `.asd/tmp/005-headless/stdout.log` and `.asd/tmp/005-headless/stderr.log`.

- Optional startup repeat: selected Vanilla Expanded Framework and Vanilla Skills Expanded alongside Harmony and the isolated library. RimWorld logged the expanded mod list and library initialization, then reached texture cache cleanup. See `.asd/tmp/005-headless/vse-stdout.log`.
- Line delta: tests +0/−0 (net 0); other +5453/−275 (net 5178)

## Defects

| ID | Entry | Location | Symptom | Failing test | Status | Fix commit |
|---|---|---|---|---|---|---|
| D-1 | 1 | `scripts/coverage.ps1` | `RIMWORLD_DIR managed dir not found: D:\Games\Steam\steamapps\common\RimWorld\RimWorldWin64_Data\Managed` | `powershell -ExecutionPolicy Bypass -File scripts/coverage.ps1` exits 1 | fixed | `a347958b5a268cdeacb7ab8c8ae6ff22595ac8bc` |
