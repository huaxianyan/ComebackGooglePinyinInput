# 悬浮键盘按宽高比布局：设计与调查

分支 `feat/floating-aspect-ratio`。目标：横屏和竖屏各设一个宽高比，键盘按这个比例排版，
大小继续交给现有的缩放；不开悬浮时保持原样。

这一轮只做调查和设计，没有改实现代码，设备已断开，所有结论来自资源和 smali 静态分析。

## 一、为什么改宽度就能改布局

这是整个方案成立的前提，先说清楚。

### 键盘的宽度完全由容器宽度决定

按键不是写死的 dp，是权重：

`res/layout/keyboard_9key_input_area.xml` 里每一列都是
```xml
android:layout_width="0.0dip"
android:layout_weight="234.0"
```

容器 `InputArea.9Key` 是横向 LinearLayout，`android:weightSum="@integer/weight_sum"`。
左侧的 `T9KeyboardLeftPanel` 同样是 `layout_width=0.0dip` 加 `layout_weight`。
QWERTY 那边对应 `InputArea.Qwerty`，纵向排列，`weightSum=@integer/keyboard_input_area_weight`，
按键也是权重。

也就是说键盘内容没有任何一处依赖绝对宽度，全部按容器宽度等比分配。**容器窄了，按键就变窄，
列宽重新分配。**

### 宽度链上没人锁死

从窗口往下逐层看：

| 层 | 宽度 | 是否锁死 |
| --- | --- | --- |
| SoftInputWindow | 屏幕宽 | 系统管理 |
| InputView | fill_parent | 否 |
| keyboard_area | fill_parent | **这一层可以改** |
| keyboard_holder | fill_parent | 否 |
| header / body | fill_parent | 否 |
| 按键 | 0dip + weight | 否 |

`InputView.onMeasure` 我逐行看过，它只处理高度（`AT_MOST` 时把测量高度对齐到 spec 高度），
宽度直接用 `super` 的结果，没有任何强制。`KeyboardHolder.onMeasure` 同样只对齐高度。

所以把 `keyboard_area` 的 `LayoutParams.width` 改成具体像素值，它就会在 `InputView` 里按这个宽度
排版，内部所有按键跟着重排。

### 高度不受宽度影响

高度链是内容自撑：`InputView` 和 `KeyboardHolder` 都是 `wrap_content`，键盘主体高度来自资源
（竖屏 `keyboard_body_height=209dip`，横屏 `162dip`，`sw600dp` 是 287dip），`BodyInner` 是
`fill_parent` 填满父容器。没有任何一处用宽度算高度。

这点很重要：**宽度改窄不会让键盘变矮**，宽高比可以稳定成立，不会自己抖。

## 二、方案

### 核心改动

在 `FloatingKeyboardCompat.applyInsets` 里，`applyScale` 之前插一步，按当前方向的规则设置
`keyboard_area` 的宽度。比例为 0 就保持 `MATCH_PARENT`，也就是现在的满宽行为：

```java
// 0 表示不干预；竖屏这期恒为 0，横屏只有开了开关且有记录才非 0
float ratio = resolveAspect(area.getContext(), isPortrait(area));
int targetWidth = ratio > 0f
        ? Math.round(area.getHeight() * ratio)     // 原生键盘高度，稳定
        : ViewGroup.LayoutParams.MATCH_PARENT;
ViewGroup.LayoutParams lp = area.getLayoutParams();
if (lp.width != targetWidth) {
    lp.width = targetWidth;
    ((FrameLayout.LayoutParams) lp).gravity = Gravity.CENTER_HORIZONTAL | Gravity.BOTTOM;
    area.setLayoutParams(lp);           // 触发重新测量，按键重排
}
```

`keyboard_area` 的父是 `InputView`（FrameLayout），原本 `layout_gravity="bottom"`，加上水平居中即可。
宽度算出来超过屏幕时按屏幕宽截断。

### 竖屏记录比例是同一个入口

同一处还要负责记录竖屏比例（第五节）。两件事放在一起做，因为它俩都需要「当前是竖屏、视图已经量好、
还没限宽」这个判断：

```java
if (isPortrait && ratio == 0f && area.getHeight() > 0) {
    rememberPortraitRatio(area.getWidth() / (float) area.getHeight());
}
```

记录必须在 `resolveAspect` 返回 0 的分支里做，否则会把限宽后的宽度当成竖屏比例存下来。

### 为什么不用 padding

`applyGutter` 已经在给 `keyboard_area` 加底部 padding，形式上很接近，但左右方向不能照抄：
padding 只让**内容**内缩，视图本身还是满宽，而悬浮卡片的背景、圆角、阴影都挂在 `keyboard_area`
自己身上。用 padding 会得到"窄内容 + 满宽卡片"，视觉上是错的。必须改 `LayoutParams`，让视图
本身变窄。

### 和现有缩放的关系

两者正交，各管一件事：

- **比例** 决定排版宽度 → 决定形状
- **缩放** 继续用现有的 `setScaleX/Y(factor)` 等比缩 → 决定大小

`applyScale` 的 pivot 是 `(width/2, height)`，宽度一变 pivot 跟着变，卡片仍然居中，不用额外处理。

## 三、需要碰的代码点

现有实现里 `area.getWidth() / getHeight()` 出现十次，都是"视图尺寸 × 缩放因子"的写法。
宽度改了之后这些**自动正确**，不需要改，但有几处要单独处理：

| 位置 | 现在 | 为什么要动 |
| --- | --- | --- |
| `applyInsets` | 直接 `applyScale` | 前面插一步设置宽度 |
| `resetScale` | 复原 scale、translation、gutter | **必须把宽度还原成 `MATCH_PARENT`**，否则关掉悬浮后键盘还是窄的 |
| `resetScale` 的早退 | `appliedScale == 1f && scaledView == null` 就返回 | 宽度改过但 scale 恰好是 1 时会跳过复原，要把宽度状态纳入判断 |
| `applyPosition` | `xFraction * range - (1f - factor) * decor.getWidth() / 2f` | **公式只在满宽时成立**，限宽后卡片会偏，详见下一节 |
| `fractionFromTranslation` | `(translationX + (1f - factor) * decor.getWidth() / 2f) / range` | 同一个假设的反向运算，不改会拖一下就跳 |
| `ensureHandle` | `factor >= 1f` 当成「满宽，没得拖」 | 限宽后即使 factor=1 也不是满宽，判断要改成「卡片宽度 ≈ 屏幕宽度」 |
| `freeRange` | `decorWidth - areaWidth * factor` | 这一条仍然对：卡片缩放后宽度变小，可移动范围自然变大 |

`updateHandleBounds`、`updateEditBounds`、`visualRegion` 用的都是 `getLocationOnScreen()` 或
`getGlobalVisibleRect()`，走的是实际布局位置和视图矩阵，限宽后自动正确，不需要改。

### 位置公式在两处失效，这是这轮推出来的

现有实现假设 `keyboard_area` 满宽，于是「缩放后的视觉左边缘」等于 `(1-f) * W / 2`。
限宽后 `keyboard_area` 在 `InputView` 里居中，它的左边界是 `L0 = (W - areaW) / 2`，
视觉左边缘变成 `L0 + areaW * (1-f) / 2`，比原来多出 `(W - areaW) * f / 2`。

拿竖屏的数字算一遍（`W=1080`、`areaW=778`、`f=0.72`）：

```
L0 = 151
视觉左边缘（无 translation） = 151 + 778 * 0.14 = 259.9
现有公式在 xFraction=0 时给出 translateX = -151.2  → 左边缘停在 108.7，不是 0
正确值应为 -259.9                            → 左边缘 0
```

`xFraction=1` 那边同样错，卡片右边缘会到 1188.7，超出 1080 的屏幕 109 像素。

所以水平方向要改成用 area 自己的布局位置，而不是屏幕宽的一半：

```java
float anchor = (decor.getWidth() - area.getWidth()) / 2f
        + area.getWidth() * (1f - factor) / 2f;
translateX = xFraction * range[0] - anchor;
```

`area.getWidth() == decor.getWidth()` 时它就退化成原来的公式，所以满宽行为不变。
`fractionFromTranslation` 用同一个 `anchor` 反解即可。垂直方向只改宽度、不改高度，
那边不用动。

`visualRegion` 用的是 `getGlobalVisibleRect`，走视图矩阵，宽度一变区域自动跟着，`touchableRegion`
不需要额外处理。这也是这个方案比拖边改比例省事的地方。

## 四、这期的范围

**做**：一个「横屏跟随竖屏」开关。打开后，这台设备横屏时的悬浮键盘按竖屏的宽高比排版。
默认关闭，自动（满宽）仍是默认行为。

**不做**：自定义宽高比。这期只在数据和判断上把位置留出来，不加界面。

位置公式的两处修正（第三节）是开关的**前置依赖**：不限宽时它们退化成原式，所以可以先落地、
单独验证不影响现有行为，再接开关。

## 五、开关设计

### 语义

打开后：横屏悬浮的宽高比 = 这台设备竖屏悬浮的宽高比。高度仍用横屏自己的高度资源，
宽度按比例算出来。

为什么不是「宽度和竖屏一样」：竖屏的键盘宽度等于竖屏屏幕宽，那也就是横屏屏幕高（同一个短边），
按这个拿横屏会得到 1080 px 宽。但竖屏键盘高 740 px、横屏只有约 590 px，宽 1080 算出来是 1.83，
而竖屏实际是 1.46，形状对不上。**跟的是比例，不是宽度。**

### 竖屏比例从哪来

横屏时读不到竖屏布局的实测值（配置已经是横屏），所以要在竖屏时记一次：

- **触发**：`applyInsets` 里，悬浮已开、不在编辑模式、`area` 已量好、**当前是竖屏**、**且还没限宽**
- **计算**：`ratio = area.getWidth() / area.getHeight()`
- **存储**：`portrait_ratio`（float，0 表示没记录过）

横屏用它：`width = round(area.getHeight() * portrait_ratio)`。

用实测值而不是拿 dimen 推算，是因为 `keyboard_area` 的高度除了 `keyboard_height` 资源，还叠了
`InputView` 和键盘自身几层 padding，竖屏 740 px 里约有 87 px 不是 `keyboard_height`。挨个加
padding 容易在某个机型上对不上，记一个实测比推一份公式稳。

### 没记录过怎么办

用户先横屏用、从没在竖屏开过悬浮，就没有值。回退到自动（满宽），并在开关下面写一句
「先在竖屏打开一次悬浮键盘」。

不做冷启动估算：横屏和竖屏的 `keyboard_height` 分别是 196 和 249 dip，padding 也不同，
估出来和实测差一成以上，不如不给。

### 默认值

开关默认关闭。它改变横屏观感，主动开启才生效。

### 优先级

将来一共三层，集中在一个函数里判断，将来加自定义值只改这一处：

```
自定义宽高比（这期不做，key 预留）  >  横屏跟随竖屏（开关）  >  自动（满宽）
```

```java
// 只有横屏需要判断，竖屏和自动一律返回 0，调用方据此保持 MATCH_PARENT
private static float resolveLandscapeAspect(Context context, boolean hasPortraitRatio) {
    float custom = preferences(context).getFloat(KEY_ASPECT_LANDSCAPE, 0f);
    if (custom > 0f) return custom;                      // 将来接入
    if (follows(context) && hasPortraitRatio) return portraitRatio(context);
    return 0f;
}
```

竖直方向同理，接口先叫 `resolvePortraitAspect`，这期恒返回 0。

### 数据

都存在 `floating_keyboard_preferences`，跟 `scale`、`x_fraction` 一起：

| key | 类型 | 默认 | 用途 |
| --- | --- | --- | --- |
| `follow_portrait_landscape` | boolean | false | 开关 |
| `portrait_ratio` | float | 0 | 竖屏实测比例，内部用，不给用户看 |
| `aspect_portrait` | float | 0 | 预留，0 表示自动 |
| `aspect_landscape` | float | 0 | 预留，0 表示自动 |

### 界面

「外观与布局」页里，悬浮键盘开关下面加一行「横屏跟随竖屏」，副标题说明横屏会比竖屏矮、
所以宽度按比例收窄。这期不加滑块。

## 六、高级入口的预留

这期只留三样东西，不加任何界面：

1. 两个 float key（`aspect_portrait`、`aspect_landscape`），0 表示自动
2. `resolveLandscapeAspect` 里的判断顺序，自定义值排在最前
3. 设置页里将来放两个滑块的位置：跟「键盘高度」并排，同一个样式

这样下一期做自定义时，只需要加界面和写 key，不用再动排版那层。

## 七、风险

1. **候选栏变窄**。header 也在 `keyboard_area` 里，跟着变窄，可见候选数变少。功能不受影响，
   但观感变化明显，需要在窄比例下看一眼。
2. **按键文字不缩**。文字用 dp/sp，宽度变窄后不跟着缩，比例调到很窄时数字和英文标注会挤。
   这是「重排版」的固有代价，不是缺陷，但要确认可用。
3. **布局循环**。在 `onComputeInsets` 里改 `LayoutParams` 会 `requestLayout`。已经把「宽度没变就
   直接返回」写上，正常情况下第二帧之后不再触发。真机上要确认没有抖动。
4. **首次 insets 时视图还没量好**。`area.getHeight()` 为 0 就跳过，等下一次。现有代码对区域为空
   的情况本来就有「底部三分之一兜底」，行为一致。
5. **平板资源**。`sw600dp` 的高度是 337 dip，比例算出来的宽度会按这个高度走，逻辑上一致，
   但需要真机确认 `values-sw600dp-land-v13` 有没有别的高度覆盖。
6. **比例记录到旧值**。开了开关后在竖屏拖动缩放，`portrait_ratio` 要重新记；切到横屏限宽后又转回
   竖屏，记录的时机必须判断「当时是竖屏且满宽」，否则会把限宽后的比例当成竖屏比例存进去。
7. **分屏和折叠屏**。方向用 `Configuration.orientation` 判断，分屏时按窗口高度比宽度算横竖，
   不要用物理屏幕尺寸。这条要在真机上确认一次。

## 八、设备回来要验的清单

前三条不过，后面的不用做。

**地基（与开关无关，先把这部分验掉）**

1. **改宽度后按键真的重排吗**。临时把宽度设成 `height * 1.0`，看三列是否变窄、字号是否不变、
   有没有留白。这一条是方案的地基。
2. **高度是否稳定**。改完等两秒再读一次 `getHeight()`，确认没变，否则比例会抖。
3. **触控是否准**。窄比例下逐键点一遍，特别是最左最右两列，确认没有错位。

**开关**

4. **竖屏记录到值**。竖屏开悬浮、确认 `portrait_ratio` 被写入且等于实测的宽高比。
5. **横屏生效**。开关打开后转横屏，量一下卡片宽高比，应该和竖屏一致，而不是被拉宽。
6. **来回切不跑偏**。横竖屏各转三次，每次确认位置居中、不超屏（验证第三节那两处公式修正）。
7. **拖动与编辑模式**。横屏限宽后拖卡片到最左和最右，再进编辑模式缩放，确认不跳。
8. **关开关复原**。关掉「横屏跟随竖屏」，横屏立即回满宽；关掉悬浮，键盘完全回原样。
9. **没记录时的回退**。清除偏好后直接横屏开悬浮，应该保持满宽并提示先在竖屏用一次。

**其他**

10. **候选栏和快捷工具栏**。窄比例下展开快捷栏，看图标是否还在一行内。
11. **平板**（`sw600dp` 设备或 AVD）：确认 337 dip 高度那套资源也按比例走。
12. **分屏**。上下分屏里横屏被判成横、左右分屏里被判成竖，没有跑偏。

## 九、还没定的

- 开关的文案：现在叫「横屏跟随竖屏」，副标题还没定
- 没记录过时到底是只提示，还是顺便把「先在竖屏开一次」做成一键引导（这期倾向只提示）

## 十、实现与验证结果

按上面的设计做完了，分支 `feat/floating-aspect-ratio`。Pixel 10 Pro 上实测。

### 实测数据

| 场景 | `areaW` | `areaLeft` | `anchor` | 说明 |
| --- | --- | --- | --- | --- |
| 竖屏、开关关 | 1080 | 0 | 151.2 | 满宽，`anchor` 正好是原式 `(1-f)*W/2` |
| 横屏、开关关 | 2112 | 0 | 295.7 | 满宽，和改动前一致 |
| 横屏、开关开 | 844 | 634 | 752.2 | `844 = 648 * 1.3028`，`634 = (2112-844)/2` |

竖屏记录到的 `portrait_ratio` 是 1.3028（1080 / 829），横屏卡片 608 px、屏幕 2410。

### 两个和设计阶段不一样的地方

**一、`decor` 宽度不是屏幕宽度。** 横屏时 `decor.getWidth()` 是 2112，屏幕 2410，差出来的 298 是侧边的系统栏。
因此卡片在屏幕上的绝对位置会比按屏幕宽推算的左 149 px，这不是错位。位置公式本身在 `decor` 坐标系里是对的：
`858 = 0.5703 * 1504`，正好是 fraction 该去的地方。

**二、高度会变一次，但不是宽度引起的。** 第一次测量 `height=740`，第二次 `829`，差 89 px。
那是 `HANDLE_GUTTER_DP = 34` 乘以 2.625 的密度，拖动条要给底部让出的 gutter padding。
两件事在同一次 insets 里先后发生，看起来像"宽度影响了高度"，实际无关。

### 另一个发现

`applyAspectWidth` 在 `applyScale` 之前跑，此时 `applyGutter` 还没加 padding，所以第一次算宽度用的是
740 而不是 829，宽度会从 740 跳到 829。最终值是对的（第二次 insets 修正），但如果接自定义比例后
出现一次可见的跳动，应该把宽度计算挪到 gutter 之后。

### 状态

- 开关在「外观与布局」页，悬浮键盘和待机透明之后，跟着悬浮开关一起置灰
- `resetScale` 里先还原宽度再走早退判断，关掉悬浮后不会留下窄键盘
- 自定义宽高比仍然只留了 key（`aspect_portrait`、`aspect_landscape`）和优先级，没有界面

## 十一、「完全一样」不只是宽高比

第一版只换了输入视图的 context，宽高比对上了，内部还是不一样：header 比竖屏矮一截，
底行（空格那一行）偏高，右侧收起键没和退格、回车对齐。逐像素对比下来差异 9.05%，
集中在 header 那 40 行（78%）。

原因不在视图，在资源。键盘自己的 `res/xml` 布局和尺寸是 `GoogleInputMethodService` 读
service 资源解析的，跟输入视图的 context 没关系。实测同一个包两种方向：

| | header 高度 | service 资源方向 |
| --- | --- | --- |
| 竖屏 | 105 px（40 dip） | portrait |
| 横屏（只换视图 context） | 89 px（34 dip） | landscape |

所以 header 矮了 16 px，主体被撑高 16 px，底行跟着上移，右侧那列也就错开了。

### 做法

两层一起换：

1. `GoogleInputMethodService.getResources()` 在悬浮开启且横屏时返回竖屏资源
   （`FloatingKeyboardCompat.resourcesFor`，按 context 缓存）。键盘 XML、dimen 全走这条。
2. 输入视图仍用竖屏配置的 `ContextThemeWrapper` inflate，保证 `view.getContext()` 也一致。

两个坑：

- **主题**：直接 `createConfigurationContext` 会丢掉服务主题，inflate 时自定义属性解析不了，
  `InflateException: Failed to resolve attribute at index 13`。要用 `ContextThemeWrapper`
  包一层只换 `getResources()`。
- **方向判断**：`Configuration` 被自己覆盖之后，问它方向就是自问自答，永远答 portrait，
  宽度限制永远不生效。方向改从 `display.getRotation()` 取（视图位置判断用 decor 几何）。

### 结果

Pixel 10 Pro，两张卡片按 `getLocationOnScreen` 的坐标裁成 994×763 逐像素比：

| | 差异 |
| --- | --- |
| 只换视图 context | 9.05% |
| 两层都换 | **0.34%** |

前 680 行全部为 0，剩余差异只在底部拖拽条那块底色渐变。

### 交互问题：两个已修，一个未修

**拖动先瞬移。** 手柄拖动和编辑模式拖动的 `ACTION_MOVE` 里还在用旧的满宽公式
`(1-f) * decor宽 / 2` 算回位，而 `applyPosition` 用的是 `horizontalAnchor`。卡片收窄后两者在
横屏差 475 px，所以第一次移动就跳一下，之后跟着手指但不在手指下面。两处都改用
`horizontalAnchor`。实测长按拖拽条拖 (-200, -100)，中途位移 (-139, -69)，终点 (-200, -101)。

**拖角时锚点角跟着漂。** `applyScale` 只在比例变化或换了视图时才设枢轴，宽高后来变了它不跟着变。
横屏实测枢轴停在 `(1056, 740)`，卡片已经是 `1080 × 829`：1056 是横屏满宽 2112 的一半，740 是加
gutter 前的高度。缩放的全部锚点数学都建立在枢轴 = `(w/2, h)` 上，所以锚点角会漂。改成每次
跟宽高对齐。实测四个角各向外、向里拖，锚点角位移不超过 2 px，相邻角只动一个轴。

**位置串了方向。** `orientation(context)` 读 `Configuration`，被竖屏资源覆盖后恒为竖屏，横竖屏
共用了同一组位置存储。改用 `display.getRotation()`。

另外 `applyInsets` 的兜底触控区域和 `contentTopInsets` 原先取 `DisplayMetrics`，换成竖屏资源后
横屏会量出 1080 × 2410，改成取 decor 自己的尺寸。

### 横屏呼出时底部多一条深色条：已修

现象：输入法呼出后，屏幕底部出现一条 `(24, 25, 32)` 的实心条，高 126 px，
x 172 到 2283，正好是输入法窗口的宽度。

排查时先后排除了我们的视图树、DecorView 的导航栏背景、应用自己的背景和独立窗口，
最后是在输入法窗口里用 `PixelCopy` 读真实像素、发现黑条处是不透明的键盘色，
再在那一轮把视图树打出来才抓到的：

```
InputView
  FloatingCardShadow
  View id=-1  loc=172,954  wh=2112x126  bg=bam    ← 黑条
  FrameLayout（键盘区域）
```

来源是项目自己的 `EdgeToEdgeCompat`（`EdgeToEdgeCompat$ImeInsetsListener`）。它为了让竖屏
键盘延伸到导航按钮底下，在 InputView 里加一条全宽的「底部帧」，tag 是
`ime-navigation-frame`，高度取导航栏高度，由 `ImeSurfaceRendererCompat` 刷成键盘色。

横屏时三键导航栏在右侧，底部 inset 是 0，但监听器会「记住」上次量到的竖屏高度
（126 px）当稳定值兜底，于是横屏也铺了一条。停靠键盘时它正好藏在键盘底下看不出来；
悬浮之后卡片不贴底，它就露出来了。这也解释了为什么时有时无：输入法进程只要在竖屏
收到过一次 insets 就会记住并一直带进横屏；进程在横屏冷启动就没记过。稳定复现步骤：
竖屏呼出一次 → 转横屏 → 呼出。

修法在 `FloatingKeyboardCompat`：悬浮生效期间隐藏这条帧，并把键盘区域的 `bottomMargin`
归零；悬浮关闭时恢复可见并重新派发 insets，让监听器把边距设回去。停靠键盘的行为没动，
包括横屏停靠时那条帧仍垫在键盘下面。


### 悬浮期间整体停用 EdgeToEdge

上一节只去掉了底部帧。之后按「悬浮时禁用 EdgeToEdge，不分横竖屏」把它做全了：

- `EdgeToEdgeCompat$ImeInsetsListener.onApplyWindowInsets` 开头加一个钩子，先问
  `FloatingKeyboardCompat.suspendEdgeToEdge(root)`。悬浮开着就原样返回 insets，整段逻辑不走。
- `FloatingKeyboardCompat` 在 insets 回调里隐藏底部帧、把键盘区域 `bottomMargin` 归零，
  把导航栏颜色设成透明、恢复系统对比度保护（`EdgeToEdgeCompat` 原先把它关了，靠底部帧代替）。
- 悬浮关闭时恢复帧可见、导航栏颜色设回原值、重新派发 insets 让监听器补上边距和对比度设置。

**窗口本身仍然延伸到导航栏底下，没有挪到导航栏上方。** 一开始按字面做了「让窗口避让底部」，
结果竖屏悬浮时导航栏变成应用的白底、三个按钮还是浅色，几乎看不见。原因是系统规则
（`DisplayPolicy.chooseNavigationColorWindowLw`）：输入法窗口可见、导航栏在底部时，
导航栏图标的明暗一律取自输入法窗口，和窗口压不压在导航栏上无关。深色键盘请求浅色图标，
挪开窗口后浅色应用里就没法看。

保持延伸的好处是输入法窗口仍是导航栏背景的归属者：颜色透明加对比度保护，系统会垫一层
中性半透明衬底（实测竖屏浅色应用上是 `(69, 70, 76)`），按钮清晰，也不是键盘色。

实测：

| 场景 | 结果 |
| --- | --- |
| 横屏悬浮，竖屏显示过再转过来 | 底部无横条 |
| 竖屏悬浮，浅色应用 | 导航栏为系统衬底 `(69, 70, 76)`，按钮清晰 |
| 关掉悬浮后的竖屏停靠键盘 | 底部整块回到键盘色，底部帧和边距恢复 |

### 暂缓：两个方向的大小各自记忆

位置按方向分别存（`x_fraction_portrait` / `x_fraction_landscape` 等），缩放只有一个 `scale`，
横竖屏共用：在一边缩放，另一边跟着变。2026-11-30 决定先保持这样，有用户反馈需要不同大小再拆。
拆的时候把 `scale` 加方向后缀，旧的单一值首次读取时作为两边的初始值带过去。

### 调查：横屏下经工具栏切换悬浮时闪烁

录屏逐帧看，两个方向是同一类问题：

- **打开**（停靠 → 卡片）：约 3 帧。停靠键盘整张瞬间消失；新视图先以原始状态出现在
  右上角——没缩放、没定位、底部还是深色带；再跳到记忆位置。
- **关闭**（卡片 → 停靠）：约 1 帧。新视图先以未处理的形态铺满宽度，底部一条深色带，
  下一帧才正常。

原因：键盘显示中切换悬浮时，输入视图是**在窗口可见的状态下重建**的（`onComputeInsets`
投递 `c()`）。新视图画完第一帧之后， insets 回调才把缩放、位移、限宽、表面颜色、隐藏分隔线
这些处理补上；关闭方向还要等 insets 派发后 `EdgeToEdgeCompat` 才把底部帧和边距放回去。
看到的就是这中间的原始帧。

候选方案：

1. **首帧拦截**（推荐）。`c()` 开头已有 `onCardRebuilt()` 钩子，在那里给新视图的
   ViewTreeObserver 挂 `OnPreDrawListener`：发现是新建的卡片，就同步把几何和颜色处理做完，
   做不完就返回 false 取消这一帧，直到处理好为止（要设上限防止永远不画）。效果是干净的
   硬切：旧键盘消失，新键盘直接出现在最终位置和大小。改动量中等，需要把 `applyInsets`
   里的几何处理抽成不依赖 insets 对象的函数。
2. **重建期间隐藏窗口内容**。没有原始帧，但会有一两帧空白，观感是一次眨眼，不如方案 1。
3. **不重建**。停靠和卡片共用一张视图做不到：两者的 inflate 资源不同，原生键盘机制只认一个
   输入视图。

### 实现：首帧拦截

按方案一做了，另外查出并修了第二个来源。录屏逐帧复核，两个方向都是旧键盘直接换成到位的新键盘，
没有原始帧，也没有空白帧。

**来源一：新视图的第一帧早于几何处理。** 修法分两层：

- `c()` 返回后、第一次布局之前，`FloatingRebuild` 的 Runnable 立刻调 `afterInputViewRebuild`，
  能提前做的先做掉。
- `c()` 开头的 `onCardRebuilt(service)` 给窗口挂 `OnPreDrawListener`：新视图尺寸还没出来就取消这一帧，
  出来了就调一遍 `applyInsets`（传一个临时的 `Insets`），布局相关状态有变化或有待处理的布局请求就取消，
  否则放行并卸载。最多拦 8 次。
- 一个坑：`c()` 之后紧接着有一次「绘制前」回调，这时卡片视图高度是 0。第一版把它当成「没事可做」直接放行并卸载，
  拦截等于没挂。

**来源二：旧视图被提前套上新模式。** 点下开关后，下一次 insets 回调比重建先到，它按新的开关值处理屏幕上
的旧视图：停靠键盘被加上拖拽留白（黑带一闪），卡片被还原成全宽。现在 `cardOnScreen()` 在视图 inflate 之后
一律以视图自己的模式为准，设置值要等新视图到位才生效。导航栏样式和 `suspendEdgeToEdge` 也走这个判断，
和屏幕上的视图一起切换。

`c()` 本身约 70 到 90 毫秒，期间显示的是上一帧，所以观感是旧键盘停一下、新键盘直接出现。

### 修复：竖屏卡片被误判为停靠（九宫格用户发现）

用户用九宫格布局时发现横屏布局不对。排查发现「视图是否卡片」误用了「是否以竖屏资源 inflate」的标志：
竖屏卡片不需要资源覆盖，标志为 false，于是竖屏卡片在重建判定、几何和收尾分支里都被当成停靠，
呼出时直接显示全宽停靠键盘（qwerty 下的回归没测出，因为之前竖屏只测过开启组合）。

现在在 `portraitInflateContext`（只在输入视图 inflate 时调用）单独记录 `inputViewIsCard`，
`cardOnScreen()` 和 `syncInputViewMode` 的重建判定都改用这个标志。顺带修了一个预存问题：
竖屏卡片显示中关掉悬浮，重建判定比较的是资源模式标志，两边都是 false，旧卡片永远不会重建。

九宫格横竖屏卡片像素 diff 约为 7%，差异全部是几像素的文字重影，无结构差异；
### 修复：闪烁方案一重做（收窄作用域）与黑线复发

基线（`5560814b`）对照确认：快捷栏展开期间卡片顶部黑线重现、呼出后短时黑线，都是坏版本特有。根因：
首帧拦截器挂在所有重建上且每帧调 `applyInsets`（传占位 `Insets`），额外触发的 insets 流把
「隐藏分隔线」的原生设回可见撑到了下一次 insets 回调之间，黑线停留数秒；快捷栏展开不触发 insets 回调，
线就一直挂着。

重做后的约束：

- 拦截器与 `afterInputViewRebuild` 只在横屏卡片生效（唯一需要提前几何的场景），其余模式零改动。
- 拦截器只读布局签名，不再调用 `applyInsets`，不可能扰动 insets 流。
- 分隔线的确认从「每次 insets 回调」升级为「每次绘制前」（常驻 pre-draw 监听，只读一个缓存的可见性，
  卡片关闭和键盘收起时卸载），布局更新不再依赖下一次 insets 的时机。
- 键盘收起时主动卸载拦截器。

### 结论：撤销闪烁修复，回到基线

收窄版（ap137）用户实测仍然回归：悬浮切换有概率失效、顶部黑线仍在、按住手柄拖动经常停住不跟手、
快捷开关入口闪烁依旧。拖动停住是新症状，说明常驻 pre-draw 监听本身就有运行时代价。

四次尝试（首帧拦截、竖屏误判修正、作用域收窄、绘制前确认）全部引入回归，撤销。分支代码已恢复到
基线 `5560814b`，设备已装回基线包。保留的结论：

- 重建期间旧键盘显示约 70 到 90 毫秒（`c()` 的耗时），这是切不开的底噪。切换瞬间的少量错位帧是它的可见部分。
- 在没有完全吃透 insets 分发时序之前，不要再往重建路径上加钩子。
- 将来如果重做，必须用不触碰输入视图重建路径的机制（例如窗口级快照遮挡），且先在所有模式、
  所有布局（qwerty/九宫格）、拖动场景下建立自动化对照。
开关、收起呼出、转屏的组合回归全过，横屏卡片呼出后黑线窗口消失。
开关、收起呼出、转屏的组合回归全过。证据：`work/9k-land2.png`、`9k-port2.png`、`9k-diff.png`。
录屏的可变帧率只有约 2 帧/秒，不能用来量中间帧的长短，确认靠的是应用内的时间戳日志（已去掉）。
证据：`work/toggle-flicker/` 下 `fl-on`、`fl-off` 是修复前，`v132-a`、`v132-b` 是修复后，各带逐帧拼图。
