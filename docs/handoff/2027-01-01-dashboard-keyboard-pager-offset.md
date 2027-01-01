# 手写入口在面板第二页重复显示第一页键盘（Issue #23）

## 问题

- Issue #23（2027-01-01，报告者 `NightFurySL2001`）：加入 14 键（TPlus；issue 中写作 16 键）后中文键盘入口变为 5 个，手写输入移到第二页；切到手写后按「中」打开面板，第二页只显示第一页的 4 个键盘，没有手写入口。
- 在 Pixel 10 Pro（Android 17）安装隔离测试包复现，截图 `work/issue22-device/84-dashboard-bug.png`。

## 根因

- 面板 `Dashboard` 继承 `PageableNonPrimeKeyboard`，内容由 `PageableSoftKeyListHolderView` 分页；`dashboard_page.xml` 为 2 列 2 行，每页固定 4 个入口。
- `PageableSoftKeyListHolderView$b.a(ViewGroup, int)` 通过 `SparseIntArray` 按页号读取该页首个软键在定义数组中的偏移。
- 面板重新打开时 `PageableSoftKeyListHolderView.d()` 清空偏移表，只写入第 0 页偏移 0；分页器 `Llk` 却保留上次所在页。
- 当前页为第 1 页时，适配器先创建第 1 页，再创建第 0 页。第 1 页查询 `get(1)` 得到 `SparseIntArray` 的默认值 0，于是复用前 4 个软键定义（26 键、9 键、14 键、笔画），手写定义没有落在该页。

## 修复

- 分支 `fix/dashboard-keyboard-pager-offset`，基于 `master` 的 `de0fddcb` 创建，与 Issue #22 分支独立。
- `scripts/apply_patches.py` 修改 `PageableSoftKeyListHolderView$b.a(ViewGroup, int)`：先用 `indexOfKey(page)` 判断偏移是否存在；存在时沿用 `get(page)`；不存在时按 `getMaxItemCountPerPage() * page` 计算并 `append` 写回偏移表，再交给原页面绑定逻辑。
- 不修改原生分页、滑动和触摸语义，不改变资源布局或页面容量；只补上重建页面时的偏移回退。
- 首次实现把 `if-ltz` 的跳转方向写反，导致键缺失时反而走 `get(page)`，真机复测仍复现缺陷；调试日志确认执行路径后改为缺失键进入计算分支。
- 回退公式以每页容量固定、前面各页均为满页为前提；Dashboard 页面为 2×2 固定容量，其他分页器正常路径由回调预填偏移，本次未改变其页面绑定逻辑。
- 新增 `scripts/verify_dashboard_pager_offset.py`：在源码补丁块与解码方法中检查 `indexOfKey`、`if-ltz` 缺失分支、`getMaxItemCountPerPage`、乘法、`append`、写回、标签配对和后续页面绑定调用，禁止残留调试日志与旧标签；已接入 `.github/workflows/build-release.yml` 的 `$gates` 数组。
- 解码检查不依赖固定标签名：DEX 重建后再反编译会把标签重命名为 `:cond_N`/`:goto_N`，门禁分别对补丁解码树 `work/issue23-build/decoded` 和最终 APK 重新解码树 `work/issue23-final-decoded` 复核通过，并对修复前的 Issue #22 解码树运行失败。

## 构建与门禁

- 从原始 APK 重新构建隔离包：`python work/audit_build.py work/issue23-build/ComebackGooglePinyinInput-arm64-v8a-2.2.7.1-issue23.apk --work work/issue23-build --version-name 2.2.7.1 --version-code 4520441`。
- 产物 30,904,832 字节，SHA-256 `223058dbbfb4411a906378f202554cb12d638f8cbc60333f5341c030ba5f72fd`；包名 `com.google.android.inputmethod.pinyin.floatingtest`，versionName `2.2.7.1`，versionCode `4520441`，Debug 审计签名；不含 Issue #22 修复。
- `verify_dashboard_pager_offset.py --decoded work/issue23-build/decoded`、`py_compile`、`verify_comment_language.py` 与 `git diff --check` 通过。

## 真机复测

- 设备 Pixel 10 Pro（Android 17，API 37，隔离测试包，未覆盖正式包）。
- 修复前：从手写打开面板切到 26 键，再打开面板滑到第二页，第二页显示 4 个键盘且无手写；截图 `work/issue22-device/84-dashboard-bug.png`。
- 报告步骤（当前手写 → 打开面板停在第二页且手写可见并高亮 → 切到其他键盘 → 再打开面板仍可在第二页返回手写）：修复后截图 `work/issue22-device/112-fix-reopen.png`、`work/issue22-device/116-dash-from-hw.png`；从第二页点击手写可返回手写输入，截图 `work/issue22-device/113-fix-qwerty.png`、`work/issue22-device/115-fix-back-hw.png`。
- 从 14 键（TPlus）打开面板滑到第二页，手写入口存在且可选中；截图 `work/issue22-device/117-tplus-selected.png`、`work/issue22-device/119-page2-from-tplus.png`、`work/issue22-device/120-back-hw-from-tplus.png`。
- 未验证：9 键、笔画、英文键盘状态下的 Dashboard、符号/表情/剪贴板等其他分页器和面板打开期间快照刷新未做真机运行；静态门禁只检查字节码形状与补丁脚本内容，不替代界面验证。符号/表情面板使用子类分页器并预填局部偏移，正常路径不进入本次回退分支。
- 测试结束后已恢复正式包为默认输入法，卸载 `com.google.android.inputmethod.pinyin.floatingtest` 与 `com.google.android.inputmethod.pinyin.floatingcardtest`。复核输出：`settings get secure default_input_method` 为 `com.google.android.inputmethod.pinyin.compat/com.google.android.inputmethod.pinyin.PinyinIME`，`ime list -s` 仅剩 `com.catchingnow.madamada/.ime.MadamadaInputMethodService` 与正式包，`pm list packages | grep pinyin` 仅返回 `com.google.android.inputmethod.pinyin.compat`，正式包版本保持 `2.2.7` / `4520440`；`/data/local/tmp` 中无本轮新增临时文件。

## 后续

- Issue #23 保持 OPEN；分支尚未合入 `master`，回复 issue 与合并等待仓库主本人授权。
- 报告者顺带提出的「可排序或关闭 14 键（TPlus）」属于新增能力，本轮未处理，需单独确认方案。
