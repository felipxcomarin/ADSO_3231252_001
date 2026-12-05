# Publish the tracked documentation to the native SIGCMI GitHub Wiki.
# Run from any PowerShell directory: powershell -File .\Publish-Wiki.ps1
$ErrorActionPreference = 'Stop'
$repo = 'https://github.com/felipxcomarin/ADSO_3231252_001'
$work = Join-Path ([System.IO.Path]::GetTempPath()) ('sigcmi-wiki-' + [guid]::NewGuid().ToString('N'))
New-Item -ItemType Directory -Path $work | Out-Null
function Invoke-Git {
    & git @args
    if ($LASTEXITCODE -ne 0) { throw "Git failed (exit $LASTEXITCODE). Local copies: $work" }
}
try {
    $docs = Join-Path $work 'docs'
    $wiki = Join-Path $work 'wiki'
    Invoke-Git clone --depth 1 --branch main "$repo.git" $docs
    Invoke-Git clone "$repo.wiki.git" $wiki
    $source = Join-Path $docs 'docs/wiki'
    Get-ChildItem -LiteralPath $source -Filter '*.md' -File | ForEach-Object {
        $body = [IO.File]::ReadAllText($_.FullName)
        # Use native Wiki page links rather than repository file links.
        $body = [regex]::Replace($body, '\]\(([A-Za-z][A-Za-z0-9_-]*)\.md\)', ']($1)')
        [IO.File]::WriteAllText((Join-Path $wiki $_.Name), $body, [Text.UTF8Encoding]::new($false))
    }
    Invoke-Git -C $wiki add -- '*.md'
    Invoke-Git -C $wiki status --short
    & git -C $wiki diff --cached --quiet
    if ($LASTEXITCODE -eq 0) { Write-Host 'Wiki already up to date.'; return }
    if ($LASTEXITCODE -ne 1) { throw 'Unable to inspect changes.' }
    Invoke-Git -C $wiki --no-pager diff --cached --stat
    Write-Host "Review the full diff with: git -C '$wiki' diff --cached"
    $confirm = Read-Host 'Publish these changes (including updates to same-name pages)? Type YES'
    if ($confirm -cne 'YES') { Write-Host "Not published. Review files at $wiki"; return }
    Invoke-Git -C $wiki commit -m 'Publish SIGCMI technical documentation'
    Invoke-Git -C $wiki push
    Write-Host "Published: $repo/wiki"
} finally {
    Write-Host "Local working copies: $work"
}
