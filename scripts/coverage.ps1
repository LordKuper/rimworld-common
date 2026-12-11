# Requires the AltCover global tool and RIMWORLD_DIR pointing at the RimWorld install root.
# The test project copies the game references from that root into its build output.

$ErrorActionPreference = 'Stop'
$root = Split-Path -Parent $PSScriptRoot
$testProjectDir = Join-Path $root 'Source\LordKuper.Common.Tests'
$project = Join-Path $testProjectDir 'LordKuper.Common.Tests.csproj'
$settings = Join-Path $testProjectDir '.runsettings'
$report = Join-Path $root 'TestResults\coverage.altcover.xml'

# Give this run its own test output so AltCover can rewrite assemblies and test host metadata.
$binRoot = (New-Item -ItemType Directory -Force -Path (Join-Path $testProjectDir 'bin')).FullName
$bin = (New-Item -ItemType Directory -Path (Join-Path $binRoot "coverage-$([Guid]::NewGuid().ToString('N'))")).FullName

try {
    $recording = Join-Path $bin 'coverage.opencover.xml'
    $cobertura = Join-Path $bin 'coverage.cobertura.xml'

    Write-Host '== build tests =='
    dotnet build $project -c Release --output $bin -v quiet -nologo
    if ($LASTEXITCODE -ne 0) { throw "Coverage build failed (exit code $LASTEXITCODE)." }

    Write-Host '== instrument =='
    altcover --inplace --save -i $bin -r $recording `
        --assemblyFilter '^(?!LordKuper\.Common$)' `
        --typeFilter 'LordKuper\.Common\.UI' --typeFilter 'LordKuper\.Common\.Resources' --typeFilter 'WeaponStats' `
        --typeFilter 'ToolStats' --typeFilter 'CommonMod' --typeFilter 'Compatibility' --typeFilter 'Logger' `
        --typeFilter 'PawnHelper' --typeFilter 'PassionHelper'
    if ($LASTEXITCODE -ne 0) { throw "AltCover instrumentation failed (exit code $LASTEXITCODE)." }

    Write-Host '== test =='
    dotnet test $project -c Release --no-build --output $bin --nologo --settings $settings `
        '--' RunConfiguration.TreatNoTestsAsError=true
    if ($LASTEXITCODE -ne 0) { throw "Coverage test run failed (exit code $LASTEXITCODE)." }

    Write-Host '== coverage =='
    altcover runner --collect -r $bin --cobertura $cobertura
    if ($LASTEXITCODE -ne 0) { throw "AltCover collection failed (exit code $LASTEXITCODE)." }

    [xml]$coverage = Get-Content -LiteralPath $cobertura -Raw
    $coveredLines = 0
    if ($coverage.DocumentElement.Name -cne 'coverage' -or
        -not [int]::TryParse($coverage.DocumentElement.GetAttribute('lines-covered'), [ref]$coveredLines) -or
        $coveredLines -le 0) {
        throw 'AltCover produced no covered lines. The previous report was retained.'
    }

    New-Item -ItemType Directory -Force -Path (Split-Path -Parent $report) | Out-Null
    Move-Item -LiteralPath $cobertura -Destination $report -Force
}
finally {
    if ((Split-Path -Parent $bin) -eq $binRoot) {
        Remove-Item -LiteralPath $bin -Recurse -Force
    }
}
