# 整合包分发与安装运行步骤（Windows）

版本：1.23.4 · Minecraft 1.21.11 · Fabric Loader 0.19.5

## 一、生成安装包（在你自己的机器上做一次）

```powershell
cd D:\Robs-mcpack-source
.\scripts\build-mrpack.ps1 -Version 1.23.4 -Note "1.23.4 宠物图腾汉化"
```

产物：`D:\Robs-mcpack-source\dist\Hydroxy Integrated-1.23.4.mrpack`（约 135 MB）。

校验（可选，传完后在目标机对比）：

```powershell
Get-FileHash -LiteralPath ".\Hydroxy Integrated-1.23.4.mrpack" -Algorithm SHA256
```

## 二、把文件送到目标设备

任选一种：

1. 局域网共享：在自己的机器上 `\\你的电脑名\共享文件夹` 拖过去最快。
2. U 盘 / 移动硬盘：单个 .mrpack 文件即可，不用解压。
3. 网盘 / 直链：传完后目标机用浏览器或 `curl.exe -L -O <链接>` 下载。
4. 只给"服务器玩家"发：他们只要客户端包，用 `-ClientOnly` 重新生成一次即可（服务器端模组会被标成不支持）。

## 三、在目标设备导入

### Prism Launcher
1. 打开 Prism → 左上 `Add Instance` → `Import from file`。
2. 选中 `Hydroxy Integrated-1.23.4.mrpack` → 起名 → OK。
3. 首次启动前：`Edit` → `Settings` → `Java` 选 **Java 21**（Temurin 21 或 Microsoft 21）。
4. `Settings` → `Memory` 建议 **4096–6144 MB**（视机器内存）。

### Modrinth App
1. 左侧 `Instances` → 右上 `+` → `Import` → 选 .mrpack。
2. `Settings` 里把 Java 换成 21，内存拉到 4–6 GB。

### Quark / 其他启动器
- 支持 .mrpack 的启动器直接把文件拖进窗口即可导入。
- 不支持 mrpack 的（如 PCL2 老版本）：先用 Modrinth App 或 Prism 导入，再把生成的 `.minecraft` 目录作为"版本目录"指给 PCL2；或让目标机装一个 Prism 专门跑这个包。

## 四、进服

1. 启动实例 → 主菜单 `多人游戏` → `添加服务器`。
2. 地址填服主给的域名/IP 与端口（默认 25565）。
3. 如提示"需要安装模组"，说明服务端与客户端 jar 不一致：让服主把 `Survival/mods` 与客户端 `mods` 对齐。

## 五、之后每次更新

两条路，选一条即可：

- **发新包**（简单、离线友好）：改完 → `.\scripts\build-mrpack.ps1 -Version 1.23.5` → 把新 .mrpack 发给设备 → 重新导入（或直接覆盖同名实例）。
- **packwiz 自动更新**（省流量）：`.\scripts\export-packwiz.ps1` 生成 `pack\`，把 `pack\` 放到任意静态托管（GitHub Pages / 对象存储），目标机用一个 `packwiz-installer-bootstrap.jar` 启动参数指向 `pack.toml`，以后只下变化的文件。

## 六、排错速查

- 启动闪退：先看 `.minecraft\logs\latest.log` 最后 30 行，重点找 `Mixin`、`NoClassDefFoundError`、`requires` 版本号。
- 提示 Fabric Loader 版本不符：本包用 0.19.5。若某模组要求更高（如 0.20.x），需整体升级：`server.toml` 的 `loader`、`pack/pack.toml` 的 `[versions] fabric`、服务端 `start.sh` 的 `FABRIC_JAR` 与 launcher jar、客户端 version json 两处 `fabric-loader:x` 与 `libraries\net\fabricmc\fabric-loader\x\fabric-loader-x.jar`。
- 进服被踢：多为服务端缺客户端模组（或反之），按 `docs\modlist.md` 对齐。