# 双拼布局

## 需求与授权

- Issue #18 的报告者确认 `2.2.4.4` 可用后，请求新增十四键 / 触宝 T+ 双字母键盘，并明确不需要笔画输入。用户本轮授权新增独立布局，并要求覆盖现有六套双拼方案：小鹤、自然码、微软、智能 ABC、加加、紫光。
- 2026-12-25 用户确定功能正式命名为「双拼布局」，用户可见标签使用「双拼布局 / 雙拼佈局 / Double Pinyin layout」；`TPlus` / `tplus` 保留为内部实现代号、资源名前缀与脚本名，不改变既有资源 ID、门禁路径和包名。
- 参考仓库只用于核对公开布局与接线方式；参考仓库 `NOTICE` 排除 `patches/`，其源码未复制。本次按公开的 York University 2013 研究 Figure 4 键位与现有 Google T9 解码接口独立实现，没有移植参考仓库的预测纠错排序。
- 新布局作为 `framework_chinese_soft` 的第五种中文键盘接入，未改变原生输入、学习权重、词典格式、主题与候选排序，也未加入笔画布局。

## 实现

- 资源：`patches/res/xml/ime_zh_cn_pinyin_tplus.xml`、`keyboard_zh_cn_pinyin_tplus.xml`、`keymapping_body_zh_cn_pinyin_tplus.xml`、`processors_zh_cn_pinyin_tplus.xml`、`softkeys_input_zh_cn_pinyin_tplus.xml`，布局 `keyboard_tplus_input_area.xml`、`keyboard_tplus_body_inner.xml`、`keyboard_tplus_chinese_body.xml`，以及四份 `values*/tplus.xml`（英文与简繁中文标签）。
- `patches/res/xml/softkeys_input_zh_cn_pinyin_tplus.xml` 为每个双字母键绑定两个小写 DECODE 字母和大写状态字母，并保留数字、符号长按与滑行辅助；长按菜单中的字母使用 COMMIT 事件。微软与紫光方案在 `SHUANGPIN_MS_ZIGUANG` 状态下由 Shift 位置显示并输入分号，复用现有 `pinyin_scheme` 偏好与六套原生双拼词典，不新增设置项。
- `patches/java/com/google/android/inputmethod/pinyin/TPlusKeyMapping.java` 为真源，记录双字母键到 `a`–`z` 的映射；`scripts/generate_tplus_mapping_smali.py` 生成 `patches/smali/TPlusKeyMapping.smali`，并纳入 `verify_generated_sources.py` 与 CI 生成物同步检查。
- `patches/smali/TPlusDecodeProcessor.smali` 继承 `HmmPinyinT9DecodeProcessor`，在按键为 DECODE 且码点在字母范围时展开双字母键并交给父类；其他事件原样回退到父类。`scripts/apply_patches.py` 将 T+ 定义加入 `framework_chinese_soft.xml`，复制 `TPlus*.smali`，并把 `bdy.smali` 的手势布局发布循环改为按 `Character.charCount` 遍历每个码点。
- 门禁：新增 `scripts/verify_tplus_layout.py`、`scripts/test_tplus_key_mapping.py` 与宿主测试 `scripts/testapps/tplus/TPlusKeyMappingHostTest.java`；更新 `verify_simplified_traditional_header_toggle.py`（`CHINESE_KEYBOARDS`）与 `verify_paired_punctuation.py`（处理器清单），CI 门禁数组加入对应条目。
- 新增资源沿用既有补丁资源做法，通过符号引用使用并在最终解码树检查实际分配结果；`verify_tplus_layout.py` 在 `public.xml` 存在时核对 T+ ID、字符串与布局/XML 条目，`verify_stable_resource_ids.py` 继续验证全部 6,633 个旧公开资源 ID 保持不变。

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

## 边界与后续

- 已在本机 AOSP Android 37 模拟器与 Pixel 10 Pro Android 17 真机验证，未在真实 HyperOS 4 / 小米 17 设备或真实 16 KiB ARM64 硬件验收；正式包名体验构建、正式发布、标签与 Release 均未操作，需用户授权。
- 本分支尚未合入 `master`。已知体验差异：候选排序沿用原生解码，未移植参考仓库的跨键滑行纠错排序，`nihao` 首候选可能为「不好」而「你好」排在后面；如需调整应单独评估。
- 参考仓库作者联系不上，未取得额外协助；本实现不依赖其代码。
- 提交信息按项目规矩引用 `#18`，不使用 `Fixes`；Issue 回复仍只由仓库主本人发布。
