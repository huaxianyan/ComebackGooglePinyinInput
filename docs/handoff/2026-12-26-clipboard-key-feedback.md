# 剪贴板表头按钮改为方形区域按压反馈（2026-12-26）

## 反馈

置顶与收回键盘使用按下即铺满控件范围的方形区域反馈；剪贴板面板右上角垃圾桶和关闭按钮使用 `selectableItemBackgroundBorderless` 涟漪，短按时只看到小范围圆形扩散，与快捷工具栏的椭圆反馈近似。长按才能让涟漪铺满方形区域。

保留两种反馈风格：快捷工具栏维持原有椭圆/涟漪反馈；剪贴板右上角两个按钮改为与置顶、收回键盘一致的整块方形区域反馈，短按即可看到。

## 处理

- `ClipboardPanelCompat` 新增 `keyFeedbackButton`，仅用于普通模式表头的垃圾桶与关闭按钮。按钮尺寸、内边距、图标着色和对齐位置保持不变。
- 背景改为 `StateListDrawable`：`state_pressed` 整块绘制 `withAlpha(textColor(context), 0.10f)`，默认状态透明。触摸按下即铺满 40 dp 按钮方形区域，不再等待涟漪从小圆扩散；长按保持整块区域，短按在手指接触期间即可见。
- 其他剪贴板图标按钮继续使用 `iconButton` 的 `selectableItemBackgroundBorderless` 涟漪，快捷工具栏和原生键盘不动。
- 重新生成 `patches/smali/ClipboardPanelCompat*.smali`。
- `scripts/verify_clipboard_safety.py` 增加断言：表头垃圾桶和关闭按钮必须调用 `keyFeedbackButton`，背景必须包含 `StateListDrawable`、`state_pressed`、`0.10f` 前景叠层和透明默认状态，同时保留非表头控件的 `selectableItemBackgroundBorderless`。

## 验证

- 静态门禁：`verify_clipboard_safety.py`、`verify_generated_sources.py`、`verify_target34.py`、`verify_tplus_layout.py --require-public`、`verify_stable_resource_ids.py`、`verify_comment_language.py`、`verify_chinese_copywriting.py` 全部通过。
- 隔离构建：`work/clipboard-feedback-build/ComebackGooglePinyinInput-arm64-v8a-2.2.4.5.apk`，SHA-256 `c580e05e015334fdceda922ed7fbf194415d07a019ce13c1ea6c3c014ac624ef`。
- 真机 Pixel 10 Pro（Android 17，1080×2410）隔离包 `com.google.android.inputmethod.pinyin.floatingtest`：
  - 原生收回键盘键按住时区域 `x=923..1074, y=1544..1648`，按压色 `(221,223,223)` 相对表头底色 `(238,238,238)`。
  - 新版剪贴板垃圾桶按住时方形区域 `(800,1544)-(904,1648)`，关闭按钮为 `(947,1544)-(1051,1648)`，均为 `105×105 px`（40 dp）；按压色 `(217,217,217)`。
  - 100 ms 短按垃圾桶录屏的删除模式切换前帧中，垃圾桶方形内部采样点均为 `(217,217,217)`，整个方形在松开触发删除模式前可见；关闭按钮按同样结构处理。
  - 截图裁切：`work/clipboard-flicker/feedback-new-05-trash-held.png`、`work/clipboard-flicker/feedback-new-08-close-held.png`、`work/clipboard-flicker/feedback-short-tap-trash-frame.png`。

## 范围与状态

- 未覆盖正式包、未改版本号、未创建标签或发布 Release。
- 用户确认效果后，设备已恢复默认输入法 `com.google.android.inputmethod.pinyin.compat`，卸载 `com.google.android.inputmethod.pinyin.floatingtest` 与 `com.google.android.inputmethod.pinyin.floatingcardfixture`，设备侧无临时录屏文件，桌面恢复正常。
