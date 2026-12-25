# 2026-12-25 Rime 原生失败锁定的重试与重建恢复

## 问题与根因

正式版 `2.2.4` 更新后，用户报告「无法打开 Rime 同步」。只读核对确认设置页与 Rime 区域都能正常打开，应用更新后只有系统记录的包更新退出原因，没有崩溃或 ANR。点击「立即同步」会立即返回提示「Google 拼音词典连续两次未能完成更新，请更新应用后再试」。

根因位于 Rime 同步状态机：

- 原生写入在同一失败类别连续两次失败后，`RimeSyncStateStore` 将 `native_failure_repeated` 设为 1，并保留 `phase=PLANNED` 与 `native_failure_kind`。
- `RimeSyncCoordinator.recover()` 看到 `phase=PLANNED && nativeFailureRepeated` 时直接抛出 `PersistenceStalledException`，导致手动重试尚未写盘就返回 `ERROR_NATIVE_PERSISTENCE`。
- `RimeSyncStateStore.resetBaseline()` 只允许 `PHASE_IDLE`，而 `rimeStatusText` 在 `nativeFailureKind != None` 时显示原生失败状态；`recoveryRequired` 同时禁用了自动同步、同步目录、设备和词典文件操作。界面因此只剩「立即同步」按钮，形成无可用出口的锁定状态。
- 这套状态守卫在 `v2.2.3` 已存在，并非 `2.2.4` 新增回归；`2.2.4` 的压缩复核与保存协调器不直接改变该状态。用户此前已按提示完成一次词库备份，词典文件可读。

## 改动

本轮以内部迭代 `2.2.4.2` 实施，`VERSION_CODE` 保持 `4520438`。

- 新增 `RimeSyncRecoveryPolicy`：`PHASE_IDLE` 始终允许重建；`PHASE_PLANNED` 仅在 `nativeFailureRepeated=true` 时允许重建；首次失败与进行中的其他阶段保持拒绝。
- `RimeSyncStateStore.resetBaseline()` 改为在单个写事务内先读取并校验状态，再清理 `baseline`、`staged_baseline`、`pending_operation` 和原生失败字段，保留递增 `generation`；另提供 `canResetBaseline()` 供入口预检。
- `RimeSyncSettingsCompat.resetBaselineAsync()` 在清理前先同步写入关闭自动同步的偏好，写入失败则中止并保留数据库；重建不改动 Google 词典与 Rime 文件，保留压缩复核事件。
- `RimeSyncCoordinator.synchronize()` 增加显式 `allowStalledRecovery` 参数：手动同步与预览确认后的 `executeAsync()` 传入允许值，自动同步保持拒绝；重置入口和失败提示不再要求用户更新应用。
- 现代设置页健康详情显示具体原生失败类别；原生失败时折叠状态仍显示 Rime 状态区，重复失败状态与首次失败状态使用不同文案；重建按钮按策略启用，确认弹窗提示会关闭自动同步，后续同步需要删除词条时仍会先确认，长文案支持滚动。
- 旧版设置页同步启用重建入口、区分首次与重复失败状态，并补充对应中英文资源。
- 扩展 `scripts/test_rime_sync_protocol.py` 与 `RimeSyncSettingsSnapshotTest`：覆盖重建策略组合、单事务清理和同步关闭自动同步的生成物约束、三个手动/自动同步入口的恢复参数、重建确认文案与失败原因映射。

## 评审修正

四路独立评审（原生与输入法、设置与数据、构建与门禁、界面）后修正：

- 预览确认后的 `executeAsync()` 改为使用允许恢复的 4 参同步入口，避免存在压缩复核预览时手动恢复仍被停滞守卫拦截。
- 自动同步关闭改为 `commit()` 并在关闭后再清理状态库，避免异步写入导致崩溃窗口内自动同步重新调度。
- 重建判断收紧为重复失败状态，与首次失败先重试的界面提示一致；状态库校验移入主题事务并保留 `generation`。
- 更新重置文案明确「未完成同步进度被清除、不删除现有词条、下次同步删除仍先确认、同时关闭自动同步」。
- 重建确认弹窗正文加滚动并禁用失效状态下的确认按钮；重复失败时折叠区可见 Rime 状态。

## 验证

- `python scripts/test_rime_sync_protocol.py --decoded work/floating-f-build/decoded --sdk C:/Users/7inaBranford/scoop/apps/android-clt/15859902`：通过，含新的恢复策略运行测试。
- `python scripts/verify_rime_legacy_settings.py work/floating-f-build/decoded`：通过，8 个旧设置项与中英文资源完整。
- `python scripts/verify_modern_settings_runtime.py --project modern-settings --decoded work/floating-f-build/decoded --apk work/rime-recovery-fix/floatingtest.apk`、`python scripts/test_modern_settings_runtime.py`：通过。
- `modern-settings/gradlew.bat -p modern-settings :compose-runtime:testDebugUnitTest --offline`：通过，新增恢复策略与文案映射单测。
- `python scripts/verify_version_identity.py`（`2.2.4.2` / `4520438` / 基准 `v2.2.4`）、`python scripts/test_verify_version_identity.py`、`python scripts/verify_generated_sources.py`、`python scripts/verify_chinese_copywriting.py`、`python scripts/verify_comment_language.py`：通过。
- `python scripts/test_dictionary_safety.py`、`python scripts/test_native_dictionary_compaction.py work/floating-f-build/decoded -v`：通过。
- `python scripts/audit_elf_page_size.py work/rime-recovery-fix/floatingtest.apk`：6 个原生库全部通过 16 KiB 静态审计。
- 隔离测试包 `work/rime-recovery-fix/floatingtest.apk`：30862703 字节，SHA-256 `d21b0f0448af7b8c226ef3d7ff8790763a6d6bb808bc32b13a81fa2684807046`，隔离包名 `com.google.android.inputmethod.pinyin.floatingtest`，未覆盖正式包。

## 真机验证

使用隔离包 `com.google.android.inputmethod.pinyin.floatingtest` 与自建测试应用在真机上构造重复原生失败状态：`phase=1`、`generation=4`、`native_failure_kind=8`、`native_failure_repeated=true`、`pending_operation=1`、`staged_baseline=1`、`baseline=0`。

- 折叠状态仍显示 Rime 区域；展开详情显示「失败原因：无法更新 Google 拼音用户词典」与「自动同步：已关闭」；「重新建立同步状态」行可用，其他同步设置保持禁用。
- 点击后弹出未完成同步重建确认文案，明确清除进度、不删除现有词条、后续删除先确认与关闭自动同步；确认后数据库 `baseline`、`staged_baseline`、`pending_operation` 均为 0，`phase=0`、`kind=0`、`repeated=false`、`generation=4` 保留、`last_success=0`，自动同步 `enabled=false`、`last_error=0`，周期任务不存在，界面解除锁定并保持自动同步关闭。
- 重建前后词库保护目录的文件清单一致。预置自动同步开启并成功创建周期任务后，隔离包启动时任务先因预置的原生失败状态终止并写入 `last_error=8`；确认重建后 `last_error` 归零、任务保持取消。
- 测试用 URI 无法取得隔离包持久 SAF 权限，界面状态行在该测试环境显示「同步目录暂时无法访问」；真实 SAF 目录下的手动重试、重复失败专用状态文案与下次同步删除确认由构造契约与既有流程覆盖，本次未再次执行。
- 验收后已卸载隔离包与自建测试应用；默认输入法仍为正式包，设备前台恢复到启动器。

## 未完成与后续

- 主机测试不执行真实 SQLite 状态转移，由真机重建与状态库查询覆盖。
- 真实 SAF 目录下的手动重试与删除确认流程仍需在具备隔离 SAF 树的测试环境中复核。
- 后续发布 `2.2.5` 需单独授权；期间继续内部迭代时递增 `2.2.4.N`。
