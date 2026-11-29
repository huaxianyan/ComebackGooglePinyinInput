"""把快捷入口的开关和顺序接到原生实现上。

自建那一行已经废弃：原生 bar 的布局、点击和动画都更稳，改列表就够了。

`AccessPointsManager` 用两组字段描述入口：`a:` 那组是注册进来的全量（`a(Laon;)V` 往末尾
追加），`b:` 那组是每次渲染前按当前状态重建的成品。只改 `a:` 没有用——重建会在后面把它
覆盖掉，所以要在重建完成、正要交给 `AccessPointsBar` 的那一刻动手。

挂两处，各管一端：

- `AccessPointsManager.<init>`：进程启动，把配置文件里超量的入口收敛掉并写回
- `AccessPointsBar;->a(List)I`：每次渲染，把列表按上限截断

工具栏只在**展开**时走渲染那个方法，折叠态不重绘。验证行为必须先展开快捷栏，
否则看到的永远是上一次留下的视图。
"""

from pathlib import Path

COMPAT = "Lcom/google/android/inputmethod/pinyin/AccessPointsOrder;"
NL = chr(10)

BAR = (
    "smali/com/google/android/apps/inputmethod/libs/framework/keyboard/widget/"
    "AccessPointsBar.smali"
)
ACTIVATED = (
    "    invoke-virtual {v4, v2}, "
    "Lcom/google/android/apps/inputmethod/libs/framework/keyboard/SoftKeyView;->"
    "setActivated(Z)V"
)
# 图标位是复用的。某个入口被当成「当前项」时会连带被隐藏，之后这个位置复用来放别的入口时
# 没有谁负责改回来，于是列表里有它、位置也在，就是画不出来。完整渲染时逐个置为可见。
SHOW = NL.join(
    [
        "    invoke-virtual {v4, v2}, "
        "Lcom/google/android/apps/inputmethod/libs/framework/keyboard/SoftKeyView;->"
        "setVisibility(I)V",
        "",
    ]
)

BAR_SIGNATURE = ".method public final a(Ljava/util/List;)I"
# 方法原本声明 9 个局部寄存器（v0-v8）。多留一个 v9 专门装 context，
# 不碰原生正在用的任何一个。
BAR_LOCALS = "    .locals 9"
BAR_LOCALS_WITH_SPARE = "    .locals 10"
BAR_HOOK = NL.join(
    [
        "    invoke-virtual {p0}, Landroid/view/View;->getContext()Landroid/content/Context;",
        "",
        "    move-result-object v9",
        "",
        f"    invoke-static {{v9, p1}}, {COMPAT}->"
        "apply(Landroid/content/Context;Ljava/util/List;)V",
        "",
        "",
    ]
)
# 上一版的三参数钩子指向已经删掉的方法，在它旁边再插一个会在渲染时 NoSuchMethodError。
BAR_STALE = "Ljava/util/Set;)V"

MANAGER = (
    "smali/com/google/android/apps/inputmethod/libs/framework/core/AccessPointsManager.smali"
)
MANAGER_INIT_SIGNATURE = (
    ".method public constructor <init>(Landroid/content/Context;"
    "Lcom/google/android/apps/inputmethod/libs/framework/core/AccessPointsManager$Delegate;"
    "Lcom/google/android/apps/inputmethod/libs/framework/core/IAccessPointOneTapFeatureProvider;)V"
)
# 构造时不额外占寄存器：p1 就是 context。
MANAGER_INIT_HOOK = NL.join(
    [
        f"    invoke-static {{p1}}, {COMPAT}->normalizeNow(Landroid/content/Context;)V",
        "",
        "",
    ]
)


def apply_floating_toolbar(decoded: Path) -> None:
    # 图标修复与列表补丁互相独立，先跑；它自带幂等判断。
    _restore_icon_visibility(decoded)
    _hook_manager_init(decoded)
    _hook_bar(decoded)


def _hook_manager_init(decoded: Path) -> None:
    # 工具栏绘制那条路径拿不到可用的 context，改在管理器构造时就把配置文件修好：
    # 只要是这个进程起来，配置必然是合规的，后面谁怎么读都不会读到超量内容。
    path = decoded / MANAGER
    source = path.read_text(encoding="utf-8")
    if "->normalizeNow(" in source:
        return
    count = source.count(MANAGER_INIT_SIGNATURE)
    if count != 1:
        raise SystemExit(
            f"{MANAGER}: 构造函数签名应唯一，实际 {count} 处，拒绝猜测插入点"
        )
    spot = source.index(MANAGER_INIT_SIGNATURE)
    prologue = source.find("    .prologue", spot)
    if prologue < 0:
        raise SystemExit(f"{MANAGER}: 构造函数里找不到 .prologue")
    insert = source.index(chr(10), prologue) + 1
    path.write_text(source[:insert] + MANAGER_INIT_HOOK + source[insert:], encoding="utf-8")


def _hook_bar(decoded: Path) -> None:
    # 渲染入口。早期版本在这里读的是管理器的字段，但这是工具栏类，类型对不上，
    # 整个方法校验失败，输入法一启动就崩。context 从视图自己取，类型天然正确。
    path = decoded / BAR
    source = path.read_text(encoding="utf-8")
    if "->apply(Landroid/content/Context;Ljava/util/List;)V" in source:
        return
    if BAR_STALE in source:
        raise SystemExit(f"{BAR}: 解码目录里是旧版三参数钩子，请重新解码再打补丁")
    count = source.count(BAR_SIGNATURE)
    if count != 1:
        raise SystemExit(
            f"{BAR}: {BAR_SIGNATURE} 应唯一，实际 {count} 处，拒绝猜测插入点"
        )
    spot = source.index(BAR_SIGNATURE)
    end = source.index(".end method", spot)

    locals_spot = source.find(BAR_LOCALS, spot)
    if locals_spot < 0 or locals_spot > end:
        raise SystemExit(f"{BAR}: 找不到 a(List) 的 {BAR_LOCALS}，基础 APK 可能换了版本")
    source = (
        source[:locals_spot]
        + BAR_LOCALS_WITH_SPARE
        + source[locals_spot + len(BAR_LOCALS):]
    )

    prologue = source.find("    .prologue", spot)
    if prologue < 0:
        raise SystemExit(f"{BAR}: a(List) 里找不到 .prologue")
    insert = source.index(chr(10), prologue) + 1
    path.write_text(source[:insert] + BAR_HOOK + source[insert:], encoding="utf-8")


def _restore_icon_visibility(decoded: Path) -> None:
    path = decoded / BAR
    source = path.read_text(encoding="utf-8")
    if SHOW.strip() in source:
        return
    # The insertion relies on v4 holding the slot view and v2 holding zero, which only holds for
    # this one call. Inserting next to a different one would silently produce broken smali.
    count = source.count(ACTIVATED)
    if count != 1:
        raise SystemExit(
            f"{BAR}: setActivated(Z)V 调用应唯一，实际 {count} 处，拒绝猜测插入点"
        )
    spot = source.index(ACTIVATED) + len(ACTIVATED)
    path.write_text(source[:spot] + NL + SHOW + source[spot:], encoding="utf-8")
