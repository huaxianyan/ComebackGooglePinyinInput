# 原生库长期兼容性与失效范围

2026-12-23。研究基线为 `82eb3b91`，二进制样本为 [v2.2.3 正式 APK](https://github.com/huaxianyan/ComebackGooglePinyinInput/releases/tag/v2.2.3)（提交 `b4f8eb60`，版本码 `4520436`）。本次只读分析成品，不修改运行时、构建或验收规则。

## 结论与优先级

1. **优先跟踪 Android 17 QPR2 的 RELRO 判定。** 正式包六个库都通过仓库审计。四个旧库未满足 Android 官方列出的程序头条件。[QPR2 原判定函数复核](android17-qpr2-relro.md) 确认四库触发 RELRO 标志，AndroidX 因包含节相同而通过。扫描结果与实际加载应分别记录。
2. **核心依赖集中在 HMM 合并库和拼音数据包。** GNU STL 只在独立手写库的直接依赖中出现。若手写异常，先核实实际加载的库，再决定影响范围。直接删掉看似冗余的库或替换 C++ 运行时都有风险。
3. **没有查到使这套引擎整体失效的明确系统版本。** 已知边界是 ARM64、系统库接口、页布局和运行时行为。当前原生 4 KiB 仍有实测依据。原生 ARM64 16 KiB 待有设备再验。更大页的静态推演表明现有改写不能原样沿用。
4. **保护用户数据与维持引擎运行分开处理。** 即使能加载原生库，词典仍可能只读到部分条目。读回异常时，应先保住现有备份，再判断是数据、JNI、桥接还是界面统计问题。

## 样本与证据

- 发布资产 SHA-256：`a27af40af88ecd1c2d8617b09f68176639a20c284f8d44ff1258ce47b08065a4`，与 GitHub 资产摘要一致。Build Tools 36.0.0 的 `apksigner verify --verbose` 验证通过。最低 API 23，目标 API 37，非 Debug，仅 `arm64-v8a`。
- APK 中六个库均用 DEFLATE 压缩，清单 `extractNativeLibs=true`。从本地 2.2.1 样本逐项读取同名库，与 2.2.3 六项逐字节相同。原始 APK 与 2.2.3 相比，拼音数据包字节不变，其余四个旧库按 [历史改写记录](native-16kb-compatibility.md) 变化。五个库逐库比较 `DT_NEEDED`、动态导入名及可见导出名集合，均未变化。名称一致只覆盖接口的一部分。
- 对 2.2.3 运行 `audit_elf_page_size.py`，并对解码目录运行 `verify_native_contracts.py` 和 `verify_target37.py`，均通过。第二项只检查 `aon` 字段和候选软键结构。第三项检查平台接入与打包约束。它们均不执行原生输入引擎。
- [历史 16 KiB 记录](native-16kb-compatibility.md) 对应 2.1.5 隔离包、API 36、16384 字节内核页、x86_64 加 ARM 转译、`pageSizeCompat=0`。覆盖六库加载、中文九键上屏、进程重启和设置启动。[Android 17 调查](android-17-api-37-investigation.md) 记录了 4 KiB 实机安装目录加载。[本轮前序验收](../handoff/2026-12-23-repository-review.md) 记录了隔离包退格、主题与悬浮测试。本次未操作设备，未执行故障注入。

## 16 KiB 的三种判据

### 1. 仓库审计与官方程序头条件

[Android 官方页大小指南](https://developer.android.com/guide/practices/page-sizes) 列出三个满足其一即可的 RELRO 条件：无 `PT_GNU_RELRO`、其末端按 16 KiB 对齐，或它与所在 `PT_LOAD` 同时结束。末端用 `p_vaddr + p_memsz`，不能用文件大小。仓库的 `audit_relro_layout` 检查保护区向上取整后是否覆盖 `SHF_ALLOC | SHF_WRITE` 节，并检查 `.data.rel.ro` 覆盖范围。旧库改写保留了 RELRO 原长度，在其后插入填充，两个判据由此产生差异。

下表是正式 APK 实测。地址为 ELF 相对虚拟地址，均用十六进制。LOAD 指包含 RELRO 起点的可写段。末列只比较官方文档所列的边界条件。

| 库 | 最小 LOAD 对齐 | RELRO 末端 | LOAD 末端 | 后续首个可写节起点 | 文档判据 |
|---|---:|---:|---:|---:|---|
| `libhmm_gesture_hwr_zh.so` | 4000 | 69a000 | 6aa048 | 69c000 | 未满足 |
| `libpinyin_data_bundle.so` | 10000 | 9ac000 | 9ac008 | 9ac000 | 对齐 |
| `liben_data_bundle.so` | 10000 | 12000 | 14008 | 14000 | 未满足 |
| `libgnustl_shared.so` | 10000 | 11b000 | 130f88 | 11c000 | 未满足 |
| `libhwrword.so` | 10000 | 253000 | 25aa18 | 254000 | 未满足 |
| `libandroidx.graphics.path.so` | 4000 | 6000 | 5fd0 | 9fd0 | 尾部填充特例 |

以 HMM 为例，`0x69a000` 到 `0x69c000` 之间是填充。16 KiB 向上取整刚好停在 `.data` 开始处，仓库通过。程序头仍显示该可写段延伸到 `0x6aa048`，且 RELRO 末端除以 `0x4000` 余 `0x2000`，文档的两条末端条件都不成立。

AndroidX 的 RELRO 比对应 LOAD 多 `0x30` 字节，后续 `.bss` 在另一个 LOAD，超过取整后的 `0x8000`。按严格等式也不命中，但同段已经没有后续可写数据。QPR2 以完整节头集合相同判定通过。不要直接套用旧库的修复策略。

### 2. 系统扫描和警告

- [Android 17 初版 NativeLibraryHelper](https://android.googlesource.com/platform/frameworks/base/+/android17-release/core/jni/com_android_internal_content_NativeLibraryHelper.cpp#670) 的这条路径检查 `PT_LOAD.p_align == 0x1000`。六库均不命中。
- [QPR2 NativeLibraryHelper](https://android.googlesource.com/platform/frameworks/base/+/008444ab4b0b846a884dcbe6de97d8d5cd4e7451/core/jni/com_android_internal_content_NativeLibraryHelper.cpp#680) 分别调用 `VerifyLoadSegmentsAlignment` 与 `VerifyRelroSegments`，后者有独立标志 `1 << 8`。按 ABI 枚举打包库，不要求业务已经加载该库。启用解压时检查提取的文件。上表比较文档条件，`libelfpolicy` 源码及 11 个样本的复核结果见 [QPR2 判定记录](android17-qpr2-relro.md)。
- [ScanPackageUtils](https://android.googlesource.com/platform/frameworks/base/+/008444ab4b0b846a884dcbe6de97d8d5cd4e7451/services/core/java/com/android/server/pm/ScanPackageUtils.java#436) 区分 16 KiB 设备和额外开启检查的设备。在这版 AOSP 的 [4 KiB 检查入口](https://android.googlesource.com/platform/frameworks/base/+/008444ab4b0b846a884dcbe6de97d8d5cd4e7451/services/core/java/com/android/server/pm/ScanPackageUtils.java#1113)，还要满足平台开关、64 位支持、普通应用、`SCAN_NEW_INSTALL`、可调试、ADB 安装及开发者模式等条件。正式包不满足可调试条件。16 KiB 设备走另一分支。
- [PackageSetting](https://android.googlesource.com/platform/frameworks/base/+/008444ab4b0b846a884dcbe6de97d8d5cd4e7451/services/core/java/com/android/server/pm/PackageSetting.java#1989) 按标志、页大小和用户设置生成警告文本。用户手动指定开启或关闭兼容模式时，该函数都返回空值。[AppWarnings](https://android.googlesource.com/platform/frameworks/base/+/008444ab4b0b846a884dcbe6de97d8d5cd4e7451/services/core/java/com/android/server/wm/AppWarnings.java#263) 还检查系统兼容开关。仓库中未找到能将一次历史弹窗与具体包、系统构建和库名对应的原始记录。

再有警告时，优先记录系统构建、页大小、是否转译、包名和调试状态、安装来源、APK 哈希、警告列出的库及标志。区分安装扫描提示、加载器报错、构造函数崩溃和首次使用某功能时崩溃。不要通过屏蔽警告验收。

### 3. 动态加载与运行

[QPR2 bionic 加载器](https://android.googlesource.com/platform/bionic/+/1e1721d77f0129d8c097bc7a745c65cece499ae1/linker/linker_phdr.cpp#993) 在大页、未启用兼容路径时比较最小段对齐与系统页大小。RELRO 保护还涉及整页权限。原始库曾出现构造函数写入被改为只读的页而崩溃，历史修复保留了原保护范围。

另一个边界是 HMM 的 RX 段结束于 `0x675964`，RW 段从 `0x6777f0` 开始。按 16 KiB 取整后两段共用 `0x674000` 开始的一页。检查节表，前段落在该页的部分属于 `.eh_frame_hdr`，可执行节已在更低地址结束。两段文件偏移与虚拟地址相同。此处需关注映射顺序与异常回溯，不能仅凭共页判定丢失可执行代码。

当前证据支持继续采用现有兼容策略，同时将官方程序头条件单列。下一步最有价值的验证是取得同版系统实际扫描结果，或在新系统的隔离环境对照每个库的标志。获得原生 ARM64 16 KiB 设备后，另测冷启动、首次手写和进程重启。无需改变现有手机启动方式。

## 更大内存页的静态推演

[官方指南](https://developer.android.com/guide/practices/page-sizes) 提及将来可能有更大页。以下 32、64 KiB 是敏感性分析用的假设值，不是 Android 发布计划。保持文件不变，分别检查最小 `p_align`、各 LOAD 的 `p_offset` 与 `p_vaddr` 对页大小取模是否相等、RELRO 向上取整是否会覆盖后续可写节。没有模拟未来系统的加载器。

| 库 | 32 KiB | 64 KiB |
|---|---|---|
| HMM | 最小对齐不足，覆盖可写节，不同权限段共页 | 同左 |
| 拼音、英文数据包、GNU STL、独立手写库 | LOAD 对齐和同余满足，覆盖可写节 | 同左 |
| AndroidX 图形库 | 最小对齐不足、不同余、不同权限段共页 | 另会覆盖 `.bss` |

拼音数据包今天无需改写，但 `0x9ac000` 按 32 KiB 或 64 KiB 都会上取整至 `0x9b0000`。下一次页大小迁移需要重新清点所有库。AndroidX 应优先检查可升级的上游版本。四库旧改写器按确切输入大小和哈希约束，迁移时要重新评估所有受地址变化影响的段、重定位与引用。仅替换常量、调整 ZIP 对齐或缩短 RELRO 都不满足验收要求。

## 动态依赖与 JNI

下表省略系统库的 `lib` 和 `.so`。导入数是非空未定义动态符号名去重数，包含弱引用。JNI 数只计可见 `Java_` 导出，不计运行时注册。摘要为成品库 SHA-256 前 16 位。

| 库 | 成品摘要 | 直接 DT_NEEDED | 导入数 | JNI 数 |
|---|---|---|---:|---:|
| HMM | `6a1c28be99ce3c43` | dl、log、c、m | 222 | 17 |
| 拼音数据 | `3009040774048414` | c | 2 | 0 |
| 英文数据 | `cd1eab5650dca588` | c | 2 | 0 |
| GNU STL | `13cf67db74ee9cb1` | m、c、dl | 100 | 0 |
| 独立手写 | `557ae6f6dca2d5d9` | gnustl_shared（随包）、log、z、dl、stdc++、m、c | 188 | 23 |
| AndroidX 图形 | `41e9a793c43a0f4f` | m、dl、c | 7 | 0 |

使用 NDK `29.0.14206865` 的 AArch64 API 23 与 35 两套系统桩库，按直接依赖取可见导出名，递归展开随包依赖。两端均能按名覆盖所有强导入。GNU STL 的两个弱引用 `__google_potentially_blocking_region_begin`、`__google_potentially_blocking_region_end` 未匹配。未发现 `DT_TEXTREL`、`DT_RPATH` 或 `DT_RUNPATH` 标签。AndroidX 有 `LIBC` 版本需求和 `JNI_OnLoad`。

该比较未模拟所有符号版本、命名空间、构造顺序或 API 37 实机环境。HMM 和独立手写库均导入 `dlopen`、`dlsym`、`getpagesize`、`sysconf`，HMM 还导入 `mprotect`。动态目标及运行时内存页假设仍需运行证据。导入查页函数不能排除其他路径硬编码 4096。

### 装载路径与失效范围

| 组件 | 取证位置与触发点 | 优先验证的影响 |
|---|---|---|
| HMM | `PinyinApp.<clinit>` 非预装分支将 `hmm`、`gesture`、`handwriting`、`hwr_zh_model`、`jni_delight4decoder` 都注册到 `hmm_gesture_hwr_zh`。`EngineFactory.<clinit>` 通过 `amd.b` 加载 | 最高优先级。中文解码、手势、手写与可变词典可能共同受影响。分别测键盘呼出、引擎初始化和第一笔输入 |
| 拼音数据 | `bdt.<clinit>` 加载 `pinyin_data_bundle`，工厂还持有中文方案与可变词典名称 | 拼音候选、九键、中文词典。静态初始化失败可能在同一进程持续影响工厂调用 |
| 英文数据 | `agb.a(Context)` 加载 `en_data_bundle`，管理 `user_dict_3_3_english` | 英文候选与英文学习。基本按键、联想和持久化应分开测 |
| 独立手写 | `axo` 请求 `hmm` 与 `handwriting`。HMM 与 `libhwrword.so` 共同导出 12 个同名 `WordRecognizerJNI` 入口，后者另有 11 个 `SingleCharRecognizerJNI` 入口 | 未在成品 Smali 找到直接以 `hwrword` 命名的装载请求。历史探针显式加载与日常输入调用不同。检查手写实际装载和识别结果，保留两个库 |
| GNU STL | `libhwrword.so` 的直接依赖，HMM 的 `DT_NEEDED` 中没有它 | 先核实独立手写库是否被加载，再评估连带影响。不能把系统 `libstdc++.so`、随包 GNU STL 和现代 libc++ 视为可互换 |
| AndroidX 图形 | `PathIteratorImpl.<clinit>` 调用 `System.loadLibrary` | 测设置、主题、图形路径首次使用及进程恢复。只测键盘输入会漏掉这条路径 |

原版预装分支依赖 `PreloadIndicator`，可能选择 `hmm_gesture` 或带 `_preload` 的数据包名称。当前 APK 未发现该类及对应预装文件。遇到仅预装环境失败时先核对实际分支。HMM 的 `EngineFactory` 只有两个同名 Java 导出，类中还有其他 `native` 方法，因此入口清单应同时核对 DEX 的类名、描述符、初始化和真实调用。直接依据导出数裁剪 JNI 类会遗漏动态注册。

## 其他长期风险

| 场景 | 识别线索 | 优先处置 |
|---|---|---|
| 打包方式或安装环境改变 | `amd.a` 先 `loadLibrary`，再尝试私有临时目录，最后自行解压。目标 API 37 的 [原生动态加载限制](https://developer.android.com/about/versions/17/behavior-changes-17) 要求 `System.load` 文件只读 | 记录首个失败路径。分别核对安装提取、只读属性、依赖和回退。ZIP 对齐不能代替检查实际安装文件 |
| JNI 注册、类加载器、混淆或多 DEX 变化 | `UnsatisfiedLinkError`、`NoSuchMethodError`、首次初始化后的 `NoClassDefFoundError` | 从首次异常开始检查，比较最终 APK 中的类和方法签名，重启隔离进程再测 |
| 系统内存压力或架构变化 | 长时间输入后进程反复重启、ABI 不匹配、仅转译环境异常 | 分开记录进程退出原因、内存趋势、页大小和 ABI。只有 ARM64 库，纯其他架构需有兼容执行环境。目标 SDK 升级解决不了 ABI 缺失 |
| 词典读取异常或持久化失败 | 快照停更、词条数突然下降、重启后学习消失 | 先检查最后可用快照和高水位保护。`getDictionaryCount()` 是权重和，条目数另取。不要把一次空读当成全量删除或向 Rime 传播 |
| 输入法升级、旧词典或跨应用迁移 | 中文正常但英文词库缺失，或导入后权重变化 | 英文用户词库 `user_dict_3_3_english` 和学习文件 `personal/Personal.en.dict` 分别做字节快照。按语言、格式和词条键分开核对，先对合成词典做导出、重载及恢复。参考 [词典保护](../DICTSAFETY.md) 和 [原生导入实测](native-dictionary-import-research.md) |
| 原始 APK、构建工具或上游依赖变化 | 原始哈希、四库输出摘要、成品库集合变化 | 先检查输入来源和改写器支持范围，再比对发布 APK。新增库也要审计。保持原版许可边界，不把名字相似的其他输入法库视作替换品 |

## 复核方法

1. 在独立工作目录取得 [2.2.3 发布资产](https://github.com/huaxianyan/ComebackGooglePinyinInput/releases/download/v2.2.3/ComebackGooglePinyinInput-arm64-v8a-2.2.3.apk)，比对完整摘要和签名。清单、ABI、压缩方法与 ELF 各自核对。以下命令中 `APK`、`SO` 和 `DECODED` 分别代指成品、解出的单个库和解码目录。
2. 运行 `python scripts/audit_elf_page_size.py APK`。用 `llvm-readelf -W -l -S SO` 复核每个 LOAD、RELRO、可写节及可执行节。对假设页大小 P，检查 `p_align >= P`、`p_offset % P == p_vaddr % P` 和区间 `[end, ceil(end/P)*P)` 是否与非空可写分配节相交。另查不同权限段逐页取整后的交集及对应内容。
3. 用 `llvm-readelf -W -d --dyn-syms -V SO` 核对依赖、版本和导入。按名比较时排除空名，导出取已定义、非局部且非隐藏者，弱引用单列。与 NDK 的 `sysroot/usr/lib/aarch64-linux-android/{23,35}` 对照。需要动态解析的符号另列。
4. 通过 apktool 解码成品，用 `python scripts/verify_native_contracts.py DECODED` 和 `python scripts/verify_target37.py DECODED` 检查已有约束。按上表追踪 `PinyinApp`、`amd`、工厂类和 JNI 表，跨全部 DEX 检索。不要把 `work` 的旧产物当成发布样本。
5. 功能验收使用 [原生功能回归基线](native-regression-baseline.md)。本研究保留 [既定维护路线](../handoff/DECISIONS.md)，不新增构建门禁。
