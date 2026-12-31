# README 精简与截图更新（2027-01-01）

## 调整

- 从普通用户首次了解项目的角度重写 README，从 238 行、22,735 字节压缩到 90 行、7,552 字节。
- 保留项目定位、非官方声明、主要功能、下载与安装、升级与签名迁移、词典与 Rime 备份、兼容性边界、文档索引和许可证范围。
- 删除重复的功能长文与内部实现细节，包括具体类与钩子、资源路径、构建开关和验证过程细节。实现与验收细节保留在 `docs/ENGINEERING.md`、`docs/research/` 与 `docs/handoff/` 对应文档。
- 功能列表按用户可感知能力组织，补充内联自动填充与动态配色入口位置。
- 截图全部使用当前 `2.2.7.1` 隔离包在 Pixel 10 Pro 上实拍；README 最终使用单张 2400×1400 功能总览图 `images/feature-overview.png`，替代四张并排截图。

## 功能总览图

- 采用无卡片画廊排版：截图直接放在页面底色上，配圆角和柔和投影，功能标题置于截图下方，避免卡片嵌套。
- 图内包含 8 项功能：悬浮键盘、内联自动填充、快捷粘贴、彩色主题、词库状态、剪贴板历史、快捷工具栏置顶与 Emoji 18.0。
- 悬浮键盘使用默认白色主题，彩色主题展示蓝色 9 键，快捷工具栏置顶展示悬浮键盘与剪贴板双置顶。
- 词库状态取自设备上正式版 `2.2.7` 界面，其余界面使用隔离包补拍；全部文字与图标烘焙在 PNG 内。
- 排版参考与设计源保留在 `work/readme-hero/`（最终设计源 `design-v11/B.html`、成品 `renders-v11/shot-B-v11.png`）。

## 测试页

- `scripts/device-tests/floating-card/FloatingCardTestActivity.java` 改为浅色卡片式布局，保留 `field=text|password|plain`、`copyText` 与 `sensitiveClip` 参数及日志字段。
- 三个输入框在一屏内与键盘同时可见，系统深色模式下固定浅色界面，并正确处理系统栏与输入法窗口边距。
- 本地构建 `work/issue20/device-build/testapp.apk` 验证通过。

## 验证

- `python scripts/verify_chinese_copywriting.py`、`verify_comment_language.py` 通过。
- `chinese-tech-writing` 的 `check_typography.py`、`check_style.py`、`check_clauses.py` 均无问题。
- README 内本地链接和单张总览图路径全部存在。
- 截图使用 Actions 隔离构建 `53015707505` 产物；验证完成后恢复正式输入法并卸载隔离包与测试页。
- 真机收尾：清理设备旧测试安装包副本与项目测试包，确认 `/sdcard` 无本轮临时文件，默认输入法恢复为正式包。
