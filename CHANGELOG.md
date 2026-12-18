# Changelog

## [2.2.1] - 2026-12-18

### Fixed

- 剪贴板面板按钮的声音与振动改为按输入法按键声音、音量、振动开关和时长设置执行，不再沿用系统点击与触觉反馈
- 历史为空时点击垃圾桶不再进入删除模式或重建标题栏，垃圾桶初始位置靠右，左上角不再闪烁

### 验证与边界

- 隔离测试包真机验证按键声音与振动开关、空历史垃圾桶标题栏稳定性
- 版本为 `2.2.1` / `4520434`，target SDK 保持 `37`，沿用迁移签名策略：SDK 23～32 使用旧证书，SDK 33 起使用新证书

## [2.2.0] - 2026-12-18

### Added

- 剪贴板快捷入口改为历史面板：顶部栏含剪贴板图标、标题、清空图标和关闭按钮，内容按「已固定」「最近」分为双列圆角卡片网格，固定项显示图钉，空状态显示「复制的文字会显示在这里」。长按卡片展开图钉、删除和取消操作条，删除模式支持多选删除和带二次确认的全部清空
- 剪贴板历史支持固定和敏感规则：来源带 `EXTRA_IS_SENSITIVE` 的内容不写入历史。密码输入框中的历史条目全部以圆点遮蔽，可逐条点击眼睛按钮临时查看明文，再点收回。切换输入框、关闭面板或重建输入视图时清除明文显示
- 新增剪贴板设置页：提供历史总开关、清空历史、保留时长（1 小时、6 小时、24 小时、永久保留）和容量上限（20、50、100、200 条），两项列表改为弹窗单选。关闭历史后立即解除剪贴板监听并停止捕获
- 剪贴板历史限制单条正文 4096 字符、合计 65536 字符，超长截断，超出预算从最旧未固定条目淘汰，固定条目不受容量与文本预算淘汰。应用私有偏好不进入系统备份与设备迁移
- 设置首页新增「增强功能」大类，集中放置剪贴板、悬浮键盘、快捷工具栏和内联自动填充；外观与布局页保留主题、单手模式、快捷工具栏设置跳转和键盘高度。主题、单手模式、悬浮键盘和剪贴板设置页提供「快捷工具栏设置」入栈跳转，返回键回到原页面
- 应用语言声明英文、简体中文、台湾繁体与香港繁体四种，系统按应用语言设置切换输入法服务资源，剪贴板面板与快捷栏文案随应用语言显示
- 剪贴板面板跟随键盘主题取色，适配浅色、深色、自定义主题和动态配色；停靠模式铺满容器，悬浮模式继承卡片缩放，单手模式限制在 `keyboard_holder` 边界内，横屏与旋转重建后正确清理旧面板

### Changed

- 悬浮键盘横屏「跟随竖屏」的宽度直接取竖屏屏宽，不再读取持久化的宽高比，卡片高度由键盘自身测量，密码布局多出的数字行计入高度。旧 `portrait_ratio` 偏好不再读取，不作迁移
- 内联自动填充建议条请求尺寸固定为未缩放表头高度，缩放统一通过内容 view 的 surface scale 传给远端 Surface，停靠模式与悬浮缩放共用同一几何来源，并移除裁剪与手势隐藏实现

### Fixed

- 修复锁屏启动输入法读取凭据加密偏好导致的崩溃风险：锁屏阶段不读取剪贴板历史与词典相关偏好，配对补全、简繁切换键、菜单背景、自动主题、悬浮键盘缓存和内联自动填充均增加未解锁守卫
- 解锁后恢复锁屏期间延迟的状态：剪贴板历史重新开始捕获，配对补全与自动深浅主题重新读取偏好，简繁切换键和 Header 菜单背景在解锁后首次绘制时绑定偏好监听并刷新
- 修复密码键盘多出数字行或布局变化时横屏悬浮卡片底行与拖拽条被裁切、尺寸随输入过的字段变化的问题
- 修复内联自动填充在悬浮卡片缩放或较宽建议条下显示不全、被丢弃的问题
- 修复剪贴板面板在密码框、切换输入框、旋转重建和单手模式下的隐藏、定位与状态残留问题
- 修复设置页对异常剪贴板容量值显示与实际裁剪参数不一致的问题

### 验证与边界

- 剪贴板面板、设置页、应用语言与悬浮键盘完成隔离测试包真机验收，覆盖停靠、悬浮、单手、横屏、浅色与深色及红蓝和动态配色主题、密码框掩码与明文切换、敏感来源跳过、容量与保留时长裁剪、备份排除、进程重启和 Direct Boot 解锁恢复
- Compose 单测覆盖历史过期、固定条目豁免、容量淘汰、文本预算、损坏 JSON 回退和设置导航。生成物一致性、剪贴板安全、Direct Boot、悬浮宽度、内联缩放、中文排版与注释语言门禁通过
- 版本为 `2.2.0` / `4520433`，target SDK 保持 `37`，沿用迁移签名策略：SDK 23～32 使用旧证书，SDK 33 起使用新证书
- 剪贴板历史不支持图片条目。Direct Boot 解锁后，对应偏好状态在下一次键盘显示或首次输入事件时恢复

## [2.1.14] - 2026-12-12

### Fixed

- 悬浮键盘关闭（默认状态）时，键盘上方的密码管理器与自动填充建议一条也不显示。
  申请的建议区域高度上限按悬浮卡片的缩放区间计算，低于表头未缩放时实际需要的高度，
  系统拒绝每一条建议。现在区间同时覆盖未缩放与悬浮缩放两种高度。2.1.11 至 2.1.13 受影响

## [2.1.13] - 2026-12-11

### Fixed

- 导入用户词典备份不再因为个别词条整批中止。此前备份里出现单字、增补平面字、与词典已有的同名条目，
  或被引擎改写权重的条目，任意一条都会让整次导入作废
- 导入完成的提示改为只报成功条数，不再出现「跳过 M 条」
- 备份里拼音码带 `\0` 语言标记的非拼音词条（英文词等）现在会写入引擎为非拼音词准备的词典，
  与拼音词条分开存放；状态页详情新增英文词条数与文件大小
- 引擎当前读不全词库文件时，导入直接拒绝并提示先去词典状态页检查
- 拼音码里的重复语言标记、显式 `\16`、前导零与末尾孤立标记归一化后再写入，不再中止整批
- 导入失败的提示不再显示英文异常原文

### Changed

- 权重为 0 的行仍然不恢复：原生导入会把它们记成权重 1，等于让已删除的词重新参与学习。
  这条路径保持删除状态

## [2.1.12] - 2026-12-05

### Changed

- 悬浮键盘的编辑模式改由 header 里的编辑入口进入。入口是虚线选框加对角实线圆角的图标，
  放在简繁开关左边，简繁开关隐藏时跟着隐藏，取色跟随 header 按键。原先「双击拖拽条、
  按住第二下」的进入方式和卡片闲置淡出一并移除
- 编辑态按返回键只退出编辑，键盘留在原处。此前按返回会把整个键盘收起来

### Fixed

- 卡片尚未建立时不再刷新编辑入口，不再出现空指针崩溃
- 编辑手柄与入口的颜色跟随 header 按键，换主题后不再深浅不一致

## [2.1.11] - 2026-12-05

### Added

- 悬浮键盘可以按宽高比排版了：新开关「横屏跟随竖屏」，打开后横屏卡片按竖屏的宽高比收窄，
  转屏不再变成一张横铺的扁条。竖屏比例在悬浮开着时量一次记下来，竖屏本身仍是满宽，
  不开悬浮的键盘也不受影响
- 悬浮键盘显示时不再向导航栏底下延伸：导航栏改由系统垫一层中性半透明衬底，
  横屏底部不再多出一条键盘色横条，竖屏卡片下方也不再是键盘色
- 悬浮键盘：键盘变成一张可拖动的浮动卡片，按住拖拽条移动、双指或拖角缩放，
  松手后自动吸附到最近的边缘。卡片支持编辑模式（移动光标、选择、剪贴板），
  闲置一段时间后自动淡出，与单手模式互斥。大小和位置记在偏好里，重开沿用
- 快捷工具栏的入口可以自己挑：主题、单手模式、设置、文本编辑、悬浮键盘五个里最多同时开四个，
  开满后剩下的开关置灰，关掉一个才能再开一个；上下移动就在这里调整
- 悬浮键盘在快捷工具栏上有了独立入口，图标换成一张带投影的键盘卡片，原先是显示器加底座，
  读不出悬浮的意思
- 内联自动填充的建议条可以单独关闭，开关放在设置的外观与布局里，默认开启

### Fixed

- 快捷栏里的悬浮键盘入口时好时不好，开关过几次、转过屏幕之后就再也点不动。
  注册只做过一次，挂在当时的那个管理对象上；那个对象会跟着键盘重建，新建的里面没有它
- 主题向导转屏后会把刚调好的裁剪抹掉：容器尺寸一变就按打开时的取景重新摆放，
  现在改成把当前取景换算回图片坐标再放进新窗口
- 主题向导的编辑进度在进程被系统回收后全丢：重建后要么重新弹图片选择器、要么把
  正在编辑的主题重新读一遍。现在记住图片从哪来和当前的取景、步骤、透明度，重建后接着原样
- 快捷工具栏在切换悬浮键盘后少一个入口：图标位是复用的，被当成「当前项」用过的格子会被隐藏，
  之后复用它的入口就画不出来。完整渲染时逐个置回可见
- 配置文件里开着超过四个入口时（旧版本遗留、恢复备份、`adb` 直写），工具栏会照实全部画出。
  现在输入法启动时就把配置文件归一化到四个并写回，展开快捷栏时另有一道按长度截断的兜底
- 修复条目级安全快照被权重 0 的墓碑条目整份作废、写入后静默丢弃的问题。
  快照构造改为跳过权重非正的条目，与备份文本格式、恢复路径已有的判据一致

### 验证与边界

- 真机取证：11-16 起导出备份里出现多字墓碑并递增到 16 条，与条目快照停在
  11-15 16:25、文件级副本继续正常轮转的时间点对得上
- 单独编译 `DictionarySafetySnapshot` 复现：含墓碑的快照解析返回 null
- 修复只影响快照条目的取舍，词库文件、保存路径、恢复判据与原生学习权重均不变

实现与排查记录见 [2026-11-23 交接](docs/handoff/2026-11-23.md)。

## [2.1.10] - 2026-11-04

### Fixed

- 修复全新安装后首次切换到输入法时键盘崩溃的问题。引导页标题在键盘环境下的
  取值逻辑不再假设当前是引导 Activity，该页在引导 Activity 中的显示不变

### 验证与边界

- 真机全新安装清数据重走首启：引导 Activity、四布局选择器、键盘打字与
  Compose 设置页均正常，崩溃不再复现
- 修复为键盘 smali 的条件守卫，仅改变非引导 Activity 环境下的标题取值路径，
  原生输入、候选、学习权重、词典格式与触摸语义不变
- 版本为 `2.1.10` / `4520428`，target SDK 保持 37，沿用迁移签名策略

实现与排查记录见 [2026-11-04 交接](docs/handoff/2026-11-04.md)。

## [2.1.9] - 2026-10-22

### Fixed

- 修复部分设备上「切换到其他输入法」设置项缺失的问题。该项始终显示并可开关，不再受其他输入法品牌、数量或英文、语言键、表情键状态限制
- 保留该项已有设置值与未设置时的默认开启状态，原有键盘切换规则、语言键及表情键自身的依赖保持不变

### 验证与边界

- 设置入口与 Boolean 持久化的 14 项定向模块测试、完整非 Debug 审计构建及最终 DEX 核对通过
- 本机隔离包对照复现旧入口隐藏，修复后入口可见、可编辑，关闭和开启均跨设置页面重进及进程重启保存。此前临时输入法配置已恢复，审计包已清理
- GitHub Actions 隔离测试包通过，维护者转述反馈用户测试无问题，并授权合并发布。该反馈作为用户验收记录，不扩大为助手独立完成的 iQOO 或所有输入法组合测试
- 版本为 `2.1.9` / `4520427`，target SDK 保持 37，沿用迁移签名策略。原生重写继续保留在独立研究分支，发布内容仅包含设置入口修复

实现与验收记录见 [Issue #11 修复记录](docs/handoff/2026-10-22.md#issue-11切换输入法设置项缺失)。

## [2.1.8] - 2026-10-20

### Fixed

- 修复开启符号补全后，在符号中间输入拼音并退格时先删除符号的问题。组合期间优先删除拼音字母，清空拼音后保留原有整对删除规则

### 验证与边界

- 中文拼音 26 键真机回归通过，覆盖删除字母、重新输入、清空拼音和随后删除空符号对。九键、手写、英文、长按退格和第三方编辑器未追加验收
- 版本为 `2.1.8` / `4520426`，target SDK 保持 37。沿用 `2.1.7` 的迁移签名策略，SDK 23～32 保留旧证书，SDK 33 起使用新证书

实现与测试边界见 [拼音退格修复](docs/research/paired-punctuation-backspace-fix.md)。

## [2.1.7] - 2026-10-18

包含此前 `2.1.7-pre` 的 Android 17 适配，并增加设置恢复与签名迁移。原生输入、候选、学习及词典合并语义保持不变。

### Added

- 在「其他 → 设置备份与恢复」导出和导入设置及自定义主题，保留已审计配置的类型和缺失状态，词库正文继续通过独立入口备份
- 导入后按联系人、自动词库备份与 Rime 同步分组完成恢复，重新授权目录，自动功能由用户开启，Rime 自动同步沿用首次手动成功条件
- 正式迁移 APK 在 Android 13 起使用新发布证书，旧系统保留旧签名。后续纯新签名版本的升级前置条件在发布说明中明确

### Changed

- 正式版本身份准备为 `2.1.7` / `4520425`、target SDK 37。发布签名策略写入 `version.properties`，分支构建和未来 Tag 构建读取同一策略
- 从 `2.1.7-pre` 纳入 Android 17 / target 37 适配和单色「拼」字切换器图标修复，不重复计入 2.1.6 已发布的预测性返回或 16 KiB 能力
- 完整宿主只构建一次，复用同一对齐载荷验证签名字节确定性，不把重签名描述为完整重建可复现

### 验证与边界

- `2.1.7` / `4520425` 候选的一次完整 CI 构建通过，普通构建按版本策略采用迁移签名。同载荷重签名字节一致，完整发布正文与下载 APK 校验通过，尚未安装该版本码候选
- 迁移预览包的一次完整 CI 构建、成品资源与 SDK 定向证书门禁通过，SDK 23～32 验证旧证书、33～37 验证新证书。正式包名的旧签名预览版在 API 37 实机成功覆盖为新签名，UID、首次安装时间、默认输入法与启用列表保持一致
- 维护者迁移后初步试用未发现功能问题。没有采集正式词库、偏好或图片，不把元信息连续性扩大为全部内容核对
- 其他系统的签名结果属于静态校验，非空数据跨卸载恢复、联系人实际授权及主题像素观感仍未完成专项验收。此前审计包的同安装非空词库和主题恢复结果不能替代这些边界

完整升级路径与证据见 [设置备份与签名迁移](docs/research/settings-transfer-signing-migration.md) 及 [Android 17 适配调查](docs/research/android-17-api-37-investigation.md)。

## [2.1.7-pre] - 2026-10-12

target SDK 提升到 37 并完成 Android 17 适配，同时修掉输入法切换器里拼音条目显示成方块的问题。这是预发布测试包，供维护者在真机上使用数日确认后再发布正式版，输入、词典和同步语义不变。

### Added

- `scripts/verify_target37.py` 固定 target SDK 37、DCL-C 只读原生加载，以及适配前调查中判定「不涉及」的本地网络、短信、蓝牙、`screenOrientation` 与 `sun.misc.Unsafe` 项，并接入 CI

### Changed

- target SDK 由 36 提升到 37。Compose 宿主使用 `compileSdk = 37` 加 `compileSdkMinor = 2`，因为 Android 17 的平台目录带次版本号，本机只有 `platforms/android-37.2`；AGP 对 compile SDK 的警告以 `android.suppressUnsupportedCompileSdk=37.2` 知情接受
- 输入法子类型图标由彩色应用图标换成单色「拼」字矢量，笔画粗细与整体尺寸按真机实测分三轮校准
- `version.properties` 不再维护 `RELEASE_TITLE`。Release 标题改用标签本身，改动性质由正文的「新功能」与「问题修复」分节体现

### Fixed

- Android 17 输入法切换器把子类型图标渲染成约 24 dp 的单色标记，原来指向的彩色键盘 PNG 缩小后只剩方块剪影，现在显示可辨认的「拼」字

### 验证与边界

- DCL-C 实测确认回退链不可达：`nativeloader` 命名空间为 `target_sdk_version=37`，`library_path` 两段式，全部 `.so` 从只读的 `lib/arm64/` 段加载，回退段一次未用；干净重启进程后无 `UnsatisfiedLinkError`、无 `VerifyError`、无隐藏 API 拒绝、无 DCL 告警。因此未为它写补丁
- 真机为 Pixel 10 Pro（Android 17，`sdk_full=37.1`，4 KiB 页，三键导航）。按键音、首次引导三步流程和切换器图标均由用户实测确认；图标墨迹 29 × 29 px，与 Gboard「あ」的 24 × 25 px 相比大 16%
- 拼音、英文、手写、候选、符号/Emoji、剪贴板和主题的基础回归尚未执行；旋转后 IME 可见性静态判定为不适用，未做实测；`libhmm_gesture_hwr_zh.so` 的 4 KiB 对齐属独立风险项，未在此次发布处理

实现与完整边界见 [Android 17 / API 37 适配调查](docs/research/android-17-api-37-investigation.md)。

## [2.1.6] - 2026-10-11

现代设置支持预测性返回，并统一普通切页、手势及组件动效。同时包含已验收的原生 16 KiB 兼容、手写扩大及首次引导修复，不改变原有输入、词典和同步语义。

### Added

- 设置返回手势可预览真实上一页，完成时提交返回栈，取消恢复当前页。许可正文共用转场宿主，主题编辑、首次引导和 IME 按各自语义保留原路径
- 原生库迁移至可审计的 16 KiB 布局，校验 LOAD 同余、重定位、RELRO 和运行时加载，不只修改 ELF alignment 字段

### Changed

- 普通切页、顶部返回和预测性返回共用分层位移、轻微缩放及后段淡化，窗口动画引用同一组资源参数
- Material 3 固定为提供公开 Expressive 动效接口的 `1.5.0-alpha17`，保留现有 Compose `1.11.4`、BOM、Kotlin、AGP、JDK 及 min SDK 23、target SDK 36。这是预发布界面依赖，不称为稳定版
- 删除主题底部面板的内部弹簧反射，状态展开、箭头及颜色变化使用官方空间和效果动效方案
- Header 快捷动画及手写切换复用服务级动画生命周期，只对真实运动目标请求高刷新率，结束、取消及隐藏时释放
- APK 组包使用固定 ZIP 时间戳，恢复签名构建逐字节一致性

### Fixed

- 首次手写扩大不再因零高度产生 NaN 崩溃，保留正常 BODY 高度恢复，真实布局就绪后恢复原生首次动画

- 普通主题与动态配色中的「简/繁」快捷键统一复用原生 Header 图标样式及透明度，无边框时快捷面板按钮背景跟随主键盘区域，有边框时保留原背景规则
- 从键盘快捷入口切换主题后，返回直接关闭主题页，正常设置入口仍逐级返回
- 首次引导适配系统栏与摄像孔安全区，保持完成提示的布局占位，避免选择输入法后重复打开页面，并即时更新完成状态

### 验证与边界

- 统一动效测试版通过 94 项模块测试、从原始 APK 的完整重建、6,633 个旧资源 ID、成品静态门禁及真实设置子页拖动、取消和提交检查，用户认可整体效果并授权合入
- 16 KiB 模拟器实际页大小为 16384，使用 x86_64 系统及 ARM 转译验证原生库加载与基本输入，普通 4 KiB 实机回归和用户体验通过。该证据不是原生 AArch64 16 KiB 真机验收
- 手写第三版的高度恢复、首次动画和高刷观察通过，用户接受切换输入法后启动动画前很短的布局等待
- 许可正文嵌套返回、特定主题和引导窗口、最新界面依赖的完整旧 API ART、RTL、快速操作、帧时间及长期功耗没有完整专项证据，不将其表述为全部通过
- Android 17 未适配，全局预测性返回不属于本轮目标。正式发布不代为升级设备

实现与完整边界见 [统一动效](docs/research/settings-motion-unification.md)、[预测性返回](docs/research/predictive-back-migration.md)、[16 KiB 兼容](docs/research/native-16kb-compatibility.md)、[手写首次动画](docs/research/handwriting-first-animation-experiment.md) 和 [动态配色 Header 修复](docs/research/dynamic-header-color-fix.md)。

### Build

- `versionName` 为 `2.1.6`，`versionCode` 为 `4520423`，min SDK 23、target SDK 36，正式包保持原签名身份和非 Debug 状态
- 发布说明与历史 Release 统一按新功能、问题修复和改进分类，保留历史标签及资产，完整资产身份复核另记交接文档

## [2.1.5] - 2026-10-08

本版本将新设置页覆盖到全部受支持版本，统一主题、首次引导和许可证界面，同时修正「动态配色」的颜色分配和功能键显示。键盘背景、按键、文字和回车键使用成套的系统颜色，带边框与不带边框的主题保持一致，深浅色切换和系统换色沿用已有自动刷新入口。

### Changed

- 最低支持版本调整为 Android 6.0/API 23，与 Compose/AndroidX 依赖下限一致。Android 5.x 及以下不再支持，请保留此前版本
- 全部受支持版本使用 Compose Material 3 设置页，保留原有配置键、默认值和业务逻辑，旧 Preference 页不再作为正常设置入口
- 主题清单提供原生键盘预览、模式选择与浅色/深色主题分配，自定义主题的创建、裁剪和编辑使用 Compose
- 首次引导和许可证页统一为现代界面，修复 API 23 引导入口与振动预览兼容

### Fixed

- 修正动态主题的颜色角色，回车键使用系统配套颜色，减少模板颜色与系统颜色混用导致的偏淡或固定绿色现象
- 带边框主题一并改写颜色，按下态使用对应前景的 10% 状态层
- 修正动态主题中的 Shift 和退格图标掩码，保留原图、抗锯齿、独立透明度和锁定指示，禁用图标继续使用原呈现
- Android 12 起缺少语义颜色资源时使用系统 tonal palette，完整配色仍不可用时使用普通主题
- 生成主题包时正确处理 ZIP 关闭失败，替换失败时保留已有可用包

### 验证与边界

- 本设备视觉验收通过，黄红与蓝绿配色、深浅色、边框共八组的取色、生成表与操作键像素对应，换色与恢复无需手动重启输入法
- 最新实现从原始 APK 完整重建，图标模块通过真实 Android 绘制验证，原生 Shift 激活与锁定、普通与输入中退格、候选页删除、操作键按下态及关闭动态配色后的对应操作通过
- API 31 模拟器确认语义基础色资源缺失，tonal palette、解析角色与生成表一致，键盘窗口显示成功。未做该模拟器的键盘像素对照
- 独立禁用 Shift 没有正常用户可达入口，采用模块验证，不宣称完成原生操作测试。结论不扩大为全部输入功能或全部设备验证

- 新设置页沿用此前 API 23/34 模拟器入口与引导、API 23 振动预览及真机主题创建、裁剪、编辑验收，不将其扩大为所有低版本功能实测
- 组合包从原始 APK 完整重建，API 23 路由契约、主题预览桥接、Compose 单元测试及动态配色表校验通过
- 组合包在真机通过后台 Android 图标绘制与预览缓存回归：首次生成清理预览快照，未变化的色板复用缓存，预览生成不改变当前模式。未启动首次引导或操作正式包

实现与完整验证边界见 [动态配色修复](docs/research/dynamic-color-roles-fix.md)、[代码审查报告](docs/research/dynamic-color-roles-review.md)、[设置迁移研究](docs/research/high-min-sdk-settings-migration-research.md) 和 [主题创建与编辑](docs/research/compose-theme-builder-design.md)。动态配色仍默认关闭，在主题页选择该模式启用，仅 Android 12 起可用。

### Build

- `versionName` 为 `2.1.5`，`versionCode` 为 `4520407`，target SDK 36、min SDK 23，正式包保持非 Debug 和原签名身份
- Java 与生成 smali 同步，颜色角色集中定义，固定角色期望与独立 wire-format 参考检查保留
- 图标模块验证入库为 `scripts/test_dynamic_color_icons.py` 和 Android fixture，仅接受隔离审计包

## [2.1.4] - 2026-10-01

本版本新增「动态配色」主题槽位，键盘配色可以取用系统 Material You 调色板，并随系统深浅色模式自动切换。该槽位默认关闭，关闭时三个原有主题槽位的行为与之前完全一致。Google 拼音原有的输入、候选、学习、手写、分页和 Rime 同步行为均未改变，用户词典格式与既有备份、导入语义也没有改变。

### Added

- 新增「动态配色」主题槽位：按资源名读取系统语义色，改写主题包主样式表后生成 `files/dynamic_theme.zip`，深浅色各一套配色
- 系统深浅色切换与键盘弹出时都会核对调色板签名，签名变化则重建主题包并刷新键盘视图
- 取不到的系统色保留主题模板原值，单个槽位缺失不会让整包失效

### Changed

- 开启动态配色后「跟随主题」关闭并置灰，浅色、深色、固定三个槽位入口一并置灰；关闭后四行立即恢复可选，此前的选择原样保留
- 主题包改为写入临时文件后原子替换，半成品不会覆盖可用包
- 调色板签名未变时跳过造包，键盘弹出只做一次签名比较

### Fixed

- 修复升级安装后「动态配色」不生效。槽位初始化此前用一个一次性标志判断，而从 2.0.1 起就装过本应用的设备该标志早已置位，初始化被整体跳过，新增的动态槽位键从未写入，键盘因此退回内置默认主题。改为逐键补齐缺失的槽位键，已存在的键一律不覆盖。全新安装不受影响，首发验收走的是全新安装，所以没有暴露这个问题
- 槽位值为空时不再写入生效键，避免把用户当前选定的主题打掉

### 使用说明

1. 打开「设置 → 键盘 → 外观与布局 → 主题背景」，最上方的「动态配色」开关默认关闭。
2. 开启后键盘立即改用系统配色，切换系统深浅色时键盘跟随。
3. 关闭开关，键盘回到你此前选定的固定主题。

### 已知边界

动态配色依赖系统调色板，Android 12（API 31）以下的设备上不显示该开关，三个原有槽位的行为与之前完全一致。

### 验收

Pixel 10 Pro / Android 16（API 36）上用隔离审计包走查：

- 开启动态配色后「跟随主题」与三个槽位入口全部置灰，点击置灰入口不会打开主题选择器，点击置灰的开关也不会改变状态
- 键盘底色与按键面为系统调色板色值，不是主题模板原值；切换系统深浅色后键盘立即跟随，不需要重启输入法
- 关闭开关后键盘回到此前的固定主题，`additional_keyboard_theme` 复原为原来的值，「跟随主题」没有被自动打开
- 连续开关 5 次、调色板变更并重启输入法之后，均无崩溃、无白屏，主题包 `unzip -t` 无错误

上述走查走的是**全新安装**（隔离审计包），因此没有覆盖升级路径，首发 2.1.4 的缺陷正是从升级路径漏出去的。此次把「槽位初始化契约」做成门禁（`scripts/verify_theme_slot_initialization.py`），并在 Pixel 10 Pro 上补做了升级路径真机复测：该设备的 `firstInstallTime` 是 7 月 21 日、`lastUpdateTime` 是本次安装，确属覆盖升级；把动态槽位键删掉并保留一次性标志为真之后重启输入法，两个键被补齐、其余键一个没动；开启动态配色后 `additional_keyboard_theme` 切到 `files:dynamic_theme.zip`，切换系统深浅色时键盘渲染色值随之命中深浅两套调色板。详见 [2026-10-02 交接记录](docs/handoff/2026-10-02.md)。

API 31 以下的降级路径只做了静态核验，没有对应版本的设备可测。

### Build

- 新增 `scripts/generate_system_auto_theme_smali.py`，补上 `SystemAutoThemeCompat` 此前缺失的 Java → smali 可复现构建关系，并在发布工作流里校验生成物未过期
- 新增 `scripts/test_dynamic_color_rewrite.py`，比对 Java 与设备实测所用 Python 改色实现的输出逐字节一致，同时检查映射槽位在模板中真实存在
- 新增 `scripts/verify_theme_slot_initialization.py`，校验槽位初始化契约：每个槽位键都必须被补齐、初始化不得以单一布尔标志短路、`writeSlot` 必须拒绝空槽位
- 2.1.4 的重新发布版本，`versionCode` 由 `4520405` 提到 `4520406`，让装过首发 2.1.4 的设备也能覆盖升级；`versionName` 与资源内容不变

## [2.1.3] - 2026-09-29

本版本把成对标点自动补全扩展到英文键盘，补上符号页上此前遗漏的装饰性与兼容性括号、引号，并在光标停在成对符号之间时让一次退格删掉整对。中文键盘与英文键盘共用同一张开闭符号表和同一个开关，行为一致。Google 拼音原有的输入、候选、学习、手写、主题和分页行为保持不变，用户词典格式与 Rime 同步行为也没有改变。

### Added

- 英文键盘支持自动补全成对标点：输入 `( [ { <` 后自动补上右半边，光标落在两者之间
- 补全装饰性与兼容性括号、引号：把符号页上已有的 `❨❩ ❲❳ ❴❵ 〘〙 ︵︶ ︷︸ ︹︺ ︻︼ ︽︾ ︿﹀ ﹁﹂「」『』 "" «» ‹› ❛❜ ❝❞` 等成对符号纳入同一张开闭符号表
- 补全后成对删除：光标停在成对符号之间时，按一次退格同时删掉左右两半，不会留下孤立的半字符
- 后一半已在光标之后时不重复补全：光标后已是右半边时再输入左半边，只提交输入的字符

### Changed

- 英文键盘不读取处理器链，补全改由 IME 子类在 `handle` 与 `selectTextCandidate` 之前调用共享钩子完成
- `ime_en_9key.xml` 只把 IME 类指向兼容类，不新增键盘布局，英文键盘选择页仍只有「英文 26 键」和「英文 9 键」两个条目

### 使用说明

1. 补全开关默认开启，位于「设置 → 输入设置」中双空格句号开关的下方，中文与英文键盘由同一个开关控制。
2. 中文或英文键盘上输入左半边符号，右半边会自动补上，光标停在两者之间。
3. 光标在成对符号之间时按退格，一次删掉整对。

### 已知行为说明

英文键盘上，符号属于原版解码器的词分隔符集合，符号之后会保留一次下一词建议。此时按第一次退格只退出这次建议，删掉刚补全的一对符号需要按两次退格。这是原版 Google 拼音输入法就有的行为，本版本没有改动它。

要消除它需要收窄喂给原生解码器的词分隔符集合，那会连带改变自动空格、自动大写和句子结束符判定，或者改解码器内部的退格判据 `adw.a(JLchw;)Z`。两者都超出「修复已定位缺陷」的范围，因此如实说明，由用户自行判断是否开启补全。调研过程见 `docs/research/symbol-backspace-swallow-research.md`。

### 验收

Pixel 10 Pro / Android 16 上用隔离审计包走查三条路径，中英各三条场景全部通过：

- 中文处理器链：符号页点 `(` 得 `()`，`()` 中间按退格得空，`()` 中间再点 `(` 得 `(()`
- 英文按键路径（QWERTY）：长按字母键小字出 `(` 得 `()`，其后两条同中文
- 英文九键候选条路径：符号页点 `(` 得 `()`，其后两条同中文

英文九键的符号候选不经 `handle()` 提交，而是走 `selectTextCandidate()`，因此符号页的一次点击即构成候选条路径的完整用例。

### Build

- 新增 `scripts/verify_paired_punctuation.py` 的断言，检查两个 aware 接口与两个 set 方法存在、读取 `getTextAfterCursor`、识别 `const/16 vX, 0x43` 并调用 `replaceText`

## [2.1.2] - 2026-09-27

本版本把 Rime 用户词典同步的完整设置补到旧设置页，API 17 至 34 上不再只有现代设置页能配置。旧页的 8 个条目复用现代设置页同一套门面，自动同步、词条处理规则和删除确认的行为与设置结果都一致。Google 拼音原有的输入、候选、学习、手写、主题和分页行为保持不变，用户词典格式与既有备份、导入语义也没有改变。

### Added

- 在旧设置页「设置 → 词典与备份 → 用户词典」下新增 Rime 同步区域，共 8 项：同步状态、同步目录、设备名、Rime 用户词典文件、自动同步开关、自动同步间隔、立即同步和重新建立同步状态
- 同步状态项显示真实状态而不是占位文本，未配置时作为入口提示点击选择同步目录，已配置时显示上次成功时间与双方词条计数
- 同步目录经 Storage Access Framework 授权，请求与现代设置页相同的可持久读写权限，替换目录时释放旧目录的权限，并标注内部存储或 SD 卡
- 设备名与 Rime 用户词典文件名在对话框内就地校验，设备名要能作为目录名，文件名要保留 `.userdb.txt` 后缀，取值不合法时对话框保持打开
- 自动同步开关与间隔可从旧设置页驱动，间隔列表由引擎契约生成，早期通过滑块写入的值仍然可选
- 立即同步走与现代设置页相同的手续，词条处理规则确认一次，涉及删除时先显示双方增删计数，未完成配置时该项置灰
- 每个失败码对应自己的文案，Rime 词典不可读、预览后计划变化和 Google 拼音用户词典写满等情况分别说明

### Changed

- 旧设置页的配置与操作项全部通过 `RimeSyncSettingsCompat` 门面写入，不再各自保存偏好，页面反映调度器实际接受的结果
- 自动同步开关用 `TwoStatePreference` 绑定，因为 Material You 装饰器在 API 35 及以上会把 `CheckBoxPreference` 改写成 `SwitchPreference`
- 旧页调用方无法引用宿主 R 类，文案改由 `Resources#getIdentifier` 解析，取不到时降级为资源名而不是崩溃
- 旧页的目录选择器使用独立请求码 `0x6B02`，不会与词典自动备份的 `0x6B01` 互相应答

### 使用说明

1. 打开「设置 → 词典与备份 → 用户词典」，找到 Rime 同步区域。
2. 点击同步状态或同步目录，选择一个同步目录并授权读写。
3. 填写设备名与 Rime 用户词典文件名，两者都会在对话框内校验。
4. 点击「立即同步」完成第一次同步，首次会说明词条处理规则。
5. 需要后台同步时打开「自动同步」并选择间隔，开启前会说明同步包含删除。

### 验收

Pixel 10 Pro / Android 16 上用隔离审计包逐项走查旧设置页的 8 个条目，覆盖未配置与已配置两种状态：

- 8 个条目按设计顺序渲染，未配置时状态项可见并作为入口
- 目录授权、设备名与文件名校验、自动同步开关与间隔、立即同步和重新建立同步状态逐项与现代设置页对照一致
- 旧设置页写入的配置与现代设置页读到的值一致，两处没有各自保存偏好
- 覆盖安装后默认输入法与既有 Rime 同步配置保持不变

### Build

- 新增 `scripts/verify_rime_legacy_settings.py`，检查 8 个条目的键集合与注入点、门面复用的五个生命周期调用、目录选择器请求码隔离、未配置时立即同步置灰、两种语言的资源互相镜像，以及状态监听在 bind 与 destroy 之间成对订阅，并接入 `docs/research/build-and-release.md` 的发布门禁清单

## [2.1.1] - 2026-09-18

本版本为英文 9 键键盘新增可选的「复古 9 键」多击输入，默认关闭，同时修复多击间隔无效的问题。多击是英文 9 键上的一个选项，开关关闭时与原版完全一致，中文输入、候选、学习、手写、主题和分页行为均保持不变。

### Added

- 英文 9 键键盘新增可选的「复古 9 键」：打开后在同一数字键上连续点击，按点击次数选择该键分组的第 N 个字母，单击 `2` 出 `a`，时间窗内再点出 `b`、`c`，超过字母数后循环回第一个字母
- 在「输入设置 → 英文」新增「复古 9 键」开关，默认关闭；「多击间隔」挂在它下面，默认 600 ms，可选 300、400、500、600、800 和 1000 ms，开关关闭时置灰不可点但仍保留已选值
- 等待窗口没结束前，待定字母以 composing 文本呈现，编辑器为其绘制下划线；窗口结束、换键或结束输入时下划线消失，字母保留

### Changed

- 多击是英文 9 键上的一个选项，不新增键盘布局：`ime_en_9key.xml` 只把 IME 类指向兼容类，`string_id`、键盘组和标签保持不变，键盘选择页仍只有「英文 26 键」和「英文 9 键」两个英文条目
- 开关关闭时兼容类把 `handle`、联想、自动纠错和标点候选全部交回原版 `English9KeyIme`，原版英文 9 键、中文九宫格、全键盘、手写和密码键盘的定义与输入行为保持不变
- 打开后该键盘不联想，连击循环直接替换 composing 区域里的字母，不再先删除再重新提交，因此不再依赖「本轮内光标未移动」这一前提

### Fixed

- 修复「多击间隔」钳位分支写反导致窗口恒为 2000 ms：取值合法时本应跳过赋值，原实现把下限写成 `if-lt`、上限写成 `if-gt`，任何取值都会先被改成 100 再被改成 2000

### 使用说明

1. 打开「设置 → 输入设置 → 英文」，找到「复古 9 键」。
2. 打开开关后切换到英文 9 键键盘，在同一数字键上连续点击即可循环选择字母。
3. 需要调整等待时间时，在开关下方修改「多击间隔」。
4. 关闭开关即回到原版英文 9 键，联想、自动纠错和标点候选一并恢复。

### 验收

Pixel 10 Pro / Android 16 上先用隔离审计包跑通全部门禁，再以正式签名、非 Debug 的体验包覆盖安装并实测：

- 开关关闭时英文 9 键与原版一致，联想、自动纠错和标点候选回到原版路径
- 单击、双击和三击分别得到该键分组的第 1 至第 3 个字母，4 字母键 `7` 和 `9` 在超过字母数后循环回第一个字母
- 等待窗口内待定字母以下划线呈现，窗口结束、换键或结束输入后下划线消失且字母保留
- 修改多击间隔后等待窗口按所选值生效，不再固定为 2000 ms
- 旧设置页与现代设置页中的开关和「多击间隔」状态一致
- 验收前后英文用户词典与个人词典的文件内容未变，覆盖安装后默认输入法与 Rime 同步配置保持不变

### Build

- 新增 `scripts/verify_english_t9_multitap.py`，检查开关关闭时对 `handle`、联想、自动纠错和候选的父类回退、原生 composing 路径、间隔钳位方向、键盘选择页没有独立多击布局、原版英文 9 键定义与软键未被改写，以及旧设置页和 Compose 设置的一致性

## [2.1.0] - 2026-09-14

本版本新增 Rime 用户词典双向同步，并重做用户词库状态的展示。手动与自动同步共用同一套执行、恢复和安全校验逻辑，Google 拼音原有的输入、候选、学习、手写、主题和分页行为保持不变，用户词典格式与此前的备份、导入语义也没有改变。

### Added

- 在「词典与备份」中新增 Rime 同步区域，通过 Storage Access Framework 授权同步目录，配置本设备名称与 Rime 用户词典文件名，即可在 Google 拼音与 Rime 各设备之间同步多字词条的新增、删除和重新添加
- 新增自动同步后台任务，使用系统 JobScheduler 的持久周期作业，默认间隔 24 小时，可选 6 小时、12 小时、24 小时、2 天、3 天和 7 天，开启时明确告知包含删除行为
- 新增词库健康状态指示，以颜色和文字共同显示「可正常读取」「需要注意」和「暂时无法确认」，颜色不作为唯一提示
- 新增展开详情，显示「上次成功同步：双方共有 N 条，仅保留在 Rime 的有 M 条」，并在自动开关开启时于折叠状态显示上次成功时间

### Changed

- 手动「立即同步」与自动同步共用同一执行入口，正常路径一次点击完成，只在首次接受处理规则或涉及删除时保留确认
- 同步只处理多字词条的存在与删除，不换算历史词频。暂时无法由 Google 拼音直接接收的词条自动保留在 Rime，不逐批询问，不修改原编码，也不转写英文用户词典
- 更换同步目录时在确认数据归属后延续设备身份、盐、基线和保留标记，不再要求删除本设备文件夹
- 词库是否可读取改由词库接口本身判断，移除此前用原生 `getDictionaryCount()` 权重之和冒充词条总数的显示
- Rime 同步区域位于备份与导入之后、自定义短语之前，并移除其中重复的当前同步状态行

### Fixed

- 修复更换存储位置后同步关系被当作新配置的问题。根 URI 改变不再重新生成设备身份和盐，已有快照身份不匹配时拒绝保存该位置，缺少本设备快照时不把整份基线解释成删除
- 修复展开与收起详情时的界面抖动，复查期间保留上次结果并在等尺寸按钮图标位显示进度
- 修复自动同步完成后已打开的设置页不能及时刷新状态的问题

### 使用说明

1. 打开「设置 → 词典与备份」，展开「当前用户词库状态」可以查看词库健康和同步统计。
2. 在「Rime 同步」中选择同步目录，然后填写本设备名称和 Rime 用户词典文件名。
3. 点击「立即同步」完成第一次同步。首次会遇到一次处理规则说明，确认后应用按同一规则处理后续条目。
4. 需要自动同步时打开「自动同步」开关并选择间隔，开启说明会指出同步包含删除行为。

### 验收

Pixel 10 Pro / Android 16 使用隔离审计包完成端到端回归，随后以正式签名、非 Debug 的体验包覆盖安装并连续使用约七天：

- 手动与自动同步共用同一入口，正常路径一次点击完成，涉及删除时才出现确认
- 真实后台任务完成词条的新增、删除和重新添加，事务结束后五项预览变更均为零
- 更换同步目录并复制原有内容后同步成功，身份、盐、基线和自动开关都保持不变
- 运行期间换入外来身份会被识别并暂停，还原后可以通过「立即同步」恢复
- 七天复核时三方快照已经收敛，本机快照与同步基线逐条一致，删除传播在设备之间一致
- 状态库保持空闲，没有待执行事务，系统作业最近一次成功运行没有失败记录
- 没有崩溃或 ANR 记录，同步目录里没有残留的临时文件或外来身份文件

### Build

- 新增 Rime 同步协议、状态存储、SAF、Native Bridge 和协调器主机回归，以及 Compose Rime 快照状态测试
- 扩展构建与生成流程，加入 Rime Smali 可复现生成检查、Manifest 组件注册和 API 21 能力开关
- 最终 APK 通过 API 31、33、34、35、36 静态门禁、6,633 个旧公开资源 ID 核对、Compose 运行时结构检查、v1/v2/v3 签名与 16 KiB ZIP alignment

## [2.0.10] - 2026-08-19

本版本修复键盘切换期间的两处稳定性与窗口高度问题，并修复标点、符号和 Emoji 分页手势移出区域后回弹的问题。输入、Candidate、学习、词典、手写识别和既有分页目标语义保持不变。

### Fixed

- 修复标点和符号分页手势移出分页区域后，分页辅助逻辑将子 View 的 `MotionEvent` 改为 `ACTION_CANCEL` 并使页面回弹的问题。分页继续接收原始 MOVE 和 UP，超过 paging touch slop 后只取消外层按键事件
- 修复普通编辑框切换期间短暂显示缓存的密码键盘 Body 时，错误增加一个 Header 高度并导致宿主窗口先收缩、随后回弹的问题
- 修复 Android 15 切换至尚未完成测量的手写等键盘 Body 时，Dashboard 切换动画以 0 宽高计算缩放比例并向 View 传入 `Float.NaN`，导致输入法崩溃的问题

### Changed

- 文本密码键盘继续同时显示通用 Autofill Header 和数字快捷行；额外的数字行高度现在只在当前 `EditorInfo` 确认为密码类型时启用

### Build

- Pixel 10 Pro / Android 16 隔离审计覆盖 Telegram X 等密码输入框与普通输入框之间的切换、区域内普通点击、区域外松手分页、展开候选分页、左右边界、快速 fling 和现有轻拖阈值，未发现回弹、误选、按键状态卡住或分页目标变化。审计进程保持存活，crash buffer 中没有匹配审计包的条目
- 新增滚动触摸专项门禁，要求分页检测器只上报滚动状态、不修改子 View 事件，并确认外层按键事件只在子 View 完成分派后取消
- 新增键盘切换动画静态门禁，要求在计算缩放比例前拒绝 0 宽高 View，并确认无动画完成路径只执行一次回调

## [2.0.9] - 2026-08-17

本版本修复拼音组合文本在部分选词后高度轻微变化的问题，并将软件内入口和项目首页更新到重命名后的 GitHub 仓库。Candidate、输入提交、学习和其他文本视图保持原有行为。

### Fixed

- 修复提高 target SDK 后，拼音组合文本从纯拉丁字母变为中英文混排时，fallback font 参与行高计算并使浮层轻微增高的问题
- 仅在 `composing_text.xml` 中设置 `android:fallbackLineSpacing="false"`，恢复原版紧凑行高，不修改 Candidate、普通输入框或其他 `TextView`

### Changed

- 将 README 和 API 35+ 设置「关于」页面中的项目入口更新为重命名后的 [GitHub 仓库](https://github.com/huaxianyan/ComebackGooglePinyinInput)

### Build

- 扩展 Android 15 静态门禁，要求 `fallbackLineSpacing` 覆盖只能出现一次，并且只能位于拼音组合文本布局
- 最终 APK 同时保留不含新属性的基础布局和包含该覆盖的版本化布局，API 17–21 继续使用原有资源
- Pixel 10 Pro / Android 16 隔离审计确认输入 `zhe'yang'bu'xing` 并选择「这样」后，混合中英文浮层高度保持稳定，字形没有上下裁切。审计输入法进程保持存活，`crash buffer` 中没有匹配审计包的条目

## [2.0.8] - 2026-08-17

本版本修复电话类型输入框加载 `DialKeyboard` 时的 ART 类链接崩溃，并完成第二轮中文文案复审。输入法原有电话键盘行为、统一 Header 候选控制和无障碍说明保持不变。

### Fixed

- 修复 `DialKeyboard` 改为继承 `PrimeKeyboard` 后，因两个类同时声明 `final a(JJ)V` 而触发的 `LinkageError`。APK 虽能正常构建，但 ART 在首次加载电话键盘类时会拒绝非法覆盖并终止输入法进程
- 仅移除 `PrimeKeyboard.a(JJ)V` 的 `final` 修饰符，保留 `DialKeyboard` 的原有覆盖。运行时调用链继续依次执行 `Keyboard` 委托通知、`PrimeKeyboard` 候选控制器更新和 `DialKeyboard` 电话键盘专用状态处理

### Changed

- 按项目中文文案规范复审文档、历史 Changelog、版本化 Release Notes 和软件界面文本，修正行内代码间距、中文省略号、普通分号、箭头及部分不自然的斜线并列
- 中文加载状态统一使用六点省略号，文案语义和功能状态保持不变

### Build

- 扩展统一 Header 静态门禁，要求 `PrimeKeyboard.a(JJ)V` 可由 `DialKeyboard` 覆盖，同时确认电话键盘仍继承候选型父类并保留自己的状态回调
- 扩展中文文案静态门禁，新增行内代码边界、六点省略号和 Smali 中文文本检查
- Pixel 10 Pro / Android 16 隔离审计确认电话、普通数字、数字密码和日期时间输入框均可正常呼出键盘。审计输入法进程保持存活，crash buffer 和 `AndroidRuntime` 错误为空，未出现 `LinkageError` 或 `FATAL EXCEPTION`

## [2.0.7] - 2026-08-14

本版本优化 Emoji、颜文字和符号分页的刷新率与短滑翻页手感，让 Inline Autofill 建议遵循 Google 拼音的按键音和振动设置，并改善首次引导后续按钮的禁用态辨识度。

### Fixed

- API 36 的 Emoji、颜文字和标点/符号横向分页在确认 dragging 和原生 Scroller settle 期间动态请求高刷新率类别，结束、中断、隐藏或 detach 后立即释放
- 保留已验证的 V34 fling 决策和系统最小速度，并仅为 `PageableRecentSubCategorySoftKeyListHolderView` 将非 fling settle 改为相对当前选中页的对称 12.5% 阈值。真机诊断将小于 12.5% 的误触与 12.5%–25% 的明确短滑分离，A/B 验证达到快速短滑回弹 0/20、普通点击误翻页 0/10、轻拖误翻页 0/10
- Inline Autofill 的远端建议在 Framework 完成点击后通过 `InlineContentView.OnClickListener` 调用 Google 拼音原生按键反馈控制器，本地上一项/下一项 rails 复用同一链路。按键音开关、音量、振动开关和振动时长均保持一致，Provider 继续拥有认证与填充，IME 不读取或提交 Autofill payload
- 首次引导中尚不可操作的后续按钮改用明确的透明容器、1 dp outline 和较弱文字色，避免按钮与步骤卡片使用同色后边界消失，并保持完成前不可点击的既有状态机

### Changed

- Candidate 动画与符号分页共用 API 中立的 `ViewFrameRateCompat` 反射桥，各自保留独立 View 和原生运动生命周期
- 中文文档、软件界面文本和版本化 Release Notes 统一遵循《中文文案排版指北》，采用链接前后留空格和简体中文直角引号两项争议规则
- 清理列表末尾机械使用的分号，按语义重写 README、Release 和界面中的普通分号，同时保留确有层次作用的技术并列结构
- 为 `v1.0.0–v2.0.2` 补充版本化 Release Notes，并修正后续发布流程重复追加版本标题的问题

### Build

- 新增符号分页帧率专项门禁，验证精确类型范围、drag/Scroller 生命周期、隐藏/detach 清理、V34 fling 边界和 API 36 旧 ART 隔离
- 新增符号分页 settle 专项门禁，验证精确子类范围、对称 12.5% 目标计算、其他 `lk` 使用者的原生 50% 回退，以及正式实现不包含诊断日志
- 扩展 Inline Autofill 门禁，验证远端点击完成和两个本地 rails 共 3 个原生反馈调用点，并要求当前建议、可见性、启用状态及释放清理保护。正式 Header 不包装远端输入、不修改 Provider sound effect，也不包含 Debug 触摸日志
- Pixel 10 Pro / Android 16 隔离审计确认三页实际呈现帧间隔中位数由约 16.67 ms 降到约 8.34 ms，空闲后回到 60 Hz 且无 IME UID 高刷请求
- 新增 `scripts/verify_chinese_copywriting.py` 并接入 Release workflow，检查中英文与数字间距、单位空格、直角引号、链接空格和确定性标点规则

## [2.0.6] - 2026-08-13

修复候选面板展开和收起动画在高刷新率屏幕上被稳定限制为 60 fps 的问题。系统高刷新率类别只在原生 80 ms 动画期间请求，结束或取消后立即释放。

### Fixed

- 在 Android 16/API 36 及以上，为候选面板展开和收起的原生 `translationY` 动画动态请求 `REQUESTED_FRAME_RATE_CATEGORY_HIGH`。Pixel 10 Pro 上活动帧间隔由约 16.67 ms 降至约 8.34 ms，用户真机确认「明显更流畅」。
- 动画结束、取消或反向切换时恢复 `NO_PREFERENCE`，不固定 120 Hz，不在键盘空闲或整个输入视图生命周期持续保持高刷，不启用 Window touch boost。
- API 36-only 方法通过精确兼容桥调用，legacy primary DEX 不直接解析该方法，API 17–35 保持原行为。

### Build

- 增加候选动画帧率专项门禁，验证展开和收起的 start/end 生命周期、API 36 边界及 primary DEX 隔离，并纳入 Release workflow。
- 无插桩基线确认原问题不是 CPU、GPU、layout/draw、GC 或热节流：显示能力 120 Hz 时，旧 IME Surface 调度为 60 Hz、活动帧间隔约 16.67 ms、FrameTimeline jank 为 0、Thermal Status 为 0。release-like non-debuggable 包在 Pixel 10 Pro / Android 16 上确认约 120 fps、现代 jank 为 0、Missed Vsync 为 0、Slow UI thread 为 0，静止后 120 Hz override 消失
- 完整构建继续通过 Compose Material 3、Header Platform、Inline Autofill、敏感 Clipboard、API 31/33/34/35/36、6,633 个旧资源 ID、v1/v2/v3 签名和 16 KiB ZIP alignment 验证。

## [2.0.5] - 2026-08-13

为普通中文软键盘增加原生简繁快速切换按钮，并提供可选的显示设置。该功能继续复用原有中文 HMM 键盘状态、Preference 和 Candidate 刷新链路。

### Added

- 在中文拼音 QWERTY、中文拼音 9 键和中文笔画 Header 的语音/收起键左侧增加「简/繁」原生 SoftKey。点击发送原始 `KEYBOARD_STATE_ON/OFF + ENABLE_SC_TC_CONVERSION` 事件，不自行转换文本、不直接写简繁 Preference，也不调用 `commitText()`。
- 在 API 17–34 legacy Preference 及 API 35+ Compose Material 3 的「键盘 → 按键」中加入「显示简繁切换按钮」，紧跟「显示语音输入按钮」，默认开启且只控制入口可见性。
- 增加英文、简体中文、繁体中文（台湾、香港）设置和无障碍文案，并增加可复现 Java → Smali 生成器与专项静态门禁。

### Changed

- 为三个受支持中文布局使用专属 prime Header，现有 Access Points、语言标签及 `key_pos_header_voice` 的 voice/`NO_MICROPHONE` hide-keyboard 映射保持不变。
- 快捷按钮仅在用户开关开启、当前 Header 空间充足且 Access Points 未展开时显示。空间计算使用中文 Header 内明确槽位和局部坐标，不压缩、覆盖或替换现有触摸目标。
- Access Points 展开时复用原生 `access_points_overlay_view` 状态，使「简/繁」与「中/EN」同步隐藏，避免第四个 Access Point 重叠，收起后恢复并保留当前简繁状态。

### Build

- Release workflow 加入简繁 Header 专项门禁。完整构建继续通过 Compose Material 3、Header Platform、Inline Autofill、敏感 Clipboard、API 31/33/34/35/36、6,633 个旧资源 ID、v1/v2/v3 签名和 16 KiB ZIP alignment 验证。
- Pixel 10 Pro / Android 16 真机确认简繁输入及 Candidate 即时变化、设置状态同步、显示开关、voice/hide-keyboard、Clipboard、Inline Autofill 和 Access Points 展开/收起均正常。

## [2.0.4] - 2026-08-13

修正 Inline Autofill 请求数量过低的问题，使 Bitwarden 等 Autofill Provider 能在统一 Header 中提供更多匹配凭据，同时保持原有 Framework 点击、认证和填充链路。

### Fixed

- 将 Inline Autofill 的 presentation spec 数量与建议总上限分离：继续提供 3 个 presentation spec，并将请求及本地响应处理上限从 3 项提高到 6 项。超出 spec 列表的建议按 Android 公共协议复用最后一个 spec。
- 修复 Bitwarden 因预留一个 Vault 入口而在原 3 项上限下只能显示 2 个匹配凭据的问题。现在最多可显示 5 个凭据和 1 个 Vault 入口，且保留 Provider 原始顺序。
- 保持单项可见 carousel、上一项/下一项 rails、Framework-owned click、Clipboard 仲裁、远端 Surface 裁剪、过期回调拒绝和隐私边界不变。

### Build

- 扩展 Java/Smali 静态门禁，分别验证 3 个 presentation spec、6 项请求上限和 6 项响应上限。通过从原始 APK 开始的完整 Compose 重建、6,633 个旧资源 ID、API 31/33/34/35/36、v1/v2/v3 签名和 16 KiB ZIP alignment 验证。
- Pixel 10 Pro / Android 16 上使用 Bitwarden `2026.7.0` 验收 5 个凭据加 1 个 Vault 入口，并确认随机选择凭据可正常填充。实际建议数量由 Provider 决定，6 是输入法接受的总上限，不保证每个 Provider 都返回 6 项

## [2.0.3] - 2026-08-13

在统一原生 Header 上加入 Android 标准 Inline Autofill，并将 Clipboard、Autofill 和未来 Header Action 收敛到集中生命周期、仲裁、渲染和清理平台，同时在现代设置「关于」页面加入项目 GitHub 仓库入口。

### Added

- Android 11/API 30 及以上支持标准 Inline Suggestions request/response/inflate 协议，托管 Framework/Autofill Provider 提供的 `InlineContentView` 远端 Surface。点击继续由 Framework/Provider 完成认证与填充，IME 不读取凭据正文、不转换为 Candidate，也不调用 `commitText()`。
- 增加编译期注册的统一 Header Platform：模块共享 session、Header identity、render generation、集中仲裁、placement、原生 chrome factory、renderer registry、无障碍和清理契约，但 Clipboard、Inline Autofill 与本地 Action 保持各自数据模型。
- Inline Autofill 使用一个可见建议和原生上一项/下一项 rails。单项建议时两侧仍保持布局但不可点击、不可聚焦且不提供无障碍操作，多项建议保留 Provider 原始顺序。
- API 35+ Compose Material 3 设置的「其他 → 关于」页面增加 GitHub 仓库入口，显示完整公开地址并通过系统浏览器打开。

### Changed

- Header 所有权固定为「普通原生 Candidate → Clipboard quick-paste Candidate → Inline Autofill → idle Header」。Clipboard 接管期间保留仍有效的 Inline contribution，提交或关闭 Clipboard 后自动恢复。
- Clipboard 与 Autofill rails 复用原生 show-more Candidate 的运行时 divider、方向图标、alpha、padding 和测量宽度。主题或方向切换后的首次布局等待原生 divider 完成测量，避免 1×1 点状分隔线。
- Inline request 的前景色来自真实 Google 拼音 Candidate 主题渲染链，仅作为新 request 的 AndroidX Style Bundle 建议，不以颜色或 theme cache key 猜测 response 身份，也不直接重绘 Provider Surface。
- 远端 Surface 使用 View ancestry 的局部坐标转换进行显式裁剪。inactive Surface 保持 mounted 但 invisible、clipped、disabled、non-focusable 且不参与无障碍。
- 密码键盘继续采用 `v2.0.2` 已验收几何：固定通用 Header、按用户比例缩放的普通 QWERTY Body，以及一个固定 Header 高度的数字行，不保留实验性的 `onMeasure()` 或 framework 缩放注入。

### Build

- 增加 Header Platform、Inline Autofill、Clipboard 仲裁/rails、旧 ART 隔离和最终 DEX 静态门禁。完整 Compose 组合包继续保持 6,633 个旧资源 ID、legacy primary DEX、API 31/33/34/35/36、v1/v2/v3 和 16 KiB ZIP alignment。
- README 重构为简洁项目首页，原始 APK 来源、构建、Actions、签名和发布细节迁移到独立文档。

## [2.0.2] - 2026-08-11

在所有相关手机和平板键盘上建立统一的原生 Header 候选区域，并为系统标记敏感的剪贴板内容及密码输入目标提供安全的脱敏候选粘贴。

### Added

- 为文本密码、Web 密码、可见密码、数字密码、PIN、普通数字、电话和日期时间键盘增加独立原生 Header，候选变化不会替换数字、QWERTY、符号、删除、空格或 IME action 等必需输入键。
- 为系统标记敏感的剪贴板内容以及文本、Web、数字密码输入框增加脱敏候选粘贴：候选按原文 UTF-16 长度显示圆点并以 32 个为上限，点击仍提交完整原文，TalkBack 不朗读敏感内容。
- 增加统一 Header 和敏感剪贴板静态门禁，覆盖手机与 `sw600dp` 资源、键盘类和 View 合约、密码数字行位置以及敏感数据分离策略。

### Changed

- 密码键盘原数字快捷行从唯一 Header 槽迁移到 Body，在保持原按键比例和触摸语义的同时将键盘整体向上扩展，为候选和未来标准 Inline Autofill 建立独立承载区域。
- 密码、数字、日期时间键盘使用 `PrimeKeyboard` 的原生候选控制器；电话键盘改为继承 `PrimeKeyboard`，并保留 `DialKeyboard` 原有电话行为和无障碍说明。所有候选型 Body 均补齐默认隐藏的 `PageableCandidatesHolderView` 合约。
- 剪贴板候选的显示文本、可访问性说明、完整提交值和关闭去重标识改为相互分离。敏感原文不再进入 Candidate 对象或去重键，并在点击、关闭、剪贴板变化和 IME 停止时清除进程内引用。

## [2.0.1] - 2026-08-10

Android 15+ 设置界面改用源码构建的官方 Compose Material 3 运行时，Android 14 及更低版本继续使用原生旧版 Preference 设置。正式发布仍需完成最终真机人工验收。

### Added

- 为 API 35+ 增加官方 Material 3 分层设置首页、类型化开关、列表和 Slider、可保存路由栈、页面转场、动态配色、RTL、大字体、横屏、分屏和 TalkBack 语义。
- 在现代词典页内整合 SAF 备份列表、合并导入、联系人建议授权，以及带四位随机确认码的清除用户词典流程，不跳转旧设置页，也不读取或显示联系人和词典正文。
- 增加纯 Java、primary-DEX、AndroidX-free 的窄桥接层，复用原词典导入、联系人偏好和 `UserDictClearTask` 控制器，清除任务继续强制关闭已废弃的账户同步路径。
- 增加独立「主题背景」页和「跟随主题」策略：浅色模式、深色模式、固定模式分别保存一套完整主题规格，三个槽都可使用原版完整主题选择器。系统只按深浅模式选择槽位，不替用户分类主题，开关切换不会覆盖非活动槽。

### Changed

- API 17–34 保持旧 Preference UI、键值、默认值、依赖、回调和专用页面，API 35+ 才路由到 Compose Activity，旧 ART 正常启动不解析 Compose/AndroidX 类型。
- 按键音量和振动时长改为始终可见的官方 Material 3 Slider。拖动释放时仅提交和预览一次，系统默认仍通过删除键表达，显式零值保持独立。
- 正式构建改用可复现的现代 Compose host 管线，保留全部 6,633 个旧资源 ID、primary DEX 和原生载荷，并继续验证 API 31/33/34/35/36、v1/v2/v3 签名及 16 KiB ZIP alignment。
- 正式版本身份由 `version.properties` 单一来源管理，Tag 必须精确匹配 `v$VERSION_NAME`，APK 名称和 Release 元数据不再硬编码旧版本号。

## [2.0.0] - 2026-08-06

Android 16 大版本正式基线。已验收的 target SDK 29–36 分支合并到 `master`。后续 Material You/MD3、16 KiB、预测返回和其他开发均以该基线为起点。

### Changed

- 正式开发身份更新为 Android `versionName 2.0.0`、`versionCode 4520385`、target SDK 36，application ID 和签名身份保持不变，可覆盖升级 `v1.0.3`。
- 将 target 36 V19 的 covering-IME、双导航主题延伸、动态图片裁剪和 Android 12–16 静态门禁作为新的 `master` 基线。
- 保留 API 29–36 的长期审计分支、隔离 application ID、完成门槛和历史取证。Android 17 继续作为独立调查阶段。
- GitHub Actions 增加预期 target SDK 身份检查和构建摘要，防止审计产物在目标版本不符时继续发布。
- target 29 V1 已在 Pixel 10 Pro / Android 16 完成首次引导、核心输入、手写、候选、剪贴板、主题、联系人及 SAF 备份测试。ART、DropBox、进程日志和 Root 文件检查未发现新增问题。
- 所有非正式 application ID 的后续审计包统一显示为「Google 拼音输入法（测试版）」，便于在 Launcher、应用列表和输入法选择器中与正式版区分。
- 从已验收的 target 29 里程碑创建 `feat/target-sdk-30`，第一版只启用 Android 11 / API 30 target 行为，不预先隐藏 scoped storage、Toast 或 package visibility 问题。
- target 30 V1 已在 Pixel 10 Pro / Android 16 完成功能、ART、Root、scoped storage、Google Drive SAF 和日志检查，未发现 target 30 新增回归。旧 target 29 审计包已从设备卸载。
- 按维护者要求暂停 target 31，建立与 release-like 验收分离、且禁止用于正式包的可选 debug 诊断模式。
- 新增构建期 `--debuggable`/`-Debuggable` 开关、Actions 身份保护和 `capture_audit_diagnostics.ps1`，默认不采集输入、剪贴板、联系人或词典正文。
- 基础 Debug 模式完成真机使用和隐私检查后冻结。后续默认继续使用 release-like 包，仅在普通诊断不足时启用 Debug。
- 创建 `feat/target-sdk-31`，将 target 提升到 31，为七个遗留 PendingIntent 增加 `FLAG_IMMUTABLE`，并新增 Android 12 `android:exported`/mutability 静态构建门禁。
- target 31 V1 已在 Pixel 10 Pro / Android 16 完成功能、ART、Root、PendingIntent/exported、词典、主题、联系人和 Google Drive SAF 检查，没有 crash/ANR、mutability 异常或新增回归。
- 从已验收的 target 31 创建 `feat/target-sdk-32`，V1 仅提升到 Android 12L / API 32，不预先加入 API 33+ 行为补丁。
- target 32 V1 已在 Pixel 10 Pro / Android 16 完成功能、ART、Root、手写 native、主题缓存、词典、联系人和 SAF 本地备份检查，没有 crash/ANR 或 API 32 新增回归。
- 从已验收的 target 32 创建 `feat/target-sdk-33`，V1 仅提升到 Android 13 / API 33，不增加无用途的通知或媒体权限。
- target 33 V1 已在 Pixel 10 Pro / Android 16 完成首次引导、核心输入、手写、剪贴板、主题/系统图片选择器、联系人、词典和 Google Drive SAF 回归。未请求通知或媒体权限，没有 crash/ANR、权限异常或 API 33 新增回归。
- 从已验收的 target 33 创建 `feat/target-sdk-34`，V1 提升到 Android 14 / API 34，为跨包 GServices 动态 receiver 增加 `RECEIVER_EXPORTED` 与旧系统兼容分支，并新增 receiver/动态代码静态门禁。
- target 34 V1 已在 Pixel 10 Pro / Android 16 完成首次引导、核心输入、手写、主题、联系人、词典、Google Drive SAF、ART/Root 和动态 receiver 回归，没有 crash/ANR、receiver 安全异常、动态代码错误或 API 34 新增回归。
- 从已验收的 target 34 创建 `feat/target-sdk-35`，V1 仅提升到 Android 15 / API 35，不使用 edge-to-edge opt-out，也不预先加入推测性的 Insets、TextView 或键盘布局补偿，以保留可归因的视觉基线。
- target 35 V1 真机确认首次引导页脚和 IME 底行被三键导航栏遮挡。V2 保持 edge-to-edge 开启，仅为 first-run footer/pager 与 InputView 应用 bottom inset，并用原键盘背景绘制 IME inset 区域。
- V2 复测发现 broad system-window bottom inset 在 IME 窗口产生过大黑区且最高键盘仍可被遮挡。V3 改为只读取 `WindowInsets.Type.navigationBars()`，避免混入其他 inset source。
- V3 在键盘高度调整引发的系统栏可见性过渡中会收到临时 bottom=0。V4 改用 `getInsetsIgnoringVisibility(Type.navigationBars())` 保持设备动态导航栏高度稳定，不写死像素值。

## [1.0.3] - 2026-08-01

### Fixed

- 移除已经失效的 Google 账户用户词典同步适配器、认证 Activity 和账户/同步权限，避免 Android 在重启后反复请求 Google 账户访问权。Google Drive 等 SAF 备份目录继续仅使用持久 URI 授权。
- 隐藏旧「同步用户词典」和「立即同步」，并将可能从旧版本恢复的同步开关归一化为关闭，避免设置页重新进入废弃认证路径。
- 保留原生「清除用户字典」确认流程，但只执行本机中英文词典清空、持久化、恢复旁路清理和引擎通知，不再调度废弃的远端同步清除任务。

## [1.0.2] - 2026-07-28

### Changed

- 自定义词典备份目录不再限制为设备本地 ExternalStorageProvider。Google Drive 等能通过创建、读写、重命名和删除能力验证的云端 DocumentsProvider 也可供备份与内置导入共用。
- Google Drive 目录选择、立即备份和内置导入已在 Pixel 10 Pro / Android 16 上通过真机验证。
- GitHub Release 标题改为以版本号开头，APK 及其校验文件统一采用 `ComebackGooglePinyinInput-...` 无空格连字符命名。

## [1.0.1] - 2026-07-28

### Changed

- 支持自定义用户词典备份路径，自动备份、立即备份、版本轮换和内置导入共用用户选择的设备本地目录。

## [1.0.0] - 2026-07-25

「Google 拼音输入法 创造性 AI 版」首个完整正式版本，也是提升 target API 之前当前 API 阶段的最终正式版本。Android `versionName` 为 `1.0.0`，`versionCode` 为 `4520381`，架构为 `arm64-v8a`，应用内显示名称仍保持「Google 拼音输入法」。

### Changed

- 项目中文名称定为「Google 拼音输入法 创造性 AI 版」，英文名称为「Comeback Google Pinyin Input」，Android 应用、输入法选择器、设置页和 Launcher 的显示名称仍保持「Google 拼音输入法」。
- 正式 APK 文件名定为 `ComebackGooglePinyinInput-arm64-v8a-1.0.0.apk`，正式包名和签名身份保持不变，可覆盖此前兼容安装。
- 首次引导「完成」恢复为进入 Google 拼音设置页并结束引导，不再直接发送 HOME，返回键仍在非第一页后退一页、第一页退出软件。
- 剪贴板建议改用 Google 拼音原生候选文字样式和左右候选分隔线，移除为 Gboard 较高建议栏设计的圆角框、描边、阴影、额外高度及前置图标。
- 剪贴板建议右侧在原展开箭头位置提供关闭按钮；关闭只屏蔽当前剪贴板项目，不清空系统剪贴板，新复制内容仍可再次建议。
- 剪贴板建议改为仅在候选空闲状态显示。中文、英文、手写等正常输入一旦产生候选就完整让位，输入完成或取消并回到无候选状态后再恢复。
- 剪贴板文字区使用左右对称的原展开按钮宽度预留位；分隔线跟随候选文本的实际宽度，短验证码不会留下过长空白。
- 剪贴板可见文字最大宽度收窄到 200 dp，并禁止自动横向缩小原生 21 sp 字号，超长文本改为在分隔线内省略，关闭符号颜色直接同步当前原生候选文字颜色。
- 关闭按钮复用 Google 拼音原生按键反馈控制器，遵循键盘按键音、振动、音量和振动时长设置。
- 修正短文本布局回归：左右分隔符改为候选内部两个独立分隔符，最终布局阶段强制隐藏可能重叠的原生末列分隔符。
- 不再信任兼容分隔符 XML 的静态主题解析；每轮渲染直接克隆当前已完成主题处理的原生候选分隔符 Drawable、tint、image alpha 和 View alpha，确保浅色、深色及彩色主题一致。
- 关闭键不再猜测右列宽度，每轮布局直接复制原生展开候选键的实际测量外宽。
- 分隔符主题源改为原生展开候选键中已经经过实时主题引擎处理的真实 divider，并额外复制 Drawable color filter，避免注入候选自身未进入动态主题路径。
- 关闭键不再以候选栏右边缘推算中心：QWERTY 直接读取当前可见退格键的窗口坐标，九键读取右侧光标键，必要时回退语音键，再将 `×` 的中心精确对齐到该真实按键列。
- 分隔符最终改为直接保留剪贴板 Candidate 自己的原生 `candidate_separator` 作为右边界，仅在同一候选/同一父级 alpha 层内克隆其最终 Drawable/tint/filter 到左边界，避免跨 View 层级复制透明度造成浅色、深色和彩色主题下过淡。
- 剪贴板变化时统一以 `textCandidatesUpdated(false)` 清空旧空闲候选周期后再追加唯一新项目，修复英文输入模式保留旧行并显示两个粘贴候选、从而无法居中的问题。
- 移除候选 holder 左侧人为 45 dp 预留及对应 overlay；200 dp 文本上限已经保证与右侧关闭键互不覆盖，全宽居中会自然留下左右空间。
- 左分隔符不再克隆再叠加 tint/alpha 状态，而是清除自身静态 tint/filter 后直接共享同一 Candidate 内右侧原生分隔符已经完成主题处理的 Drawable，消除仅左线持续过淡的问题。
- 在剪贴板候选文字前加入 18 dp 剪贴板图标：复用原 Google 拼音 APK 已包含的 AppCompat Material paste glyph，不复制 Gboard 素材，按当前候选文字的实际主题色动态着色，并纳入 200 dp 测量和 END ellipsis，完整提交 payload 不变。
- 修复首版图标不可见：旧 `AutoSizeTextView` 的 `onDraw()` 直接调用 `Canvas.drawText()` 而不调用 `TextView.onDraw()`，因此 compound drawable 永远不会绘制。改为真实 sibling `ImageView`，并在标签 start padding 中预留 18 dp 图标加 6 dp 间距；普通候选回收时隐藏图标并恢复原生 padding。
- 修复 V12 真机 ART `VerifyError`：`decorateView()` 的 `v7` 在「无右兼容分隔符」分支保留为整数，却在合流后用于 `instance-of ImageView`。新增独占引用寄存器 `v8`，并让所有分支先经过图标查找后再检查，避免任何 int/View 类型合流。
- 在已通过真机验证的图标布局上增加 4 dp 左侧呼吸空间：图标距左分隔符由 6 dp 调整为 10 dp，同时标签 start reserve 从 24 dp 调整为 28 dp，保持图标与文字间距为 6 dp、组合居中和当时的 200 dp 总上限。
- 将剪贴板候选最大可见宽度在 200 dp 基线之上增加两个当前候选文字 em（`2 × TextView.getTextSize()`）；默认 21 sp/字体缩放 1.0 时约为 242 dp，可多显示约两个中文字符，同时随系统字体缩放保持「两字」语义。
- 在词典设置的本地备份区域增加「当前用户词库状态」：仅进入页面或点击该行时异步读取中文/英文词条数、主文件与 `_bak` 大小、`_tmp`/`_unreadable` 旁路和最近落盘时间；不在应用或键盘启动时扫描，不显示词条内容，也不触发备份、恢复或持久化。

### Fixed

- 重写剪贴板候选视图装饰方法的 smali 寄存器分配，修复 Android ART 因引用/布尔值寄存器类型合流而拒绝整个兼容类的 `VerifyError`。
- 禁止 IME 服务从后台启动旧透明 `PermissionsActivity`；设置 Activity 内用户触发的运行时权限请求仍沿用原生路径，避免干净安装时权限页与首次引导并发抢占前台。
- 将首次引导最终完成状态同步写入独立、非云恢复的本地偏好文件，避免 IME 启动与引导任务退出之间读到旧状态。
- Android 自动恢复默认偏好后清理安装本地的 `HAD_FIRST_RUN` 和 `USER_SELECTED_KEYBOARD`，不再让旧安装状态跳过首次引导或四布局选择。
- 完成引导后的第一个合适普通文本字段稳定进入原生四布局 Dashboard，并保留密码、数字、硬键盘和其他原生排除条件。
- 对 Settings 与 IME 的并发首次引导检查增加进程内启动占有，避免完成前已经排队的第二个 `singleTask` Intent 再次显示完成页。
- 完成后迟到的引导 Intent 仅静默移除任务，不再发送第二个 HOME Intent，避免触发第三方 Launcher 的应用抽屉行为。

### Build

- GitHub Actions 手动构建支持独立 application ID 和 artifact 名称，便于不覆盖正式包的审计测试。

### Initial compatibility baseline

- 将已验证的固定路径用户词典自动备份、整合式备份列表和卸载重装权限恢复合并到正式兼容包。
- 使用新的「导入本地备份」和「立即备份」替换旧 DocumentsUI 导入/导出设置项，避免功能重复和不可用的空文件选择器。
- 正式包名为 `com.google.android.inputmethod.pinyin.compat`。
- README 更新为完整的版本、来源、签名、功能、构建和版权说明。
- 将经 SHA-256 与 Google 原始证书信息标识的 4.5.2 arm64-v8a 原始 APK 收录至 `original/`，用于保存和可复现构建。

## [0.40.0] - 2026-07-24

对应 Compatibility v46 / versionCode `4520359`，把固定目录备份列表整合回字典设置页，并补齐卸载重装后的文件权限请求。

### Fixed

- 「导入本地备份」不再启动单独页面，改为在当前字典设置页显示与频率/版本数选择一致的单选列表对话框；选择版本后再就地确认导入。
- 当前安装无法列出旧 MediaStore 文件且尚未授权时，由新入口直接申请旧框架相同的 `WRITE_EXTERNAL_STORAGE` 文件权限；授权成功后自动重新加载备份列表，不再要求先点击旧导入入口。
- 保留导出文件从 File Geek 通过 `ACTION_VIEW` / `ACTION_SEND` 打开到 Google 拼音的外部恢复入口。

### Build

- versionName：`4.5.2.193126728-arm64-v8a-a16compat46-integrated-backup-import`。
- 独立测试包名：`com.google.android.inputmethod.pinyin.localbackupaudit`。

## [0.39.0] - 2026-07-24

对应 Compatibility v45 / versionCode `4520358`，移除不可用的 DocumentsUI 目录选择依赖，改为固定 Documents 本地备份和显式手动导入。

### Changed

- 备份固定写入 `内部存储/Documents/GooglePinyinBackup`；「备份位置」改为只读显示，不再启动系统目录选择器。
- API 29+ 通过 `MediaStore.Files`、`RELATIVE_PATH` 和 `IS_PENDING` 创建并发布原生 UTF-16LE TSV，清除数据或卸载后公共文件保留。
- 新增「导入本地备份」，列出当前安装可访问的固定目录备份并复用原生 `UserDictImportTask`。
- 新增显式 `ACTION_VIEW` / `ACTION_SEND text/plain` 导入 Activity；卸载重装后可在 File Geek 中打开或分享旧备份到 Google 拼音，由用户确认后导入。
- 测试阶段保留旧「导入用户字典/导出用户字典」。验证完成后再以固定路径入口替换重复旧入口。

### Build

- versionName：`4.5.2.193126728-arm64-v8a-a16compat45-fixed-documents-backup`。
- 独立测试包名：`com.google.android.inputmethod.pinyin.localbackupaudit`。

## [0.38.0] - 2026-07-24

对应 Compatibility v44 / versionCode `4520357`，修复 V43 本地目录选择器无法从左侧位置列表进入内部存储的问题。

### Fixed

- 移除 tree picker 上的 `Intent.EXTRA_LOCAL_ONLY` 提示。Android 16 DocumentsUI 在目录模式下可能因此隐藏或禁用 primary storage 入口。
- 纯本地限制仍由返回 URI 的 `com.android.externalstorage.documents` authority 强制执行，云端 provider 即使显示也无法通过验证。
- API 26+ 使用 `DocumentsContract.EXTRA_INITIAL_URI` 默认打开 `primary:Documents`，让用户能直接选择预先建立的 `Documents/GooglePinyinBackupAudit`，体验更接近现有「导入用户字典」的文件选择器。
- 继续使用 `ACTION_OPEN_DOCUMENT_TREE`，因为现有导入的 `GET_CONTENT` 只能授权单个文件，无法给自动备份授予创建和轮换多个文件所需的目录写权限。

### Build

- versionName：`4.5.2.193126728-arm64-v8a-a16compat44-local-backup-picker-fix`。
- 独立测试包名仍为 `com.google.android.inputmethod.pinyin.localbackupaudit`，可覆盖安装 V42/V43。

## [0.37.0] - 2026-07-24

对应 Compatibility v43 / versionCode `4520356`，修复 V42 打开字典设置时的立即崩溃。

### Fixed

- 旧 `CommonPreferenceFragment` 会在 API 20+ 把 XML 中的 `CheckBoxPreference` 运行时替换为 `SwitchPreference`；V42 helper 错误地强制转换回 `CheckBoxPreference`，触发 `ClassCastException`。
- 自动备份开关改为通过两者共同的 `TwoStatePreference` 基类绑定，不改变旧框架的 Switch 转换和样式。

### Build

- versionName：`4.5.2.193126728-arm64-v8a-a16compat43-local-backup-settings-fix`。
- 独立测试包名仍为 `com.google.android.inputmethod.pinyin.localbackupaudit`，可覆盖安装 V42 测试包。

## [0.36.0] - 2026-07-24

对应 Compatibility v42 / versionCode `4520355`，使用独立 localbackupaudit 包验证清除数据或卸载后仍保留的设备本地用户词典导出备份。

### Added

- 在「设置 → 字典 → 用户字典」加入本地自动备份开关、本地目录、频率、保留版本和「立即备份」。
- 仅接受 Pixel/AOSP 的本地 ExternalStorageProvider，通过 SAF 持久目录授权写入；不接受云端 DocumentsProvider，不上传或同步词条。
- 完整复用原生中文/英文 `UserDictExportTask` 和 UTF-16LE TSV 格式，先写 `.partial`，校验 BOM/header 后 rename 为正式 `.txt`。
- 自动配置保存在未注册到旧 `BackupAgent` 的独立 SharedPreferences；清除数据或卸载后配置消失，但公共本地备份文件保留，新装后由用户使用现有「导入用户字典」手动导入。
- 支持 1/3/7/14/30 天最小间隔、3/5/10/20/30 份轮换以及失败退避，不新增 Alarm、Job、Worker、自动恢复或启动扫描。

### Changed

- 原生用户词典 exporter 与 V41 保存路径共享进程级 dictionary-I/O lock，避免生命周期同步保存与后台导出并发访问 mutable dictionary。

### Build

- versionName：`4.5.2.193126728-arm64-v8a-a16compat42-local-dictionary-backup`。
- 独立测试包名：`com.google.android.inputmethod.pinyin.localbackupaudit`。
- 测试 APK 已通过 apktool 重建、zipalign 以及 v1/v2/v3 签名校验；构建时设备未连接，因此尚未安装或执行功能测试。
- 研究与设计：`docs/research/dictionary-auto-backup-design.md`。

## [0.35.0] - 2026-07-24

对应 Compatibility v41 / versionCode `4520354`，在独立 dictionaryaudit 包中复核可变词库的滚动保存与故障恢复。

### Changed

- 对照当前 Gboard 的 `DictionaryAccessor`、enrollment 和 `SaveDictionaryTask`，记录完整故障矩阵及真机词库快照结果。
- 原生加载主文件及 `_bak` 都失败时，继续尝试仍存在的 `_tmp`；每个候选只消费一次，重试路径保持有界。
- 为旧 `SaveDictionaryTask.saveDictionaries()` 增加进程内共享锁，避免不同任务实例中的定时异步保存与生命周期强制保存同时轮换相同的主文件、`_bak` 和 `_tmp`。
- 用户明确关闭某个可变词库，且主文件已删除或本来就不存在时，同时清除 `_bak`、`_tmp` 和 `_unreadable`，避免以后重新启用时恢复已删除数据。
- 「清除用户字典」成功持久化空词库后，清除旧滚动备份和故障副本，确保破坏性操作覆盖所有恢复副本；普通学习、编辑和定时保存仍保留滚动备份。

### Build

- versionName：`4.5.2.193126728-arm64-v8a-a16compat41-dictionary-recovery`。
- 新增研究记录：`docs/research/gboard-dictionary-recovery-research.md`。
- APK 已成功重建，通过 zipalign 与 v1/v2/v3 签名校验，并安装为独立的 `com.google.android.inputmethod.pinyin.dictionaryaudit` 审计包；未覆盖当前兼容包，也未执行输入功能或视觉测试。

## [0.34.0] - 2026-07-24

对应 Compatibility v40 / versionCode `4520353`，继续使用独立 guideaudit 包验证统一的 footer 操作。

### Changed

- 移除完成页内容区中央的完成按钮，完成页右下角沿用前两页「下一步」的固定位置和同一按钮样式。
- 进入最后一页时，右下角按钮文字从「下一步」切换为「完成」，保持可交互；返回前一页时恢复为「下一步」。
- 右下角按钮在最后一页调用 V38 已验证的 `exitGuide()`，直接返回桌面并移除引导任务；第一、第二页仍执行原生下一页动画。
- 最后一页继续保留左下角「上一步」，整体形成固定的左后退、右继续/完成导航逻辑。

### Build

- versionName：`4.5.2.193126728-arm64-v8a-a16compat40-footer-finish`。
- APK 已成功重建，通过 zipalign 与 v1/v2/v3 签名校验，覆盖安装 guideaudit 测试包，清除该测试包数据并打开引导入口；未执行功能或视觉测试。

## [0.33.0] - 2026-07-23

对应 Compatibility v39 / versionCode `4520352`，继续使用独立 guideaudit 包验证显式引导导航。

### Changed

- 完整移除首次引导底部 PageIndicator，不再依赖旧 `PageIndicatorView` 的 enabled-state 视觉语义。
- 将首次引导 pager 替换为 `NonSwipeableFirstRunViewPager`，仅禁止用户触摸滑页，保留按钮触发的原生程序化翻页和动画。
- 底部改为左侧「上一步」和右侧「下一步」按钮；第一页隐藏上一步，最后一页隐藏下一步。
- 上一步复用旧框架 `navi_skip` 插槽但仅在 `PinyinFirstRunActivity` 中改为后退，功能介绍 Activity 继续保持原来的跳过/关闭行为。
- 启用或选择输入法完成后不再自动跳页，只解锁当前页的下一步按钮；未完成时下一步不可交互，并使用明确的 disabled 背景和文字颜色。

### Build

- versionName：`4.5.2.193126728-arm64-v8a-a16compat39-guided-first-run`。
- APK 已成功重建，通过 zipalign 与 v1/v2/v3 签名校验，并覆盖安装独立的 `com.google.android.inputmethod.pinyin.guideaudit` 测试包；已清除该测试包数据并打开引导入口，未执行功能或视觉测试。

## [0.32.0] - 2026-07-23

对应 Compatibility v38 / versionCode `4520351`，继续使用独立 guideaudit 包验证首次引导。

### Fixed

- 移除步骤完成状态中勾号背后的第二层圆形底色，改为直接在外层完成容器上显示随明暗主题着色的勾号。
- 系统返回键在第二、第三页时返回前一页，仅在第一页退出；不再从任意页面直接关闭引导。
- 完成或从第一页退出时先显式返回桌面，再移除引导任务，避免重新露出启动引导的应用设置页面。
- 为指示器增加独立的明暗主题颜色；暗色模式当前页使用浅色，其他页使用明显更暗的灰色，不再复用按钮 primary/outline 色。

### Build

- versionName：`4.5.2.193126728-arm64-v8a-a16compat38-first-run-navigation`。
- APK 已成功重建，通过 zipalign 与 v1/v2/v3 签名校验，并覆盖安装独立的 `com.google.android.inputmethod.pinyin.guideaudit` 测试包；未执行功能或视觉测试。

## [0.31.0] - 2026-07-23

对应 Compatibility v37 / versionCode `4520350`，用于首次使用引导专项验证。

### Changed

- 对照当前 Gboard 的标准三页数组，将首次使用流程固定为「启用输入法 → 选择输入法 → 完成」，不再显示旧权限总览页或匿名指标页。
- 保留旧框架从系统设置/输入法选择器返回后的状态刷新、自动推进、PageIndicator、完成按钮和 `finishAndRemoveTask()` 行为。
- 构建脚本新增可选 application ID；正式默认仍为 `com.google.android.inputmethod.pinyin.compat`，本次测试包使用独立的 `com.google.android.inputmethod.pinyin.guideaudit`，并同步隔离用户词典 authority 和应用数据。

### Build

- versionName：`4.5.2.193126728-arm64-v8a-a16compat37-first-run-audit`。
- APK 已成功重建，通过 zipalign 与 v1/v2/v3 签名校验，并以独立包名安装到 Pixel 10 Pro；原 V36 compatibility 包仍保持安装且版本不变。
- 未执行引导功能或视觉测试，验证由项目维护者完成。

## [0.30.0] - 2026-07-23

对应 Compatibility v36 / versionCode `4520349`。

### Changed

- 对照当前 Gboard，将手写 `ayc` 的 down/move/up 局部裁剪改为不带 `Region.Op` 的 `Canvas.clipRect(RectF)`，继续以成对 save/restore 隔离每次 dirty rect 绘制。
- 为 `aye` 与 `HandwritingOverlayView` 的全画布清屏补齐 save/restore，并在恢复完整 Canvas 状态后再重放保留的 strokes。
- 不修改 ALPHA_8 离屏 Bitmap、pressure、Path、dirty rect、MotionEvent、Stroke 或 JNI 识别路径，滑行轨迹继续保留原有独立修复。

### Build

- versionName：`4.5.2.193126728-arm64-v8a-a16compat36-handwriting-canvas`。
- APK 已成功重建，通过 zipalign 与 v1/v2/v3 签名校验，并覆盖安装到 Pixel 10 Pro；未执行功能测试，手写验证由项目维护者完成。

## [0.29.0] - 2026-07-23

对应 Compatibility v35 / versionCode `4520348`。

### Changed

- V34 真机确认全键盘符号/表情单指可轻松左右翻页，局部 velocity fling 修复通过。
- 删除临时 `PagerDiagnosticsCompat`、`GPPagerDiag` 日志及 `lk` 中全部诊断调用。正式版只保留对 `PageableRecentSubCategorySoftKeyListHolderView` 验证通过的 legacy distance 门槛旁路。
- V32 分页误选取消、慢速手势 50% settle、候选 pager、左侧竖向列表和其他 `lk` 使用者保持不变。

### Build

- versionName：`4.5.2.193126728-arm64-v8a-a16compat35-symbol-pager-fling`。
- APK 已成功重建、完成 zipalign 与 v1/v2/v3 签名校验，并覆盖安装到 Pixel 10 Pro；未执行功能测试。

## [0.28.0] - 2026-07-23

对应 Compatibility v34 / versionCode `4520347`。

### Fixed

- V33 的 30 次采样确认旧 `lk` final-delta distance 始终为 0，导致全键盘符号/表情的 fling 分支完全不可达；21 次回弹中有 16 次速度实际已超过系统 minimum。
- 仅对 `PageableRecentSubCategorySoftKeyListHolderView` 跳过失效的 legacy 25 dp final-delta 门槛，改为在已经进入 dragging 后按系统 minimum fling velocity 进入原有 fling 目标页逻辑。
- 保留 paging touch slop、方向竞争、慢速手势 50% settle、target clamp、页码和 Scroller 动画，候选 pager 与其他共享 `lk` 的界面继续使用原双重门槛。
- 保留 V33 日志一个验证周期，并修正 `result` 文本；诊断 tag 仍为 `GPPagerDiag`。

### Build

- versionName：`4.5.2.193126728-arm64-v8a-a16compat34-symbol-pager-fling`。
- APK 已成功重建、完成 zipalign 与 v1/v2/v3 签名校验，并覆盖安装到 Pixel 10 Pro；安装后已清空 Logcat，未执行功能测试。

## [0.27.0] - 2026-07-23

对应 Compatibility v33 / versionCode `4520346`，仅用于横向 pager 诊断。

### Diagnostics

- 新增 `PagerDiagnosticsCompat`，只记录 `PageableRecentSubCategorySoftKeyListHolderView` 在 UP 时已经计算完成的 current/target、页面 offset、拖动 distance、25 dp threshold、velocity、minimum velocity 与 fling 判定。
- 日志 tag 为 `GPPagerDiag`，候选 pager 和其他共享 `lk` 的界面通过类型检查排除。
- 诊断调用不修改 `lk` 字段、MotionEvent、touch slop、velocity、settle、目标页或 Scroller 动画，V32 点击取消逻辑保持不变。

### Build

- versionName：`4.5.2.193126728-arm64-v8a-a16compat33-pager-diagnostics`。
- APK 已成功重建、完成 zipalign 与 v1/v2/v3 签名校验，并覆盖安装到 Pixel 10 Pro；安装后已清空 Logcat，未执行功能测试。

## [0.26.0] - 2026-07-23

对应 Compatibility v32 / versionCode `4520345`。

### Fixed

- 对照 Gboard 的显式滚动取消协议，将分页辅助类 `aws` 接入现有 `ScrollTouchCompat` 外层状态桥。
- 分页候选及全键盘符号/表情在超过原生 paging touch slop 后，除取消 holder 自身事件副本外，也会取消 `SoftKeyboardView` 自定义按键管线的外层释放，避免现代 Android 上滑动后松手误选起点按键。
- 保持 pager 的 `super -> aws detector` 顺序以及原生 touch slop、方向、速度、翻页阈值和 fling 参数不变，不调整已经验证的左侧竖向列表逻辑。

### Build

- versionName：`4.5.2.193126728-arm64-v8a-a16compat32-pageable-touch-cancel`。
- APK 已成功重建、完成 zipalign 与 v1/v2/v3 签名校验，并覆盖安装到 Pixel 10 Pro；未执行功能测试。

## [0.25.0] - 2026-07-23

对应 Compatibility v31 / versionCode `4520344`。

### Reverted

- 根据 V29/V30 真机测试结果，回滚全部 IME 帧率干预：删除 `FrameRateCompat`、Window touch boost、Window preferred refresh rate、View frame-rate vote 以及开始/结束输入生命周期注入。
- 不恢复曾导致疑似异常发热的固定 120 Hz 实现，当前完全由 Android 系统默认调度帧率和 LTPO/ARR。
- 高刷新率支持推迟到 target API 与渲染管线现代化后重新实现。

### Build

- versionName：`4.5.2.193126728-arm64-v8a-a16compat31-system-frame-rate`。

## [0.23.0] - 2026-07-23

对应 Compatibility v29 / versionCode `4520342`。

### Fixed

- 移除 IME Window `preferredRefreshRate=120` 和 decor view `setFrameRate(120, DEFAULT)` 两条固定高刷新率请求，避免键盘可见但空闲时阻止 LTPO/ARR 降频。
- API 35+ 改用当前 Gboard 使用的 `Window.setFrameRateBoostOnTouchEnabled(true)`，让系统只在触摸交互期间提升刷新率。
- 新增 `FrameRateCompat.clear()`，在 `onFinishInputView()` 中关闭 touch boost，并将 Window/View 的遗留 frame-rate vote 清为 0。
- Android 30–34 不再写死 120 Hz，由系统默认策略选择适合设备的刷新率；90 Hz、120 Hz、144 Hz 屏幕不再被统一映射到固定值。

### Build

- versionName：`4.5.2.193126728-arm64-v8a-a16compat29-dynamic-frame-rate`。
- APK 已成功重建、完成 zipalign 与 v1/v2/v3 签名校验，并覆盖安装到 Pixel 10 Pro；未执行功能测试。

## [0.22.0] - 2026-07-23

对应 Compatibility v28 / versionCode `4520341`。

### Fixed

- 根据 V27 真机主题切换结果，确认所有主题仍进入原有浅/深 fallback。
- 定位原因：Google 拼音 stylesheet 通过自定义 `bam` Drawable 包装原背景，并把最终主题 tint 保存在公开 `ColorStateList` 中；读取包装内部的基础 `GradientDrawable` 无法获得最终颜色。
- `NavigationBarCompat` 现在优先识别 `bam`，按 Drawable 当前 state 从其 `ColorStateList` 读取真实颜色，再回退到 Android 标准 Drawable 和主题名称路径。

### Build

- versionName：`4.5.2.193126728-arm64-v8a-a16compat28-stylesheet-nav-color`。
- APK 已成功重建、完成 zipalign 与 v1/v2/v3 签名校验，并覆盖安装到 Pixel 10 Pro；未执行功能测试。

## [0.21.0] - 2026-07-23

对应 Compatibility v27 / versionCode `4520340`。

### Changed

- `NavigationBarCompat` 不再优先通过 theme cache key 猜测浅色或深色，而是读取当前 `keyboard_body_view_holder` 中已经完成 stylesheet 渲染的键盘 body 背景色。
- body 在早期生命周期或切换过程中暂不可用时，继续尝试读取 `keyboard_area` 的最终背景色；只有无法得到 alpha 255 的 surface 时才回退到 V26 的名称判断和内置浅/深颜色。
- 支持从 `ColorDrawable`、`GradientDrawable`、`LayerDrawable` 和当前 `DrawableContainer` 状态中提取颜色，因此可覆盖内置 shape、layer-list 及额外主题 selector。
- 虚拟导航键明暗改为根据实际 surface 的加权亮度计算，不再由主题名称直接决定。
- 本阶段不改变 divider、WindowInsets、三键/手势模式和 contrast enforcement，降低基础重构范围。

### Build

- versionName：`4.5.2.193126728-arm64-v8a-a16compat27-rendered-nav-surface`。
- APK 已成功重建、完成 zipalign 与 v1/v2/v3 签名校验，并覆盖安装到 Pixel 10 Pro；未执行功能测试。

## [0.20.0] - 2026-07-22

对应 Compatibility v26 / versionCode `4520339`。

### Fixed

- 修正 V25 在亮色键盘中直接使用深色候选文字 RGB 生成 chip 背景，导致整体明显偏暗的问题。
- 根据 Gboard 二进制 stylesheet 的实际规则实现亮暗表面：亮色键盘使用约 `#4CFFFFFF` 的白色 surface 叠加，暗色键盘使用约 `#1AFFFFFF`，不再使用文字色作为背景色。
- 描边降为亮色主题下约 9% 黑色、暗色主题下约 15% 白色，elevation 从 3 dp 降到 2 dp 并移除额外 translationZ，避免阴影过重。
- 按 Gboard 紧凑 AutoPaste chip 参数调整为 34 dp 高、14 sp 文本、20 dp 图标和 1000 dp 完全胶囊圆角。

### Research

- 确认 Gboard chip XML 使用白色 pill shape 作为 ripple background/mask，实际颜色由 `.bg-chip-item-suggestion` stylesheet tag 重写；亮色默认映射到 bordered-key surface，而不是半透明黑色。

### Build

- versionName：`4.5.2.193126728-arm64-v8a-a16compat26-gboard-light-chip`。
- APK 已成功重建、完成 zipalign 与 v1/v2/v3 签名校验，并覆盖安装到 Pixel 10 Pro；未执行功能测试。

## [0.19.0] - 2026-07-22

对应 Compatibility v25 / versionCode `4520338`。

### Changed

- 完整移除 4–8 位验证码正则及提取分支；剪贴板候选现在始终忠实提交完整原文，仅屏幕摘要保留 18 字符加 `...` 的视觉截断。
- 将 clipboard chip 的主题色填充透明度由约 9% 提升到约 19%，描边透明度提升到约 44%，增强与底层候选栏的层次差异。
- 为圆角 chip 增加 3 dp elevation、1 dp translationZ 和平台圆角 outline 阴影，使其呈现更接近 Material 按钮的凸起质感。
- 候选 View 回收时同步清除 elevation 和 translationZ，避免普通候选继承阴影。

### Build

- versionName：`4.5.2.193126728-arm64-v8a-a16compat25-raised-clipboard-chip`。
- APK 已成功重建、完成 zipalign 与 v1/v2/v3 签名校验，并覆盖安装到 Pixel 10 Pro；未执行功能测试。

## [0.18.0] - 2026-07-22

对应 Compatibility v24 / versionCode `4520337`。

### Fixed

- 修复仅将 chip 内部文字设为居中、但单个候选 `SoftKeyView` 仍停靠候选栏左侧的问题：当候选栏中只有剪贴板 chip 时，将整个候选项组水平居中；出现普通候选后恢复原生起始对齐。
- 修复 `AutoSizeTextView` 接收 `16sp` 原始数值后错误计算最小字号比例，导致文字异常放大并被 chip 高度裁切的问题；现在先按 `scaledDensity` 转换为真实像素，再交给旧版自动缩放实现。

### Build

- versionName：`4.5.2.193126728-arm64-v8a-a16compat24-centered-clipboard-chip`。
- APK 已成功重建、完成 zipalign 与 v1/v2/v3 签名校验，并覆盖安装到 Pixel 10 Pro；未执行功能测试。

## [0.17.0] - 2026-07-22

对应 Compatibility v23 / versionCode `4520336`。

### Changed

- 剪贴板候选的长文本摘要改为最多显示开头 18 个字符，并使用三个点 `...` 结尾；提交内容仍保持完整。
- 参考 Gboard AutoPaste chip，将剪贴板候选改为单行垂直/水平居中布局、16 sp 文本、36 dp 最小高度和更紧凑的内边距。
- 在内容外增加随键盘文字颜色变化的半透明圆角填充与描边，并隐藏该项的原生候选分隔线。
- 将剪贴板图标固定为 16 dp，放置在文本前并保留 8 dp 间距。
- 候选 View 回收时恢复原生背景、字号、padding、分隔线和 drawable，避免普通候选继承 clipboard chip 样式。
- versionName：`4.5.2.193126728-arm64-v8a-a16compat23-clipboard-chip`。

### Build

- V23 APK 已成功重建，通过 zipalign 和 v1/v2/v3 签名校验，并覆盖安装到 Pixel 10 Pro。
- 按约定未执行功能测试，视觉效果由项目维护者真机验证。

## [0.16.0] - 2026-07-22

对应 Compatibility v22 / versionCode `4520335`。

### Added

- 将已通过真机最小验证的原生候选栏方案接入系统剪贴板：输入视图启动时读取最近两分钟内的纯文本剪贴板，并在剪贴板变化时刷新候选 model。
- 对 4–8 位独立数字自动提取验证码；其他文本显示并提交原始内容，过长显示文本会截断但不改变提交内容。
- 剪贴板候选参与每轮拼音、英文和手写候选更新，使用原生 `Candidate`、`SoftKeyView`、键盘主题、触摸及可访问性路径。

### Privacy

- 密码、可见密码、网页密码和数字密码输入框不读取或展示剪贴板候选。
- 支持应用通过 `privateImeOptions=disableAutoPaste` 禁用建议，并忽略标记为 `android.content.extra.IS_SENSITIVE` 的剪贴板及非文本内容。
- 仅在输入视图活动期间注册剪贴板监听器，输入视图结束后立即移除监听并清理当前候选。
- 点击后的同一条剪贴板内容在进程生命周期内不再重复建议。

### Changed

- versionName：`4.5.2.193126728-arm64-v8a-a16compat22-clipboard-candidate`。
- 编码代理继续负责 APK 构建、签名和安装，功能验证及回归测试统一由项目维护者执行。

### Testing

- 原生候选栏静态原型已由项目维护者验证：位置正确、点击可上屏，并可在英文与手写笔画模式正常工作。
- V22 APK 已成功重建，通过 zipalign 和 v1/v2/v3 签名校验，并覆盖安装到 Pixel 10 Pro。
- 动态剪贴板读取、验证码提取、候选合并和隐私过滤尚待项目维护者真机验证。

## [0.15.0] - 2026-07-21

对应 Compatibility v20 / versionCode `4520332`。

### Fixed

- 修复词库持久化成功后立即删除上一份 `_bak` 的问题，改为始终保留一份上一版本滚动备份。
- 修复保存过程中进程终止后主词库缺失时，启动逻辑忽略 `_bak`/`_tmp` 并直接创建空词库的问题：现在优先恢复 `_bak`，无备份时再尝试 `_tmp`。
- 修复原生引擎无法载入主词库时直接注册空词库的问题：现在先隔离不可读主文件，再恢复上一份 `_bak` 并递归重试一次。
- 无可用备份时，将不可读主文件保留为 `_unreadable`，避免在首次降级为空词库时立刻销毁唯一的故障现场。

### Safety

- 恢复逻辑应用于拼音和英文引擎的全部可变词库，包括用户词库、新词库、联系人词库和快捷词库。
- 不改变原生词库格式、50 万条用户词库容量和压缩算法，降低兼容风险。

### Changed

- versionName：`4.5.2.193126728-arm64-v8a-a16compat20`。

### Testing

- APK 已成功重建、签名并覆盖安装，新增 smali 类及修改后的异常恢复分支均通过 apktool 汇编。
- 正常安装和包信息检查通过。中断写入及损坏词库恢复仍需后续构造场景进行专项验证。

## [0.14.0] - 2026-07-21

对应 Compatibility v19 / versionCode `4520331`。

### Removed

- 移除用户词典设置页中的「词典更新」分类、「词典更新」开关和「词典更新通知」开关。
- 停止向周期任务管理器注册 `new_words_update`，不再创建指向已失效 `https://tools.google.com/service/update?as=pinyinsysdict` 的 `NewWordsUpdateTaskFactory`。
- 移除在线词典更新对应的 INTERNET/ACCESS_NETWORK_STATE 功能权限注册。
- 补充移除遗留的 `daily_ping_task` 周期统计任务注册，保留与在线系统词典无关的本地 English model 周期维护任务。

### Preserved

- 保留用户词典本地导入、导出、快捷词典和用户词典同步入口，本次仅移除失效的系统词典在线更新。
- 保留 v18 的统计、Firebase 和反馈上传清理。

### Changed

- versionName：`4.5.2.193126728-arm64-v8a-a16compat19`。

### Testing

- APK 已重建、签名并覆盖安装到 Pixel 10 Pro，设置 XML 和 `PinyinIME` 中已无在线系统词典更新入口及任务注册。

## [0.13.0] - 2026-07-21

对应 Compatibility v18 / versionCode `4520330`。

### Removed

- 移除设置「其他」页面中的「发送使用情况统计信息」开关。
- 移除设置菜单中的「发送反馈」入口，以及 Manifest 中的拼音反馈 Activity、Google User Feedback Activities 和上传 Service。
- 移除 Manifest 中的 Firebase Instance ID Receivers、Service 和 Firebase JobDispatcher Receiver，阻止失效的注册、广播及后台任务入口被系统启动。
- 停止在 `PinyinApp` 中创建 `Laym`，不再注册 Clearcut/Primes 的每日 ping、IME 事件和键盘事件统计处理器，也不再创建 Clearcut 上传适配器。

### Preserved

- 保留本地 `IMetrics` 接口供旧框架内部计时和状态逻辑使用，但不挂接任何网络上传处理器。
- 用户词典同步和在线词典更新暂未在本次清理范围内。
- 横向符号/表情分页继续保持 v17 已恢复的原版逻辑。

### Changed

- versionName：`4.5.2.193126728-arm64-v8a-a16compat18`。

### Testing

- APK 已重建、签名并覆盖安装，Manifest 和设置 XML 中已无 Firebase、User Feedback、使用统计及发送反馈入口。

## [0.12.0] - 2026-07-21

对应 Compatibility v17 / versionCode `4520329`。

### Reverted

- 完整回滚此前所有针对全键盘符号、标点、表情横向分页的修改，包括早期将翻页提交距离从 25 dp 降至 8 dp、移除最低 fling 速度条件，以及 v14-v16 的 touch slop、方向、分页状态桥和强制翻页实验。
- 横向分页器 `lk`、`mq` 及 `PageableSoftKeyListHolderView` 恢复原版 APK 的触摸阈值、释放判定、动画、方向和事件处理。
- 保留已经验证正常的九宫格左侧纵向列表修复、高刷新率请求、Android 16 手写及导航栏兼容补丁。

### Changed

- 为允许覆盖安装已经发布到手机的高 versionCode 测试版，回滚构建使用 versionCode `4520329` 和 versionName `4.5.2.193126728-arm64-v8a-a16compat17`。除横向分页代码恢复原版外，其余功能代码以已验证的 v13 为基线。

### Testing

- 已从 v13 APK 重新解码并重建，签名验证通过，随后成功覆盖安装到 Pixel 10 Pro。

## [0.11.0] - 2026-07-21

对应 Compatibility v13 / versionCode `4520325`。

### Fixed

- 修复静止点击被错误归类为滚动：不再依据子 View 事件坐标位移，因为现代 Android 的事件副本和坐标转换会让同一次静止触摸在不同分派阶段出现较大的局部坐标差。
- 改为在内部 `ScrollView` 完成每个 `MOVE` 后比较实际 `scrollY`。只有列表内容确实移动至少 1 px 才设置滚动状态；静止点击不会取消，快速连续滑动也不再依赖不稳定的事件坐标。
- 保留 v12 的释放时序，内部列表继续先收到原始 `ACTION_UP`，不影响惯性滚动。

### Changed

- versionName：`4.5.2.193126728-arm64-v8a-a16compat13`。

### Testing

- APK 已重建并签名；安装时手机已从 ADB 断开，等待重新连接后安装。

## [0.10.0] - 2026-07-21

对应 Compatibility v12 / versionCode `4520324`。

### Fixed

- 修复 v11 中普通点击也被取消的问题：现在外层在每次新的 `ACTION_DOWN` 时无条件清除上一手势的滚动状态。
- 恢复滚动惯性：不再提前修改送往内部 `ScrollView` 的释放事件。列表先接收原始 `ACTION_UP` 并计算 fling，随后才把外层自定义按键管线即将处理的事件改为 `ACTION_CANCEL`。
- 避免快速连续滑动时因前一手势状态残留而随机输入符号。

### Changed

- versionName：`4.5.2.193126728-arm64-v8a-a16compat12`。

### Testing

- 已覆盖安装独立包名版本，等待分别复测单击、慢速拖动和快速甩动。

## [0.9.0] - 2026-07-21

对应 Compatibility v11 / versionCode `4520323`。

### Fixed

- 原版在 Android 16 上可复现同样问题，确认这是旧触摸实现与新系统事件分派之间的兼容问题，而非此前补丁单独引入。
- 旧实现假设在内部 `ScrollView` 修改 `MotionEvent` 后，外层 `SoftKeyboardView` 会看到同一个已修改对象。现代 Android 向子 View 分派经过坐标转换的事件副本，内部副本改为 `ACTION_CANCEL` 后，外层自定义按键管线仍会收到原始 `ACTION_UP`，因而选中滑动起点。
- 新增显式滚动状态桥：内部列表检测到实际纵向移动后记录状态；外层 `SoftKeyboardView` 在处理自己的原始释放事件前读取该状态并将其改为 `ACTION_CANCEL`。

### Changed

- versionName：`4.5.2.193126728-arm64-v8a-a16compat11`。

### Testing

- 已覆盖安装独立包名版本；官方原版继续保留，可直接切换对比。

## [0.8.0] - 2026-07-21

对应 Compatibility v10 / versionCode `4520322`。

### Changed

- 兼容版应用 ID 改为 `com.google.android.inputmethod.pinyin.compat`，可与官方原版 `com.google.android.inputmethod.pinyin` 并存，方便同机对比触摸行为。
- 同步隔离用户词典 Provider authority，避免与原版冲突。
- 应用中文名及其他语言显示名称保持原样，不添加「改版」或其他后缀。
- versionName：`4.5.2.193126728-arm64-v8a-a16compat10`。

### Testing

- 已在 Pixel 10 Pro 成功安装独立包名版本，并确认系统同时识别两个不同的输入法组件。

## [0.7.0] - 2026-07-21

对应 Compatibility v9 / versionCode `4520321`。

### Fixed

- 根据真机现象修正问题定义：列表本身能够滚动，误选固定发生在松手时，并选择滑动起点处原先按住的候选或标点。
- 不再依赖 `GestureDetector` 的方向判定或外层布局坐标。滚动容器 `awo` 直接记录本次手势的起始 Y 坐标；只要纵向总位移超过系统 touch slop，就在释放进入子按键和外层输入管线前把 `ACTION_UP` 改为 `ACTION_CANCEL`。
- 普通静止点击仍保留原始 `ACTION_UP`。

### Changed

- versionName：`4.5.2.193126728-arm64-v8a-a16compat9`。

### Testing

- 已重建、签名并覆盖安装到 Pixel 10 Pro，等待九宫格左侧列表真机复测。

## [0.6.0] - 2026-07-21

对应 Compatibility v8 / versionCode `4520320`。

### Fixed

- 确认九宫格左侧误上屏发生在 `ACTION_DOWN`：`TappingActionHelper` 会在手指按下时立即建立并执行 `PRESS` 动作，因此在 `ACTION_UP` 阶段发送取消事件已经太晚。
- 对九宫格左侧面板改用延迟判定：标准 View 事件仍实时交给 `ScrollView`，自定义按键处理管线暂不接收 `DOWN/MOVE`。松手时若发生纵向移动则不生成按键事件，没有移动则补发完整的 `DOWN/UP` 点击序列。

### Changed

- versionName：`4.5.2.193126728-arm64-v8a-a16compat8`。

### Testing

- 已重建、签名并覆盖安装到 Pixel 10 Pro，等待九宫格左侧候选及标点列表真机复测。

## [0.5.0] - 2026-07-21

对应 Compatibility v7 / versionCode `4520319`。

### Fixed

- 在 `SoftKeyboardView` 的外层自定义触摸管线增加仅针对九宫格左侧面板的纵向滑动保护。该输入法在标准 View 分派之后还会再次处理同一个事件，解释了仅在内部 `ScrollView` 取消释放仍会上屏的问题。
- 分页器的翻页提交距离从 25 dp 降至 8 dp，并取消「位移达标后还必须同时达到最低 fling 速度」的限制，使慢速短距离滑动也能翻页。

### Changed

- versionName：`4.5.2.193126728-arm64-v8a-a16compat7`。

### Testing

- 已重建、签名并覆盖安装到 Pixel 10 Pro，等待真机交互复测。

## [0.4.0] - 2026-07-21

对应 Compatibility v6 / versionCode `4520318`。

### Fixed

- 九宫格左侧候选/标点滚动容器现在从完整的 `dispatchTouchEvent` 事件流识别滑动，并在事件到达子按键前取消释放，修复滑动结束时内容直接上屏。
- 撤销 v5 对分页容器 `ACTION_UP` 处理顺序的错误修改；该修改会把正常轻扫改成取消事件，导致全键盘标点页必须拖过半页才能翻页。

### Changed

- 在 Android 11+ 为整个输入法窗口显式请求 120 Hz 帧率，改善分页滑动和候选区展开/收回动画的流畅度；系统会按屏幕能力选择最接近的刷新率。
- versionName：`4.5.2.193126728-arm64-v8a-a16compat6`。

### Testing

- 待在 Pixel 10 Pro / Android 16 真机复测九宫格滚动、全键盘标点翻页及输入法窗口实际呈现帧率。

## [0.3.0] - 2026-07-20

对应 Compatibility v5 / versionCode `4520317`。

### Changed

- 首次使用引导在 Android 15+ 更新为 Material Design 3 风格，支持浅色和深色配色。
- 更新引导页的排版、圆角按钮、完成状态容器、页面背景和系统栏颜色。
- 从首次使用流程中移除匿名使用情况选择页面，统计偏好继续保持默认关闭。
- 最终完成按钮和系统返回键现在会关闭整个引导任务，不再露出功能介绍或应用设置。
- 首次启动始终使用完整页面集合，避免输入法启用前后页面指示器从 2 个变成 4 个。
- 使用 MD3 主色和轮廓色明确区分当前页面指示器，并优化已完成步骤的圆形勾选状态。
- 候选与标点翻页列表在滑动结束时先发送取消事件，避免松手误选触点下的内容。
- versionName：`4.5.2.193126728-arm64-v8a-a16compat5`。

### Testing

- APK 已通过 apktool 2.12.1 重建，引导流程及候选/标点滑动修复等待 Android 16 真机复测。

## [0.2.0] - 2026-07-20

对应 Compatibility v4 / versionCode `4520316`。

### Fixed

- 根据 Android 16 真机 logcat 定位手写首次落笔崩溃：旧绘制器调用了系统不再允许的 `Region.Op.REPLACE`。
- 将手写及滑行绘制路径中的 6 处画布裁剪操作改为 `Region.Op.INTERSECT`。
- 使用成对的 `Canvas.save()` / `Canvas.restore()` 隔离每个笔画点的裁剪区，避免裁剪区持续收缩导致笔迹不可见。

### Changed

- versionCode：4520315 → 4520316。
- versionName：`4.5.2.193126728-arm64-v8a-a16compat4`。

### Testing

- 已在 Pixel 10 Pro / Android 16 真机验证：手写笔迹显示、中文识别和候选上屏均正常。

## [0.1.0] - 2026-07-20

对应 Compatibility v3 / versionCode `4520315`。

### Added

- 增加 Android 16 系统导航栏主题适配。
- 根据 Google 拼音键盘主题标识选择浅色 `#ECEFF1` 或深色 `#263238`。
- 浅色主题使用深色系统导航图标，深色主题使用浅色图标。
- Android 28+ 同步导航栏分隔线颜色。
- Android 29+ 关闭系统强制导航栏对比度蒙层。
- 在候选区及扩展区更新后重新应用导航栏主题，避免输入时变黑。
- 增加可复现的 apktool 补丁及构建脚本。

### Changed

- targetSdkVersion：26 → 28。
- versionCode：4520313 → 4520315。
- versionName：`4.5.2.193126728-arm64-v8a-a16compat3`。
- 为输入法服务和 Launcher Activity 显式声明 `android:exported="true"`。
- 为开机初始化 Receiver 显式声明 `android:exported="false"`。

### Known issues

- 手写输入会导致输入法进程崩溃，原因待 logcat/native backtrace 确认。
