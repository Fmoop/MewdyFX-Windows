# Read-only verification of the new public release and its downloaded asset.
# Does not change or delete any GitHub release or local plugin installation.
$ErrorActionPreference = 'Stop'
$expected = '134c7cc040a52dc388e1b76ce66420e1696b38ce3b4a4cf438f5c21456ab9cf1'
$name = 'MewdyFX-1041-Windows-x64-RC1.zip'
$headers = @{ 'User-Agent' = 'FMooP-Migration-Verification'; 'Accept' = 'application/vnd.github+json' }
$r = Invoke-RestMethod -Uri 'https://api.github.com/repos/Fmoop/MewdyFX-Windows/releases/tags/v1.0.1041-rc1' -Headers $headers
if ($r.draft -or -not $r.prerelease) { throw 'Expected a published pre-release.' }
$a = @($r.assets | Where-Object { $_.name -eq $name })
if ($a.Count -ne 1 -or $a[0].state -ne 'uploaded' -or $a[0].size -ne 28276535 -or $a[0].digest -ne "sha256:$expected") { throw 'New asset metadata mismatch; retain original release.' }
$dest = Join-Path ([System.IO.Path]::GetTempPath()) ("MewdyFX-verify-" + [guid]::NewGuid().ToString() + '.zip')
Invoke-WebRequest -Uri $a[0].browser_download_url -OutFile $dest -UseBasicParsing
$actual = (Get-FileHash -LiteralPath $dest -Algorithm SHA256).Hash.ToLowerInvariant()
if ($actual -ne $expected -or (Get-Item -LiteralPath $dest).Length -ne 28276535) { throw 'Downloaded bytes mismatch; retain original release.' }
Write-Host "PASS: public Windows release, size and downloaded SHA-256 match original asset."
Write-Host "Verified backup retained at: $dest"
Write-Host 'No release was modified or deleted. Update old README links before retiring the old pre-release.'
