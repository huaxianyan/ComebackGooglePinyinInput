# 剪贴板面板表头与按钮对齐（2026-12-23）

## 改动

- 剪贴板面板表头高度从固定 `48dp` 改为读取 `keyboard_header_height` 资源（当前 `40dp` / `105px`），与键盘表头齐平；资源缺失时回退 `40dp`。
- `ClipboardPanelCompat.findRightColumnReference` 优先查找 `key_pos_header_voice`，对应 prime 表头右侧的收起键盘槽位；`softkey_hide_keyboard`、`key_pos_del`、`key_pos_move_cursor` 保留为后备。原先实际命中的是删除键列，关闭按钮中心因此相对收起键盘左偏 `2.5px`。
- 新增 `HEADER_TRAILING_SPACING_DP = 56`，替代原 `44dp` 的垃圾桶与关闭按钮中心间距；垃圾桶按钮相对关闭按钮左移 `12dp`。
- `scripts/verify_clipboard_safety.py` 补充表头高度资源、参考槽位顺序和 `56dp` 间距的结构断言。

## 验证结果

- 隔离测试包 `com.google.android.inputmethod.pinyin.floatingtest`（构建物已卸载清理）在设备上实测：
  - 面板表头与键盘表头：顶部 `y=1544`，底部 `y=1648`，高度均为 `105px`。
  - 收起键盘图标中心 `(997.5, 1595)`，面板关闭图标中心 `(999, 1596)`；纵向差 `1px`，横向差 `1.5px`。改动前分别为 `(997.5, 1532)` 与 `(995, 1543)`，纵向差 `11px`，横向差 `2.5px`。
  - 垃圾桶图标中心 `x` 从 `879` 左移到 `852`；与关闭按钮的中心距由 `116px` 增至 `147px`（`44dp` → `56dp`）。
  - 点击关闭按钮可收起面板并回到键盘。
- 本地通过 `verify_comment_language.py`、`verify_clipboard_safety.py`、`verify_quick_bar_entries.py`、`verify_generated_sources.py`、`verify_chinese_copywriting.py`、`verify_universal_keyboard_header.py`、`verify_simplified_traditional_header_toggle.py`、`verify_native_contracts.py`、`test_header_platform.py`。
- 对比截图保存在 `work/clipboard-header-check/`。

## 边界

- 测试只在隔离测试包进行；设备上原有的正式版 `2.2.3` 未被覆盖，测试结束后默认输入法已恢复为正式包，隔离测试包已卸载。
- 未提升版本号，未创建标签或 Release；`version.properties` 与发布说明未修改。
