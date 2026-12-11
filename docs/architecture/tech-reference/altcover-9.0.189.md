# AltCover @ 9.0.189

## Canonical source
- https://www.nuget.org/packages/altcover.global/9.0.189
- Last verified: 2026-12-11

## API surface and conventions
- `altcover --inplace --save -i <directory>` instruments assemblies in the explicitly named directory, saving originals in `__Saved` and writing coverage recording artifacts. Without `-i`, the current directory is the default target. `altcover runner --collect -r <directory>` collects saved coverage from the named recorder directory and writes the report. Verify command options with `altcover --help`.
- `altcover runner --collect -r <directory> --cobertura <path>` collects recorded data and writes a Cobertura report at the specified path. The current CLI supports OpenCover as its recording format; its `--cobertura` runner option converts the report.

## Version-specific notes
- This installed global tool targets .NET 10. Run coverage on test output only, never on a shipped mod assembly; restore instrumented files even on failure.
