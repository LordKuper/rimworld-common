# NUnit3TestAdapter @ 6.4.0

## Canonical source
- https://www.nuget.org/packages/NUnit3TestAdapter/6.4.0
- Last verified: 2026-12-11

## API surface and conventions
- The adapter discovers and runs NUnit tests in the specified test assembly through the test runner; it executes test code and may mutate fixtures. Verify the discovered count and retain the existing `dotnet test` runner.
