# 2026-12-24 评审剩余项与复核修复

## 范围

处理五路评审剩余的中优先级项和文档遗留项，并完成两轮独立复核。尚未提交版本号变更，未执行正式构建、覆盖正式包或发布。

## 修复

- 统一备份读取与上限：`DictionaryBackupText` 新增 `MAX_BACKUP_BYTES = 64 MiB` 与 `readLimited()`；`DictionaryAutoBackupCompat.validateAndHash()` 和 `LocalBackupImportActivity.readAll()` 共用该方法，删除重复读取循环。
- 统一备份条目计数：`DictionaryAutoBackupCompat.validateAndHash()` 改用 `DictionaryBackupText.parseWithCounts()`，删除自写 `countEntries()`。
- 收拢压缩复核暂停语义：`RimeAutoSync.pauseForCompactionReview()` 同步写入 `lastError=20` 与 `enabled=false` 并取消周期任务；`recordResult()`、`configure()`、手动预览和手动同步预览路径均使用该状态。`reconcile()` 对 `lastError=20` 的残留半状态强制关闭并取消任务。`submit()` 捕获记录结果时的运行时异常，避免 `BUSY` 卡死。
- 压缩事件失败回滚：`DictionaryCompactionGuard.record()` 返回 `Recorded`，保存新旧事件凭据；`discard()` 撤销新事件时恢复之前的 `SYNC`/`BACKUP` 值。`DictionarySaveCoordinator` 保持先记录事件、再 `persist()`、持久化失败后回滚的顺序；`record()` 失败仍按待办重试。
- 静态审计加强：`qpr2_min_alignment_errors()` 去掉未使用参数，继续按 QPR2 规则过滤非法 `p_align` 并检查 16 KiB 页重叠；`packed_relocation_errors()` 对 `DT_RELR`、`DT_RELR*`、`DT_ANDROID_RELR*` 及 Android APS2 `DT_ANDROID_REL*` 打包重定位 fail-closed，同时拒绝缺少 `PT_DYNAMIC` 或动态段大小非法的输入。
- 文档同步：更新 QPR2 实验记录、`DECISIONS.md`、原生词典导入研究和 Rime 调研的状态描述，修正既有超链接空格，`verify_chinese_copywriting.py` 全绿。

## 主机验证

- `python scripts/test_dictionary_safety.py`：原有纯逻辑测试和新增 `CompactionGuardHostTest` 通过，覆盖 64 MiB 恰好上限与超限、事件记录失败恢复、`discard` 成功/失败恢复及 `after >= before`。
- `python scripts/test_native_dictionary_compaction.py work/floating-f-build/decoded -v`：9 项通过，含记录、`persist()`、回滚顺序断言。
- `python scripts/test_rime_sync_protocol.py --decoded work/floating-f-build/decoded --sdk ...`：通过。
- `cd scripts && python test_elf_relro.py`：5 项通过，覆盖标准与 Android 打包重定位标签、零值标签、畸形动态段和审计退出码。
- `python scripts/audit_elf_page_size.py work/qpr2-lab/audit-shift-standard.apk`：`SUMMARY libraries=6 failures=0`，六库 `QPR2_LOAD_OK=True`、`DT_RELR_OK=True`。
- `verify_generated_sources.py` 8 项同步；`verify_chinese_copywriting.py`、`verify_comment_language.py`、`verify_clipboard_safety.py`、`verify_modern_settings_runtime.py`、`verify_quick_bar_entries.py`、`verify_native_contracts.py`、`verify_rime_legacy_settings.py`、`verify_target37.py` 均通过。
- 隔离测试包 `work/final-review/fix-four.apk` 构建成功，30850415 字节，SHA-256 为 `110b40b6b5bd33675da7e047e5168591518e06e3cc6c31bfc0d400091002ff6f`；成品解码目录上的词典与 Rime 静态门禁再次通过。

## Pixel 10 Pro 真机验证（API 37，4 KiB 页）

使用隔离包 `work/final-review/fix-four.apk`、测试包 `com.google.android.inputmethod.pinyin.floatingtest` 和自建测试夹具 `com.google.android.inputmethod.pinyin.floatingcardfixture`，正式包与默认输入法未改动。

- 基础回归：六库加载全部为 `true`，`page=4096`；设置页冷启动 `settings=true`；合成备份导入 `imported=2`，中文 `zhRaw=7`、`zhTotal=1`、`zhWeight=7`，英文 `enRaw=3`、`enTotal=1`，未生成 `personal/Personal.en.dict`。
- 压缩事件回滚：真实设备 `SharedPreferences` 上 `record`/`noop`/重复覆盖/`discard` 全部符合预期，`noopId` 为空，`stableAfterNoop=true`，`restoredSync=true`、`restoredBackup=true`；仅确认 `SYNC` 后覆盖并回滚时 `partialSyncCleared=true`、`partialBackupKept=true`，最终 `pendingClear=true`。
- 备份读取与计数：通过测试夹具的 `ContentProvider` 提供 UTF-16LE 备份，`readAll` 得到 206 字节，`parseWithCounts` 与 `validateAndHash` 均得到 2 条可导入词条，`sameCount=true`；64 MiB+1 文件在 `readAll` 与 `validateAndHash` 均抛出 `java.io.IOException: backup exceeds 67108864 bytes`，导入后台路径日志记录 `PinyinImport: backup import failed` 及同一异常栈。
- Rime 自动同步：启用后 `enabled=true`、`error=0`、周期 Job 存在；记录 `ERROR_COMPACTION_REVIEW` 后 `enabled=false`、`error=20`、Job 已取消、`canEnableAutomatic=false`、界面映射状态为 `autoViewReview=true`；再次启用被拒绝且状态与 Job 保持暂停；成功结果清除 `lastError` 后可重新启用并恢复 Job；手动写入的 `enabled=true + lastError=20` 残留状态经 `reconcile` 关闭并取消 Job；清理后无残留 Job。
- Compose 设置页：`RestoreSetup` 路由在 `enabled=false`、`lastError=20` 状态下显示「自动同步」开关关闭，并显示「词典压缩后，自动同步已暂停。请点击「立即同步」核对将从 Rime 删除的词条数量」。
- 验证结束后默认输入法仍为 `com.google.android.inputmethod.pinyin.compat/com.google.android.inputmethod.pinyin.PinyinIME`，已卸载两个测试包。

## 未验证与后续

- 真机未注入原生 `DictionaryAccessor.persist()` 失败，实际保存协调器的失败回滚由主机行为测试与静态顺序门禁覆盖；Rime 真实 SAF 目录下的压缩预览路径未在本轮重新执行，已验证状态层、Job 调度、残留半状态恢复与 Compose 设置页显示。
- 保留已知非阻断项：`LocalBackupImportActivity.startNativeImport()` 在读取大备份前检查塌缩与 `GoogleNativeDictionaryBridge.importBackup()` 获取保存锁之间仍有并发窗口；备份高水位使用导出可解析条数，运行时塌缩检查使用原生原始条数；`resetBaselinesAfterClear` 仍在调用线程同步提交偏好和删除文件；`verify_generated_sources.py` 依赖 mtime，本地重新生成后可能需同步输出时间戳。
- 下一版发布所需的版本号、CHANGELOG、正式签名构建、标签和 Release 仍需单独授权；真实 16 KiB ARM64 硬件不可提供，相关硬件复测与容量扩展研究继续留待后续。
