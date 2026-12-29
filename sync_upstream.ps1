param(
    [string]$UpstreamUrl = "https://github.com/qaz6209031/clash-critters-formations.git"
)
$ErrorActionPreference = "Stop"
$tmp = Join-Path $env:TEMP "critter_upstream_sync"
if (Test-Path $tmp) { Remove-Item -Recurse -Force $tmp }
Write-Host "Cloning upstream (shallow)..."
git clone --depth 1 --no-checkout $UpstreamUrl $tmp
$files = git -C $tmp ls-tree -r --name-only HEAD | Where-Object {
    $_ -notmatch ':' -and (
        $_ -match '^stage-\d+/reviewed-formations\.json$' -or
        $_ -match '^(boss|dojo|goldrush)/.*\.json$' -or
        $_ -match '^2026-10-05/(tatari-reference\.json|reference-sprites/)'
    )
}
Write-Host "Extracting $($files.Count) clean files (preserving custom/)..."
for ($i = 0; $i -lt $files.Count; $i += 80) {
    $end = [Math]::Min($i + 79, $files.Count - 1)
    $slice = $files[$i..$end]
    $tmpTar = Join-Path $env:TEMP "chunk_$i.tar"
    & git -c core.protectNTFS=false -C $tmp archive --format=tar -o $tmpTar HEAD -- @slice
    & tar -xf $tmpTar -C $PSScriptRoot
    Remove-Item -Force $tmpTar
}
Remove-Item -Recurse -Force $tmp
Write-Host "Done! Review changes with 'git status' then commit & push."