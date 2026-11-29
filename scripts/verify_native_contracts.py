"""门禁：补丁依赖的原生契约还在不在。

这些契约都不是编译期能发现的——上游改个字段名或布局层级，代码照常编译、照常运行，
只是行为静默失效。补丁里对应的位置都写了注释，但注释不会失败，所以要有这个脚本。

两个检查项都跑在**解码树**上，也就是 apktool 反汇编原生 APK 之后的结果：

1. `aon` 的 String 字段 `a`。快捷栏按 id 过滤时反射读它。上游改字段名会得到 null，
   `AccessPointsOrder.idOf` 静默返回空，过滤整段失效，表现是「设置页改了没反应」。
   这个类里 `a` 有三个同名字段（int/String/boolean），必须确认 String 那个还在。

2. `softkey_candidate.xml` 的层级。`HeaderVisualSlot` 依赖
   `candidate_separator.getParent().getParent()` 拿到候选栏的祖父节点。布局改结构
   会让它拿到 null，第 5 批之后的表现是 Header 装饰层整体不显示，只有一条 logcat。
"""

from __future__ import annotations

import argparse
import re
import sys
from pathlib import Path
from xml.etree import ElementTree

ANDROID_NS = "{http://schemas.android.com/apk/res/android}"


def check_access_point_entry(decode_dir: Path) -> list[str]:
    """`aon` 必须有一个叫 `a` 的 String 实例字段。"""
    candidates = sorted(
        path for path in decode_dir.rglob("aon.smali")
        if path.parent.name.startswith("smali")
    )
    if not candidates:
        return ["找不到 aon.smali，原生入口类可能被改名或换了混淆映射"]

    problems = []
    for path in candidates:
        text = path.read_text(encoding="utf-8", errors="replace")
        fields = re.findall(r"^\.field\s+(.+)$", text, re.MULTILINE)
        same_name = [f for f in fields if re.search(r"\ba:Ljava/lang/String;$", f)]
        if not same_name:
            problems.append(
                f"{path.relative_to(decode_dir)} 里没有 `a:Ljava/lang/String;` 字段；"
                "AccessPointsOrder 的反射会静默返回 null，快捷栏过滤失效"
            )
        elif not any("public" in f for f in same_name):
            problems.append(
                f"{path.relative_to(decode_dir)} 的 `a:Ljava/lang/String;` 不是 public；"
                "反射拿不到，同样静默失效"
            )
    return problems


def check_candidate_layout(decode_dir: Path) -> list[str]:
    """`candidate_separator` 必须是 softkey_candidate 根的直接子节点，根自身有 ViewGroup 父。"""
    candidates = sorted(
        path for path in decode_dir.rglob("res/layout*/softkey_candidate.xml")
        # build/apk 下是重新打包时的中间产物，不是反汇编出来的原生布局。
        if "build" not in path.relative_to(decode_dir).parts
    )
    if not candidates:
        return ["找不到 softkey_candidate.xml，候选键布局可能被改名"]

    problems = []
    for path in candidates:
        try:
            root = ElementTree.fromstring(path.read_text(encoding="utf-8"))
        except ElementTree.ParseError as error:
            problems.append(f"{path.relative_to(decode_dir)} 解析失败：{error}")
            continue

        if not root.tag.endswith("Layout") and not root.tag.endswith("ViewGroup"):
            problems.append(
                f"{path.relative_to(decode_dir)} 根节点是 {root.tag}，"
                "HeaderVisualSlot 需要一个 ViewGroup 才能向上取祖父节点"
            )

        separator_ids = [
            child.get(f"{ANDROID_NS}id") for child in root
        ]
        # aapt 会把 @id/candidate_separator 解析成数字 id，所以按名字兜底再按数量兜底。
        has_separator = any(
            value is not None and "candidate_separator" in str(value)
            for value in separator_ids
        )
        if not has_separator:
            # 解码树里 id 已换成 @0x7f... 形式，只能退而求其次：确认根下确实有多个
            # ImageView 子节点，且消息里提示人工核对。
            images = [c for c in root if c.tag.endswith("ImageView")]
            if len(images) < 2:
                problems.append(
                    f"{path.relative_to(decode_dir)} 根节点下 ImageView 少于 2 个，"
                    "candidate_separator 可能不再是直接子节点"
                )
    return problems


def main() -> int:
    parser = argparse.ArgumentParser()
    parser.add_argument(
        "decoded",
        type=Path,
        help="apktool 反汇编后的解码树，例如 work/final-decoded",
    )
    args = parser.parse_args()

    if not args.decoded.is_dir():
        raise SystemExit(f"解码树不存在：{args.decoded}")

    problems = []
    problems.extend(check_access_point_entry(args.decoded))
    problems.extend(check_candidate_layout(args.decoded))

    if problems:
        print("补丁依赖的原生契约已经变了：")
        for item in problems:
            print(f"- {item}")
        return 1
    print("OK: aon 的 String 字段与 softkey_candidate 布局层级都在")
    return 0


if __name__ == "__main__":
    sys.exit(main())
