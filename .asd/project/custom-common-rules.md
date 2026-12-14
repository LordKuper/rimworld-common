---
responsibility:
  owns: project-owner custom rules read by all agents in all phases
  excludes: phase-specific rules (design-only, coding-only)
  delegates_to: custom-design-rules.md (design/design-review), custom-coding-rules.md (impl/impl-review), .asd/rules/ (workflow rules)
---

# Custom Common Rules

## Project layout

- All source lives under `Source/`: the solution `Source/LordKuper.Common.slnx`, the shared `Source/Directory.Build.props`, and one folder per project.
- **Production**: `Source/LordKuper.Common/` (`LordKuper.Common.csproj`). Target framework `net10.0`. References the installed RimWorld 1.7 assemblies (via `$(RimWorldDir)`) and `Lib.Harmony` 3.0.0-rc.7 (compile-only: `PrivateAssets=all`, `ExcludeAssets=runtime`). Build output goes to `1.7/Assemblies/`.
- **Tests**: `Source/LordKuper.Common.Tests/` (`LordKuper.Common.Tests.csproj`). NUnit 5 + NUnit3TestAdapter + AwesomeAssertions 9, `net10.0`.

## Mod versioning

- The mod version uses `<X.Y>.<A>.<B>`. `<X.Y>` always matches the current supported RimWorld version (for example, `1.7` for RimWorld 1.7); `<A>` is the mod's major version and `<B>` its minor version.
- Every sprint changes the mod version. Increment the mod's major version when the sprint adds or removes user-facing features. If the sprint only fixes bugs or makes small changes without changing the feature set, increment the mod's minor version.
