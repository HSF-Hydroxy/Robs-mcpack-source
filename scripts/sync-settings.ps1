<#
.SYNOPSIS
  把游戏实例里的设置文件同步为整合包默认设置。
.DESCRIPTION
  默认同步 options.txt 与 options.fly。发现变更时覆盖仓库 config\options.txt，
  并打印发生了变化的行。加 -Watch 可持续监视（默认 30 秒轮询）。
.EXAMPLE
  powershell -ExecutionPolicy Bypass -File .\scripts\sync-settings.ps1
.EXAMPLE
  powershell -ExecutionPolicy Bypass -File .\scripts\sync-settings.ps1 -Watch -IntervalSeconds 60
#>
param(
  [string]$GameDir = 'C:\Users\HH360\Desktop\Quark备份\.minecraft\versions\Hydroxy Integrated 1.21.11-Fabric',
  [string]$RepoDir = 'D:\Robs-mcpack-source',
  [string[]]$Files = @('options.txt','options.fly'),
  [switch]$Watch,
  [int]$IntervalSeconds = 30
)

$ErrorActionPreference = 'Stop'
$repoCfg = Join-Path $RepoDir 'config'

function Sync-Once {
  $changed = @()
  foreach ($f in $Files) {
    $src = Join-Path $GameDir $f
    $dst = Join-Path $repoCfg $f
    if (-not (Test-Path -LiteralPath $src)) { continue }
    $srcHash = (Get-FileHash -LiteralPath $src -Algorithm SHA256).Hash
    $dstHash = if (Test-Path -LiteralPath $dst) { (Get-FileHash -LiteralPath $dst -Algorithm SHA256).Hash } else { '' }
    if ($srcHash -eq $dstHash) { continue }
    if (Test-Path -LiteralPath $dst) { Copy-Item -LiteralPath $dst -Destination "$dst.bak" -Force }
    Copy-Item -LiteralPath $src -Destination $dst -Force
    $changed += $f
    Write-Host "[sync] $f 已更新 ($((Get-Item -LiteralPath $src).Length) bytes)"
  }
  if ($changed.Count -eq 0) { Write-Host '[sync] 无变化'; return }
  # 打印 options.txt 的行级差异
  if ($changed -contains 'options.txt') {
    $old = if (Test-Path -LiteralPath "$repoCfg\options.txt.bak") { @(Get-Content -LiteralPath "$repoCfg\options.txt.bak") } else { @('<无历史版本，全部为新增>') }
    $new = Get-Content -LiteralPath (Join-Path $repoCfg 'options.txt')
    $diff = Compare-Object -ReferenceObject $old -DifferenceObject $new -PassThru
    foreach ($d in $diff) { Write-Host ("  {0} {1}" -f ($(if ($d.SideIndicator -eq '=>') { '+' } else { '-' })), $d.InputObject) }
  }
}

if ($Watch) {
  Write-Host "[watch] 监视 $GameDir 每 ${IntervalSeconds}s"
  $last = @{}
  while ($true) {
    Sync-Once
    Start-Sleep -Seconds $IntervalSeconds
  }
} else {
  Sync-Once
}