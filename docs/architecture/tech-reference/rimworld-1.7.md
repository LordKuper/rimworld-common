# RimWorld @ 1.7

## Canonical source
- https://docs.google.com/document/d/e/2PACX-1vSykw5_DYaaw42nEznI9zmBZVT_Vgg2bxYq_v2XWvAsHC3QSKFuDK2OyiQ5WC9jvVRUcrjpFt7xLLF5/pub
- Last verified: 2026-12-11

## API surface and conventions
- Build against the installed game's Assembly-CSharp, UnityStubs and Waylith assemblies; their API calls act on the objects supplied by game code and may mutate game state. `-Headless` starts without graphics; `-mod=<IDs>` selects the listed mods and does not change ModsConfig.xml. Runtime validation must select the newly built mod explicitly.

## Version-specific notes
- Uses .NET 10 and the Waylith compatibility layer rather than the old Unity Managed layout. Game DLLs are not shipped with this mod.
