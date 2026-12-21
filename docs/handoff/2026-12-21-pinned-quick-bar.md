# 置顶快捷入口开发准备（2026-12-21）

## 当前主线

- 分支：`feat/pinned-quick-bar`，基于 `master` 的 `a1187c60`。
- 设计已定稿，完整规则见 [置顶快捷入口设计](../research/pinned-quick-bar-design.md)。
- 当前尚未修改实现代码。

## 本轮完成

- 清理已完整合入的旧分支 `feat/clipboard-panel`，删除本地与远端引用。
- 创建功能分支 `feat/pinned-quick-bar`。
- 核对现有简繁按钮钩子、快捷工具栏模型、悬浮编辑入口和门禁，记录涉及模块、数据迁移边界和真机验证计划。
- 基线门禁 `verify_quick_bar_entries.py`、`verify_simplified_traditional_header_toggle.py` 通过。

## 下一步

- 扩展 `QuickBarSetting` 的置顶状态、互斥规则和旧简繁偏好迁移。
- 快捷工具栏设置页加入图钉按钮、置顶确认弹窗，移除旧简繁选项行，补齐四套语言文案。
- 将中文表头简繁固定槽改为置顶栏，调整 `FloatingKeyboardCompat` 的编辑入口宽度和替换逻辑。
- 更新相关门禁与单测，再按隔离测试包做真机布局与交互验收。
