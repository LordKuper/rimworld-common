# Test plan — sprint 005-rimworld-17, entry 2

## Risk → check decisions

| Change | Material risk | Chosen check | Decision | Reason |
|---|---|---|---|---|
| Coverage runner (D-1, AC-3, AC-6) | The script resolves obsolete game assemblies, instruments normal output, publishes empty coverage, or leaves temporary files on failure | Run the configured AltCover command against RimWorld 1.7 and compare report, directory state and binary hashes | none | The command directly exercises the affected boundary. Exit 0 produced a fresh Cobertura report with one package, 621 visits and 467 of 1082 covered points (43.16%). All 545 DLL, EXE and PDB files under the normal Debug, Release and shipped output directories kept the same names and SHA-256 hashes. The run's `coverage-*` directory disappeared. With `RIMWORLD_DIR` pointing to a nonexistent directory in the invocation shell, the same command stopped at the MSBuild path check, exited 1, removed the temporary output and left the successful report hash unchanged. The separate ignored `altcover-probe-*` diagnostic directory is outside this run's cleanup and remained present. |

## Removed tests

| Test | Reason | In change scope |
|---|---|---|

## Added tests

| Test | Gap proof | Regression proof |
|---|---|---|
