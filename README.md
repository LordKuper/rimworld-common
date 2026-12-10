# rimworld-common

Shared library for LordKuper's RimWorld mods. Enable a RimWorld 1.7-compatible version of Harmony and load it before `LordKuper.Common`.

## Build for RimWorld 1.7

Install the .NET 10 SDK and RimWorld 1.7. Set `RIMWORLD_DIR` to the game installation directory containing `Assembly-CSharp.dll`, `UnityStubs.dll`, and `Waylith.dll`.

Run these commands from the repository root in PowerShell, replacing the example path with your installation path.

```powershell
$env:RIMWORLD_DIR = 'C:\Program Files (x86)\Steam\steamapps\common\RimWorld'
dotnet build Source/LordKuper.Common.slnx -c Debug
dotnet build Source/LordKuper.Common.slnx -c Release
```

Both configurations target `net10.0` and write `1.7/Assemblies/LordKuper.Common.dll`. Build the configuration you want to use last, since both write to the same path. NuGet restores `Lib.Harmony` 3.0.0-rc.7 for compilation. RimWorld supplies the game assemblies and the Harmony mod supplies `0Harmony.dll` at runtime.

## Run tests

Keep `RIMWORLD_DIR` set to the same RimWorld 1.7 installation. The .NET 10 test project uses NUnit and AwesomeAssertions.

```powershell
dotnet test Source/LordKuper.Common.Tests/LordKuper.Common.Tests.csproj
```
