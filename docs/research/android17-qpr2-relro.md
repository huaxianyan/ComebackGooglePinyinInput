# Android 17 QPR2 的 RELRO 判定与原生库复核

2026-12-23，基线 `260287f2`。本次补齐 [原生库长期兼容性研究](native-longevity.md) 中缺失的 `libelfpolicy` 判定。结果来自主机上运行的 AOSP 检查函数，未连接设备、安装应用或修改 APK。未更改构建、审计脚本及运行时。

## 结论

2.2.3 正式包的六个库全部通过 QPR2 的 LOAD 检查。四个经过历史布局改写的库触发 RELRO 标志 `0x100`。拼音数据包、AndroidX 图形库通过。现有仓库审计仍是六项通过。两套检查回答的问题不同，建议保留各自结果。

- 仓库检查 RELRO 尾部取整后是否覆盖可写分配节等布局问题，能检出历史上导致构造函数崩溃的冲突。
- QPR2 还要求边界符合特定条件。填充区已经避开可写数据，系统仍可能报告末端未对齐。
- 一个库出现扫描标志，不直接说明其已加载、弹窗已显示或输入法已崩溃。4 KiB 调试安装与 16 KiB 系统的扫描入口不同，见 [系统扫描和警告](native-longevity.md)。

## 源码与复核方法

1. [NativeLibraryHelper 的 checkElfAlignment](https://android.googlesource.com/platform/frameworks/base/+/008444ab4b0b846a884dcbe6de97d8d5cd4e7451/core/jni/com_android_internal_content_NativeLibraryHelper.cpp#655) 对 ELF64 依次解析程序头和节表，用 16384 调用两项检查。LOAD 失败对应 `1 << 2`，RELRO 失败对应 `1 << 8`。下表只列这两位，不包含 ZIP、清单、用户设置等其他状态。
2. 实现在 [system/memory/libmeminfo 的 elf_policy.cpp](https://android.googlesource.com/platform/system/memory/libmeminfo/+/a85a14143e74386879065c31154c69dcc343f54c/libelfutils/libelfpolicy/elf_policy.cpp)，源文件 SHA-256 为 `52f5f38beb259e1f7dbfb661a4a73f03cd75497bb7e448a703db9f66bbca4e9f`。用 MSVC 14.16 以 C++17 编译原判定函数。临时主机适配层只提供 ELF64 类型、文件读取、头表访问及 [最小 LOAD 对齐计算](https://android.googlesource.com/platform/system/memory/libmeminfo/+/a85a14143e74386879065c31154c69dcc343f54c/libelfutils/elf-file.cpp#140)。没有编译 Android 包管理器或原始文件解析器。
3. 从 APK 按 ABI 取出 `.so`，核对 AArch64、小端 ELF64、程序头项 56 字节、节头项 64 字节。按 `e_phoff` 和 `e_shoff` 读取完整原始头表，保留全部节。独立使用 pyelftools 计算同一批样本的包含节、段边界和标志，11 项与 C++ 结果逐一相同。正式包另运行 `python scripts/audit_elf_page_size.py APK`，其中 `APK` 代表下载的成品路径。
4. 样本 SHA-256：仓库原版 4.5.2 为 `980fd0f4695f683648e6f7ab9a15a24732e8957b5b14b25d49af931176574bd7`， [2.2.3 正式包](https://github.com/huaxianyan/ComebackGooglePinyinInput/releases/tag/v2.2.3) 为 `a27af40af88ecd1c2d8617b09f68176639a20c284f8d44ff1258ce47b08065a4`。

## 逐库结果

节数依次为 RELRO 和对应 LOAD 完整包含的节数。末端地址均按 `p_vaddr + p_memsz` 计算，采用十六进制，区间不含末端。原版未包含 AndroidX。

| 库 | 原版标志 | 正式包标志 | 正式包节数 | RELRO 末端 | LOAD 末端 |
|---|---:|---:|---:|---:|---:|
| `libhmm_gesture_hwr_zh.so` | 0x104 | 0x100 | 7 / 9 | 0x69a000 | 0x6aa048 |
| `liben_data_bundle.so` | 0x100 | 0x100 | 4 / 6 | 0x12000 | 0x14008 |
| `libgnustl_shared.so` | 0x100 | 0x100 | 5 / 7 | 0x11b000 | 0x130f88 |
| `libhwrword.so` | 0x100 | 0x100 | 5 / 7 | 0x253000 | 0x25aa18 |
| `libpinyin_data_bundle.so` | 0 | 0 | 4 / 6 | 0x9ac000 | 0x9ac008 |
| `libandroidx.graphics.path.so` | 无 | 0 | 4 / 4 | 0x6000 | 0x5fd0 |

四项失败的原始诊断相同：

> RELRO is not a suffix and its end is not at least PAGE-aligned (0x4000).

### 如何复核判定顺序

- `VerifyLoadSegmentsAlignment` 在本批 ELF64 中只比较最小 `PT_LOAD.p_align` 与页大小。文件偏移和虚拟地址同余由仓库另查。
- `RelroLoadSegment` 将 LOAD 按虚拟地址排序，用当前 LOAD 起点和下一 LOAD 起点定位 RELRO，最后一个上界为 `UINT64_MAX`。不能简单要求 RELRO 末端小于等于当前 LOAD 末端。零长 RELRO 或对应零长 LOAD 判失败。找不到对应 LOAD 的分支会给出提示并返回通过，本批没有触发此分支。
- `RelroIsEntireLoadSegment` 分别收集完全落在两个区间内的节，按地址排序后逐个比较完整节头。两组相同就通过，不要求两个末端相等。AndroidX 的 RELRO 比 LOAD 多 `0x30` 字节，四个节头仍完全一致。单纯套用文档中的末端等式会误报。
- 否则，起点须页对齐或等于 LOAD 起点，末端须页对齐或等于 LOAD 末端。所有样本的起点都与对应 LOAD 相等。五个旧库的 LOAD 都额外包含 `.data` 和 `.bss`，只有拼音数据包的末端已按 16 KiB 对齐。

原版 HMM 的 LOAD 标志已在历史适配中消失。旧库的 RELRO 标志仍在，因为当时移动的是可写数据，保留了原 RELRO 长度。原版与正式包的标志差异无法单独衡量实际运行改善。

## 仅在内存中验证的候选方案

在已改写的 2.2.3 库上，逐项检查从 RELRO 原末端到下一个 16 KiB 边界的半开区间。四个区间都在对应可写 LOAD 的文件映射内，字节全零，没有非空 `SHF_ALLOC` 节相交。遍历 `.rela.dyn` 和 `.rela.plt`，没有 `r_offset` 落入这些区间。上界都恰好是 `.data` 起点。

| 库 | 文件偏移起点 | 原虚拟末端 → 候选虚拟末端 | 新增只读范围（4 KiB 页） |
|---|---:|---|---:|
| HMM | 0x69a000 | 0x69a000 → 0x69c000 | 2 页 |
| 英文数据 | 0x2000 | 0x12000 → 0x14000 | 2 页 |
| GNU STL | 0x10b000 | 0x11b000 → 0x11c000 | 1 页 |
| 独立手写 | 0x243000 | 0x253000 → 0x254000 | 1 页 |

仅在内存中的程序头副本上，保持起点、文件大小和 LOAD 不变，将四个 `PT_GNU_RELRO.p_memsz` 的末端扩至表中边界。重新调用相同 AOSP 函数，四库两项标志均为零。没有将副本写回文件，也未生成修改版安装包。此推演只适用于已核对填充区的四个成品库，不能套用原始 APK。

[QPR2 bionic 的常规保护路径](https://android.googlesource.com/platform/bionic/+/1e1721d77f0129d8c097bc7a745c65cece499ae1/linker/linker_phdr.cpp#1386) 向下取整起点、向上取整末端，随后设置只读权限。四项候选末端仍小于各自 LOAD 末端。在该路径的 16 KiB 页上，保护区间与现状一致。在 4 KiB 页上，合计多保护 6 页，即 24 KiB 虚拟地址范围，不是新增 24 KiB 内存分配。静态检查没有覆盖运行时计算地址的写入，也未验证不同系统加载器对程序头的处理。

## 后续决策

现阶段不调整发布行为。若另行批准实验，先在隔离包做单库对照，保持其他库字节不变。保留原始哈希约束、可写节检查、保护范围不缩小、ZIP 和 LOAD 检查。单独报告 QPR2 结果，避免把旧脚本通过当作系统判定通过。

设备验收优先检查 4 KiB 新增只读页：冷启动、构造函数、首次输入、英文联想、手写识别、词典持久化、重启与持续切换。再用 16 KiB 模拟器核对兼容标志、库加载和实际功能，记录 ARM 转译情况。原生 ARM64 大页硬件沿用既有边界。功能与数据判据见 [原生回归基线](native-regression-baseline.md)。
