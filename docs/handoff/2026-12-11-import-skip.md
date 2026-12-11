# 2026-12-11 导入备份不再因单条词条整批失败

issue #15 报「导入用户词典备份」弹「导入未完成：single-character Google entries are excluded」，
一条词条就让整次导入中止，用户一条也导不进去。

## 根因

两处的字符计数口径不一致：

- `DictionaryBackupText.parse` 用 UTF-16 长度 `phrase.length() < 2` 过滤单字
- `GoogleNativeDictionaryBridge.Change` 用码点数 `codePointCount(...) < 2` 校验

增补平面字符（如 `𠮷` U+20BB7）UTF-16 长度是 2、码点数是 1，解析器放行，到了 `Change` 抛异常。
`importBackup` 是整批构造 `Change`，一条抛异常整次导入就没了。

`importBackup` 是 `e1992110`（2026-11-11，随 2.1.11 发布）引入的，在那之前导入走原生任务，
单字照进不报错，所以只有新版本才会撞上。

## 改法

1. `DictionaryBackupText.parseWithCounts` 把过滤口径改成码点数，并返回被丢掉的数据行条数。
   `parse` 保持原签名，内部转调
2. `GoogleNativeDictionaryBridge.planBackupImport` 按 `Change.key`（归一化后的拼音与词面）去重，
   协议表达不了的行与归一化后重复的行都跳过并计数，不再交给 `prepare`
3. `LocalBackupImportActivity` 用 `ImportResult` 报出实际导入与被跳过的条数

只改字符计数会漏掉第二个失败点：备份里同时有 `ma ma` 与 `MA  MA` 时，解析侧按原文去重放过两行，
`prepare` 按归一化键判定重复并抛 `duplicate Google change`，同样整批中止。

## 验证

主机测试：

- `scripts/test_dictionary_safety.py`：增补平面单字被计为单字、重复行 first-wins 且权重不被后者覆盖
- `scripts/test_rime_sync_protocol.py`：`planBackupImport` 对「重复拼写 + 单字 + 坏行」的备份
  得到 2 条可写、3 条跳过

真机（测试包 `...floatingtest`，版本名 2.1.12）：

| 备份内容 | 提示 | 结果 |
| --- | --- | --- |
| 妈妈 100、妈妈 100（`MA  MA`）、𠮷 50、你好 102、坏行 | 已导入 2 条词条，跳过 3 条 | 立即备份回收的文件里只有 妈妈 100 与 你好 102，权重保留 |
| 𠮷 50、坏行 | 备份里 2 条词条均无法导入 | 不报错、不写盘 |

## 未做

- `Change` 的 `IllegalArgumentException` 仍是宽口径 catch，没有收敛成专用异常类型。
  目前 `Change` 构造器里的这类异常都源自数据或策略，尚未出现编程错误分支
- 备份列表里显示的条数（只数制表符）与可导入条数不是同一口径，这次没有统一
- 导入到已有同名条目的词典仍会以 `preview is stale` 整批失败（既有行为，未在本次范围内）
