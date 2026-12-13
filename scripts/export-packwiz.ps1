#requires -version 5.1
<#
.SYNOPSIS
    导出 packwiz 产物，并修正 mcman 在 Windows 上的两个坑。
.DESCRIPTION
    1. 清空 pack/        —— mcman 导出不会清理输出目录，删掉的 mod 会残留在产物里
    2. mcman export packwiz
    3. index.toml 反斜杠 -> 正斜杠（否则跨平台失效）
    4. 重算 pack.toml [index].hash（改过 index.toml 后必须重算）
    5. 校验每个条目：文件存在 + sha256 匹配
.EXAMPLE
    .\scripts\export-packwiz.ps1
#>
[CmdletBinding()]
param(
    [string]$RepoRoot = (Split-Path -Parent $PSScriptRoot),
    [string]$Mcman    = $(if ($env:MCMAN) { $env:MCMAN } else { 'D:\Tools\mcman\mcman.exe' })
)

$ErrorActionPreference = 'Stop'

# 先把玩家的 options.txt/options.fly 同步进 config/，再导出
$sync = Join-Path $PSScriptRoot 'sync-settings.ps1'
if (Test-Path $sync) { & $sync }

Set-Location $RepoRoot

if (-not (Test-Path $Mcman)) { throw "找不到 mcman：$Mcman（可用环境变量 MCMAN 指定）" }

$packDir   = Join-Path $RepoRoot 'pack'
$indexToml = Join-Path $packDir 'index.toml'
$packToml  = Join-Path $packDir 'pack.toml'
$utf8NoBom = New-Object System.Text.UTF8Encoding($false)

Write-Host '[1/5] 清空 pack/ ...' -ForegroundColor Cyan
if (Test-Path $packDir) { Remove-Item $packDir -Recurse -Force }

Write-Host '[2/5] mcman export packwiz ...' -ForegroundColor Cyan
& $Mcman export packwiz
if ($LASTEXITCODE -ne 0) { throw "mcman export packwiz 失败 (exit $LASTEXITCODE)" }
if (-not (Test-Path $indexToml)) { throw '导出成功但 pack/index.toml 不存在' }

Write-Host '[3/5] 修正 index.toml 路径分隔符 ...' -ForegroundColor Cyan
$raw   = [IO.File]::ReadAllText($indexToml)
$fixed = $raw -replace '\\', '/'
if ($fixed -ne $raw) {
    [IO.File]::WriteAllText($indexToml, $fixed, $utf8NoBom)
    Write-Host '      已把反斜杠改成正斜杠' -ForegroundColor DarkGray
} else {
    Write-Host '      路径已是正斜杠' -ForegroundColor DarkGray
}

Write-Host '[4/5] 重算 pack.toml 的 index 哈希 ...' -ForegroundColor Cyan
$sha = (Get-FileHash $indexToml -Algorithm SHA256).Hash.ToLower()
$ptoml = [IO.File]::ReadAllText($packToml)
$new = [regex]::Replace($ptoml, '(?s)(\[index\][^\[]*?hash\s*=\s*")[^"]*(")', "`${1}$sha`${2}")
if ($new -eq $ptoml) { throw 'pack.toml 里没找到 [index] hash 字段' }
[IO.File]::WriteAllText($packToml, $new, $utf8NoBom)
Write-Host "      index.toml sha256 = $sha" -ForegroundColor DarkGray

Write-Host '[5/5] 校验 ...' -ForegroundColor Cyan
$entries = [regex]::Matches($fixed, 'file\s*=\s*[''"](?<p>[^''"]+)[''"]')
$hashes  = [regex]::Matches($fixed, 'hash\s*=\s*"(?<h>[0-9a-f]{64})"')
if ($entries.Count -ne $hashes.Count) {
    throw "条目数不匹配：file $($entries.Count) 条，hash $($hashes.Count) 条"
}

$missing = 0; $mismatch = 0
for ($i = 0; $i -lt $entries.Count; $i++) {
    $rel  = $entries[$i].Groups['p'].Value
    $want = $hashes[$i].Groups['h'].Value
    $full = Join-Path $packDir $rel
    if (-not (Test-Path -LiteralPath $full)) { $missing++; Write-Host "      缺失: $rel" -ForegroundColor Red; continue }
    $got = (Get-FileHash -LiteralPath $full -Algorithm SHA256).Hash.ToLower()
    if ($got -ne $want) { $mismatch++; Write-Host "      哈希不符: $rel" -ForegroundColor Red }
}

if ($missing -or $mismatch) { throw "校验失败：缺失 $missing，哈希不符 $mismatch" }
Write-Host "      OK：$($entries.Count) 条全部通过" -ForegroundColor Green
Write-Host ''
Write-Host "导出完成 -> $packDir" -ForegroundColor Green