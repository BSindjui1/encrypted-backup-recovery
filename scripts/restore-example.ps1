# Synthetic-only adaptation; not executed during documentation.
param([Parameter(Mandatory)][string]$NewLabDirectory)
$ErrorActionPreference = 'Stop'
# Reject wildcard characters before calling New-Item -Path.
if ($NewLabDirectory.IndexOfAny([char[]]'*?[]') -ge 0) {
    throw 'Wildcard characters are not allowed in the lab directory path.'
}
if (Test-Path -LiteralPath $NewLabDirectory) { throw 'Use a new disposable directory.' }
New-Item -ItemType Directory -Path $NewLabDirectory | Out-Null
$src = Join-Path $NewLabDirectory 'synthetic-source.txt'
$dst = Join-Path $NewLabDirectory 'synthetic-restore.txt'
$bytes = [Text.Encoding]::UTF8.GetBytes('disposable recovery example')
$s = [IO.File]::Open($src,'CreateNew','Write','None')
try { $s.Write($bytes,0,$bytes.Length) } finally { $s.Dispose() }
$expected = (Get-FileHash -LiteralPath $src -Algorithm SHA256).Hash
$out = [IO.File]::Open($dst,'CreateNew','Write','Read')
try {
    $in = [IO.File]::Open($src,'Open','Read','Read')
    try { $in.CopyTo($out) } finally { $in.Dispose() }
} finally { $out.Dispose() }
if ((Get-Item -LiteralPath $dst).Length -ne $bytes.Length -or
    (Get-FileHash -LiteralPath $dst -Algorithm SHA256).Hash -ne $expected -or
    (Get-FileHash -LiteralPath $src -Algorithm SHA256).Hash -ne $expected) { throw 'Recovery mismatch.' }
'PASS: synthetic source and restored file match.'
