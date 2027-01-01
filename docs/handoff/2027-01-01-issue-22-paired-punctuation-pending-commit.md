# 2027-01-01 成对标点组合期间待输入候选

## 本轮目标

定位并修复 Issue #22：开启成对标点自动补全后，中文 26 键待输入拼音时下拉 `k` 键左括号不提交待输入候选，直接插入一对括号。

## 根因

- `PairedPunctuationProcessor` 排在解码处理器之前。
- 组合期间左括号通过 `COMMIT` 意图进入处理器，处理器直接提交左右两半。
- 直接提交的文本替换了编辑器中待输入的组合文本，候选没有上屏；原有的组合状态也未按原生路径清理。
- 关闭自动补全时，标点事件由解码处理器回退路径处理，原生行为会先提交候选再送出符号。

## 修复

- 分支 `fix/paired-punctuation-pending-commit`。
- `PairedPunctuationProcessor.doProcess` 在左符号配对前读取 `IImeDecodeProcessor.isComposing()`。
- 组合期间将原始 `HANDLE_EVENT` 以处理器自身作为 payload 重新派发，解码处理器完成待输入候选提交与左符号插入。
- 原生路径消费事件后，处理器补右半符号并左移光标一位。
- 非组合路径、右半已在光标后的跳过逻辑、配对删除路径均保持原样。
- `scripts/verify_paired_punctuation.py` 增加组合期间左括号回退的静态断言。
- 修正 `docs/research/paired-punctuation-autocomplete-research.md` 中「COMMIT 标点不进入解码器」的旧结论。

## 英文路径补充修复

- 真机回归发现英文组合词 `aek` 后下拉 `k` 键得到 `(|)`，正在组合的英文词被替换。
- 关闭自动补全的原版在同一路径得到 `aek(`，先提交组合词再插入单个左括号。
- `PairedPunctuationHook` 在提交左右两半前调用 `IImeDelegate.finishComposingText()`，先结束组合再补全。
- `scripts/verify_paired_punctuation.py` 增加断言，要求 hook 先调用 `finishComposingText()` 再调用 `commitText()`。

## 门禁与构建

- 首版插入位置位于原完成路径分支目标之后，新逻辑不可达；复核报错后把入口标签移到待输入判断块之前，并让正常配对路径跳到独立的构建标签。
- 首版新增代码的 `ProcessMessage` 包名缺少 `apps`，真机触发 `NoClassDefFoundError`；复核后改为 `com/google/android/apps/inputmethod/...`，并让门禁断言校验完整类路径。
- 分支条件曾误用 `if-nez`，实际效果是组合时跳回普通配对路径；改为 `if-eqz` 后真机验证通过，并加入门禁断言。
- `scripts/verify_paired_punctuation.py` 增加入口可达性断言：`isComposing` 前最近的标签必须位于从 `getTextAfterCursor` 后续分支可达的目标中。
- 从原始 APK 重新构建隔离包成功，输出 `work/issue22-build/ComebackGooglePinyinInput-arm64-v8a-2.2.7.1-issue22.apk`（Debug，包名 `com.google.android.inputmethod.pinyin.floatingtest`，versionName `2.2.7.1`，versionCode `4520441`）。
- 最终产物大小 30,904,832 字节，SHA-256 `7f7acdcd1557dbd407bad6ae5f886b305b13747daea77939823049c736b4d2e1`。
- `apksigner verify --verbose --print-certs` 通过 v1、v2、v3；`zipalign -c -P 16 4` 通过。
- 从最终签名 APK 重新解码后运行 `scripts/verify_paired_punctuation.py` 通过。
- `verify_generated_sources.py`、`verify_comment_language.py`、`verify_chinese_copywriting.py`、`git diff --check` 通过。

## Actions 正式包名体验包

- `workflow_dispatch` run `53099144950`，分支 `fix/paired-punctuation-pending-commit`，源码提交 `00c748d1`。
- 参数：`operation=build`、`application_id=com.google.android.inputmethod.pinyin.compat`、`artifact_name=issue22-formal-test`、`debuggable=false`、`override_emoji=true`。
- 产物 `ComebackGooglePinyinInput-arm64-v8a-2.2.7.1.apk`，28,529,183 字节，SHA-256 `8b2fd7a5766560e5f6a206aa3e4e332b3487dc5348918c0661196b1a49f38aed`。
- 包名 `com.google.android.inputmethod.pinyin.compat`，versionName `2.2.7.1`，versionCode `4520441`，非 Debug。
- 正式签名：SDK 33 起证书 `7e258bb029ff14ae24771d21cba9d5b0c9b0fd303d3787c6705e121122b2ace0`，旧证书 `985cbf843a362169b129aeac5e153d13095f0923231936d1486a20c8332cde2f`。
- v1、v2、v3、v3.1 验签通过，16 KiB `zipalign` 通过；未创建标签或 Release，本地副本在 `work/issue22-actions/`。

## 真机验收（2027-01-01）

- 设备 Pixel 10 Pro，Android 17，隔离测试包，未覆盖正式包。
- 中文 26 键开启补全：输入 `le` 待选后下拉 `k` 键，编辑框得到 `了（|）`，候选栏清空，光标位于括号中间；截图 `work/issue22-device/23-after-swipe.png` 与 `work/issue22-device/46-final-cn-pending.png`。
- 关闭补全对照：先提交 `了` 再插入单个 `（`；截图 `work/issue22-device/24-off-after-swipe.png`。
- 非组合配对：下拉 `k` 键得到 `（|）`；截图 `work/issue22-device/25-pair.png`。
- 右括号已在光标后：再次输入开括号得到 `（（|）`，不再嵌套补全；截图 `work/issue22-device/26-existing-close.png`。
- 配对删除：`（|）` 中间按退格清空两半；截图 `work/issue22-device/27-pair-before-del.png` 与 `work/issue22-device/28-pair-after-del.png`。
- 中文九键：符号页点 `(` 得到 `(|)`；组合候选切换符号页前先提交候选；截图 `work/issue22-device/33-9key-symbols.png` 与 `work/issue22-device/34-9key-symbol-pair.png`。
- 英文 QWERTY 开启补全：空输入下拉 `k` 键得到 `(|)`；组合 `aek` 后下拉 `k` 键得到 `aek(|)`，退格成对删除后留下 `aek`；截图 `work/issue22-device/39-en-pair.png`、`work/issue22-device/48-en-fixed-composing.png` 与 `work/issue22-device/49-en-del.png`。
- 中文 14 键与手写布局未单独跑运行场景；同一处理器链与配对表由静态门禁覆盖。
