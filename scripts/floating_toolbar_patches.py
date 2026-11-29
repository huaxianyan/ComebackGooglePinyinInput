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

import re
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

# 渲染点：管理器把重建好的列表交给工具栏那一刻。
# v0 是 List<aon>（入口对象，不是 id），v1 是同一批 id 的 Set。想按 id 过滤只能从对象上
# 反射读字段，见 AccessPointsOrder.idOf。挂到工具栏那边更糟——那里的列表同样是 aon 对象，
# 而且拿不到可用的 context。
CONTEXT_FIELD = (
    "Lcom/google/android/apps/inputmethod/libs/framework/core/AccessPointsManager;"
    "->a:Landroid/content/Context;"
)
RENDER_CONTEXT_FIELD = (
    ".field public final a:Landroid/content/Context;"
)
RENDER_ANCHOR = (
    "    invoke-virtual {v2, v0}, "
    "Lcom/google/android/apps/inputmethod/libs/framework/keyboard/widget/AccessPointsBar;"
    "->a(Ljava/util/List;)I"
)
# v7 在这个插入点不活跃（本方法里首次使用在更靠后的位置），借它装一下 context。
RENDER_HOOK = NL.join(
    [
        f"    iget-object v7, p0, {CONTEXT_FIELD}",
        "",
        f"    invoke-static {{v7, v0}}, {COMPAT}->"
        "apply(Landroid/content/Context;Ljava/util/List;)V",
        "",
        "",
    ]
)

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
    _hook_render(decoded)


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


def _hook_render(decoded: Path) -> None:
    path = decoded / MANAGER
    source = path.read_text(encoding="utf-8")
    if "AccessPointsOrder;->apply(Landroid/content/Context;Ljava/util/List;)V" in source:
        return
    count = source.count(RENDER_ANCHOR)
    if count != 1:
        raise SystemExit(
            f"{MANAGER}: AccessPointsBar;->a(List) 调用应唯一，实际 {count} 处，"
            "拒绝猜测插入点"
        )
    spot = source.index(RENDER_ANCHOR)

    # 钩子借两样东西，缺一样就会产出校验不过的 smali，表现是「一展开就崩」：
    # 上下文来自管理器自己的字段，暂存寄存器来自本方法的 .locals 余量。
    if RENDER_CONTEXT_FIELD not in source:
        raise SystemExit(f"{MANAGER}: 找不到 Context 字段，钩子拿不到 context")
    method_start = source.rindex(".method", 0, spot)
    locals_match = re.search(r"\.locals (\d+)", source[method_start:spot])
    if not locals_match or int(locals_match.group(1)) < 8:
        raise SystemExit(
            f"{MANAGER}: a(Z)V 的 .locals 不足 8 个，v7 不可用，拒绝产出会崩的 smali"
        )

    path.write_text(source[:spot] + RENDER_HOOK + source[spot:], encoding="utf-8")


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
