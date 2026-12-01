# 悬浮键盘重建机制研究（2026-12-01）

动手修「快捷开关切换悬浮闪烁」之前的完整代码考古。此前四轮盲目修复全部失败
（见 `2026-11-30-floating-aspect-ratio-design.md` 的结论一节），本轮目标是把
反编译代码里的重建链、insets 分发、绘制时序全部摸清，再设计方案。
研究基于 `work/floating-f-build/decoded/`（基线补丁后的解码产物），
结论以「证据」/「推断」标注。

## 一、重建链的真实形态

### c() 是同步替换，没有跨帧空白窗

`GoogleInputMethodService.c()V`（`GoogleInputMethodService.smali:2178`）按顺序：

1. 补丁钩子 `onCardRebuilt()`（:2183）——此时**旧视图还在窗口上**。
2. `i()`/`j()` 拆模块、清 KeyboardViewHolder 数组、清 keyboard_area 服务侧引用（:2184-2187）——只清引用，视图还挂着。
3. `onCreateInputView()`（:2202）——inflate 新 InputView（`ims_input_view.xml`），
   经 `portraitInflateContext` 钩子决定资源上下文。
4. `setInputView(newView)`（:2206）——**框架在此移除旧视图、挂载新视图**（框架代码
   不在 APK 内，推断；本类未覆写 setInputView，已核实）。
5. 重新绑定单手模式、AccessPointsManager 等。

【证据】旧视图移除与新视图挂载之间没有跨帧窗口（同一同步方法内完成）。用户看到的
「旧键盘停留 70-90 ms」是 c() 本身的执行耗时（inflate + 绑定），期间窗口显示的还是旧视图。

### 闪烁发生在挂载之后

`setInputView` 后新视图经历 measure/layout 才能首次绘制。【推断】错位帧来自这里：
新视图挂载后、几何（缩放/位置，由 `applyInsets` 在 insets 回调里设置）应用之前，
带着原始几何绘制了一帧或几帧。

### 重建触发链（关键：不可靠）

`rebuildPending` 的置位在 `syncInputViewMode`（FKC:7984，模式不匹配 + 2000 ms 去抖），
消费有两个入口：

- `onStartInputView` 开头（`GoogleInputMethodService.smali:8579`）——只在焦点变化时走。
- `onComputeInsets` 里（:5439）→ `FloatingRebuild.request` → **主线程 Handler post** → c()。

【证据】悬浮开关点击（`FloatingAccessPointHandler.launchFeature` → `setEnabled` 写 prefs）
**不触发重建**，只设 `rebuildPending`。之后能否切换取决于恰好有 insets 回调或输入焦点变化。

**这解释了「有概率无法切换」**：键盘显示中点快捷开关，如果没有事件触发 insets 回调、
焦点也不变，`rebuildPending` 就一直挂着（2 秒节流窗口外还需下一个 insets 事件），
直到某个无关事件才切。【推断，可用日志验证】

## 二、insets 分发机制

- `onComputeInsets`（`GoogleInputMethodService.smali:5417`）是 AOSP 框架回调，应用内无调用者。
  触发 = 框架窗口 frame 变化 / 显示隐藏 / `requestApplyInsets`。不是定时回调。
- `requestApplyInsets` 全 APK 只有 7 处调用，其中补丁的
  `EdgeToEdgeCompat$ApplyInsetsRunnable` 每次还会 `dispatchApplyWindowInsets + requestLayout`，
  形成「每个布局回合都拉起 insets」的模式。
- `FloatingKeyboardCompat.applyInsets`（FKC:846）挂在 onComputeInsets 里，每次 insets
  计算都执行缩放/位置/装饰件调度。
- 【证据】键盘内容布局变化本身不触发 insets；几何变化后靠框架重算或 `requestApplyInsets`。

## 三、顶部分隔线（黑线）的真实机制

【证据，此前的理解是错的】

- 分隔线 = `ims_input_view.xml` 里 keyboard_area 末尾覆盖层中的
  `<ImageView style="@style/KeyboardTopSeparator" />`（1 dp 高，无 id，
  tag `.divider.horizontal.top.for-keyboard-base-area`）。
- 它**始终 VISIBLE，没有任何代码把它 setVisibility(VISIBLE)**。显示与否由主题颜色控制：
  基础主题 `ColorKeyboardTopSeparator = transparent`，纯色主题 = opaque（`styles.xml:804/2925`）。
  主题引擎 `baw.apply(View)` 按规则把颜色应用到 view。
- 基线的 `hideTopHairline`（GONE）此后没有代码再设回 VISIBLE（`restoreTopHairline` 除外）。
  6ef22211 注释说「布局更新会把它重新设回可见」，具体是哪条路径本轮没有找到，
  【推断】是主题引擎在主题资产重载时重建该 view 或其 drawable。
- 坏版本黑线复发的直接原因仍可归为：重建路径上的额外 insets 流量打乱了「GONE 后
  原生重建 view」的时序。根修方向：**确保卡片模式下这条线的宿主覆盖层不含它，或
  隐藏操作在主题重载后依然成立**（每次绘制前确认是有效手段但代价高，见四轮失败记录）。

## 四、快捷栏（AccessPoints）机制

- `>` 入口 = `key_pos_header_access_points_menu` SoftKeyView，keycode
  `OPEN_ACCESS_POINTS(-0x2755)`，点击由 `GoogleInputMethodService` sparse-switch 分发到
  `AccessPointsManager.a(Z)` 展开。
- 展开只做 header 内部可见性切换 + bar 内部 addView + 动画，**不重建 InputView**【证据】。
- 悬浮开关条目点击 → `FloatingAccessPointHandler.launchFeature` → `setEnabled(!enabled)` →
  `collapseAccessPoints()`。【证据】
- 【推断】点击入口瞬间的视觉变化来自：同帧多重可见性切换 + `requestLayout` +
  补丁的 `HeaderMotionCoordinator.prepareNativeMotion` 几何协调，而非重建。

## 五、手柄拖动

【证据】拖动核心路径：`handle.onTouchEvent → FKC.onHandleTouch(MOVE) →
setTranslationX/Y(keyboardArea) → RenderNode 重绘`，不走 layout，天然跟手。
`applyInsets`/`applyPosition` 在 `dragging/editing` 时直接短路。
【推断】ap137 的「拖动停住」来自常驻 pre-draw 监听的每帧开销 + visibility 切换引发的
invalidate 循环，或拖动中恰好发生重建（c() 换视图导致拖动状态失效）。撤掉常驻监听后
此症状应消失（基线用户已验证拖动正常）。

## 六、快照遮挡方案的可行性（本轮设计，未实现）

目标：重建期间让屏幕上的旧画面保持到新视图几何就绪，视觉上无中间态。

【证据】结构上完全可行：

1. **快照时机**：`onCardRebuilt` 钩子（c() 开头）时旧视图仍挂载在窗口上，
   `View.draw(Canvas)` 会应用视图自身的 translation/scale（View.draw 内部处理变换），
   画出的即当前屏幕上的键盘视觉。
2. **遮挡层挂点**：新 InputView（FrameLayout 根）inflate 后、`setInputView` 前，
   在其 index 0 插入显示快照的 ImageView——随新视图挂载，正好盖住新视图的错位帧。
   补丁已有同类先例：EdgeToEdgeCompat 在 InputView 内 index 0 插
   `ime-navigation-frame`；`ensureCardShadow` 以 index 0 插卡片父容器。
   不触碰 DecorView 子树（遵守项目约束）。
3. **撤除时机**：新视图完成布局且几何就绪（insets 回调应用过 applyScale/applyPosition）
   后移除。可复用 `scheduleHandle` 的 post-to-view 等待模式（FKC:7099）。
   不需要常驻每帧监听——只在重建后的短暂窗口存在。
4. **边界条件**（设计时需覆盖）：
   - 竖屏卡片/停靠重建同样可用（快照无方向条件）。
   - 快照层的触摸：短暂窗口内拦截或穿透都可接受（<100 ms）。
   - `cardShadow`/`handle` 是旧视图的子装饰，快照把它们一并画进去，新视图就绪后
     移除快照的同时新装饰已在位。
   - 深浅主题、qwerty/九宫格均不影响机制本身。

## 七、可靠切换的修复（独立于遮挡）

`setEnabled` 后不再依赖恰好发生的 insets 回调：点击入口处理链在拿到 service 引用的
前提下直接 `FloatingRebuild.request(service)`（现有 post 机制，去抖保留）。
需在 `FloatingAccessPointHandler.launchFeature` 与 `setEnabled` 之间打通 service 引用
（候选：FloatingKeyboardCompat 缓存最近一次 service 弱引用）。
与 2000 ms 节流的交互：rebuildPending 置位本来就走节流，直达触发复用同一标记即可。

## 八、实施顺序建议

1. 先做「可靠切换」（改动小、独立、可单独验证）。
2. 再做「快照遮挡」（改动集中在重建路径两端，不引入任何常驻监听）。
3. 每一步都先在所有模式（横/竖 × 卡/停）、两种布局（qwerty/九宫格）、拖动场景
   建立录像对照，再请用户验收。

## 九、实施记录

### 第一步：可靠切换（ap139）

 与  缓存最近一次 service 引用； 末尾调
 直接 post （500 毫秒去抖、 未消费时
跳过、service 缺失时退化）。编译契约补  与  两个
stub（生成脚本改为多 stub 文件）。已验证：键盘显示中点快捷开关，prefs 翻转后 1.8 秒内视觉
切换到位；用户实测多次往返无失败。

### 第二步：快照遮挡（ap140）

- （ 开头，旧视图仍挂载）调用 ：仅悬浮开启时，
  用  画当前 InputView（含自身 translation/scale 与 shadow、handle），
  记录当时的方向；非悬浮重建不拍不遮。
-  由 （手写 smali 方法开头）
  调用：新 InputView 已创建、未挂载时插入全尺寸 ImageView（），随视图一起挂载；
  快照超过 800 毫秒或方向不一致（转屏重建）则不装。
- 遮挡层经 attach 状态监听挂 pre-draw 回调：新视图完成布局且第一次 insets pass 已应用几何
  （ 不早于拍摄时刻）后自撤；12 帧或 600 毫秒硬上限兜底，pre-draw 返回
  false 抑制整帧，屏幕保持上一帧画面。
- 键盘收起时撤遮挡并清快照。

### 用户验收与「上方跳动」的定位（ap140 到 ap145）

用户验收：两个方向切换可靠、qwerty 正常、拖动正常、黑线无，但「闪烁依然存在」——竖屏悬浮
关闭时跳动区域在屏幕上方。竖屏 30 fps 逐帧取证确认两个独立现象：

1. **关闭方向遮挡缺失**：`captureSnapshot` 用 `isCardEnabled` 判定，但开关翻转先于重建，
   关闭方向在 `c()` 运行时 `cardEnabled` 已为 false，快照拍不到，错位帧直接可见。ap141 改为
   「被替换视图是卡片（`inputViewInPortraitMode`）或请求模式是卡片（`cardEnabled`）」后修复。

2. **窗口收缩过渡帧**：`contentTopInsets` 从全高变停靠值使 IME 窗口 frame 收缩（top 0 到
   1635），其中一帧窗口内容随窗口顶部平移，停靠键盘在屏幕顶部闪现一帧（稳定复现于 y=801）。
   遮挡层挂在 InputView 内随窗口平移，盖不住它。已排除的假设：遮挡撤除时机（放宽硬上限与
   加最少帧数均无效）、快捷栏收起动画冲突（400 ms 延迟重建后仍在）、遮挡层本身（不装遮挡
   仍有该帧）。【更正 2026-12-01】该结论错误：用户实测基线（`5560814b`）竖屏关闭悬浮同样有跳动，
横屏亦然。此前 tgl8 那次「基线无顶部帧」的对照实验实际没有点中开关（enabled 未翻转），
被误读为基线干净。**闪烁是悬浮功能固有的、与我们的补丁无关的问题，横竖屏都存在。**
   布局稳定之后，窗口收缩与内容渲染原子完成；补丁的直接 post 让重建提前，窗口收缩落到布局
   变动中，渲染非原子。

已提交的干净版本（ap145）：oldIsCard 修复 + 可靠触发 + 快照遮挡（原始撤除时机、无延迟）。
窗口收缩过渡帧的候选修法：重建触发对齐基线时序（等待 collapse 完成的可靠信号，而非固定
延迟）、或拍摄移出关键路径后重验原子性。未定，待用户对新版体的感知再决定。
验证（横屏 9key，30 fps 逐帧 311 帧）：卡片到停靠只有 4 个稳定状态，切换瞬间仅 1 帧过渡
（停靠键盘最终位置上方 170 像素），未见持续错位帧。停靠到卡片方向因停靠快捷栏图标坐标无法
自动化定位，留用户手测。
## 十、按「横竖屏都闪」重新定位（2026-12-01）

用户实测基线 `5560814b` 竖屏关闭悬浮同样跳动，横屏亦然：**闪烁是悬浮功能固有的，
与补丁无关**。此前「窗口收缩」的假设被设备实测推翻。

### 硬证据：IME 窗口不随模式改变

`dumpsys window windows` 实测（1080x2410，状态栏 172）：

| 模式 | InputMethod 窗口 frame | contentSize | touchableRegion |
| --- | --- | --- | --- |
| 停靠（enabled=false） | Rect(0, 172 - 1080, 2410) | 2238x1080 | (0,1544,1080,2284) |
| 卡片（enabled=true） | Rect(0, 172 - 1080, 2410) | 2238x1080 | (65,1058,1000,1776) |

窗口 frame 与内容尺寸两种模式完全一致，只有触摸区域变化。**切换不涉及窗口 resize**，
所谓「窗口收缩」不存在，之前的过渡帧解释作废。

### 新的观察：过渡帧里内容被排在窗口顶部

逐帧截图（竖屏卡片到停靠）：过渡帧里键盘的底部功能行（`?123`、空格、回车）出现在
屏幕上部（约 y 700 到 850），下方是应用内容；正常停靠时同一行在 y 2270 附近。
即**新内容被排在窗口顶部而不是底部**，而 `ims_input_view.xml` 里 `keyboard_area`
本身是 `layout_gravity="bottom"`。

### 当前假设（待证据确认）

`c()` 里 `setInputView` 换上新视图后，在第一次 insets pass 应用几何之前，新视图有
一帧按「顶部对齐」被布局并绘制；卡片模式还要等 `applyScale`/`applyPosition` 才到最终
位置，所以这一帧在两种方向都能看到。这也解释了为什么遮挡层无效：遮挡层挂在
InputView 内部（`MATCH_PARENT`），会跟着 InputView 一起被排到顶部，盖不住自己。

### 待取的证据

在诊断构建里给新视图的 pre-draw 加日志（inputView 与 keyboard_area 的 top/bottom/height、
scale、translation、布局轮次计数），复现后读日志确认「顶部布局」是否真实存在及其持续帧数。
确认后再定修法方向（候选：让新视图在几何就绪前不参与绘制，或把遮挡层放到不受输入视图
布局影响的位置——后者与「不往 DecorView 加子视图」的项目约束冲突，需要先讨论）。

## 十一、根因（2026-12-01，有日志证据）

在应用内写入几何日志（每次 pre-draw 记录 `keyboard_area` 的 top/bottom/height/scale/
translation），自动翻转开关一次，竖屏卡片到停靠的连续记录：

```
f=2  卡片      area t=1409 b=2238 h=829  sx=0.866 sy=0.866 ty=-634.39
f=3  翻转后首帧 area t=1409 b=2238 h=829  sx=1.0   sy=1.0   ty=0.0
f=4  正确停靠   area t=1372 b=2112 h=740  sx=1.0   sy=1.0   ty=0.0
```

f=3 就是可见的跳动：**缩放和位移已经复位，布局却还是卡片的高度**。829 与 740 差 89 px，
正好是 `HANDLE_GUTTER_DP`（34 dp）的手柄垫子。底部 2238 是窗口底边，而正确停靠的底边是
2112（导航栏上方）。所以这一帧键盘比最终状态高 89 px、低 126 px，下一帧才归位。

### 机制

`resetScale` 里两步的生效时机不同：

1. `area.setScaleX/Y(1)`、`setTranslationX/Y(0)` —— 立即生效，影响本帧绘制。
2. `applyGutter(area, false)` —— `setPadding` 只发出 `requestLayout`，新的测量结果要等
   **下一次遍历**，本帧仍用旧布局绘制。

于是本帧「新缩放 + 旧布局」= 尺寸与位置都对不上。这不是重建问题：竖屏切换悬浮时
`syncInputViewMode` 两种状态的 `wantPortrait` 都是 false，根本不触发重建，纯几何重设。
横屏切换会重建，但重建后同样走这条重设路径，所以两个方向都能看到。基线同源，因此基线也闪。

### 候选修法（待验证）

把缩放/位移复位推迟到布局生效之后：`resetScale` 里先 `applyGutter(area, false)`，
再用 `area.post(...)` 做缩放与位移复位。这样：

- 第 N 帧：垫子已移除（请求布局），缩放与位移仍是卡片值，本帧用旧布局绘制，画面与卡片完全
  一致，无可见变化；
- 第 N+1 帧：布局已是 740，缩放与位移复位，画面即正确停靠。

风险点：`appliedScale` 记账要与延后复位保持一致；键盘在延后窗口内被隐藏时要取消待执行的
复位，避免作用到下一次显示。

## 十二、五路交叉核查对第十一节的修正

独立核查后，第十一节的结论**部分成立、部分被推翻**，逐条记录：

### 成立的部分

「变换立即生效、布局要等下一次遍历」这条机制成立，且有仓库内独立佐证：
`docs/handoff/2026-11-24.md:1734-1735` 早已记录同一现象——「每次 onComputeInsets 把卡片的
pivot、scale、translation 原样写给环，同一帧生效；不通过 LayoutParams 移动（那样会晚一帧，
就是最早那版拖尾的原因）。。

f=3 的 `sx=1.0 ty=0` 只有 `resetScale` 能产出：`applyScale` 的 factor 被 `MAX_SCALE=0.92`
钳死，物理上不可能是 1.0。

### 被推翻或修正的部分

1. **日志里的 t/b/h 是布局包围盒，不是可见矩形**。卡片帧 `sy=0.866 ty=-634.39` 时可见矩形是
   `885.70..1603.61`，不是 `1409..2238`。第十一节「高 89 px、低 126 px」把两个坐标系混算了：
   89 是布局垫子（可见垫子是 `89 × 0.866 = 77`），126 是导航栏高度，37 = 126 − 89 只是恒等式，
   与缩放无关。实际可见跳变量级比原判断大得多。

2. **126 px 的位移来自另一条路径，不是垫子**。卡片态 `zeroBottomMargin` 把 bottomMargin 清零，
   停靠态由 `EdgeToEdgeCompat$ImeInsetsListener` 在 insets 派发时写回导航栏高度——这是与垫子
   独立的第二个布局级变化，同样落在下一帧。原结论的机制和两种候选修法都没覆盖它。

3. **「竖屏切换不触发重建」只在诊断构建里成立**。那次实验为了保住探针，把
   `requestRebuildForToggle` 短路了（`if (true) return`）；真实路径是 `setEnabled` 末尾无条件
   post 一次重建。所以「竖屏是纯重设」这个说法不能推广到用户实际路径，f=4 是否为同一视图
   未被证实（日志缺视图身份字段）。

4. **f=3 是否就是用户看到的那一帧，没有证据**。第十节记录的过渡帧（底部功能行出现在屏幕上部
   y 700 到 850）与 f=3 的几何互斥——f=3 的功能行必在 y 2200 附近。两者是两个不同的帧，
   第十一节把它们混为一谈。

5. **结构性改造方案内部自相矛盾**：若保留 126 px 边距再用 translationY 下移覆盖导航栏，
   卡片渲染底边就与窗口底边重合，手柄无处可放（垫子本来就是给它的）；若不下移，卡片整体上移
   126 px，视觉与现在不一致。另有硬阻塞：`suspendEdgeToEdge` 返回 true 会短路整条
   `EdgeToEdgeCompat` 链，margin 根本不会被写回。

### 结论

「变换与布局不同帧」是被证实的机制，能解释一类单帧错位；但它不是唯一来源，也不是全部症状。
至少存在两个独立现象：

- A 类：离开卡片时 `resetScale` 的变换复位先于垫子移除与 margin 恢复落地（f=3 属于此类）。
- B 类：重建路径上的过渡帧（第十节记录的「内容出现在屏幕上部」），机制未明。

下一步应先用带「视图身份、bottomMargin、可见矩形、是否真正绘制」四个字段的探针，配合录屏
时间戳对齐，把两类现象分开取证，再分别定修法。直接按第十一节的方案改代码不可取。

## 十三、四字段探针取证结果（2026-12-01）

探针记录：墙钟毫秒、视图身份（`System.identityHashCode`）、布局盒、padding、bottomMargin、
scale/translation、可见矩形、nav-frame 可见性，以及 `PRE`（绘制前）与 `DRAW`（真实绘制）成对标记。
触发走真实路径（`setEnabled`）。关键片段：

```
翻转前      id=ad105fb t=1409 b=2238 h=829 pad=89 margin=0   sx=0.866   vis=65,1058,1000,1776
FLIP -> false
+154ms      id=cd03db9 t=0    b=740  h=740 pad=0  margin=126 sx=1.0     vis=0,172,1080,912
+277ms      id=e98d12f t=0    b=740  h=740 pad=0  margin=126 sx=1.0     vis=0,172,1080,912
+290ms      id=e98d12f t=1372 b=2112 h=740 pad=0  margin=126 sx=1.0     vis=0,1544,1080,2284
```

### 事实一：B 类跳动的根因是新视图首帧被排在窗口顶部

新视图的 `keyboard_area` 第一帧布局在 `t=0`（可见矩形 `0,172,1080,912`，即屏幕上部），
下一帧才落到 `t=1372`（导航栏上方）。`PRE` 与 `DRAW` 成对出现，说明这一帧**确实被绘制到屏幕**，
不是被跳过的帧。这与第十节录屏里「底部功能行出现在屏幕上部」完全吻合。

- 机制：新输入视图挂载时父容器高度尚未确定，`keyboard_area` 的 `layout_gravity=bottom`
  在高度为 0 的父容器上等价于贴顶；insets pass 后父容器拿到全高，子视图才落到底部。
- 与 A 类（`resetScale` 变换/布局不同帧）无关：这条路径上是新视图的首次布局，
  没有旧变换参与。两类现象由此彻底分开。

### 事实二：切换触发了两次重建

`id` 从 `cd03db9` 变为 `e98d12f`、输入视图从 `0xc9a2a14` 变为 `0x3272cc2`，两次间隔 123 毫秒。
原因是第一步的改动存在缺陷：`requestRebuildForToggle` 直接 post 一次 `FloatingRebuild`，
随后 `applyInsets` 里的 `syncInputViewMode` 因模式不匹配又置 `rebuildPending`、再由
`consumeInputViewRebuild` post 第二次。**双重建把可见异常放大了一倍**（顶部错位帧出现两次）。

### 事实三：margin 在首帧已是 126

首帧的 `pad=0 margin=126` 说明垫子与边距的恢复在同一次布局里已经生效，问题只是父容器高度。
这与第十一节「垫子晚一帧」的推断不符——在重建路径上并不成立，该推断只适用于不重建的重设路径。

### 修正后的修法方向

1. **先修双重建**：`requestRebuildForToggle` 与 `syncInputViewMode` 只能有一条路径产出重建。
2. **遮挡层改挂到窗口内容帧**：现有快照层挂在 `InputView` 内部，会跟着新视图一起被排到顶部，
   所以盖不住（这与实测一致）。手柄已经是加到 `android.R.id.content` 的先例，
   快照层照同样方式挂到内容帧、按旧视图的屏幕矩形定位，等新视图几何就绪后移除。
3. 不再需要「延后复位」那类时序补丁：重建路径上的错位来自首帧布局，与变换无关。

## 十四、修复与验证（2026-12-01）

### 改动

1. **单次重建**：`requestRebuildForToggle` 在 post 重建的同时更新 `lastRebuildRequestMs`。此前 `rebuildPending` 被 `consumeInputViewRebuild` 取走时新视图尚未创建，`syncInputViewMode` 随即又置一次标记，导致同一开产生两次重建（实测间隔 123 毫秒）。
2. **遮挡层改挂窗口内容帧**：`captureSnapshot` 改为按可见矩形拍摄键盘区域（`round(w × scaleX)` 尺寸 + `getLocationOnScreen` 定位，`canvas.scale` 后再 `draw`）；`attachSnapshotCover` 把 ImageView 加到 `android.R.id.content`，用 margin 定位到旧位置并 `bringToFront`。移除条件改为「新视图的键盘区域 `getTop() > 0`」，即它回到窗口顶部以下，另有 12 帧与 700 毫秒硬上限。

### 验证方法

检测器：统计每帧上半屏（y 170 到 1000）内键面色 `(236,239,241)` 的像素数。先用已知有问题的旧录屏校验有效性：旧帧分别得 407224 与 604782，正常帧约 500，阈值取 15000。

### 结果

两次独立试验（每个方向各一次，真实 `setEnabled` 路径，竖屏，30 fps 逐帧）：

| 方向 | 帧数 | 顶部异常帧 | 最终状态 |
| --- | --- | --- | --- |
| 卡片到停靠 | 308 | 无 | enabled=false |
| 停靠到卡片 | 318 | 无 | enabled=true |

末帧检查：卡片正常（居中浮动、有阴影与手柄），无遮挡层残留。

### 注意

两次改动同时落地，未单独归因；从机制上看双重建会重复制造错位帧，遮挡层负责掩盖剩余的那一帧，两者都需要。横屏与 qwerty 布局未在本轮自动化覆盖，留用户手测。

## 十五、遮挡方案无效的原因与首帧守卫（2026-12-01）

### 推翻第十四节

第十四节的遮挡层上线后用户仍报跳动。取用户自己操作的会话日志（1697 行、30 次视图创建）逐帧核对，
发现 **50 帧几何为 `t=0` 并且有配对 `DRAW`**，即错位帧照样画到了屏幕上。两种形态：

```
docked: t=0 b=740 h=740 pad=0 sx=1.0    ty=0         scr=0,172
card:   t=0 b=740 h=740 pad=89 sx=0.866 ty=-666.56   scr=65,-395
```

`scr` 是键盘区域的屏幕坐标。停靠形态画在屏幕顶部（y 172 起），卡片形态甚至画到屏幕上方之外（y -395）。
父容器高度正好等于键盘高度（740），所以 `layout_gravity=bottom` 得到 `t=0`；
这说明**整个输入法窗口当时都停在屏幕顶部**，不是子视图布局的问题。

遮挡层挡不住的根因也随之明确：它按旧键盘的矩形定位，而错位帧画在完全不同的位置，
两者不相交，自然盖不住。

另外日志显示该路径上仍然是多次创建：同一次显示出现 4 个输入视图
（`0x32f16f8` → `0x12d17a6` → `0xc167877` → `0xaa529f8`），前三个都没画就被替换。

### 修法：布局合法前不绘制

新增 `attachFirstFrameGuard`，挂在每个新输入视图上。在 `keyboard_area.getTop() == 0` 期间
让 `onPreDraw` 返回 `false`，即取消这一帧的绘制；窗口表面保留上一次的内容，
新建窗口则为空白（透明）。一旦键盘区域有了正的纵向偏移说明窗口就位，移除监听并放行。
最多拦 6 帧，避免异常情况卡死渲染。

遮挡层同时保留：切到卡片或从卡片切走时它仍负责显示旧画面，两者互补。

### 验证

探针日志：新视图首帧 `keyboard_area` 高度还是 0 时打印 `GUARD hold`，其后**没有配对 `DRAW`**，
说明这一帧确实被取消；窗口就位后 `GUARD release after 1`，随后正常绘制在
`t=1498/1409`（卡片最终位置）。

画面对齐：横屏连续 4 次「呼出键盘、收起」，逐帧检查显示、收起前后的过渡帧，
键盘只在最终位置随淡入动画出现，没有出现在上半屏或其他位置的错位帧。

### 仍未解决

- 用户报告「横屏首次呼出键盘顶部有黑线」，本轮未取到对应帧，机制未确认。
  可能是窗口停在顶部时露出的窗口背景，与本节现象同源，需在同一录屏里定位。
- 单次显示要创建 4 个输入视图，前三个被丢弃。视觉上已被守卫掩盖，但存在主线程开销，
  成因是 `syncInputViewMode` 在 insets 连续变化时反复置位，后续单独处理。

## 十六、守卫放行过早造成的键盘自身跳动（2026-12-01）

首帧守卫上线后，画面错位消失，但键盘自身仍有一次跳动。探针日志给出原因：

```
PRE f=0 t=1498 b=2238 h=740 pad=89   ← 放行并绘制
PRE f=1 t=1409 b=2238 h=829 pad=89   ← 下一帧
```

底边固定 2238，高度从 740 变成 829。差值是 89，正好是抬升垫子（`paddingBottom`）的宽度：
首次绘制时垫子还没进布局，下一帧才补上，于是键盘顶边向上跳 89 像素。
守卫原来的放行条件是 `keyboard_area.getTop() > 0`，第一帧已经满足，所以放得太早。

改为按几何稳定判定：必须在 insets 派发之后，且连续两帧报告的
「top / bottom / height / padding / scale / translation」完全一致才放行，最多拦 12 帧。
首帧画的就是最终几何，跳变随之消失。

### 黑线的取证

在用户提供的录像（`work/toggle-flicker/user-rec.mp4`，探针构建时期拍摄）里定位到该现象：
键盘卡片顶边内侧一行像素 RGB 均为 (32,32,33)，横向覆盖 377 到 795（卡片为 370 到 801），
出现在 22.6 到 25.3 秒，之后消失。卡片上方只有从 240 到 225 的柔和渐变，是阴影带。

排除项：项目内没有任何 `Style.STROKE` 或 `setStrokeWidth` 调用；
`FloatingCardShadow` 用 EVEN_ODD 只填充卡片外侧的环带，填充色 `0x01000000`、
阴影色 `0x1A000000`，都画不出接近纯黑的实线。

当前构建（ap162）横屏呼出后用真实截图连拍 8 张，卡片顶边只有平滑阴影渐变（最暗 241），
未复现黑线。但本节没能在「竖屏托着键盘转横屏、随后第一次呼出」这个具体场景下取得样本，因此不能断言已修复，需要用户在该构建上复现确认。

## 十七、黑线定位：原生顶部分隔线（2026-12-01）

### 现场测量

横屏卡片状态下截屏，卡片顶边 y=136 与 y=137 两行像素全为 `(0,0,0)`，
横向 x=840..1774，正好等于卡片宽度；左右边缘与底边没有黑线。

### 视图树定位

一次性探针遍历窗口全部视图并输出「类名、屏幕矩形、可见性、背景色」，共 1269 条。
与 y=137 相交的视图中有两条符合条件的记录：

```
ImageView x=840 y=136 w=964  h=3  vis=8   (gone)
ImageView x=840 y=136 w=1080 h=3  vis=0   (visible)
```

样式表里对应 `KeyboardTopSeparator`：高度 1dip，`src=?ColorKeyboardTopSeparator`，
标签为 `.divider.horizontal.top.for-keyboard-base-area`，原生用来分隔应用与键盘。
在浮空卡片上它没有意义，还会显示成一条硬黑线。

### 既有隐藏逻辑为何失效

`hideTopHairline` 早已存在，`findHairline` 用几何启发式匹配：
`getTop() == 0`、高度不超过 1 dp、宽度等于父容器宽度减左右内边距。
卡片容器有左右内边距，于是先匹配到宽度 964 的那一个（它本来就已经隐藏），
宽度 1080 的可见分隔线永远轮不到。另外它只在 `ensureHandle` 内调用，
而 `ensureHandle` 在编辑态直接返回，整段被跳过。

修法：`findHairline` 先按标签精确查找，找不到再退回几何启发式；
并在卡片分支里无条件调用一次 `hideTopHairline`，不再依赖 `ensureHandle`。

验证：横屏卡片态截屏后统计纯黑行（像素均值小于 60 且横向超过 300 像素），结果为空；
同一场景修复前为 y=136/137 各 935 像素。

### 守卫再次加强

上一版「连续两帧几何一致」仍可能被两帧都缺垫子的情况满足。
现在额外要求：insets 派发时间必须晚于第一帧尝试时间，即携带完整布局的那一次派发之后才允许放行。
本轮未在设备上取到该修复的逐帧证据（自动化点击连续落到错误的应用界面），
留待用户手测确认。

## 十八、日志核对：守卫有效，分隔线隐藏无效（2026-12-01）

记录版（ap168）跑过一轮真实操作，日志 2265 行：772 次绘制前、696 次实际绘制、773 次布局派发。

### 守卫

两者相差 76 帧，即守卫拦下了 76 帧。实际绘制的几何只有两种：

| 几何 | 次数 |
| --- | --- |
| h=740 pad=0 sx=1.0（停靠最终态） | 383 |
| h=829 pad=89 sx=0.866（卡片最终态） | 311 |
| h=89 pad=89（收起动画末态） | 1 |
| h=0 pad=0 | 1 |

未稳定的短几何 `h=740 pad=89` 出现 0 次。也就是说跳动不是被日志拖慢掩盖的：
如果只是变慢，短几何仍然会被画出来，只是帧间隔变长。
实际是守卫等在 insets 派发之后才放行，短几何的帧全部被取消。

### 分隔线

同一份日志里，773 次布局派发中有 **729 次分隔线是可见的**（`sep=0`）。
说明第十七节「按标签隐藏」在真实运行里没有生效：原生代码会自己布局时把它重新设为可见，
我们在 insets 派发时隐藏，它在随后的布局里又显示回来，绘制发生在我们下一次隐藏之前。

那为什么上一版横屏截图看不到黑线？因为该主题里 `ColorKeyboardTopSeparator` 是
`@android:color/transparent`，线存在但透明。换主题或换状态它就会变黑。

修法：改为在绘制前强制隐藏。首次进入卡片模式时收集一次候选（`top == 0`、
高度不超过 1 dp、宽度大于 300 的子视图），之后每帧只切这些视图的可见性，
避免在绘制路径里遍历整棵树；退出卡片模式时移除监听并清空候选。

验证：横屏卡片态截屏统计纯黑行结果为空。

### 保留的问题

分隔线的最终验证只有横屏卡片态一张截图，且该主题下线条本为透明，
不能区分「隐藏生效」和「本来透明」。需要一个线条不透明的主题下复测。

## 十九、间歇性跳动的剩余路径（2026-12-01）

用户反馈守卫上线后跳动不再每次都出现，而是间歇发生。结合代码可确定一条未被覆盖的路径：

`requestRebuildForToggle` 里有一道 500 毫秒去抖：

```
if (now - lastToggleRequestMs < 500L) return;
```

命中就直接返回，**不创建新视图**，于是切换走「同一个视图原地改布局」的路径：
抬升垫子、底部边距、缩放与位移分散在相邻的几次布局里完成。
此前的守卫只挂在新视图上，放行一次后即失效，因此这条路径完全没有保护，
偶尔被看到一帧中间态。连续快速切换、或者键盘刚呼出就切换，正好落进这个窗口。

修法：守卫改为常驻。判据只看结构性字段（top、height、paddingBottom、bottomMargin），
缩放与位移被排除在外，因此拖动卡片与卡片自身动画不受影响；
结构性字段变化时最多多拦 3 帧等它稳定，首帧逻辑保留原有「等 insets 派发」的条件。

### 黑线

用户反馈黑线消失。这与第十八节的修改方向一致：绘制前逐帧隐藏生效。
但该主题下分隔线颜色本为透明，仍无法排除「本来就看不出」的可能，留待深色主题复测。

## 附：本轮未覆盖的部分

- 框架 InputMethodService（framework.jar）不在解码产物内；setInputView 的移除/挂载
  行为、computeInsets 的精确触发时机为推断。验证方式：hook 日志或反编译设备 framework。
- 主题引擎 `baw` 的资产重载链路（分隔线在主题重载时是否重建）未逐行确认。
- FloatingKeyboardCompat 部分匿名 Runnable（fadeOut、enterEditRunnable 等）未逐行读。
