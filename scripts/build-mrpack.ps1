#requires -version 5.1
<#
.SYNOPSIS
    把 config/ 打包成可被 Prism / Modrinth App 直接导入的 .mrpack。
.DESCRIPTION
    mcman 0.4.5 的 `export mrpack` 只认 overrides/，而本仓库的内容在 config/，
    所以它导出的是 273 字节的空包（files: []）。这个脚本自己组装：
        config/  ->  overrides/
        生成 modrinth.index.json（每条 sha1 / sha256 / sha512 + fileSize）
.EXAMPLE
    .\scripts\build-mrpack.ps1 -Version 1.2
.EXAMPLE
    .\scripts\build-mrpack.ps1 -Version 1.2 -ClientOnly -Note "加 xxx"
#>
[CmdletBinding()]
param(
    [string]$RepoRoot   = (Split-Path -Parent $PSScriptRoot),
    [string]$Version    = '',
    [string]$Note       = '',
    [string]$OutputFile = '',
    [switch]$ClientOnly
)

$ErrorActionPreference = 'Stop'
Set-Location $RepoRoot

$serverToml = Join-Path $RepoRoot 'server.toml'
if (-not (Test-Path $serverToml)) { throw '缺少 server.toml' }
$cfg = [IO.File]::ReadAllText($serverToml)

$name   = [regex]::Match($cfg, '(?m)^name\s*=\s*"([^"]*)"').Groups[1].Value
$mcVer  = [regex]::Match($cfg, '(?m)^mc_version\s*=\s*"([^"]*)"').Groups[1].Value
$loader = [regex]::Match($cfg, '(?m)^loader\s*=\s*"([^"]*)"').Groups[1].Value
if (-not $name)   { throw 'server.toml 里没解析到 name' }
if (-not $mcVer)  { throw 'server.toml 里没解析到 mc_version' }

$configDir = Join-Path $RepoRoot 'config'
if (-not (Test-Path $configDir)) { throw '缺少 config/' }

if (-not $OutputFile) {
    $tag = if ($Version) { "-$Version" } else { '' }
    $dir = Join-Path $RepoRoot 'dist'
    New-Item -ItemType Directory -Path $dir -Force | Out-Null
    $OutputFile = Join-Path $dir ("$name$tag.mrpack")
}

$tmp = Join-Path ([IO.Path]::GetTempPath()) ('mrpack-' + [guid]::NewGuid().ToString('N'))
$overrides = Join-Path $tmp 'overrides'
New-Item -ItemType Directory -Path $overrides -Force | Out-Null

Write-Host "复制 config/ -> overrides/ ..." -ForegroundColor Cyan
Copy-Item (Join-Path $configDir '*') $overrides -Recurse -Force

Write-Host '计算哈希 ...' -ForegroundColor Cyan
$files = New-Object System.Collections.ArrayList
foreach ($f in (Get-ChildItem $overrides -Recurse -File | Sort-Object FullName)) {
    $rel = $f.FullName.Substring($tmp.Length + 1).Replace('\', '/')
    $entry = [ordered]@{
        path     = $rel
        hashes   = [ordered]@{
            sha1   = (Get-FileHash -LiteralPath $f.FullName -Algorithm SHA1).Hash.ToLower()
            sha256 = (Get-FileHash -LiteralPath $f.FullName -Algorithm SHA256).Hash.ToLower()
            sha512 = (Get-FileHash -LiteralPath $f.FullName -Algorithm SHA512).Hash.ToLower()
        }
        fileSize = $f.Length
    }
    if ($ClientOnly) {
        $entry['env'] = [ordered]@{ client = 'required'; server = 'unsupported' }
    }
    [void]$files.Add([pscustomobject]$entry)
}
Write-Host "      $($files.Count) 个文件" -ForegroundColor DarkGray

$manifest = [ordered]@{
    game          = 'minecraft'
    formatVersion = 1
    versionId     = $Version
    name          = $name
    summary       = if ($Note) { $Note } else { $null }
    files         = $files
    dependencies  = [ordered]@{ minecraft = $mcVer; 'fabric-loader' = $loader }
}

$utf8NoBom = New-Object System.Text.UTF8Encoding($false)
$json = $manifest | ConvertTo-Json -Depth 10
[IO.File]::WriteAllText((Join-Path $tmp 'modrinth.index.json'), $json, $utf8NoBom)

Write-Host "打包 -> $OutputFile" -ForegroundColor Cyan
if (Test-Path $OutputFile) { Remove-Item $OutputFile -Force }
Add-Type -AssemblyName System.IO.Compression
Add-Type -AssemblyName System.IO.Compression.FileSystem

# 必须逐个 CreateEntry：ZipFile.CreateFromDirectory 在 Windows 上会写入反斜杠
# （overrides\config\x.toml），不符合 mrpack 规范，manifest 里的正斜杠路径会对不上。
$zipStream = [IO.File]::Open($OutputFile, [IO.FileMode]::Create)
$archive   = New-Object IO.Compression.ZipArchive($zipStream, [IO.Compression.ZipArchiveMode]::Create)
try {
    function Add-MrpackEntry($fullPath, $entryName) {
        $entry = $archive.CreateEntry($entryName, [IO.Compression.CompressionLevel]::Optimal)
        $es = $entry.Open()
        try { $fs = [IO.File]::OpenRead($fullPath); try { $fs.CopyTo($es) } finally { $fs.Dispose() } }
        finally { $es.Dispose() }
    }
    Add-MrpackEntry (Join-Path $tmp 'modrinth.index.json') 'modrinth.index.json'
    foreach ($f in (Get-ChildItem $overrides -Recurse -File)) {
        $rel = $f.FullName.Substring($tmp.Length + 1).Replace('\', '/')
        Add-MrpackEntry $f.FullName $rel
    }
}
finally {
    $archive.Dispose()
    $zipStream.Dispose()
}
Remove-Item $tmp -Recurse -Force

$size = [math]::Round((Get-Item $OutputFile).Length / 1MB, 1)
Write-Host ''
Write-Host "完成：$OutputFile  ($size MB, $($files.Count) 个文件)" -ForegroundColor Green
Write-Host "      minecraft $mcVer / fabric-loader $loader / versionId '$Version'" -ForegroundColor DarkGray
Write-Output $OutputFile