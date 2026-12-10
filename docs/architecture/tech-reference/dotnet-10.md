# .NET @ 10

## Canonical source
- https://learn.microsoft.com/en-us/dotnet/core/whats-new/dotnet-10/overview
- Last verified: 2026-12-11

## API surface and conventions
- `net10.0` targets the runtime used by RimWorld 1.7. `dotnet build` builds the specified project or solution and writes build outputs; `dotnet test` runs the specified test project and writes test outputs. Both default to the current directory when no project is provided. Project commands name the solution or test project explicitly.
- [`ArgumentNullException.ThrowIfNull`](https://learn.microsoft.com/en-us/dotnet/api/system.argumentnullexception.throwifnull?view=net-10.0) checks the supplied argument and throws for null, deriving the parameter expression when omitted; it mutates no existing state. Use it where it preserves the prior guard's exception contract.
- [`StringComparer.CurrentCulture`](https://learn.microsoft.com/en-us/dotnet/api/system.stringcomparer.currentculture?view=net-10.0) uses the current culture to compare supplied strings without mutating them; explicit use preserves existing culture-sensitive ordering.
- [`StringBuilder.AppendLine`](https://learn.microsoft.com/en-us/dotnet/api/system.text.stringbuilder.appendline?view=net-10.0) with a format provider appends interpolated text and a newline to the receiving builder. [`String.Format`](https://learn.microsoft.com/en-us/dotnet/api/system.string.format?view=net-10.0) with a provider returns a new formatted string; neither changes the current culture. Use `CultureInfo.CurrentCulture` to retain existing formatting semantics.

## Version-specific notes
- Replaces the previous net472 target; game assembly references and test hosting must be updated together.
