# 第 4 批 review：设置页 UI

分支 `review/build-chain`，提交 `6f1d2487`。

## 发现的问题（reviewer 列出 5 条阻塞项 + 10 条建议）

最严重的是**重复 id 会让快捷栏设置页崩溃**，以及**全关时设置页和工具栏不一致**。

## 本轮修掉的

**重复 id 去重**。`QuickBarSetting.entries` 原来不按 id 去重，而 `QuickBarSettingsScreen`
用 `items(entries, key = { it.id })`，重复 id 会让 LazyColumn 因 key 重复抛异常，
设置页直接打不开。现在解析时按 id 去重，与原生 `AccessPointsOrder` 保持一致。

**最后一个入口不允许关闭**。原生侧全关时保留旧工具栏，设置页会显示全部关闭却仍显示旧入口。
`setEnabled` 和 UI 的 `canToggle` 都拦住。

**图片读取改为有界**。`ModernThemeBuilderActivity.readBytes` 原来用 `stream.readBytes()`
读完整张图再检查 48 MiB 上限，上限形同虚设，大图直接 OOM。改成最多读
`MAX_IMAGE_BYTES + 1` 字节，超限立即停止。

**词典导入失败不再静默**。`importBackup` 返回 `Boolean`，原来忽略返回值直接关闭确认框，
用户会以为导入成功。现在失败时 Toast 提示并保留选择以便重试。

## 没修的（留给后续）

- 主题向导旋转后重置裁剪状态
- 进程重建后向导的编辑状态丢失
- 深浅色读取没订阅配置变化
- 主题预览旧回调可能覆盖新请求
- 多个弹窗和输入状态在重建后丢失
- 快捷栏页面后台返回不重新读取
- 导出依赖尚未加载完成的 Rime 状态
- 手势寻址路径仍复用淡入淡出
- 主题点击目标缺可访问名称
- 颜色展开按钮无描述、边框行重复控件、Sheet 无滚动
- 中文术语和标点不统一（「用户字典/用户词典」「谷歌拼音/Google 拼音」）

## 默认顺序（已按用户确认修正）

用户确认：原版谷歌拼音的默认顺序是**主题、单手、设置、文本编辑**，悬浮键盘是本项目
新增的，插在单手之后，所以现在的默认顺序是：

**主题、单手、悬浮、文本编辑、设置**

悬浮默认关闭，其余四项开启，正好是上限 4。清掉配置后默认生成：

```
access_point_theme_setting:1|access_point_one_handed:1|access_point_floating:0|
access_point_textediting:1|access_point_settings:1
```

之前两侧的顺序是「主题、单手、设置、文本编辑、悬浮」，与用户确认的不符，已改正。

**新增门禁 `scripts/verify_quick_bar_entries.py`**：两份 id 清单在 Kotlin 和 Java 各一份，
靠注释互指太脆弱。只在 Kotlin 加一个入口，Java 侧会把它当未知 id 塞到队尾；只在 Java
加，设置页根本看不到那个开关。两边都不报错，用户只会觉得「设置里没有这一项」。门禁
断言两侧的 id 清单、顺序、默认开启项都一致，且默认数不超过上限。

## 实机验收

构建通过，`Dictionary import failed` 字符串进了 resources.arsc。
