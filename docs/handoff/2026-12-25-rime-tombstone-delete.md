# Rime 同步删除改为原位墓碑

## 现象

设备已安装正式签名 `2.2.4.2`（versionCode `4520438`，包名 `com.google.android.inputmethod.pinyin.compat`）。在设备上先执行「立即备份」，再通过新增的「重新建立同步状态」清除锁定的同步事务，随后点「立即同步」。

预览显示：加入 Google 拼音 675、从 Google 拼音删除 2、加入 Rime 41、从 Rime 删除 0、在 Rime 中恢复 0。确认「同步并删除」后同步再次失败，界面健康详情显示「失败原因：无法更新 Google 拼音用户词典」（`FAILURE_REBUILD = 8`）。设备日志没有异常栈，只有同步期间连续 GC 记录；同步状态保持 `PLANNED`，第一次失败后按策略仅允许手动重试。

历史记录 `2026-11-11` 的 `native_failure_kind=8` 也属于同一类路径，说明并非 `2.2.4` 回归。

## 根因

旧实现的 `GoogleNativeDictionaryBridge.applyInternal()` 在计划包含任何删除时，不直接删除目标条目，而是：

1. `clearAllEntries()` 清空未持久化副本。
2. 遍历 `before.allEntries`，把原始导出数组里的所有条目重新 `insertOrUpdate(entry)`。
3. 加入计划中的新增项后 `persist()`。

原生词典的删除语义并不是物理移除。Pixel 10 Pro 隔离包探针验证结果：

- `DictionaryAccessor.remove(Entry)`、`remove(tokens, languageIds, value)`、`remove(String value)` 和 `decreaseCount()` 都返回 `true`，目标条目 `count` 置为 `0`，但 `getAllEntries()` 仍返回该记录。
- 删除只作用于精确条目：同一词面不同拼音的记录保持原权重。
- 墓碑 `persist()` 并重新打开后仍为 `count=0`。
- 对同 key 的墓碑再次 `insertOrUpdate(count=5)` 会原地复活，原始记录数不变。
- `insertOrUpdate()` 拒绝 `count <= 0` 的墓碑行，也会拒绝部分历史加载进来但不符合当前写入校验的旧编码。

因此，只要用户词典中存在至少一条墓碑或历史条目，任何同步删除都会让全量重建在重新插入墓碑时返回 `false`，最终报 `FAILURE_REBUILD`。按 10 万级词条重建还会带来大量临时分配和耗时；而原计划只是删除 2 条。

## 修复

`patches/java/com/google/android/inputmethod/pinyin/rimesync/GoogleNativeDictionaryBridge.java`：

- 删除路径改为逐个调用 `accessor.remove(deletion.source)`，在原生副本中把目标写成零权重墓碑；任何一次返回 `false` 即抛 `FAILURE_REBUILD`，不持久化。删除 `rebuildWithoutDeletedEntries()`。
- 删除后只对计划内的新增项调用 `insertOrUpdate()`，随后统一 `persist()` 并完整复核。
- `verifyRejectedInEmptyCopy()` 改用独立探针副本：先关闭主副本，打开独立副本清空并执行阳性对照，然后重新打开主副本重取快照与计划；不再通过重建恢复原词典，避免重建再次触发墓碑/历史条目拒绝。
- `Snapshot` 记录规范化墓碑 key；`projectedRecordCount()` 统一按「原有全部原生记录 + 新增数 - 命中墓碑的复活数」计算。应用路径的容量预检、持久化复核和 `RimeSyncSessionPlan.projectedGoogleEntryCount` 使用同一投影语义。删除不再被误当作释放原生容量，墓碑复活也不被误算新增容量。

`scripts/test_rime_sync_protocol.py`：

- `FakeDictionary.insertOrUpdate()` 模拟原生拒绝 `count <= 0`；`remove()` 改成墓碑并支持 `insertOrUpdate()` 原地复活；新增 `failRemove` 失败路径。
- 增加墓碑删除、墓碑复活、同批删除与新增、删除失败不持久化、满容量删除不释放容量等断言。
- 静态门禁断言 `applyInternal` 不包含 `clearAllEntries()`，必须包含 `remove()` 与 `insertOrUpdate()`，且不再生成 `rebuildWithoutDeletedEntries`。

## 验证

本地门禁：

- `verify_generated_sources.py`：8 个生成器与源码一致。
- `test_rime_sync_protocol.py --decoded work/floating-f-build/decoded --sdk ...`：通过。
- `test_dictionary_safety.py`：通过。
- `test_native_dictionary_compaction.py work/floating-f-build/decoded -v`：9 项通过。
- `verify_version_identity.py`：`2.2.4.3`、`VERSION_CODE=4520438`、基线 `v2.2.4` 通过。
- `test_verify_version_identity.py`：8 项通过。
- `verify_chinese_copywriting.py`（229 个文件）与 `verify_comment_language.py`（246 个源文件）：通过。

隔离包真机（Pixel 10 Pro，API 37，4 KiB 页）：

- 用原生 accessor 建立 3 条合成记录，其中 1 条删除成 `count=0` 墓碑；经生产 `GoogleNativeDictionaryBridge.apply()` 执行删除 1 条、新增 1 条、复活墓碑 1 条。
- 结果：`beforeTotal=3`、`beforeEntries=2`、`added=2`、`deleted=1`、`afterTotal=4`、`afterEntries=3`、`persisted=true`；保留词权重 7、新词权重 1、复活词权重 1、被删词不再作为有效条目返回。旧整库重建会在墓碑处返回 `FAILURE_REBUILD`。

正式包 `2.2.4.3` 真机复验：

- CI run `51728591874` 产物 `ComebackGooglePinyinInput-arm64-v8a-2.2.4.3.apk`（28,482,958 字节，SHA-256 `4701b6146b156483270b15408a70d61141ae806494381eb73086182097271a10`）校验通过：`aapt2` 包名 `com.google.android.inputmethod.pinyin.compat`、`versionCode=4520438`、`versionName=2.2.4.3`、`targetSdk=37`；`zipalign -c -P 16 4` 通过；`apksigner` v1/v2/v3/v3.1 通过；`verify_apk_signing_identity.py` 在 SDK 23..37 通过（旧证书 `985cbf84…`、轮换证书 `7e258bb0…`）；`audit_elf_page_size.py` 6 个 `.so` 无失败项且 `OVERALL_STATIC_READY=True`。
- `adb install -r` 覆盖安装到 Pixel 10 Pro 成功，`firstInstallTime=2026-07-21 10:46:51`、`dataDir=/data/user/0/com.google.android.inputmethod.pinyin.compat` 与默认输入法 `com.google.android.inputmethod.pinyin.compat/com.google.android.inputmethod.pinyin.PinyinIME` 均未变化。
- 设备原有失败现场为 `2.2.4.2` 上「重新建立同步状态」后的第一次同步失败，状态 `PLANNED`，界面提示「同步未完成，请先备份词库，再点击『立即同步』重试」。覆盖安装后未再次重置，直接点击「立即同步」重试原暂存计划；同步从 13:08 运行并成功完成，界面恢复正常，未再出现失败提示；期间未重新备份（上次备份 2026/12/25 12:36）。
- 随后再次点击「立即同步」，预览正常返回且无变更确认或错误提示。展开词库详情核对：中文词条 101,838 条（此前最高 101,838 条），中文文件 22.13 MB，保留异常文件 0，未完成保存文件 0；Rime「上次成功同步：双方共有 101,389 条，仅保留在 Rime 的有 303 条」；自动同步因此前重置保持关闭，开关已恢复可用。同步后日志未见 `FATAL EXCEPTION`、ANR 或 `NativeOperationException`。
- 截图：`work/formal-2.2.4.3/device-1-after-install.png`、`device-2-sync-row.png`、`device-3-after-sync-retry.png`、`device-4-after-sync-retry-2.png`、`device-5-zero-preview.png`、`device-6-zero-preview-2.png`、`device-7-top.png`、`device-8-health-details.png`。

## 正式包真实词库墓碑复活验证

- 按用户要求未再安装隔离测试包。在已安装的正式包 `2.2.4.3`（`com.google.android.inputmethod.pinyin.compat`）上使用真实词库验证，操作前已将设备 Rime 快照与 2026-12-25 12:36 备份拉到 `work/device/`，设备侧临时文件已清理。
- 选取 2026-12-25 12:36 备份中存在、Rime 快照中为墓碑的一条真实词条，仅把该词条在设备 Rime 快照中的计数从 `c=-1` 改为 `c=2`，经正式包「立即同步」执行 Google 侧新增。同步成功，健康详情显示中文词条 `101,839` 条、 Rime「双方共有 `101,391` 条，仅保留在 Rime 的有 `303` 条」，未出现失败提示。
- 随后把同一词条在 Rime 快照中的计数改为 `c=-3`，经正式包预览确认「从 Google 拼音删除：1」后执行「同步并删除」。同步成功，词库文件最近更新时间变为 14:02，Rime「双方共有 `101,390` 条」，中文词条 `101,839` 条（墓碑仍占记录数），自动同步保持开启。
- 最终只读预览在 14:05 返回零变更。Rime 快照条目数保持 `105,196`，测试词条的墓碑状态保持删除语义（计数从 `-1` 变为更强的 `-3`），其余条目未变。日志未见 `FATAL EXCEPTION`、ANR、`PersistenceVerificationException` 或 `NativeOperationException`。
- 证据：`work/device/revive-health-2.png`、`delete-preview.png`、`delete-after-sync.png`、`delete-health.png`、`final-zero-preview.png`，本机副本 `work/device/device-rime.txt`、`device-rime-after-revive.txt`、`device-rime-after-delete.txt`。

## 审查修正

- 修正 `docs/research/todo-list.md` 的模拟器结论，区分 API 36 的旧重建验证与 Pixel 的原位墓碑验证；Rime 生成的 Primary DEX Smali 数量改为当前的 107 个。
- `scripts/test_rime_sync_protocol.py` 增加两项回归：多项删除中途失败时所有暂存墓碑都不落盘；同一事务包含删除、墓碑复活、新增、已复核拒绝项且词库已有墓碑时，只持久化一次并保留全部未变更条目。
- 真实词库墓碑复活与再次删除已在正式包验证通过，保留现有规范化 key 投影实现，不再追加隔离包注入探针。

## 原生压缩与零权重墓碑验证（2026-12-25）

- 在正式包 `2.2.4.3` 的真实词库上补测默认保存路径。安装项目测试页应用 `work/nativeremove-probe/fixture.apk`（`com.google.android.inputmethod.pinyin.floatingcardfixture`，仅提供普通输入框），打开键盘后把默认输入法临时切到设备已启用的 `com.catchingnow.madamada/.ime.MadamadaInputMethodService`，触发 `PinyinIME.onDestroy()` → `h()` → `saveDictionaryNow()`；随后恢复正式输入法。
- 保存后健康详情显示词库文件最近更新从 14:02 变为 14:17，中文文件仍为 22.13 MB（保存日志 22664 KB），中文词条仍为 `101,839` 条。14:02 同步删除留下的那条零权重墓碑仍在记录数中，期间未输入新词，日志无 `DictionarySave` 错误或崩溃。
- 结合 2026-12-23 隔离研究包数据：零权重记录经普通保存和重启仍存在；强制 `compact(2)` 时两条零权重记录被移除；`compact(450000)` 下 1 万、5 万条合成词词典的 size 不变，10 万条从 597,556 降到 405,005 且全部保留；降低目标值后按权重升序淘汰最低权重条目。原生压缩会在实际触发淘汰时优先回收零权重记录，默认目标 `450000` 在当前真实词库上不会主动清理零权重墓碑。
- 该结果与当前容量投影一致：墓碑继续占用原生记录数和 500000 容量上限，直到后续压缩实际发生淘汰；现有同步删除、复活与持久化复核无需调整。若后续为容量扩展需要主动回收墓碑，应单独评估触发条件与后台压缩耗时，暂不改变原生产压缩目标。
- 证据：`work/compact-check/device/dictionary-health-after-switch.png`、`dictionary-health-expanded-after-switch.png`、`dictionary-health-rechecked.png`、`fixture-keyboard.png`、`switched-keyboard.png`。测试应用已卸载，默认输入法和自动同步状态已恢复。

## 未完成与后续

- 墓碑会继续计入原生记录数，重复删除不会立即回收该记录；后续如需扩展词库容量，需连同零权重墓碑回收策略一起设计。
- 真实 16 KiB ARM64 硬件尚不可得，容量扩展（20 万至 50 万条）留待后续。
