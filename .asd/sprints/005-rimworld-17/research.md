---
responsibility:
  owns: staged-design research for sprint scope
  excludes: acceptance criteria, technical design, plan, code
  delegates_to: sprint.md, decisions-log.md
---

# Research

## Requirements

- Raw scope: Create a 1.7 folder, switch Debug and Release builds and dependencies to RimWorld 1.7, and update the project for the new game version. Preserve the contents of 1.6, 1.5 and earlier folders unchanged.
- Problem: The project currently targets RimWorld 1.6 and writes its build output into the 1.6 directory.
- Actors: Mod developers and players using the library with RimWorld 1.7.
- Functional requirements: Build both configurations against 1.7 dependencies into the 1.7 directory; update the project for compatibility with the new game version.
- Constraints: Do not change files in existing version directories.
- Success criteria: Both configurations build for 1.7, compatibility is verified as far as the available environment permits, and older version directories remain unchanged.
- Refinement: Update all project frameworks and dependencies to current compatible versions, including testing dependencies.
- Refinement: Include the Simplified Chinese translation proposed in PR #1 in `1.7`, preserving `1.6` unchanged.
- Subsequent user refinement: Merge PR #1 for `1.6`, then correct its translation keys and XML; carry the corrected translation into `1.7`. Other historical files remain unchanged.

## Findings

- RimWorld 1.7 uses .NET 10 and references Assembly-CSharp, UnityStubs and Waylith. The installed game reports 1.7.5028. Source: https://docs.google.com/document/d/e/2PACX-1vSykw5_DYaaw42nEznI9zmBZVT_Vgg2bxYq_v2XWvAsHC3QSKFuDK2OyiQ5WC9jvVRUcrjpFt7xLLF5/pub
- The installed Harmony mod ships Lib.Harmony 3.0.0-rc.7 for .NET 10; match that runtime rather than assuming a newer package is compatible. Source: https://raw.githubusercontent.com/pardeike/HarmonyRimWorld/v3.0.4.0/Harmony-provenance.json
- Current compatible test packages include NUnit 5.0.0, NUnit3TestAdapter 6.4.0 and Microsoft.NET.Test.Sdk 18.13.0. Sources: https://docs.nunit.org/articles/nunit/V5NewFeatures.html and https://www.nuget.org/packages/Microsoft.NET.Test.Sdk/18.13.0
- FluentAssertions 8.11.0 has different license terms; AwesomeAssertions 9.6.0 is a current Apache-2.0 fork. Sources: https://raw.githubusercontent.com/fluentassertions/fluentassertions/8.11.0/LICENSE and https://www.nuget.org/packages/AwesomeAssertions/9.6.0
- Version-specific translations must be copied into 1.7 to remain available without loading the old assembly. Source: https://rimworldwiki.com/wiki/Modding_Tutorials/Mod_folder_structure#Versioned_Folders_(Optional)

## Approaches

- **Installed game references**: build against the installed 1.7 assemblies; pros: matches the game and existing build contract; cons: requires a local installation. Recommended.
- **RimRef**: build against pinned reference assemblies; pros: portable builds; cons: adds a package and tests still require real game binaries. Source: https://www.nuget.org/packages/Krafs.Rimworld.Ref/1.7.5028
- **Assertions alternatives**: use current Apache-2.0 AwesomeAssertions; upgrade FluentAssertions under its new license; or retain Apache-2.0 FluentAssertions 7.2.2. The fork is recommended when licensing eligibility is unknown.
- Chosen: Installed game references and AwesomeAssertions 9, selected by the user.
