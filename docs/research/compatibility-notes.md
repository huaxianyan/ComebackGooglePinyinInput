# Android 16/17 兼容性记录

## 基础版本

- 原版 package：`com.google.android.inputmethod.pinyin`
- Compatibility v10+ package：`com.google.android.inputmethod.pinyin.compat`
- 原版 versionName：`4.5.2.193126728-arm64-v8a`
- 原版 versionCode：`4520313`
- 当前构建身份与签名策略：以 [version.properties](../version.properties) 为准，正式发行以 [Releases](https://github.com/huaxianyan/ComebackGooglePinyinInput/releases) 为准
- 当前源码 minSdk：23（Android 6.0），与 Compose/AndroidX 依赖下限一致
- 原版 targetSdk：26
- 已验收并合并的现代化阶段：targetSdk 29、30、31、32、33、34、35、36、37
- Android 17 / targetSdk 37：已完成独立适配与 API 37 实机验证，范围见 [专项记录](android-17-api-37-investigation.md)
- 架构：arm64-v8a
- 当前安装下限：API 23。`v2.1.4` 及此前版本的 Manifest 下限为 17，但由于只包含 ARM64，其真实 ABI 安装下限为 API 21，API 17 仅属历史静态门禁范围

## 原生库

以下为原始 APK 的对齐，不代表本轮构建产物。当前构建的重排与实际运行证据见 [16 KiB 专项记录](native-16kb-compatibility.md)。

| 文件 | AArch64 | LOAD alignment |
|---|---:|---:|
| liben_data_bundle.so | 是 | 64 KiB |
| libgnustl_shared.so | 是 | 64 KiB |
| libhmm_gesture_hwr_zh.so | 是 | 4 KiB |
| libhwrword.so | 是 | 64 KiB |
| libpinyin_data_bundle.so | 是 | 64 KiB |

`libhmm_gesture_hwr_zh.so` 同时包含 HMM、滑行输入和中文手写 JNI，当前构建保留完整能力并重排库布局。16 KiB 模拟器已验证库加载与基本输入，普通 4 KiB 真机及用户体验通过。模拟器使用 ARM 转译，未将该证据扩大为全部 JNI 路径或原生 AArch64 16 KiB 真机验收。

## 导航栏问题

旧框架在 `GoogleInputMethodService` 更新候选区/扩展区可见性时，会把导航栏颜色恢复为透明色 `0`。targetSdk 28 下，Android 16 会把该区域呈现为黑色。

补丁在以下时机重新应用主题颜色：

1. `PinyinIME.onStartInputView()` 后
2. 旧框架调用 `Window.setNavigationBarColor()` 后。

## 滑动事件与高刷新率

九宫格左侧的 `ReadingTextCandidateHolderView` 继承自混淆类 `awo`（`ScrollView`）。旧实现仅在 `onTouchEvent()` 中把事件交给 `GestureDetector`，但手势开始时事件通常由子 `SoftKeyView` 持有，导致检测器漏掉 `DOWN`。此外，`SoftKeyboardView` 在标准 View 分派后还会通过 delegate/motion handler 再处理同一个事件。真机进一步确认列表本身能够滚动，误选固定发生在松手时，并选择手势起点处原先按住的候选或标点；官方原版在 Android 16 上也有完全相同的问题。旧代码隐含假设内部 `ScrollView` 和外层 `SoftKeyboardView` 操作同一个 `MotionEvent` 对象，但现代 Android 在向子 View 做坐标变换和分派时会使用事件副本。结果是内部 `awo` 即使把自己的释放副本改成 `ACTION_CANCEL`，之后运行的外层自定义按键管线仍收到原始 `ACTION_UP`。v11 在 `awo` 检测到超过 touch slop 的纵向位移后通过静态状态桥记录滚动；`SoftKeyboardView` 读取该状态并显式取消外层释放。v12 调整取消时序：内部 `ScrollView` 先接收原始 `ACTION_UP` 以计算 fling，标准 View 分派返回后，才在外层自定义按键处理前改为 `ACTION_CANCEL`。同时每次外层 `ACTION_DOWN` 都清空桥接状态。v13 不再使用事件局部 Y 坐标判断移动，因为现代系统对子事件的坐标变换会造成静止触摸误判；改为在 `ScrollView` 处理完 `MOVE` 后比较实际 `scrollY`，仅当列表内容确实发生位移时才取消外层按键释放。

v5 曾把两个分页容器的取消辅助器提前到父分页器之前执行。这会让分页器把有效的 `ACTION_UP` 当作 `ACTION_CANCEL`，慢速滑动只能依靠超过半页的位移翻页。v6 恢复原始调用顺序；v7 进一步把提交距离从 25 dp 降至 8 dp，并移除最低 fling 速度的附加条件。

Pixel 10 Pro 的屏幕工作在 120 Hz，但旧版输入法没有帧率偏好。v6 曾同时通过窗口 `preferredRefreshRate` 和 `View.setFrameRate()` 固定请求 120 Hz，真机使用中可能妨碍 LTPO/ARR 降频并引起异常发热。v29 对照 Gboard 改用 Window touch boost，但真机确认它不能使 2018 年 Google 拼音的旧 Surface 生成高频帧；v30 实验性的交互期 View vote 也没有带来可感知改善。因此 v31 完全移除 `FrameRateCompat`、Window boost、固定/临时 View vote 及相关生命周期注入，恢复由 Android 系统默认调度帧率。

完成 target API 现代化后，当前实现只在 API 36 的明确原生运动生命周期内调用 `View.setRequestedFrameRate(HIGH)`：Candidate 展开/收起绑定 80 ms Animator，Emoji、颜文字和标点/符号分页绑定 dragging 及 Scroller settle。结束、取消、隐藏或 detach 后立即恢复 `NO_PREFERENCE`。两条路径共用 `ViewFrameRateCompat` 反射桥，但不共享 View 状态、不固定具体 Hz，也不启用 Window 级全局 boost。

## 失效网络组件清理

Compatibility v18 停止创建 `Laym`，因此不再实例化 `Lazr` Clearcut 适配器、Primes 监控或向 `Lalh` 注册每日 ping、IME 事件和键盘事件上传处理器。本地 `IMetrics` 调用仍可作为旧框架内部的空处理/计时接口存在。

同时从 Manifest 移除 Firebase Instance ID、Firebase JobDispatcher 和 Google User Feedback 的所有系统入口，并从设置 XML 移除使用情况统计开关及发送反馈菜单。相关库代码暂保留为不可达代码，避免在缺少完整源码和 shrinker 的 smali 重建流程中误删共享依赖。

Compatibility v19 继续移除失效的系统词典在线更新：删除设置分类，不再注册 `new_words_update` 或创建访问 `tools.google.com/service/update?as=pinyinsysdict` 的任务工厂，并移除对应的网络权限功能声明。遗留的 `daily_ping_task` 注册也一并删除。用户词典导入、导出、快捷词典及用户词典同步保持不变。

## 缺少可选系统提供者时的启动保护

部分 OEM 系统会移除 `user_dictionary` 等系统内容提供者。Android 17 下，目标提供者不存在时 `ContentResolver.registerContentObserver()` 会抛出 `SecurityException`，原版 `PinyinApp` 经 `AbstractContentDataManager.d()` 直接注册观察者，导致应用在启动阶段创建失败。当前补丁将观察者注册与注销改为 `ProviderObserverCompat`，只捕获 `SecurityException` 与 `IllegalArgumentException`，注册失败时复位内部已注册标志，使可选功能在缺少提供者时继续运行。现代设置页的「编辑自定义短语」入口同时捕获系统设置 Activity 缺失并显示提示。

2026-12-25 已在移除 `user_dictionary` 提供者的 Android 17.2 16 KiB 模拟器复现并验证，详情与边界见 [issue #18 修复记录](../handoff/2026-12-25-issue18-provider-guard.md)。Gservices 缓存读取路径仍保持原实现，未纳入本次改动。

## 用户词库防丢失

Compatibility v20 为可变词库文件增加恢复层。原版持久化按 `主文件 → _bak`、`_tmp → 主文件` 的顺序轮换，但成功后会删除 `_bak`，并且启动注册词库时完全不检查 `_bak` 或 `_tmp`。如果进程在两个 rename 之间终止，下一次启动会把缺失主文件误判为首次使用并注册空词库。

当前补丁在加载前执行以下恢复顺序：

1. 主文件存在时正常加载。
2. 主文件缺失时优先将 `_bak` 恢复为主文件。
3. 没有 `_bak` 时尝试恢复 `_tmp`。
4. 原生加载主文件失败时，将主文件隔离为 `_unreadable`，恢复 `_bak` 并重试一次。
5. 每次持久化成功后保留上一份 `_bak`，下次保存时才由新一轮轮换替换。

补丁不改变原生 Trie 格式、用户词库的 `size` 阈值 `500000` 或保存时传给 `compact()` 的目标值 `450000`。若主文件和备份都无法加载，输入法仍会降级到空词库以保证可用，但至少保留第一份不可读文件供后续分析。

## target SDK 策略

正式 Release `v1.0.3` 冻结在 target 28。`feat/target-sdk-29` 至 `feat/target-sdk-36` 采用独立长期分支逐级完成验收，最终 target 36 V19 已合并到 `master` 并发布为正式 `v2.0.0`。后续功能分支都从该 target 36 基线创建。Android 17 在这些工作完成后独立适配，target 37 已合并。完整历史、风险和完成条件见 [`target-sdk-modernization-plan.md`](target-sdk-modernization-plan.md)。

已知边界：

- target 29/30：非 SDK 接口和 scoped storage
- target 31+：所有 PendingIntent 必须声明 immutable/mutable
- target 31+：所有带 intent-filter 的组件必须显式 exported
- target 33/34+：动态 Receiver 注册 flags
- target 35+：Activity edge-to-edge、TextView 测量和旧设置 UI
- target 36+：强制 edge-to-edge 和 predictive back
- target 37+：static final 反射、native DCL、本地网络权限和 CJKV IME 辅助功能。

废弃账号同步、Firebase、反馈上传和在线词典更新已在 target 现代化前清理。

## Android 16 / target 36 验收边界

`feat/target-sdk-36` 的 V19 release-like 已在 Pixel 10 Pro / Android 16 上验收。IME Window 覆盖到显示底部，应用收到完整 IME Insets；InputView 内部保留动态测量的非交互底部视觉面，系统导航和手势仍由 SystemUI 控制。

最终视觉规则有意保持狭窄：

- 图片主题普通状态用一个共享逻辑高度绘制上部和导航下方切片，并叠加用户选择的原生 body 阴影
- 新图片裁剪尺寸包含动态稳定导航高度，不重写已有裁剪文件
- 内置主题使用实际 `SoftKeyboardView.background` 延伸键盘主体颜色
- 展开候选不切换导航视觉，不复制候选页、候选行、候选按键或任何候选内容
- 不使用固定导航高度、隐藏 ID、framework 内部类名、反射或 DecorView reparent
- 临时候选/主题诊断已从 release-like artifact 删除。

V19 三按钮和手势模式均保持 IME Insets `[0,1481][1080,2410]`、IME Window `[0,172][1080,2410]`、Surface `shown/HAS_DRAWN`。三按钮 navigationBars 为 `[0,2284][1080,2410]`，手势 navigationBars 为 `[0,2347][1080,2410]`、mandatorySystemGestures 为 `[0,2326][1080,2410]`。这些是动态现场值，不得作为代码常量。

## 手写崩溃

Android 16 真机日志确认，首次落笔时崩溃并非原生库或页面大小问题，而是 Java 异常：

```text
java.lang.IllegalArgumentException: Invalid Region.Op - only INTERSECT and DIFFERENCE are allowed
    at android.graphics.Canvas.clipRect(Canvas.java:874)
    at ayc.drawPenDown(PG:38)
```

旧绘制器使用 `Region.Op.REPLACE` 裁剪画布。当前 Android 版本只允许
`INTERSECT` 和 `DIFFERENCE`。Compatibility v4 将手写及滑行绘制路径中的 6 处
`REPLACE` 改为 `INTERSECT`，避免首次落笔立即终止输入法进程。由于
`INTERSECT` 会累积缩小离屏 Canvas 的裁剪区，手写渲染器还需要在每个点绘制前后
配对调用 `Canvas.save()` / `Canvas.restore()`，否则识别正常但笔迹几乎完全不可见。

手写路径随后会调用：

- `WordRecognizerJNI.initJNICompiledInputToolsNativePointer`
- `WordRecognizerJNI.startRecognition`
- `WordRecognizerJNI.addStroke`
- `WordRecognizerJNI.decode`

已在 Pixel 10 Pro / Android 16（系统报告 4 KiB page size）上验证笔迹显示、
中文识别和候选上屏均正常，未发现后续 JNI 或模型兼容问题。16 KiB page-size
设备仍需单独验证。

## 遗留声明边界

以下限制在多个版本中反复出现，统一记录在这里，版本化 Release Notes 不再重复：

- **架构**：APK 仅提供 `arm64-v8a`，当前最低支持 API 23。Manifest 下限 17 与 ABI 下限 21 的说明仅适用于 `v2.1.4` 及此前版本。
- **旧 ART 隔离**：受支持的 API 23–29 不解析 API 30 的 Inline Autofill 类，API 23–35 不解析 API 36 的帧率方法。低版本设置与引导验证采用模拟器，API 27–29 未实测，不描述为真机验收。
- **Inline Autofill 依赖**：需要 Android 11/API 30 及以上，实际能力取决于当前 App、Android Autofill Framework 和用户选择的 Autofill Provider。
- **TalkBack 与 Inline Suggestions**：touch exploration 下尚未完成独立验收，因此继续不声明 `supportsInlineSuggestionsWithTouchExploration`。
- **16 KiB native page-size**：原生库布局已适配并经实际 16 KiB 模拟器验证，普通 4 KiB 实机回归通过。ZIP alignment 与 ELF 校验分别执行，原生 AArch64 16 KiB 真机未测，完整路径和转译边界见专项记录。
- **预测性返回与动效**：现代设置的当前范围已验收，不要求主题编辑、首次引导或原生键盘使用同一返回方式。Material 3 使用公开 Expressive 接口的预发布版本，最新依赖的完整旧 API 专项未测。
- **Android 17 / API 37**：已完成适配与实机验证，基础回归和其他平台的未覆盖项见 [专项记录](android-17-api-37-investigation.md)。正式签名迁移的静态 SDK 范围与实机证据见 [迁移记录](settings-transfer-signing-migration.md)。
