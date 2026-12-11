# Microsoft.NET.Test.Sdk @ 18.13.0

## Canonical source
- https://www.nuget.org/packages/Microsoft.NET.Test.Sdk/18.13.0
- https://learn.microsoft.com/en-us/dotnet/core/tools/dotnet-test
- Last verified: 2026-12-11

## API surface and conventions
- Enables `dotnet test` for a test project; the explicit project is the target and test execution can mutate fixture state and produce output files. Preserve test discovery while updating.
- `dotnet test ... -- RunConfiguration.TreatNoTestsAsError=true` passes an inline VSTest run setting for the selected test project, overriding the runsettings file and making an empty discovery fail; it does not change the settings file. Source: https://learn.microsoft.com/en-us/visualstudio/test/configure-unit-tests-by-using-a-dot-runsettings-file
