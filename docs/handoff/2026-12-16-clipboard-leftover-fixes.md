# 剪贴板遗留项处理（2026-12-16）

## 产品边界

- 图片条目保持不支持，以后单独规划并说明；不列为当前遗留缺陷。
- 清空历史不需要成功提示：内容消失和空状态本身即结果确认。

## 已处理

- 面板与快捷栏入口文案资源化：`ClipboardPanelCompat` 不再写中文字面量，`patches/res/values*/clipboard_panel.xml` 提供英文、简体、香港繁体、台湾繁体四套资源；快捷栏剪贴板入口的标签和无障碍描述同步按语言提供。
- 剪贴板正文限额：单条最多 4096 字符，历史正文合计最多 65536 字符；超长文本截断，超出总量时从最旧的未固定条目开始淘汰，固定条目继续豁免。Java 与冷启动 Kotlin 裁剪共用同一组数值，门禁校验两边一致。
- 保留时长归一：非 0/1/6/24 小时偏好值时按默认 1 小时处理，设置页显示与 Java 裁剪一致。
- 服务引用：`ClipboardPanelCompat` 改用 `WeakReference<InputMethodService>`，移除静态强引用。
- 设置页体验：快捷工具栏设置跳转行移到主题页网格顶部并消除多余缩进；悬浮键盘设置页顶栏使用独立标题；单手模式行显示与悬浮键盘互斥说明；内联自动填充开关在 API 30 以下隐藏；弹窗选择行增加下拉指示，取消按钮统一用应用内文案；繁体资源补齐本轮剪贴板、增强功能首页、悬浮键盘与快捷工具栏新增键。
- 自动化：新增 `ClipboardHistoryPrunerTest`，覆盖过期清理与固定豁免、容量淘汰、单条截断、总正文预算、损坏 JSON、保留时长回退；门禁同步检查面板无中文硬编码、四套资源键完整、常量一致及测试存在。

## 验证

- `python scripts/verify_clipboard_safety.py`、`python scripts/verify_modern_settings_runtime.py`、`python scripts/verify_chinese_copywriting.py`、`python scripts/verify_generated_sources.py`、`python scripts/verify_quick_bar_entries.py`、`python scripts/verify_comment_language.py` 通过。
- `modern-settings/gradlew :compose-runtime:testDebugUnitTest` 通过。
- 隔离测试包 `com.google.android.inputmethod.pinyin.floatingtest` 完整构建成功；`aapt2 dump resources` 确认 `clipboard_panel_title` 与快捷栏入口标签包含默认英文及 zh/zh-rHK/zh-rTW 配置。临时测试签名与构建目录已清理。
- 本轮无真机连接，未做设备验证。

## 仍待确认或后续

- 下一轮测试构建是否升版本号；当前测试包仍与已发布 2.1.14 同版本身份。
- 非发布 `workflow_dispatch` 仍会校验当前版本 release notes，下次升版本前需同步补文档。
- 系统备份/迁移排除目前只有静态门禁，未在真机系统备份通道复测。
- `directBootAware` 下锁屏解锁前访问凭据加密偏好与 `KEY_ENTRIES` 非空外部写入仍是未验证边界。
