# 键盘模式命名规范（2026-12-26）

## 决策

2026-12-26 用户决定统一中文软键盘模式命名：

- `9 键`，可称 `九宫格`
- `14 键`
- `26 键`，可称 `全键盘`

对外界面统一显示为 `9 键（九宫格）`、`14 键`、`26 键（全键盘）`（繁体：`9 鍵（九宮格）`、`14 鍵`、`26 鍵（全鍵盤）`），英文界面为 `Pinyin 9-key (grid)`、`Pinyin 14-key`、`Pinyin 26-key (full keyboard)`。此前面向用户的「双拼布局」名称停用；`TPlus` / `tplus` 继续作为内部代号、资源前缀和脚本名，不改变资源 ID、包名与门禁路径。

## 实现

- `patches/res/values/tplus.xml`、`values-zh/tplus.xml`、`values-zh-rTW/tplus.xml`、`values-zh-rHK/tplus.xml` 将 `pinyin_tplus_ime_label` 改为 14 键标签。
- `scripts/apply_patches.py` 在解码资源覆盖阶段改写既有 `pinyin_9key_ime_label` 与 `pinyin_qwerty_ime_label` 的英文、简体、台湾繁体、香港繁体四个配置，不新增重复资源，原公开资源 ID 不变。
- `scripts/verify_tplus_layout.py` 同时校验三种模式在四种语言配置中的标签，并禁止标签退回旧写法。

## 验证

- 从原始 APK 完成隔离构建：`work/naming-build/ComebackGooglePinyinInput-arm64-v8a-2.2.4.5.apk`，SHA-256 `b2eda200559110b918333cad7281a8e98d37ac26431aef43e3b1cb897fb8664e`；最终解码树 `work/naming-check/` 中四种语言配置的标签与上述规范一致。
- `verify_tplus_layout.py` 在构建过程解码树与最终解码树（`--require-public`）通过；`verify_stable_resource_ids.py` 验证 6,633 个旧公开资源 ID；`verify_generated_sources.py`、`verify_comment_language.py`、`verify_chinese_copywriting.py`、`verify_clipboard_safety.py` 通过。
- 命名变更只改 IME 模式标签资源，不改键盘布局、键位、输入逻辑或设置项；标签显示沿用原生 IME 选择入口。
