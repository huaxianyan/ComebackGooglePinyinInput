# 悬浮键盘编辑入口改造方案

分支：`feat/floating-edit-entry`，从 master `71792d72` 切出。本文只有方案，不含实现。

## 一、要解决的问题

用户反馈两点：

1. **移动太麻烦。** 卡片遮挡输入区域时，调整位置的代价高于收益，实际用下来往往是忍着遮挡继续打。
2. **闲置淡出没有用。** 这个场景里人一直在输入，键盘不会闲置；真正难受的是「正在输入时被挡住」，而按钮在触摸前就已经是半透明，反而更难看清。

顺带解决一个隐晦点：进入编辑模式要「双击拖拽条并按住第二下」，既不直观也没有任何提示，用户是靠文档才知道的。

## 二、目标行为

1. 拖拽条只负责移动。按住即拖动，单击不做任何事。
2. 编辑模式改成独立入口，放在 Header 里，只在悬浮键盘开启时出现。
3. 位置规则：中文键盘在简繁开关左边；非中文键盘没有简繁开关，就占它的位置，整体右对齐，简繁本身始终最靠右。
4. 手柄双击按住进入编辑模式的逻辑废弃。

## 三、现状（代码事实）

### 手柄手势

`E:\Dev\ComebackGooglePinyinInput\patches\java\com\google\android\inputmethod\pinyin\FloatingKeyboardCompat.java`

| 常量 | 值 | 作用 |
| --- | --- | --- |
| `DRAG_LONG_PRESS_MS` | 380 | 按住多久开始拖动 |
| `DOUBLE_TAP_MS` | 320 | 两次点按的判定窗口 |
| `EDIT_HOLD_MS` | 300 | 第二下按住多久进编辑模式 |
| `armingEdit` | 标志位 | 双击命中后置位，配合定时器触发 `enterEditRunnable` |

手势在 `handleTouch` 里判定：第一次抬起记 `lastHandleUp`，第二次按下若在 320 ms 内则置 `armingEdit`，再按住 300 ms 触发 `enterEditMode`。拖动走 `pendingLongPress`，380 ms 后开始。

### 编辑模式叠层

`FloatingKeyboardEditView` inflate 原生 `keyboard_editing` 布局，几何由 `FloatingKeyboardCompat` 负责。三条退出路径：键盘收起、输入视图重建、关闭悬浮。文档记在 `E:\Dev\ComebackGooglePinyinInput\docs\handoff\2026-11-28.md`。

### 闲置淡出

| 常量 | 值 |
| --- | --- |
| `KEY_IDLE_FADE` | `idle_fade`，默认 `false` |
| `IDLE_FADE_DELAY_MS` | 5000 |
| `IDLE_ALPHA` | 0.5 |
| `IDLE_FADE_OUT_MS` / `IDLE_WAKE_MS` | 320 / 120 |

也就是说这个功能默认就是关的，开着的时候闲置 5 秒淡到 50%，触摸恢复到 120 ms。

### Header 结构

原生 header 是 keymapping 驱动的 SoftKeyView 行，两个内层布局：

- `res/layout/keyboard_prime_header_inner_chinese.xml`：`key_pos_header_access_points_menu`、`key_pos_header_lang_1`、`key_pos_header_lang_2`、`key_pos_header_sc_tc_toggle`（`SimplifiedTraditionalToggleKeyView`）、`key_pos_header_voice`
- `res/layout/keyboard_prime_header_inner.xml`：同上去掉 `sc_tc_toggle`

简繁开关的 keymapping 在 `res/xml/keymapping_header_simplified_traditional_toggle.xml`，按 `ENABLE_SC_TC_CONVERSION` 状态切 `softkey_header_simplified_mode` 与 `softkey_header_traditional_mode` 两个 key。

## 四、实现方案

### A. 手柄只做移动，且按下即可拖

改动集中在 `FloatingKeyboardCompat`：

1. 删掉 `armingEdit`、`DOUBLE_TAP_MS`、`EDIT_HOLD_MS`、`enterEditRunnable`、`lastHandleUp`，以及 `handleTouch` 里的双击判定分支。
2. 拖动改成**按下即拖**：`DOWN` 之后超过 4 dp 的移动就进入拖动，不再等 `DRAG_LONG_PRESS_MS`（380 ms）。滑动容差用来区分「点一下手柄」和「拖动卡片」，前者不做任何事。
3. **长按加震动那条路保留在代码里**，只是默认不启用。现有实现在 `pendingLongPress` 里已经包含「到达 380 ms、触发 `HapticFeedbackConstants.LONG_PRESS`、再 `beginDrag`」完整链路，本次只把它的入口关掉，用一个内部常量选择走哪条路径（`PRESS_DRAG_MODE`：立即拖动／长按震动后拖动）。后续收到误触反馈时改常量即可接回，不需要重写。
4. `cancelGestures()` 保留两套路径的清理，防止切换后遗留定时器。

风险：按下即拖会让误触产生位置变化。缓解手段是吸附与「恢复默认大小与位置」，以及第 3 条的开关留在代码里。

### B. 编辑入口放进 Header

**实现路线（推荐）：运行时插入，不动原生布局资源。**

1. 新增 `FloatingEditEntryView extends View`（`patches/java/.../pinyin/`），自绘图标，点击回调 `FloatingKeyboardCompat.enterEditMode(...)`。
2. 挂载时机：header 重建时（`onStartInputView` 与主题切换后）执行一次幂等挂载：
   - 在 header 容器里找 `key_pos_header_sc_tc_toggle`
   - 找到就 `parent.addView(entry, parent.indexOfChild(toggle))`，即插在简繁左边
   - 找不到（非中文键盘）就相当于最右，`parent.addView(entry)` 追加到同一组末尾
3. 移除时机：关闭悬浮、卡片树被替换、退出编辑模式后按需保留（入口本身常驻，只有悬浮关闭时移除）。
4. 幂等：以 `entry.getParent() == null` 判断，重复调用直接返回。
5. 尺寸：高度对齐 header 现有图标（`HeaderTab.PrimeIcon`），宽度按图标视觉重心给同样的内边距，点击区域至少 48 dp。
6. 无障碍：`contentDescription` 设为「文本编辑」。

**不推荐的路线：**改 `keyboard_prime_header_inner*.xml` 加 `SoftKeyView` 再加 keymapping 条目。代价是新资源要在 `public.xml` 登记、两个 header 变体与所有语言的 keymapping 都要跟，而且任何一次原生 header 结构变化都要重新对齐。

### C. 图标

语义是文本编辑（光标、选区、剪贴板），要能在一个 header 图标位里读出来。

- **候选一（推荐）**：竖线光标居中，左右各一个短直角标记表示选区。与系统「文本编辑」图标的语义一致，缩放后仍可辨认。
- **候选二**：I 形光标加下方一条虚线选区，更贴近文档编辑，但缩到 header 尺寸会糊。

交付要求：

- 24 dp 的单一 vector drawable，笔画 2 dp，随主题 tint，不写死颜色。
- 新增图标要在 `public.xml` 显式登记，保持原始资源 ID 分配方式。
- 深浅主题各验一次，卡片缩放到最小与最大各验一次。

### D. 闲置淡出

**当初为什么做。** 这是悬浮键盘最早方案的一部分，不是后来追加的。2026-11-23 的调研文档 `docs/research/floating-keyboard-design.md` 在阶段 3「缩放、淡化与停靠」里写的是「闲置 5 秒淡化到 50%，触摸恢复」，动机那一行写的是「长时间不动会淡化到约 50% 不透明度，避免挡住内容」。同一份文档把用户能感知的核心总结成两点：能变窄变小，能挪开不挡内容。

实现晚一天：2026-11-24 `2e90fe93` 作为「待机时自动透明」开关上线，默认开；2026-11-26 `b490185d` 把默认值改成关。所以它解决的问题和现在反馈的是同一个，只是机制只在「停手」时才生效，而输入过程中手一直在动，等于永远不触发。

用户判断这个功能在输入场景里没用。三个选项：

1. **删除功能与设置项**（我倾向这个）。理由：默认就关，开着也解决不了遮挡问题，还多一条容易和「卡片半透明」混淆的行为。
2. **保留设置但改默认值并写清适用场景**，比如只在键盘收起后仍悬浮时淡出。实现上要把定时器从「触摸后 5 秒」改成「输入结束」，改动比看起来大。
3. **原样保留**，只把文案写清楚。

## 五、门禁与验证

改完要跑到的：

| 门禁 | 关注点 |
| --- | --- |
| `python scripts/generate_floating_keyboard_smali.py` | 改 `FloatingKeyboardCompat` 后必须重生成，否则产物不生效 |
| `python scripts/verify_generated_sources.py` | 生成物与源码一致 |
| `python scripts/verify_floating_exclusion.py` | 悬浮与单手模式互斥的两条写入路径 |
| `python scripts/verify_quick_bar_entries.py` | 快捷栏入口数量与顺序 |
| `python scripts/test_header_platform.py` | Header 平台契约 |
| `python scripts/verify_chinese_copywriting.py` | 图标描述与设置文案 |

真机清单：

1. 中文键盘：入口在简繁左边，点击进入编辑模式，确认退出。
2. 英文键盘：入口在最右，位置与简繁占位一致。
3. 手柄按住即拖，单击无反应，不再进编辑模式。
4. 卡片缩放到最小与最大各点一次入口。
5. 横屏、横屏跟随竖屏开启与关闭各一次。
6. 主题切换后入口仍在，且颜色随主题。
7. 关闭悬浮键盘后入口消失，重新开启后回来。

## 六、已定事项

1. **非中文键盘同样要有入口**：没有简繁开关时，入口占简繁的位置，整体仍右对齐，简繁本身始终最靠右。
2. **手柄默认按下即拖**：长按等震动再拖动作为可选项保留在代码里，本版不启用，等误触反馈出现再接回。
3. **入口常显**：悬浮键盘开着就显示，不给额外开关。

## 七、已定：闲置淡出删除

设置项、`idle_fade` 偏好、淡出与探针机制全部移除，`idleArea` 改名 `currentCard` 继续承担「当前卡片」的职责。
出处与动机见第四节 D。

## 八、提交切分

1. `fix(floating): 手柄只保留拖动，移除双击进入编辑模式`
2. `feat(floating): Header 增加编辑入口，仅悬浮时显示`
3. `feat(floating): 编辑入口图标`
4. `refactor(floating): 闲置淡出按结论处理`
5. `docs: 更新悬浮键盘操作说明与发布说明`
