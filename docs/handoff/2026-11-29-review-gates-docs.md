# 第 6 批 review：门禁与文档

分支 `review/build-chain`，提交 `ff506703`。

## 修掉的文档矛盾

| 位置 | 原文 | 实际 |
| --- | --- | --- |
| `2026-11-29.md` 默认值段 | 写入三项，文本编辑默认关闭 | 四项，文本编辑开启 |
| `2026-11-29.md` 边界段 | 快捷栏没有门禁 | `verify_quick_bar_entries.py` 已在 |
| `2026-11-28.md` 互斥段 | 走 `AccessPointsOrder.apply()` 摘掉条目 | `apply()` 里没有这段；实际是 `setEnabled` 清偏好 + contentDescription 置 GONE |
| `ENGINEERING.md` 构建入口 | `work/dyn-inspect/build_all.sh`，引用 `resume_host_build.py` | 后者不存在；入口是 `scripts/build_modern_settings_host.py` |
| `build-and-release.md` 门禁清单 | 17 条 | CI 实际 30+ 条，改成引用 CI 数组 |

前两条最危险：照第一条改会把文本编辑默认关掉，照第二条会重复造一个同类门禁。

## 修掉的门禁缺陷

**`verify_quick_bar_entries.py` 漏比上限**。原来硬编码 `4`，只把一侧 `MAX_ENABLED`
改成 5 时照过。现在解析两处常量并断言相等。

**简繁键断言吃源码缩进**。`PREFERENCE_KEY =\n            "..."` 把 12 空格写死，
格式化就红。拆出 `require_regex` 单独处理跨行位置，其他断言保持字面量匹配。

**两个门禁没有入口**。`verify_quick_bar_entries.py` 和 `verify_theme_preview_bridge.py`
全仓库无人调用。后者守的是主题预览的反射桥，上游改名后预览变空白且不会有任何提示。
都接进了 CI 的 `$gates` 数组。

**`test_dictionary_safety.py` 的 fixture 不在仓库里**。`work/` 被 gitignore，
干净 clone 或清过 `work/` 之后这条测试直接失败。移到 `scripts/fixtures/dictsafety/`。

## CHANGELOG

补上悬浮键盘整节。这是本分支最大的用户可见变化，之前 CHANGELOG 和 README 都没记。

## 补上的门禁（提交 `b6da54fb`）

上节列的 7 条里补了 5 条：

| 契约 | 门禁 | 类型 |
| --- | --- | --- |
| `aon` 的 String 字段 | `verify_native_contracts.py` | 解码树 |
| `softkey_candidate.xml` 层级 | `verify_native_contracts.py` | 解码树 |
| 悬浮与单手互斥 | `verify_floating_exclusion.py` | 源码 |
| 缩放常量两侧一致 | `verify_floating_exclusion.py` | 源码 |
| 编辑态三条退出路径 | `verify_floating_exclusion.py` | 源码 |
| 快捷栏解析与配额 | `QuickBarSettingResolveTest`（11 例） | 单元测试 |
| 词库跳过非正权重 | `SafetyHostTest` 补两条 | 单元测试 |

还剩第 1 条「悬浮键盘的完整行为」（拖拽、缩放、待机淡出、几何恢复）没有覆盖。这些
需要模拟触摸和布局，静态门禁做不了，要真机或 instrumentation 测试。

### 补充时发现的两条独立写路径

设置页走 Kotlin 的 `FloatingKeyboardSetting.setEnabled`，工具栏走 Java 的
`FloatingKeyboardCompat.setEnabled`，**互不经过对方**。所以互斥在两处各有一份，不是冗余。
后来者若只看到 Java 那份，会以为设置页也该删掉自己的清理，那样设置页开悬浮就不会关单
手了。`verify_floating_exclusion.py` 同时断言两处都在，就是防这个。

### 仍然存在的问题

## 没有门禁钉住的关键契约

reviewer 单列了一节，这些目前没有任何静态门禁或单元测试：

1. 悬浮键盘的全部行为（互斥、待机淡出、缩放范围与设置页常量一致、编辑态退出条件）
2. `softkey_candidate.xml` 的层级契约（`HeaderVisualSlot` 依赖 `separator.getParent().getParent()`）
3. `aon` 反射字段名依赖（上游改名时静默降级，过滤全失效）
4. 快捷栏 Kotlin 侧的纯逻辑（去重、最后一个不能关、上限截断）
5. 悬浮与单手互斥本身
6. 词库快照跳过非正权重（2.1.11 的修复）
7. Header attach 失败降级（第 5 批新增，漂移变无声）

第 2 批和第 5 批加的都是「失败就降级」的兜底，代价是契约漂移从「崩溃」变成「静默不显示」。
这七条如果要补门禁，优先级建议按崩溃风险倒序：先 3 和 2，再 4 和 5，最后 1。

## 路线问题

`build-and-release.md` 的门禁清单、`ENGINEERING.md` 的构建入口、`DECISIONS.md` 的内容
都各自维护过一份，结果是三份都在漂。建议后续抽 `scripts/gates.txt` 由 CI 与文档同源读取，
而不是继续靠人工同步。

## 实机验证

安装后无 FATAL。六个门禁全过：`verify_generated_sources`、`verify_quick_bar_entries`、
`verify_simplified_traditional_header_toggle`、`verify_theme_slot_initialization`、
`verify_chinese_copywriting`、`test_dictionary_safety`。

## 注释约束（提交 `fe3d6e25`）

新约定：默认不写注释，只在「不看注释就会改错」的地方写，语言一律英文。

理由有两条硬的：`patches/java` 按系统编码（GBK）编译，中文注释直接编译失败——本轮被这个
坑咬过四次；注释密度到 20%–30% 之后，复述代码的注释反而会误导，改动时容易跟着注释走而不是
跟着行为走。

清理结果：`patches/java` 9 行、`modern-settings` 21 行、`scripts` 105 行中文注释全部改成
英文（含门禁的提示信息），`AccessPointsOrder` 的 javadoc 精简掉复述行为的部分。
保留的是说明取舍和隐式契约的那些，例如「工具栏自身上限是 5，所以截断必须在这里」。

**过程中犯的错**：批量替换注释时把 `QuickBarSetting.resolve` 里的一行去重代码一起删了，
因为那段 old 文本同时包含了代码行。106 个单元测试里的 `duplicateIdsKeepOnlyTheFirst`
抓到了。批量改注释要把代码行排除在替换范围外，或者改完立刻跑测试。
