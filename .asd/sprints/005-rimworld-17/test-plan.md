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

## Risk → check decisions

| Change | Material risk | Chosen check | Decision | Reason |
|---|---|---|---|---|
| Release and Debug builds (AC-1, AC-3) | MSBuild targets the previous runtime, writes to an old version directory, or packages external assemblies | Solution builds with the installed game plus evaluated MSBuild output paths and a tracked payload inventory | keep | Integration built both configurations. `dotnet msbuild Source/LordKuper.Common/LordKuper.Common.csproj -getProperty:TargetFramework,OutputPath,TargetPath -p:Configuration=Debug` and the Release equivalent resolve `net10.0` and `1.7/Assemblies/LordKuper.Common.dll`. The shipped directory tracks only the mod DLL and its XML documentation. Assembly identity is version 1.7.0.0. |
| Runner and game type loading (AC-3, AC-4) | The updated host does not discover RimWorld fixtures or execution breaks after discovery | Existing NUnit suite against the installed 1.7 assemblies | keep | Shared props and test-host dependencies affect all tests. The unfiltered run executed 187 cases, with 184 passes and three existing skips requiring `Verse.Translator`. The existing suite exercises pawn filtering, state isolation, helpers, stat calculations and work type rules. |
| Production formatting and warning fixes (AC-4) | Exception contracts, current-culture defaults or loop behavior change | Existing NUnit suite and solution lint | keep | Existing checks cover changed contracts, including the `PawnFilter.Combine` null cases. Explicit current-culture arguments preserve the previous defaults. Tested the new LF rule with a scratch fixture: `dotnet format whitespace .asd/tmp/005-lint-seed --folder --verify-no-changes` exited 2 with `Seed.cs ENDOFLINE` on CRLF and exited 0 after LF restoration. |
| Mod metadata and translations (AC-2, AC-7) | Malformed XML, missing localized keys or altered format placeholders | XML parsing, case-sensitive unique-key and placeholder comparison | keep | The pre-fix Chinese XML from the historical baseline failed on the mismatched start and end tags. All four changed metadata and 1.7 language documents parse. English, Russian and Simplified Chinese each have 115 keys, with no extras, omissions or changed placeholders. The corrected 1.6 and 1.7 Chinese XML matched after checkout line ending normalization. Direct validation avoids binding the long-lived test suite to a sprint-specific version. |
| Historical payload (AC-5) | Migration regenerates files under a previously supported version | Git diff and untracked path inspection against `aa322e7433693148c35c97d81fb5109aa54d8c48` | keep | The only historical change is the authorized one-line XML key correction in `1.6/Languages/ChineseSimplified/Keyed/Common_Keyed.xml`. |
| Game load and external Harmony runtime (AC-3, AC-4) | The packaged mod or matching Harmony runtime fails to load under Waylith | Real headless startup of the shipped 1.7 assembly in an isolated install and profile | keep | RimWorld 1.7.5028 rev893 reached texture cache cleanup after loading `LordKuper.Common` 1.7.0.0 with Harmony Mod 3.0.4.0 and Harmony 3.0.0.0-rc.7, with no error or exception entries. A base-game headless texture stub warning appeared in Verse. |
| Build instructions and tool commands (AC-6) | A documented command still consumes the old installation or build output | Compare README and project guidance with effective configuration, then invoke the legacy coverage consumer | keep | Standard build/test paths match the new configuration. `powershell -ExecutionPolicy Bypass -File scripts/coverage.ps1` exited 1 on the obsolete Managed path (D-1). The leftover-term scan found older current-state claims in `design/product/concept.html` for documentation follow-up and historical design references. No agent-memory directory or hits. |

## Removed tests

| Test | Reason | In change scope |
|---|---|---|

## Added tests

| Test | Gap proof | Regression proof |
|---|---|---|

## Suite run

- Command: `dotnet test Source/LordKuper.Common.Tests/LordKuper.Common.Tests.csproj "-p:OutDir=<repo>/.asd/tmp/005-test-prestrategy/"`
- Scope: full
- Scope evidence: Pre-strategy unfiltered run. Shared MSBuild configuration and test dependencies affect every fixture. The explicit output directory isolates the run from the tracked 1.7 release.
- Result: pass — 184 passed, 0 failed, 3 skipped, 187 total, exit 0.
- Lint / build: pass at implementation integration for solution lint, ReSharper inspection, and Debug and Release builds.
- HEAD: c68fcc3690a84ac3de7591deee9737b26d74f124

### In-game startup evidence

- Working directory: `.asd/tmp/005-headless/game`, copied from the installed game with the installed local Mods folder excluded.
- Command: `RimWorld.exe -Headless "-mod=brrainz.harmony;lordkuper.common" "-savedatafolder=<repo>/.asd/tmp/005-headless/save" -console -Verbose`.
- Matched the isolated mod DLL hash against the tracked `1.7/Assemblies/LordKuper.Common.dll`. The game logged the requested mod list, `LordKuper.Common: Initializing (v.1.7.0.0)...`, and `Texture cache cleanup`. Stopped the isolated game after observing startup. The profile generated its own configuration under scratch. Logs are at `.asd/tmp/005-headless/stdout.log` and `.asd/tmp/005-headless/stderr.log`.

- Optional startup repeat: selected Vanilla Expanded Framework and Vanilla Skills Expanded alongside Harmony and the isolated library. RimWorld logged the expanded mod list and library initialization, then reached texture cache cleanup. See `.asd/tmp/005-headless/vse-stdout.log`.

## Defects

| ID | Entry | Location | Symptom | Failing test | Status | Fix commit |
|---|---|---|---|---|---|---|
| D-1 | 1 | `scripts/coverage.ps1` | `RIMWORLD_DIR managed dir not found: D:\Games\Steam\steamapps\common\RimWorld\RimWorldWin64_Data\Managed` | `powershell -ExecutionPolicy Bypass -File scripts/coverage.ps1` exits 1 | fixed | `a347958b5a268cdeacb7ab8c8ae6ff22595ac8bc` |
