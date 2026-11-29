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

在 `FloatingKeyboardCompat.applyInsets` 里，`applyScale` 之前插一步，按当前方向的比例设置
`keyboard_area` 的宽度：

```java
int height = area.getHeight();          // 原生键盘高度，稳定
int targetWidth = Math.round(height * ratio);
ViewGroup.LayoutParams lp = area.getLayoutParams();
if (lp.width != targetWidth) {
    lp.width = targetWidth;
    ((FrameLayout.LayoutParams) lp).gravity = Gravity.CENTER_HORIZONTAL | Gravity.BOTTOM;
    area.setLayoutParams(lp);           // 触发重新测量，按键重排
}
```

`keyboard_area` 的父是 `InputView`（FrameLayout），原本 `layout_gravity="bottom"`，加上水平居中即可。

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

## 四、设置项

### 存什么

两个 float，`aspect_portrait` 和 `aspect_landscape`，值是"宽 / 高"。用现有
`floating_keyboard_preferences` 那一份，跟 `scale`、`x_fraction` 放在一起。

### 默认值怎么办

这需要你定，两种倾向：

**A. 默认"自动"（推荐）**
存 0 表示不干预，保持现在的 `MATCH_PARENT` 行为。用户不碰设置，看到的和现在完全一样，
只有主动调过的人才拿到新排版。好处是不改变现有体验，也方便回退排查。

**B. 默认给合理比例**
比如竖屏 1.4、横屏 1.6，一开悬浮就是新形状。好处是用户不用自己调，坏处是所有人都会遇到
形状变化，属于有感知的行为改动。

我倾向 A：先把能力做出来，验证没问题再讨论要不要改默认。

### 界面

「外观与布局」页现在有主题、单手、悬浮开关、待机透明、恢复默认、快捷工具栏、键盘高度。
比例适合放在"键盘高度"旁边，同一个滑块的样式，横屏竖屏两个。滑块范围建议 0.6 到 4.0，
刚好覆盖"竖长"到"很扁"。

## 五、风险

1. **候选栏变窄**。header 也在 `keyboard_area` 里，跟着变窄，可见候选数变少。功能不受影响，
   但观感变化明显，需要在窄比例下看一眼。
2. **按键文字不缩**。文字用 dp/sp，宽度变窄后不跟着缩，比例调到很窄时数字和英文标注会挤。
   这是"重排版"的固有代价，不是缺陷，但要确认可用。
3. **布局循环**。在 `onComputeInsets` 里改 `LayoutParams` 会 `requestLayout`。已经把"宽度没变就
   直接返回"写上，正常情况下第二帧之后不再触发。真机上要确认没有抖动。
4. **首次 insets 时视图还没量好**。`area.getHeight()` 为 0 就跳过，等下一次。现有代码对区域为空
   的情况本来就有"底部三分之一兜底"，行为一致。
5. **平板资源**。`sw600dp` 的高度是 337dip，比例算出来的宽度会按这个高度走，逻辑上一致，
   但需要真机确认 `values-sw600dp-land-v13` 有没有别的高度覆盖。

## 六、设备回来要验的清单

按顺序，前两条不过后面不用做：

1. **改宽度后按键真的重排吗**。临时把宽度设成 `height * 1.0`，看三列是否变窄、字号是否不变、
   有没有留白。这一条是方案的地基。
2. **高度是否稳定**。改完等两秒再读一次 `getHeight()`，确认没变，否则比例会抖。
3. **候选栏和快捷工具栏是否正常**。窄比例下展开快捷栏，看图标是否还在一行内。
4. **触控是否准**。窄比例下逐键点一遍，特别是最左最右两列，确认没有错位（这是
   `touchableRegion` 最容易翻车的地方）。
5. **关掉悬浮后是否复原**。开关来回切三次，每次确认键盘回到满宽。
6. **横竖屏各测一遍**，再转一次屏，确认比例跟着方向切换。
7. **平板**（`sw600dp` 设备或 AVD）：同样的宽度变化，确认 337dip 高度那套资源也按比例走。

## 七、还没定的

- 默认值走 A 还是 B
- 滑块范围，以及是否要给"恢复默认"一个统一入口
- 比例是按"整个键盘区域"（含候选栏）算，还是按"按键主体"算。我倾向整个区域，
  因为卡片形状看的是整体边界，但这点要在真机上对比一次再定
