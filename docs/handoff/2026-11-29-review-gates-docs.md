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
