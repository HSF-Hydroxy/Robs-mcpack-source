#requires -version 5.1
<#
.SYNOPSIS
    一条命令跑完一次发版：导出 -> 打包 -> 提交 -> 打 tag -> 推送 -> 建 Release 并上传 .mrpack。
.DESCRIPTION
    等价于手工执行：
        .\scripts\export-packwiz.ps1
        .\scripts\build-mrpack.ps1 -Version <版本>
        git add -A; git commit -m "<版本> <说明>"
        git tag <版本>; git push origin main --tags
        在 GitHub 网页上建 Release 并拖入 .mrpack 附件
.PARAMETER Version
    版本号，例如 1.2。会同时用作 git tag。
.PARAMETER Note
    更新说明，写进 commit message、mrpack 的 summary 和 Release 正文。
.PARAMETER Token
    GitHub Personal Access Token（需要 repo 权限）。
    也可用环境变量 GH_TOKEN / GITHUB_TOKEN。
    给了 token 就会自动建 Release 并上传 .mrpack；不给则只打印网页链接。
.PARAMETER SkipPush
    只在本机提交和打 tag，不推送（也就不会建 Release）。
.PARAMETER SkipMrpack
    不生成 .mrpack（只更新 pack/ 产物）。
.PARAMETER NoRelease
    推送但跳过建 Release / 上传附件。
.PARAMETER ClientOnly
    生成的 mrpack 标记为纯客户端包（client required / server unsupported）。
.EXAMPLE
    .\scripts\release.ps1 -Version 1.2 -Note "加 clangor，修 minimap 闪烁"
.EXAMPLE
    $env:GH_TOKEN = 'ghp_xxx'
    .\scripts\release.ps1 -Version 1.2 -Note "加 clangor"
#>
[CmdletBinding()]
param(
    [Parameter(Mandatory = $true)][string]$Version,
    [string]$Note    = '',
    [string]$Token   = $(if ($env:GH_TOKEN) { $env:GH_TOKEN } elseif ($env:GITHUB_TOKEN) { $env:GITHUB_TOKEN } else { '' }),
    [switch]$SkipPush,
    [switch]$SkipMrpack,
    [switch]$NoRelease,
    [switch]$ClientOnly
)

$ErrorActionPreference = 'Stop'
$RepoRoot = Split-Path -Parent $PSScriptRoot
Set-Location $RepoRoot
$git = 'D:\Program Files\Git\cmd\git.exe'
if (-not (Test-Path $git)) { $git = 'git' }
$utf8NoBom = New-Object System.Text.UTF8Encoding($false)

function Git { & $git @args; if ($LASTEXITCODE -ne 0) { throw "git $args 失败 (exit $LASTEXITCODE)" } }

# --- 0. 前置检查 ---
Write-Host '[1/7] 检查仓库状态 ...' -ForegroundColor Cyan
$dirty = (Git status --porcelain) -join "`n"
if ($dirty) { Write-Host $dirty -ForegroundColor Yellow; throw '工作区不干净，先处理未提交的改动' }
$remote = (Git remote get-url origin)
Write-Host "      origin = $remote" -ForegroundColor DarkGray

$existing = (Git tag)
if ($existing -contains $Version) { throw "tag $Version 已存在，请换版本号或先删除" }

# --- 1. 导出 packwiz ---
Write-Host '[2/7] 导出 packwiz 产物 ...' -ForegroundColor Cyan
& (Join-Path $PSScriptRoot 'export-packwiz.ps1') -RepoRoot $RepoRoot

# --- 2. 打包 mrpack ---
$mrpack = ''
if (-not $SkipMrpack) {
    Write-Host '[3/7] 打包 .mrpack ...' -ForegroundColor Cyan
    $mrpack = & (Join-Path $PSScriptRoot 'build-mrpack.ps1') -RepoRoot $RepoRoot -Version $Version -Note $Note -ClientOnly:$ClientOnly
    $mrpack = ($mrpack | Where-Object { $_ -match '\.mrpack$' } | Select-Object -Last 1)
}

# --- 3. 提交 ---
Write-Host '[4/7] 提交 ...' -ForegroundColor Cyan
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
Write-Host '[5/7] 打 tag ...' -ForegroundColor Cyan
Git tag $Version
Write-Host "      tag $Version -> $(Git rev-parse --short HEAD)" -ForegroundColor DarkGray

# --- 5. 推送 ---
if ($SkipPush) {
    Write-Host '[6/7] 跳过推送（-SkipPush）' -ForegroundColor Yellow
} else {
    Write-Host '[6/7] 推送 ...' -ForegroundColor Cyan
    Git push origin main
    Git push origin $Version
    Write-Host '      已推送 main 和 tag' -ForegroundColor DarkGray
}

# --- 6. 建 Release + 上传 .mrpack ---
$repoPath = ($remote -replace '^https://github\.com/', '') -replace '\.git$', ''
$releaseUrl = "https://github.com/$repoPath/releases/new?tag=$Version"
$uploaded = $false

if (-not $SkipPush -and -not $NoRelease -and $Token -and $mrpack -and (Test-Path $mrpack)) {
    Write-Host '[7/7] 创建 Release 并上传 .mrpack ...' -ForegroundColor Cyan
    $apiBase = "https://api.github.com/repos/$repoPath"
    $headers = @(
        "-H", "Authorization: Bearer $Token",
        "-H", 'Accept: application/vnd.github+json',
        "-H", 'X-GitHub-Api-Version: 2022-11-28'
    )
    $tmpJson = Join-Path $env:TEMP ('release-' + [guid]::NewGuid().ToString('N') + '.json')
    $payload = @{ tag_name = $Version; name = $Version; body = $Note; draft = $false; prerelease = $false } | ConvertTo-Json
    [IO.File]::WriteAllText($tmpJson, $payload, $utf8NoBom)

    $resp = & curl.exe -sS -X POST @headers "-H", 'Content-Type: application/json' --data-binary "@$tmpJson" "$apiBase/releases" 2>&1
    Remove-Item $tmpJson -Force -ErrorAction SilentlyContinue
    $rel = $null
    try { $rel = ($resp -join "`n") | ConvertFrom-Json } catch { $rel = $null }

    if (-not $rel -or -not $rel.id) {
        Write-Host "      创建 Release 失败，回退为查询已有 Release" -ForegroundColor Yellow
        Write-Host ($resp -join "`n") -ForegroundColor DarkGray
        $rel = & curl.exe -sS @headers "$apiBase/releases/tags/$Version" 2>&1 | ConvertFrom-Json
    }

    if ($rel -and $rel.id) {
        $assetName = Split-Path $mrpack -Leaf
        $uploadUri = ($rel.upload_url -replace '\{\?name,label\}', '') + '?name=' + [uri]::EscapeDataString($assetName)
        Write-Host "      上传 $assetName ($([math]::Round((Get-Item $mrpack).Length/1MB,1)) MB) ..." -ForegroundColor DarkGray
        $up = & curl.exe -sS -X POST @headers "-H", 'Content-Type: application/octet-stream' --data-binary "@$mrpack" $uploadUri 2>&1
        $upJson = $null
        try { $upJson = ($up -join "`n") | ConvertFrom-Json } catch { }
        if ($upJson -and $upJson.state -eq 'uploaded') {
            $uploaded = $true
            $releaseUrl = $rel.html_url
            Write-Host "      附件已上传：$($upJson.name) ($([math]::Round($upJson.size/1MB,1)) MB)" -ForegroundColor Green
        } else {
            Write-Host "      上传失败：$(($up -join "`n"))" -ForegroundColor Red
        }
    }
} else {
    Write-Host '[7/7] 跳过建 Release（无 token / -NoRelease / -SkipPush）' -ForegroundColor Yellow
}

# --- 结果 ---
Write-Host ''
Write-Host "版本 $Version 已完成" -ForegroundColor Green
if ($mrpack -and (Test-Path $mrpack)) {
    $size = [math]::Round((Get-Item $mrpack).Length / 1MB, 1)
    Write-Host "  产物: $mrpack  ($size MB)" -ForegroundColor Green
}
if ($uploaded) {
    Write-Host "  Release: $releaseUrl" -ForegroundColor Cyan
} else {
    Write-Host "  发版: $releaseUrl" -ForegroundColor Cyan
    Write-Host "  把 $mrpack 拖到附件区，填标题/说明，点 Publish release" -ForegroundColor DarkGray
}