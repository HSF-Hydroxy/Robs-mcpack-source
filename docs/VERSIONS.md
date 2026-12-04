# 版本历史

规则：加模组 / 加资源包 → 小版本 +1；删模组 / 改配置 / 修 bug → 补丁 +1。每次改动都打 tag。

| 版本 | 提交 | 内容 | 类型 |
|---|---|---|---|
| 1.0 | a35a269 | 初始导入（mrpack → mcman → packwiz） | — |
| 1.1 | 07aaa15 | 添加 clangor（模组 + 音效资源包） | 加 |
| 1.2 | e603e4b | 新增 11 个模组 + 2 个资源包（含 jamlib 依赖） | 加 |
| 1.2.1 | a50f5f8 | 移除 locomotion 模组 | 删 |
| 1.2.2 | afee214 | 补 yacl 依赖、jamlib 升到 2.0.0 | 修 |
| 1.3 | 4829ffa | Polaris1.5 资源包（只对农夫乐事 6 把刀生效） | 加 |
| 1.3.1 | 060efcb | entityculling 更新 1.12.2、新增 Polytone、移除 TB Textures | 删/改 |
| 1.3.2 | 91d4a44 | fabric-api 更新到 0.141.6 | 修 |
| 1.4 | 3098ed2 | Xaero 全家桶升级、新增 Distant Horizons 汉化包 | 加 |
| 1.4.1 | a734b07 | 移除 4 个服务端专用模组 | 删 |
| 1.5 | 8352166 | 新增 JEI 27.38.0.97 与 Crafting+ 26.2 | 加 |
| 1.5.1 | e61a599 | 移除 Open Parties and Claims | 删 |
| 1.5.2 | 7304252 | 移除 Visual Effects+ 资源包与 Polytone | 删 |
| 1.5.3 | 39f3e57 | 引入版本号规则（VERSION 文件 + 本文件） | 改 |
| 1.5.4 | — | 把 `/pack/` 加入 .gitignore 并从索引移除（产物不入库） | 改 |

> 1.5.3 之前的工具类提交（发版脚本、modlist 脚本）不涉及游戏内容，未单独占版本号。
> 从 1.5.3 起，任何提交都要打 tag。