# 2026-11-30 横屏单手模式与快捷入口排查

用户报两个现象：横屏键盘没有单手模式入口、悬浮键盘入口点了没反应。

## 结论一：横屏确实不支持单手，入口缺失是结果不是原因

同一份配置（`one_handed_mode` 相同）在两个方向上的实际表现：

| 方向 | `one_handed_mode` | 键盘样子 |
| --- | --- | --- |
| 竖屏 | `1`（右手） | 缩窄靠右，左侧竖排快捷栏 |
| 横屏 | `1`（右手） | 满宽居中，和关闭时一样 |

在横屏下从设置页把单手切成「右手模式」，偏好写成 `one_handed_mode=1`，键盘没有任何变化；
转回竖屏立刻变成单手布局，再转横屏又变回满宽。

设置项本身在横屏是可用的（对话框能弹出、能选中、偏好能写进去），只有键盘布局不跟随。
所以原生是「横屏不应用单手布局」，快捷栏里那个入口也就跟着不出现——`init_access_points`
数组只有一份，没有 `values-land` 变体，所以不是资源差异。

**没找到代码依据**。`AccessPointsManager` 里没有 orientation 判断，
`OneHandedModeKeyboardViewHelper` 里也没有；原生把入口过滤放在哪个混淆类里没有定位到。
上面的结论是行为对比得出的，不是从代码读出来的。要改这个行为（让横屏也能单手），
得先把这个过滤点找出来，风险不小，没有用户明确要求不做。

## 结论二：悬浮入口确实是坏的，已修

这条前面的判断错了两次，记下来以免再犯。

**第一次错**：点悬浮入口后偏好确实翻转（`enabled: true → false`），但键盘看起来没变，
我判断「点了没反应」。加临时日志后确认 insets 确实跑到了，`scale=0.72`，region 也对得上，
像素测量显示候选栏那行的变化点在 `x=63` 和 `x=841`，正是 region 的 64..842。
真实原因是**键盘背景色和设置页背景色几乎一样**（都在 `24,25,32` 附近），卡片边界看不出来。
换白底页面（百度）再点，边界一目了然。

**第二次错**：据此在交接里写「悬浮入口是好的，之前看错了」。这个结论也错了。
用户随后报告「又点不动了」，复查发现是真的坏了。

### 根因

`FloatingAccessPointHandler.register` 用了一个进程级的一次性标志：

```java
private static boolean registered;
if (registered || context == null || manager == null) return;
registered = true;
instance = new FloatingAccessPointHandler(context, resolveId(context), manager);
if (instance.id != null) manager.a(instance);
```

handler 只注册到**当时那一个** `AccessPointsManager` 上，然后永远不再注册。而 manager 会
跟着键盘和配置变化重建，新实例的 handler 列表是空的，`registered` 仍是 `true`，于是悬浮
入口在新 manager 上没人接。⚙、单手、文本编辑都是原生的，跟 manager 一起重建，所以一直好用。

这也解释了「时好时不好」：进程刚起来、首次注册的那个 manager 还在时能用，manager 重建过之后就死。

### 修法

按 manager 实例去重，不再用一次性标志：

```java
private static AccessPointsManager registeredManager;
if (manager == registeredManager) return;
registeredManager = manager;
```

注册点本来就在 `GoogleInputMethodService.a(Configuration)V` 里，每次配置变化都会跑到，
拿的也是当前 manager。实机来回点可以在普通键盘和悬浮卡片之间切换。

**教训**：判断「点了没反应」时，先确认点击有没有到达；只看到偏好翻转就下结论是不够的，
偏好写成功不等于 UI 生效，也不等于这次写成功就意味着下次还能写。

## 另外两个容易误判的点

**快捷栏默认是折叠的**。候选栏只有「语言 / 简繁 / ⌄」一行，要点最左边那个「>」才展开，
展开后才是入口图标。折叠态下 `AccessPointsBar` 是 `gone`，`a(List)` 不执行。

**Chrome 地址栏会自动隐藏快捷入口**（用户指出，不是缺陷）。

## 设备状态

设备 `59271FDCH002F9`，测试包 `com.google.android.inputmethod.pinyin.floatingtest`。

排查期间改过的东西都已复原：

- `one_handed_mode` 一度改成 `1` 做实验，已通过设置页改回 `0`
- `user_rotation` 已删、`accelerometer_rotation` 恢复 `1`
- 默认输入法切回 `com.catchingnow.madamada/.ime.MadamadaInputMethodService`
- 设备上是 `work/floating-f-build/ap87.apk`（当前 master 的干净构建）
- 两处临时日志（`FloatingKeyboardCompat.applyInsets`、`AccessPointsOrder.apply`）
  已删除，`git diff` 为空，smali 重新生成
