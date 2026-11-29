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

## 一个待确认的矛盾

reviewer 指出 `QuickBarSetting.kt` 的默认顺序是「主题、单手、设置」，但
`docs/handoff/2026-11-29.md` 写的是「单手、设置、主题」（原版顺序）。两者矛盾，
需要核对原版初始列表后统一。

## 实机验收

构建通过，`Dictionary import failed` 字符串进了 resources.arsc。
