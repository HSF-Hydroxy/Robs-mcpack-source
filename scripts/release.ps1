#requires -version 5.1
<#
.SYNOPSIS
    一条命令跑完一次发版：导出 -> 打包 -> 提交 -> 打 tag -> 推送 -> 给出发版链接。
.DESCRIPTION
    等价于手工执行：
        .\scripts\export-packwiz.ps1
        .\scripts\build-mrpack.ps1 -Version <版本>
        git add -A; git commit -m "<版本> <说明>"
        git tag <版本>; git push origin main --tags
    然后打开输出的链接，在 GitHub 上把 dist/ 里的 .mrpack 拖进附件即可。
.PARAMETER Version
    版本号，例如 1.2。会同时用作 git tag。
.PARAMETER Note
    更新说明，写进 commit message 和 mrpack 的 summary。
.PARAMETER SkipPush
    只在本机提交和打 tag，不推送。
.PARAMETER SkipMrpack
    不生成 .mrpack（只更新 pack/ 产物）。
.PARAMETER ClientOnly
    生成的 mrpack 标记为纯客户端包（client required / server unsupported）。
.EXAMPLE
    .\scripts\release.ps1 -Version 1.2 -Note "加 clangor，修 minimap 闪烁"
#>
[CmdletBinding()]
param(
    [Parameter(Mandatory = $true)][string]$Version,
    [string]$Note = '',
    [switch]$SkipPush,
    [switch]$SkipMrpack,
    [switch]$ClientOnly
)

$ErrorActionPreference = 'Stop'
$RepoRoot = Split-Path -Parent $PSScriptRoot
Set-Location $RepoRoot
$git = 'D:\Program Files\Git\cmd\git.exe'
if (-not (Test-Path $git)) { $git = 'git' }

function Git { & $git @args; if ($LASTEXITCODE -ne 0) { throw "git $args 失败 (exit $LASTEXITCODE)" } }

# --- 0. 前置检查 ---
Write-Host '[1/6] 检查仓库状态 ...' -ForegroundColor Cyan
$dirty = (Git status --porcelain) -join "`n"
if ($dirty) { Write-Host $dirty -ForegroundColor Yellow; throw '工作区不干净，先处理未提交的改动' }
$remote = (Git remote get-url origin)
Write-Host "      origin = $remote" -ForegroundColor DarkGray

$existing = (Git tag)
if ($existing -contains $Version) { throw "tag $Version 已存在，请换版本号或先删除" }

# --- 1. 导出 packwiz ---
Write-Host '[2/6] 导出 packwiz 产物 ...' -ForegroundColor Cyan
& (Join-Path $PSScriptRoot 'export-packwiz.ps1') -RepoRoot $RepoRoot

# --- 2. 打包 mrpack ---
$mrpack = ''
if (-not $SkipMrpack) {
    Write-Host '[3/6] 打包 .mrpack ...' -ForegroundColor Cyan
    $mrpack = & (Join-Path $PSScriptRoot 'build-mrpack.ps1') -RepoRoot $RepoRoot -Version $Version -Note $Note -ClientOnly:$ClientOnly
    $mrpack = ($mrpack | Where-Object { $_ -match '\.mrpack$' } | Select-Object -Last 1)
}

# --- 3. 提交 ---
Write-Host '[4/6] 提交 ...' -ForegroundColor Cyan
Git add -A
$staged = (Git diff --cached --name-only)
$msg = if ($Note) { "$Version $Note" } else { $Version }
if ($staged) {
    Git commit -m $msg | Out-Null
    Write-Host "      commit: $msg" -ForegroundColor DarkGray
} else {
    Write-Host '      没有改动，跳过 commit' -ForegroundColor DarkGray
}

# --- 4. 打 tag ---
Write-Host '[5/6] 打 tag ...' -ForegroundColor Cyan
Git tag $Version
Write-Host "      tag $Version -> $(Git rev-parse --short HEAD)" -ForegroundColor DarkGray

# --- 5. 推送 ---
if ($SkipPush) {
    Write-Host '[6/6] 跳过推送（-SkipPush）' -ForegroundColor Yellow
} else {
    Write-Host '[6/6] 推送 ...' -ForegroundColor Cyan
    Git push origin main
    Git push origin $Version
    Write-Host '      已推送 main 和 tag' -ForegroundColor DarkGray
}

# --- 结果 ---
$repoPath = ($remote -replace '^https://github\.com/', '') -replace '\.git$', ''
Write-Host ''
Write-Host "版本 $Version 已完成" -ForegroundColor Green
if ($mrpack -and (Test-Path $mrpack)) {
    $size = [math]::Round((Get-Item $mrpack).Length / 1MB, 1)
    Write-Host "  产物: $mrpack  ($size MB)" -ForegroundColor Green
}
Write-Host "  发版: https://github.com/$repoPath/releases/new?tag=$Version" -ForegroundColor Cyan
Write-Host '  把上面的 .mrpack 拖到附件区，填标题/说明，点 Publish release' -ForegroundColor DarkGray