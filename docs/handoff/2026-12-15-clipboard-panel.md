# 剪贴板面板界面重做（2026-12-15）

## 界面

按 `work/proto/clipboard3.html` 的定稿原型实现到 `ClipboardPanelCompat`：

- 顶部栏 48 dp：剪贴板矢量图标 + 标题「剪贴板」，右侧垃圾桶与关闭两个 40 dp 圆形图标按钮，下方 16 dp 内缩 1 dp 分隔线。
- 内容按「已固定」「最近」两段分组，双列圆角卡片网格（12 dp 圆角、8 dp 间距、同排等高、文本 14 sp 两行截断）。固定项在卡片右上角显示图钉图标，不再用圆点或文字标签。
- 长按卡片：卡片加主题色描边与高亮填充，胶囊操作条锚定在卡片正下方并与卡片左边缘对齐（图钉、删除、取消三个 36 dp 圆形图标按钮）。悬浮模式按容器累计缩放换算坐标与尺寸，下方空间不足时操作条翻到卡片上方，纵向与横向都钳制在容器内；点其他卡片或空白处收起菜单。
- 垃圾桶进入删除模式：左侧返回箭头退出，标题「已选 N 项」，右侧「全部清空」与「确定」（未选中时置灰）。「全部清空」先弹出面板内确认层「清空全部历史记录？」「包括已固定的条目，清空后无法恢复。」，取消保留列表与删除模式，确认后清空并退出删除模式。卡片右上角显示选择圆圈，选中后为实心圆加对勾，同时卡片描边高亮。返回键先取消清空确认或退出删除模式，面板保持打开。
- 空状态：56 dp 圆形底 + 剪贴板图标 + 「复制的文字会显示在这里」。
- 掩码条目（密码框内全部条目，或带来源敏感标记的旧条目）在卡片右侧居中放置眼睛按钮，点击切换该条明文显示；点卡片仍提交原文；面板关闭后全部恢复掩码；进入删除模式时右侧改为选择圆圈，不显示眼睛。已固定且掩码的卡片在卡片右侧并排显示图钉与眼睛。密码框判定与掩码复用 `SensitiveClipboardCompat.isPasswordEditor/mask`。
- 编辑框切换：`PinyinIME.onStartInput` 通知 `ClipboardPanelCompat.onEditorChanged`，面板显示中切到其他输入框（含密码框）立即隐藏并恢复 autofill 宿主；下次打开按新输入框重算掩码。`refresh()` 同时重算掩码、保留有效的选中/明文揭示状态并清理失效的菜单锚点。
- 输入视图重建：`FloatingKeyboardCompat.onCardRebuilt()` 先调用 `ClipboardPanelCompat.hide()` 清理；`isShowing()` 要求面板与宿主均已附着窗口，避免旋转、主题或悬浮切换后的旧视图状态吞掉第一次点击与返回键。
- 单手模式：`keyboard_holder` 窄于 `keyboard_area` 时，面板在 `keyboard_area` 未缩放时按 `keyboard_holder` 的位置与尺寸设置布局参数，并监听 `keyboard_area` 布局变化重算边界与列宽；悬浮模式继续继承原容器缩放。
- 标题栏改为 FrameLayout：关闭按钮复用 `ClipboardDismissAlign`，参考视图顺序与快捷粘贴候选的关闭键一致（`softkey_hide_keyboard`、`key_pos_del`、`key_pos_move_cursor`、`key_pos_header_voice`），找不到时回退到右侧 6 dp，垃圾桶按钮紧随其左 44 dp；删除模式标题行左缩进 2 dp，使返回箭头与普通模式图标的字形左缘一致；标题取消字体额外内边距后上移 0.75 dp，使文字与图标的视觉中心一致。
- 敏感内容按调研模型处理：来源带 `EXTRA_IS_SENSITIVE` 的剪贴内容不写入历史，只记长度日志（复用 `SensitiveClipboardCompat.isSourceSensitive`，保留 API 24 保护）；目标为密码框时面板内所有条目按圆点掩码显示（长度上限 32），点击仍提交原文；`VISIBLE_PASSWORD` 不强制掩码；掩码卡片带通用无障碍描述。
- 剪贴板历史总开关：设置页剪贴板页顶部新增开关（偏好键 `enabled`，默认开启）；关闭时 `ClipboardHistoryCompat` 立即移除剪贴板监听并停止捕获，已有历史保留，重新开启立即恢复监听。设置页「清空剪贴板历史」先弹 Material 3 `AlertDialog` 确认（中英文成对，提示包含固定项）。
- 容量上限：设置页提供 20/50/100/200 条四档（偏好键 `capacity`，默认 50），保留时长与容量上限均以一行显示当前值，点击后弹出单选对话框选择，交互与备份页的间隔/份数一致；每次捕获超过上限时从最旧未固定项依次淘汰，设置页调低上限时立即裁剪并写盘。「永久保留」只关闭时间过期，容量淘汰仍生效，历史体积不会随长期使用增长。固定项按既定语义不参与容量淘汰；全部固定项占满上限时新剪贴不再写入。
- 设置入口：剪贴板设置页挂在顶层「增强功能」页（与悬浮键盘、快捷工具栏、内联自动填充同页）；页底提供「快捷工具栏设置」跳转行，返回键回到剪贴板页。
- 云端备份排除：`AndroidManifest.xml` 增加 `fullBackupContent` 与 `dataExtractionRules`，两个 xml 均排除 `sharedpref` 域 `clipboard_history_preferences.xml`，使剪贴板历史不进入 Android Auto Backup 与设备迁移（原 `BackupAgent` 只备份默认 `_preferences` 文件）。
- 面板打开期间把内联 autofill 宿主 `HeaderPlatformHostView` 设为 `INVISIBLE`（其芯片在独立 Surface 上，会压住面板），关闭时恢复原可见性。用 `GONE` 会让头部控制器清空芯片且无法恢复。
- 颜色全部从键盘主题取色：正文色来自候选标签颜色，卡片、分隔线、次要文字为正文色叠加透明度，强调色沿用正文色，勾号颜色取自面板背景采样，不写死颜色。

## 资源与钩子

- `scripts/access_point_patches.py` 新增 `ic_clipboard_panel_pin/trash/close/back/check/eye/eye_off` 矢量图标。
- `FloatingKeyboardCompat.onBackKey` 改为调用 `ClipboardPanelCompat.handleBack()`，`onCardRebuilt` 调用 `ClipboardPanelCompat.hide()`；`PinyinIME.onStartInput` 注入 `ClipboardPanelCompat.onEditorChanged(EditorInfo)` 调用；`apply_patches.py` 写入备份排除资源与 manifest 属性。
- 调试广播接收器在 API 33+ 用 `RECEIVER_EXPORTED` 三参注册且受 `ApplicationInfo.FLAG_DEBUGGABLE` 门控，注册成功后才置 `triggerInstalled`。

## 真机验证（测试页 `field=plain`）

- 列表、已固定图钉、双列网格与等高对齐。
- 长按菜单锚定位置、固定切换（偏好 `pinned` 变化且条目跨分组移动）、点其他卡片不误粘贴。
- 删除模式未选与已选两态、确定删除、全部清空、返回键退出删除模式。
- 新实现在浅色、深色键盘主题下列表与删除模式的取色、勾号对比度。
- 重做后复测红色主题（surface `#b71c1c`）、蓝色主题（`#0d47a1`）、动态颜色（系统深色下 `#0d0e12`）面板取色正常。

- 密码框：全部条目掩码为圆点（长文本截到 32 个），点击提交原文（`commit length=11`），内联 autofill 芯片打开面板时隐藏、关闭后恢复。
- 敏感来源剪贴：日志 `capture skip sensitive length=16`，历史偏好条目数与文本均未变化。
- 悬浮卡片模式：面板继承缩放，点选提交、长按菜单锚定位置正常。
- 横屏（停靠与悬浮卡片的停靠卡片两种）：面板与卡片完整显示。

- 掩码卡片眼睛按钮：显示明文、再点收回、面板关闭后重置、点卡片提交原文（`commit length=11`）。
- 标题栏对齐：关闭按钮中心与删除键列中心一致（994 px）；普通模式图标与文字视觉中心差 0.5 px，删除模式返回箭头与文字中心差 1 px，两模式图标与标题起始位置一致；深色主题下眼睛与图钉正常。

- 过期与重启：48 小时前未固定条目打开面板时被清理，固定条目保留，最近条目保留；强制停止输入法进程后条目仍在。
- 单手模式：面板按 `keyboard_holder` 边界定位。右手模式面板从 x=143 起宽 936 px，左侧单手侧栏可见；左手模式面板从 x=0 起宽 936 px，右侧侧栏可见；点选粘贴（`commit length=11`）与关闭正常。
- 普通停靠与悬浮卡片回归：停靠仍铺满容器，悬浮仍继承卡片缩放。
- 评审修复后复测：
  - 停靠普通输入框打开面板（`masked=false entries=10`），点密码框后 `onEditorChanged` 立即隐藏面板并弹出密码键盘（`rv4.png`）；重开面板显示全部圆点掩码与眼睛按钮（`masked=true`，`rv5.png`）。
  - 面板打开时旋转到横屏：配置重建后旧面板已清理且不残留状态，横屏下广播切换一次即可打开横屏面板（`rv6.png`、`rv7.png`），返回键关闭面板且键盘保持显示，随后恢复竖屏并重新进入普通停靠面板（`rv8.png`）。
  - 悬浮卡片：长按底部卡片，操作条按卡片缩放换算并对齐卡片左缘，因底部空间不足翻到卡片上方且完整可见（`rf5.png`）。
  - 面板删除模式点「全部清空」：出现不透明确认卡片（`rc4.png`），点「取消」保留 10 条历史与删除模式（`rc5.png`），确认后清空并回到空状态（`rc6.png`）。
  - 设置页剪贴板页：顶部显示「记录剪贴板历史」开关（`ms2.png`）；关闭后写 `enabled=false` 并立即停止捕获（测试页发布 `copytest2` 后历史未增加），重新开启后同进程立即捕获 `copytest3`；「清空剪贴板历史」弹确认对话框（`ms4.png`），取消保留条目，确认后 `entries=[]`。
  - 容量上限（横屏设置页 `ms5.png`）：测试页逐个发布 25 条 `cap01`..`cap25` 后历史 25 条；设置页改选 20 条后写入 `capacity=20`，历史立即裁为最新的 `cap06`..`cap25` 共 20 条。切到「永久保留」（`retention_ms=0`）后再发布 `cap26`，历史保持 20 条，`cap06` 被自动淘汰，`cap26` 入库。
  - 弹窗选择（`work/verify_clip_picker.py`）：剪贴板页显示「保留时长 / 1 小时」「容量上限 / 50 条」两行（`clip_picker_rows.png`）；点保留时长弹出 1 小时/6 小时/24 小时/永久保留对话框（`clip_retention_dialog.png`），选永久保留后写入 `retention_ms=0`；点容量上限弹出 20/50/100/200 条对话框（`clip_capacity_dialog.png`），选 20 条后写入 `capacity=20`。
  - 敏感来源（API 36 设备）：测试页发布带 `EXTRA_IS_SENSITIVE` 的 16 字符剪贴，日志 `capture skip sensitive length=16`，历史未出现敏感文本；此前普通剪贴仍正常入库。
  - 备份排除：`aapt2 dump xmltree` 确认最终 APK 的 `AndroidManifest.xml` 带 `fullBackupContent` 与 `dataExtractionRules`，对应 `res/xml/clipboard_backup_rules.xml` 与 `res/xml/clipboard_data_extraction_rules.xml` 均排除 `sharedpref` 的 `clipboard_history_preferences.xml`。
  - 门禁与构建：四路评审后重建隔离审计包通过；`verify_clipboard_safety.py`、`verify_target34.py`（收紧后的结构化调试接收器校验）、`verify_generated_sources.py`、`verify_quick_bar_entries.py`、`verify_chinese_copywriting.py`、`verify_comment_language.py`、`verify_modern_settings_runtime.py`、`test_sensitive_clipboard_compat.py` 全部通过。
  - 设置架构（真机脚本 `work/verify_enh_nav.py`）：首页顺序与「增强功能」四个入口正确；外观与布局不再包含悬浮键盘三行和快捷工具栏配置行，只剩主题、单手模式、快捷工具栏设置跳转行、键盘高度。从剪贴板、悬浮键盘、主题、外观与布局四处点击「快捷工具栏设置」均打开快捷工具栏页，按返回键回到各自来源页；`SettingsNavigationTest.quickBarJumpReturnsOriginPage` 同步覆盖返回栈。

## 范围外

- 图片条目。

## 评审遗留（2026-12-16 已处理，见 [2026-12-16 交接](./2026-12-16-clipboard-leftover-fixes.md)）

- 单条文本长度与偏好文件总大小无上限，`save()`/`load()` 在主线程序列化整份 JSON。
- `ClipboardPanelCompat.service` 仍为静态强引用，未在服务销毁钩子显式清空。
- 面板内中文文案未下沉为双语资源（设置页新增文案已中英文成对）。
- 剪贴板历史与面板状态机仍主要靠源码门禁与真机测试页验证，没有宿主进程自动化测试，也没有把剪贴板场景并入 `run_floating_card_device_test.py`。

## 第二轮评审修复（2026-12-16）

- 悬浮键盘开关在无单手能力设备上开启时不再因 `setOneHandedModeIndex(0)` 抛异常。
- 设置页冷启动修改容量或保留时长时由 `ClipboardHistoryPruner` 直接裁剪已存条目，不依赖 IME 进程监听器；Java 侧监听器补 `KEY_RETENTION` 即时裁剪、取消固定与去重后裁剪、容量档位归一、条目 ID 单调递增、损坏条目逐条跳过、`current` 发布顺序与 volatile 字段。
- `SettingsRouteStack.push` 对重复当前路由短路；清空确认对话框改 `rememberSaveable`；清空确认文案补齐不可恢复说明；英文快捷工具栏跳转标题统一为 `Toolbar shortcut settings`。
- 门禁加强：备份排除校验偏好文件名一致并覆盖 backup/cloud/device-transfer；快捷工具栏跳转逐文件精确断言与首页顺序、导航测试名；README 悬浮键盘路径与设置首页截图更新。
- 本轮无实机，验证以门禁、Compose 单测、隔离审计构建与 CI 为准。

## 合并与 CI

- `feat/clipboard-panel` 已合并进 `master`（`a8342aaf`），后续提交 `62cc7cfa` 修正 `verify_target34.py` 门禁：面板的调试广播接收器在 API 33+ 用 `RECEIVER_EXPORTED` 三参注册，旧 API 跳过注册，门禁允许这处带标志的接收器并校验标志与 SDK 判断。
- 推送 `master` 后 GitHub Actions 构建与全部门禁通过（run 49586738879）。
- 后续修正单手模式面板范围（`6c164262`），CI run 49591343793 通过。
- 四路 reviewer（语义与状态机 / 数据与生命周期 / 测试与门禁 / 对外可见与发布风险）评审后按确认的阻塞项修复，并补上设置页总开关与清空确认，提交 `c9a3df27` 推送到 `master`，CI run 49605975108 通过。

## 门禁

- `scripts/verify_clipboard_safety.py` 已加强：扫描面板、历史、快捷栏处理器、敏感规则与设置页源码；钉住只存应用私有存储、无网络或外部存储访问、云端备份排除存在、日志不直接写剪贴内容（只允许长度）、历史层复用 `SensitiveClipboardCompat.isSourceSensitive` 与按 `capacity` 淘汰、面板层复用 `isPasswordEditor`/`mask` 与 `hideText && !isRevealed` 渲染规则、敏感规则保留 0x80/0xe0/0x10 密码变化与 32 上限且不含 0x90、设置页保留 `enabled` 开关、`capacity` 选项与清空确认、入口挂在「增强功能」而不在输入或外观页、页底保留快捷工具栏跳转行。
- `scripts/verify_target34.py` 从跨文件子串匹配改为解析 `ClipboardPanelCompat.installDebugTrigger` 方法体：要求 `FLAG_DEBUGGABLE` 的 `const/4 0x2`、`and-int`、`if-nez` 早退先于动作构造，`SDK_INT` 的 `0x21` 判断早退先于 `registerReceiver`，且三参注册的 flags 寄存器来自值为 `0x2` 的常量、无二参注册路径。
- `scripts/generate_floating_keyboard_smali.py` 编译源加入共用的 `SensitiveClipboardCompat.java`，不额外输出该类 smali。
- 测试页新增 `copyText` 启动/复用参数用于可靠写普通剪贴板（仅日志记长度），`sensitiveClip` 在 `onNewIntent` 与延迟后发布，`--ez sensitiveClip true` 路径已复测。

## 截图

- `work/cp1/y1.png`：浅色列表（双列卡片、图钉、标题栏图标）
- `work/cp1/z3.png`：浅色长按菜单锚定与选中描边
- `work/cp1/y4.png`：删除模式未选
- `work/cp1/y5.png`：删除模式已选 2 项
- `work/cp1/y11.png`：空状态
- `work/cp1/z6.png`：深色列表
- `work/cp1/z7.png`：深色删除模式
- `work/cp1/pw3.png`：密码框掩码（无芯片遮挡）
- `work/cp1/pi1.png`、`work/cp1/pi3.png`：密码框芯片打开前与面板关闭后
- `work/cp1/fl2.png`、`work/cp1/fl4.png`：悬浮卡片模式面板与长按菜单
- `work/cp1/ls5.png`：横屏停靠面板
- `work/cp1/ez1-panel.png`：密码框掩码列表与右侧眼睛按钮
- `work/cp1/ez2-top.png`：单条显示明文（眼睛切开态）
- `work/cp1/ez4-top.png`：删除模式标题栏（返回箭头与文字对齐）
- `work/cp1/ez5-panel.png`：深色主题下的掩码列表
- `work/cp1/th3.png`、`work/cp1/th4.png`、`work/cp1/th6.png`：红色、蓝色、动态颜色主题面板
- `work/cp1/oh7.png`：右手单手模式面板（左侧栏可见）
- `work/cp1/oh9.png`：左手单手模式面板（右侧栏可见）
- `work/cp1/oh10.png`：普通停靠回归
- `work/cp1/oh11.png`：悬浮卡片回归
- `work/cp1/rv4.png`、`work/cp1/rv5.png`：切换密码框后面板隐藏与重开全掩码
- `work/cp1/rv6.png`、`work/cp1/rv7.png`：旋转重建后面板清理与横屏面板
- `work/cp1/rf5.png`：悬浮卡片底部长按菜单上翻
- `work/cp1/rc4.png`、`work/cp1/rc5.png`、`work/cp1/rc6.png`：面板清空确认、取消与清空后空状态
- `work/cp1/ms2.png`、`work/cp1/ms4.png`：设置页剪贴板总开关与清空确认弹窗
- `work/cp1/ms5.png`、`work/cp1/ms6.png`：旧行内单选交互取证，已被弹窗选择验证（`clip_picker_rows.png`、`clip_retention_dialog.png`、`clip_capacity_dialog.png`）取代
- `work/cp1/nav_input.png`：旧「输入设置」入口截图，已失效
- `work/cp1/enh_home.png`：首页新增「增强功能」大类及顺序（输入设置 → 键盘 → 增强功能 → 词典与备份 → 其他）
- `work/cp1/enh_page.png`：增强功能页（剪贴板、悬浮键盘、快捷工具栏、内联自动填充）
- `work/cp1/enh_appearance.png`：外观与布局页只剩主题、单手模式、快捷工具栏设置跳转行、键盘高度
- `work/cp1/enh_clipboard_jump.png`、`work/cp1/enh_floating_jump.png`、`work/cp1/enh_theme_jump.png`：剪贴板、悬浮键盘、主题页的快捷工具栏设置跳转入口
