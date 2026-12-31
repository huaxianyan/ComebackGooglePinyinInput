# 长期决策

只记稳定结论，被推翻时才改。当轮过程与试错放在同目录的日期文件里。

需要指向内网地址、服务器路径、设备信息或凭据位置时，只写「见本地 `AGENTS.md`」，把具体值留在那个不入库的文件里。

## 仓库定位

- 仓库：`https://github.com/huaxianyan/ComebackGooglePinyinInput`。
- 正式包名：`com.google.android.inputmethod.pinyin.compat`。
- 版本与 SDK 参数以 `version.properties` 为准，正式标签只对应正式版本，内部迭代不创建标签或 Release。后续开发从最新 `master` 创建分支，不能把旧实验基线当作当前基线。
- 版本号分正式与内部迭代：正式版为 `X.Y.Z`，只有发布准备和 `vX.Y.Z` 标签使用；内部迭代以最近正式版为基准写成 `X.Y.Z.N`（`N` 从 1 递增）。每个周期开始时 `VERSION_CODE` 升至高于上一正式版，内部迭代与最终正式发布共用该值；正式发布时改为下一正式版本并去掉 `.N`。
- 用户未明确说「正式构建」或「发布」时，所有构建都是非正式测试构建：不发布、不覆盖正式包，也不升正式版本号。内部迭代按既定规则更新 `.N` 后缀。
- 用户要求正式发布且未指定正式版本号时，默认下一正式版本的小版本号（第三位）加 1；重要或正式功能需要升中版本号（第二位）时由用户说明；大版本号只在用户要求时更新。
- 正式签名身份必须保持不变。私钥、口令和其他签名材料只保存在仓库外或 GitHub Actions Secrets 中。
- 默认不修改原生输入、候选、学习权重、词典格式、手写、主题、分页和触摸语义，以修复已定位缺陷为默认立场。
- 应用语言支持英文、简体中文、台湾繁体、香港繁体四种；面板文案在输入法服务内按应用语言覆盖解析，不能只依赖 Service 的默认 Resources。

## Issue 反馈与提交引用

- 涉及 issue 反馈的修复或功能更新，commit 信息必须引用对应 issue 编号，例如 `Refs #18` 或 `(#18)`。不要使用 `Fixes` 等会自动关闭 issue 的关键字，除非用户明确要求关闭。
- 对应正式 Release 的 `docs/releases/v$VERSION_NAME.md` 与 `CHANGELOG.md` 条目必须在条目末尾以括号形式标注 `（Issue #N）`，不写「详见」式链接或句内说明。没有对应 issue 的纯内部改动不强行附加编号。
- 同一 issue 可在多个相关条目重复标注；与 issue 无关的顺手改动不标注 issue 编号。
- 2026-12-25 用户明确要求提交与发布引用规则，2026-12-26 明确括号标注格式。

## 助手私有目录与交接

- 助手私有目录（`.workbuddy/`、`.workbuddy-ai/`、`.pi/`、`.claude/`、`.cursor/`）一律排除在 Git 之外，只放临时草稿。
- 进度与交接记录写在仓库的 `docs/handoff/` 下，跟代码一起提交。换任何工具都能读到，不为某个软件做特化。
- 本机的路径、凭据位置和设备信息不写进入库文档，只写在本地 `AGENTS.md`，该文件经 `.git/info/exclude` 忽略。

## 原生与构建路线

- 不采用逐函数重写原生库的路线：闭源二进制的反汇编抄成 C++ 不是可维护源码，且属于 Google 代码的衍生作品。
- 保留原版 `lib/*.so` 黑箱，Java／Android 层维持正常源码，原生层缺陷只在 Java 侧规避。
- 原生库的 16 KiB 兼容靠构建期 ELF 重写与静态审计维持，这是保留黑箱的代价，也是当前唯一可用手段。
- 后续构建方向是摆脱 apktool 工具链，方案未定前不落实现。

## 维护模式

长期按「存量 smali 补丁 + 新功能独立源码」维护。**Java 层源码重写（把原始 dex 整体还原成
可编译源码）的路线已彻底放弃**，与原生库重写一并归档，不再作为备选方案重新评估。

- 存量：原始类是闭源 dex，对它的修改继续用 smali 补丁（`patches/smali/` 与脚本原地改），
  这是当前唯一可精确复核的方式。
- 增量：新功能以独立 Java／Kotlin 源码实现（`patches/java/`、`modern-settings`），
  通过与原生交互的 Compat 类接入，不写新 smali。
- 接触原生类时优先「极小钩子 + Compat 类」，避免大段 smali 改动。
- 判据：单轮修复如需改动 200 行以上 smali，才考虑对涉及的那个类做局部 Java 化
  （反编译单类、编译进 `classes2`、由 Compat 类接管），局部、可控、可回退。

全量 0-smali 的评估结论（2026-11-04，原始 APK 实测）：自有类 626 个
（590 个可读长名、216 个内部类）、第三方类 2292 个（Support Library 与 GMS 为主）、
自有类 smali 26,527 行，我们新增 262 个类、修改 60 个原生类共 1,429 行。
按此估算需 6～8 周全职，而收益受「默认不改原生语义」的规则限制，且法律姿态不变，
故不采用。

## 分支策略

- 开发从当前 `master` 创建分支。一组工作一个分支，验收阶段相互独立，不为了方便混进同一版本。
- 验收通过后及时合并到 `master`，并清理已完整合入的本地与远端分支引用。开发中和未完成验收的工作保留。
- 不因分支整理擅自 rebase 开发分支、改写其他 worktree、创建版本标签或发布 Release。
- 被暂停但计划恢复的分支保留历史，不删除。不再使用的失败实验，用户已允许只合并历史并清理分支引用，不恢复失败代码。

## 已决定不改的行为

- 英文键盘上符号后第一次退格只退出建议、删成对符号要按两次，判定为原版 Google 拼音输入法既有行为，**不改代码**。
- 理由：消除它要么收窄喂给原生解码器的 `symbols_word_separators`（连带改自动空格、自动大写、句末判定），要么改解码器退格判据 `adw.a(JLchw;)Z`，都超出「修复已定位缺陷」的范围。
- 处理方式：不做界面文案提示（避免误导成补全功能带来的问题），只在 Release 页面写明这一既有行为与保留理由，由用户自行判断是否开启补全。
- 一次性说明写在 `docs/releases/v2.1.3.md` 的「已知行为说明」小节，作为该版本的额外说明，不进入标准发布流程模板，也不进 `CHANGELOG.md`。

## 动态配色主题

- 方向已定：**目标为真动态配色（Material You），按系统能力降级**——只有 `API >= 31` 的设备启用动态槽，其余版本完全走现有三槽逻辑（零改动零风险）。
- 降级判据单一且明确：`Build.VERSION.SDK_INT >= 31`。
- 系统动态色资源**必须按资源名取，不能硬编码 id**。真机实测（Pixel 10 Pro / Android 16）证明：android.jar 是编译期符号表，真机 framework 资源 id 运行时分配，两者不等同（`0x01060037` 真机不存在，真机 accent1 起于 `0x010603ba`）。先前基于 android.jar 的「id 跨版本稳定可硬编码」结论**已被真机推翻**。
- 系统动态色资源在 Android 16 上按深浅色拆分为独立 id（`system_accent1_100_dark` / `_light`），正好对应浅色槽/深色槽设计，取色不依赖 `uiMode`。
- **不需要移植 Material Color Utilities**：系统已算好完整语义色（`system_primary_light`、`system_surface_container_dark` 等），实测应用进程内 `getIdentifier` + `getColor` 全部可读（18/18 语义色、色阶色全命中）。
- 主题包可在运行期用代码构造（`baj` 写入器），经 `files:` 前缀通路（原版既有）加载，写入与读取的 zip 条目名完全一致。
- 架构上新增 `SLOT_DYNAMIC` 作为第四槽，接进现有 `SystemAutoThemeCompat` 机制。
- 原生键盘 Java 补丁沿用平台取色 API，使用 `getResources().getColor(int, Theme)`。这一边界不适用于独立构建的 Compose 设置宿主，后者使用官方 AndroidX 运行时。
- 三项真机实测**全部通过**：实测①（运行期读系统色，40/40 命中）、实测②（自造主题包可渲染，键盘区 96.6% 探针色）、实测③（系统色→主题包→渲染全链路，`color_base` 精确等于 `system_surface_light`）。详见 [实测①](../dynamic-color-device-test-1.md)、[实测②③](../dynamic-color-device-test-2.md)。
- **主题生效键是 `additional_keyboard_theme`，不是 `keyboard_theme`**（实测②结论）。`baq.a(Context)` 中 `additional_keyboard_theme` 非空即短路，`keyboard_theme` 被完全忽略；且只写 `keyboard_theme` 时 `gc.b()` 校验必然失败（值无 `assets:`/`files:`/`system:` 前缀）而退回内置主题。**自定义主题只能通过 `additional_keyboard_theme` 注入，值必须以三种前缀之一开头。**
- **`ThemePackageMetadata` 字段映射已纠正**：`field1`=int 版本（可省略）、`field2`=**repeated string 主 style_sheet 文件名列表**、`field3`=嵌套消息含 border 文件列表。此前把 `field2` 当主题名、`field3` 当单文件列表是错的，会导致 `bbl.a(File)Z` 校验失败。**最稳做法：照抄某个内置主题 metadata 的原始字节。**
- **系统色 → 键盘槽映射已跑通**（实测③，20 槽）：`color_base←system_surface_light`、`color_header←system_surface_container_light`、`color_label←system_on_surface_light`、`color_icon←system_on_surface_variant_light`、`color_state_action←system_primary_light`、`color_state_action_pressed←system_primary_container_light`、`color_popup_background←system_surface_container_high_light`、`color_keyboard_separator←system_outline_variant_light`。完整表见 [实测②③](../dynamic-color-device-test-2.md)。
- 实测②证据：`additional_keyboard_theme=files:user_theme_000000000000001_00.zip`，键盘区 **96.6% 像素为 `#FF00FF`**（`work/dynamic-color-probe/shots/probe_v3_additional.png`）；仅改该单键亦生效。
- 远程设备接入必须用 server 模式：`ADB_SERVER_SOCKET=tcp:<ip>:15037` 或 `adb -H <ip> -P <port>`。**`adb connect <ip>:15037` 会永远 `offline`**（语义错配：转发器暴露的是整个 ADB server，不是一台设备）。
- **实测载体必须干净**：首轮实测②用的是 2.2.0 失败产物（`pairauto` 包），结论作废。2.2.0 是「System Auto 主题」方向的失败尝试，不在 git / CHANGELOG / 任何记录中，功能已定性**暂不做**，其产物与设备包已清理。
- `SystemAutoThemeCompat.debugLog` **仅在 `ApplicationInfo.flags & 0x2`（FLAG_DEBUGGABLE）时输出**。release-like 包无 `SystemAutoTheme` 日志属正常，**不能据此判定该类未被调用**——调用链已确认：`PinyinIME` → `Labp` → `GoogleInputMethodService.onCreate()` → `applyOnCreate`。
- 已有的「跟随系统深浅色」是 `SystemAutoThemeCompat` **三槽模型**（`followThemeEnabled + light + dark + fixed`），commit `f3b264c`，**自 2.0.1 起在正式版中**。动态配色是**在此模型上加第四槽 `SLOT_DYNAMIC`**，不是从零开始。
- 因系统语义色现成可用，**颜色推导算法这一最大工作量项被移除**，动态配色难度由「高」下调；剩余工作集中在「系统色 → 键盘色槽」映射表。详见 [动态配色实测②③](../dynamic-color-device-test-2.md)。

## 设置信息架构

- 2026-12-16 用户定稿：原版设置框架保留原版已有对象的扩展项（成对标点、英文复古 9 键、简繁切换按钮、主题与动态配色、词典健康与 Rime 同步、关于里的仓库链接）；项目新增的独立功能集中到新的顶层大类「增强功能」，首页顺序为 输入设置 → 键盘 → 增强功能 → 词典与备份 → 其他。
- 「增强功能」包含剪贴板、悬浮键盘（独立设置页）、快捷工具栏和内联自动填充；设置备份与恢复暂时继续放「其他」，并更新「其他」摘要列出设置备份。
- 快捷工具栏（键盘左上角箭头打开）里出现的功能，其设置页提供「快捷工具栏设置」跳转行；跳转使用入栈路由，返回键回到跳转前的页面。覆盖主题、单手模式所在的外观与布局页、悬浮键盘页、剪贴板页。简繁开关与悬浮模式编辑入口不在范围；文字编辑没有设置页，「设置」入口本身不加。

## 置顶快捷入口

- 置顶快捷入口栏属于整个键盘的通用逻辑，覆盖中文、英文、手写等 prime 表头，最多置顶 2 个。简繁切换入口遵守原版可用范围，只在原本提供简繁切换按钮的中文表头显示，未置顶时快捷工具栏入口也只在中文键盘出现；简繁切换移入快捷工具栏入口目录并默认置顶，旧简繁显示开关关闭状态迁移为未置顶且关闭。
- 置顶项按快捷工具栏列表顺序从右往左排列，列表靠前优先级更高。各入口先按自身功能条件判断可见性，被条件隐藏的项不留空位。
- 置顶与快捷工具栏开关互斥。快捷工具栏最多 4 个、至少 1 个的限制不变；已置顶 2 个时其他图钉置灰。
- 尝试置顶第二个入口时弹确认框，提示悬浮键盘宽度不足时编辑入口会临时替换排在后面的置顶项，关闭悬浮键盘或宽度足够后恢复。
- 不做设备能力预检，也不按系统显示大小限制置顶数量；是否替换只由表头实际布局宽度决定。详见 [置顶快捷入口设计](../research/pinned-quick-bar-design.md)。

## 剪贴板历史

- 图片条目暂不支持；以后要做时单独说明。
- 清空历史不弹成功提示，条目消失和空状态就是确认结果（2026-12-16 用户决定）。
- 历史正文限制为单条 4096 字符、合计 65536 字符；超长截断，超出总预算从最旧未固定条目淘汰，固定条目不受容量和预算淘汰。

## 输入法切换设置入口

- 2026-10-22，针对 Issue #11，维护者明确决定「切换到其他输入法」始终显示且可开关，不以其他输入法的数量、品牌、子类型或当前语言键状态限制配置。
- 此决定取代该设置项此前继承的可见性与依赖限制。保留 `switch_to_other_imes` 的 Boolean 类型、未设置时默认 `true`、已保存的值和键盘切换行为，不迁移用户数据。
- 语言切换键与表情键自身的显示和依赖规则保持不变。修复在正式主线的独立分支验收，不修改暂停的原生研究分支。

## 悬浮键盘

- 悬浮键盘与原生单手模式**完全互斥**，开一种就取消另一种。2026-11-24 用户实测两边各自算宽度和位置，
  叠加后键盘形状直接错乱，决定不做兼容，直接互斥。
- 编辑状态与键盘本体一样用**直角**，不做圆角。2026-11-24 用户明确要求：键盘就是直角的，编辑态也应该是直角。
- 编辑态的强调色**跟随当前键盘主题**，不能写死。用户会换主题，写死一个颜色就会和键盘本体打架。
- 进入编辑态的入口是胶囊上双击、第二下按住，不用常驻的四角把手：常驻会和按键抢触摸。
- 待机时自动透明是**独立偏好**，不随悬浮开关变化。关掉悬浮再打开，用户上次的选择还在，
  只是不生效；界面上也只在悬浮关着时把这行置灰，不清值。
- 横屏卡片宽度取竖屏屏宽（显示器短边），高度由键盘自身测量。曾用持久化的宽高比换算宽度，
  比例测于当时的布局，密码框多一排数字键就会把它写坏，横屏宽度随输入过的字段变化。2026-12-12。
- 悬浮键盘生效时，工具栏里的单手快捷按钮直接隐藏。两个模式互斥，但快捷按钮绕过了设置页，
  留着它就能在卡片里把单手模式点起来，又回到两边抢 insets 的状态。
- 内联填充条在编辑态（拖动、缩放）**直接隐藏**，不参与卡片几何的实时适配；退出编辑后恢复，
  并按当前卡片重新居中。2026-12-02 用户决定：缩放过程中让填充条跟着变形做不到，隐藏比错位好。
- 填充条的像素尺寸只在创建时确定，`InlineSuggestion.inflate()` 只能调用一次，系统也不提供重建入口。
  因此缩放确认后的尺寸更新**等下一次响应**，不为此重启输入会话、不引入反射。用户接受这段滞后：
  停在 autofill 响应的输入框上调卡片大小本来就是窄场景。取证过程见
  [2026-12-02 交接](./2026-12-02-floating-inline-edit.md)。

## 开发与测试包名

- **开发与真机测试一律使用非正式包名**，验收后卸载测试包。绝不把调试产物装成正式 ID `com.google.android.inputmethod.pinyin.compat`。
- 测试包按当轮任务选择隔离 ID，版本和签名从当轮产物核对，不沿用历史测试包快照。审计签名位置见本地 `AGENTS.md`。
- 构建入口是 `scripts/build.ps1`，传 `-ApplicationId <隔离包名>`；需 `run-as` / JDWP 时加 `-Debuggable`，`apply_patches.py` 会拒绝让正式 ID 变 debuggable。
- **本地构建版本号会漂**：`build.ps1` 不读 `version.properties`，`apply_patches.py` 默认版本与之一致性靠人传参。正式发布的版本一致性由 GitHub Actions（`build-release.yml` 校验 tag 与 `version.properties` 相符）保证，本地构建只适合做测试包。

## 词典压缩与后台保存

- 2026-12-23 用户接受大型未压缩词典首次后台压缩的耗时（10 万条普通后台线程约 64 秒，AsyncTask 后台优先级约 176.6 秒），按低频操作处理，不为此继续优化压缩调度。后续仅在用户反馈卡顿、耗电或发热时另开分支研究。
- 2026-12-24 备份导出校验与导入共用 `DictionaryBackupText.readLimited()` 与 64 MiB 上限，条目计数共用 `parseWithCounts()`，不维护独立解析器。
- 2026-12-24 压缩事件先于词典 `persist()` 落盘；`persist()` 失败时撤销新事件并恢复之前未确认的 `SYNC` 或 `BACKUP` 事件，避免旧保护被解除。
- 2026-12-24 `ERROR_COMPACTION_REVIEW` 视为需要人工处理的暂停状态：手动或自动路径命中时关闭自动同步并取消周期任务，处理成功后重新允许开启。
- 2026-12-24 静态审计对无法覆盖的 `DT_RELR` 与 `DT_ANDROID_REL*` 打包重定位 fail-closed，并镜像 QPR2 的 `p_align` 过滤规则。

## Rime 同步恢复

- 2026-12-25 `phase=PLANNED` 且 `nativeFailureRepeated` 时，允许用户备份后在明确确认后「重新建立同步状态」；首次原生失败只提供手动重试，自动同步不放行停滞恢复。
- 2026-12-25 重建同步状态在单个写事务内清除 `baseline`、`staged_baseline`、`pending_operation` 和原生失败字段，保留 `generation` 单调递增；先同步写入关闭自动同步的偏好，再执行状态库事务。重建不修改 Google 词库与 Rime 文件，也不清除压缩复核事件。
- 2026-12-25 手动预览确认后的执行路径与手动同步一致允许恢复；自动同步继续拒绝原生失败导致的停滞状态。重置确认文案须说明会关闭自动同步，后续同步删除词条仍会先请求确认。
- 2026-12-25 原生同步删除一律使用 `DictionaryAccessor.remove(Entry)` 写入零权重原位墓碑，不再清空后重建整库。原生 `insertOrUpdate()` 会拒绝墓碑和历史旧编码，重建会在任何存在墓碑的词库上失败；容量与持久化复核统一按「原有全部原生记录 + 新增数 - 复活墓碑数」投影。
- 2026-12-25 拒绝项兼容性探测使用独立探针副本；主副本先关闭，探测完成后重开并重新取快照与计划，不再通过重建恢复原词典。

## 原生库与 16 KiB 页

- 2026-12-24 合并 `experiment/qpr2-relro`（合并提交 `594e0071`），采用 RELRO 覆盖扩展与 HMM 前缀移位，已删除实验分支。16 KiB x86_64 转译模拟器与 4 KiB 真机验收通过，真实 16 KiB ARM64 硬件复测留待后续；下一版发布另行授权。

## 双拼布局

- 2026-12-25，Issue #18 报告者请求十四键 / 触宝 T+ 双字母键盘并获得独立授权，本期覆盖全拼与全部六套双拼方案（小鹤、自然码、微软、智能 ABC、加加、紫光），不包含笔画布局。功能最初命名为「双拼布局」，2026-12-26 已按下方命名规范停用该对外名称；`TPlus` / `tplus` 保留为内部实现代号、资源名前缀与脚本名，不改变既有资源 ID、门禁路径和包名。
- 2026-12-26 用户决定统一中文软键盘模式命名：三种模式分别定义为「9 键（九宫格）」、「14 键」和「26 键（全键盘）」，其中 9 键可称九宫格、26 键可称全键盘；英文界面使用 `Pinyin 9-key (grid)`、`Pinyin 14-key`、`Pinyin 26-key (full keyboard)`。内部代号和资源 ID 不变。
- T+ 作为 `framework_chinese_soft` 的第五种中文键盘接入，复用原生 `pinyin_scheme` 偏好与六套双拼词典；微软与紫光方案在 `SHUANGPIN_MS_ZIGUANG` 状态下通过 Shift 位置输入分号。不新增设置项，不改原生输入、词典、学习权重、主题与压缩策略。
- 键位与接线按公开的 York University 2013 研究 Figure 4 及现有 Google T9 解码接口独立实现；参考仓库 [Tback-google-pinyin-input](https://github.com/JunperoH/Tback-google-pinyin-input) 只用于核对公开布局与接线，其 `NOTICE` 排除的 `patches/` 源码不复制，不包含参考仓库的笔画布局与跨键滑行纠错排序。`TPlusDecodeProcessor` 只处理意图为 DECODE 且码点位于字母范围的按键，COMMIT、语言切换与标点事件原样回退。
- 新增资源沿用既有补丁资源的符号引用方式；已在最终解码树核对 `public.xml` 中实际分配条目，旧 6,633 个公开资源 ID 保持不变。
- 2026-12-26 双拼布局交互定稿：L、M 主标签只显示字母并居中，L 不再提供右滑 `-`，M 保留右滑 `'` 作为微软、紫光双拼分音分隔符；M 角标、长按与上划统一使用中文逗号 `，`。M 专用布局保持 `9dip` 原字号、不加水平偏移，仅用 `translationY=-2.0dip` 使逗号底部略高于底排四键角标共同基线约 2 像素，视觉重心更协调；试验性放大到 `19.0dip` 因比例过大已回退。14 个键支持上划提交角标数字或符号（`1`–`9`、`0`、`@`、`！`、`？`、`，`），原生长按弹窗保留；按键边框开启状态下已真机复核。

## Emoji 18.0（PR #21）

- 2027-01-01 PR #21 由维护者集成分支 `feat/emoji-18` 处理，保留 `NightFurySL2001` 的三个原始提交。修复、门禁与 handoff 由维护者补充，不要求贡献者补文档。
- `override_emoji` 是构建期开关。处理阶段默认关闭，2027-01-01 最终真机验收通过后，2.2.7 发布准备将默认值改为开启；后续默认构建与标签发布包含 Emoji 18.0，`--no-override-emoji` 保留原版布局用于回归。运行期不新增用户设置。
- Emoji 长按弹窗使用独立布局保持 6 列，不改全局 `popup_bubble_rectangular_label_small_max_item_per_row`。补回 15 个标准家庭序列，`1F93B` 及其肤色变体与 `1F946` 不补回。
- `emoji/emoji_18_0_ordering.json` 来自 `googlefonts/emoji-metadata`，采用 Apache License 2.0，许可文本保存在 `emoji/LICENSE`，`NOTICE` 已补充归属说明。
- 2027-01-01 最终隔离包真机验收通过：表情顶栏 10 个分类、People 图标、36 变体 6 列弹窗、中文标点 5 列；英文候选主栏与展开列表同原版 4.5.2 逐像素一致。

## 验证边界

- 系统备份/迁移对词库和剪贴板偏好的排除只保留静态门禁，不作为发布阻碍，也不要求做真机备份通道复测；仅在用户反馈相关问题时再专项研究。2026-12-18 用户定稿。

## 已知坑与结论

- 通用 Header 补丁把数字、电话与日期时间键盘提升为 `PrimeKeyboard` 后，基础与各资源限定符的 body 布局都必须带 `softkey_holder_more_candidates`；只补 `layout/keyboard_number_body.xml` 会漏掉 `layout-sw600dp-v13` 变体，平板打开数字键盘时在 `asq.onKeyboardViewCreated` 触发 NPE（Issue #19）。布局补丁与门禁均须遍历全部 `res/layout*/` 变体。

- 英文 IME 定义里的 `extra_value_latin_enable_suspend_prediction_on_backspace` 不能改成 `false`。`adw.a(JLchw;)Z` 里 `cgp.h == false` 会**无条件**进入挂起分支，改 `false` 会让候选缺失的退格全部被吞，问题加重。详见 [英文符号引发后续建议与首次退格被吞的调研](../symbol-backspace-swallow-research.md)。
- 符号后第一次退格被吞由各语言的 `symbols_word_separators` 决定，与符号自身无关。会结束词的符号，其后退格被解码器挂起。同上。
- 「只让符号不引发预测、保留字母的下一词预测」在补全钩子里做不到：清空联想容器的 `azh.b()V` 是私有方法，框架侧可达的 `textCandidatesUpdated` 与 `finishComposingText` 都只是向外通知。同上。
- 2026-10-10 用户恢复 16 KiB 工作并更新验收标准，替代此前「等待原生 16 KiB 实机而搁置」的决定。真实 16 KiB 页大小模拟器验证通过，加普通 4 KiB 实机正常使用通过，即可验收合并。ARM 转译与未测试边界如实说明，未来真实 16 KiB 设备发现问题再开独立分支修复。当前实施与历史边界以 [16 KiB 专项记录](../native-16kb-compatibility.md) 为准，已归档实验仅作历史来源，不恢复失败代码。
- Gboard 的「点击主题立即出预览」与动态配色是**两条独立链路**：预览机制负责渲染，配色由主题提供器产出。我们做动态配色时落地形态是一个新的主题提供器，**列表项与预览链路可原样复用，预览不需要重写**。机制为「内存 Bitmap 缓存 + 占位图 + 异步回填」三件套，可用平台原生类实现，不引入新依赖。详见 [Gboard 预览机制](../gboard-preview-mechanism.md)。
