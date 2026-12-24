#!/usr/bin/env python3
"""Audit Android APK native libraries for 16 KiB page-size readiness.

This dependency-free check reports APK storage/alignment and every ELF PT_LOAD
segment. It does not claim that changing p_align alone can repair an ELF file.
"""

from __future__ import annotations

import argparse
import struct
import sys
import zipfile
from dataclasses import dataclass
from pathlib import Path

from rewrite_elf_16kb import LIBRARY_SPECS, PAGE_16K, PT_LOAD, PT_GNU_RELRO

PT_DYNAMIC = 2
DT_NULL = 0
DT_RELRSZ = 35
DT_RELR = 36
DT_RELRENT = 37
DT_ANDROID_REL = 0x6000000F
DT_ANDROID_RELSZ = 0x60000010
DT_ANDROID_RELA = 0x60000011
DT_ANDROID_RELASZ = 0x60000012
DT_ANDROID_RELR = 0x6FFFE000
DT_ANDROID_RELRSZ = 0x6FFFE001
DT_ANDROID_RELRENT = 0x6FFFE003
PACKED_RELOCATION_TAGS = frozenset({
    DT_RELRSZ,
    DT_RELR,
    DT_RELRENT,
    DT_ANDROID_REL,
    DT_ANDROID_RELSZ,
    DT_ANDROID_RELA,
    DT_ANDROID_RELASZ,
    DT_ANDROID_RELR,
    DT_ANDROID_RELRSZ,
    DT_ANDROID_RELRENT,
})
REQUIRE_RELRO = {*LIBRARY_SPECS, "libpinyin_data_bundle.so", "libandroidx.graphics.path.so"}
SHF_WRITE = 0x1
SHF_ALLOC = 0x2
ELFCLASS64 = 2
ELFDATA2LSB = 1
EM_AARCH64 = 183


@dataclass(frozen=True)
class LoadSegment:
    index: int
    flags: int
    offset: int
    vaddr: int
    filesz: int
    memsz: int
    align: int


def parse_load_segments(data: bytes, name: str) -> tuple[int, list[LoadSegment]]:
    if len(data) < 64 or data[:4] != b"\x7fELF":
        raise ValueError(f"{name}: not an ELF file")
    if data[4] != ELFCLASS64 or data[5] != ELFDATA2LSB:
        raise ValueError(f"{name}: expected little-endian ELF64")

    machine = struct.unpack_from("<H", data, 18)[0]
    phoff = struct.unpack_from("<Q", data, 32)[0]
    phentsize = struct.unpack_from("<H", data, 54)[0]
    phnum = struct.unpack_from("<H", data, 56)[0]
    if phentsize < 56:
        raise ValueError(f"{name}: invalid program-header entry size {phentsize}")
    if phoff + phentsize * phnum > len(data):
        raise ValueError(f"{name}: program-header table exceeds file")

    loads: list[LoadSegment] = []
    for index in range(phnum):
        pos = phoff + index * phentsize
        p_type, p_flags, p_offset, p_vaddr, _p_paddr, p_filesz, p_memsz, p_align = (
            struct.unpack_from("<IIQQQQQQ", data, pos)
        )
        if p_type == PT_LOAD:
            loads.append(
                LoadSegment(index, p_flags, p_offset, p_vaddr, p_filesz, p_memsz, p_align)
            )
    if not loads:
        raise ValueError(f"{name}: no PT_LOAD segments")
    return machine, loads


def qpr2_relro_errors(data: bytes, loads: list[LoadSegment]) -> list[str]:
    """Mirror Android 17 QPR2 libelfpolicy for parsed ELF64 inputs."""
    phoff, shoff = struct.unpack_from("<QQ", data, 32)
    phsize, phnum, shsize, shnum = struct.unpack_from("<HHHH", data, 54)
    sections = [struct.unpack_from("<IIQQQQIIQQ", data, shoff + i * shsize) for i in range(shnum)]
    ordered = sorted(loads, key=lambda load: load.vaddr)
    limits = [load.vaddr for load in ordered[1:]] + [(1 << 64) - 1]

    def contained(start: int, end: int) -> list[tuple[int, ...]]:
        return sorted((s for s in sections if start <= s[3] and s[3] + s[5] <= end), key=lambda s: s[3])

    errors = []
    for i in range(phnum):
        kind, _, _, start, _, _, size, _ = struct.unpack_from("<IIQQQQQQ", data, phoff + i * phsize)
        if kind != PT_GNU_RELRO:
            continue
        if not size:
            errors.append(f"RELRO[{i}] has zero memory size")
            continue
        end = start + size
        # QPR2 uses the next LOAD start, allowing linker padding beyond the current LOAD.
        load = next((s for s, limit in zip(ordered, limits) if s.vaddr <= start and end <= limit), None)
        if load is None:
            continue
        if not load.memsz:
            errors.append(f"RELRO[{i}] has an empty containing LOAD")
            continue
        limit = load.vaddr + load.memsz
        if contained(start, end) == contained(load.vaddr, limit):
            continue
        if start != load.vaddr and start % PAGE_16K:
            errors.append(f"RELRO[{i}] start {start:#x} is neither LOAD start nor 16 KiB aligned")
        if end != limit and end % PAGE_16K:
            errors.append(f"RELRO[{i}] end {end:#x} is neither LOAD end nor 16 KiB aligned")
    return errors


def qpr2_min_alignment_errors(data: bytes) -> list[str]:
    """Mirror QPR2 CheckProgramHeaderAlignment and FixMinAlignFor16KiB."""
    phoff, _shoff = struct.unpack_from("<QQ", data, 32)
    phsize, phnum = struct.unpack_from("<HH", data, 54)
    phdrs = [struct.unpack_from("<IIQQQQQQ", data, phoff + i * phsize) for i in range(phnum)]
    ordered_loads = [p for p in phdrs if p[0] == PT_LOAD]
    valid_aligns = [p[7] for p in ordered_loads if p[7] > 1 and (p[7] & (p[7] - 1)) == 0]
    min_align = min([PAGE_16K, *valid_aligns])
    initial_align = min_align
    relros = [p for p in phdrs if p[0] == PT_GNU_RELRO]
    relro_min_align = 0
    if len(relros) <= 1 and relros:
        relro = relros[0]
        for load in ordered_loads:
            if load[3] != relro[3]:
                continue
            if load[6] <= relro[6]:
                relro_min_align = 0
            else:
                end = relro[3] + relro[6]
                lowbit = end & -end if end else 0
                relro_min_align = lowbit if lowbit >= 0x1000 else 0
            break
    if relro_min_align:
        min_align = min(min_align, relro_min_align)
    if min_align < PAGE_16K:
        if initial_align >= PAGE_16K and 0x1000 <= relro_min_align < PAGE_16K:
            return [
                f"RELRO end resolves program alignment to 0x{min_align:x}, "
                "smaller than 16 KiB page size"
            ]
        return [f"resolved program alignment 0x{min_align:x} is smaller than 16 KiB page size"]

    prev_load_end = 0
    for load in ordered_loads:
        page_start = load[3] & ~(PAGE_16K - 1)
        if prev_load_end > page_start:
            return [
                f"PT_LOAD pages overlap under 16 KiB pages: previous end 0x{prev_load_end:x} "
                f"> page start 0x{page_start:x}"
            ]
        prev_load_end = load[3] + load[6]
    return []


def packed_relocation_errors(data: bytes) -> list[str]:
    """Reject packed relocations that the RELA-oriented layout audit does not inspect."""
    phoff, _shoff = struct.unpack_from("<QQ", data, 32)
    phsize, phnum = struct.unpack_from("<HH", data, 54)
    if phsize < 56 or phoff + phsize * phnum > len(data):
        raise ValueError("invalid program-header table")
    found_dynamic = False
    found_packed = False
    for index in range(phnum):
        p_type, _flags, p_offset, _vaddr, _paddr, p_filesz, _memsz, _align = (
            struct.unpack_from("<IIQQQQQQ", data, phoff + index * phsize)
        )
        if p_type != PT_DYNAMIC:
            continue
        found_dynamic = True
        if p_offset + p_filesz > len(data):
            raise ValueError("dynamic segment exceeds file")
        if p_filesz < 16 or p_filesz % 16:
            return ["PT_DYNAMIC has an invalid size"]
        for pos in range(p_offset, p_offset + p_filesz, 16):
            tag, _value = struct.unpack_from("<QQ", data, pos)
            if tag == DT_NULL:
                break
            if tag in PACKED_RELOCATION_TAGS:
                found_packed = True
                break
        if found_packed:
            break
    if not found_dynamic:
        return ["PT_DYNAMIC segment is missing"]
    if found_packed:
        return ["packed relocations (DT_RELR/DT_ANDROID_REL*) are not covered by this audit"]
    return []


def audit_relro_layout(data: bytes, name: str) -> tuple[bool, list[str]]:
    """Check that 16 KiB RELRO rounding neither covers writable data nor
    abandons a section explicitly linked as .data.rel.ro.
    """
    phoff = struct.unpack_from("<Q", data, 32)[0]
    shoff = struct.unpack_from("<Q", data, 40)[0]
    phentsize, phnum = struct.unpack_from("<HH", data, 54)
    shentsize, shnum, shstrndx = struct.unpack_from("<HHH", data, 58)
    if shentsize < 64 or shoff + shentsize * shnum > len(data):
        raise ValueError(f"{name}: invalid section-header table")

    relros: list[tuple[int, int]] = []
    loads: list[tuple[int, int]] = []
    for index in range(phnum):
        values = struct.unpack_from("<IIQQQQQQ", data, phoff + index * phentsize)
        if values[0] == PT_GNU_RELRO:
            relros.append((values[3], values[3] + values[6]))
        elif values[0] == PT_LOAD:
            loads.append((values[3], values[3] + values[6]))

    if not relros:
        return Path(name).name not in REQUIRE_RELRO, ["no PT_GNU_RELRO"]
    if shstrndx >= shnum:
        raise ValueError(f"{name}: invalid shstrndx")
    shstr = struct.unpack_from("<IIQQQQIIQQ", data, shoff + shstrndx * shentsize)
    shstr_data = data[shstr[4] : shstr[4] + shstr[5]]

    sections: list[tuple[str, int, int, int, int]] = []
    for index in range(shnum):
        section = struct.unpack_from("<IIQQQQIIQQ", data, shoff + index * shentsize)
        name_offset = section[0]
        end = shstr_data.find(b"\0", name_offset)
        section_name = (
            shstr_data[name_offset:end].decode("utf-8", "replace")
            if 0 <= name_offset < len(shstr_data) and end >= 0
            else f"<section-{index}>"
        )
        sections.append((section_name, section[3], section[3] + section[5], section[2], section[1]))

    problems: list[str] = []
    loads.sort()
    for start, end in relros:
        # QPR2 skips an uncontained RELRO. Reject it independently in the project audit.
        if not any(lo <= start < hi and (i + 1 == len(loads) or end <= loads[i + 1][0])
                   for i, (lo, hi) in enumerate(loads)):
            problems.append(f"RELRO [{start:#x},{end:#x}) outside LOAD or crossing the next LOAD")
        rounded_end = (end + PAGE_16K - 1) // PAGE_16K * PAGE_16K
        for section_name, section_start, section_end, flags, _section_type in sections:
            if section_end <= section_start or not (flags & SHF_ALLOC and flags & SHF_WRITE):
                continue
            if section_name in (".data", ".bss") and section_start < end and section_end > start:
                problems.append(f"RELRO covers mutable {section_name}")
            if section_start < rounded_end and section_end > end:
                problems.append(
                    f"16 KiB RELRO rounding [{end:#x},{rounded_end:#x}) overlaps "
                    f"{section_name} [{section_start:#x},{section_end:#x})"
                )

    for section_name, section_start, section_end, flags, _section_type in sections:
        if section_name != ".data.rel.ro" or not (flags & SHF_ALLOC):
            continue
        if not any(start <= section_start and section_end <= end for start, end in relros):
            problems.append(
                f".data.rel.ro [{section_start:#x},{section_end:#x}) is not fully protected by PT_GNU_RELRO"
            )
    return not problems, problems or ["16 KiB RELRO rounding is safe"]


def zip_data_offset(apk_bytes: bytes, info: zipfile.ZipInfo) -> int:
    # Local header: signature + fixed 26 bytes followed by name and extra.
    pos = info.header_offset
    if apk_bytes[pos : pos + 4] != b"PK\x03\x04":
        raise ValueError(f"{info.filename}: invalid local ZIP header")
    name_len, extra_len = struct.unpack_from("<HH", apk_bytes, pos + 26)
    return pos + 30 + name_len + extra_len


def flags_text(flags: int) -> str:
    return "".join(("R" if flags & 4 else "-", "W" if flags & 2 else "-", "X" if flags & 1 else "-"))


def audit(apk: Path) -> int:
    apk_bytes = apk.read_bytes()
    failures = 0
    with zipfile.ZipFile(apk) as zf:
        libraries = [i for i in zf.infolist() if i.filename.startswith("lib/") and i.filename.endswith(".so")]
        if not libraries:
            print("No native libraries found", file=sys.stderr)
            return 2

        print(f"APK: {apk}")
        print(f"16 KiB threshold: 0x{PAGE_16K:x}")
        for info in libraries:
            data = zf.read(info)
            machine, loads = parse_load_segments(data, info.filename)
            data_offset = zip_data_offset(apk_bytes, info)
            stored = info.compress_type == zipfile.ZIP_STORED
            elf_ready = all(seg.align >= PAGE_16K for seg in loads)
            header_congruent = all(
                seg.align > 0 and seg.offset % seg.align == seg.vaddr % seg.align
                for seg in loads
            )
            page_16k_congruent = all(
                seg.offset % PAGE_16K == seg.vaddr % PAGE_16K for seg in loads
            )
            relro_ready, relro_details = audit_relro_layout(data, info.filename)
            qpr2_errors = qpr2_relro_errors(data, loads)
            qpr2_load_errors = qpr2_min_alignment_errors(data)
            dt_relr_errors = packed_relocation_errors(data)
            zip_ready = (not stored) or data_offset % PAGE_16K == 0
            ready = (
                machine == EM_AARCH64
                and elf_ready
                and header_congruent
                and page_16k_congruent
                and relro_ready
                and not qpr2_errors
                and not qpr2_load_errors
                and not dt_relr_errors
                and zip_ready
            )
            if not ready:
                failures += 1

            print()
            print(info.filename)
            print(f"  machine={machine} ({'AArch64' if machine == EM_AARCH64 else 'unexpected'})")
            print(
                f"  zip={'stored' if stored else 'compressed'} data_offset=0x{data_offset:x} "
                f"offset_mod_16k=0x{data_offset % PAGE_16K:x} zip_ready={zip_ready}"
            )
            for seg in loads:
                header_match = (
                    seg.align > 0 and seg.offset % seg.align == seg.vaddr % seg.align
                )
                page_16k_match = (
                    seg.offset % PAGE_16K == seg.vaddr % PAGE_16K
                )
                print(
                    f"  LOAD[{seg.index}] {flags_text(seg.flags)} "
                    f"off=0x{seg.offset:x} vaddr=0x{seg.vaddr:x} "
                    f"filesz=0x{seg.filesz:x} memsz=0x{seg.memsz:x} "
                    f"align=0x{seg.align:x} header_congruent={header_match} "
                    f"congruent_16k={page_16k_match}"
                )
            for detail in relro_details:
                print(f"  RELRO: {detail}")
            print(f"  RELRO_16K_SAFE={relro_ready}")
            for error in qpr2_errors:
                print(f"  QPR2: {error}")
            print(f"  QPR2_RELRO_OK={not qpr2_errors}")
            for error in qpr2_load_errors:
                print(f"  QPR2_LOAD: {error}")
            print(f"  QPR2_LOAD_OK={not qpr2_load_errors}")
            for error in dt_relr_errors:
                print(f"  DT_RELR: {error}")
            print(f"  DT_RELR_OK={not dt_relr_errors}")
            print(
                f"  ELF_16K_READY="
                f"{elf_ready and header_congruent and page_16k_congruent and relro_ready and not qpr2_errors and not qpr2_load_errors and not dt_relr_errors}"
            )
            print(f"  OVERALL_STATIC_READY={ready}")

    print()
    print(f"SUMMARY libraries={len(libraries)} failures={failures}")
    return 1 if failures else 0


def main() -> None:
    parser = argparse.ArgumentParser()
    parser.add_argument("apk", type=Path)
    args = parser.parse_args()
    raise SystemExit(audit(args.apk))


if __name__ == "__main__":
    main()
