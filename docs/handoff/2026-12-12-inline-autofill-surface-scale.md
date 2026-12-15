# 内联自动填充条改由 surface 跟随卡片缩放

2026-12-12。把 2.1.14 之前的「按卡片缩放请求更小尺寸」换成「固定尺寸请求 + 缩放交给 surface」。

## 动机

2.1.11 至 2.1.13 的缺陷根因是请求尺寸跟着卡片缩放走，而区间上限漏掉了未缩放高度。
修完那一处之后，同类缺陷仍可能从参数上复发：几何依赖变换比，算错的表现是整条不显示。

框架侧的事实（AOSP `core/java/android/widget/inline/InlineContentView.java`）：

```java
postScaleX = InlineContentView.this.getScaleX();
postScaleY = InlineContentView.this.getScaleY();
```

只有 `InlineContentView` 自己的缩放会转成内嵌 surface 的 post-scale，祖先 View 的变换不传播。
把卡片缩放直接设在它身上，就不需要按缩放改请求尺寸，也不需要居中补偿与裁剪。

## 改动

| 位置 | 改动 |
| --- | --- |
| `InlineAutofillCompat.createRequest()` | 请求高度固定为未缩放的表头高度，规格区间 `min = max = height`，不再读卡片缩放；删掉按缩放换算文字尺寸的分支 |
| `InlineAutofillRemoteContent` | `updateRemoteClip()` 换成 `updateSurfaceScale()`，给每个远端 view 设 pivot 0 与缩放值；删掉 `centreRemote()`、`hiddenForEdit` 与编辑手势隐藏 |
| `InlineAutofillHeaderModule` | `setRemoteViews()` 去掉裁剪器参数，删掉 `setRemoteHidden()` |
| `InlineAutofillRemotePayload` | 去掉裁剪器字段 |
| `HeaderRemoteSurfaceClipper` | 整个删除 |
| `verify_inline_autofill.py` | 判据改为「请求与卡片缩放脱钩」与「缩放设在内容 view 上」，并禁止重新引入裁剪、屏幕几何测量与手势隐藏 |

## 真机验证（可调试测试包，Android 17）

| 场景 | 结果 |
| --- | --- |
| 停靠 | 图标量得 53 px，与 2.1.14 一致，字号无回归 |
| 悬浮 0.717 倍 | 图标量得 38 px，比值 0.717，与按键缩放一致 |
| 内容位置 | 文字与两侧箭头同一行居中，无裁切，未做任何位移补偿 |
| 缩放变化 | 日志显示缩放值更新期间没有新的 `inline request` 与 `inline inflate` |

## Keepass2Android 与外部反馈

2026-12-15。第三方自动填充服务 Keepass2Android（1.16-r2）在竖屏停靠与悬浮 0.5 倍两种状态下都能在
卡片顶部显示芯片，日志为 `inline response accepted count=2` 与 `publish views=2`，请求尺寸
`specMin=126x105 specMax=630x105` 与系统渲染的 `630x105` 一致。

有外部反馈称 Keepass2Android 的宽芯片会被丢弃，对应 PR #17。该反馈针对 v2.1.14 之前的实现，
分支 rebase 到 master 时把两个文件解决回旧内容，引用了已删除的 `HeaderRemoteSurfaceClipper`，
无法编译，因此关闭。反馈者用 master 的 CI 构建复测后确认症状不再出现。

## 未验证

- 拖拽缩放过程中逐帧跟随：编辑入口依赖工具栏配置，测试包刚安装时工具栏为空，本轮未能进入编辑态做手势截图
- 0.5 倍时文字的清晰度：运行中的进程保留已应用的缩放值，写 pref 后要重启输入法才生效
- 横屏、横屏悬浮跟随与单手模式的组合
- Keepass2Android 配置了多条目数据库后的多芯片与宽芯片：本轮只有未配置数据库时的引导芯片

## 排查工具

`HeaderPlatformAudit` 里的 `inline surface scale=` 只在缩放值变化时打印，可用于确认缩放是否被转发。
`inline request geometry` 现在固定输出 `specMin/specMax/inflate` 三者相同的表头高度。
