# Synthetic-only adaptation; not executed during documentation.
param([Parameter(Mandatory)][string]$NewLabDirectory)
$ErrorActionPreference = 'Stop'
# Reject wildcard characters before calling New-Item -Path.
if ($NewLabDirectory.IndexOfAny([char[]]'*?[]') -ge 0) {
    throw 'Wildcard characters are not allowed in the lab directory path.'
}
if (Test-Path -LiteralPath $NewLabDirectory) { throw 'Use a new disposable directory.' }
New-Item -ItemType Directory -Path $NewLabDirectory | Out-Null
$p = Join-Path $NewLabDirectory 'synthetic-test.txt'
function Get-IntegrityResult($path, [long]$size, $hash) {
    $file = Get-Item -LiteralPath $path -Force
    if ($file.PSIsContainer -or ($file.Attributes -band [IO.FileAttributes]::ReparsePoint)) { throw 'Unexpected item.' }
    if ($file.Length -ne $size) { return 'SIZE_MISMATCH' }
    if ((Get-FileHash -LiteralPath $path -Algorithm SHA256).Hash -ne $hash) { return 'HASH_MISMATCH' }
    return 'PASS'
}
$a = [Text.Encoding]::UTF8.GetBytes('backup-test-A')
$b = [Text.Encoding]::UTF8.GetBytes('backup-test-B')
$s = [IO.File]::Open($p,'CreateNew','Write','None')
try { $s.Write($a,0,$a.Length) } finally { $s.Dispose() }
$hash = (Get-FileHash -LiteralPath $p -Algorithm SHA256).Hash
if ((Get-IntegrityResult $p $a.Length $hash) -ne 'PASS') { throw 'Positive control failed.' }
[IO.File]::WriteAllBytes($p,$b)
if ((Get-IntegrityResult $p $a.Length $hash) -ne 'HASH_MISMATCH') { throw 'Negative control failed.' }
'PASS: positive and negative controls; synthetic data only.'
