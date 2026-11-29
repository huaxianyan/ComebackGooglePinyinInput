# 2026-11-30 剩余三项遗留的处理结论

上一轮（`docs/handoff/2026-11-30-theme-wizard.md`）之后剩下的三项，逐项取证后处理。

## 1. `applyDynamicFunctionIcon` 无负缓存：已修

`DYNAMIC_ICON_MASKS` 原来只记成功判定。`applyDynamicFunctionIcon` 在最大 alpha
不等于 153 时直接 return，而这段判定要 `getPixels` 读满整张位图再扫一遍 alpha。
大多数绑到这里的图标都不是那个 legacy alpha，等于每次绑定都白扫一次。

现在把否定结论也写进表里（值是 `null`），命中时直接返回。判断用 `containsKey`
而不是 `get() == null`，因为 `null` 值本身就是「已判定不需要」。

表是 `WeakHashMap<Bitmap, Bitmap>`，key 是图标位图对象。换主题后拿到的是新位图对象，
旧条目跟着弱引用回收，不需要在 `invalidatePreviewSnapshots` 里额外清理（那里只删文件缓存）。

顺手把设置结果的三个动作提成 `applyMaskedIcon`，两处 return 前复用。

**验证**：你切到动态颜色后（`additional_keyboard_theme=files:dynamic_theme.zip`、
`compat_system_dynamic_color_theme=true`），在测试包上实机看过：

- 键盘整体跟随动态取色，退格图标纯白不透明，没有出现半透明或缺失
- Header 上的分享 / 复制 / 编辑三个图标同样正常
- 转一次横屏再转回，让 Header 重建（缓存第二次命中）：重新截图与转屏前逐像素
  相同，差异只在状态栏时钟区域

改之前也验证过默认主题下键盘与 Header 正常。`SystemAutoThemeCompat` 是 Android 类，
项目没有 Robolectric，`patches/java` 不进 JVM 单测；上机截图是目前的验证方式。

中间失败过一次：在设置页点「动态颜色」卡片两次都没生效，偏好没变，没查出原因就停了。
后来你自己切过去，因此上面的验证才成立。如果之后在动态主题下看到功能图标不显示或颜色
不对，先怀疑这里。

## 2. `freezeDrawable` 每次分配 Bitmap：不改

查了调用点，只有两处：

- `captureNativeChrome`：Header 重建时一次
- `syncDividerTarget`：剪贴板 rail 同步，左右各一次

divider 是 1 像素宽的窄条，`Bitmap.createBitmap(1, height)` 的开销可以忽略，
而且不在滚动或输入的热路径上。原记录写「每次分配 Bitmap」没错，但没写清频率。
判定为不值得改，不动代码。

## 3. 悬浮键盘的静态 View 引用：仍然挂着

`FloatingKeyboardCompat` 有 9 个 `private static View` 字段，`FloatingAccessPointHandler`
有 `private static instance`。收益是进程内不长期挂着废弃的 View 树，代价是把这些
静态方法改成实例方法或 `WeakReference`，牵动一大片签名，而悬浮键盘的手势、阴影和
吸附逻辑刚刚调稳。没有观察到实际问题（内存或异常），不做。

要动的话先测：反复开关悬浮键盘、切换单手模式、切主题，用 `dumpsys meminfo` 看
进程内存是否随次数增长。没有增长就不必改。

## 实机与设备状态

设备 `59271FDCH002F9`，测试包 `com.google.android.inputmethod.pinyin.floatingtest`。

测试期间把默认输入法临时切到测试包，结束后切回原值
`com.catchingnow.madamada/.ime.MadamadaInputMethodService`，已核对。
为比对各次截图做了一轮横竖屏切换，结束后 `user_rotation` 已删、
`accelerometer_rotation` 恢复 1。
主题偏好未改动。删掉了 `uiautomator dump` 产生的 `/sdcard/ui.xml`。
设备侧没有留下其他产物。
