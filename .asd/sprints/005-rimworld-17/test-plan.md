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

## Risk → check decisions

| Change | Material risk | Chosen check | Decision | Reason |
|---|---|---|---|---|
| Coverage runner (D-1, AC-3, AC-6) | The script resolves obsolete game assemblies, instruments normal output, publishes empty coverage, or leaves temporary files on failure | Run the configured AltCover command against RimWorld 1.7 and compare report, directory state and binary hashes | none | The command directly exercises the affected boundary. Exit 0 produced a fresh Cobertura report with one package, 621 visits and 467 of 1082 covered points (43.16%). All 545 DLL, EXE and PDB files under the normal Debug, Release and shipped output directories kept the same names and SHA-256 hashes. The run's `coverage-*` directory disappeared. With `RIMWORLD_DIR` pointing to a nonexistent directory in the invocation shell, the same command stopped at the MSBuild path check, exited 1, removed the temporary output and left the successful report hash unchanged. The separate ignored `altcover-probe-*` diagnostic directory is outside this run's cleanup and remained present. |

## Removed tests

| Test | Reason | In change scope |
|---|---|---|

## Added tests

| Test | Gap proof | Regression proof |
|---|---|---|

## Suite run

- Command: `dotnet test Source/LordKuper.Common.Tests/LordKuper.Common.Tests.csproj -p:OutDir=D:/Projects/rimworld-common/.asd/tmp/005-test-recovery/` — exit 0.
- Scope: full
- Scope evidence: Unfiltered run of the complete test project (1 test assembly) with isolated output. HEAD matched before and after the checks. The code, test, build configuration, and release paths had zero staged, unstaged, or untracked changes in both checks. The release DLL hash was unchanged.
- Result: pass — 184 passed, 0 failed, 3 skipped, 187 total, exit 0.
- Lint / build: pass — `dotnet format Source/LordKuper.Common.slnx --verify-no-changes --severity warn` (exit 0) and `dotnet build Source/LordKuper.Common.slnx -c Release -p:OutDir=D:/Projects/rimworld-common/.asd/tmp/005-release-recovery/` (exit 0, 0 warnings, 0 errors). The recovered `TestResults/jb-inspect.sarif` contains 0 errors and 0 warnings.
- HEAD: 64713b78765e6c369a80c02f2d7378e55a3e45b5

### Coverage evidence

- Command: `powershell -ExecutionPolicy Bypass -File scripts/coverage.ps1`
- Result: pass — exit 0, 184 passed, 0 failed, 3 skipped. Generated `TestResults/coverage.altcover.xml` with 467 covered points out of 1082 and 621 visits.
- Failure-path check: ran the same command with `RIMWORLD_DIR` pointing to a nonexistent scratch path. Exit 1 from `Coverage build failed (exit code 1).` after the MSBuild game-path error. The previously published report and pre-existing test output remained available. No `coverage-*` directory remained after either run.
- Checked HEAD: 50085e0551f403c278cff160b5bdd73825328b79

### In-game startup evidence

- Working directory: `.asd/tmp/005-headless/game`, copied from the installed game with the installed local Mods folder excluded.
- Command: `RimWorld.exe -Headless "-mod=brrainz.harmony;lordkuper.common" "-savedatafolder=<repo>/.asd/tmp/005-headless/save" -console -Verbose`.
- Matched the isolated mod DLL hash against the tracked `1.7/Assemblies/LordKuper.Common.dll`. The game logged the requested mod list, `LordKuper.Common: Initializing (v.1.7.0.0)...`, and `Texture cache cleanup`. Stopped the isolated game after observing startup. The profile generated its own configuration under scratch. Logs are at `.asd/tmp/005-headless/stdout.log` and `.asd/tmp/005-headless/stderr.log`.

- Optional startup repeat: selected Vanilla Expanded Framework and Vanilla Skills Expanded alongside Harmony and the isolated library. RimWorld logged the expanded mod list and library initialization, then reached texture cache cleanup. See `.asd/tmp/005-headless/vse-stdout.log`.
- Line delta: tests +0/−0 (net 0); other +5443/−275 (net 5168)

## Defects

| ID | Entry | Location | Symptom | Failing test | Status | Fix commit |
|---|---|---|---|---|---|---|
| D-1 | 1 | `scripts/coverage.ps1` | `RIMWORLD_DIR managed dir not found: D:\Games\Steam\steamapps\common\RimWorld\RimWorldWin64_Data\Managed` | `powershell -ExecutionPolicy Bypass -File scripts/coverage.ps1` exits 1 | fixed | `a347958b5a268cdeacb7ab8c8ae6ff22595ac8bc` |
