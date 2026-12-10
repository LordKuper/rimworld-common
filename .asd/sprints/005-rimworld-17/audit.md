---
responsibility:
  owns: brownfield findings for sprint scope
  excludes: requirements, decisions, plan, code
  delegates_to: sprint.md, plan.md
---

# Audit

## Scope reference
[sprint.md](./sprint.md)

## Touched areas
- `Source/`: build configuration, production and test projects, game assembly resolution and compatibility.
- `About/About.xml`, `1.7/`, and the merged Chinese translation under `1.6/`: version metadata and resources.
- `README.md`, `design/architecture/` and project documentation: build and dependency guidance.

## Existing docs found
- `README.md`: brief project description, no build instructions.
- `design/architecture/stack.html`: existing stack description.
- `design/architecture/adr/adr-0001` through `adr-0010`: historical decisions, including build governance, testing, dependency and game integration.
- `design/architecture/tech-reference/`: historical references for .NET Framework 4.7.2, RimWorld 1.6, Harmony 2.4.2, NUnit, NUnit adapter, FluentAssertions, coverlet, xUnit and Unity IMGUI.
- `.asd/project/custom-common-rules.md` and `commands.yaml`: current project layout and commands, including old framework and assembly-path descriptions.
- No `docs/` directory exists at audit time.

## Existing implementation found
- `Source/Directory.Build.props:19` resolves the installation through `RIMWORLD_DIR` and uses the old Managed directory. `Source/LordKuper.Common/LordKuper.Common.csproj:4` targets net472 and line 12 outputs to 1.6.
- `Source/LordKuper.Common.Tests/LordKuper.Common.Tests.csproj:4` targets net472 and lines 14–42 pin test packages and old test-platform exclusions. `RimWorldResolverSetup.cs:12` and the project copy target depend on the old assembly layout.
- `About/About.xml:7` declares only 1.5 and 1.6. `1.6/Languages/` contains English, Russian and the merged Chinese translation.
- Existing tests include `Source/LordKuper.Common.Tests/RimWorldTimeTests.cs:3` and `WorkTypeThingRuleTests.cs:14`; some behavior requires game context.

## Gaps
- Both projects, game references, test resolver, output path and metadata need the 1.7 migration; current packages predate the versions identified in research.
- `1.6/Languages/ChineseSimplified/Keyed/Common_Keyed.xml:60` has mismatched opening and closing tags; XML parsing fails. The English key at `1.6/Languages/English/Keyed/Common_Keyed.xml:32` confirms the correct spelling. Comparison found this one key mismatch.
- `1.7/` and its version-specific translations are absent. Existing historical content is protected except for the explicitly authorized Chinese correction.
- `.asd/project/stubs.md` is absent. A source/test search for TODO, FIXME, NotImplementedException, stub and shortcut markers found none.

## Risks
- Game and Harmony DLL compatibility: impact=build or runtime failure; mitigation=match installed 1.7 assemblies and Harmony runtime, verify both builds and game startup.
- Test-host migration: impact=lost discovery or false confidence; mitigation=verify discovered test count and run impacted and full suites.
- Translation or output accidentally changes other legacy files: impact=older supported releases regress; mitigation=XML/key validation and a complete version-directory diff against the post-PR base.
- Some game-bound behavior cannot be validated by unit tests alone; use available game startup and report remaining manual coverage.

## Documentation migration plan

| # | Source | Format | Proposed target in `docs/` | Type | Notes |
|---|---|---|---|---|---|
| 1 | `design/architecture/stack.html` and relevant `design/architecture/tech-reference/` | HTML and Markdown | `docs/architecture/stack.html` and `docs/architecture/tech-reference/` | migrated | Update current stack guidance; retain historical decisions as history. |
