# QPR2 RELRO 实验分支

基线 `2e6b6bf8`，分支 `experiment/qpr2-relro`。依据 [QPR2 复核记录](../research/android17-qpr2-relro.md) 实施最小变更。实验隔离包与正式版本分开，硬件和模拟器验收前不合并。

## 已验证

- 改写器仅将 `PT_GNU_RELRO.p_memsz` 扩展至已插入的零填充末端，保留 `p_filesz`、现有布局、输入哈希和引用改写计数。对照 GitHub 2.2.3 正式包，四库各变动 1 字节，拼音数据和 AndroidX 完全相同。
- 成品审计保留原有保护区及同余检查，单列 QPR2 的节头等价与对齐判定。仓库对已知六库缺失 RELRO、跨 LOAD 和保护区覆盖 `.data` 或 `.bss` 另行报错。QPR2 的未找到容器分支本身会跳过检查。
- `python scripts/test_elf_relro.py` 用原始 APK 验证四库改写，恢复旧长度后必须精确匹配 2.2.3 的原生库哈希。另测 AndroidX 等价节布局、异常程序头和 APK 审计退出码。旧实现复现四项失败，实验版通过。正式包实测六库中四项失败，实验包六项通过。
- 隔离包 `com.google.android.inputmethod.pinyin.floatingtest`，目标 API 37，版本名 `2.2.3-relro-test`。已通过签名、对齐、成品解码、原生契约、设置运行时、目标 API 37、词典安全及 Rime 协议检查。构建参数只用于隔离测试，未修改版本文件。

## 待验收

4 KiB 页下新增六个只读页。按 [原生回归基线](../research/native-regression-baseline.md) 优先检查首次加载、拼音、英文、手写、隔离词典学习及重启持久化、设置与输入法切换。单独记录日常路径实际加载的库，显式探针仅用于隔离测试。另在实际 16384 字节页的模拟器核对转译、兼容模式、六库加载、上屏及重启。未覆盖的环境不记通过。
