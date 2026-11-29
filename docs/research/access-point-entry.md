# 给快捷入口栏加自定义入口

记录悬浮键盘入口是怎么接进去的，以及为什么要走这条路。

## 结论

不需要自绘、不碰 smali 的业务逻辑：原生 `init_access_points` 数组里每一项是一个
style，`GoogleInputMethodService` 启动时遍历它、把每项解析成入口定义并注册。加一个
style、写进数组，注册、排序、动画、无障碍、图标染色全部由原生完成。只有点击需要接代码。

## 原生结构

`GoogleInputMethodService.a(Configuration)` 里：

```
obtainTypedArray(R.array.init_access_points)   →  每项是一个 style 资源
  → AccessPointsManager->a:Laoo  (builder)  reset
  → Laoo.a(context, styleRes)
  → Laoo.a() → Laon            (入口定义)
  → AccessPointsManager.a(Laon)  (注册)
```

`Laon`（入口定义）的字段来自 6 个属性：

| 属性 | 字段 | 说明 |
| --- | --- | --- |
| `apStringId` | `a:String` | 入口 id 字符串，点击时按它分发 |
| `apIcon` | `a:I` | 常态图标 |
| `apCloseIcon` | `b:I` | 关闭态图标（可省） |
| `apLabel` | `b:String` | 标签 |
| `apHighlighted` | `a:Z` | 是否保持高亮选中 |
| `apContentDescription` | `c:String` | 无障碍描述 |

属性数组是 `R$a.b`，对应 `apStringId`、`apIcon`、`apCloseIcon`、`apLabel`、
`apHighlighted`、`apContentDescription`。

## 加一个入口

`scripts/access_point_patches.py` 做四件事：

1. `strings.xml` 加 `id_access_point_floating`、`label_access_point_floating`、
   `access_point_floating_content_desc`
2. `styles.xml` 加 `FloatingAccessPoint` style
3. `arrays.xml` 的 `init_access_points` 加 `<item>@style/FloatingAccessPoint</item>`
4. 加矢量图标 `res/drawable/ic_access_point_floating.xml`

图标用固定 drawable 而不是 `?主题属性`：主题属性要求每个主题都定义同名值，漏一个就解析成
空。bar 会给图标统一染色，所以白色矢量在深浅主题下都是对的颜色。

`apHighlighted` 不写，入口是一次性动作，不保持选中态，正好符合开关语义。

## 点击处理

`AccessPointsManager.a(IAccessPointFeatureHandler)` 注册处理器，bar 把 id 交给每个
处理器直到有一个认领：

```java
public interface IAccessPointFeatureHandler {
    boolean closeFeature(String id);
    boolean launchFeature(String id, Map<String, Object> args);
}
```

`FloatingAccessPointHandler` 实现它：id 对得上就翻转悬浮开关，返回 `true`；否则返回
`false` 让别的处理器接手。

注册点在 `GoogleInputMethodService` 建完 manager 之后（`a(Configuration)` 的 `:cond_2`），
因为那个方法每次配置变化都会跑，注册用静态标志防重。

编译时 `IAccessPointFeatureHandler` 是应用自己的类，Java 侧引用需要 stub：
`generate_floating_keyboard_smali.py` 生成一份只含接口的 stub 给 javac，不打包。

## 点击后收起 bar

原生的收起逻辑只在点它自己的展开按钮时执行：`AccessPointsManager.a(String)` 里比较
`id == 展开按钮 id` 才调 `b(1)`，普通入口点完不收起。而原生的设置、主题这些入口要么跳走
要么打开面板，视觉上「有反馈」；一个纯开关什么都不做，bar 就那样摊着。

收起方法是 `b(Z)V`，包内私有。给 `AccessPointsManager` 注入了公开桥接
`collapseAccessPoints()` 调它，`apply_patches.py` 负责注入，stub 里声明同名空方法。
handler 在翻转开关后调用，外层套 `try` 兜住，收起失败不能影响开关本身。

## 快捷栏最多四个

bar 把图标等分铺开，四个是还能各自点准的上限，再多就变成要瞄准的细缝。设置页的开关按这个数
卡住：开启数达到 4 后，其余开关置灰；关掉一个才能开别的。悬浮键盘默认不在列表里——它是后来
加的，旧配置已经有四项时不能让它把别人挤掉。

## 复用的图标位会保留隐藏状态

`AccessPointsBar.a(List)` 逐个把入口摆到图标位上，位子是复用的。当某个入口被当成「当前项」时，
`a(Z)V` 会连带把那个位子设成不可见；之后这个位子腾出来放别的入口，`a(List)` 只更新图标定义，
**没有人把可见性改回来**。表现就是列表里有它、位置也在、宽度也量出来了，就是画不出来。

开关一下悬浮键盘正好会走过这条路径：卡片上少一个入口，而且换成哪个入口取决于它在列表里的位置，
跟入口本身无关。实测 `children=[0:0/164/105, 1:8/164/105, 2:0/164/105, 3:0/164/105]`——索引 1
的 `visibility=8`，其余为 0。

处理：在 `a(List)` 设置完图标定义后补一次 `setVisibility(0)`。之前试过的补「更多」入口、延迟
重渲染、取消预留位都不是病因。

## 排序钩子为什么一度「看起来没生效」

2026-11-29 排查过一轮，最初的结论是「钩子挂错了方法」，那个结论是错的，记在这里免得再走一遍。

真因在更上游：`AccessPointsOrder.java` 里有一行重复的 `String raw = readShortcuts(context);`，
`javac` 一直编译失败。`generate_floating_keyboard_smali.py` 因此没有产出新 Smali，`patches/smali/`
里留着的是上一版能编译的代码。构建链复制的是入库的 Smali，不重新编译源码，所以每次构建都成功、
每次装上去跑的都是旧逻辑：没有探针、没有截断、也没有悬浮入口的处理。

于是所有验证都指向「钩子没执行」——探针文件不生成、关键字段没变化——而实际是**那些代码根本
不在 APK 里**。这一段排查里试过的「换挂点」也因此都是无效尝试。

教训：跑完生成器必须看一眼产物。生成器失败会被构建日志淹没，构建不会因为 `javac` 失败而停。
核对方式是 `grep` 生成的 Smali 里有没有这次的标识符，`docs/ENGINEERING.md` 记了这条。

## 排序与开关

`AccessPointsOrder.apply()` 早就在改这个列表（用户配置的顺序与开关）。新 id 不在用户
配置里时会被追加到末尾并保留，不需要额外处理。

它在悬浮开启时还会摘掉单手入口：两者互斥，单手模式调整的是停靠键盘，卡片本身已经可移动。

## 踩过的坑

- **别按 contentDescription 隐藏入口**：原生入口描述和猜测差得远（工具栏单手入口是
  `One handed mode`，不是 `left_handed_content_desc`）。按 id 走列表更稳。
- **bar 可能折叠**：默认只显示一个箭头，点开才是图标行。验证入口是否存在时先确认 bar 形态，
  否则会误判成没生效。
- **停靠键盘不显示 bar**：悬浮卡片里 bar 也是一行图标，位置随卡片。对照实验时用同一形态比。
