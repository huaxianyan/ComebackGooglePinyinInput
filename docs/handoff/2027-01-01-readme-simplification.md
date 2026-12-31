# README 精简（2027-01-01）

## 调整

- 从普通用户首次了解项目的角度重写 README，从 238 行、22,735 字节压缩到 91 行、7,568 字节。
- 保留项目定位、非官方声明、3 张代表截图、主要功能、下载与安装、升级与签名迁移、词典与 Rime 备份、兼容性边界、文档索引和许可证范围。
- 删除重复的功能长文与内部实现细节，包括具体类与钩子、资源路径、构建开关和验证过程细节。实现与验收细节保留在 `docs/ENGINEERING.md`、`docs/research/` 与 `docs/handoff/` 对应文档。
- 功能列表按用户可感知能力组织，补充内联自动填充与动态配色入口位置，截图使用三图单行排版。

## 验证

- `python scripts/verify_chinese_copywriting.py` 通过。
- `chinese-tech-writing` 的 `check_typography.py`、`check_style.py`、`check_clauses.py` 均无问题。
- README 内本地链接和 4 张截图路径全部存在。
- 仅修改文档，未执行设备与构建验证。
