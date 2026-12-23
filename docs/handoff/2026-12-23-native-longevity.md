# 原生库长期维护研究（2026-12-23）

从 `82eb3b91` 创建 `research/native-longevity`，仅增加研究文档。基于 2.2.3 正式 APK 分析，未安装应用、操作设备、调整构建或改写库。沿用现有验收边界和发版安排。

- [兼容性与失效范围](../research/native-longevity.md)：六库清单、原版对照、页面保护和系统扫描差异、32/64 KiB 假设分析、NDK 依赖、JNI 及失效路径。
- [功能回归基线](../research/native-regression-baseline.md)：12 组用例、历史覆盖、待测范围和复测条件。

现有审计检查 RELRO 取整后的可写节，四个旧库未满足 Android 官方列举的程序头条件。AndroidX 另有尾部填充特例。后续 [QPR2 主机复核](../research/android17-qpr2-relro.md) 已确认四库触发 RELRO 标志，AndroidX 通过。若另行批准实验，优先验证 4 KiB 设备新增只读页的实际影响，再比对同版系统扫描和加载结果，区分调试包预警与正式包运行问题。原生 ARM64 16 KiB 设备可用后再补测。保留现有保护范围及全部库，不以消除提示为由改变打包或关闭检查。
