# 双拼布局

## 需求与授权

- Issue #18 的报告者确认 `2.2.4.4` 可用后，请求新增十四键 / 触宝 T+ 双字母键盘，并明确不需要笔画输入。用户本轮授权新增独立布局，并要求覆盖现有六套双拼方案：小鹤、自然码、微软、智能 ABC、加加、紫光。
- 2026-12-25 用户确定功能正式命名为「双拼布局」，用户可见标签使用「双拼布局 / 雙拼佈局 / Double Pinyin layout」；`TPlus` / `tplus` 保留为内部实现代号、资源名前缀与脚本名，不改变既有资源 ID、门禁路径和包名。
- 参考仓库 [Tback-google-pinyin-input](https://github.com/JunperoH/Tback-google-pinyin-input) 只用于核对公开布局与接线方式；参考仓库 `NOTICE` 排除 `patches/`，其源码未复制。本次按公开的 York University 2013 研究 Figure 4 键位与现有 Google T9 解码接口独立实现，没有移植参考仓库的预测纠错排序。
- 新布局作为 `framework_chinese_soft` 的第五种中文键盘接入，未改变原生输入、学习权重、词典格式、主题与候选排序，也未加入笔画布局。

## 实现

- 资源：`patches/res/xml/ime_zh_cn_pinyin_tplus.xml`、`keyboard_zh_cn_pinyin_tplus.xml`、`keymapping_body_zh_cn_pinyin_tplus.xml`、`processors_zh_cn_pinyin_tplus.xml`、`softkeys_input_zh_cn_pinyin_tplus.xml`，布局 `keyboard_tplus_input_area.xml`、`keyboard_tplus_body_inner.xml`、`keyboard_tplus_chinese_body.xml`，以及四份 `values*/tplus.xml`（英文与简繁中文标签）。
- `patches/res/xml/softkeys_input_zh_cn_pinyin_tplus.xml` 为每个双字母键绑定两个小写 DECODE 字母和大写状态字母，并保留数字、符号长按与滑行辅助；长按菜单中的字母使用 COMMIT 事件。微软与紫光方案在 `SHUANGPIN_MS_ZIGUANG` 状态下由 Shift 位置显示并输入分号，复用现有 `pinyin_scheme` 偏好与六套原生双拼词典，不新增设置项。
- `patches/java/com/google/android/inputmethod/pinyin/TPlusKeyMapping.java` 为真源，记录双字母键到 `a`–`z` 的映射；`scripts/generate_tplus_mapping_smali.py` 生成 `patches/smali/TPlusKeyMapping.smali`，并纳入 `verify_generated_sources.py` 与 CI 生成物同步检查。
- `patches/smali/TPlusDecodeProcessor.smali` 继承 `HmmPinyinT9DecodeProcessor`，在按键为 DECODE 且码点在字母范围时展开双字母键并交给父类；其他事件原样回退到父类。`scripts/apply_patches.py` 将 T+ 定义加入 `framework_chinese_soft.xml`，复制 `TPlus*.smali`，并把 `bdy.smali` 的手势布局发布循环改为按 `Character.charCount` 遍历每个码点。
- 门禁：新增 `scripts/verify_tplus_layout.py`、`scripts/test_tplus_key_mapping.py` 与宿主测试 `scripts/testapps/tplus/TPlusKeyMappingHostTest.java`；更新 `verify_simplified_traditional_header_toggle.py`（`CHINESE_KEYBOARDS`）与 `verify_paired_punctuation.py`（处理器清单），CI 门禁数组加入对应条目。
- 新增资源沿用既有补丁资源做法，通过符号引用使用并在最终解码树检查实际分配结果；`verify_tplus_layout.py` 核对 T+ ID、字符串与布局/XML 条目，最终解码树通过 `--require-public` 强制要求条目存在，`verify_stable_resource_ids.py` 继续验证全部 6,633 个旧公开资源 ID 保持不变。

## 审查与处置

2026-12-25 组织原生/输入法、设置/数据、构建/门禁、界面四路独立只读审查，已修问题：

- `TPlusDecodeProcessor` 原先未区分 `KeyData` 意图即调用 `TPlusKeyMapping.containsKey`，会拦截长按字母、Shift 大写与语言/标点等 COMMIT 事件。现先检查按键码点范围与原始事件 `Lace;->b(KeyData)` 的 DECODE 判定，再展开双字母；模拟器长按选择 `1` 与 `q` 均已作为普通字符提交，EN 切换与中英文返回正常。
- `keyboard_zh_cn_pinyin_tplus.xml` 缺少候选栏左面板软键定义，已加入 `softkeys_punctuation_zh_left_panel`，避免共享候选栏引用未绑定软键。
- 第三行 Shift 与删除键宽改为各 150、其余四键各 175（总权重 1000），保证每个键不小于 48 dp 命中宽度；`CV`、`BN` 辅助标点改为全角 `！`、`？`。
- `verify_tplus_layout.py` 改为同时读取 `strings.xml` 与 `tplus.xml`，识别 `ids.xml` 与 `tplus.xml` 的 ID 声明，并新增 `pinyin_scheme` 默认值、七项方案数组与 `setting_input.xml` 绑定校验、键宽下限断言，以及处理器顺序与 DECODE 过滤校验。修正脚本中 `apps` 包名拼写后，在补丁后解码树与最终解码树均通过。
- `scripts/apply_patches.py` 的手势码点循环改用 `Character.charCount` 处理代理对；`scripts/test_tplus_key_mapping.py` 在未传 JDK 路径时回退到 `PATH` 查找。

## 验证

门禁（最终隔离包 `2.2.4.5` 解码树与产物）：

- `python scripts/verify_generated_sources.py`：9 个生成器与源码一致；重新运行 `generate_tplus_mapping_smali.py` 后 `patches/smali/TPlusKeyMapping.smali` 无差异。
- `python scripts/test_tplus_key_mapping.py`：通过。
- `python scripts/test_provider_observer_compat.py`：通过。
- `python scripts/verify_tplus_layout.py work/tplus-build3/decoded` 与 `.../final-decoded`：`Double Pinyin layout and both-Pinyin bindings verified`。
- `python scripts/verify_paired_punctuation.py work/tplus-build3/final-decoded`：通过。
- `python scripts/verify_simplified_traditional_header_toggle.py work/tplus-build3/final-decoded`：通过。
- `python scripts/verify_universal_keyboard_header.py work/tplus-build3/final-decoded`：通过。
- `python scripts/verify_native_contracts.py work/tplus-build3/final-decoded`：通过。
- `python scripts/verify_target37.py work/tplus-build3/final-decoded`：通过。
- `python scripts/verify_stable_resource_ids.py work/tplus-build3/decoded/res/values/public.xml work/tplus-build3/final-resources.txt`：`verified 6633 legacy resource IDs`。
- `python scripts/verify_chinese_copywriting.py`：236 个受跟踪文件通过。

模拟器（Android 37.2 ps16k x86_64，`emulator-5562`，隔离包 `com.google.android.inputmethod.pinyin.floatingtest`）：

- 全拼与六套双拼方案（小鹤、自然码、微软、智能 ABC、加加、紫光）逐套切换并截屏确认候选与提交；微软与紫光方案中按 Shift 键输入分号 `;` 得到 `ming` 并显示「明」等候选。
- 新包回归：全拼与紫光 `nihq` 在 175 权重键位下正常出词，紫光 `m;` 输出候选；长按 `QW` 选择 `q` 提交普通字符，EN/中文切换往返正常。
- 交互回归截图位于 `work/tplus-build2/`，包括 `screen-new-plain.png`、`screen-new-en.png`、`screen-new-ziguang-nihq.png`、`screen-new-ziguang-ming.png`、`screen-longpress-hold.png`、`screen-longpress-commit-q.png`。最终隔离包 `work/tplus-build3/ComebackGooglePinyinInput-arm64-v8a-2.2.4.5.apk`（SHA-256 `7d386399650cd118ce2fb44808cc95c7eca139ff325fbe7791c2c1abb4b1e46a`）已安装到模拟器并确认 T+ 键盘正常显示，截图 `work/tplus-build3/screen-final-plain.png`。

真机（Pixel 10 Pro，Android 17 / SDK 37，隔离包 `com.google.android.inputmethod.pinyin.floatingtest`，测试应用 `com.google.android.inputmethod.pinyin.floatingcardfixture`）：

- 首次引导四种布局中 T+ 显示并可选；选中后 T+ 正常显示，键宽与分号状态符合审查修复。
- 全拼 `nihao` 输出「不好 / 你好」候选并提交「你好」。
- 六套双拼逐套停用隔离输入法、写入方案偏好后重新启用并启动测试页，确认实际加载目标方案：
  - 小鹤 `nihc`：`bu hv`，候选「不会 / 不好 / 你好 / 你会 / 不高 / 不回」。
  - 自然码 `nihk`：`bu hk`，候选「不好 / 你好 / 不敢 / 不高 / 不干 / 不含」。
  - 智能 ABC `nihk`：`bu hk`，候选同上。
  - 加加 `nihd`：`bu hd`，候选「不好 / 你好 / 不敢 / 不高 / 不干 / 不含」；另用原生 QWERTY 加加输入 `nihd` 对照首候选为「你好」。
  - 微软 `m;`：候选「明 / 名 / 命 / 鸣 / 铭 / 冥」，提交「明」。
  - 紫光 `m;`：候选同微软，提交「明」；`nihq` 输出 `bu hq` 与「不好 / 你好 / 不高 / 不跟 / 不搞 / 你很」并提交「你好」。
- EN 键切换到英文 QWERTY 并返回中文 T+；Shift 大写后输入候选并提交大写字母 `T`；长按 `QW` 选定小写 `q` 提交普通字符，长按 `CV` 提交感叹号。
- 测试中发现直接 `am force-stop` 活动输入法后写偏好会出现方案延迟一拍的测试脚本现象；改为先停测试页、禁用隔离输入法、写偏好后再启用，不属于产品缺陷。
- 真机截图保存在 `work/tplus-device/`，包括 `03-nihao.png`、`21-schemes-montage.png`、`23-ziguang-nihq.png`、`25-en-switch.png`、`27-longpress-q.png`、`31-longpress-punct.png`、`33-shift-ty-commit.png`。
- 收尾已恢复默认输入法 `com.google.android.inputmethod.pinyin.compat/com.google.android.inputmethod.pinyin.PinyinIME`，卸载隔离包与测试应用；未覆盖或改动正式包数据。

## 2026-12-26 使用反馈调整

Issue #18 报告者确认双拼布局可用后提出三点细节：L、M 键上的辅助符号影响居中；M 键逗号位置偏低；双键模式下数字和特殊符号只能长按输入，不能上划输入。维护者要求处理并在真机验收后提交成果。实施中发现 M 键逗号此前沿用参考布局的 ASCII `,`，中文模式下统一改为中文逗号 `，`。

- `patches/res/xml/softkeys_input_zh_cn_pinyin_tplus.xml`：L、M 常规与大写键的主标签和内容描述去掉 `-`、`'`，由原生 `AutoCenteredLabelView` 居中。L 右滑 `-` 移除；M 右滑 `'` 保留并继续以 `APOSTROPHE`/`DECODE` 提供微软、紫光双拼分音分隔符。
- 新增 `patches/res/layout/` 下 M 键专用布局（`softkey_9key_tplus_m.xml`），仅对 `label_sup` 设置中文逗号专用显示参数；共享 `softkey_9key.xml` 不变。M 键角标、长按列表和上划提交统一使用中文逗号 `，`。
- M 键 `label_sup` 保持与其他角标一致的 `9dip` 字号，不覆盖 `textSize`、不加水平偏移，仅保留 `translationY="-2.0dip"`；试验性放大到 `19.0dip` 后用户反馈过大，已回退。保持原字号后，全角中文逗号墨迹底部略高于底排 `ZX`、`CV`、`BN`、`M` 四个角标基线约 2 像素，视觉重心与相邻符号协调，右边距基本一致。
- 两个双字母模板与 L、M 独立软键均新增 `SLIDE_UP`，使用 `PLAIN_TEXT` + `COMMIT` 提交各自右上角内容：`1`–`9`、`0`、`@`、`！`、`？`、`，`。长按弹窗保留。
- 门禁 `scripts/verify_tplus_layout.py` 补齐模板五类动作字段、长按意图与弹窗、左右滑与上划参数、M 布局偏移范围、M 分音右滑、中文逗号、键位映射状态集合及 `--require-public` 最终公开资源检查；`.github/workflows/build-release.yml` 调用最终解码树校验时传入 `--require-public`。
- 四路独立只读审查发现 M 键右滑分音入口不能随显示符号删除，已恢复；其余建议已纳入门禁或说明，更新后再次由审查路线确认通过。

## 2026-12-26 真机验证

- 隔离包：`work/tplus-feedback-final/ComebackGooglePinyinInput-arm64-v8a-2.2.4.5.apk`，SHA-256 `75776f9363511d9378df735eb0d62c3f4e53e124aa689c106c2b229a2170c148`，包名 `com.google.android.inputmethod.pinyin.floatingtest`，versionName `2.2.4.5`、versionCode `4520438`，targetSdk 37，debuggable 隔离审计签名 `CN=Settings Transfer Isolated Audit`，16 KiB 对齐与 v1/v2/v3 验签通过。
- 静态门禁：`verify_tplus_layout.py` 在补丁后解码树与最终解码树（`--require-public`）通过；`verify_stable_resource_ids.py` 验证 6,633 个旧公开 ID；`verify_generated_sources.py`、`verify_paired_punctuation.py`、`verify_simplified_traditional_header_toggle.py`、`verify_universal_keyboard_header.py`、`verify_native_contracts.py`、`verify_target37.py`、`test_provider_observer_compat.py`、`test_tplus_key_mapping.py`、`verify_comment_language.py`、`verify_chinese_copywriting.py` 通过。
- 真机 Pixel 10 Pro（Android 17 / SDK 37，测试页 `com.google.android.inputmethod.pinyin.floatingcardfixture`）：测试滑动前关闭 `enable_gesture_input` 与 `enable_scrub_move`。确认 L、M 居中与 M 中文逗号上移；14 键上划依次提交 `1234567890@！？，`；长按 `QW` 弹出 `1 q w Q W`，长按 `M` 弹出 `M`、`，`、`m`；`BN` 右滑 `n` 与 `UI` 右滑 `i` 组成 `ni` 并显示候选「你 / 尼 / 泥 / 拟 / 腻 / 逆」；`M` 右滑继续输出分音分隔符 `'`；Shift 后上划 `QW` 提交 `1` 并清除 Shift；微软、紫光方案 `m;` 首候选仍为「明」。
- 截图：`work/tplus-feedback/final/01-keyboard-cn-comma.png`、`02-crop-LM-centered-comma.png`、`03-swipe-up-all-keys.png`、`04-swipe-up-text-crop.png`、`05-longpress-QW.png`、`06-slide-right-ni.png`、`07-shift-on.png`、`08-shift-swipe-up.png`、`09-M-slide-right-separator.png`、`10-longpress-M-cn-comma.png`、`11-ziguang-m-semicolon.png`、`12-ms-m-semicolon.png`。
- 第二次显示复核（同日）：先试 `19.0dip` 放大，用户反馈过大；回退 `9dip` 原字号后依次调整 `translationY` 为 `-4.0dip`、`-1.0dip`、最终 `-2.0dip`。真机 1080×2410、420dpi 下开启按键边框偏好 `enable_key_border=true`、关闭 `enable_gesture_input` 与 `enable_scrub_move`：底排角标 `@` 底部到 `2010`、`！`/`？` 底部到 `2007`、最终 `，` 包围盒 `(878,1996)-(883,2005)` 为 `6×10` 像素，底部略高于基线约 2 像素且右边距与 `？` 接近，键盘圆角键边框正常显示。复核截图保存在 `work/tplus-feedback/final/retest-11-optical-bordered.png`、`retest-11-optical-bordered-m-zoom.png`；此前同版本字号的带边框上划与长按弹窗在 `retest-08-bordered-field-crop.png`、`retest-09-bordered-longpress-m-crop.png` 复核。
- 收尾已恢复默认输入法 `com.google.android.inputmethod.pinyin.compat/com.google.android.inputmethod.pinyin.PinyinIME`，卸载隔离包与测试页，未覆盖正式包或改动用户数据。

## 边界与后续

- 已在本机 AOSP Android 37 模拟器与 Pixel 10 Pro Android 17 真机验证，未在真实 HyperOS 4 / 小米 17 设备或真实 16 KiB ARM64 硬件验收；正式包名体验构建、正式发布、标签与 Release 均未操作，需用户授权。
- 本分支尚未合入 `master`。已知体验差异：候选排序沿用原生解码，未移植参考仓库的跨键滑行纠错排序，`nihao` 首候选可能为「不好」而「你好」排在后面；如需调整应单独评估。
- 参考仓库作者联系不上，未取得额外协助；本实现不依赖其代码。
- 提交信息按项目规矩引用 `#18`，不使用 `Fixes`；Issue 回复仍只由仓库主本人发布。
