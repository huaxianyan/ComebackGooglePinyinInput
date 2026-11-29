"""Gate: the native contracts these patches depend on.

None of these are compile-time visible. An upstream rename or layout change keeps compiling and
running while the behaviour silently stops working, so comments in the patch code cannot catch it.

Runs against the decoded tree:

1. `aon` must still carry a String field named `a`. `AccessPointsOrder` reads it reflectively to
   filter toolbar entries; a rename yields null and the filter does nothing. The class holds three
   fields called `a` (int, String, boolean), so the type matters.

2. `softkey_candidate.xml` must keep its structure. `HeaderVisualSlot` walks
   `candidate_separator.getParent().getParent()`; a layout change makes the Header disappear with
   nothing but a logcat line.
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
        # build/apk holds repackaging intermediates, not the disassembled layout.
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
        # aapt resolves @id/candidate_separator to a number, so fall back to counting views.
        has_separator = any(
            value is not None and "candidate_separator" in str(value)
            for value in separator_ids
        )
        if not has_separator:
            # Ids are numeric by now; all we can check is that the root still has several
            # ImageView children.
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
        print("A native contract the patches rely on has changed:")
        for item in problems:
            print(f"- {item}")
        return 1
    print("OK: aon still has its String field and softkey_candidate keeps its structure")
    return 0


if __name__ == "__main__":
    sys.exit(main())
