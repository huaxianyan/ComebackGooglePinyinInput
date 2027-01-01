# Issue #22 与 #23 合并及 2.2.7.2 正式签名测试包

## 背景

- 用户确认先合并 Issue #22 与 Issue #23 两条修复分支，并构建正式签名、正式包名的 `2.2.7.2` 测试包交给报告者一起测试。
- 两个 issue 仍保持 OPEN，未回复、未关闭；本轮不创建标签或 Release。

## 合并与分支清理

- 合并 `fix/paired-punctuation-pending-commit`：提交 `c08d4a29`，标题 `合并成对标点组合期间待选修复 (#22)`，包含原分支提交 `00c748d1` 与 `aeab5a69`。
- 合并 `fix/dashboard-keyboard-pager-offset`：提交 `30443a4d`，标题 `合并面板第二页手写入口修复 (#23)`，包含原分支提交 `2cff71ef`。
- 两次合并均使用 `--no-ff`，合并过程无冲突。
- 合并后删除本地与远端分支 `fix/paired-punctuation-pending-commit`、`fix/dashboard-keyboard-pager-offset`。
- 版本提交 `124136f6`（`开始 2.2.7.2 内部迭代`）：`VERSION_NAME=2.2.7.2`，`VERSION_CODE=4520441`，基准正式版 `v2.2.7`（`4520440`）；内部迭代不创建标签。

## 本地合并构建与门禁

- 在合并后的 `master` 使用隔离构建参数验证组合补丁：`work/test-2.2.7.2/ComebackGooglePinyinInput-arm64-v8a-2.2.7.2-local-test.apk`，构建成功。
- 对本地产物重新解码后运行 `scripts/verify_paired_punctuation.py` 与 `scripts/verify_dashboard_pager_offset.py`，均通过。
- `verify_version_identity.py` 输出 `2.2.7.2` / `4520441` / `isInternal=true`；`verify_chinese_copywriting.py`、`verify_comment_language.py` 与 `git diff --check` 通过。

## Actions 正式签名测试包

- 推送到 `master` 后的自动构建 run `53139798368` 成功。
- 手动触发 `workflow_dispatch` run `53139817488`，分支 `master`，源码提交 `124136f60b779d9a62367d7ac95dbb9b9d5f41c5`；参数 `operation=build`、`application_id=com.google.android.inputmethod.pinyin.compat`、`artifact_name=issue22-23-formal-test`、`debuggable=false`、`override_emoji=true`；工作流全部步骤通过。
- Actions 产物 `ComebackGooglePinyinInput-issue22-23-formal-test` 已下载到 `work/issue22-23-actions/`。
- APK：`work/issue22-23-actions/ComebackGooglePinyinInput-arm64-v8a-2.2.7.2.apk`，28,529,183 字节，SHA-256 `d991e33018dd861c64b4036d9d79e0d0e0d9f6e44eb608a6b7cc9393d9ed9343`，随附 `.sha256` 文件核对一致。
- 包名 `com.google.android.inputmethod.pinyin.compat`，versionName `2.2.7.2`，versionCode `4520441`，targetSdk 37，仅 `arm64-v8a`，非 Debug（清单无 `debuggable` 属性）。
- 签名验证：v1、v2、v3、v3.1 通过（v4 为 false）；旧证书 SHA-256 `985cbf843a362169b129aeac5e153d13095f0923231936d1486a20c8332cde2f`（SDK 24～32），轮换证书 SHA-256 `7e258bb029ff14ae24771d21cba9d5b0c9b0fd303d3787c6705e121122b2ace0`（SDK 33 起）。
- `zipalign -c -P 16 4` 通过；从下载的 APK 重新解码到 `work/issue22-23-actions/final-decoded`，`verify_paired_punctuation.py` 与 `verify_dashboard_pager_offset.py` 通过。
- 该测试包同时包含 Issue #22 与 Issue #23 的修复，覆盖安装前保留设备上的正式版数据；构建阶段未执行正式发布，下载后的真机复测见下一节。

## 正式签名包真机复测（2027-01-01）

- 设备 Pixel 10 Pro（Android 17），将下载的 `E:\Dev\ComebackGooglePinyinInput\work\issue22-23-actions\ComebackGooglePinyinInput-arm64-v8a-2.2.7.2.apk` 用 `adb install -r` 覆盖安装到正式包，保留原有数据与默认输入法；安装后 `dumpsys package` 显示 versionName `2.2.7.2`、versionCode `4520441`。
- 使用项目自建测试页 `com.google.android.inputmethod.pinyin.floatingcardtest` 与字符输入隔离流程；为了打开面板，临时切换到 26 键并开启「显示语言切换键」，测试后已恢复原九宫格布局、关闭该设置并卸载测试页。
- Issue #22 中文 26 键：输入 `le` 待选后下滑 `k` 键，编辑框得到 `了（|）`，候选栏清空，光标位于括号中间；截图 `work/formal-2.2.7.2-device/10-le-pending.png` 与 `work/formal-2.2.7.2-device/11-paired-pending.png`。
- Issue #22 英文：空输入下滑 `k` 键得到 `()`；组合 `aek` 后下滑 `k` 键得到 `aek()`，再输入 `x` 得到 `aek(x)`，确认先提交组合词且光标位于括号内；截图 `work/formal-2.2.7.2-device/20-en-pair-empty.png`、`work/formal-2.2.7.2-device/21-en-composing.png`、`work/formal-2.2.7.2-device/22-en-composing-paired.png` 与 `work/formal-2.2.7.2-device/23-en-cursor-inside.png`。
- Issue #23：面板第一页为 26 键、9 键、14 键与笔画 4 个入口，滑到第二页只显示手写入口；选择手写后重新打开面板，第二页仍为手写入口；切回 26 键后从第一页面板滑到第二页，点击手写可以返回手写输入；截图 `work/formal-2.2.7.2-device/12-dash-p1.png`、`work/formal-2.2.7.2-device/13-dash-p2.png`、`work/formal-2.2.7.2-device/14-handwriting.png`、`work/formal-2.2.7.2-device/15-reopen-dash.png`、`work/formal-2.2.7.2-device/17-dash-p2-again.png` 与 `work/formal-2.2.7.2-device/18-hw-return.png`。
- 复测未发现异常；测试结束后确认默认输入法仍为 `com.google.android.inputmethod.pinyin.compat/com.google.android.inputmethod.pinyin.PinyinIME`，`pm list packages | grep pinyin` 仅保留正式包，测试页已卸载。设备当前保留已覆盖安装的正式签名 `2.2.7.2`。

## 后续

- 测试用户已反馈 `2.2.7.2` 正式签名测试包无问题。
- 仓库主决定暂不单独发布 `2.2.7.2`，Issue #22 与 Issue #23 的修复保留在 `master`，与后续改动累积到下一次正式发布统一发布；本轮不创建标签、Release 或正式版说明。
- 版本号保持 `2.2.7.2` / `4520441` 内部迭代；Issue #22 与 #23 仍保持 OPEN，回复与关闭由仓库主在下次发布前后处理。
