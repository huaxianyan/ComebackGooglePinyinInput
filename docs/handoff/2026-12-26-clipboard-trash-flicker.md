# 剪贴板面板打开时垃圾桶图标闪烁（2026-12-26）

## 问题

用户反馈在等待双拼布局测试反馈期间，点击剪贴板入口打开面板时，表头垃圾桶图标仍会闪一下。此前 2026-12-18 修复的是空历史下点击垃圾桶进入删除模式的闪烁，本次是打开面板首帧的图标位置跳动。

## 原因

`ClipboardPanelCompat.rebuildHeader` 先按默认 `Gravity.END` 位置添加关闭按钮和垃圾桶，再调用 `alignHeaderTrailing`。后者使用 `bar.post` 等到下一轮消息才按键盘右侧参考列把两个按钮改成 `Gravity.LEFT` 对齐。面板加入视图树后首帧先按默认位置进入绘制，随后 posted runnable 才移动按钮，产生一次可见跳位；垃圾桶图标在表头中更显眼，表现为闪一下。

## 处理

- `ClipboardPanelCompat.alignHeaderTrailing` 改为在 `header.getViewTreeObserver()` 注册 `OnPreDrawListener`，在第一次绘制前完成与 `ClipboardDismissAlign.align` 的坐标计算、设置关闭按钮和垃圾桶的最终位置，并返回 `false` 取消旧位置的首帧绘制；下一次遍历直接按最终位置绘制。找不到右侧参考槽位时保留默认 `END` 位置。
- 删除 `bar.post` 延迟路径，避免任何首帧使用默认位置；异常脱离视图树或关闭按钮已移除时安全跳过。
- 重新生成 `patches/smali/ClipboardPanelCompat*.smali`。
- `scripts/verify_clipboard_safety.py` 增加首帧前预绘制对齐约束，并禁止 `bar.post(new Runnable()` 回归。

## 验证

- `python scripts/verify_clipboard_safety.py`：通过。
- `python scripts/verify_generated_sources.py`：`OK: 9 generators are in sync with their sources`。
- `python scripts/verify_target34.py work/clipboard-flicker-check`：通过。
- `python scripts/verify_comment_language.py`：252 个源文件通过。
- `python scripts/verify_chinese_copywriting.py`：236 个跟踪文件通过。
- `python scripts/verify_tplus_layout.py work/clipboard-flicker-check --require-public`：通过。
- 本地隔离构建：`work/clipboard-flicker-build/ComebackGooglePinyinInput-arm64-v8a-2.2.4.5.apk`，SHA-256 `7dafd518e9227af0e2cf9d7925f601e16a9627e1be3332fb05a5621137da5c08`，隔离审计签名、16 KiB 对齐与 v1/v2/v3 验签通过。
- 设备当前未连接 ADB，真机录屏复核待重新连接后补做；本次未覆盖正式包、未改版本号、未打标签或发布 Release。

## 边界

- 修复只作用于剪贴板面板表头对齐时机，不改剪贴板历史数据、掩码规则、快捷栏入口或键盘布局。
- 分支仍为 `feature/tplus-dual-letter-layout`，与双拼布局测试构建同源。
