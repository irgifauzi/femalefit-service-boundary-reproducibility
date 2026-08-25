param(
    [int]$Runs = 3,
    [int]$Warmups = 3,
    [int]$Repetitions = 30,
    [string]$BaselineUrl = 'http://127.0.0.1:8002',
    [string]$TransitionUrl = 'http://127.0.0.1:8000'
)

$ErrorActionPreference = 'Stop'
$root = Split-Path -Parent $PSCommandPath
$rawPath = Join-Path $root '01_repeated_runtime_raw.csv'
$summaryPath = Join-Path $root '02_repeated_runtime_summary.csv'

$workloads = @(
    [pscustomobject]@{ Workload = 'Category list'; Path = '/api/craft/kategori-craft' },
    [pscustomobject]@{ Workload = 'Craft list'; Path = '/api/craft/craftall' },
    [pscustomobject]@{ Workload = 'Craft detail ID 67'; Path = '/api/craft/craftbyid/67' }
)

function Invoke-TimedGet {
    param([string]$Url)
    $watch = [System.Diagnostics.Stopwatch]::StartNew()
    $response = Invoke-WebRequest -UseBasicParsing -Uri $Url -TimeoutSec 30
    $watch.Stop()
    [pscustomobject]@{
        Status = [int]$response.StatusCode
        Target = (@($response.Headers['X-Strangler-Target']) -join ';')
        Milliseconds = [math]::Round($watch.Elapsed.TotalMilliseconds, 4)
    }
}

function Get-NearestRank {
    param([double[]]$Values, [double]$Percentile)
    $ordered = @($Values | Sort-Object)
    $index = [math]::Ceiling($Percentile * $ordered.Count) - 1
    return $ordered[[math]::Max(0, [math]::Min($index, $ordered.Count - 1))]
}

function Get-SampleStdDev {
    param([double[]]$Values)
    if ($Values.Count -lt 2) { return 0.0 }
    $mean = ($Values | Measure-Object -Average).Average
    $sumSquares = ($Values | ForEach-Object { [math]::Pow($_ - $mean, 2) } | Measure-Object -Sum).Sum
    return [math]::Sqrt($sumSquares / ($Values.Count - 1))
}

if ($Runs -lt 3) { throw 'Runs must be at least 3.' }

$raw = [System.Collections.Generic.List[object]]::new()
for ($run = 1; $run -le $Runs; $run++) {
    $conditions = if ($run % 2 -eq 1) {
        @(
            [pscustomobject]@{ Condition = 'monolith'; BaseUrl = $BaselineUrl; ExpectedTarget = '' },
            [pscustomobject]@{ Condition = 'migrated'; BaseUrl = $TransitionUrl; ExpectedTarget = 'catalog-service' }
        )
    } else {
        @(
            [pscustomobject]@{ Condition = 'migrated'; BaseUrl = $TransitionUrl; ExpectedTarget = 'catalog-service' },
            [pscustomobject]@{ Condition = 'monolith'; BaseUrl = $BaselineUrl; ExpectedTarget = '' }
        )
    }
    foreach ($condition in $conditions) {
        foreach ($workload in $workloads) {
            $url = $condition.BaseUrl + $workload.Path
            1..$Warmups | ForEach-Object { [void](Invoke-TimedGet -Url $url) }
            1..$Repetitions | ForEach-Object {
                $measurement = Invoke-TimedGet -Url $url
                if ($measurement.Status -ne 200) { throw "$($condition.Condition) $($workload.Workload) returned HTTP $($measurement.Status)" }
                if ($condition.ExpectedTarget -and $measurement.Target -ne $condition.ExpectedTarget) { throw "Gateway target '$($measurement.Target)' does not match '$($condition.ExpectedTarget)'." }
                $raw.Add([pscustomobject]@{
                    run = $run; condition = $condition.Condition; workload = $workload.Workload
                    request_number = $_; milliseconds = $measurement.Milliseconds; http_status = $measurement.Status
                    strangler_target = $measurement.Target; captured_at = (Get-Date).ToString('o')
                })
            }
        }
    }
}
$raw | Export-Csv -NoTypeInformation -Encoding utf8 $rawPath

$perRun = foreach ($group in $raw | Group-Object condition, workload, run) {
    $parts = $group.Name -split ', '
    $values = [double[]]@($group.Group.milliseconds)
    [pscustomobject]@{
        condition = $parts[0]; workload = $parts[1]; run = [int]$parts[2]
        n = $values.Count; p50_ms = [math]::Round((Get-NearestRank $values 0.50), 4)
        p95_ms = [math]::Round((Get-NearestRank $values 0.95), 4)
        mean_ms = [math]::Round(($values | Measure-Object -Average).Average, 4)
    }
}

$summary = foreach ($group in $perRun | Group-Object condition, workload) {
    $parts = $group.Name -split ', '
    $p50 = [double[]]@($group.Group.p50_ms); $p95 = [double[]]@($group.Group.p95_ms)
    $p50Mean = ($p50 | Measure-Object -Average).Average; $p95Mean = ($p95 | Measure-Object -Average).Average
    $p50SD = Get-SampleStdDev $p50; $p95SD = Get-SampleStdDev $p95
    # n=3 uses the two-sided 95% Student-t critical value df=2 (4.303).
    $critical = if ($group.Group.Count -eq 3) { 4.303 } else { 1.96 }
    [pscustomobject]@{
        condition = $parts[0]; workload = $parts[1]; independent_runs = $group.Group.Count
        requests_per_run = $group.Group[0].n
        mean_run_p50_ms = [math]::Round($p50Mean, 4); sd_run_p50_ms = [math]::Round($p50SD, 4)
        ci95_halfwidth_p50_ms = [math]::Round($critical * $p50SD / [math]::Sqrt($p50.Count), 4)
        mean_run_p95_ms = [math]::Round($p95Mean, 4); sd_run_p95_ms = [math]::Round($p95SD, 4)
        ci95_halfwidth_p95_ms = [math]::Round($critical * $p95SD / [math]::Sqrt($p95.Count), 4)
    }
}
$summary | Export-Csv -NoTypeInformation -Encoding utf8 $summaryPath
"Raw results: $rawPath"
"Summary: $summaryPath"
$summary | Format-Table -AutoSize
