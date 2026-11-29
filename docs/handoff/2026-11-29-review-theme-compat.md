# 第 5 批 review：主题与兼容性

分支 `review/build-chain`，提交 `686973f8`。

## 发现的问题（reviewer 列出 4 条阻塞项 + 10 条建议）

最严重的是 **Header 装饰层失效会变成输入法崩溃循环**，而不是降级为「Header 不显示」。

## 本轮修掉的

**装饰层失效降级到原生**。`HeaderPlatformHostView.onAttachedToWindow` 原来在
owner / nativeLayer / chrome 任一缺失时抛 `IllegalStateException`，会穿透
`ViewRootImpl` 直接杀进程。`applyPlan` 的 rethrow 也会沿 publish 链穿过
`InlineAutofillCompat` 的类锁崩到框架。

Header 是可选装饰，没有它键盘仍可用。现在 attach 失败保持 `GONE` 并记日志，
render 失败把手势清掉后降级回原生层。抽出 `releaseHost()`，detach 和失败路径共用。

**`views[2]` 无校验**。`HeaderMotionCoordinator.awaitNativeLayout` 直接引用
`views[2]`。三元素是 smali 侧的隐式约定，换两元素就
`ArrayIndexOutOfBoundsException`，位置在原生动画链上。现在校验长度、非空、
回调非空，不满足返回 `false` 让调用方走自己的路径。

**面板 alpha 可能永久停在 0**。`begin()` 把面板 alpha 置 0，依赖布局完成才恢复。
布局一直不完成时没有兜底。现在加 500 ms 超时，超时后 `complete(false)` 恢复 alpha。

**简繁键首帧被永久隐藏**。`SimplifiedTraditionalToggleKeyView.onPreDraw` 首次
测量宽度为 0 时就做几何判定，而隐藏的视图不会再被测量，宽度永远是 0。一旦判成
隐藏，这个键在整个输入视图生命周期里都出不来，用户明明开着设置却看不到。
现在拿不到真实宽度就不做判定。

**StyleSheet 尾部数据被静默丢弃**。`rewriteStyleSheetColors` 遇到非 `0x12` 字段
就 `break`，剩余字节既没解析也没写入，返回的是语法有效但内容不完整的包。键盘用
缺规则的样式渲染，表现是颜色错乱而不是构建失败。现在返回 `null` 让上层保留旧包。
长度计算改用 `long` 防溢出。

## 没修的（留给后续）

- `InlineAutofillCompat` 用显示指标而非键盘窗口宽度算建议宽度
- 主线程 inflate 整个 Candidate 布局只为读一个颜色
- 主题变化后内联建议文字色不更新
- `InlineAutofillRemotePayload.getRequestCandidateTextColor()` 是死数据
- 主题包构建在主线程（换壁纸后下次弹键盘会卡）
- `applyDynamicFunctionIcon` 挂在图标绑定热路径上，无负缓存
- 无条件 `Log.i`，`updateRemoteClip` 每次 layout pass 都打
- `SystemAutoThemeCompat` 里 7 处 `commit()` 可以改 `apply()`
- `freezeDrawable` 每次分配 Bitmap
- `HeaderActionSlot` 未检查的强制转换

## Inline Autofill 的开关

Inline Autofill 目前没有偏好开关，API 30+ 无条件启用。用户已确认这不算违反约定——
`AGENTS.md` 里原本写着的「新增原生能力须默认关闭」是错误总结，已于本轮删除，
`docs/ENGINEERING.md` 同一句也一并删掉。用户计划后续找机会补一个开关，不是现在。

简繁切换键**有**开关：偏好键 `show_simplified_traditional_header_toggle`，契约在
`BooleanSettingContracts.kt`（默认 `true`），设置页在 `KeyboardSettingsScreens.kt`
（「显示简繁切换按钮」），`SimplifiedTraditionalToggleKeyView` 监听该键。
- `softkey_candidate.xml` 的结构契约（`HeaderVisualSlot` 依赖
  `separator.getParent().getParent()`）没有门禁钉住，结构调整只会变成运行时不显示。

## 实机验收

安装后无 FATAL。五个门禁全过：`verify_generated_sources`、
`verify_theme_slot_initialization`、`verify_simplified_traditional_header_toggle`、
`verify_inline_autofill`、`verify_quick_bar_entries`。

本批修复都是防御性的——契约漂移时才触发，正常路径不会走到，所以无法通过 UI 直接
观察。验证方式是确认改动进了 APK（`releaseHost`、`host attach skipped` ×3、
`LAYOUT_TIMEOUT` 都在 dex 里）且没有引入回归。
