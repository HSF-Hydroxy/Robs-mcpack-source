#requires -version 5.1
<#
.SYNOPSIS
    读取 config/mods/*.jar 里的 fabric.mod.json，生成分类好的模组清单。
.DESCRIPTION
    输出两份文件：
        docs/modlist.md   按分类分组的表格（带 Modrinth 链接、说明）
        docs/modlist.csv  扁平表，方便丢进 Excel
    分类靠 id/名称的关键词规则（见 $Rules），第一条命中的生效；没命中的进「未分类」。
    不联网，纯本地读 jar。
.EXAMPLE
    .\scripts\modlist.ps1
.EXAMPLE
    .\scripts\modlist.ps1 -Open
#>
[CmdletBinding()]
param(
    [string]$RepoRoot = (Split-Path -Parent $PSScriptRoot),
    [switch]$Open
)

$ErrorActionPreference = 'Stop'
Set-Location $RepoRoot
Add-Type -AssemblyName System.IO.Compression.FileSystem

$modsDir = Join-Path $RepoRoot 'config\mods'
if (-not (Test-Path $modsDir)) { throw '缺少 config\mods' }

# 分类规则：第一条命中的生效。pattern 匹配「去掉 _ - 空格并小写」后的 id+name。
$Rules = @(
    @{ cat = '性能优化';   pattern = 'sodium|lithium|immediatelyfast|entityculling|dynamicfps|smoothboot|moreculling|cullleaves|lazydfu|ferritecore|modernfix|noisium|krypton|memoryleakfix|enhancedblockentities|alternatecurrent|clumps|fastchest|fastleafdecay|spark|leavesbegone' }
    @{ cat = '光影与渲染'; pattern = 'iris|optifine|continuum|complementary|lambdynamiclights|dynamiclights|distanthorizons|visuality|moglass|emissive|continuity|canvas|shaders|polytone' }
    @{ cat = '动画与模型'; pattern = 'punchy|punchymoves|fwa' }
    @{ cat = '地图';       pattern = 'xaero|journeymap|voxelmap|mapmod|worldmap|minimap|zoom' }
    @{ cat = '背包与仓库'; pattern = 'inventory|travelersbackpack|sophisticated|storagedrawers|appliedenergistics|rebornstorage|jei|justenoughitems|emi|trashslot' }
    @{ cat = 'HUD 与界面'; pattern = 'jade|minihud|durabilitytooltip|skinlayers|modmenu|chathuds|chatheads|sidebar|transition|craftspawneggs|tweakeroo|appleskin|enchantix|bookshelfinspector|imblocker|keybing|biometitle' }
    @{ cat = '玩法与生存';   pattern = 'waystone|warp|tpa|home|claims|ftb|ultimine|veinminer|diggus|spawner|oneblock|mobgriefing|grind|taxfree|universal|enchant|luckperms|structure|dungeons|terralith|farmersdelight|carpet|corpses|gravestone|spiceoffabric|litematica|locomotion|silk|creeperfireworks|farmingforblockheads|kleeslabs|rightclickharvest|tradecycling|crafting|carryon|barteringstation|pettotem|tradingpost|natureelytras|gouge|playerchargejump|worldalive|liteminer|extrashapes|liteminerconfig|protium|氕|minevegas|roulettecasino|deuterium|氘|tritium|氚' }
    @{ cat = '音效';       pattern = 'clangor|sound|audio|ambience|music' }
    @{ cat = '库与前置';   pattern = 'fabricapi|fabriclanguagekotlin|architectury|balm|clothconfig|puzzleslib|supermartijn|libjf|midnightlib|malilib|playeranimationlibrary|strawberrylib|forgeconfigapiport|yacl|yetanotherconfiglib|collective|respackopts|libipn|indium|jamlib|resourceful|amber' }
)

function Get-Category($id, $name) {
    $s = ("$id $name").ToLower() -replace '[_\-\s]', ''
    foreach ($r in $Rules) { if ($s -match $r.pattern) { return $r.cat } }
    return '未分类'
}

function Read-JsonEntry($zip, $entryName) {
    $e = $zip.Entries | Where-Object { $_.FullName -eq $entryName } | Select-Object -First 1
    if (-not $e) { return $null }
    $r = New-Object System.IO.StreamReader($e.Open())
    try { return ($r.ReadToEnd() | ConvertFrom-Json) } finally { $r.Dispose() }
}

$rows = New-Object System.Collections.ArrayList
foreach ($f in (Get-ChildItem $modsDir -Filter *.jar | Sort-Object Name)) {
    $id = ''; $name = ''; $ver = ''; $desc = ''; $author = ''; $lic = ''; $env = ''; $murl = ''
    $z = $null
    try {
        $z = [IO.Compression.ZipFile]::OpenRead($f.FullName)
        $meta = Read-JsonEntry $z 'fabric.mod.json'
        if (-not $meta) { $meta = Read-JsonEntry $z 'quilt.mod.json' }
        if ($meta) {
            $id  = $meta.id
            $name = $meta.name
            $ver = $meta.version
            $desc = $meta.description
            $env = $meta.environment
            $lic = $meta.license
            if ($meta.authors) {
                $author = ($meta.authors | ForEach-Object { if ($_.name) { $_.name } else { $_ } }) -join ', '
            }
            $murl = $meta.custom.modmenu.links.modmenu.modrinth
        }
    } catch { }
    finally { if ($z) { $z.Dispose() } }

    if (-not $id)   { $id = [IO.Path]::GetFileNameWithoutExtension($f.Name) }
    if (-not $name) { $name = $id }
    $cat = Get-Category $id $name
    [void]$rows.Add([pscustomobject]@{
            分类 = $cat; ID = $id; 名称 = $name; 版本 = $ver
            作者 = $author; 许可证 = $lic; 环境 = $env
            Modrinth = $murl; 文件 = $f.Name
            说明 = if ($desc) { ($desc -replace '\s+', ' ').Trim() } else { '' }
        })
}

# --- 写 CSV ---
$docsDir = Join-Path $RepoRoot 'docs'
New-Item -ItemType Directory -Path $docsDir -Force | Out-Null
$csvPath = Join-Path $docsDir 'modlist.csv'
$rows | Sort-Object 分类, 名称 | Export-Csv -Path $csvPath -NoTypeInformation -Encoding UTF8

# --- 写 Markdown ---
$mdPath = Join-Path $docsDir 'modlist.md'
$order = @($Rules | ForEach-Object { $_.cat } | Select-Object -Unique) + '未分类'
$sb = New-Object System.Text.StringBuilder
[void]$sb.AppendLine('# 模组清单')
[void]$sb.AppendLine('')
[void]$sb.AppendLine("> 由 ``scripts/modlist.ps1`` 自动生成，共 **$($rows.Count)** 个模组。")
[void]$sb.AppendLine('')

[void]$sb.AppendLine('| 分类 | 数量 |')
[void]$sb.AppendLine('| --- | ---: |')
foreach ($c in $order) {
    $n = ($rows | Where-Object { $_.分类 -eq $c } | Measure-Object).Count
    if ($n -gt 0) { [void]$sb.AppendLine("| $c | $n |") }
}
[void]$sb.AppendLine('')

foreach ($c in $order) {
    $group = $rows | Where-Object { $_.分类 -eq $c } | Sort-Object 名称
    if (-not $group) { continue }
    [void]$sb.AppendLine("## $c ($($group.Count))")
    [void]$sb.AppendLine('')
    [void]$sb.AppendLine('| 模组 | 版本 | 说明 |')
    [void]$sb.AppendLine('| --- | --- | --- |')
    foreach ($r in $group) {
        $n = ($r.名称 -replace '\|', '\|')
        $v = ($r.版本 -replace '\|', '\|')
        $d = ($r.说明 -replace '\|', '\|')
        if ($d.Length -gt 110) { $d = $d.Substring(0, 107) + '...' }
        if ($r.Modrinth) { $n = "[$n]($($r.Modrinth))" }
        [void]$sb.AppendLine("| $n | $v | $d |")
    }
    [void]$sb.AppendLine('')
}

# --- 资源包 / 光影 附列 ---
foreach ($extra in @(@{ dir = 'resourcepacks'; title = '资源包' }, @{ dir = 'shaderpacks'; title = '光影' })) {
    $p = Join-Path $RepoRoot "config\$($extra.dir)"
    if (Test-Path $p) {
        $items = Get-ChildItem $p -File | Sort-Object Name
        if ($items) {
            [void]$sb.AppendLine("## $($extra.title) ($($items.Count))")
            [void]$sb.AppendLine('')
            foreach ($i in $items) { [void]$sb.AppendLine("- $($i.Name)") }
            [void]$sb.AppendLine('')
        }
    }
}

[IO.File]::WriteAllText($mdPath, $sb.ToString(), (New-Object System.Text.UTF8Encoding($false)))

Write-Host "模组 $($rows.Count) 个 -> $mdPath" -ForegroundColor Green
Write-Host "CSV -> $csvPath" -ForegroundColor Green
Write-Host ''
$rows | Group-Object 分类 | Sort-Object Count -Descending | ForEach-Object { "  $($_.Name): $($_.Count)" }
if ($Open) { Start-Process $mdPath }