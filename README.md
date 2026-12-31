<div align="center">
  <img src="images/icon.png" width="120" alt="Google 拼音输入法图标">

  # Google 拼音输入法 创造性 AI 版

  **Comeback Google Pinyin Input**
</div>

这是基于 Google 拼音输入法 4.5.2 的非商业兼容维护项目。项目尽量保持原生输入、候选、学习、词典、手写、主题、分页和触摸体验，同时修复旧应用在现代 Android 上的兼容问题，并以可复现、可审计的方式构建。

> Google 拼音输入法、原始程序、资源、词库、名称和相关商标的权利归 Google LLC、Google Inc. 或其各自权利人所有。本项目不隶属于 Google，也未获得 Google 官方背书。

## 下载

正式 APK 请从 [GitHub Releases](https://github.com/huaxianyan/ComebackGooglePinyinInput/releases) 下载。

本 README 描述开发中的能力。正式发行以 Releases 为准，当前验证范围与待办见 [交接记录](docs/handoff/)。

<a href="https://apps.obtainium.imranr.dev/redirect?r=obtainium://app/%7B%22id%22%3A%22com.google.android.inputmethod.pinyin.compat%22%2C%22url%22%3A%22https%3A%2F%2Fgithub.com%2Fhuaxianyan%2FComebackGooglePinyinInput%22%2C%22author%22%3A%22huaxianyan%22%2C%22name%22%3A%22Comeback%20Google%20Pinyin%20Input%22%7D"><img src="images/obtainium-badge.png" alt="Get it on Obtainium" height="48"></a>

装了 [Obtainium](https://github.com/ImranR98/Obtainium) 的话，点上面的按钮即可把本项目加入更新列表，之后新版本会自动检查。

```text
Application ID: com.google.android.inputmethod.pinyin.compat
Architecture:   arm64-v8a
min SDK:        23（Android 6.0）
target SDK:     37
```

兼容版使用独立包名和项目签名，可以与 Google 官方原版同时安装，但不能覆盖由 Google 官方证书签名的应用。升级本项目时请使用 Releases 中的 APK，并遵循对应版本的签名迁移说明。

## 相比原版的主要更新

### 现代 Android 兼容

- 完成 target SDK 29–37 的逐版本适配与验收，支持 Android 16 的 covering-IME、系统导航区域和 edge-to-edge 行为，并按 Android 17 的要求适配 target SDK 37。
- 输入法切换器里的拼音条目改用单色「拼」字形图标，Android 17 下不再显示成无法辨认的方块。
- 修复 Android 16 手写首笔与首次扩大崩溃，布局就绪后播放首次扩大动画，保留原生识别和高度切换。
- 原生库已适配 16 KiB 页大小与 Android 17 QPR2 的原生库检查，通过 16 KiB 页模拟器及普通 4 KiB 实机验证，模拟器的 ARM 转译边界见专项记录。
- 修复候选、标点、符号和表情滚动/翻页后的误触问题。
- Android 16 高刷新率屏幕上的候选、符号分页、快捷面板及手写切换在实际运动期间动态请求高刷，结束后恢复系统调度。
- 补齐现代 Android 所需的组件导出、PendingIntent 和动态 Receiver 安全要求。

### 9 键、14 键与 26 键

- 中文软键盘模式按按键数分为 9 键（九宫格）、14 键和 26 键（全键盘），模式名称统一用于界面与文档。
- 14 键布局支持全拼与小鹤、自然码、微软、智能 ABC、加加、紫光六套双拼方案，双字母键支持点选、侧滑、上划数字与符号以及长按选择，不包含笔画布局。
- 14 键布局的键位与接线参考社区分支 [Tback-google-pinyin-input](https://github.com/JunperoH/Tback-google-pinyin-input) 的公开方案，键位依据 York University 2013 研究 Figure 4，实现按本项目原生 T9 解码接口独立完成。未复制参考仓库的源码或资源，不包含参考仓库的笔画布局与跨键滑行纠错排序。

### 统一 Header、简繁切换、剪贴板与 Autofill

- 中文拼音 26 键（全键盘）、9 键（九宫格）和中文笔画支持原生「简/繁」快速切换，实际输入、候选和设置状态会同步更新，也可在「键盘 → 按键」中关闭该入口。Access Points 展开或空间不足时按钮自动隐藏，不覆盖语言、语音或收起键。
- 所有相关键盘使用统一原生 Header，密码、PIN、数字、电话和日期时间键盘的必需输入键始终保留在 Body。
- 剪贴板快捷入口打开双列卡片历史面板，按「已固定」「最近」分组。卡片支持固定、长按操作、删除模式多选和带确认的全部清空，并跟随键盘主题、单手模式和悬浮卡片缩放。
- 来自敏感来源的剪贴板内容不写入历史。密码框中的历史条目以圆点遮蔽，可逐条临时查看明文，切换输入框或关闭面板后恢复遮蔽，点击卡片仍提交完整原文。
- 剪贴板设置提供历史总开关、清空历史、20/50/100/200 条容量上限和 1 小时至永久保留时长。剪贴板偏好不进入系统备份与迁移，图片剪贴内容暂不记录。
- Android 11+ 支持标准 Inline Autofill Suggestions，直接托管 Framework/Provider 提供的远端 Surface，不读取凭据正文，也不自行提交 Autofill payload。建议条由内容 surface 跟随悬浮卡片缩放，较宽建议条保持完整显示。
- 原生 Candidate、Clipboard 和 Inline Autofill 由统一 Header Platform 集中仲裁，并复用原生主题、分隔线、上一项/下一项控制和无障碍边界。

### 设置与首次引导

- 全部受支持版本（Android 6.0/API 23 起）使用源码构建的官方 Compose Material 3 设置界面。
- 设置首页新增「增强功能」大类，集中放置剪贴板、悬浮键盘、快捷工具栏和内联自动填充。外观与布局页保留主题、单手模式、快捷工具栏设置跳转和键盘高度。
- 应用语言支持英文、简体中文、台湾繁体和香港繁体，设置、首次引导、剪贴板面板与快捷栏文案跟随系统按应用语言设置切换。
- 主题清单支持键盘预览、模式选择及浅色/深色主题分配，自定义主题的创建、裁剪和编辑也使用 Compose。
- 首次引导和许可证页使用同一套现代界面，旧 Preference 设置页保留为历史代码，不再作为正常设置入口。
- 现代设置保留原 Preference key、类型、默认值、依赖和业务回调，并支持动态配色、RTL、大字体、横屏、分屏和 TalkBack 语义。
- 现代设置支持预测性返回，普通切页、顶部返回与手势返回共用分层转场，控件和底部面板使用官方 Expressive 动效。主题编辑、首次引导及键盘保留各自业务返回语义。
- 设置备份支持导出设置和自定义主题，导入后按功能分组完成目录授权、词库恢复与自动功能开启。词库正文使用独立备份入口。
- 「关于」页面提供当前项目的 [GitHub 仓库](https://github.com/huaxianyan/ComebackGooglePinyinInput) 入口。
- 首次引导整理为同页完成「启用输入法」和「选择输入法」，避免旧权限页、失效统计和重复引导状态。

### 动态配色主题

- 键盘配色可以直接取用系统 Material You 调色板，深浅色模式各用一套，切换系统深浅色时键盘跟随。
- 在「设置 → 键盘 → 主题」中选择「动态配色」模式，默认使用普通主题，原有主题选择与浅深色分配继续保留。
- 动态配色与「系统自动」及固定主题是互斥模式，键盘背景、按键、文字和回车键使用配套的系统颜色。
- 缺少语义颜色资源时使用系统 tonal palette，完整配色不可用时使用普通主题。
- 动态配色需要 Android 12（API 31）及以上。

### 用户词典与隐私

- 加固用户词典滚动备份和故障恢复，覆盖 `_bak`、中断 `_tmp`、不可读主文件隔离及并发保存保护。
- 支持通过 Storage Access Framework 选择本地、SD 卡或云端文档目录，进行自动备份、立即备份、版本轮换和原生合并导入。
- 中文用户词典压缩后检测到学习权重下降时，暂停自动备份与 Rime 自动同步，需通过「立即备份」或手动核对同步删除后恢复，避免未经核对的压缩结果覆盖备份或传播删除。
- 单个备份文件读取上限为 64 MiB。
- 词典状态区以颜色和文字共同显示词库可读取性，并显示自动备份与 Rime 同步的上次成功时间。
- 移除失效的 Google 账户词典同步、Firebase、反馈上传、统计和在线词典更新入口。
- 输入法不申请 Google 账户，不读取 Autofill 凭据正文，不把敏感剪贴板明文写入候选显示、无障碍文本、日志或持久化。

### Rime 用户词典同步

- 在「词典与备份」中授权一个同步目录后，可以在 Google 拼音与 Rime 各设备的用户词典之间同步词条的新增、删除和重新添加。
- 手动「立即同步」与自动同步共用同一套执行、恢复和安全校验逻辑，正常路径点击一次即可完成，只有首次接受处理规则或涉及删除时才需要确认。
- 自动同步默认关闭，开启后按所选间隔在后台运行，默认 24 小时，可选 6 小时、12 小时、24 小时、2 天、3 天和 7 天。
- 同步只处理多字词条的存在与删除，不换算历史词频，也不改写 Rime 的词频记录。
- 暂时无法由 Google 拼音直接接收的词条保留在 Rime，不阻塞其他词条，不修改原编码，也不转写英文用户词典。
- 更换同步目录时延续原有设备身份、盐、基线和保留标记，迁移完整合法的原有数据不需要删除任何设备文件夹。
- 全部受支持版本在现代设置页配置 Rime 同步，原有目录、间隔和处理规则继续使用，执行与恢复逻辑保持一致。

### 成对标点自动补全

- 中文与英文键盘输入左半边符号后自动补上右半边，光标停在两者之间，`(` 得到 `()`、`「` 得到 `「」`。
- 同一张开闭符号表覆盖常见括号、方括号、花括号、书名号与多种引号，符号页上现有的装饰性与兼容性符号也在其中。
- 光标停在成对符号之间时按一次退格删掉整对，不会留下孤立的半字符。不区分这对符号是自动补全还是手敲出来的。
- 光标后已经是右半边时再输入左半边，只提交输入的字符，不会补出多余的一半。
- 开关默认开启，位于「设置 → 输入设置」中双空格句号开关的下方，中文与英文键盘由同一个开关控制。
- 英文键盘不读取处理器链，补全由 IME 子类在 `handle` 与 `selectTextCandidate` 之前调用共享钩子完成，`ime_en_9key.xml` 只把 IME 类指向兼容类，不新增键盘布局。
- 已知行为：英文键盘上符号属于原版解码器的词分隔符集合，符号之后会保留一次下一词建议，此时第一次退格只退出这次建议。这是原版 Google 拼音输入法就有的行为，本版本没有改动它。

### 悬浮键盘

- 在「设置 → 增强功能 → 悬浮键盘」打开「悬浮键盘」后，键盘变成一张可以移动的浮动卡片，快捷工具栏里也有同一入口。
- 按住卡片上缘的拖拽条拖动位置，双指或拖拽四角缩放，松手后吸附到最近的屏幕边缘。大小与位置会被记住，重新呼出沿用上次的状态。
- 进入编辑模式：点 header 里的编辑入口（虚线选框加对角实线圆角的图标），入口在简繁开关左边，简繁开关隐藏时不可用。进入后整张卡片都可以拖动，界面换成原生编辑面板，提供移动光标、选择文字、剪贴板、恢复默认和确认按钮。点确认、按返回键、收起键盘或关闭悬浮都会退出，其中返回键只退出编辑，键盘留在原处。
- 编辑模式、拖动和缩放只调整卡片与光标，不改变已经输入的内容。
- 「恢复默认大小与位置」只重置几何，上方的开关状态保留。
- 「横屏跟随竖屏」让横屏卡片直接使用竖屏屏宽，竖屏本身仍是满宽，无需先在竖屏打开悬浮键盘。密码键盘多出数字行时，卡片底行和拖拽条保持完整可见。
- 打开悬浮键盘会关掉单手模式，两者不并存。

### 复古 9 键

- 英文 9 键键盘新增可选的「复古 9 键」多击输入，默认关闭。打开后在同一数字键上连续点击，按点击次数从该键分组里选字母，超过字母数后循环回第一个字母。
- 多击是英文 9 键上的一个选项，不新增键盘布局，键盘选择页仍然只有「英文 26 键」和「英文 9 键」两个英文条目。
- 开关关闭时，`handle`、联想、自动纠错和标点候选全部交回原版 `English9KeyIme`，原版行为不变。
- 英文输入法本身不写入用户词典，多击不会污染英文词库。

### Emoji（绘文字）更新版本、表情与独立人物分类

- 表情面板基于 Google `emoji-metadata` 的 `emoji_18_0_ordering.json` 更新至 2026 年 Unicode Emoji 18.0，并通过原生 `rendering_filter` 自动隐藏当前系统字体不支持的字形，不显示豆腐块。
- 原版合并的「表情与人物」拆分为两个独立分类标签，表情顶部栏由 9 格扩展为 10 格（最近、表情与情绪、人物、动物与自然、食物与饮料、旅行与地点、活动、物品、符号、旗帜），人物标签使用随主题自动着色的 24 dp 矢量图标，不改动颜文字与符号键盘。
- 表情长按弹窗使用独立布局，每行上限为 6，以对齐 6 档肤色变体排列。中文标点和底行等其他弹窗保持原版 5 列。生成器同时合并显式的家庭序列补充清单，保留原版 15 个标准家庭表情序列。
- 表情覆盖资源独立存放在 `patches/emoji/res/`，通过 `emoji/generate_emoji_assets.py` 从元数据重新生成并同步。补丁与构建脚本默认启用 `--override-emoji`，构建和发布产物默认包含 Emoji 18.0 表情布局。需要保留原版 4.5.2 的 9 个分类时传入 `--no-override-emoji`（`build.ps1` 使用 `-OverrideEmoji:$false`，GitHub Actions 设为 `override_emoji: false`）。

完整版本变化见 [CHANGELOG.md](CHANGELOG.md)。设计、研究和验收记录见 [docs/](docs/)。

## 截图

<p align="center">
  <img src="images/inline-autofill-login.png" width="32%" alt="登录页面中的 Inline Autofill 建议">
  <img src="images/inline-autofill-switch.png" width="32%" alt="多个 Inline Autofill 建议的切换控制">
  <img src="images/clipboard-verification-code.png" width="32%" alt="短信验证码剪贴板候选">
  <img src="images/sensitive-clipboard-password.png" width="32%" alt="密码目标中的敏感剪贴板脱敏候选">
  <img src="images/material3-settings.png" width="32%" alt="Compose Material 3 设置首页">
  <img src="images/dictionary-and-backup.png" width="32%" alt="词典健康状态、Rime 同步与自动备份设置">
</p>

> 为公开展示保护站点信息，Chrome 截图中的地址栏文字已遮挡，其余号码、验证码和功能内容保持原样。

## 兼容性说明

- 剪贴板历史暂不记录图片条目。
- APK 只包含 `arm64-v8a` 原生库，最低支持 Android 6.0/API 23。Android 5.x 及以下设备请使用此前版本。
- 全部受支持版本使用 Compose Material 3 设置、首次引导、许可证与自定义主题界面。
- API 23、26、30、31、34 的低版本验证使用模拟器，API 27–29 的适用性属于推断，不描述为实测。真机验收范围见各专项文档。
- Rime 自动同步依赖系统 JobScheduler，执行时机由系统后台调度安排。
- 复古 9 键设置位于英文输入分类，开关变化立即生效。
- Inline Autofill 需要 Android 11/API 30 及以上，并取决于当前 App、Android Autofill Framework 和用户选择的 Autofill Provider。
- TalkBack touch exploration 下的 Inline Suggestions 尚未声明支持，系统会采用自身回退路径。
- 当前范围的预测性返回与统一动效已验收，未执行的专项和旧 API 回归边界见 [统一动效记录](docs/research/settings-motion-unification.md)。Material 3 动效接口使用预发布依赖，不称为稳定版本。
- 16 KiB 属于模拟器验证，不是原生 AArch64 16 KiB 真机验收，完整边界见 [原生兼容记录](docs/research/native-16kb-compatibility.md)。
- Android 17/API 37 已完成适配与真机验证，适配结论与未覆盖项见 [Android 17 / API 37 适配调查](docs/research/android-17-api-37-investigation.md)。

## 设置备份与签名迁移

Android 13 及以上的旧版用户，请先安装签名迁移版 `v2.1.7`，再升级后续纯新签名版本。迁移版在这些系统上转为新签名，旧签名 APK 不能直接覆盖回来。

Android 6.0～12L 可以保留数据覆盖安装迁移版，该版本在这些系统上仍使用旧签名。升级后续纯新签名版本前，请导出设置与主题，再单独备份词库，然后卸载重装。

在「其他 → 设置备份与恢复」导出设置及自定义主题，词库请使用下方的独立备份入口。重装后导入设置，在恢复页重新选择目录并开启需要的自动功能。Rime 自动同步需要先完成一次手动同步。

操作范围与验证边界见 [设置备份与签名迁移](docs/research/settings-transfer-signing-migration.md)。

## 用户词典备份与恢复

在「设置 → 词典与备份」中选择一个 SAF 目录后，自动备份、立即备份和手动导入共用该目录。备份继续使用 Google 拼音原生用户词典导出/导入语义，项目不会创建不兼容的新词典格式，也不会自动扫描公共存储中的旧文件。

恢复时重新授权原备份目录，从内置列表选择备份并确认导入即可。云端同步、离线和保留能力由所选 DocumentsProvider 管理。

详细设计见 [用户词典自动备份设计](docs/research/dictionary-auto-backup-design.md)。

## Rime 用户词典同步

Rime 同步让 Google 拼音的用户词典与 Rime 生成的 `pinyin_simp.userdb.txt` 快照双向互通，适合手机与电脑共用一份词库。

1. 在 Rime 一端确认已经生成用户词典快照，并让快照与其他设备位于同一个同步目录中。
2. 打开「设置 → 词典与备份 → Rime 同步」，选择同步目录，填写本设备名称和 Rime 用户词典文件名。
3. 点击「立即同步」完成第一次同步。首次会出现一次处理规则说明，确认后按同一规则处理后续条目。
4. 需要自动同步时打开「自动同步」开关并选择间隔。开启说明会指出同步包含删除行为。

同步只处理多字词条的存在与删除，不换算历史词频。逐条查看仅保留在 Rime 的条目不是完成同步的前置步骤。目录授权、文件到达时机和离线能力由所选 DocumentsProvider 与外部同步软件负责，应用只处理执行时目录中已有的快照。

Rime 同步在全部受支持版本的现代设置页配置，继续使用原有配置与执行逻辑。详细设计见 [Rime 自动同步设计](docs/research/rime-auto-sync-design.md)。

## 复古 9 键

复古 9 键把英文 9 键键盘切回功能机时代的多次点击输入方式，适合习惯在数字键上敲字母的场景。开关默认关闭，只影响英文 9 键键盘。

1. 打开「设置 → 输入设置 → 英文」，找到「复古 9 键」。
2. 打开开关，切换到英文 9 键键盘，在同一数字键上连续点击即可循环选择字母。
3. 需要调整等待时间时，在开关下方修改「多击间隔」，默认为 600 ms。
4. 关闭开关即回到原版英文 9 键，联想、自动纠错和标点候选一并恢复。

打开复古 9 键后该键盘不再联想和纠错，词库本身不受影响。简体中文 9 键（九宫格）、14 键、26 键（全键盘）、手写和密码键盘都不受该开关影响。详细设计见 [英文 9 键多击设计](docs/research/english-t9-multitap-design.md)。

## 开发与审计

项目不是重写输入法，而是从固定原始 APK 可复现地应用资源和 Smali 补丁：

```text
original/        已校验的 Google 拼音 4.5.2 arm64-v8a 原始 APK
emoji/           Emoji 元数据与表情 XML 资源生成脚本
patches/         Java 源码、生成 Smali、兼容资源与 Emoji 覆盖资源
modern-settings/ API 23+ Compose Material 3 设置运行时
scripts/         补丁、构建和静态验证脚本
docs/            设计、研究、验收和兼容边界
```

- [长期决策](docs/handoff/DECISIONS.md) 与 [日期交接记录](docs/handoff/)：当前主线、历史验证和下一步
- [原始 APK 来源与完整性](docs/research/original-apk-provenance.md)
- [本地构建、GitHub Actions 与发布流程](docs/research/build-and-release.md)
- [中文文案与排版规范](docs/research/chinese-copywriting-style.md)
- [Header Platform 架构](docs/research/header-platform-design.md)
- [Header Platform 运行时验收](docs/research/header-platform-runtime-acceptance.md)
- [现代设置运行时设计](docs/research/modern-settings-runtime-design.md)
- [Android target SDK 现代化计划](docs/research/target-sdk-modernization-plan.md)

## 许可证与权利范围

项目维护者拥有或有权许可、且在 [`NOTICE`](NOTICE) 中明确列出的原创代码、脚本和文档，自许可证声明公开之日起采用 [Mozilla Public License 2.0](LICENSE)：允许个人或组织免费或收费地使用、修改和商业分发，但须遵守 MPL-2.0 的源码提供及声明保留要求。

根目录许可证**不适用于整个仓库的所有内容**。Google 拼音输入法原 APK、Google 原始或派生代码、Smali、资源、词库、模型、图片、名称和商标，以及 AndroidX、Compose、Gradle 等第三方内容均不在本项目的 MPL-2.0 授权范围内，继续受各自权利和许可约束。权属混合或来源存在争议的文件也未被纳入。

- [MPL-2.0 完整文本](LICENSE)
- [精确适用范围、生效边界与排除项](NOTICE)
- [原始 APK 来源与权利边界](docs/research/original-apk-provenance.md)

本项目不隶属于 Google，也未获得 Google 官方背书。项目本身不收费、不接入广告，也不以 Google 品牌或原始程序牟利，但这不限制第三方在严格遵守适用许可证及第三方权利的前提下商业使用明确列出的 MPL Covered Software。如相关权利人认为仓库内容需要调整，可通过 GitHub Issues 联系项目维护者。
