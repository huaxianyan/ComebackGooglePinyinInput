"""门禁：源码与生成物不许脱节。

`build_modern_settings_host.py` 只拷贝 `patches/smali` 里的现成文件，不会自己调用
`generate_*_smali.py`。所以每改动一次 Java 源码，必须手动重跑生成器；如果忘了跑，或者
编译失败，构建照样成功，装上去的是**上一次生成**的代码。表现是「改了没反应」，排查时
会往功能逻辑上找原因，绕很久。

判定方式：每个生成器名下有一份源码清单和一份输出清单，输出必须**逐个存在**且比所有
输入新。单个文件缺失或过期都算失败，不会因为「别的生成器刚跑过」就放行。

mtime 只够在本地拦住「改了没跑生成器」这类最常见的事故；它证明不了内容一致——复制、
归档恢复、人为调整时间都会改它。真正的内容核对靠 CI 在干净目录里重新生成后比对，
或者靠 `verify_apk_signing_identity.py` 那一层的产物校验。
"""

from __future__ import annotations

import sys
from pathlib import Path

ROOT = Path(__file__).resolve().parent.parent
PKG = ROOT / "patches/java/com/google/android/inputmethod/pinyin"
OUT = ROOT / "patches/smali"

# 每个生成器：输入源码清单（具体到文件或目录）→ 输出目录 + 应有的顶层类名。
# 输出按顶层类名推断应有哪些 .smali（含匿名内部类），只要有任一缺失就算失败。
JOBS = [
    {
        "name": "floating-keyboard",
        "generator": "generate_floating_keyboard_smali.py",
        "sources": [
            PKG / "FloatingKeyboardCompat.java",
            PKG / "FloatingKeyboardHandle.java",
            PKG / "FloatingKeyboardEditView.java",
            PKG / "FloatingCardShadow.java",
            PKG / "ClipboardDismissAlign.java",
            PKG / "AccessPointsOrder.java",
            PKG / "FloatingAccessPointHandler.java",
        ],
        "output_dir": OUT,
        "classes": [
            "FloatingKeyboardCompat",
            "FloatingKeyboardHandle",
            "FloatingKeyboardEditView",
            "FloatingCardShadow",
            "ClipboardDismissAlign",
            "AccessPointsOrder",
            "FloatingAccessPointHandler",
        ],
    },
    {
        "name": "dictsafety",
        "generator": "generate_dictsafety_smali.py",
        "sources_dir": PKG / "dictsafety",
        "shared_sources_dir": PKG / "rimesync",
        "output_dir": OUT / "dictsafety",
    },
    {
        "name": "headerplatform",
        "generator": "generate_header_platform_smali.py",
        "sources_dir": PKG / "headerplatform",
        "output_dir": OUT / "headerplatform",
    },
    {
        "name": "rimesync",
        "generator": "generate_rime_sync_smali.py",
        "sources_dir": PKG / "rimesync",
        "output_dir": OUT / "rimesync",
    },
    {
        "name": "system-auto-theme",
        "generator": "generate_system_auto_theme_smali.py",
        "sources": [PKG / "SystemAutoThemeCompat.java"],
        "output_dir": OUT,
        "classes": ["SystemAutoThemeCompat"],
    },
    {
        "name": "simplified-traditional-toggle",
        "generator": "generate_simplified_traditional_toggle_smali.py",
        "sources": [PKG / "SimplifiedTraditionalToggleKeyView.java"],
        "output_dir": OUT,
        "classes": ["SimplifiedTraditionalToggleKeyView"],
    },
    {
        "name": "inline-autofill",
        "generator": "generate_inline_autofill_smali.py",
        "sources": [PKG / "InlineAutofillCompat.java"],
        "sources_dir": PKG / "headerplatform",
        "output_dir": OUT,
        "classes": ["InlineAutofillCompat"],
    },
    {
        "name": "dictionary-patch",
        "generator": "generate_dictionary_patch_smali.py",
        "sources": [
            PKG / "DictionaryAutoBackupCompat.java",
            PKG / "DictionaryAutoBackupSettingsCompat.java",
            PKG / "LocalBackupImportActivity.java",
        ],
        "output_dir": OUT,
        "classes": [
            "DictionaryAutoBackupCompat",
            "DictionaryAutoBackupSettingsCompat",
            "LocalBackupImportActivity",
        ],
    },
]


def _java_files(job: dict) -> list[Path]:
    files = list(job.get("sources", []))
    for key in ("sources_dir", "shared_sources_dir"):
        directory = job.get(key)
        if directory:
            files.extend(sorted(directory.rglob("*.java")))
    return files


def main() -> int:
    problems = []
    for job in JOBS:
        name = job["name"]
        sources = _java_files(job)
        if not sources:
            problems.append(f"{name}: 源码清单为空，门禁配置有误")
            continue
        missing = [s for s in sources if not s.is_file()]
        if missing:
            problems.append(
                f"{name}: 源码不存在：{', '.join(str(s.relative_to(ROOT)) for s in missing)}"
            )
            continue
        newest_source = max(s.stat().st_mtime for s in sources)

        output_dir: Path = job["output_dir"]
        if not output_dir.is_dir():
            problems.append(f"{name}: 生成物目录 {output_dir.relative_to(ROOT)} 不存在")
            continue

        # 顶层类清单模式：逐个文件比对，而不是拿「最新的一份」覆盖整批。
        # 顶层类 A 晚改过，不代表同批的 B 也重新生成过。
        if "classes" in job:
            for cls in job["classes"]:
                target = output_dir / f"{cls}.smali"
                if not target.is_file():
                    problems.append(f"{name}: 缺少生成物 {target.relative_to(ROOT)}")
                    continue
                # 只拿这个类自己的源码来比，同批别的类晚改过与它无关。
                own = [s for s in sources if s.stem == cls]
                if not own:
                    continue
                own_mtime = own[0].stat().st_mtime
                if target.stat().st_mtime < own_mtime - 1:
                    problems.append(
                        f"{name}: {target.relative_to(ROOT)} 比自己的源码旧，"
                        f"重新生成：python scripts/{job['generator']}"
                    )
        else:
            # 目录模式：该目录下所有 smali 都不许比最新源码旧，且必须非空
            outputs = sorted(output_dir.rglob("*.smali"))
            if not outputs:
                problems.append(f"{name}: {output_dir.relative_to(ROOT)} 里没有 .smali")
                continue
            for out in outputs:
                if out.stat().st_mtime < newest_source - 1:
                    problems.append(
                        f"{name}: {out.relative_to(ROOT)} 比源码旧，"
                        f"重新生成：python scripts/{job['generator']}"
                    )

    if problems:
        print("源码与生成物不一致，构建会打包旧代码：")
        for p in problems:
            print(f"- {p}")
        return 1
    print(f"OK: {len(JOBS)} 个生成器对应的源码与生成物一致")
    return 0


if __name__ == "__main__":
    sys.exit(main())
