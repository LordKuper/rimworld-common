# NUnit @ 5.0.0

## Canonical source
- https://docs.nunit.org/articles/nunit/V5NewFeatures.html
- https://docs.nunit.org/articles/nunit/V5BreakingChanges.html
- Last verified: 2026-12-11

## API surface and conventions
- NUnit fixture and test attributes identify tests for the adapter; setup and teardown operate on the associated fixture and can mutate its state. Keep existing test assertions and isolation while migrating.

## Version-specific notes
- Supports net10.0; check breaking changes when adapting existing tests.
