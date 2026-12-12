# 内联自动填充条与悬浮卡片缩放的适配方式

日期 2026-12-12。讨论的起点是一个判断：自动填充条没有做进键盘，所以卡片缩放要单独适配，
做进键盘里就能像剪贴板那样自动跟随。

## 结论先说

判断的前半句与事实不符，后半句因此也不成立。

- 自动填充条**已经**在键盘的视图树里，位置与剪贴板的条相同，都挂在 Header 平台的 Candidate 槽
- 两者的差别不在位置，在绘制归属：剪贴板是进程内自绘的普通 View，自动填充的内容是
  `InlineContentView`，里面套着一个 `SurfaceControl` 子 surface
- 祖先 View 的缩放不会传到这个子 surface，所以它跟不上卡片变换，与挂在哪个槽无关

## 取证

### 自动填充条的位置

`InlineAutofillRemoteContent` 把框架返回的 `InlineContentView` 挂进
`candidateSlot.getContentHost()`，也就是 Header 平台在键盘表头里的候选槽。
同一条路径上，`ClipboardHeaderModule` 发布 `NATIVE_CANDIDATE`，自动填充发布 `REMOTE_SURFACE`。
两者都在键盘视图树内，差别是呈现类型。

### 框架给的到底是什么

`InlineSuggestion.inflate(context, Size, Executor, Consumer<InlineContentView>)`
返回 `InlineContentView`。官方文档写明内容「shown on a remote surface preventing the host
application from accessing that content」，宿主不能内省、不能注入触摸事件。

AOSP `core/java/android/widget/inline/InlineContentView.java` 里，这个类是 `ViewGroup`，
内部有一个 `SurfaceView`，并把自身缩放传给 surface：

```java
// Any scaling done to the parent or its predecessors would be applied via the surfaces
// parent -> child relation, so we only propagate any scaling set on the InlineContentView itself.
postScaleX = InlineContentView.this.getScaleX();
postScaleY = InlineContentView.this.getScaleY();
```

也就是只有 `InlineContentView` 自己的 `getScaleX()`、`getScaleY()` 会变成 surface 的 post-scale，
祖先 View 的变换不在传播范围。

### 卡片用的是什么缩放

`FloatingKeyboardCompat.applyScale()` 对整个键盘区域做的是 View 变换：

```java
if (area.getPivotX() != width / 2f) area.setPivotX(width / 2f);
if (area.getPivotY() != height) area.setPivotY(height);
area.setScaleX(factor);
area.setScaleY(factor);
```

普通 View 由 RenderThread 自己缩放，子 surface 不在其中。项目里此前的实测现象也一致：
芯片落在变换后的原点，但保持未缩放的像素尺寸，因此才有了 `centreRemote()` 的居中补偿与
`HeaderRemoteSurfaceClipper` 的裁剪。

### 现状为什么最终能显示

现行做法是向框架请求一个**已经按卡片缩放过的尺寸**，再把它按 1:1 摆到变换后的位置居中裁切：

- 请求尺寸 `height × cardScale`，所以内容本身是清晰的，不是放大缩小的位图
- 位置按 rail 的变换后宽度反推缩放比，再换算成 view 单位做位移补偿
- 手势缩放期间 surface 跟不上，整条隐藏，手势结束后重建

## 三条可选路线

### A 保持现状并加固

按卡片缩放请求尺寸，居中裁切，手势期间隐藏。

- 收益：内容按目标尺寸栅格化，文字清晰
- 代价：缩放变化要重新请求，手势期间不可见，几何计算依赖变换比
- 风险来源：几何参数一旦算错，表现为「一条建议都不显示」而不是「位置偏一点」。
  2.1.11 至 2.1.13 的缺陷就是区间上限漏掉了未缩放高度
- 加固办法：把尺寸计算抽成可测的纯函数，规格区间必须包含未缩放高度与悬浮高度两端，
  这一条已在 2.1.14 的 `verify_inline_autofill.py` 里落成判据

### B 固定尺寸加 surface 缩放，达到「像剪贴板一样跟随」

向框架请求**不随卡片缩放**的固定尺寸，一次请求长期复用，再把 `cardScale` 设在
`InlineContentView` 自己身上，由框架转成 surface 的 post-scale。两侧箭头等原生视图由容器缩放承担。

- 收益：缩放变化不需要重新请求，手势期间 surface 跟随变换，可以取消「手势期间隐藏」，
  几何计算从「反推变换比」降为「设一次缩放加一次居中位移」
- 代价：内容在 1:1 下栅格化再缩放，0.72 倍时轻微发虚，0.5 倍时可见
- 待验证：`InlineContentView` 的 pivot 为原点，缩放后需要补一次位移才能使内容居中。
  位移能否通过 `translationX/Y` 传到 surface 的位置，需要在真机上用 prototype 确认
- 影响面：`InlineAutofillRemoteContent` 的 `centreRemote()`、`updateRemoteClip()` 与
  `createRequest()` 的尺寸计算都要改，`FloatingKeyboardCompat.isEditing()` 的隐藏联动可以删除

### C 让芯片不参与卡片缩放

卡片缩放时芯片保持 1:1，只跟随位置。实现最简单，但与周围界面尺寸不一致，用户可感知。

## 建议

先做 B 的原型验证，不直接改主线。需要回答的问题只有三个：

1. 把 `setScaleX/Y` 设在 `InlineContentView` 上，surface 内容是否按预期缩小，且与两侧箭头尺寸一致
2. 缩放后能否用 `translationX/Y` 把内容移回槽位中心（surface 位置是否跟随 view 位移）
3. 手势过程中逐帧改缩放，surface 是否跟随而不需要重新请求

三个都成立时，B 可以把这一类「几何参数算错就整条不显示」的缺陷从结构上去掉。
任何一个不成立，维持 A 并继续用判据守住区间。

## 后续

三条待验证问题在真机上全部成立：卡片 0.717 倍时密码管理器图标由 53 px 量得 38 px；零位移即可居中；
缩放变化期间没有新的 `inline request` 与 `inline inflate`。B 路线已作为正式实现进入主线（`42e7286b`），
请求高度与卡片缩放脱钩，缩放设在 `InlineContentView` 自身。实测数据、取舍与未覆盖项见
`docs/handoff/2026-12-12-inline-autofill-surface-scale.md`，原型分支已删除。

## 未验证

- 0.5 倍缩放下文字发虚的程度
- 横屏与横屏悬浮跟随的组合，未覆盖
