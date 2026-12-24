# 2026-12-24 词典安全审查修复与真机复验

## 修复

合并 `594e0071` 后删除本地与远程 `experiment/qpr2-relro`。修复提交 `3986ae8c`：

- 自动备份把到期、开关和压缩待办判断放在锁内，`DictionarySafetyGuard.readableEntryCount()` 的塌缩检查移入 IO 线程，避免主线程和类锁内读取整本原生词典。
- 清空词典后同时清理 `CHINESE` 与 `ENGLISH_USER` 的文本快照、部分文件和文件快照，并清空对应偏好基线；`ENGLISH` 学习词典不属于清空任务。增加复位代次和锁，阻止旧检查线程在清空后回写快照或基线。
- 文件快照读取获取 `SaveDictionaryTask.sSaveLock`，与保存和压缩串行；恢复路径继续核对原文件内容。

## 主机验证

- 生成 Smali 已重新生成，`verify_generated_sources.py` 8 项同步。
- `test_dictionary_safety.py` 通过；`test_native_dictionary_compaction.py` 8 项通过；`test_rime_sync_protocol.py` 通过。
- `test_elf_relro.py` 3 项通过，`verify_clipboard_safety.py`、`verify_comment_language.py` 通过。
- `verify_chinese_copywriting.py` 仍报两份既有研究文档的超链接空格问题，本次未改文档。
- 隔离包 `work/final-review/fix-three.apk` 构建成功，SHA-256 为 `998514747a411fecf4a25027f4562b5a2aeb6c9cccd91eb1dc4c6da6113d59c4`。

## Pixel 10 Pro 真机复验（API 37，4 KiB 页）

使用隔离包 `com.google.android.inputmethod.pinyin.floatingtest` 和测试应用 `com.google.android.inputmethod.pinyin.floatingcardfixture`，正式包未覆盖。

- 最终包含 HMM 页重叠修复的隔离包在 4 KiB 页设备上：六库加载全部为 `true`，`page=4096`；现代设置页 `settings=true`。
- 合成备份导入并跨进程核对：中文 `zhRaw=7`、`zhWeight=7`，英文 `enRaw=3`，双端 `total=1`。
- 安全快照生成：中文文件快照 1、文本快照 1、偏好 7；英文用户文件快照 1、偏好 7；英文学习词典未生成主文件快照、偏好 4。
- 清空基线与实际 `DictionaryOperationsCompat.startClear` 路径均成功：中文与英文用户快照目录为空、偏好清空；跨进程 `clearstats` 读到一致结果；英文学习词典偏好保持 4。实际清空后中英文词典条目数均为 0。
- 10 万条合成中文词典下，在主线程调用非强制自动备份入口耗时 8 ms，返回未配置备份位置，`inProgress=false`，未读取整本词典。
- 结束后恢复默认输入法 `com.google.android.inputmethod.pinyin.compat/com.google.android.inputmethod.pinyin.PinyinIME`，卸载两测试包。

## 边界

- 文件快照并发读取由静态门禁检查保存锁，并在真机走过快照生成与清空流程；未构造两个线程同时写盘的竞态复现。
- 未执行真实关机、锁屏或完整服务销毁流程。
- 评审指出的 `experiment/qpr2-relro` 文档合并状态、`DECISIONS.md` 合并记录和两份既有文档超链接空格问题仍待单独处理。

后续轮次已处理上述三项剩余问题，见 [2026-12-24 评审剩余项与复核修复](2026-12-24-review-followup.md)。
