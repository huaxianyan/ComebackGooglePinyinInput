# 置顶快捷入口实现进度（2026-12-21）

## 当前主线

- 分支：`feat/pinned-quick-bar`，基于 `master` 的 `a1187c60`。
- 完整规则见 [置顶快捷入口设计](../research/pinned-quick-bar-design.md)，已记录到 `DECISIONS.md`。
- 实现、多路 review、单测、静态门禁、隔离测试包构建与真机验收均已完成；隔离测试包、测试应用与本地测试产物已清理，默认输入法已恢复。

## 已完成

- 数据模型：快捷工具栏目录扩展为 7 个入口，新增简繁切换独立入口并默认置顶；`pinned` 独立存储，保留旧 `show_simplified_traditional_header_toggle` 迁移读取；置顶上限 2 个，与快捷工具栏开关互斥，保持快捷工具栏 4 个上限和至少 1 个限制。
- 设置页：快捷工具栏每行加入图钉切换按钮，已置顶项高亮并带选中语义，满 2 个后其余图钉置灰；置顶第二个入口时弹出确认对话框；移除旧「显示简繁切换按钮」设置行、契约、仓储字段和四套语言旧文案，补齐四套语言新文案与图钉图标资源。
- 输入法侧：`AccessPointsOrder` 统一解析、清洗和发布置顶状态，并注册原生入口元数据供冷启动使用；`SimplifiedTraditionalToggleKeyView` 扩为表头置顶栏控制器，复用 `AccessPointsBar` 的入口视图创建与点击监听管线，按列表顺序从右往左排列，先按功能可见性紧凑补位，再处理宽度冲突。
- 悬浮键盘：编辑入口固定在右侧槽位最左；宽度不足时仅在可见置顶项为 2 个时替换优先级最低的一项，只剩 1 个可见置顶项时优先隐藏编辑入口；宽度恢复、关闭悬浮键盘或排序变化后重新计算并恢复。
- 原生桥接：`scripts/access_point_patches.py` 为 `AccessPointsBar` 注入 `compatCreatePinnedView`、`compatBindPinnedView` 与 `compatHasSoftKeyViewListener`，由 `apply_patches.py` 自动应用；`scripts/floating_toolbar_patches.py` 在 `AccessPointsManager` 注册入口时同步登记元数据。
- 生成与门禁：重新生成 `AccessPointsOrder.smali`、`SimplifiedTraditionalToggleKeyView.smali` 及 `FloatingKeyboardCompat` 相关 smali；同步更新门禁、CI 生成物复现校验与相关单测。

## 多路 review 修正

- 原生输入法侧：`onAttachedToWindow` 与 `onDetachedFromWindow` 不再直接增删父容器子视图，初始化刷新改为 post 到 attach 完成后执行；增加注册表元数据兜底与监听器绑定缓存；缓存 Header 资源 id；修正宽度冲突隐藏后编辑入口退出时的置顶项恢复，以及原生重设简繁视图可见性时的覆盖问题。
- 设置数据侧：旧版设置备份中的 `show_simplified_traditional_header_toggle` 键保留为只读兼容项，导入不再失败，新导出不再写入；`pinned` 键存在时缺失条目不再按默认重新置顶；补齐迁移与异常 pinned 数据单测。
- 构建与门禁侧：桥接注入校验锚点唯一性；生成器桩类签名与原生类对齐；门禁增加字符串占位符一致性、繁体快捷栏文案完整性检查；CI 增加两份 smali 重新生成后的 `git diff` 校验。
- 设置交互侧：图钉改为 `IconToggleButton`，确认弹窗状态使用 `rememberSaveable`，确认阈值绑定 `MAX_PINNED`，补齐 `values-zh-rHK`、`values-zh-rTW` 快捷栏文案。
- 保留未改：设置行现有尾部三项操作在极窄屏和大字体下的密度仍沿用既有布局；未新增额外说明段落。

## 验证结果

- `:compose-runtime:testDebugUnitTest` 全量通过，覆盖置顶解析、上限裁剪、互斥、旧偏好迁移、异常 pinned 数据与旧版设置备份读取。
- 静态门禁全部通过：`verify_quick_bar_entries.py`、`verify_simplified_traditional_header_toggle.py`（源码与解码树）、`verify_chinese_copywriting.py`、`verify_comment_language.py`、`verify_generated_sources.py`、`verify_modern_settings_runtime.py`（源码与解码树）、`git diff --check`。
- 隔离测试包构建成功，使用 `python work/audit_build.py work/pinned-quick-bar-build/test.apk` 从原始 APK 重新解码打包：
  - 路径：`E:\Dev\ComebackGooglePinyinInput\work\pinned-quick-bar-build\test.apk`
  - 包名：`com.google.android.inputmethod.pinyin.floatingtest`
  - 版本：`4.5.2.193126728`（`4520387`）
  - SHA-256：`d7526e65e29e2c5ae08bf050661d82dc5cf0f3091ee50933e2a7bf6fd4a07709`
  - 可调试，签名证书为隔离审计证书 `CN=Settings Transfer Isolated Audit`，SHA-256 `1996523bfcef974ba11a1fbf1e85e9aa6589bffec538223af646f14971e849ec`。
- 构建日志存在既有资源告警（`modern_settings_dynamic_color_summary`、`modern_settings_theme_catalog_summary`、`modern_settings_theme_requires_dynamic_disabled` 缺少默认值），与本次置顶入口改动无关。
- 真机验收（2026-12-21，Pixel 10 Pro `59271FDCH002F9`，隔离测试包）：
  - 首次安装默认只置顶简繁切换；快捷工具栏展开后只显示主题、悬浮键盘、文本编辑、设置，简繁不重复出现。
  - 置顶第二个入口时显示确认弹窗；取消保持原状，确认后同步关闭快捷工具栏中的对应开关。
  - 已有 2 个置顶时其余图钉置灰，无法继续添加第三个置顶项。
  - 置顶列表排序变化后，表头置顶项按新优先级从右往左排列；原生快捷工具栏选择弹窗关闭后顺序保持一致。
  - 密码输入时简繁入口按自身可用性隐藏，其余置顶项紧凑补位。
  - 悬浮键盘开启后编辑入口出现在右侧槽位最左；表头宽度充足时可同时显示编辑入口与 2 个置顶项；用临时窄显示宽度 `480x1070` 触发宽度不足时，编辑入口替换优先级最低的简繁置顶项，保留编辑入口与更高优先级置顶项，测试后已恢复 `1080x2410`。
  - 悬浮键盘开启时单手入口隐藏，简繁置顶项紧凑补位；关闭悬浮键盘后恢复显示。
  - 切到英文表头时置顶槽位全部消失，切回中文表头后按原配置恢复。

## 2026-12-21 补充：置顶项配色约束

- 用户补充：置顶入口的配色沿用原简繁开关要求，简繁取消置顶后不再套用该特例。
- 表头置顶项复用 `HeaderTab.PrimeIcon` 的 tag 与背景，并移除子项 `AccessPointBackgroundView` 的按压态，避免与表头整槽高亮叠加；置顶图标透明度读取原生 Header 图标的 `ImageView` image alpha 后写入置顶项 image alpha，不再读取或覆盖 `View.alpha`。
- 简繁文字透明度仅在简繁入口处于置顶状态时设置，未置顶恢复为 1；旧开关迁移读取改用 `AccessPointsOrder.readLegacyToggle`，与原生偏好文件一致。
- 重新生成 `patches/smali/SimplifiedTraditionalToggleKeyView.smali`、`patches/smali/AccessPointsOrder.smali` 并重建隔离测试包，SHA-256 `a51564f6fab85deade3dc06a122e4eacac8ca46964f9769c0b87fddca67866cc`。
- 真机复核：双置顶表头简繁、文本编辑与语音文字/图标像素颜色一致（浅色主题均为 `rgb(115,115,115)`）；取消简繁置顶后表头只保留文本编辑与语音。

## 2026-12-21 补充：未置顶简繁快捷工具栏入口

- 通过 `access_point_patches.py` 注入普通快捷工具栏样式 `SimplifiedTraditionalAccessPoint`、矢量图标 `ic_access_point_simplified_traditional` 与字符串资源，并加入 `init_access_points`；`SimplifiedTraditionalAccessPointHandler` 由 `GoogleInputMethodService` 注册。
- 点击入口通过隐藏的原生表头简繁按钮触发转换，成功时收起工具栏；只有当前表头存在简繁控制器时才在 `AccessPointsOrder.apply` 中保留该入口，英文等无简体/繁体表头的键盘不显示，点击失败返回 `false` 不收起。
- 未置顶入口视觉与表头简繁按钮一致：`AccessPointsBar` 绑定后由 `SimplifiedTraditionalToggleKeyView.bindAccessPointEntry` 在原图标位叠加 `softkey_header_action_label` 的「简 / 繁」原生标签并隐藏图标，文字随当前模式更新，图标不可见但保留位置与按压反馈。
- 修复快捷工具栏复用入口视图的残留样式：`bindAccessPointEntry` 在所有入口绑定到复用的 `SoftKeyView` 时，非简繁入口会移除自定义标签、清理映射并恢复原图标，避免简繁置顶后原槽位显示残留「繁」并遮盖文本编辑入口。
- 整体复核修复：工具栏标签同步改由 `SimplifiedTraditionalToggleKeyView` 在自身 `onPreDraw` 中统一刷新静态弱引用映射，不再使用内部类监听器；生成器改为打包全部编译 class、显式 UTF-8，`apply_patches.py` 收集内部类，CI 生成物 diff 改为通配并覆盖 `SimplifiedTraditionalAccessPointHandler`。`QuickBarSetting.resolve` 与 `AccessPointsOrder.normalize` 在异常配置导致 0 个快捷栏开启项时恢复第一个未置顶项为开启，并补了对应单测；`isLegacyEntryPinned` 增加读取异常回退，标签创建成功后才隐藏原图标；解码树门禁补查入口绑定钩子、管理钩子与内部类引用。
- 重新生成 smali 并构建隔离测试包，SHA-256 `d0e2f4a1ca7f0260c70da092d2c1544924d9de2b3be92bde02342212af7a1e08`。Compose 单测 `:compose-runtime:testDebugUnitTest` 通过，全部静态与解码树门禁通过；真机复核置顶剪贴板 + 简繁后展开快捷工具栏显示主题、悬浮键盘、文本编辑、设置，无残留「繁」。
- 真机复核：简繁未置顶且快捷工具栏开关开启时，中文键盘展开工具栏出现「简 / 繁」文字入口，样式与表头置顶简繁按钮一致；点击「简」后切为繁体并收起工具栏，再次展开显示「繁」，点击又切回简体；切到英文键盘时不显示该入口，切回中文后恢复显示。简繁与剪贴板置顶时展开工具栏只显示其余快捷入口，文本编辑图标正常，不再出现残留「繁」；简繁取消置顶后复用槽位正确显示「简」。`verify_simplified_traditional_header_toggle.py` 对源码、解码树和打包 smali 的检查均通过。

## 2026-12-21 纠正：置顶栏覆盖全部 prime 表头

- 用户指出：置顶快捷入口栏属于整个键盘的通用逻辑，简繁切换入口沿用原版可用范围。此前「英文表头不新增槽位」的理解错误，已发布的 `2.2.2` 仍包含旧行为。
- 共享 `patches/res/layout/keyboard_prime_header_inner.xml` 在原语音槽位左侧加入 GONE 状态的 `key_pos_header_pinned_host` 承载视图；中文表头继续使用原生 `key_pos_header_sc_tc_toggle` 槽位。
- `SimplifiedTraditionalToggleKeyView` 仅在自身 id 为原生简繁槽位时把 `access_point_simplified_traditional` 计入可见置顶项、绑定原生标签和响应工具栏入口；英文、手写等共享表头只挂载其余有效置顶项，语音槽位与原生简繁可用范围不变。
- 静态门禁、生成源同步、快捷入口契约、中文文案、表头平台契约与解码树校验均通过；隔离测试包真机复核：置顶「简繁切换 + 主题」时中文表头两者都显示，英文表头只显示主题且英文快捷工具栏无「简」；未置顶简繁且快捷工具栏开关开启时，中文工具栏显示「简」，英文工具栏不显示。
- 用户确认按 `2.2.3` 以问题修复归类发布；修复分支 `fix/pinned-bar-all-headers` 已合入 `master`，发布与复核记录见 [2026-12-22-release-2.2.3.md](2026-12-22-release-2.2.3.md)。

## 清理与下一步

- 已卸载 `com.google.android.inputmethod.pinyin.floatingtest` 与 `com.google.android.inputmethod.pinyin.floatingcardfixture`；默认输入法恢复为 `com.catchingnow.madamada/.ime.MadamadaInputMethodService`，正式包 `com.google.android.inputmethod.pinyin.compat` 未改动。
- 已删除设备侧临时文件与本轮本地测试产物（测试包构建目录、截图、测试偏好文件）；显示尺寸已恢复 `1080x2410`，密度与字体缩放保持默认。
- 本轮真机验收未发现待修复问题，随后已按 `2.2.2` / `4520435` 合并 `feat/pinned-quick-bar` 到 `master` 并完成正式发布与线上资产复核，记录见 [2026-12-21-release-2.2.2.md](2026-12-21-release-2.2.2.md)。
