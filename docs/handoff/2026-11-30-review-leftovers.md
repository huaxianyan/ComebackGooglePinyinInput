# 2026-11-30 遗留问题清理

分支 `fix/review-leftovers`，承接 11-29 的六批审查。三批提交：`3d0affb3`、`37d144f7`、`f67fa1b9`。

## 第一批：数据安全

**防重入原子化**。`DictionarySafetyGuard` 原来是 get-then-put，两个线程能同时通过检查；
超时后新 worker 启动，旧 worker 的 `remove(kind)` 又会把新标记删掉。改成 `putIfAbsent`
占位 + 唯一 `Claim`，超时用 `replace` 做 CAS，移除只删自己的。

**恢复前先验证**。`RimeSyncSafStore.recoverPublishedFile` 在 current 与 previous 同时存在
时直接删 previous，没验证 current 可读。同步软件或介质问题让 current 坏掉时，唯一能读的
上一版也没了。现在先试读，可读才删，不可读就把 previous 恢复回来。

**权重进校验**。`GoogleNativeDictionaryBridge.verifyPersisted` 只比 key 集合和记录数，
原生导入把权重归一化成 1 时校验照过，用户词频排序静默变化。现在逐条比对 count。

**空读一律判塌陷**。`RimeSyncSessionPlan.isCollapsed` 原来在词条少于 1000 时完全不保护，
空读被当成用户全删，自动同步随即把这个状态传播成 Rime 侧批量删除。现在 `observed == 0`
且有历史时一律判塌陷，与数量无关。测试里「999 → 0 不算塌陷」的断言同步改了。

**备份读取加尺寸上限**（64 MB）。异常 Provider 或超大文件会直接 OOM。

**清空后统一重置三套基线**。原来只重置 dictsafety，自动备份的条目高水位和健康页的历史
记录都还在，重新学少量词会被判成塌陷。Context 在 `startClear` 时就缓存，不依赖 UI 回调。

## 第二批：悬浮键盘

**阴影跟踪当前卡片**。`ensureCardShadow` 只在阴影新建时记录 `cardShadowArea`，同一个 host
内换卡片（换主题、输入视图重建）时继续跟踪旧 area。

**多指手势正确收尾**。拖动和缩放都没处理 `ACTION_POINTER_UP`，起始手指先抬起时最后那个
`ACTION_UP` 找不到指针，不发 finished，Compat 侧的 dragging/scaling 保持 true，下一次手势
沿用旧起点。

**取消拖动重算触摸区**。`persistPosition` 只写偏好不做布局，`ACTION_CANCEL` 走这条路时
卡片显示在新位置但触摸区域还在旧位置。

**清掉一条无归属的残留 javadoc**（描述 `settle`，实际挂在 `persistPosition` 上方）。

## 第三批：性能与规范

**诊断日志按可调试位门控**。新增 `HeaderAudit`，从首个 Context 缓存 debuggable 位。
`InlineAutofillRemoteContent` 那条原来在每次 layout pass 都打。

**同步写盘改异步**。`SystemAutoThemeCompat` 的 11 处 `commit()` 改 `apply()`。剩一处保留
`commit`：它需要布尔返回值判断迁移是否成功。

**强制转换加检查**。`HeaderActionSlot` 对 `candidateHolder` 的无检查转换。

**中文术语统一**：用户字典→用户词典、谷歌拼音→Google 拼音、分号改逗号。

## 新增门禁

`scripts/verify_comment_language.py`：源码注释必须是英文，字符串字面量放行。

## 还没做的

- `InlineAutofillCompat` 的 13 处无条件日志。`generate_inline_autofill_smali.py` 依赖
  `work/inline-autofill-synthetic-provider/libs/classes.jar`，这个文件没有任何一步生成，
  脚本跑不了（2026-10-12 的交接记录里就记过）。改了源码没法重新生成 smali，只能留着。
- 悬浮键盘的静态 View 引用泄漏、`FloatingAccessPointHandler` 的静态注册。
- 设置页的主题向导旋转丢裁剪、进程重建丢编辑状态、预览旧回调覆盖。
- `freezeDrawable` 每次分配 Bitmap、`applyDynamicFunctionIcon` 无负缓存。

## 一个已存的坑

`verify_paired_punctuation.py` 在 `work/floating-f-build/full/decoded` 上会报「the feature
must default to enabled」。改动前就这样，与本次无关——那个解码树的 `bools.xml` 不完整。
它要的是最终 APK 的解码树。

## 其他值得记的

- `dictsafety` 把 `rimesync` 列为共享源码，改了 rimesync 必须按 rimesync → dictsafety
  的顺序重新生成，否则门禁会循环报过期。
- mtime 门禁会被 `git checkout` 误伤：恢复文件会更新 mtime 但内容没变。确认 `git diff`
  为空后 `touch` 生成物即可。
