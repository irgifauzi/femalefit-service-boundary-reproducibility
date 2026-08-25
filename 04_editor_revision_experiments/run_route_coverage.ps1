param(
    [string]$BaselineUrl = 'http://127.0.0.1:8002',
    [string]$TransitionUrl = 'http://127.0.0.1:8000'
)

$ErrorActionPreference = 'Stop'
$root = Split-Path -Parent $PSCommandPath
$outPath = Join-Path $root '03_route_coverage_equivalence.csv'
$missingId = '999999999'

# Mutating routes receive malformed JSON, empty multipart fields, or a nonexistent
# ID. They exercise validation/error behavior without creating, deleting, or updating
# a persistent record. Positive lifecycle behavior is separately covered by
# TestPhase06RuntimeEquivalence (SMOKE-05 through SMOKE-10).
$cases = @(
    @{ id='API-001'; method='POST'; path='/api/craft/createcraft'; kind='negative-json'; body='{' },
    @{ id='API-002'; method='POST'; path='/api/craft/uploadgambarcraft'; kind='negative-empty'; body='' },
    @{ id='API-003'; method='PUT'; path="/api/craft/editgambar/$missingId"; kind='negative-json'; body='{' },
    @{ id='API-004'; method='DELETE'; path="/api/craft/deletegambar/$missingId"; kind='negative-empty'; body='' },
    @{ id='API-005'; method='GET'; path='/api/craft/craftall'; kind='positive-read'; body='' },
    @{ id='API-006'; method='GET'; path='/api/craft/craftlimit'; kind='positive-read'; body='' },
    @{ id='API-007'; method='GET'; path='/api/craft/craftbyid/67'; kind='positive-read'; body='' },
    @{ id='API-008'; method='PUT'; path="/api/craft/update/$missingId"; kind='negative-json'; body='{' },
    @{ id='API-009'; method='DELETE'; path="/api/craft/delete/$missingId"; kind='negative-empty'; body='' },
    @{ id='API-010'; method='GET'; path='/api/craft/searchcraft?q=__phase10_not_found__'; kind='positive-read'; body='' },
    @{ id='API-011'; method='GET'; path="/api/craft/byuser/$missingId"; kind='negative-id'; body='' },
    @{ id='API-012'; method='PUT'; path="/api/craft/gambarnon/$missingId"; kind='negative-empty'; body='' },
    @{ id='API-013'; method='GET'; path='/api/craft/kategoricraft'; kind='positive-read'; body='' },
    @{ id='API-014'; method='GET'; path="/api/craft/category/$missingId"; kind='negative-id'; body='' },
    @{ id='API-015'; method='GET'; path='/api/craft/status/nonaktif'; kind='positive-read'; body='' },
    @{ id='API-016'; method='PUT'; path="/api/craft/update/status/$missingId"; kind='negative-json'; body='{' },
    @{ id='API-017'; method='GET'; path='/api/craft/craft/search'; kind='negative-missing-query'; body='' },
    @{ id='API-018'; method='GET'; path='/api/craft/craftunder'; kind='positive-read'; body='' },
    @{ id='API-019'; method='POST'; path='/api/craft/master-size'; kind='negative-json'; body='{' },
    @{ id='API-020'; method='GET'; path='/api/craft/master-size'; kind='positive-read'; body='' },
    @{ id='API-021'; method='DELETE'; path="/api/craft/master-size/$missingId"; kind='negative-id'; body='' },
    @{ id='API-022'; method='POST'; path='/api/craft/craft/size'; kind='negative-json'; body='{' },
    @{ id='API-023'; method='PUT'; path="/api/craft/craft/size/$missingId"; kind='negative-json'; body='{' },
    @{ id='API-024'; method='DELETE'; path="/api/craft/craft/size/$missingId"; kind='negative-id'; body='' },
    @{ id='API-025'; method='GET'; path="/api/craft/craft/$missingId/size"; kind='negative-id'; body='' },
    @{ id='API-026'; method='GET'; path='/api/craft/craft/allsize'; kind='positive-read'; body='' },
    @{ id='API-027'; method='POST'; path='/api/craft/kategori-craft'; kind='negative-json'; body='{' },
    @{ id='API-028'; method='POST'; path='/api/craft/uploadgambarKategoricraft'; kind='negative-empty'; body='' },
    @{ id='API-029'; method='GET'; path='/api/craft/kategori-craft'; kind='positive-read'; body='' },
    @{ id='API-030'; method='GET'; path="/api/craft/kategori-craft/$missingId"; kind='negative-id'; body='' },
    @{ id='API-031'; method='PUT'; path="/api/craft/kategori-craft/$missingId"; kind='negative-json'; body='{' },
    @{ id='API-032'; method='DELETE'; path="/api/craft/kategori-craft/$missingId"; kind='negative-id'; body='' },
    @{ id='API-033'; method='GET'; path="/api/craft/craftbyidevent/$missingId"; kind='negative-id'; body='' },
    @{ id='API-034'; method='GET'; path='/api/master/kategori/shopbykategori'; kind='positive-read'; body='' }
)

$client = [System.Net.Http.HttpClient]::new()
$client.Timeout = [TimeSpan]::FromSeconds(30)

function Invoke-Case {
    param([string]$BaseUrl, [hashtable]$Case)
    $request = [System.Net.Http.HttpRequestMessage]::new([System.Net.Http.HttpMethod]::new($Case.method), $BaseUrl + $Case.path)
    if ($Case.method -in @('POST','PUT')) {
        $request.Content = [System.Net.Http.StringContent]::new($Case.body, [System.Text.Encoding]::UTF8, 'application/json')
    }
    $response = $client.SendAsync($request).GetAwaiter().GetResult()
    $body = $response.Content.ReadAsStringAsync().GetAwaiter().GetResult()
    $sha = [System.Security.Cryptography.SHA256]::Create().ComputeHash([System.Text.Encoding]::UTF8.GetBytes($body))
    $hash = ([System.BitConverter]::ToString($sha) -replace '-','')
    $target = if ($response.Headers.Contains('X-Strangler-Target')) { $response.Headers.GetValues('X-Strangler-Target') -join ';' } else { '' }
    [pscustomobject]@{
        status = [int]$response.StatusCode
        content_type = ($response.Content.Headers.ContentType.MediaType)
        target = $target
        body_sha256 = $hash
    }
}

$results = foreach ($case in $cases) {
    $baseline = Invoke-Case -BaseUrl $BaselineUrl -Case $case
    $migrated = Invoke-Case -BaseUrl $TransitionUrl -Case $case
    [pscustomobject]@{
        contract_id = $case.id; method = $case.method; path = $case.path; test_kind = $case.kind
        baseline_status = $baseline.status; migrated_status = $migrated.status
        baseline_content_type = $baseline.content_type; migrated_content_type = $migrated.content_type
        migrated_target = $migrated.target
        status_equivalent = ($baseline.status -eq $migrated.status)
        content_type_equivalent = ($baseline.content_type -eq $migrated.content_type)
        exact_body_equal = ($baseline.body_sha256 -eq $migrated.body_sha256)
        route_to_catalog = ($migrated.target -eq 'catalog-service')
        route_status_pass = (($baseline.status -eq $migrated.status) -and ($baseline.content_type -eq $migrated.content_type) -and ($migrated.target -eq 'catalog-service'))
        captured_at = (Get-Date).ToString('o')
    }
}
$results | Export-Csv -NoTypeInformation -Encoding utf8 $outPath
"Results: $outPath"
$results | Group-Object route_status_pass | Select-Object Name, Count | Format-Table -AutoSize
$results | Where-Object { -not $_.route_status_pass } | Format-Table contract_id,method,path,baseline_status,migrated_status,migrated_target -AutoSize
