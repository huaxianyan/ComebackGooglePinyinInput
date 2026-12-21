"""Wires the shortcut toggles and order into the stock implementation.

`AccessPointsManager` describes entries twice. The `a:` fields hold everything registered, with
`a(Laon;)V` appending; the `b:` fields hold the list rebuilt from current state before every
render. Editing `a:` alone is useless because the rebuild overwrites it, so the hook goes right
before the list is handed to `AccessPointsBar`.

Two hooks, one job each:

- `AccessPointsManager.<init>`: process start, fold an over-full config back and write it out
- `AccessPointsBar;->a(List)I`: every render, clamp the list to the limit

The bar only calls that render method when it is **expanded**; the collapsed strip does not
repaint. Verifying behaviour means expanding the shortcut bar first, otherwise what you see is
whatever the last render left behind.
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
# Slot views are reused. An entry used as "current" gets hidden along with its slot, and
# nothing turns it back on when the slot is reused for a different entry. Set visibility on
# every full render.
SHOW = NL.join(
    [
        "    invoke-virtual {v4, v2}, "
        "Lcom/google/android/apps/inputmethod/libs/framework/keyboard/SoftKeyView;->"
        "setVisibility(I)V",
        "",
    ]
)

# Render point: the rebuild list just before it reaches the bar. v0 is List<aon>, entry
# objects rather than ids, so filtering by id has to read a field reflectively; see
# AccessPointsOrder.idOf. Hooking inside the bar is worse: same objects, no usable context.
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
# v7 is dead at this point (first use is further down), so it can hold the context.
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
# No extra register needed: p1 already is the context.
MANAGER_INIT_HOOK = NL.join(
    [
        f"    invoke-static {{p1}}, {COMPAT}->normalizeNow(Landroid/content/Context;)V",
        "",
        "",
    ]
)


REGISTER_METHOD = ".method public final a(Laon;)V"


def apply_floating_toolbar(decoded: Path) -> None:
    # Independent of the list patch and idempotent on its own.
    _restore_icon_visibility(decoded)
    _hook_manager_init(decoded)
    _hook_registry(decoded)
    _hook_render(decoded)


def _hook_registry(decoded: Path) -> None:
    path = decoded / MANAGER
    source = path.read_text(encoding="utf-8")
    if "AccessPointsOrder;->registerEntry(Ljava/lang/Object;)V" in source:
        return
    count = source.count(REGISTER_METHOD)
    if count != 1:
        raise SystemExit(
            f"{MANAGER}: a(Laon;)V 应唯一，实际 {count} 处，拒绝猜测插入点"
        )
    spot = source.index(REGISTER_METHOD)
    locals_line = source.index("    .locals ", spot)
    line_end = source.index(chr(10), locals_line) + 1
    hook = (
        "    invoke-static {p1}, "
        "Lcom/google/android/inputmethod/pinyin/AccessPointsOrder;"
        "->registerEntry(Ljava/lang/Object;)V" + NL + NL
    )
    path.write_text(source[:line_end] + hook + source[line_end:], encoding="utf-8")


def _hook_manager_init(decoded: Path) -> None:
    # Fix the config during manager construction, before anything reads it. The render path
    # cannot supply a usable context, and by the time this returns the file is already sane.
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

    # The hook borrows two things. Missing either yields Smali that fails verification, which
    # shows up as a crash on expand: context from the manager field, a spare register from
    # this method's .locals.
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
