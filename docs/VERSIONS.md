# 版本历史

规则：加模组 / 加资源包 → 小版本 +1；删模组 / 改配置 / 修 bug → 补丁 +1。每次改动都打 tag。

| 版本 | 提交 | 内容 | 类型 |
|---|---|---|---|
| 1.0 | 0734afb | 初始导入（mrpack → mcman → packwiz） | — |
| 1.1 | 68acee1 | 添加 clangor（模组 + 音效资源包） | 加 |
| 1.2 | 6ac2a63 | 新增 11 个模组 + 2 个资源包（含 jamlib 依赖） | 加 |
| 1.2.1 | f78647d | 移除 locomotion 模组 | 删 |
| 1.2.2 | 01cef3c | 补 yacl 依赖、jamlib 升到 2.0.0 | 修 |
| 1.3 | 2f9e896 | Polaris1.5 资源包（只对农夫乐事 6 把刀生效） | 加 |
| 1.3.1 | 1ea0231 | entityculling 更新 1.12.2、新增 Polytone、移除 TB Textures | 删/改 |
| 1.3.2 | 1d30f24 | fabric-api 更新到 0.141.6 | 修 |
| 1.4 | 450dcd8 | Xaero 全家桶升级、新增 Distant Horizons 汉化包 | 加 |
| 1.4.1 | d97eb53 | 移除 4 个服务端专用模组 | 删 |
| 1.5 | 91cd3d7 | 新增 JEI 27.38.0.97 与 Crafting+ 26.2 | 加 |
| 1.5.1 | 12d4aab | 移除 Open Parties and Claims | 删 |
| 1.5.2 | 305d38c | 移除 Visual Effects+ 资源包与 Polytone | 删 |
| 1.5.3 | e4328d5 | 引入版本号规则（VERSION 文件 + 本文件） | 改 |
| 1.5.4 | 90cb2e9 | 把 `/pack/` 加入 .gitignore 并从索引移除 | 改 |
| 1.5.5 | — | 改写历史，把 `pack/` 从所有提交中抹除 | 改 |
| 1.6 | — | 客户端补 krypton 0.2.10 与 spark 1.10.170；服务端 spark 升到 1.10.170 | 加 |
| 1.7 | — | 新增 Carry On 2.9.2、NewVisualKeybing 0.5.23 两个模组；新增 Fluid & Foolish 1.0.1、Enchant Icons 1.3 两个资源包 | 加 |
| 1.8 | — | 新增 Terralith 汉化 1.21.11 资源包（95 条生物群系中文名，pack_format 75） | 加 |
| 1.9 | — | 新增 biome-title 1.0.1-beta 模组（进入新生物群系显示标题，含中文）；移除失效的 Terralith Language Fix 1.1.1 资源包 | 加 |
| 1.10 | — | 新增「群系俏皮话 1.0」资源包（160 条副标题：原版 65 + Terralith 95）；biome-title 副标题切到 TIPS | 加 |
| 1.10.1 | — | biome-title 颜色改为 FROM_CONFIG，160 个群系各配主题色 | 改 |
| 1.11 | — | 新增「农夫乐事汉化修正 1.0」资源包（修 13 处错译 + 补 82 条缺失翻译，含樱花木橱柜） | 加 |
| 1.12 | — | 新增 RUtils 0.1.0（自建 Fabric 双端模组骨架，零 mixin，/rutils 命令） | 加 |
| 1.12.1 | — | modlist 规则补 rutils 分类（修脚本，不改内容） | 改 |
| 1.13 | — | 「群系俏皮话」改名 2.0 并整体换文案（160 条新词） | 加 |
| 1.14 | — | RUtils 0.2.0：12 树种 × 3 木材变体（树皮 / 去皮树皮 / 竖台阶）+ 3 台自动化机器（收割机 / 种植机 / 伐木机），箱子不变 | 加 |
| 1.15 | — | RUtils 0.3.0：移除上一版全部内容，改为 12 树种 × 3 个方块（箱子 / 梯子 / 书架），箱子沿用原版箱子实体 | 改 |

> 1.5.3 之前的工具类提交（发版脚本、modlist 脚本）不涉及游戏内容，未单独占版本号。
> 从 1.5.3 起，任何提交都要打 tag。
>
> 1.5.5 起提交哈希全部变化（历史改写），上表已同步为新哈希。
| 1.16 | — | 清理调试版本：移除 RUtils 0.3.0 与「樱花木家具」资源包（净零改动），保留 Carry On 去减速补丁、群系名称注释 2.0、biome title 每群系只弹一次；hsf-enchant 独立开发不入库 | 改 |
| 1.16.1 | — | 移除 craft-spawn-eggs（三端）；附魔相关模组盘点 | 删 |
| 1.16.2 | — | 删除 enchantix（实为旧版 JEI）；mineable-spawner 换成 GetSpawners（丝线镐挖下保留刷怪类型） | 换 |
| 1.16.3 | — | enchant-icons 改回罗马数字（v1.4）；新增 DNT 附魔汉化 1.0 | 改 |
| 1.16.4 | — | D&N 删除全部 34 个附魔（jar 打补丁为 -patched）；biome-title 改名 -patched；移除 DNT 汉化包 | 删 |
| 1.17 | acf9e01 | 新增 hsf-enchant 1.1.0（附魔 / 伤害 / 护甲 / 经验 / 铁砧重写），移除 TaxFreeLevels | 加 |
| 1.17.1 | 495cda4 | hsf-enchant 1.1.1（撤销弓弩吃锋利，弓弩只吃力量 / 穿透） | 修 |
| 1.17.2 | 1700237 | hsf-enchant 1.1.2（修复 mixins.json BOM 导致的启动崩溃） | 修 |
| 1.17.3 | 0c24807 | hsf-enchant 1.1.3（铁砧费用改用 @Inject + @Shadow levelCost，修复 clamp 目标注入失败） | 修 |
| 1.17.4 | 61e6c06 | 农夫乐事 6 把刀基础伤害对齐对应材质剑（knifeItem 0.5f → 3.0f） | 改 |
| 1.17.5 | 6e60fc6 | 农夫乐事刀不再能附魔横扫之刃（本体 sweeping 标签移除 knives） | 改 |
| 1.18 | — | 新增氕 Protium 丙寅·立春（附魔 / 伤害 / 护甲 / 铁砧重写 + 砂轮附魔书转移），移除 grind-enchantments | 加 |
| 1.18.1 | — | 移除 4 个旧版 hsf-enchant 残留 jar（1.1.0 ~ 1.1.3，与氕重复加载） | 删 |
| 1.18.2 | — | 氕 改名为 氕-甲子-春分（修 bug 走节气、加内容走干支的新版本规则） | 改 |
| 1.18.3 | — | 氕-甲子-清明：修复砂轮界面 mixin 用 @Shadow 读父类泛型字段（handler）在生产环境不匹配、导致客户端启动崩溃的问题 | 修 |
| 1.19 | — | punchy_moves 1.0.9b → 1.1；氕-甲子-谷雨：砂轮输入槽放行普通书（新增 GrindstoneInputSlotMixin） | 加 |
| 1.19.1 | — | 氕-甲子-立夏：为 D&N 剔除附魔后残留的 106 个 #nova_structures:* 附魔标签补空标签，修复结构战利品表解析失败 | 修 |
| 1.19.2 | — | 氕-甲子-小满：砂轮抄附魔后装备保留在白板状态（耐久不变），只消耗书 | 改 |
| 1.19.3 | — | 氕-甲子-芒种：砂轮抄附魔改为只耗 1 本书、装备留槽变白板（该版 jar 的 @Redirect 与 MixinExtras 冲突，启动失败，勿用） | 改 |
| 1.19.4 | — | 氕-甲子-芒种：把砂轮那处 @Redirect 改为 @WrapOperation，修复 1.19.3 启动崩溃 | 修 |
| 1.19.5 | — | 氕-甲子-夏至：砂轮抄附魔时书在左/右都只消耗 1 本，装备留槽剥成白板（修复书在右槽时整摞书被清空） | 修 |
| 1.19.6 | — | 移除 UniversalEnchants（改为并入氕）；氕-乙丑-立春：锋利/亡灵/节肢可用于斧、铁砧真正可叠保护/靴子/弓/弩/激流附魔，并删掉附魔台固定 1/2/3 级与清零原版保护两处超出规范的机制 | 改 |
| 1.20 | — | 新增 9 个模组（tradingpost、natureelytras、gouge、playerchargejump、world_alive、leavesbegone、liteminer、liteminer-extra-shapes、LiteminerConfig+）并补前置 amber 11.7.0 | 加 |
| 1.20.1 | — | 删除 Diggus Maximus Reborn 1.7.7（与 Liteminer 功能重复） | 改 |
| 1.21 | — | 新增 Bartering Station 21.11.0（猪灵交易站，自动以物易物） | 加 |
| 1.21.1 | — | 移除 LiteminerConfig+（0.4.1 dev 版未带 refmap，@Shadow 找不到 StaircaseDownWalker.addIfWithinLimit，客户端启动即崩） | 修 |
| 1.22 | — | 新增 DQ's Pet Totem 1.0.1（宠物不死图腾，三端） | 加 |
| 1.22.1 | — | 清理 D&T 数据包残留引用：删掉引用已移除 34 个附魔的 129 个 function/advancement 文件、修补 38 张战利品表（把失效的附魔标签换成随机附魔、剔除指向已删表的条目），启动日志 nova_structures 报错归零 | 修 |
| 1.23 | — | 三个模组收进 氘（Deuterium）甲子·立春：FarmersDelight 升级 3.6.16 并打回刀伤害 3.0 补丁（旧版 3.4.6、Pet Totem、Mo Glass 三个独立 jar 移除）、Mo Glass 1.12、DQ Pet Totem 1.0.1（新增简中）；punchy 内置动作包 + Polaris 刀包合并为「Punchy-Polaris 总包」，补 sword_idle 修“切刀后要左键一次才播检视” | 加 |
| 1.23.1 | — | punchy 内置默认包换成「Punchy 默认动作 + 北极星刀专用」总包（直接打进 punchy jar 的 resourcepacks/punchy，外部总包取消）；补 pack.mcmeta 的 min_format/max_format（1.21.11 缺失会被判定不兼容并自动停用，这是上次检视动画没修好的真正原因）；compat 改为 punchy 真实 schema（kind=SWORD、offX/rotX/pivotX、hand_in/hand_out 用 var_1），补 sword_idle | 修 |
| 1.23.2 | — | 氘 改为“真合并”：FarmersDelight 3.6.16 / Mo Glass 1.12 / DQ Pet Totem 1.0.1 的类与资源全部复制进 氘 甲子·雨水，注册命名空间统一改为 `deuterium`（物品、方块、配方、标签、战利品表、语言键全部换名）；跨模组引用同步改（氕 的煎锅/刀标签、clangor 音效层、farmingforblockheads 市场 15 个条目、rightclickharvest 方块黑名单、punchy 的北极星 compat）；氕 升 乙丑·雨水 | 改 |
| 1.23.3 | 47e1916 | 氘 甲子·惊蛰 / 氕 乙丑·惊蛰：撤回命名空间统一——FarmersDelight 与 Mo Glass 保留 `farmersdelight` / `mo_glass` 注册名（旧存档的方块与物品仍能识别），仅宠物图腾的物品改为 `deuterium`；protium、clangor、farmingforblockheads、rightclickharvest、punchy 里的 `deuterium:` 刀/煎锅引用全部改回 `farmersdelight:` | 修 |
| 1.23.4 | — | 宠物图腾全量汉化：物品名改为「宠物图腾」，四条提示（非主人 / 挂上图腾 / 已有图腾 / 触发生效）全部改为可翻译键并在 zh_cn 落中文；补 `modmenu.nameTranslation.deuterium` 让合并后配置页也能显示中文 | 修 |
| 1.23.5 | — | Fabric Loader 0.19.3 → **0.19.5**（为兼容要求 loader ≥ 0.19.5 的模组）：server.toml、packwiz 的 pack.toml `[versions] fabric`、服务端 /start.sh 的 FABRIC_JAR 与 /Survival 的 launcher jar、客户端 version json 两处依赖与 libraries 均已同步；本地以 0.19.5 起服验证 `Done (0.854s)` | 配置 |
| 1.24 | — | 新增 **MineVegas Casino 1.0.4**（21 点、轮盘、老虎机、鸭子德比、幸运转盘、弹珠台；用锭/钻石/绿宝石及其方块下注）。兼容性核查：模组 id `roulettecasino`、environment `*`，要求 Fabric Loader ≥ 0.19.5（已随 1.23.5 升级）、依赖 fabric-api、自带 `roulettecasino.classtweaker` 与两份 mixin、含 JEI 插件，自带 `casinodeco` / `casinosound` 两个命名空间并声明与同名旧模组互斥；服务端实测 `- roulettecasino 1.0.4` + `Done (0.757s)`。中文润色 27 处：三个界面标题上下行纠正（赌场/弹珠台、老虎/机、鸭子/赛跑）、数字间距与措辞、创造模式标签「MineVegas 赌场」与「赌场音效」、Jackpot 改「头奖」等 | 内容 |
| 1.24.1 | — | 修复 CarryOn 2.9.2 的 `CarryConfig$Common$Blacklist` 类损坏（早前用字节级字符串替换 `farmersdelight:*`→`deuterium:*`，长度不一致导致常量池错位，客户端初始化时 ASM 抛 IllegalArgumentException 直接崩）；换回 ASM 修补版（PickupHandler 补丁保留，黑名单类与原版一致） | 修 |
| 1.24.2 | — | ① 修复 Liteminer 3.5.0 的 `event/FoodExhaustion.class` 类损坏（与 1.24.1 的 CarryOn 同源问题：早前字节级改名留下坏 class，使用 HUD 时 ASM 抛异常闪退），已用原版 class 还原；② 北极星刀检视动画：去掉 6 把刀 compat 里的 `hand_in`/`hand_out`（`sword_in` 时长 6.76 秒，切刀后长时间处于“换装中”，检视被挡住，只有攻击能打断），改用 Punchy 默认换手动画 | 修 |
| 1.24.3 | — | 修复群系汉化漏翻：Terralith 的 11 个洞穴群系实际 id 是 `terralith:cave/xxx`，旧译名键写成扁平的 `terralith.xxx`，导致「虫蚀洞穴」等回落英文；两个资源包（Terralith 汉化 / 群系名称注释）各补 11 条带斜杠的规范键（biome-title 只把 `:` 换成 `.`，路径里的 `/` 原样保留） | 修复 |
| 1.25 | — | 新增「氚」Tritium（Liteminer 微调三件套：取消连锁挖矿的饱食度消耗、每格不再扣工具耐久、连锁挖到的掉落物自动进背包）；服务端 `liteminer-common.toml` 同步 `food_exhaustion_enabled=false` / `food_exhaustion=0.0` / `drop_mode=TOGETHER` | 内容 |
| 1.25.1 | — | 氚修正 `fabric.mod.json`：mixin 条目里的非法 `required` 字段（Loader 报 “invalid entries in mixin config entry”）改成纯字符串列表，`required:false` 留在 `tritium.mixins.json` 内；氚版本 甲子·立春 → 甲子·雨水 | 修复 |
| 1.25.2 | — | 取消独立模组「氚」，三处改动用 mixin 直接并进 `liteminer-fabric-3.5.0+1.21.11.jar`（`liteminer.patch.mixins.json` + `com/hh360/tritium/mixin/*`）：不耗饱食度、每格不扣耐久、掉落物直接进背包；三端 jar 一致（sha256 082E4796…D929） | 修复 |

| 1.26 | — | 汉化整合：新增总资源包 `汉化总包 1.0.zip`（74 个命名空间、12,395 键），吸收原 6 个纯语言包（Terralith 汉化、群系名称注释、xaero 地图汉化、农夫乐事汉化修正、Distant Horizons 汉化、Sodium 汉化）并从启用列表移除，启用包数 26 → 21，Sodium 包原先因 `supported_formats` 只到 61 被判不兼容（`incompatibleResourcePacks`）随之消失；新增 289 条人工译文（liteminer / waystones / jamlib / amber / respackopts / 书架检视 / SmoothBoot / Dynamic FPS / TrashSlot / WorldAlive / 苦力怕烟花 / 自然鞘翅 / 蓄力跳跃 / KleeSlabs / MoreCulling / 便捷生物破坏） | 资源包 |
| 1.26.1 | — | 汉化收尾：补齐 punchy(728)、punchy_moves(133)、Xaero 双地图(626+272)、Distant Horizons(441)、Sodium、结构名/杂项等 1,760 条缺口；74 个命名空间共 12,637 键，实测缺口 0（仅 IMBlocker 品牌名保留英文）；总包 284,962 B | 修复 |
| 1.26.2 | — | 刀的动作补回「切刀拔刀」：1.24.2 为解决检视不触发而删掉的 hand_in/hand_out 重新加上，但 sword_in（6.76s）压缩为 0.81s 的 sword_in_fast，拔刀明显变快不再长时间压住检视；hand_out 用内置 hand_out_sword | 修复 |
| 1.26.3 | — | 修氕减伤双重计算：爆炸/火焰/弹射物保护/摔落缓冲此前既走原版 EPF 又走氕的 20%/级，IV 级叠加只剩 4% 伤害；现在氕接管这四类附魔（原版 damage_protection 置空），只在对应伤害类型下按 20%/级结算，实测钻甲(19)箭击 1.14、再加弹射物保护 IV 为 0.23、爆炸/火焰不受弹射物保护影响 | 修复 |
| 1.26.4 | — | 刀拔刀动画改为按原速剪切：只保留 Polaris sword_in 的前 0.91 秒（sword_in_cut），不再等比加速（上一版压到 0.81s 破坏了缓动，观感像卡一下） | 修复 |
| 1.26.5 | 2026-12-13 | 修复（资源包/群系名） | 汉化总包 pack.mcmeta 之前被 1.21.11 判为不兼容、整包未加载：补 min_format/max_format 后重新启用；补 Terralith 全部 95 个群系的中文名（含 11 个洞穴群系的点号键）；biome_title 配置改为游戏内有效版本并纳入整合包默认设置 |
| 1.26.6 | 2026-12-13 | 修复（资源包） | 汉化总包 pack.mcmeta 补 supported_formats[15,97]（1.21.11 对 min_format<65 的包强制要求该字段，否则整包判损坏）；durabilitytooltip 与 New Visual Keybing 内置资源包同样补齐；options 清掉遗留的 incompatible 标记 |
| 1.26.7 | 2026-12-13 | 修复 | 资源包 pack.mcmeta 改为 pack_format 75 / min_format 75 / max_format 97 且不带 supported_formats（1.21.11 对 min>=65 的包禁止该字段）；durabilitytooltip 与 New Visual Keybing 内置包同步修复；刀 hand_in 改用 sword_idle，消除未攻击时持刀姿态异常 |
| 1.26.8 | 2026-12-13 | 调整（刀动画） | 新增 sword_in_settle（sword_in_cut 关键帧 + 1.0s 处落到 sword_idle 首帧，1.05s），hand_in 指向它：恢复拔刀挥动且收势到静止姿态 |
| 1.26.9 | 2026-12-13 | 修复（刀持刀姿态） | 6 把刀的 itemSpecific 补齐 armKind=SWORD、disable_sprint_lateral_tilt=true、disable_mining_animation=true（此前缺失导致手臂姿态退化、冲刺歪斜、挖掘动画与 mining 叠加） |
| 1.26.10 | 2026-12-13 | 调整（刀动画） | 6 把刀 hand_in 恢复为完整 sword_in（6.7593 s）；armKind/SWORD 标志位保持不变 |
| 1.26.11 | 2026-12-13 | 调整（刀动画） | punchy 字节码补丁：InspectStateMachine.tick 的 isEquipInProgress 判定改为常量 false，长拔刀（6.7593s）期间可随时检视；其余调用点未动 |
| 1.26.12 | 2026-12-13 | 修复（刀动画） | 撤销 punchy 字节码补丁（InspectStateMachine.class 还原官方版）；hand_in 改为 sword_in_cut（0.91s 纯动作段，去掉 5.8s 左臂空转）；保留 armKind/SWORD 标志位 |
| 1.26.13 | 2026-12-13 | 修复（刀动画） | hand_in 改回 sword_in_settle（0.91s 动作 + 1.05s 落到 sword_idle 首帧）：sword_in_cut 结尾悬在半途，会导致持刀姿态异常 |
| 1.26.16 | 2026-12-13 | 修复（刀持刀角度） | 去掉刀的 idle 覆盖（内置 SWORD 组本就没有 idle，我们自造的 sword_idle 拷贝导致拔刀后刀朝向怪）；hand_in 用 sword_in_cut 自然收尾，交给引擎默认待机姿态过渡 |
| 1.26.17 | 2026-12-18 | 修复（刀拔刀收尾） | punchy 内置 polaris.animation.json：sword_in_cut 的 itemgrip_right 旋转末键 0.6481 由简写 [-1080,0,0] 改为 {"pre":[-1080,0,0],"post":[0,0,0]}；V2 采样在动作点结束后到 0.91s 保持 post 值，显式 post 0° 让拔刀收尾保持正确朝向（拔刀挥动段不变）；仅客户端 jar，待游戏实测 |
| 1.26.18 | 2026-12-19 | 修复（刀动画收尾） | 针对 1.26.17 实测后用户新录像（拔刀收尾仍有很短的位移、空左臂会突然消失）：A. sword_in_cut 的 itemgrip_right.position 在 0.91s 末键补 [0,0,0]，让原常值 +1 偏移在拔刀中缓收，结束与零位重合；B. 新增仅六把刀映射的 loop idle `polaris_knife_idle`（0.5s、中性零姿态、timeline `dual_handed;use_keyframes_v2;`），让空左臂在拔刀后仍由动画渲染持续拥有。只改客户端 jar 内三个资源 JSON，无 class/字节码更改；根因与候选已静态核对并对照用户录像逐帧取证，待游戏实测（B 为实验性资源方案，若待机刀姿态异常先回退 B） |
| 1.26.19 | 2026-12-19 | 修复（疾跑拔刀收尾） | 用户实测确认 1.26.18 已解决非疾跑收尾微位移与空左臂消失；新反馈疾跑中拔完刀会卡一下。静态定位为拔刀播完后持刀手整套疾跑程序化姿态的混合权重被 back 收尾压低再恢复；draw13 仅资源改名：polaris.animation.json 的 sword_in_cut 改为 sword_in_cut_attack，六把刀的 hand_in 引用同步改名，使该 clip 命中引擎 attack-like 分支而在收尾保住疾跑权重。骨骼/时长/数值/音效与 class/mixin 均未改；属利用现有分类的可回退 workaround，未实机验证，待用户复测（若无改善或出现疾跑跳/腾空/格挡/切物品异常，回滚 1.26.18） |
| 1.26.20 | 2026-12-19 | 修复（左手动画与Xaero洞穴译名） | A. 仅客户端 punchy jar：`polaris_knife_idle` 去掉 `left_arm`、`itemgrip_left` 两条全零显式轨，保留右臂/右握把与 `dual_handed` 标记，让左手交还正常调校、交互动作不再被零姿态接管，同时保持空左手可见；只改一个资源 JSON，未改 class/mixin 或疾跑/攻击 clip。B. 汉化总包 Terralith 语言表给 11 个含 `/` 的洞穴群系 ID 增加同值斜杠别名（Xaero 直接用原始 path 拼键），点号主键 95→106 键；生成器 `fix_terralith_in_total.py` 已同步固化并隔离重建验证。两项均已完成静态/包结构核验，待用户重启游戏实测（疾跑拔刀卡顿是否改善仍未确认） |
| 1.26.21 | 2026-12-20 | 修复（副手动画、交互）与清理冗余模组 | A. 客户端 punchy：将 1.26.18 新增的 `polaris_knife_idle` 改为纯 `dual_handed` 所有权标记——删除 `right_arm`、`itemgrip_right` 的残余全零轨，`bones` 置空，timeline 由 `dual_handed;use_keyframes_v2;` 收紧为 `dual_handed;`（无轨的 v2 仍会抑制手臂调校），保留 0.5s 循环与空左手可见性；不改 class/mixin、hand_in/hand_out、attack 改名或六刀映射，目标为拔刀后待机/交互切换的副手闪动与乱动，属资源级候选，待用户实测。B. 移除 `fast-leaf-decay-fabric-1.0.0.jar`（id=fast-leaf-decay，服务端也加载、无其它模组依赖、无持久配置/独立资源）；活动模组 89→88，性能优化 17→16，modlist 两份同步更新；原包备份于构建目录 `dist\removed-mods`，游戏内既有 `.disabled` 副本随之清理；重导 packwiz |
| 1.26.22 | 2026-12-20 | 修复（氕砂轮转移附魔后装备失效） | 氕乙丑·春分热修（两端同步）：砂轮把附魔抄到普通书后改用 `EnchantmentHelper.apply(..., remove(e -> true))` 写回显式空的规范附魔组件，保留氕「全部抄入新书、来源留白板」语义，并归零旧 `REPAIR_COST`；不再裸删组件造成附魔台/铁砧永久拒绝。旧存档中带 `!minecraft:enchantments` 删除标记的普通装备在附魔台资格检查或铁砧产物计算时惰性补回显式空组件并归零费用（幂等、不误写正常白板，不找回已移除的魔咒）。同时把已处理短路移到书本判定前，修复普通书在左槽且只剩一本时可能清掉来源装备。隔离 Fabric 1.21.11 专用开发服：原版基线复现附魔台三档全零、点不动，铁砧输出空气；候选真实加载 60/60，四项书布局实际取书后均可再次在附魔台/铁砧附魔，旧损坏装备经两条入口恢复，带诅咒仍全部转移。候选 jar sha256 `c417779e8fdf93088707fce49f74fc9871e6cd05ca2981b7f6ccc140cbc51613`；正式整合包游戏内验收待用户实测 |
| 1.26.23 | 2026-12-20 | 修复（氕砂轮/铁砧/整模组附魔与战斗收口） | 氕乙丑·春分（两端同步，R2-fixed）：A. 砂轮只保留「普通书+有效附魔来源」自定义抄书，双普通书/异类/白板改走原版不复制不吞书；取消点击 HEAD 预扣，只在服务端真实交付 onTakeItem 时恰扣一次，余额不足交付前回滚，创造免费；自定义收费路径 getExperience 返回 0 不产返利球，原版去魔经验球路径保留；1.26.22 显式空附魔组件和旧 `!minecraft:enchantments` 惰性修复保留。B. 删除 AnvilScreenHandlerMixin 及其注册，恢复原版铁砧成本、累积惩罚、39 级上限和 0 费不可取规则。C. 锋利只走既有主手攻击伤害属性 +等级（撤掉 R2 第一版额外通道）；Smite/Bane 仅由共享 ProtiumCombat.affinityDamage 按标签乘 1+等级×20%，PlayerEntity 预测与 ServerPlayerEntity 权威端同源；额外火焰/爆炸/弹射物/摔落保护层对非正伤害及 BYPASSES_EFFECTS/BYPASSES_ENCHANTMENTS 原样放行；农夫乐事煎锅 getBonusAttackDamage 委托原版 MaceItem（含密度/下落），并消除 Item mixin 静态缓存 Items.MACE 造成的启动循环。验证：隔离 Fabric 1.21.11 专用开发服真实 ScreenHandler.onSlotClick/ServerWorld/经验球实体，行为73+战斗34+保护22+旧真事务重放60=189/189；真原版铁砧基线6/6一致；原R2启动崩溃版与首版均未交付。最终jar 67,351B sha256 `0196c83de342a37a45d374ffff406b7d751d62b8840408a645212f7baa6e465e`；非图形客户端/网络延迟/并发压测，待用户游戏内复测 |
| 1.26.24 | 2026-12-25 | 修复（氕保护逐件分摊、liteminer 3.5.0 拾取补丁） | A. 氕乙丑·春分保护逐件分摊：爆炸、弹射物、火焰对应附魔每件 I-IV 仅分摊 5/10/15/20%，四件同系合计 20/40/60/80%；每一伤害类型只取最高的对应附魔，单件等级超过 IV 时封顶 20%；普通保护、摔落保护及原有总减伤逻辑保留。候选 jar 67,700 B，SHA-256 `acbf337de257fc82bbcb6a8c1b64370ff71a1986084454a97965a55117d97d65`；隔离逻辑服 327/327 实测通过。B. liteminer 3.5.0 内嵌补丁（沿用正式文件名）：根因是旧版 `dropLoot` 的 TAIL 只处理额外格，本体原版掉落较晚、单格路径不走 `dropLoot`；改为在操作起点记账，正确保留 `origin`，优先处理后的附带遗留不会误拾，本体与连锁新产物直接进入背包，满包落地且不吞不复制，耐久仍只扣一次，关闭开关不改变行为；旧有的饱食与额外耐久取消保留。候选 SHA-256 `86c8b1a4ac0250d353776baf433720f1679bd5d6fe6ebed249f2c59af730c679`，198,237 B；隔离专用服加载真实 mods、以假玩家（FakePlayer）执行六组回归通过（隔离 FakePlayer 专用服验证，非图形客户端或正式服实测，不等同游戏内已验收）。两项候选同步四端，重新导出 packwiz 210 条全部通过。 |
| 1.26.25 | 2026-12-25 | 变更（Deuterium 全量改名与汉化总包重构） | 将原氘-甲子-春分.jar（3,803,153 B）与 minevegas-casino-fabric-1.21.11-1.0.4.jar（26,177,379 B）合并成唯一 Deuterium.jar（29,937,386 B，SHA-256 33a0ee4efaad700ddfffbc48f2c86e1a751a02bfcd6ff17afa872be890ac00ee；id=deuterium、name=Deuterium、version=甲子-春分、environment=*、fabricloader>=0.19.0），旧 casino jar 不再交付。汉化总包 1.0.zip 换为 287,891 B / SHA-256 68d5d36d1db79a4e1bb76e681effb6bde571f5102813f9f36cbe33823f9331d6：清旧赌场三资源命名空间与旧展示名覆盖，迁移 deuterium 表至 569 键；72 命名空间、12,843 键，其他 71 个命名空间原始字节不变。注意：这是全 ID 改名，旧赌场/宠物相关持久化组件 NBT 与旧物品引用未实施 DataFixer/迁移，旧档可能丢组件或物品，建议先备份且最好新开档。静态 ZIP/CRC/条目校验、最终副本哈希核对与隔离 Fabric 1.21.11 服务端启动及注册探针通过；非图形客户端/正式服实测，游戏内行为待验证。 |
| 1.27 | 2026-12-25 | 变更（新增 Physics Mod、Simple Blood；更新 Sodium、Iris） | Sodium 0.8.2→0.8.15（1,915,377 B，SHA-256 `ebacdddfc49336bfceea2ce09b8993a4d35708b0d3a1acd409d2fc2d44070026`）；Iris 1.10.4→1.10.8（2,807,718 B，SHA-256 `5b6b5124c74407ffe4945f8da61491731cbf697f0bba4b14257e0ff977dac087`）；新增 Physics Mod 3.1.41（59,191,388 B，SHA-256 `4afcea5a3dbc3031f9d595a703201a940f4b458eeb901d43c79659863d757332`，jar 声明 environment=*）与 Simple Blood 1.4.0+1.21.11（1,350,440 B，SHA-256 `21bccd8f0f298842a9840e26b4a6afa058c7d673bd5bb0eb9745f76dbb8aa42a`，environment=client）；两件官方项目均为 client_required/server_unsupported，只装本机客户端。据本单 intake 隔离证据，Physics Mod 声明与 Sodium<0.8.7 不兼容，仅升级 Sodium 会与旧 Iris 冲突，故采用最小必要配套 Sodium 0.8.15+Iris 1.10.8；Sodium Extra 最新 0.9.6 要求 Loader>=0.20.1，本版不升级 Loader 而保留 0.8.3；Reese's Sodium Options 2.0.2 的声明 >=0.8.1 与新版兼容，但未做图形二进制实机测试，保留并披露兼容性风险。intake 控制组、原始+两件、升级组合隔离专用服均 exit0；升级组 Done 1.084s、0 ERROR/FATAL（仅既有 spark 停服延迟），无图形客户端实机测试；以上为 intake 证据而非本 ops 实测，本 ops 未启动或重启 JVM。两新增件为 ARR，原件仅安装到本机客户端；仓库与 packwiz 导出仅含官方 Modrinth CDN URL/SHA-512 的元数据（mode=url、side=client、metafile=true），不含两 ARR jar。隔离 localhost 官方原件字节镜像上，标准 packwiz-installer v0.5.14（bootstrap 禁止自更新）对两件均下载、校验并落盘成功；真实官方 CDN 仅 Simple Blood 单件实测成功，Physics 那次未完成（非两件官方 CDN 全链路实测）。repo/客户端八份新文件回读 SHA-256 均与验证过的原件一致，zip CRC/元数据静态检查通过，增强导出 211 条全部通过；服务端磁盘保持基线。 |
| 1.27.1 | 2026-12-25 | 优化群系副标题文案为七字恐怖幽默诗句 | 本次游戏内容仅更新资源包，不升级任何 mod：`config/resourcepacks/汉化总包 1.0.zip` 由 287,891 B / SHA-256 `68d5d36d1db79a4e1bb76e681effb6bde571f5102813f9f36cbe33823f9331d6` 替换为 287,692 B / `53c7689d542c4238f1c6dcf73a45ec0aadde3ce1515b268b5376a12125577a68`；归档内仅 `assets/biome-title/lang/zh_cn.json` 一个成员改动（解压后 12,616→12,067 B），其余 72 个成员逐字节不变，群系显示名未动。`biome-title` 共 171 个 tips 全部由旧副标题换为七字恐怖幽默诗句：65 条原版（vanilla-a 33 + vanilla-b 32）+ 106 条 Terralith（标准键 terralith-a 47 + terralith-b 48，另含 11 个洞穴点号/斜线同值别名）；160 条唯一新文案互异，每条恰为 7 个汉字。候选静态与归档验证 PASS（23/23：ZIP CRC、73 成员逐字节比对、JSON 键序与 171 键映射均通过）；未做图形实机验证，实际显示效果待用户在游戏内按 F3+T 或重载资源包后反馈。 |
| 1.27.2 | 2026-12-25 | 优化（群系副标题，按用户指定稿） | 本次仅更新资源包副标题文案，不升级任何 mod：`config/resourcepacks/汉化总包 1.0.zip` 由 287,692 B / SHA-256 `53c7689d542c4238f1c6dcf73a45ec0aadde3ce1515b268b5376a12125577a68` 替换为 287,587 B / `9e48347e0db4bb9e94fdc0fa7fcbafbbbaf7665fcf2fe4343ef41e85b7d826a4`。归档 73 个成员中仅 `assets/biome-title/lang/zh_cn.json` 改动（解压后与旧版同为 12,067 B，按用户稿写入），其余 72 个成员逐字节不变，群系显示名未动，模组 jar 与其他配置未改。`biome-title` 共 171 个 tips（65 条原版 + 106 条 Terralith，含 11 个洞穴点号/斜线同值别名）逐键对齐用户指定稿：160 条直接条目为互异的七字诗句，11 个别名与主键同值；相较 1.27.1 改动 168 条、保留 3 条用户指定原句。候选静态/归档校验及发布后独立校验通过（ZIP CRC、逐成员字节、171 键映射）；未做启动游戏或图形实机验证，实际显示效果待用户重载资源包或按 F3+T 后验证。 |

> 更正注（2026-12-26）：修正版本标注，原误标 1.26.26/1.26.27/1.26.28 依次更正为 1.27/1.27.1/1.27.2，对应发布内容/资产未变。
