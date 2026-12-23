# 剪贴板面板反馈与空列表垃圾桶修复（2026-12-18）

## 问题

- 剪贴板面板控件沿用平台点击与触觉反馈，不受输入法按键声音、音量、振动开关和时长设置控制。
- 历史为空时点击垃圾桶会进入删除模式并重建标题栏，左上角控件出现瞬态闪烁。

## 处理

- `ClipboardPanelCompat` 对面板点击和长按统一关闭平台声音与触觉反馈，再按输入法偏好重放按键反馈，保留偏好读取、Direct Boot 守卫和无振动器回退。
- 空历史时垃圾桶直接返回，不进入删除模式也不重建面板；垃圾桶初次布局即靠右对齐，避免先落在左上角。
- `verify_clipboard_safety.py` 增加对应静态约束，并重新生成剪贴板面板 smali。

## 验证

- 隔离测试包真机验证：关闭 `enable_sound_on_keypress` 后点击无音频轨创建，开启后出现 `AudioTrack createTrack_l`；关闭 `enable_vibrate_on_keypress` 后垃圾桶和关闭按钮无新增 `usage: IME` 振动，开启后恢复。
- 空历史点击垃圾桶的屏幕差异仅位于垃圾桶涟漪范围，标题左侧区域逐像素比较无差异，屏录逐帧未见标题切换。
- `verify_comment_language.py`、`verify_clipboard_safety.py`、`verify_generated_sources.py` 通过。
- 隔离测试包与测试应用已卸载，默认输入法恢复 Madamada；该提交未覆盖正式包、未升版本。后续已按用户要求构建并安装 2.2.1 正式包，见 [2026-12-18-formal-2.2.1-install.md](2026-12-18-formal-2.2.1-install.md)。
