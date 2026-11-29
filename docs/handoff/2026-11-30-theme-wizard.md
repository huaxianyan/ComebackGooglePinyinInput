# 2026-11-30 主题向导：旋转与重建

合并 `fix/review-leftovers` 之后的下一轮，只处理设置页主题向导的两条遗留。

## 修正一条记错的遗留

上一份交接写「主题向导旋转丢裁剪」，归因于 `remember` 而不是 `rememberSaveable`。
这个归因是错的：`ModernThemeBuilderActivity` 已经在清单里声明了

```
android:configChanges="keyboardHidden|orientation|screenLayout|uiMode|screenSize|smallestScreenSize"
```

旋转不会重建 Activity，`remember` 的状态一直都在。

真实原因是 `CustomThemeBuilderScreen` 的 `onGeometry`：容器尺寸一变就重新 `seed`，
用的是 `initialCropScale` / `initialCropCenter`，也就是打开向导时的取景。用户刚调好的
裁剪被这一段覆盖掉了。所以症状是「转一下回到最初」，不是「状态丢了」。

## 改了什么

**旋转保留取景**。`onGeometry` 分成三种情况：首次测量按已保存的取景 seed；尺寸变化时
把用户当前看的这一块换算回源图坐标再放回新窗口；其余情况只更新几何。

换算里踩了个坑值得记：只保留视图缩放是错的。窗口宽度随容器变，同样的缩放下更宽的窗口
会框住更多画面。要固定的是**图上的矩形**，所以缩放得跟着窗口宽度走：

```kotlin
val carried = scale * (fresh.window.width / previous.window.width)
```

测试 `aRotationKeepsTheFramedRegionOfThePicture` 钉住这一点，断言转前转后取景的源图
矩形一致（容差 0.5 像素）。第一版就是按视图缩放写的，这个测试立刻失败，才改对。

**进程重建恢复**。`onCreate` 里原来有 `if (savedInstanceState != null && model != null)`，
而 `model` 是普通字段，重建后必然为 null——这段永远不会执行。实际效果是重建后要么重新
弹图片选择器，要么对编辑中的主题重新读包，用户之前做的事全没了。

现在：

- `sourceUri` 记住图片从哪来，重建后重新解码（位图几十 MB，不能进 bundle）
- `ThemeBuilderFraming` 上报当前步骤、`cropScale`、源图中心、透明度，单位与写包时一致
- `onSaveInstanceState` 只存来源和这五个数
- 重建后作为 `initialStep` / `initialCropScale` / `initialCropCenter` / `initialTransparency`
  传回去，走的就是「编辑已有主题」那条现成路径
- 亮度页重建时没有 `cropRect` 会是空白，补了计算

## 实机验收

设备 `59271FDCH002F9`，包名 `com.google.android.inputmethod.pinyin.floatingtest`。

**旋转**：编辑模式选图 → 拖动画面上移 → 转横屏 → 转回竖屏。转回后的截图与旋转前
逐像素相同（`ImageChops.difference` 的 bbox 为 `None`）。

**重建**：开发者选项「不停止活动」打开后按 Home 再切回，日志里有
`onActivityRestartAttempt` 和新的 `VRI[ModernThemeBuilderActivity]#2`，确认是新实例。
从裁剪页重建，画面与原图只差状态栏时钟区域；从亮度页重建（透明度改到 100%，默认 0.4），
仍然停在亮度页、滑块 100%、预览不空白。

验收后关掉「不停止活动」、删掉 `user_rotation`、`accelerometer_rotation` 恢复 1、
删掉推送的 `/sdcard/Pictures/crop-test.png`。

改动前把设备上的 `files/dynamic_theme.zip` 拉到本机 `work/device/` 留底，没有在设备上
另建备份目录。

## 还没做的

- `CustomThemeBuilderScreen` 用 `remember` 而非 `rememberSaveable`。旋转已经不需要它了，
  进程重建现在由 Activity 的 saved state 承担，所以不改。
- 交接文档里写的「预览旧回调覆盖」在 `CustomThemeBuilderScreen` 和
  `ModernThemeBuilderActivity` 里都找不到对应代码，`docs/handoff/2026-11-29-review-settings.md`
  只记了一句「可能覆盖」。判定为当时推测，没有实现可改。后续如果再看到预览不跟随，
  先确认是不是这条再说。
- 悬浮键盘静态 View 引用、`freezeDrawable` 与 `applyDynamicFunctionIcon` 两项照旧挂着。

## 本地构建

`work/audit_build.py`（不入库）读 `work/audit-signing/settings-transfer.json` 的 `store`
字段做口令，经环境变量交给 `build_modern_settings_host.py`，命令行和日志里看不到口令。
`--sdk` 指向 `C:\Users\7inaBranford\scoop\apps\android-clt\15859902`，不是
`AppData\Local\Android\Sdk`。
