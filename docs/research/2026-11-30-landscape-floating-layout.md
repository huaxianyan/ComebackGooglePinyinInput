# 2026-11-30 横屏悬浮键盘为什么和竖屏不一样

用户问：横屏的悬浮卡片和竖屏长得不一样，能不能让横屏也用竖屏那套。

先给结论：**布局是同一套，不一样的是尺寸**。横屏那张卡是「矮而宽」的扁条，竖屏是接近方形的块。

## 实测

同一台机器（1080x2410，420dpi），同一个主题、同一个键盘布局（T9 九宫格）：

| | 竖屏 | 横屏 |
| --- | --- | --- |
| 屏幕 | 1080 x 2410 | 2410 x 1080 |
| 卡片尺寸 | 778 x 666 px | 1521 x 433 px |
| 卡片宽/屏宽 | 0.72 | 0.63 |
| 宽高比 | 1.17 : 1 | 3.5 : 1 |

卡片内容逐项对下来完全一致：顶部 `>` / `中,` / `En` / `简` / `▽`，
左侧 `? ! … ~`，数字区 3 列 4 行带 `abc/def` 这类英文标注，
右侧 `⌫` / 方向 / `123` / `⏎`，底部 `?123` `,` `😊` `拼音` `。` `⏎`。

所以不是「横屏换了另一套布局」，而是同一套布局被拉宽又压矮了。

## 尺寸从哪来

宽度和高度来源不同，这点是关键。

**高度来自资源**，横屏有独立的一套：

`res/values/dimens.xml`（竖屏默认）
```xml
<dimen name="keyboard_height">249.0dip</dimen>
<dimen name="keyboard_body_height">209.0dip</dimen>
<dimen name="keyboard_header_height">40.0dip</dimen>
```

`res/values-land/dimens.xml`（横屏）
```xml
<dimen name="keyboard_height">196.0dip</dimen>
<dimen name="keyboard_body_height">162.0dip</dimen>
<dimen name="keyboard_header_height">34.0dip</dimen>
```

还有 `values-sw400dp-land-v13` 里的 213/176/37 中间档。

**宽度没有资源控制**。翻遍 `values-land` 和 `layout-land`，没有任何控制键盘宽度的 dimen，
键盘宽度由容器决定，横屏时容器就是整个屏幕宽。T9 的键宽按可用宽度等分，于是每一列被拉到竖屏的
两倍多。

悬浮卡片的尺寸 = 键盘视图尺寸 × 缩放因子（默认 0.72，见 `FloatingKeyboardCompat.applyScale`），
所以两边一起被放大。

## 顺带补上上一轮的空白

上一轮查横屏为什么没有单手模式入口，我说「没找到代码依据，只有行为证据」。现在找到了，
在资源里，不在代码里：

```xml
res/values/bools.xml        <bool name="supports_one_handed_mode">true</bool>
res/values-land/bools.xml   <bool name="supports_one_handed_mode">false</bool>
```

另外 `values-small-v4`、`values-sw600dp-v13`、`values-television-v13` 也都声明为 `false`。

也就是说原生的处理方式是：**在资源层面声明「这个配置下不支持单手」**，代码读这个 bool 决定要不要
提供入口，完全不去读也不去改单手的偏好值。这正好印证了用户的判断：它不跟设置较劲，而是让能力
本身在这个配置下不存在。

顺带说明 `values-land` 里只有这么一条 bool，没有别的键盘配置，所以横屏的差异确实集中在这个
bool 加那几行 dimen 上。

## 要让横屏用竖屏布局，等价于什么

目标翻译成一句话：横屏时让键盘按 1080px 宽、249dip 高来布局，而不是按 2410px 宽、196dip 高。

分两半看，难度不一样。

**高度**：换资源就行，`values-land` 那三行改成竖屏值，或者用 `createConfigurationContext` 强制
竖屏配置。横屏可用高度 411dp，放 249dp 的键盘占 60%，悬浮卡片本来就不占满，空间够。

**宽度**：没有现成开关。可选的几条路：

1. `InputMethodService` 的窗口宽度改成固定值。IME 的 `SoftInputWindow` 由系统管，宽度一般是
   `MATCH_PARENT`，`setLayout` 不一定生效，得试。
2. 给键盘视图的父容器加左右 padding，让子视图按窄宽度重新测量。键盘会跟着重新排版，按键
   尺寸也随之回到竖屏比例。这条最可能成，也最容易验收。
3. 只调缩放矩阵（`setScaleX` 小、`setScaleY` 大）。改起来最省事，但这是绘制缩放，视图内部
   仍然按 2410 宽排版，横着压窄会让按键和文字变形。不建议。

第 2 条的问题在于 IME 的高度计算跟着视图走，加 padding 后 `onComputeInsets` 报的高度、
`FloatingKeyboardCompat` 算的卡片区域、以及触控区域三者要重新对齐，不是一行改动。

## 判断

属于「动原生布局」的改动，按项目约定要走独立分支和明确授权。风险中等：改的是
`InputView` 的测量路径，影响所有键盘形态（不只悬浮），不是只改悬浮那层包装能解决的。

用户明确说了这轮只调查不开发，所以上面第 2 条没有动手验证，可行性是推断，不是实测结论。
真要做，第一步应该是最小验证：临时给键盘父容器加 padding，转横屏看按键是否回到竖屏宽度，
再决定要不要做完整实现。

## 测试环境

顺带立了一个专用宿主，不再拿浏览器和第三方 app 当试验场：`E:\Dev\ComebackGooglePinyinInput\work\ime-sandbox`，
包名 `dev.sandbox.ime`，十六种输入类型各一个输入框（文本、多行、密码、数字、电话、邮箱、URI、
搜索、autofill 用户名/密码等），顶部实时显示方向、dp 尺寸、密度、键盘高度。
页面白底，卡片边界不会和背景色混在一起。
