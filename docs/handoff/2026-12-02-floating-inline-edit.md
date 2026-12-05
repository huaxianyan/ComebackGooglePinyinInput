# 2026-12-02 悬浮卡片缩放后的内联填充条

用户报：缩放出悬浮卡片后，内联填充条（autofill chip）不适配新尺寸，退出编辑仍然是旧尺寸。诉求是编辑时临时隐藏，改完尺寸后按新尺寸出现。

现在的处理：编辑期隐藏已完成并复测；尺寸只能等下一次响应，用户已确认当前视觉可接受。

## 结论一：编辑期隐藏

`FloatingKeyboardCompat` 新增编辑态回调，`InlineAutofillCompat` 订阅后调用 `setRemoteHidden`：进入编辑 `withdraw()`（保留 payload 不丢弃），退出恢复。实测日志 `inline edit mode=true` / `inline edit mode=false`，进入编辑时填充条消失，退出后回来并重新居中。

## 结论二：三条「按新尺寸重建」的路都不通

| 思路 | 结果 |
| --- | --- |
| 用新尺寸重新 `inflate()` | 一次性接口。AOSP 源码 `throw new IllegalStateException("Already called #inflate()")`，第二次必抛 |
| 自己拿 Slice 渲染 | 公开 API 不给内容。`javap android-36` 显示 `InlineSuggestionInfo` 只暴露 hints、spec、source、type、isPinned，拿内容只能反射读隐藏字段，违反约定 |
| 用 `SurfaceControl` 变换缩放已有 surface | 句柄无效。`InlineContentView.getSurfaceControl()` 与 `Transaction.setScale/setPosition/setBufferSize` 都自 API 33 公开，但施加 2.0 倍缩放后画面完全不变；真正合成的是 ExtServices 进程的 `SurfaceControlViewHost` 层（`dumpsys SurfaceFlinger --list` 可见 `SurfaceControlViewHost[com.google.android.ext.services]`），IME 侧拿到的句柄管不到它 |

判断依据：四组截图按同一条带对齐比对，`inflate=105` 配合 scale 0.72 / 不施加 / 2.0 三组文字完全一致，只有 `inflate=76` 那组明显更小。差异来自 inflate 尺寸，不是施加的变换。

## 结论三：presentation spec 的范围是硬约束

spec 的 min/max 高度原来都等于请求那一刻的缩放高度，任何别的尺寸 `inflate()` 都抛 `IllegalArgumentException`。现在 spec 声明整个可缩放区间（`specMin=126x53 specMax=630x97`，对应 0.50～0.92），inflate 高度仍取当前提交的缩放值——surface 建好之后改不了尺寸，只能在创建时给对。

## 当前行为

| 阶段 | 行为 |
| --- | --- |
| 进入编辑（拖动、缩放） | 填充条隐藏，不参与任何几何适配 |
| 退出编辑 | 立即恢复并按当前卡片重新居中 |
| 框架下一次下发响应 | 按当时的缩放比创建填充条，尺寸随之正确 |

缩放确认后的尺寸更新依赖下一次响应，这是 `InlineSuggestion` 的接口限制，不是实现取舍。用户接受：停留在 autofill 响应的输入框上调整卡片大小本身就是窄场景。

## 复测方式

```bash
adb logcat -s HeaderPlatformAudit | grep -E "inline (edit mode|centre|request geometry|inflate threw)"
```

进编辑看到 `inline edit mode=true` 且填充条消失，退出看到 `false` 后紧接着一条 `inline centre`，即表示恢复且居中。

## 涉及文件

- `patches/java/com/google/android/inputmethod/pinyin/FloatingKeyboardCompat.java`：编辑态回调、`minCardScale()` / `maxCardScale()`
- `patches/java/com/google/android/inputmethod/pinyin/InlineAutofillCompat.java`：spec 区间、inflate 尺寸、编辑态订阅
- `patches/java/com/google/android/inputmethod/pinyin/headerplatform/InlineAutofillHeaderModule.java`：`setRemoteHidden`
- `patches/java/com/google/android/inputmethod/pinyin/headerplatform/InlineAutofillRemoteContent.java`：按卡片变换重新居中

## 追加：横竖屏编辑态配色不一致（已修）

用户报横屏编辑态的边框是青绿色、卡片发黑，竖屏是浅蓝。同一主题、同一布局，差异出在资源上下文：

| | 压暗层实际背景 |
| --- | --- |
| 竖屏 | `d2ffffff`，主题给的自定义 drawable（白色蒙层） |
| 横屏 | `d2000000`，退化成 `ColorDrawable` 纯黑 |

卡片为了布局稳定，inflate 时用的是强制竖屏资源的 `PortraitResourcesContext`。这个资源包装让原生编辑外框取不到主题里的那张 drawable，于是回退成主题默认的纯黑；半透明描边压在黑底上就从浅蓝变成青绿。按钮的椭圆底也跟着一起退化。

修法：外框本身没有任何方向相关资源，改用未包装的上下文创建它，主题就完整保留。修后两个方向的边框像素完全一致（上边 `196,216,249`，下边 `198,218,251`）。

## 追加：返回键语义

编辑态以前没有返回键钩子，按返回会走 `GoogleInputMethodService.onKeyDown` 的默认分支，把整个键盘窗口收起，再由 `onKeyboardHidden` 兜底退出编辑。表现就是「按一下返回，键盘连同编辑一起没了」。

按用户决定改成：编辑态下返回只退出编辑，键盘留在原处（尺寸与位置照常持久化）；非编辑态按返回仍然照旧收键盘。

实现是在 `GoogleInputMethodService.onKeyDown` 头部插钩子调用 `FloatingKeyboardCompat.onBackKey(int)`，命中编辑态返回 `true` 提前返回，其余情况返回 `false` 走原生逻辑。

复测：进编辑 → 按返回 → 编辑框消失、键盘仍在；再按返回 → 键盘收起。
