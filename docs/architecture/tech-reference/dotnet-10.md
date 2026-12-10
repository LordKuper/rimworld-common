# .NET @ 10

## Canonical source
- https://learn.microsoft.com/en-us/dotnet/core/whats-new/dotnet-10/overview
- Last verified: 2026-12-11

## API surface and conventions
- `net10.0` targets the runtime used by RimWorld 1.7. `dotnet build` builds the specified project or solution and writes build outputs; `dotnet test` runs the specified test project and writes test outputs. Both default to the current directory when no project is provided. Project commands name the solution or test project explicitly.

## Version-specific notes
- Replaces the previous net472 target; game assembly references and test hosting must be updated together.
