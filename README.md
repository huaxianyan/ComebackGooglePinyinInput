<div align="center">
  <img src="images/icon.png" width="120" alt="Google 拼音输入法图标">

  # Google 拼音输入法 创造性 AI 版

  **Comeback Google Pinyin Input**
</div>

这是基于 Google 拼音输入法 4.5.2 的非商业兼容维护项目。项目保留原生输入、候选、学习、词典、手写、主题、分页和触摸体验，并修复旧应用在现代 Android 上的兼容问题。

> Google 拼音输入法、原始程序、资源、词库、名称和相关商标的权利归 Google LLC、Google Inc. 或其各自权利人所有。本项目不隶属于 Google，也未获得 Google 官方背书。

## 截图

<p align="center">
  <img src="images/material3-settings.png" width="32%" alt="Compose Material 3 设置首页">
  <img src="images/dictionary-and-backup.png" width="32%" alt="词典健康状态、Rime 同步与自动备份设置">
  <img src="images/inline-autofill-login.png" width="32%" alt="登录页面中的 Inline Autofill 建议">
  <img src="images/clipboard-verification-code.png" width="32%" alt="短信验证码剪贴板候选">
</p>

> Chrome 截图中的地址栏文字已遮挡。

## 主要功能

- **现代 Android 适配**：支持 Android 6.0 至 Android 17，修复旧版输入法在新系统上的兼容、显示与输入问题。
- **中文键盘**：提供 9 键（九宫格）、14 键和 26 键（全键盘）布局，14 键支持全拼与小鹤、自然码、微软、智能 ABC、加加、紫光六套双拼方案。
- **设置与主题**：全部受支持版本使用现代设置、首次引导、许可证和自定义主题界面，Android 12 起可在「设置 → 键盘 → 主题」中选择动态配色。
- **剪贴板**：提供双列历史面板，支持固定、删除、清空、容量上限和保留时长。敏感来源内容不写入历史，密码框中的历史条目以圆点遮蔽，图片条目暂不记录。
- **内联自动填充**：Android 11 起支持标准 Inline Autofill Suggestions，显示系统与密码管理器提供的建议条。
- **简繁切换与成对标点**：中文 26 键、9 键和笔画键盘支持简繁快速切换。中英文输入常见成对符号时自动补全右半边，光标在中间按一次退格删除整对。
- **悬浮键盘**：在「设置 → 增强功能 → 悬浮键盘」中开启，可移动、缩放并吸附屏幕边缘，支持编辑模式与横屏跟随。
- **复古 9 键**：英文 9 键可开启多次点击选字，默认关闭，开关位于「设置 → 输入设置 → 英文」。
- **Emoji 18.0**：表情更新至 Unicode Emoji 18.0，顶栏扩展为 10 个分类并新增独立人物分类，长按弹窗按 6 列排列。
- **词典与备份**：支持通过系统文件选择器备份和恢复用户词典，保留原 Google 拼音词典格式，并提供 Rime 用户词典双向同步。
- **隐私**：不申请 Google 账户，不发送使用统计或反馈，不读取 Autofill 凭据正文，也不将敏感剪贴板明文写入日志或持久化数据。

## 下载与安装

正式 APK 请从 [GitHub Releases](https://github.com/huaxianyan/ComebackGooglePinyinInput/releases) 下载。已安装 [Obtainium](https://github.com/ImranR98/Obtainium) 的话，点击下面的按钮可将本项目加入更新列表，之后由 Obtainium 检查新版本。

<a href="https://apps.obtainium.imranr.dev/redirect?r=obtainium://app/%7B%22id%22%3A%22com.google.android.inputmethod.pinyin.compat%22%2C%22url%22%3A%22https%3A%2F%2Fgithub.com%2Fhuaxianyan%2FComebackGooglePinyinInput%22%2C%22author%22%3A%22huaxianyan%22%2C%22name%22%3A%22Comeback%20Google%20Pinyin%20Input%22%7D"><img src="images/obtainium-badge.png" alt="Get it on Obtainium" height="48"></a>

- 支持 Android 6.0（API 23）及以上设备，仅提供 `arm64-v8a`。
- 使用独立包名 `com.google.android.inputmethod.pinyin.compat` 和项目签名，可与 Google 官方原版同时安装，不能覆盖官方签名版本。
- 全新安装直接下载当前版本，旧版本升级请先阅读「升级与旧版本迁移」。

## 常用操作

### 升级与旧版本迁移

- **Android 13 及以上旧版用户**：先安装签名迁移版 `v2.1.7`，再升级到后续版本。迁移版在该系统上转为新签名，旧签名 APK 不能直接覆盖回来。
- **Android 6.0～12L 旧版用户**：可以保留数据安装迁移版，该版本在这些系统上仍使用旧签名。升级后续新签名版本前，请先在「其他 → 设置备份与恢复」导出设置与主题，再单独备份词库，然后卸载重装。
- **重装后恢复**：导入设置备份，在恢复页重新选择目录并开启需要的自动功能。Rime 自动同步需要先完成一次手动同步。

签名迁移的操作范围与验证边界见 [设置备份与签名迁移](docs/research/settings-transfer-signing-migration.md)。

### 词典与备份

在「设置 → 词典与备份」中选择一个 SAF 目录后，自动备份、立即备份和手动导入共用该目录。备份使用原生 Google 拼音导出与导入语义，恢复时重新授权原备份目录并选择备份即可。详细说明见 [用户词典自动备份设计](docs/research/dictionary-auto-backup-design.md)。

### Rime 用户词典同步

1. 在 Rime 一端确认已生成用户词典快照，并与其他设备位于同一同步目录中。
2. 打开「设置 → 词典与备份 → Rime 同步」，选择同步目录，填写本设备名称与 Rime 用户词典文件名。
3. 点击「立即同步」完成第一次同步，需要自动同步时再打开开关并选择间隔。

同步只处理多字词条的存在与删除，不换算历史词频，不修改 Rime 的词频记录。详细说明见 [Rime 自动同步设计](docs/research/rime-auto-sync-design.md)。

## 兼容性与边界

- 仅提供 `arm64-v8a` 原生库，最低支持 Android 6.0（API 23），Android 5.x 及以下请使用旧版本。
- Inline Autofill 需要 Android 11（API 30）及以上，并取决于当前应用、Android Autofill Framework 和用户选择的 Autofill Provider。TalkBack touch exploration 下的 Inline Suggestions 尚未声明支持。
- Rime 自动同步依赖系统 JobScheduler，执行时机由系统调度决定。
- 更多验证边界与未覆盖项见 [docs/](docs/)。

## 开发与文档

项目从固定原始 APK 可复现地应用补丁与 Compose 设置运行时构建。14 键布局的键位与接线参考社区分支 [Tback-google-pinyin-input](https://github.com/JunperoH/Tback-google-pinyin-input) 的公开方案并按原生接口独立实现，未复制参考仓库源码或资源，不包含笔画布局与跨键滑行纠错排序。

- [CHANGELOG.md](CHANGELOG.md)：完整版本变化
- [docs/](docs/)：设计、研究、验收与兼容边界
- [原始 APK 来源与完整性](docs/research/original-apk-provenance.md)
- [本地构建、GitHub Actions 与发布流程](docs/research/build-and-release.md)
- [工程约定与构建链](docs/ENGINEERING.md)
- [长期决策](docs/handoff/DECISIONS.md)

## 许可证

项目维护者原创且已在 [NOTICE](NOTICE) 中明确列出的代码、脚本和文档采用 [Mozilla Public License 2.0](LICENSE)。该许可证不适用于 Google 拼音输入法的原始 APK、派生代码、Smali、资源、词库、模型、名称和商标，也不适用于 AndroidX、Compose、Gradle 等第三方内容，这些内容继续受各自许可约束。

完整适用范围见 [NOTICE](NOTICE)，原始 APK 来源与权利边界见 [原始 APK 来源与完整性](docs/research/original-apk-provenance.md)。
