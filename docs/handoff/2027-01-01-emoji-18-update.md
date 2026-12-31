# Emoji 18.0 更新处理（PR #21）

## 来源与分支

- PR #21 由 `NightFurySL2001` 提交，原始提交为 `b5250775`、`5a38f130`、`0f7d56ab`，基于 `master` 的 `436923b3`。
- 在独立分支 `feat/emoji-18` 处理，用 `git merge --no-ff` 保留贡献者的三个原始提交，作者信息不变。后续修复、门禁和 handoff 均由维护者补充，不要求贡献者补文档。
- 分支提交包括 `8e122f72`（合入基础）、`e54e4984`（生成资源与家庭序列）、`84c1fbde`（默认开关）、`da3d1788`（门禁与 PR 引用规范）、`e1840ec2`（元数据哈希换行归一）、`ebe956d1`（交接记录）。
- 合并结果：`70bf49b8` 将 PR #21 的贡献者提交合入 `master`，`7d4dcaba` 将维护者修复与门禁合入 `master`，GitHub 上 PR #21 状态为 `MERGED`。合并后已删除本地与远端的 `feat/emoji-18`、`feature/tplus-dual-letter-layout`、`fix/tablet-number-keyboard-crash` 分支，保留未合入的 `fix/english-candidate-text-size`。

## 已处理的问题

- Emoji 长按弹窗改为独立布局 `patches/emoji/res/layout/popup_bubble_rectangular_label_small_material_keep_order.xml`，列数为 6。`apply_patches.py` 不再修改全局 `popup_bubble_rectangular_label_small_max_item_per_row`，中文标点和底行弹窗保持原版 5 列。
- 为 `Smileys and emotions` 分类新增独立描述 `smiley_category_smiley_emotions_content_desc`，补充 `values`、`values-zh`、`values-zh-rTW`、`values-zh-rHK`，不再复用原版「表情符号和人物」描述。
- 新增 `emoji/legacy_emoji_supplement.json`，补回原版 15 个标准家庭表情序列（14 个旧式 ZWJ 家庭组合与 `1F46A`）。`1F93B` 及其 5 档肤色、`1F946` 不在 Unicode `emoji-test 16.0` 中，未补回。
- `emoji/generated_manifest.json` 改存相对 POSIX 路径、SHA-256 与生成文件列表；哈希按统一 LF 换行计算，避免 Windows CRLF 检出与 CI 不一致。
- `override_emoji` 在隔离验收阶段曾默认关闭。2027-01-01 最终真机验收通过并准备 2.2.7 发布后改为默认开启，后续构建与标签发布默认包含 Emoji 18.0；需要原版 9 个分类时传入 `--no-override-emoji`、`build.ps1 -OverrideEmoji:$false` 或 Actions `override_emoji: false`。该参数不增加运行期设置。
- `NOTICE` 补充 `patches/emoji/res/` 排除项与 `emoji/` 维护者文件范围；新增 `emoji/LICENSE` 作为 `googlefonts/emoji-metadata` 的 Apache License 2.0 文本。
- 新增 `scripts/verify_emoji_assets.py` 并接入 `build-release.yml` 的 `$gates`，检查生成复现、清单路径与哈希、15 个家庭序列、默认启用与显式关闭两条路径、最终解码树资源与引用、全局弹窗整数保持 5。
- 更新 `verify_release_notes.py`：Release 说明与 `CHANGELOG.md` 的 PR 引用与 issue 一样，条目末尾使用 `（PR #N）`；提交信息使用 `(#N)` 或 `Refs #N`，不使用会自动关闭的 `Fixes`。项目约定与私有归档已同步。

## 验证结果

### 本地静态与构建

- `python emoji/generate_emoji_assets.py --metadata emoji/emoji_18_0_ordering.json --supplement emoji/legacy_emoji_supplement.json --out-dir work/emoji-build-res`：生成 40 个 XML，People 分类 131 个主键，未修改 `emoji/res` 之外的源码目录。
- 分别从原始 APK 解码并构建 `--override-emoji` 与 `--no-override-emoji` 两条路径，`apply_patches.py` 与 `apktool b` 均成功。
- `scripts/verify_emoji_assets.py work/emoji-verify/override-final --override-emoji` 通过。
- `scripts/verify_emoji_assets.py work/emoji-verify/stock-final --no-override-emoji` 通过。
- `verify_stable_resource_ids.py` 验证旧 6,633 个公开资源 ID 保持不变。
- 相关门禁通过：`test_verify_release_notes.py`（7 项）、`verify_generated_sources.py`（9 个生成器）、`verify_native_contracts.py`、`verify_tplus_layout.py --require-public`、`verify_universal_keyboard_header.py`、`verify_simplified_traditional_header_toggle.py`、`verify_paired_punctuation.py`、`verify_target37.py`、`verify_md3.py`、`verify_comment_language.py`、`verify_chinese_copywriting.py`。

### Actions 隔离构建

- 首次启用路径运行 `52999457631` 失败，原因是清单哈希按 Windows CRLF 检出字节计算，与 CI 的 LF 不一致；`e1840ec2` 改为统一换行后重新验证。
- 启用路径运行 `53000259063` 成功，产物 `ComebackGooglePinyinInput-pr21-emoji-override-pt-e1840ec2`，下载到 `work/emoji-actions/override/`。包名 `com.google.android.inputmethod.pinyin.floatingtest`，版本 `2.2.6.1-pt-e1840ec2`，versionCode `4520440`，targetSdk `37`，非 Debug，签名证书 `CN=Google Pinyin Compatibility Test`，SHA-256 与 `.sha256` 一致。
- 默认关闭路径运行 `53001602169` 成功，产物 `ComebackGooglePinyinInput-pr21-emoji-stock-pt-e1840ec2`，下载到 `work/emoji-actions/stock/`，SHA-256 校验通过，包名与版本一致。

### 真机验收

设备为 Pixel 10 Pro `blazer`，Android 17，序列号 `59271FDCH002F9`。安装隔离包与项目测试页 `FloatingCardTestActivity` 后验收：

- 首次引导选择默认键盘布局后进入测试页。
- 长按中文逗号打开表情面板，顶栏显示 10 个分类图标，People 标签使用新矢量图标。
- People 分类中长按含 36 个变体的表情，弹窗按 6 列 6 行完整显示在键盘上方，未越界；松手后成功提交所选表情。
- 长按中文句号，标点弹窗保持每行 5 列，共 3 行。
- 截图保存在 `work/emoji-device/`：`02-after-layout.png`、`03-emoji-panel.png`、`07-comma-longpress.png`、`08-people-tab.png`、`09-people-longpress-36.png`、`11-punctuation-longpress.png`。
- 验收结束后恢复正式输入法 `com.google.android.inputmethod.pinyin.compat` 为默认输入法，并卸载 `com.google.android.inputmethod.pinyin.floatingtest` 与 `com.google.android.inputmethod.pinyin.floatingcardtest`。`ime list -s` 只保留原有的 madamada 与正式包。

## 边界与后续

- 未在真机验证暗色主题下的键盘外观，本次真机截图覆盖当前浅色外观。
- 没有 Lenovo TB323FU 平板或可用模拟器，`layout-sw600dp-v13/keyboard_non_prime_header_sub_category.xml` 的平板 10 格顶栏仅通过构建和门禁，未做设备验收。
- 未发布正式版本，未修改 `version.properties`、`CHANGELOG.md` 或 `docs/releases/`。正式发布前按当时版本号另行准备发布说明与 PR 标注。
- Issue #20 已由报告者确认并合并，版本推进到 `2.2.6.2`；相关分支已删除，当前本地与远端只保留 `master` 主分支。
- PR #21 已合并，外部回复由仓库主本人处理。
