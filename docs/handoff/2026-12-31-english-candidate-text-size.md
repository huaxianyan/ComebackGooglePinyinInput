# 英文候选字号恢复（Issue #20）

## 问题

- Issue #20（2026-12-31，报告者 `NightFurySL2001`）：英文候选词比原版输入法更大，显示的词汇量减少；主候选栏英文候选比展开「更多」后的候选字也更大。
- 英文键盘资源（`res/xml/keyboard_en_qwerty.xml` 等）声明 `candidate_text_size_ratio="0.8"`。原版在初始化候选布局时由 `SoftKeyView` 将 `21dip` 候选字号按 `0.8` 缩放为 `16.8dip`。
- 剪贴板兼容补丁在 `FixedSizeCandidatesHolderView.appendCandidates` 绑定候选后调用 `ClipboardCandidateCompat.decorateView`。该方法为清理回收视图样式，无条件执行 `setTextSize(PX, getDimension(text_size_candidate))`，把主候选栏字号重置回 `21dip`，覆盖了英文键盘的 `0.8` 比例；展开「更多」走 `PageableCandidatesHolderView`，没有该钩子，仍保持 `16.8dip`，因此出现报告中主栏大于展开列表的现象。

## 修复

- `scripts/apply_patches.py` 在 `SoftKeyView` 中注入只读访问器 `compatCandidateTextScale()F`，返回原生已保存的缩放系数。
- `patches/smali/ClipboardCandidateCompat.smali` 的 `decorateView` 恢复候选样式时读取该系数；系数小于 `1.0` 时按比例乘以 `text_size_candidate` 作为标签字号，普通候选保留各键盘原生比例。缩放分支的条件跳转使用 `if-gez`（`cmpl-float` 在比例小于 `1.0` 时返回负值，取反后跳过缩放会复现原缺陷）。
- 剪贴板候选分支保留原有 `text_size_candidate`（`21dip`）字号设计：在套用省略、最大宽度和禁用横向缩放前显式恢复该字号，后续普通候选仍可恢复原生比例。
- `scripts/test_sensitive_clipboard_compat.py` 增加静态契约：`decorateView` 必须调用 `compatCandidateTextScale()F`，`text_size_candidate` 资源在普通候选与剪贴板分支各使用一次，缩放分支必须包含 `cmpl-float`、`if-gez` 与 `mul-float` 且最终解码树的 `SoftKeyView` 包含该访问器。

## 验证

- 从原始 APK 解码副本重新应用补丁到 `work/issue20/test-decoded`，补丁应用无错误；`java -jar work/tools/apktool.jar b` 组装 `work/issue20/test-build.apk` 成功。
- 通过 `test_sensitive_clipboard_compat.py --decoded`（宿主机契约与最终解码树检查）、`verify_native_contracts.py`、`test_header_platform.py --decoded`、`verify_generated_sources.py`、`verify_chinese_copywriting.py`、`verify_comment_language.py` 与 `git diff --check`。
- 版本身份校验输出 `2.2.6.2` / `4520440` / `isInternal=true`，基准标签 `v2.2.6`（`4520439`）。
- 原版对照：在 Pixel 10 Pro 上临时安装原始 `original/google-pinyin-input-4.5.2.193126728-arm64-v8a.apk`（包名 `com.google.android.inputmethod.pinyin`，Google 签名），与隔离包同样只输入 `hello`。主候选列表均为 `jello / hello / help / hell / hellos / he'll`，候选栏区域（`work/issue20/original-device/05-english-typed.png` 对 `work/issue20/device/14-fixed-sameword.png`）与展开列表区域（`work/issue20/original-device/06-english-more.png` 对 `work/issue20/device/15-fixed-sameword-more.png`）逐像素比对差异均为 0；主候选栏与展开列表的字母上伸高度均为 33 px、x-height 均为 23 px。对照结束后已卸载原版包、隔离包与测试页并恢复正式包。
- 分支 `fix/english-candidate-text-size` 基于 `master` 的 `2.2.6.1` 创建。报告者在 Issue #20 确认 Actions 隔离测试包「这个版本看起来没问题，谢谢！」后，以合并提交 `c352fe69` 合入 `master`，版本保持 `2.2.6.2` / `4520440`；合并后已删除本地与远端分支。
- Actions 隔离测试包：run `52992675948`（分支 `fix/english-candidate-text-size`，提交 `b125ac80`，参数 `operation=build`、`application_id=com.google.android.inputmethod.pinyin.floatingtest`、`artifact_name=issue20-english-candidate-size`、`audit_label=2.2.6.2 英文候选测试`、`debuggable=false`）成功。产物 `ComebackGooglePinyinInput-arm64-v8a-2.2.6.2-pt-b125ac80.apk`（28,496,022 字节），SHA-256 `c5d6f0002b10c5824cc4a2b4767ffc4ea516ce9b7bf8aa393c47235ce9102e18`，包名 `com.google.android.inputmethod.pinyin.floatingtest`，versionName `2.2.6.2-pt-b125ac80`，versionCode `4520440`，仅 `arm64-v8a`，非 Debug，v1/v2/v3 验签通过（证书 `CN=Google Pinyin Compatibility Test`，SHA-256 `985cbf84…`），`zipalign -c -P 16 4` 通过；本地副本在 `work/issue20/actions/`。

## 边界与后续

- 使用本机 Pixel 10 Pro（Android 17 / API 37）与隔离包 `com.google.android.inputmethod.pinyin.floatingtest`（2.2.6.2 / 4520440，Debug，隔离审计签名）复核：修复前英文主候选栏字母上伸高度约 41 px，展开「更多」列表约 33 px；修正 `if-gez` 后主栏为 33 px，与展开列表一致。
- 中文键盘主候选栏与展开列表均保持约 52 px / 51 px（21dip，未受缩放分支影响）；验证结束后已恢复正式包为默认输入法并卸载隔离包与本项目测试页 `com.google.android.inputmethod.pinyin.floatingcardtest`。
- 中文候选仍为 `21dip`；剪贴板候选继续使用 `21dip`；展开「更多」使用的 `PageableCandidatesHolderView` 路径未修改。
- Issue #20 仍为 OPEN，合并后由仓库主本人决定是否回复或关闭。
