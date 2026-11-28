"""把快捷入口的开关和顺序接到原生实现上。

自建那一行已经废弃：原生 bar 的布局、点击和动画都更稳，改列表就够了。

`AccessPointsManager` 用两组字段描述入口：`a:` 那组是注册进来的全量（`a(Laon;)V` 往末尾
追加），`b:` 那组是 `a(Z)V` 每次渲染前按当前状态重建的成品。只改 `a:` 没有用——重建会在
后面把它覆盖掉，所以钩子挂在重建完成、正要交给 `AccessPointsBar` 的那一刻，直接改 v0/v1。

挂点只有一个：`a(Z)V` 里 `AccessPointsBar;->a(List)` 之前。切换键盘、展开收起、改完设置
最后都会走到这次渲染，一处就够。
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

MANAGER = (
    "smali/com/google/android/apps/inputmethod/libs/framework/core/AccessPointsManager.smali"
)
MARKER = "AccessPointsOrder;->apply"
PROLOGUE = ".prologue"
CONTEXT_FIELD = (
    "Lcom/google/android/apps/inputmethod/libs/framework/core/AccessPointsManager;"
    "->a:Landroid/content/Context;"
)
LIST_FIELD = (
    "Lcom/google/android/apps/inputmethod/libs/framework/core/AccessPointsManager;"
    "->a:Ljava/util/List;"
)
SET_FIELD = (
    "Lcom/google/android/apps/inputmethod/libs/framework/core/AccessPointsManager;"
    "->a:Ljava/util/Set;"
)
REFRESH_SIGNATURE = ".method final a(Z)V"
TOGGLE_SIGNATURE = (
    ".method final a(Lcom/google/android/apps/inputmethod/libs/framework/core/Event;Z)V"
)
# 两个方法里紧跟 prologue 的常量初始化，钩子插在它们后面，原位置不再重复。
REFRESH_CONSTANTS = ("    const/4 v6, 0x0", "    const/4 v5, 0x1")
TOGGLE_CONSTANTS = ("    const/4 v5, 0x1", "    const/4 v4, 0x0")


def apply_floating_toolbar(decoded: Path) -> None:
    # 图标修复与列表补丁互相独立，先跑；它自带幂等判断。
    _restore_icon_visibility(decoded)

    path = decoded / MANAGER
    source = path.read_text(encoding="utf-8")
    if source.count(MARKER) >= 2:
        return

    source = _hook(source, REFRESH_SIGNATURE, REFRESH_CONSTANTS)
    source = _hook(source, TOGGLE_SIGNATURE, TOGGLE_CONSTANTS)
    path.write_text(source, encoding="utf-8")


def _hook(source: str, signature: str, constants) -> str:
    start = source.index(signature)
    prologue = source.index(PROLOGUE, start)
    end = prologue + len(PROLOGUE)

    hook = NL.join(
        [
            PROLOGUE,
            "",
            constants[0],
            "",
            constants[1],
            "",
            f"    iget-object v0, p0, {CONTEXT_FIELD}",
            "",
            f"    iget-object v1, p0, {LIST_FIELD}",
            "",
            f"    iget-object v2, p0, {SET_FIELD}",
            "",
            f"    invoke-static {{v0, v1, v2}}, {COMPAT}->"
            "apply(Landroid/content/Context;Ljava/util/List;Ljava/util/Set;)V",
        ]
    )

    tail = source[end:]
    dup = NL.join(["", constants[0], "", constants[1]])
    if tail.startswith(dup):
        tail = tail[len(dup):]
    return source[:prologue] + hook + tail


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
