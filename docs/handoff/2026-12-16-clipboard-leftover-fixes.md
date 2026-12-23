# 剪贴板遗留项处理（2026-12-16）

## 产品边界

- 图片条目保持不支持，以后单独规划并说明；不列为当前遗留缺陷。
- 清空历史不需要成功提示：内容消失和空状态本身即结果确认。

## 已处理

- 面板与快捷栏入口文案资源化：`ClipboardPanelCompat` 不再写中文字面量，`patches/res/values*/clipboard_panel.xml` 提供英文、简体、香港繁体、台湾繁体四套资源；快捷栏剪贴板入口的标签和无障碍描述同步按语言提供。
- 应用语言：Manifest 声明 `android:localeConfig="@xml/locales_config"`，支持英文、简体中文、台湾繁体、香港繁体；面板取文案时读取 `LocaleManager.getApplicationLocales()` 并用对应配置上下文解析资源，保留原键盘主题上下文和文字配色。
- 剪贴板正文限额：单条最多 4096 字符，历史正文合计最多 65536 字符；超长文本截断，超出总量时从最旧的未固定条目开始淘汰，固定条目继续豁免。Java 与冷启动 Kotlin 裁剪共用同一组数值，门禁校验两边一致。
- 保留时长归一：非 0/1/6/24 小时偏好值时按默认 1 小时处理，设置页显示与 Java 裁剪一致。
- 服务引用：`ClipboardPanelCompat` 改用 `WeakReference<InputMethodService>`，移除静态强引用。
- 设置页体验：快捷工具栏设置跳转行移到主题页网格顶部并消除多余缩进；悬浮键盘设置页顶栏使用独立标题；单手模式行显示与悬浮键盘互斥说明；内联自动填充开关在 API 30 以下隐藏；弹窗选择行增加下拉指示，取消按钮统一用应用内文案；繁体资源补齐本轮剪贴板、增强功能首页、悬浮键盘与快捷工具栏新增键。
- 自动化：新增 `ClipboardHistoryPrunerTest`，覆盖过期清理与固定豁免、容量淘汰、单条截断、总正文预算、损坏 JSON、保留时长回退；门禁同步检查面板无中文硬编码、四套资源键完整、常量一致及测试存在。

## 验证

- `python scripts/verify_clipboard_safety.py`、`python scripts/verify_modern_settings_runtime.py`、`python scripts/verify_chinese_copywriting.py`、`python scripts/verify_generated_sources.py`、`python scripts/verify_quick_bar_entries.py`、`python scripts/verify_comment_language.py` 通过。
- `modern-settings/gradlew :compose-runtime:testDebugUnitTest` 通过。
- 隔离测试包 `com.google.android.inputmethod.pinyin.floatingtest` 完整构建成功；`aapt2 dump resources` 确认 `clipboard_panel_title` 与快捷栏入口标签包含默认英文及 zh/zh-rHK/zh-rTW 配置。临时测试签名与构建目录已清理。

## 真机验证（Pixel 10 Pro，Android 17 / API 37）

- 悬浮卡片测试页回归通过：竖屏普通字段 `540x415`、密码字段 `540x467`，再次普通字段 `540x415`。
- 既有设置导航与剪贴板选择器脚本通过；新增剪贴板页、快捷工具栏往返和外观页跳转正常。
- 主题页快捷工具栏设置跳转行位于主题列表顶部，标题左边界 `63px` 与首页设置行一致；悬浮键盘页顶栏「悬浮键盘设置」与首行「悬浮键盘」不再重名；单手模式行显示「与悬浮键盘互斥」。
- 异常 `retention_ms=999` 打开剪贴板设置显示「1 小时」；选择「永久保留」后写回 `0`，再选择「1 小时」写回 `3600000`。
- 测试页复制 5000 字符后，历史文件实际保存为 4096 字符；面板打开日志为 `entries=1`，点击卡片能将「设备验证短文本」写入测试页字段并关闭面板，弱引用服务路径生效。
- 应用语言设置已实测：系统语言保持简体中文时，将测试包应用语言切到 `en-US` 与 `zh-TW` 后，面板标题、分区和卡片文字分别显示「Clipboard / Recent」与「剪貼簿 / 最近」，文字配色保持正常深色。
- 无用户反馈期间的补充自测全部通过：异常保留时长回退 1 小时且固定项豁免；容量 20 淘汰最旧未固定项；正文总量 65536 字符预算淘汰到 16 条；损坏 JSON 后新复制可恢复有效历史；来源标记敏感剪贴日志确认跳过且不入历史；密码目标面板日志确认 `masked=true`；进程被杀并冷启动后历史仍保留；崩溃日志缓冲无记录。
- Direct Boot 保护已补：`ClipboardHistoryCompat.install()` 未解锁时只注册 `ACTION_USER_UNLOCKED` 接收器并解锁后重试；`FloatingKeyboardCompat` 偏好使用空回退；`SystemAutoThemeCompat`、`DictionarySafetyGuard`、`DictionaryAutoBackupCompat`、`FirstRunStateCompat` 入口均在未解锁时短路；`SimplifiedTraditionalToggleKeyView`、`HeaderMenuBackgroundView`、`PairedPunctuationProcessor`、`PairedPunctuationHook`、`EnglishT9MultiTapIme` 在锁屏键盘显示与按键路径不访问凭据加密偏好。
- Direct Boot 真机验证通过：使用带 `directBootAware` 的测试应用重启进入 `RUNNING_LOCKED` 后拉起测试输入法，截图确认中文九键键盘正常显示；进程存活、`mInputShown=true`、崩溃缓冲为 0，日志为 `deferred until user unlock` 与 `debug trigger installed`。输入 PIN 解锁后面板日志为 `show masked=false entries=1 themed=true`，解锁前保存的 `db9-history` 恢复且无崩溃。
- 验证完成后已恢复正式输入法为默认，卸载测试包与测试应用，清理设备临时文件以及本机临时签名和构建目录。

## 仍待确认或后续

- 发布计划：先等测试剪贴板功能的用户反馈；没有大问题将按 2.2.0 版本准备正式发布（2026-12-16 用户说明）。
- 用户版本规则已记入 `DECISIONS.md`：未说「正式构建」的构建均为非正式测试构建，沿用版本号；正式构建未指定时默认小版本号加 1，中版本号由用户说明，大版本号由用户要求。
- 非发布 `workflow_dispatch` 仍会校验当前版本 release notes，下次升版本前需同步补文档。
- 系统备份/迁移排除只保留静态门禁，不作为发布阻碍；仅在用户反馈相关问题时再研究（2026-12-18 记入 `DECISIONS.md`）。
- `directBootAware` 键盘显示与解锁后历史恢复已实测；`KEY_ENTRIES` 非空外部写入路径仍未单独构造测试。
- 审查发现的源码/Smali 漂移已处理：`DictionaryOperationsCompat`、`SensitiveClipboardCompat` 都纳入生成器并由 Java 源重新生成，旧 `DictionaryOperationsCompat$ControllerDelegate.smali` 已清理；`verify_generated_sources.py` 与字典补丁 CI diff 已覆盖新产物。
- 其余非阻断遗留：`AccessPointsOrder` 仍依赖 try/catch 而非显式解锁守卫；部分生成器、部署前缀清单与 CI 对将来新增匿名内部类的覆盖仍不完整（当前相关类没有匿名类，生成产物完整）。

## 最终发布前审查修复（2026-12-18）

- 三路只读审查定位的解锁后恢复缺口已修：`SimplifiedTraditionalToggleKeyView` 在 `onPreDraw`、`HeaderMenuBackgroundView` 在 `onDraw` 解锁后惰性绑定偏好并刷新；`SystemAutoThemeCompat.applyOnKeyboardShown` 对普通自动明暗模式也恢复；`PairedPunctuationProcessor` 记录锁屏初始化时的上下文，解锁后首次 `doProcess` 惰性重读配对补全开关。
- 同步修复：`FloatingKeyboardCompat.applyInsets` 锁屏阶段不写 `cardEnabledKnown` 缓存；`InlineAutofillCompat.isEnabled` 未解锁直接返回 false；剪贴板容量设置对 20/50/100/200 之外的异常值显示前归一化到 50。
- 重新生成对应 Smali 并补门禁：`verify_clipboard_safety.py` 检查解锁后偏好重绑定、配对补全惰性重读与内联填充守卫；`verify_generated_sources.py` 的简繁开关任务补入 `HeaderMenuBackgroundView.java` 与新产物。全部静态门禁、中文/注释语言检查、Compose 单测、剪贴板专项与词典安全测试通过；隔离测试包完整构建成功并确认新逻辑进入产物，随后清理临时目录。
- 发布已完成：2026-12-18 将 `version.properties` 升为 2.2.0 / 4520433，补齐 `CHANGELOG.md`、`docs/releases/v2.2.0.md`、README 与校验文件格式，并将 CI 版本码下限更新为 4520432。master 正式构建 run `50310623614` 与 Tag 发布 run `50311897821` 均通过，Tag `v2.2.0` 发布成功。详见 [2.2.0 发布记录](./2026-12-18-release-2.2.0.md)。
