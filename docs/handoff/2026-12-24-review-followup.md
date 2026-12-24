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

## 未验证与后续

- 本轮行为改动未做真机或模拟器复验，包括 Rime 压缩复核暂停后的界面与 Job 状态、导入/导出的 64 MiB 上限提示、`persist()` 失败回滚路径；需要后续设备授权。
- 保留已知非阻断项：`LocalBackupImportActivity.startNativeImport()` 在读取大备份前检查塌缩与 `GoogleNativeDictionaryBridge.importBackup()` 获取保存锁之间仍有并发窗口；备份高水位使用导出可解析条数，运行时塌缩检查使用原生原始条数；`resetBaselinesAfterClear` 仍在调用线程同步提交偏好和删除文件；`verify_generated_sources.py` 依赖 mtime，本地重新生成后可能需同步输出时间戳。
- 下一版发布所需的版本号、CHANGELOG、正式签名构建、标签和 Release 仍需单独授权；真实 16 KiB ARM64 硬件复测与容量扩展研究继续留待后续。
