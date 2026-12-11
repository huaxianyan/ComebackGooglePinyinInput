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

## 第二轮：用户真实词库暴露的两个新问题

用户反馈装上修复包后仍然报错，并把词库备份发来。那份备份 6585 条：649 个单码点词面、454 条权重 0、6 条拼音码带反斜杠与控制符。

### 问题一：已有条目导致整批中止

`prepare` 遇到 ADD 且词典里已存在同名键时抛 `FAILURE_STALE`，提示「导入未完成：Google synchronization preview is stale」。
备份本质是要导回自己的词典，几乎必然重合，所以这条几乎一定触发。

改法：新增 `GoogleNativeDictionaryBridge.applyRestore`，沿用 `applyInternal` 的容错分支，已有条目计入 `Result.existingCount` 而不是中止。严格路径（Rime 同步）不动。

### 问题二：权重被引擎改写导致整批中止

修好问题一之后又撞上 `weight changed for hai you shen m 还有什么: expected 2, got 1`。
实测结论：引擎对个别词条会把自己的权重减一，不是我们写错。

权重探针（1、2、3、4、10 五条）导入后全部原样保留；全量导入 5476 条里恰好 12 条被减一，全部是拼音码以单个辅音结尾的截断码：

```
还有什么 hai you shen m  2 → 1      极端了 ji duan l  2 → 1
妈的 ma d  2 → 1                    没什么 mei shen m  2 → 1
什么 shen m  43 → 42                是什么 shi shen m  8 → 7
受不了 shou bu l  2 → 1             为什么 wei shen m  10 → 9
```

改法：`verifyPersisted` 增加 `tolerateWeightDrift`，仅在导入路径开启；权重被改写的条目计入 `Result.weightAdjustedCount`，与跳过条数一起报给提示，不再抛异常。键集合与条目总数仍然严格校验，所以真正写丢数据依旧会失败。

### 真机结果（测试包，2.1.12 版本名）

清空词典后导入用户的完整备份：

```
已导入 5476 条词条，跳过 1124 条
```

导出回读比对：5476 条在库里，5464 条权重与备份完全一致，12 条相差 1（即上面那些截断码），454 条权重 0 的一条都没进，与提示口径一致。

### 遗留

- 提示里的「跳过」把权重被改写也算进去，措辞不精确，等有更细的需求再拆
- 截断拼音码为什么让引擎减一没有定论，只记录了现象与命中集合

### 收尾时被门禁拦下的一处

为了让「全部条目已存在」也走成功路径，我一开始把 `applyInternal` 空计划分支的 `persisted` 从 false 改成了 true。
`scripts/test_rime_sync_protocol.py` 立刻红了：`native recovery must accept already-applied operations without rewriting the dictionary`。
那个字段对 `recover` 的语义是「没有重写词典」，改它等于撒谎。已改回 false，改由导入侧判断「persisted 为 false 且 addedCount 为 0 时算无事可做」。

同一份备份再导一次的结果：`备份里 6588 条词条均无法导入`，不报错。

## 第三轮：提示把两类「没导进去」分开说

「已导入 5476 条词条，跳过 1124 条」读起来像导入出毛病了。实际构成是：单字 649、权重 0 的 454、无法表达的拼音码 6、规划去重 3、引擎改写权重 12。

改成两个计数分别上报，`ImportResult` 现在是 `addedCount`、`existingCount`、`unsupportedCount`：

| 场景 | 提示 |
| --- | --- |
| 清空词典后导入完整备份 | 已导入 5476 条词条，1124 条按规则未导入 |
| 同一份再导一次 | 备份里 5476 条已存在，1112 条按规则未导入 |

「已存在」和「按规则未导入」是两回事：前者是这次不用再写，后者是这些行本来就不进词库。

## 第四轮：单字与「已存在」的口径

用户指出两处判断错了：

- 单字限制来自 Rime 同步协议，那是 Rime 的边界。备份恢复是对引擎自己的词库负责，不该继承它
- 词典里已有的词最终就在词库里，报成「跳过」不符合事实

改动：

- `DictionaryBackupText` 不再丢单字行，`Change.restored` 放行单字，`prepare` 重建时保留这个标志
- `snapshot` / `canonicalEntry` / `readComplete` 增加 `keepSingleCharacters`，只在恢复路径打开。同步视图仍然排除单字，否则一次恢复会让同步侧看着像丢词
- `ImportResult` 只报两个数：`importedCount`（备份要求、词库如今确实有的条数，含本来就在的）与 `unsupportedCount`（这份构建写不进去的行）

真机结果（清空词典后导入用户那份 6585 条备份）：

```
已导入 6139 条词条，463 条按规则未导入
```

导出复核：6125 条在库里，单字恢复 649 条（其中「我」98、「阿」1、「是」83 与备份一致），6111 条权重完全一致。

### 未完成

- 「全部条目已存在」那一轮的提示还没在真机上确认（设备断开时正卡在这一步）
- `applyInternal` 的 `restoreMode` 一个参数同时管单字保留和权重宽容，名字与职责可以再拆

## 463 条的构成（逐条归类，`work/classify_backup.py`）

用户那份 6588 行备份里，6125 条入库，463 条写不进去，原因是三类：

| 条数 | 原因 | 例子 |
| --- | --- | --- |
| 454 | 权重为 0，备份里表示这条已被删除 | `啊洛酮躺 0 a luo tong tang` |
| 6 | 拼音码以文本 `\0 ` 开头，表示非拼音词 | `bilibili 1 \0 b i l i b i l i` |
| 3 | 拼音码为空 | `ji 2`（第三列为空） |

前两类（尤其 454 条）写进去没有意义：权重 0 在引擎里就是墓碑。后 9 条要支持得放宽码规则，
并确认引擎接受无 token 的条目，价值不大，先记录。

## 提示计数的一处重复

`importedCount` 一开始算成 `added + existing + weightAdjusted`，而权重被引擎改写的那些条目本来就
在 `added` 里，于是多报了 14 条（显示 6139，实际 6125）。已改为 `added + existing`，
真机复测提示与导出条数一致。

## 第五轮：非拼音词与空码

用户指出备份里不全是中文。实测原生导入（临时切回 `user_dict_import` 后导入同一份文件）：

| 情况 | 原生处理 | 结果 |
| --- | --- | --- |
| 单字 | 照写 | 在库 |
| 权重 0（454 条） | 照写，落盘时变成权重 1 | 全部「复活」 |
| `\0 b i l i b i l i`（6 条） | `\N` 是语言标记，不是垃圾数据；字母照常作为 token | 原样在库 |
| 空码（3 条） | token 数为 0 也写入 | 原样在库 |
| 截断码 | 引擎减 1 | 同左 |

原生 6588 / 6588 全部还原。依据是 `bed.smali`：按 `[ '\|]` 拆码列，以 `\` 开头的 token 走 `substring(1)` + `parseInt` 当语言 id，空 token 跳过，默认语言 id `0x10`（16，拼音）。

据此放开恢复路径：`normalizeCode` / `newEntry` / `canonicalEntry` 在恢复模式下接受 `\N` 语言标记、非 pinyin token 和空码，`Change.restored` 一并启用。同步视图仍然只认拼音，不受影响。

墓碑（权重 0）仍然不写：原生是把用户删掉的词复活成权重 1，那不是恢复。

### 提示口径

按用户要求，导入结果只报成功条数，不再提丢弃的行：

```
已导入 6131 条词条
```

同一条导入连做两次，提示一致。

### 6131 与导出 6134 的差

清空词典后导入，库里实际落了 6134 行（导出的文件里能看到 `bilibili`、`IQ`、`ji` 这些），但引擎的 `getAllEntries()` 不返回空码的 3 条，所以计数是 6131。这三条在文件里存在，引擎却读不出来，也进不了候选。计数按引擎认得的口径报，不按文件行数报。

## 测试包的身份

三版测试包的 `versionName` 都是 `2.1.12`、`versionCode` 都是 `4520430`、APK 文件名也一样，用户在手机上无法分辨装的是哪一版，
反馈「和上一版一模一样」时无法排除装错包。

`build-release.yml` 改动（只影响隔离构建）：

- `application_id` 不是正式包名时，`versionName` 追加 `-pt-<8 位提交号>`，例如 `2.1.12-pt-b2473411`
- APK 文件名沿用 `EXPECTED_VERSION_NAME`，artifact 名追加同样的后缀
- 发布说明仍然按 `BASE_VERSION_NAME` 找 `docs/releases/v<基础版本>.md`，否则测试构建会找不到文件

## 第六轮：四路 reviewer 与阻塞项修复

四路 reviewer（语义与状态机 / 字符与快照往返 / 测试有效性 / 对外可见与发布风险）并行跑完，确认成立的阻塞项：

1. **`\N` 标记往返不互逆**。`canonicalEntry` 只在语言不等于 16 时输出标记，且永不把语言写回 16，
   于是 `\0 a \16 b`、`\16 a`、`\0 a \0 b`、`\00 a`、`a b \0`、裸 `\0` 这些码写库后读回得到不同的键，
   `verifyPersisted` 在**已经落盘之后**抛异常，用户看到「导入未完成」而数据其实进去了
2. **`Integer.parseInt` 没有范围校验**：`\4294967296` 能通过规划，写入时抛 `NumberFormatException`，整批中止
3. **恢复模式放行 Unicode 数字**（`Character.isDigit`），阿拉伯数字、全角数字能进标记，键又对不上
4. **失败提示拼接英文异常原文**，`InvocationTargetException.getMessage()` 还是 null
5. **`DictionarySafetyGuard.request` 在 try 内**，它抛异常会把成功的导入报成失败
6. **`patches/smali/dictsafety` 没有 CI 一致性门禁**：`verify_generated_sources.py` 只比 mtime，
   CI 全新 checkout 恒通过。本轮改的正是 `DictionaryBackupText`，漏重跑就会发一个仍丢单字的包
7. **`verify_comment_language.py` 不在 CI**，且 fixture 里有两行中文注释

改法：

- `normalizeCode` 与 `canonicalEntry` 共用一条规范：标记只在语言切换处出现（包括切回 16），
  没有 token 跟随的标记丢弃，`\00` 折成 `\0`，非字母 token 一律拒绝；`languageIdOf` 做 ASCII 数字与范围校验
- 0-token 记录在两侧都视为不可见（引擎的 `getAllEntries()` 本来也不返回它们）
- 失败提示固定为「导入未完成，请检查备份文件后重试」，原文进日志
- `DictionarySafetyGuard.request` 移出 try，单独 catch
- CI 增加 `generate_dictsafety_smali.py` + `git diff --exit-code -- patches/smali/dictsafety` 与 `verify_comment_language.py`
- fixture 的中文注释翻成英文

真机复验（`work/marker-probe.txt`，8 行含全部畸形码）：

```
已导入 7 条词条
```

导出回读：`\0 a \0 b` → `\0 a b`、`\16 a` → `a`、`\00 a` → `\0 a`、`a b \0` → `a b`，
只有标记的 `\0` 行被跳过，7 条全部入库，没有整批失败。

顺带核实：那 3 条空码条目（`ji`/`mao`/`you`）来自**英文用户词库**，导出会把中英两份合并，
不是我们的导入写进去的。中文这份的解析层一直把空码行当不可导入，第五轮「空码能恢复」的说法据此撤回。

### 未处理

- reviewer 提的「写盘前检查词库是否已塌陷」（文件长度与可读条目数不相称时拒绝导入）没做，
  属于独立改进，另开一轮
- `applyRestore`、`importBackup` 在主机测试里仍无调用点，恢复路径只有真机验证。
  已补 `planBackupImport` 的码归一化断言，写入语义仍缺自动覆盖

## 第七轮：按语言分流到两个词库

第六轮之后用户问「中文归中文、英文归英文吗」，答案是此前做不到：`importBackup` 只打开
`MutableDictionaryType.USER_DICTIONARY`，英文词靠 `\0` 标记写进**中文词库**，
而原生是分开写的。

依据：`agb` 才是英文词库的工厂，它的 `getMutableDictionaryFileNames()` 返回 `d` 数组
（`contacts_dict_3_3_english`、`user_dict_3_3_english`、`shortcuts_dict_3_3_english`）；
`bdt` 返回不带 `_english` 的那组。两者都继承 `AbstractHmmEngineFactory`，同一套
`enrollMutableDictionary` 就能写。

改法：

- `importBackup` 增加英文工厂参数，按码里有没有语言标记分成两批，各自
  `materializeDictionaryIfMissing` + `applyRestore`，条数相加
- `materializeDictionaryIfMissing` 改为接受文件名，英文走 `user_dict_3_3_english`
- `LocalBackupImportActivity` 取 `agb` 工厂传进去，取不到只记日志，这些行计入跳过而不是塞回中文词库

真机验证（清空两份词库后导入）：

| 探针 | 结果 |
| --- | --- |
| `work/marker-probe.txt` 8 行 | 中文词库 3 条（`妈妈`、`啊`、`吧`），英文词库 4 条（`bilibili`、`IQ`、`嗯`、`哦`），提示「已导入 7 条词条」，导出 7 行无重复 |
| 用户 6588 行备份 | 中文词库 6125 条（1.56 MB），英文词库 6 条（5 KB），提示「已导入 6131 条词条」，导出 6131 行，其中 6 行带 `\0` 标记，216 组同词不同码是多音字，没有同词同码的重复 |

已知限制：状态页的「英文文件」一栏显示「尚无可读取的文件」，因为健康检查读不到英文词库
（`DictionaryHealthStatusCompat` 里记过这点）。英文条数目前只能看文件大小，不能看状态页。

## 第八轮：状态页补上英文词库

此前状态页把英文指向 `personal/Personal.en.dict`，显示「英文文件：尚无可读取的文件」，
而导入实际写的是 `user_dict_3_3_english`，界面上看不到。

改法（`DictionaryHealthStatusCompat`）：

- 英文文件改指 `user_dict_3_3_english`
- 新增「英文词条」一行，走 `agb` 工厂 + `readPresence`；文件不存在时直接 0 条，不去打开引擎
- 误导性的注释（「引擎根本不会创建这个文件」）一并改掉

真机（6125 中文 + 6 英文的状态）：

```
中文词库：可读取
英文词库：可读取
中文词条：6125 条（此前最高 6125 条）
英文词条：6 条
中文文件：1.49 MB
英文文件：4.9 KB
上次保存副本：中文 2.7 KB，英文 2.7 KB
```

### 还没做的

- 安全兜底（`DictionarySafetyGuard`）仍只盯 `personal/Personal.en.dict` 的字节，
  `user_dict_3_3_english` 不在快照与修复范围内。导入写进去的英文词目前只有引擎自己的
  `_bak` 保护
- 「最近几次保存时的大小」现在中英两边的样本混在一条里（`5 KB、5 KB、1526 KB、1526 KB`），
  没标注是哪一份

## 第九轮：兜底覆盖英文词库、保存样本分行、写盘前塌陷检查、恢复路径测试

用户要求四件事一起做。

1. **兜底覆盖英文用户词库**。`DictionarySafetyKind` 增加 `ENGLISH_USER`（`agb` + `user_dict_3_3_english`），
   与 `ENGLISH`（`personal/Personal.en.dict`）并列，两个都只做字节快照。`capture` 的跳过条件从
   「是不是 ENGLISH」改成「不是 CHINESE」，避免再加一种语言时又漏一处。
   设备上已出现 `files/dictionary-safety-en-user/file-5016-*.gz`，正好是英文词库的字节数。
2. **保存样本各排各的**。`recentSaveSizes` 增加 kind 参数，状态页改成
   「最近几次保存时的大小：中文 5 KB、1526 KB、1526 KB，英文 5 KB」。此前只读中文那一份。
3. **写盘前塌陷检查**。新增 `DictionarySafetyGuard.looksCollapsed(context, kind)`：
   可读条目数跌破一半、且文件字节数远大于条目数能解释的规模时返回 true。
   `LocalBackupImportActivity` 在两个词库上各查一次，命中就提示「词库文件异常，请先在词典状态页检查后再导入」，
   不进入写入。放在调用方而不是桥接层，桥接层就不用依赖 dictsafety 包。
4. **恢复路径的主机测试**。`test_rime_sync_protocol.py` 的假引擎加了 `weightDelta`，
   新用例走 `applyRestore`：断言 3 条全部落盘、单字写入、非拼音码的每个 token 语言 id 都是 0、
   权重被改写时记 `weightAdjustedCount` 而不抛异常、第二次导入同份备份 `persisted == false` 且
   `existingCount == 3`（已有条目仍算导入成功）。

真机复验：同份备份重复导入提示「已导入 6131 条词条」，说明塌陷检查没有误拦。

## 第十轮：四路 review 的阻塞项

四路 reviewer（分流与兜底 / 测试与门禁 / 对外可见 / 回归风险）并行跑完，成立的阻塞项与改法：

1. **非中文 kind 的基线从来没建立过**。`capture` 在 `kind != CHINESE` 处直接返回，把
   `KEY_KNOWN_FILE_SIZE` 的写入也一起跳过了，于是 `looksCollapsed(ENGLISH_USER)` 恒为 false，
   英文词库的塌陷检查是死代码。改成先写文件大小基线，再决定要不要存条目快照
2. **`ENGLISH` 的条目数与文件基线来自两份不同的东西**。它用 `agb`（对应 `user_dict_3_3_english`）
   读条目，却用 `personal/Personal.en.dict` 的字节比。给枚举加 `entryCounts` 字段，
   `ENGLISH` 只做文件级监控，省掉没有意义的比值
3. **混合语言行整行进英文词库**。`iPhone手机` 这种 `\0 … \16 …` 的码原先按「含反斜杠」分流，
   拼音段从此读不到。改成「每个 token 都是非拼音」才进英文词库，混合行留在拼音词库
4. **状态页被英文可读性顶掉中文告警**。`!zhReadable || !enReadable` 会让英文词库读不出时整页停在
   「检查未完成」，中文词条减半这条唯一的丢失告警就永远出不来。改成只有中文不可读才进错误态，
   英文不可读时英文词条显示「暂时无法统计」而不是 0 条
5. **清库把英文兜底也清了**。`forget` 遍历全部 kind，清中文词库时连带删掉英文两份的字节副本与基线。
   改成只清 CHINESE
6. **CI 门禁没盖住本轮改动最大的两份生成物**。`generate_rime_sync_smali.py` 会往 `patches/smali` 根目录
   写 `DictionaryHealthStatusCompat*.smali`，`generate_dictionary_patch_smali.py` 在 CI 里根本没跑过。
   两条 diff 门禁扩到实际路径，新增一步跑 dictionary-patch 生成器，并先 `git add -A -- patches/smali`
   以覆盖新增的未跟踪文件

补的测试：

- `test_rime_sync_protocol.py`：`importBackup` 的分流三条（拼音行留中文库、非拼音行去英文库、
  没有英文工厂时计入跳过且不污染中文库、混合行留中文库），`FakeContext` 补了 `getFileStreamPath`
- `test_dictionary_safety.py`：把塌陷判据的算术抽到 `DictionarySafetyPolicy.wordsLikelyStillOnDisk`，
  断言五种情形（无基线、空读但文件未变、文件远大于条目数、文件与条目同步变小、计数减半但文件同步）

## 第十轮的真机验证

1. **基线写入**（review 阻塞项第 1 条）。删掉 `shared_prefs/dictionary_safety_en_user.xml` 后导入一次，
   文件重建且出现 `known_dictionary_file_size = 5016`、`known_entry_count = 6`、
   `dictionary_file_high_water = 5016`。此前这个键对英文词库永远写不进去。
2. **拦截路径**（review 建议项与第九轮的塌陷检查）。把 `known_entry_count` 改成 6125 伪造「已塌陷」，
   再导入同一份备份：提示「词库文件异常，请先在词典状态页检查后再导入」，
   日志 `IllegalStateException: dictionary is not fully readable` 落在 `LocalBackupImportActivity` 第 97 行，
   没有写盘。改回 6 后同一次导入恢复正常，`PinyinImport: imported 6131 entries`。
3. **分流**（第七、九轮）。中文词库 1562560 字节，英文词库 5016 字节，导入日志 6131 条。

## 发布与收尾

`v2.1.13` 已打标签并发布（提交 `2859b961`），产物核验：

| 项 | 值 |
| --- | --- |
| 包名 | `com.google.android.inputmethod.pinyin.compat` |
| versionName / versionCode | `2.1.13` / `4520431` |
| APK | `ComebackGooglePinyinInput-arm64-v8a-2.1.13.apk`，28387635 字节 |
| SHA-256 | `e77969648d0abc90386d9eaffb3a950f742f7419d1d0405d16f1610d190a4af2`，与 Release 上的 .sha256 一致 |
| 签名（SDK 33 起） | `7e258bb0…b2ace0`，与 `signing/certificates/current.pem` 一致 |
| 签名（SDK 24–32） | `985cbf84…2cde2f`，与 `signing/certificates/previous.pem` 一致 |

分支清理：`feat/floating-aspect-ratio`（`64371c4b`）与 `feat/floating-edit-entry`（`9a518f39`）
与 master 内容零差异、无未应用提交，本地与远端均已删除，仓库只剩 `master`。
