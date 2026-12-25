# Issue #18 启动期可选提供者崩溃修复

## 问题与日志

Issue #18 报告在小米 17、HyperOS `4.0.8.0.XPCCNXM.D02`、Android 17 上，安装 `2.2.3` 或 `2.2.4` 后点击应用图标闪退，其他 HyperOS 3 小米与 iQOO 设备正常。用户提供的日志显示 `PinyinApp` 创建失败：

```text
Unable to create application ...PinyinApp: java.lang.SecurityException: ...
    at android.content.ContentResolver.registerContentObserver(...)
```

原始代码路径为 `PinyinApp.b()` 创建内容数据管理器，`AbstractContentDataManager.d()` 直接调用 `ContentResolver.registerContentObserver()` 注册 `user_dictionary` 等 URI 的观察者。Android 17 在目标提供者不存在时直接从该方法抛出 `SecurityException`，导致可选功能初始化中断整个应用启动。模拟器在 `adb root` 后执行 `pm uninstall --user 0 com.android.providers.userdictionary` 可稳定复现同一崩溃栈，旧包 `2.2.4.3` 无法启动。

## 修复

- 新增 `patches/java/com/google/android/inputmethod/pinyin/ProviderObserverCompat.java`，`register()` 返回是否注册成功，`unregister()` 忽略清理失败，两者只捕获 `SecurityException` 与 `IllegalArgumentException`，其他运行时异常继续传播。
- `scripts/apply_patches.py` 将 `AbstractContentDataManager.d()` 中的 `registerContentObserver()` / `unregisterContentObserver()` 替换为 `ProviderObserverCompat` 调用。注册失败时把内部已注册标志 `b` 复位为 `false`，避免注销未注册观察者或误判已注册状态。
- 生成器 `scripts/generate_dictionary_patch_smali.py` 与 `scripts/verify_generated_sources.py` 纳入 `ProviderObserverCompat`；新增 `patches/smali/ProviderObserverCompat.smali`。
- `scripts/verify_native_contracts.py` 增加可选提供者守门，检查 `AbstractContentDataManager` 不再直接调用 resolver、注册与注销均经兼容类、辅助类捕获两类异常，并校验 `register()` 返回值与 `b` 复位分支存在。
- `.github/workflows/build-release.yml` 的可复现 Smali 对比覆盖 `ProviderObserverCompat*.smali`，并新增 `test_provider_observer_compat.py` 门禁。
- 新增 `scripts/testapps/observer/ProviderObserverCompatHostTest.java` 与 `scripts/test_provider_observer_compat.py`，覆盖成功、`SecurityException`、`IllegalArgumentException`、其他异常传播与注销路径。
- 现代设置页的「编辑自定义短语」入口增加保护：`LegacyDictionarySettingsRepository.openShortcutEditor()` 捕获 `ActivityNotFoundException` 与 `SecurityException` 并返回结果，`ModernSettingsActivity` 在系统没有对应设置页时显示提示。新增英文与简体中文提示文案。
- `version.properties` 更新为内部迭代 `2.2.4.4`，`VERSION_CODE` 保持 `4520438`，未创建标签或 Release。

## 审查与处置

- 四路独立审查均未阻断启动修复。已补充设置页编辑入口保护、CI 内部类通配符和守门的状态复位校验。
- `AbstractContentDataManager` 在提供者持续缺失时，每次特性状态检查仍会尝试注册并返回失败；失败已被兼容类吞掉且不产生异常日志，保留重试可在提供者稍后可用时恢复观察者。
- `bks` / `bqg` 中 Gservices URI 的 `registerContentObserver()` 属于 GSF 缓存读取路径，不在本次启动崩溃链路内，未改动；如后续在缺少 GSF 的设备上复现同类崩溃，再单独评估。
- `unregister()` 忽略删除观察者失败时会保留已创建的观察者对象；这些对象由长生命周期单例持有，影响范围有限。

## 验证

门禁：

- `python scripts/verify_generated_sources.py`：8 个生成器与源码一致。
- `python scripts/test_provider_observer_compat.py`：通过。
- `python scripts/verify_comment_language.py`：通过。
- `python scripts/verify_modern_settings_runtime.py --project modern-settings`：通过。
- `python scripts/verify_chinese_copywriting.py`：通过。
- `python scripts/verify_version_identity.py --git-ref refs/heads/master --baseline-tag v2.2.4 --baseline-code 4520437 ...`：输出 `2.2.4.4`、`4520438`、内部迭代。
- 隔离构建 `python work/audit_build.py work/issue18-build/ComebackGooglePinyinInput-arm64-v8a-2.2.4.4.apk --work work/issue18-build --version-name 2.2.4.4 --version-code 4520438`：成功，包名 `com.google.android.inputmethod.pinyin.floatingtest`，Debug 隔离测试包，产物 SHA-256 见下。
- 产物解码树：`verify_native_contracts.py`、`verify_target37.py`、`test_native_dictionary_compaction.py work/issue18-build/decoded`（9 项）与 `test_rime_sync_protocol.py` 均通过。

模拟器（Android 37.2 ps16k x86_64，`PAGE_SIZE=16384`，`emulator-5562`）：

- `adb root` 后移除 `com.android.providers.userdictionary`，旧包 `2.2.4.3` 复现 `PinyinApp` 创建失败的 `SecurityException`，新包 `2.2.4.4` 正常启动到 `ModernFirstRunActivity` 与 `ModernSettingsActivity`，日志无崩溃。
- 进入「词典与备份」页面正常。系统设置页存在时点击「编辑自定义短语」打开 `Settings$UserDictionarySettingsActivity`；禁用 `com.android.settings` 后 `cmd package resolve-activity` 返回 `No activity found`，再次点击进入提示 `System shortcuts settings are unavailable.`，应用保持在前台且无崩溃日志。
- 截图：`work/issue18-build/emulator-settings-2.png`、`work/issue18-build/emulator-dictionary-3.png`、`work/issue18-build/emulator-no-editor-toast.png`。
- 收尾已恢复模拟器设置页与 `user_dictionary` 包并关闭模拟器、删除临时 AVD。未连接或改动真机，未覆盖正式包。

隔离产物：

```text
E:\Dev\ComebackGooglePinyinInput\work\issue18-build\ComebackGooglePinyinInput-arm64-v8a-2.2.4.4.apk
SHA-256: add4f00e070745e68c2913eec3ec71b79fbc8c4d5044ff39da6de72fe9525f14
```

## 正式包名体验构建（2.2.4.4）

- 按用户要求，使用 `master` 提交 `e4190ab9` 推送触发的 GitHub Actions run `51797635723` 生成安装包，工作流全部通过。下载 Artifact `ComebackGooglePinyinInput-e4190ab9fccb1636dd7462106064354aa83c1742` 到 `work/formal-2.2.4.4/`，文件 `ComebackGooglePinyinInput-arm64-v8a-2.2.4.4.apk`，大小 28,482,958 字节，SHA-256 `0b6edd0896ad01ecf5e939bdc30e9c2c2157860fdbd433f60b323e9c2765dc36`。
- 产物核对：`aapt2` 包名 `com.google.android.inputmethod.pinyin.compat`、`versionName=2.2.4.4`、`versionCode=4520438`、minSdk 23、targetSdk 37、`arm64-v8a`，Manifest 无 `debuggable` 标记。`zipalign -c -P 16 4` 通过，`apksigner` v1/v2/v3/v3.1 通过，`verify_apk_signing_identity.py` 在 SDK 23～27、28～32 验证旧证书 `985cbf84…`，SDK 33～37 验证轮换证书 `7e258bb0…`，`audit_elf_page_size.py` 6 个原生库无失败且 `OVERALL_STATIC_READY=True`。
- 该包为内部迭代体验构建，未打标签或发布 Release，未覆盖本机已安装的正式包或任何真机数据。

## 未完成与后续

- 尚未在真实 HyperOS 4 设备上验证；正式包名 `2.2.4.4` 体验包已生成，可由用户本人转给报告者安装测试。
- 本次按用户要求生成正式包名体验构建，未执行正式发布、标签或 Release。若发布下一正式版本，按版本规则改为 `2.2.5` 并更新发布文档。
- 按 2026-12-25 新约定，下一正式版本的 `CHANGELOG.md` 与 Release Notes 条目必须引用 `#18`，提交信息使用 `Refs #18` 或 `(#18)`。
- Issue 回复仍由仓库主本人发布，助手只提供草稿。
- 14 键双拼布局属于独立新能力请求，尚未开始，涉及键盘布局资源与现有「不新增键盘布局」约束，需单独授权与排期。
