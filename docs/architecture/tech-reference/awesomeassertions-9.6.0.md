# AwesomeAssertions @ 9.6.0

## Canonical source
- https://awesomeassertions.org/upgradingtov9
- https://www.nuget.org/packages/AwesomeAssertions/9.6.0
- Last verified: 2026-12-11

## API surface and conventions
- Fluent `Should()` assertions target their supplied subject; they evaluate it and signal failed expectations without intentionally modifying it. Migrate the global namespace import and preserve the original assertions.

## Version-specific notes
- Apache-2.0 fork of FluentAssertions; validate the existing suite for API and behavior compatibility.
