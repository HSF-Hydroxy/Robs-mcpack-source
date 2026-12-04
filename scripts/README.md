# 发版脚本

四个脚本，对应四种场景。

## 版本号规则

**每次改动都必须打 tag**，格式 `x.y.z`：

| 改动类型 | 变化 | 例子 |
|---|---|---|
| 加模组 / 加资源包 | 小版本 +1 | `1.5` → `1.6` |
| 删模组 / 改配置 / 修 bug | 补丁 +1 | `1.5` → `1.5.1` |

仓库根目录的 `VERSION` 文件记录当前版本号，打完 tag 后同步改它。

历史版本对照见 `docs/VERSIONS.md`。

## 看模组清单

```powershell
.\scripts\modlist.ps1
```

读 `config/mods/*.jar` 里的 `fabric.mod.json`，按关键词规则分类，输出：

- `docs/modlist.md` —— 分组表格，模组名带 Modrinth 链接
- `docs/modlist.csv` —— 扁平表，可丢进 Excel

分类规则写在脚本的 `$Rules` 里，第一条命中的生效；想改分类直接改那张表。

## 日常：只更新产物

```powershell
.\scripts\export-packwiz.ps1
```

清空 `pack/` → `mcman export packwiz` → 反斜杠改正斜杠 → 重算 `pack.toml` 的 index 哈希 → 校验全部条目的 sha256。

> 必须先清空：`mcman export packwiz` 不清理输出目录，删掉的 mod 会一直残留在 `pack/` 里。

## 出包：生成可导入的 .mrpack

```powershell
.\scripts\build-mrpack.ps1 -Version 1.1 -Note "加 clangor 音效资源包"
```

`config/` → `overrides/`，生成带 sha1/sha256/sha512 的 `modrinth.index.json`，输出到 `dist/<包名>-<版本>.mrpack`。

> 不要用 `mcman export mrpack`：mcman 0.4.5 只认 `overrides/`，而本仓库内容在 `config/`，它只会产出一个 273 字节的空包（`files: []`）。

## 发版：一条命令跑完

```powershell
.\scripts\release.ps1 -Version 1.2 -Note "加 xxx，修 yyy"
```

依次执行：检查仓库干净 → 导出 packwiz → 打包 mrpack → commit → 打 tag → `git push origin main --tags`，最后打印 GitHub 发版链接。把 `dist/` 里的 `.mrpack` 拖进附件即可。

常用开关：

| 开关 | 作用 |
|---|---|
| `-Token` | GitHub PAT，给了就自动建 Release 并上传 .mrpack（也可用 `$env:GH_TOKEN`） |
| `-SkipPush` | 只在本机提交和打 tag |
| `-SkipMrpack` | 不生成 .mrpack |
| `-NoRelease` | 推送但跳过建 Release / 上传附件 |
| `-ClientOnly` | mrpack 标记为纯客户端（client required / server unsupported） |

### 自动上传附件

```powershell
$env:GH_TOKEN = 'ghp_xxxxxxxx'
.\scripts\release.ps1 -Version 1.2 -Note "加 xxx"
```

脚本会 `POST /repos/<owner>/<repo>/releases` 建 Release，再把 `dist/` 里的 `.mrpack` 作为附件上传（126 MB 走 `uploads.github.com`，几分钟）。

Token 权限：classic token 勾 `repo`；fine-grained token 给 `Contents: Read and write`。建在 <https://github.com/settings/tokens>。

不给 token 时脚本只打印发版链接，附件要自己在网页拖。

## 注意

- 脚本是 UTF-8 **带 BOM** 的。用别的编辑器改完若丢了 BOM，Windows PowerShell 5.1 会按 GBK 解析而报语法错。
- 改包只改 `config/`。`pack/` 是产物，手改会在下次导出时被覆盖。