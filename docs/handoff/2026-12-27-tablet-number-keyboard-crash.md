# Issue #19 平板数字键盘启动崩溃修复

## 问题与证据

Issue #19 报告在 Lenovo TB323FU（拯救者 Y700 五代，Android 16 / API 36，ZUXOS 2.0.12.088）上使用 `2.2.5` 时，`com.xiaoji.egggame`（GameHub 7.0.2）与 `com.lenovo.lsf` 唤起键盘后输入法进程反复崩溃。Issue 附件日志与 Dropbox 记录包含 17 条相同堆栈，04:46:18–04:49:11 共 15 条，06:18:00–06:18:01 共 2 条：

```text
java.lang.NullPointerException: Attempt to invoke interface method
'int com.google.android.apps.inputmethod.libs.framework.keyboard.widget.PageableCandidatesHolder.getMaxCandidatesPerPage()'
on a null object reference
	at asq.onKeyboardViewCreated(PG:42)
	at com.google.android.apps.inputmethod.libs.framework.keyboard.PrimeKeyboard.a(PG:15)
	at ati.onKeyboardViewCreated(PG:7)
	at com.google.android.apps.inputmethod.libs.framework.keyboard.KeyboardViewHelper.a(PG:67)
```

已根据 Issue 附件下载并保存 `work/issue19/logcat-crash.txt` 与 `work/issue19/dropbox-data_app_crash.txt`，Issue 本身暂无评论。

## 根因

`asq.onKeyboardViewCreated` 在初始化 `BODY` 视图时通过 `findViewById(0x7f0f02bd)` 查找 `softkey_holder_more_candidates`，该 ID 对应 `PageableCandidatesHolder`，随后立即调用 `getMaxCandidatesPerPage()`。如果布局中没有该持有者，查找结果为 `null`，第 42 行触发 NPE。

原始 APK 的 `res/xml-sw600dp-v13/keyboard_number.xml` 与 `keyboard_date_time.xml` 使用 `.keyboard.Keyboard`，`keyboard_phone_number.xml` 使用 `.keyboard.DialKeyboard`；它们使用 `res/layout-sw600dp-v13/keyboard_number_body.xml`，该布局原本没有候选持有者。通用 Header 补丁把平板数字键盘与日期时间键盘提升为 `PrimeKeyboard`，插入 `keyboard_universal_header`，并将 `DialKeyboard` 改为继承 `PrimeKeyboard`。同时 `scripts/apply_patches.py` 只给基础目录的 `res/layout/keyboard_number_body.xml` 与 `res/layout/keyboard_number_password_body.xml` 追加了 `keyboard_candidates_body_inner_no_deletable_label`，遗漏了 `layout-sw600dp-v13/keyboard_number_body.xml`。

因此平板资源限定符下打开数字、电话或日期时间键盘时，`PrimeKeyboard` 使用 `asq` 候选控制器，但 body 中没有 `PageableCandidatesHolder`，触发崩溃；基础布局的手机不受影响。原有 `verify_universal_keyboard_header.py` 只检查基础目录的两个 body 布局，未覆盖资源变体。

## 修复

- `scripts/apply_patches.py` 改为遍历 `res/layout*/keyboard_number_body.xml` 与 `res/layout*/keyboard_number_password_body.xml` 的全部资源变体，对尚未包含候选持有者的布局补入同一份 `keyboard_candidates_body_inner_no_deletable_label`。这样基础布局、`layout-sw600dp-v13/keyboard_number_body.xml` 与未来同类变体保持一致。
- `scripts/verify_universal_keyboard_header.py` 改为校验所有匹配的资源变体，并要求存在 `sw600dp` 数字键盘布局变体，防止门禁再次漏掉平板布局。
- `version.properties` 更新为内部迭代 `2.2.5.2`，`VERSION_CODE` 保持 `4520439`，不创建标签或 Release。

## 验证

- 修改前对已有 `work/release-2.2.5/master-decoded` 运行新门禁会失败，报错指向 `res/layout-sw600dp/keyboard_number_body.xml` 缺少候选持有者。
- 从原始 APK 重新解码到 `work/issue19/test-decoded`，运行 `scripts/apply_patches.py` 后，平板布局已包含 `keyboard_candidates_body_inner_no_deletable_label`，新门禁通过。
- `work/issue19/test-decoded` 上 `verify_native_contracts.py` 通过。
- `test_header_platform.py`（带 `--android-jar`、`--jdk` 与 patch 后解码树）通过；`verify_generated_sources.py` 确认 9 个生成器与源码同步；`verify_chinese_copywriting.py` 与 `verify_comment_language.py` 通过。
- `verify_version_identity.py` 输出 `2.2.5.2`、`4520439`、`isInternal=true`；`version.properties` 与基线 `v2.2.5` 一致，不创建标签或 Release。
- 本机没有可用模拟器或平板，尚未在真实 Lenovo TB323FU 上复测。

## Actions 测试包

- 2026-12-27 从分支 `fix/tablet-number-keyboard-crash`（提交 `94f9d37d`）通过 `workflow_dispatch` 构建隔离测试包，Actions run `52047966297` 全部通过。
- 构建参数：`operation=build`、`application_id=com.google.android.inputmethod.pinyin.floatingtest`、`artifact_name=issue19-tablet-number-crash`、`audit_label=2.2.5.2 平板测试`、`debuggable=false`。
- 下载产物到 `work/issue19/actions/ComebackGooglePinyinInput-issue19-tablet-number-crash-pt-94f9d37d/`：APK 为 28,496,022 字节，文件名为 `ComebackGooglePinyinInput-arm64-v8a-2.2.5.2-pt-94f9d37d.apk`，SHA-256 为 `e9f43996e1808764d94be1e02dea4f223de275fb1770e4338333e9ecff230d25`，同名 `.sha256` 校验通过。
- `aapt2` 核对包名 `com.google.android.inputmethod.pinyin.floatingtest`、versionName `2.2.5.2-pt-94f9d37d`、versionCode `4520439`、minSdk 23、targetSdk 37、仅 `arm64-v8a`、无 `debuggable`；`zipalign -c -P 16 4` 通过，`apksigner` 验证 v1/v2/v3 签名通过，证书为 `CN=Google Pinyin Compatibility Test`（SHA-256 `985cbf84…`）。
- 解码测试 APK 后 `verify_universal_keyboard_header.py` 通过，`res/layout-sw600dp/keyboard_number_body.xml` 包含 `keyboard_candidates_body_inner_no_deletable_label`。
- 2026-12-27 按维护者临时授权以 AI 代为回复名义在 Issue #19 发布测试包与验证说明：[issuecomment-8110680760](https://github.com/huaxianyan/ComebackGooglePinyinInput/issues/19#issuecomment-8110680760)；未关闭 issue。

## 用户复测

- 2026-12-28 Issue #19 报告者 `bearpool` 回复：测试包在原来发生故障的位置，数字、电话未出现崩溃，普通文本输入框也正常。日期时间键盘未单独反馈验证。
