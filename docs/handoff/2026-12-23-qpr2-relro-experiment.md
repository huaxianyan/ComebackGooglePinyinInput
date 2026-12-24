# QPR2 RELRO 实验分支

基线 `2e6b6bf8`，实验分支 `experiment/qpr2-relro` 已按授权合并至 `master`（合并提交 `594e0071`），本地与远程分支均已删除。依据 [QPR2 复核记录](../research/android17-qpr2-relro.md) 实施最小变更。实验隔离包与正式版本分开。

## 已验证

- 改写器将 `PT_GNU_RELRO.p_memsz` 扩展至已插入的零填充末端，保留 `p_filesz`、现有布局、输入哈希和引用改写计数。对照 GitHub 2.2.3 正式包，四库各变动 1 字节，拼音数据和 AndroidX 完全相同。
- HMM 库在 16 KiB 页下还需完成后 RELRO 前缀移位：原版第二个 `PT_LOAD`（`vaddr=0x6777f0`，`memsz=0x32858`）与前一个可执行 `PT_LOAD` 末端 `0x675964` 落在同一个 16 KiB 页内，bionic 的 `ElfReader::FixMinAlignFor16KiB()` 会拒绝加载。改写器将该库 `[0x6777f0, 0x69a000)` 的 RELRO 前缀整体上移 `0x1000`，`.data` 保持 `0x69c000`，同步调整程序头、节头、符号、重定位、动态指针项和 ADRP 引用；文件总大小不变，输入/输出哈希与 `(5497, 330, 14798, 2781, 3)` 计数精确断言。
- HMM 改写输出哈希为 `e3660acfb565fcebbd1067ea69f6a8a2d8f961a8dcd891060a8cc0dbcbfac146`。`python scripts/test_elf_relro.py` 的 4 项测试通过，覆盖原始 APK 四库改写、恢复旧长度后精确匹配 2.2.3 原生库哈希、AndroidX 等价节布局、异常程序头、程序对齐过滤、标准与 Android 打包重定位标签和审计退出码。
- 静态审计新增 `qpr2_min_alignment_errors()`，按 `ElfReader::CheckProgramHeaderAlignment()` 与 `ElfReader::FixMinAlignFor16KiB()` 核对程序对齐、RELRO 末端对齐和 16 KiB 页下 `PT_LOAD` 页重叠，输出 `QPR2_LOAD_OK` 并纳入 `ELF_16K_READY`。`packed_relocation_errors()` 对未覆盖的 `DT_RELR` 与 `DT_ANDROID_REL*` 打包重定位 fail-closed，输出 `DT_RELR_OK` 并纳入 `ELF_16K_READY`。旧 16 KiB 实验包因 HMM 页重叠审计失败；新标准隔离包审计为 `SUMMARY libraries=6 failures=0`，六库 `QPR2_LOAD_OK=True`、`DT_RELR_OK=True`。
- 隔离包 `com.google.android.inputmethod.pinyin.floatingtest`，目标 API 37，版本名 `2.2.3-relro-test`。已通过签名、对齐、成品解码、原生契约、设置运行时、目标 API 37、词典安全及 Rime 协议检查。构建参数只用于隔离测试，未修改版本文件。

## 4 KiB 真机验收

在 Pixel 10 Pro（API 37，4096 字节页）上测试提交 `7eb9d1c2` 的隔离包，SHA-256 为 `d4f0fdba7cc67a0736306233ea63c6c2759d91017826d8c7850df471fef9da32`。包管理器报告 `pageSizeCompat=0`。同签名测试应用显式加载六库成功，设置页冷启动获得焦点。普通手写路径在输入法进程中观察到 HMM 和中英文数据包，未见独立手写库或 GNU STL 映射。

- 全键拼音、英文逐键、小窗手写、展开手写均正常上屏，进程重启后手写正常。首轮手写切换后一次拼音结果未命中预期词。第二轮全新安装、输入法进程重启、手写切回全键并重新聚焦空输入框后均命中预期词。保留同一输入框连续切换时的上下文差异待复核。
- 合成备份导入中英文各一项。跨进程读回原生权重分别为 7 和 3，输入后再次读回不变。第一轮中文学习词权重为 4，英文学习文件从不存在到 294 字节，重启后仍为 294 字节。第二轮全新安装实际输入三次后中文学习词权重为 3。英文文件大小只记录落盘情况。
- 两轮均已恢复默认输入法并卸载本轮测试包和测试应用，复查无项目测试应用残留。未覆盖正式包或访问其词典。

## 16 KiB 模拟器验收

旧 16 KiB 隔离包在 Android 17 QPR2 模拟器上仅剩 `libhmm_gesture_hwr_zh.so` 被 bionic 拒绝，报错为 `program alignment (4096) cannot be smaller than system page size (16384)`；其余五库加载成功。只读诊断中临时启用 `bionic.linker.16kb.app_compat.enabled=true` 可使六库加载并启动设置页，随后已恢复 `false`。确认根因是 HMM 第二个可执行 `PT_LOAD` 与可写 `PT_LOAD` 在 16 KiB 页重叠后，完成上述 RELRO 前缀移位并用标准构建链重建隔离包。

新包位于 `work/qpr2-lab/audit-shift-standard.apk`，SHA-256 为 `bb9ea350d651975fb4e3c94a1d62ade92b2a1b41644e07a957bea950a80d4343`，包管理器报告 `versionName=2.2.3-relro-test`、`versionCode=4520436`、`targetSdk=37`、`primaryCpuAbi=arm64-v8a`、`DEBUGGABLE`、`pageSizeCompat=0`，系统属性 `bionic.linker.16kb.app_compat.enabled=false`。运行环境为 AVD `Relro`（Android Emulator 37.3.10，API 37.2 Google APIs 16 KiB x86_64 镜像修订版 8，端口 5562，WHPX 加速与 SwiftShader 图形）；guest 报告 `getconf PAGESIZE=16384`、`ro.boot.hardware.cpu.pagesize=16384`、`ro.product.cpu.abi=x86_64`、`ro.product.cpu.abilist=x86_64,arm64-v8a`、`ro.dalvik.vm.native.bridge=libndk_translation.so`。本结果属于 x86_64 上的 ARM64 转译执行，并非原生 AArch64 硬件执行。

- 探针在 16384 字节页下显式加载六库全部成功，设置页冷启动获得焦点且未崩溃。
- 首次安装进入布局选择页并选中全键拼音，随后测试页输入 `nihao` 并选择「你好」，`RelroStage` 记录 `zh length=2 zh=true en=false hw=false han=true`。英文逐键输入 `hello` 后记录 `en length=5 zh=false en=true hw=false han=false`，`personal/Personal.en.dict` 为 294 字节。
- 手写小窗绘制「一」并上屏，记录 `hw length=1 zh=false en=false hw=true han=true`；切换展开手写后再绘制「一」同样通过。重启输入法进程后，全键拼音 `nihao` 选择「你好」再次通过，重启后手写半屏再次通过；默认输入法已切换回系统 LatinIME 前无异常。
- 合成备份导入中英文各一项，分别带权重 7 和 3。首轮探针返回 `imported=2`、`zhRaw=7`、`zhTotal=1`、`zhWeight=7`、`enRaw=3`、`enTotal=1`；另一进程重新读取得到相同权重，两个原生词典文件分别为 `user_dict_3_3` 4984 字节和 `user_dict_3_3_english` 4864 字节，`personal/Personal.en.dict` 保持 294 字节。
- 验收结束后模拟器恢复默认输入法为 `com.google.android.inputmethod.latin/com.android.inputmethod.latin.LatinIME`，卸载 `com.google.android.inputmethod.pinyin.floatingtest` 与 `com.google.android.inputmethod.pinyin.floatingcardfixture`，关闭模拟器并清理 `work/qpr2-lab/local/avd` 运行数据。正式包、正式签名和 `version.properties` 未改动。

## 边界与后续

本轮未覆盖完整手势轨迹、九键、笔画、Rime 同步、长时间连续运行和真正的 16 KiB ARM64 硬件；这些路径保持原结论。实验分支已按授权合并至 `master` 并删除，下一版发布另行授权。
