# 置顶快捷入口设计（2026-12-21）

## 目标

把键盘表头快捷入口改为整个键盘通用的置顶快捷入口栏，最多置顶 2 个入口。中文表头复用原简繁切换按钮槽位；英文、手写等共用标准表头的键盘接入置顶承载槽位。简繁切换移入快捷工具栏入口目录并默认置顶，但自身可用范围保持原版：只在原本提供简繁切换按钮的中文表头显示。所有入口的显示仍按各自功能条件判断。

## 入口目录与状态

快捷工具栏目录在现有 6 个入口之外增加简繁切换，共 7 个入口。简繁切换使用独立的入口标识，不复用原生快捷栏入口 id。

每个入口有三种状态：

- 关闭：既不在快捷工具栏显示，也不置顶。
- 快捷工具栏：参与快捷工具栏显示，保持最多 4 个、至少 1 个开启的限制。
- 置顶：显示在表头置顶栏，不显示在快捷工具栏，不占快捷工具栏的 4 个名额。

置顶与快捷工具栏开关互斥：

- 置顶入口时自动关闭该入口的快捷工具栏开关。
- 开启快捷工具栏开关时自动取消该入口的置顶。
- 最后一个开启的快捷工具栏入口不能直接改为置顶，保持至少保留 1 个快捷工具栏入口的限制。
- 快捷工具栏已开启 4 个时，置顶项不能切回快捷工具栏。
- 取消置顶后入口保持关闭，需要用户再手动开启快捷工具栏开关。
- 最多置顶 2 个。已经有 2 个置顶项时，其他未置顶入口的图钉按钮置灰。

原有入口的默认开启状态与顺序保持不变。简繁切换默认置顶，默认不占快捷工具栏名额。旧用户曾关闭「显示简繁切换按钮」时，迁移为未置顶且关闭。旧设置键保留读取用于迁移，不再出现在现代设置界面。

## 设置页交互

- 从「键盘 → 按键」移除「显示简繁切换按钮」选项。
- 快捷工具栏设置页每行保留开关、上移、下移，并新增图钉按钮。
- 已置顶行仍保留在列表中，可以继续调整顺序。
- 设置页允许调整顺序后，第一、第二置顶按快捷工具栏列表顺序确定，列表靠前的置顶项优先级更高。
- 已有 1 个置顶项时，点击其他入口的图钉按钮先弹出确认对话框，确认后才置顶第二个入口并关闭该项的快捷工具栏开关。
- 置顶第一个入口、取消置顶、调整顺序不弹确认对话框。
- 已有 2 个置顶项时，其余图钉按钮直接置灰，不弹对话框。

确认对话框文案：

- 标题：`置顶第二个入口？`
- 正文：`开启悬浮键盘且键盘顶部宽度不足时，编辑按钮会暂时替换排在后面的置顶项，关闭悬浮键盘或宽度足够后恢复显示。`
- 按钮：`取消`、`置顶`

## 表头布局

- 置顶栏属于整个键盘的通用逻辑。使用 `keyboard_prime_header_inner` 或 `keyboard_prime_header_inner_chinese` 的 prime 表头（中文、英文、手写等）都支持置顶。中文表头复用原简繁按钮槽位；共用 `keyboard_prime_header_inner` 的表头在原语音槽位左侧加入 GONE 状态的置顶承载视图，原生语音映射和可见槽位不变。
- 简繁切换入口遵守原版可用范围：只在原本带 `key_pos_header_sc_tc_toggle` 的中文表头（拼音 26 键、9 键、笔画）显示；未置顶时其快捷工具栏入口也只在中文键盘出现。英文、手写等原本没有简繁切换的表头不显示该置顶项与快捷工具栏入口，其余有效置顶项照常显示。
- 置顶项从右往左排列，列表靠前的优先级更高、位置更靠右，列表靠后的优先级更低、位置更靠左。
- 先按各入口自身功能条件确定可见项。被自身条件隐藏的入口不占位，后面的可见置顶项自动向右侧紧凑补位。
- 同一时刻最多显示 2 个置顶项，不预留空槽位。
- 置顶项的图标、点击行为和状态与原快捷工具栏入口或简繁切换保持一致。

悬浮键盘开启时，编辑入口按以下顺序参与布局：

1. 先确定全部可见置顶项。
2. 尝试把悬浮键盘编辑入口放在可见置顶项左侧。
3. 宽度足够时，编辑入口和全部可见置顶项同时显示。
4. 宽度不足时，编辑入口临时替换优先级最低、也就是最靠左的可见置顶项。
5. 只替换一个置顶项，配置保留。关闭悬浮键盘、宽度恢复或排序变化后按新顺序重新计算并恢复显示。
6. 只剩一个可见置顶项时，编辑入口和该置顶项可以同时放下，不触发替换。

不做设备能力预检，也不按系统显示大小限制置顶数量。布局时按实际可用宽度决定是否触发临时替换。

## 数据与实现边界

- 快捷工具栏和置顶配置继续由 `floating_keyboard_preferences` 共享给设置页和输入法进程。
- 现有 `shortcuts` 字符串格式需要保持旧数据可解析，置顶状态使用独立键保存，或扩展格式时同时兼容旧版两段格式。实现前先用门禁固定读写两端的契约。
- 简繁切换的旧偏好保存在默认 SharedPreferences，迁移读取要区分「用户主动关闭」和「新用户使用默认值」。
- 表头需要从单简繁视图改为可容纳多个置顶项的容器或槽位管理逻辑，并复用快捷工具栏入口的行为处理。
- 表头置顶项与悬浮编辑入口的可见性和宽度冲突由 `SimplifiedTraditionalToggleKeyView` 统一管理，中文原生槽位与共享隐藏承载视图共用控制器，但只有中文原生槽位提供简繁切换项与工具栏入口；`FloatingKeyboardCompat` 继续负责编辑入口的创建、宽度跟随和左侧位置。宽度不足时由置顶控制器临时隐藏最低优先级的可见置顶项。
- 删除旧简繁界面选项后，同步清理或调整对应设置契约、字符串、单测和门禁。旧偏好键仍保留迁移读取。

涉及的主要文件：

- `modern-settings/compose-runtime/src/main/kotlin/com/google/android/inputmethod/pinyin/modernsettings/compose/QuickBarSetting.kt`
- `modern-settings/compose-runtime/src/main/kotlin/com/google/android/inputmethod/pinyin/modernsettings/compose/QuickBarSettingsScreen.kt`
- `modern-settings/compose-runtime/src/main/kotlin/com/google/android/inputmethod/pinyin/modernsettings/compose/KeyboardSettingsScreens.kt`
- `modern-settings/compose-runtime/src/main/kotlin/com/google/android/inputmethod/pinyin/modernsettings/compose/LegacySettingsRepository.kt`
- `patches/java/com/google/android/inputmethod/pinyin/SimplifiedTraditionalToggleKeyView.java`
- `patches/java/com/google/android/inputmethod/pinyin/FloatingKeyboardCompat.java`
- `patches/java/com/google/android/inputmethod/pinyin/AccessPointsOrder.java`
- `patches/res/layout/keyboard_prime_header_inner.xml`
- `patches/res/layout/keyboard_prime_header_inner_chinese.xml`
- `scripts/verify_quick_bar_entries.py`
- `scripts/verify_simplified_traditional_header_toggle.py`
- `scripts/verify_modern_settings_runtime.py`
- `scripts/generate_simplified_traditional_toggle_smali.py`

## 验证计划

- 单测覆盖 `QuickBarSetting` 的旧数据解析、置顶状态读写、顺序变化、互斥切换、最多 2 个置顶、快捷工具栏至少 1 个和简繁旧偏好迁移。
- 静态门禁覆盖入口目录两端一致、旧简繁设置行移除、置顶确认文案、置顶与快捷工具栏互斥、悬浮编辑入口替换规则，以及四套语言字符串完整。
- 隔离测试包真机验证：默认置顶简繁；置顶第二个时的确认弹窗与取消分支；第三个图钉置灰；列表排序改变置顶优先级；功能自身隐藏时的紧凑补位；悬浮键盘宽度足够与不足两种布局；编辑入口替换和恢复；中文与英文表头都按有效置顶项显示，简繁入口只在原有中文表头与中文快捷工具栏出现。
- 真机验证后卸载隔离测试包和测试夹具，恢复默认输入法，清理设备与本地临时产物。
