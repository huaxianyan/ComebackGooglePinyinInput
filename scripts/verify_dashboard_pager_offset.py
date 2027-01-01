#!/usr/bin/env python3
"""Verify the dashboard pager fallback offset for recreated pages."""

from __future__ import annotations

import argparse
import re
from pathlib import Path

ROOT = Path(__file__).resolve().parents[1]
ADAPTER = (
    "smali/com/google/android/apps/inputmethod/libs/framework/keyboard/widget/"
    "PageableSoftKeyListHolderView$b.smali"
)


def require_count(text: str, value: str, expected: int, label: str) -> None:
    actual = text.count(value)
    if actual != expected:
        raise RuntimeError(
            f"{label}: expected {expected} occurrences of {value!r}, found {actual}"
        )


def verify_sources() -> None:
    patcher = (ROOT / "scripts/apply_patches.py").read_text(encoding="utf-8")
    marker = "    pageable_soft_keys_adapter = decoded / ("
    if marker not in patcher:
        raise RuntimeError("missing dashboard pager patch block")
    block = patcher.split(marker, 1)[1].split("    # Let the scrolling child", 1)[0]
    require_count(
        block,
        "if-ltz v4, :cond_page_offset_missing",
        1,
        "missing-key branch",
    )
    require_count(
        block,
        "Landroid/util/SparseIntArray;->indexOfKey(I)I",
        1,
        "offset lookup",
    )
    require_count(
        block,
        "keyboard/widget/ISoftKeyViewsPage;->getMaxItemCountPerPage()I",
        1,
        "page capacity lookup",
    )
    require_count(
        block,
        "Landroid/util/SparseIntArray;->append(II)V",
        1,
        "offset cache write",
    )
    require_count(block, "goto :cond_page_offset_loaded", 1, "stored offset path")
    for forbidden in ("cond_page_offset_stored", "PagerFix", "Log;"):
        if forbidden in block:
            raise RuntimeError(f"stale dashboard pager patch content: {forbidden}")


def verify_decoded(decoded: Path) -> None:
    path = decoded / ADAPTER
    if not path.is_file():
        raise RuntimeError(f"missing paginated holder adapter: {path}")
    text = path.read_text(encoding="utf-8")
    if "PagerFix" in text:
        raise RuntimeError("debug logging must not remain in the adapter")
    method_match = re.search(
        r"\.method public final a\(Landroid/view/ViewGroup;I\)Ljava/lang/Object;"
        r".*?\.end method",
        text,
        re.S,
    )
    if method_match is None:
        raise RuntimeError("missing paginated holder adapter page method")
    method = re.sub(r"(?m)^\s*\.line \d+\s*$", "", method_match.group(0))
    require_count(method, ".locals 5", 1, "adapter locals")
    require_count(method, "Landroid/util/Log;", 0, "adapter logging")
    pattern = re.compile(
        r"invoke-virtual \{v3, p2\}, Landroid/util/SparseIntArray;->indexOfKey\(I\)I\s+"
        r"move-result v4\s+"
        r"if-ltz v4, (?P<missing>:[A-Za-z0-9_]+)\s+"
        r"invoke-virtual \{v3, p2\}, Landroid/util/SparseIntArray;->get\(I\)I\s+"
        r"move-result v3\s+"
        r"goto (?P<loaded>:[A-Za-z0-9_]+)\s+"
        r"(?P=missing)\s+"
        r"invoke-interface \{v0\}, Lcom/google/android/apps/inputmethod/libs/framework/"
        r"keyboard/widget/ISoftKeyViewsPage;->getMaxItemCountPerPage\(\)I\s+"
        r"move-result v4\s+"
        r"mul-int/2addr v4, p2\s+"
        r"invoke-virtual \{v3, p2, v4\}, "
        r"Landroid/util/SparseIntArray;->append\(II\)V\s+"
        r"move v3, v4\s+"
        r"(?P=loaded)\s+"
        r"invoke-virtual \{v2, p2, v0, v3\}, "
        r"Lcom/google/android/apps/inputmethod/libs/framework/keyboard/widget/"
        r"PageableSoftKeyListHolderView;->a\("
        r"ILcom/google/android/apps/inputmethod/libs/framework/keyboard/widget/"
        r"ISoftKeyViewsPage;I\)Ljava/lang/Runnable;"
    )
    if len(pattern.findall(method)) != 1:
        raise RuntimeError(
            "decoded adapter must fall back to page capacity only when the "
            "stored offset is missing"
        )


def main() -> None:
    parser = argparse.ArgumentParser()
    parser.add_argument("decoded", type=Path, nargs="?")
    args = parser.parse_args()
    verify_sources()
    if args.decoded is not None:
        verify_decoded(args.decoded)
    print("Dashboard pager offset fallback verified")


if __name__ == "__main__":
    main()
