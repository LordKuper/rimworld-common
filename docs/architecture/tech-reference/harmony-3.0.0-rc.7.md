# Lib.Harmony @ 3.0.0-rc.7

## Canonical source
- https://raw.githubusercontent.com/pardeike/HarmonyRimWorld/v3.0.4.0/Harmony-provenance.json
- Last verified: 2026-12-11

## API surface and conventions
- Harmony patching targets methods selected by patch attributes; `PatchAll(assembly)` applies patches in the specified assembly and mutates runtime method behavior. Reference compile-only and use the game mod's runtime DLL.

## Version-specific notes
- The installed Harmony mod 3.0.4.0 publishes this net10.0 package asset; match its runtime version.
