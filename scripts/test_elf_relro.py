"""Compare the 16 KiB transformation against the exact 2.2.3 legacy binaries."""
import contextlib
import hashlib
import io
import tempfile
import struct
import unittest
import zipfile
from pathlib import Path

from audit_elf_page_size import (
    audit,
    audit_relro_layout,
    packed_relocation_errors,
    parse_load_segments,
    qpr2_min_alignment_errors,
    qpr2_relro_errors,
)
from audit_elf_page_size import DT_ANDROID_REL, DT_ANDROID_RELA, DT_ANDROID_RELR, \
    DT_ANDROID_RELRENT, DT_ANDROID_RELRSZ, DT_ANDROID_RELASZ, DT_ANDROID_RELSZ, \
    DT_RELR, DT_RELRENT, DT_RELRSZ, PT_DYNAMIC
from rewrite_elf_16kb import (
    LIBRARY_SPECS,
    PT_GNU_RELRO,
    move_post_relro_data,
    pad_writable_load,
    shift_relro_prefix,
    transform,
)

ORIGINAL = Path(__file__).resolve().parents[1] / "original/google-pinyin-input-4.5.2.193126728-arm64-v8a.apk"
PREVIOUS = {
    "liben_data_bundle.so": "cd1eab5650dca5886c829a1c1f7e007ae336484d3606d4091b369b81c0cfcfa2",
    "libgnustl_shared.so": "13cf67db74ee9cb1ef11206e372e7be939bbe803c2704bc95c9d0f739b7b9f03",
    "libhmm_gesture_hwr_zh.so": "6a1c28be99ce3c43ef9bcc295089af020f3fc8303e5ef0b6f943a3e07c0c2fea",
    "libhwrword.so": "557ae6f6dca2d5d9cf33bb70629be3272954ee78d86749304b5f175999202158",
}


class RelroTest(unittest.TestCase):
    def test_release_delta(self):
        self.assertEqual(PREVIOUS.keys(), LIBRARY_SPECS.keys())
        with zipfile.ZipFile(ORIGINAL) as apk:
            for name, digest in PREVIOUS.items():
                with self.subTest(name=name):
                    spec = LIBRARY_SPECS[name]
                    raw = apk.read("lib/arm64-v8a/" + name)
                    data = transform(name, raw)
                    self.assertEqual(transform(name, data), data)
                    _, loads = parse_load_segments(data, name)
                    self.assertTrue(audit_relro_layout(data, name)[0])
                    self.assertEqual(qpr2_relro_errors(data, loads), [])
                    self.assertEqual(qpr2_min_alignment_errors(data), [])
                    extended = move_post_relro_data(
                        pad_writable_load(raw) if spec.pad_load_offset else raw, spec
                    )
                    self.assertEqual(shift_relro_prefix(extended, spec), data)
                    _, extended_loads = parse_load_segments(extended, name)
                    phoff = struct.unpack_from("<Q", extended, 32)[0]
                    size, count = struct.unpack_from("<HH", extended, 54)
                    pos, = (i for i in range(phoff, phoff + size * count, size)
                            if struct.unpack_from("<I", extended, i)[0] == PT_GNU_RELRO)
                    _, _, offset, start, _, filesz, memsz, _ = struct.unpack_from("<IIQQQQQQ", extended, pos)
                    shift = spec.relro_shift
                    if shift:
                        self.assertNotEqual(qpr2_min_alignment_errors(extended), [])
                        self.assertEqual(qpr2_relro_errors(extended, extended_loads), [])
                        shifted = bytearray(data)
                        new_pos = pos
                        _, _, new_offset, new_start, _, new_filesz, new_memsz, _ = struct.unpack_from(
                            "<IIQQQQQQ", shifted, new_pos
                        )
                        self.assertEqual(new_offset, offset + shift)
                        self.assertEqual(new_start, start + shift)
                        self.assertEqual(new_filesz, filesz)
                        self.assertEqual(new_memsz, memsz - shift)
                        self.assertEqual(new_start + new_filesz, spec.move_vaddr + shift)
                        self.assertEqual(new_memsz - new_filesz, spec.move_padding - shift)
                        self.assertEqual(
                            shifted[new_offset + new_filesz:new_offset + new_memsz],
                            bytes(spec.move_padding - shift),
                        )
                    else:
                        self.assertEqual(start + filesz, spec.move_vaddr)
                        self.assertEqual(memsz - filesz, spec.move_padding)
                        self.assertEqual(data[offset + filesz:offset + memsz], bytes(spec.move_padding))

                    previous = bytearray(extended)
                    struct.pack_into("<Q", previous, pos + 40, filesz)
                    self.assertEqual(hashlib.sha256(previous).hexdigest(), digest)
                    self.assertTrue(audit_relro_layout(previous, name)[0])
                    self.assertIn("end ", qpr2_relro_errors(previous, extended_loads)[0])
                    with self.assertRaises(RuntimeError):
                        transform(name, raw[:-1])

    def test_apk_exit_codes(self):
        name = "liben_data_bundle.so"
        path = "lib/arm64-v8a/" + name
        with zipfile.ZipFile(ORIGINAL) as apk:
            data = transform(name, apk.read(path))
        phoff = struct.unpack_from("<Q", data, 32)[0]
        size, count = struct.unpack_from("<HH", data, 54)
        pos, = (i for i in range(phoff, phoff + size * count, size)
                if struct.unpack_from("<I", data, i)[0] == PT_GNU_RELRO)
        with tempfile.TemporaryDirectory(dir=Path(__file__).resolve().parents[1]) as tmp:
            target = Path(tmp) / "test.apk"
            for stage, field, fmt, value, status in (
                ("control", pos, "I", PT_GNU_RELRO, 0),
                ("removed", pos, "I", 0, 1),
                ("old", pos + 40, "Q", struct.unpack_from("<Q", data, pos + 32)[0], 1),
                ("cross-load", pos + 16, "Q", 0x11000, 1),
                ("empty-load", phoff + size + 40, "Q", 0, 1),
            ):
                with self.subTest(stage=stage):
                    trial = bytearray(data)
                    struct.pack_into("<" + fmt, trial, field, value)
                    with zipfile.ZipFile(target, "w", zipfile.ZIP_DEFLATED) as out:
                        out.writestr(path, trial)
                    with contextlib.redirect_stdout(io.StringIO()):
                        self.assertEqual(audit(target), status)

    def test_qpr2_section_equivalence(self):
        data = bytearray(64 + 2 * 56 + 2 * 64)
        struct.pack_into("<6s", data, 0, b"\x7fELF\x02\x01")
        struct.pack_into("<QQ", data, 32, 64, 176)
        struct.pack_into("<HHHH", data, 54, 56, 2, 64, 2)
        struct.pack_into("<IIQQQQQQ", data, 64, 1, 6, 0, 0x5C40, 0, 0x390, 0x390, 16384)
        struct.pack_into("<IIQQQQQQ", data, 120, PT_GNU_RELRO, 4, 0, 0x5C40, 0, 0x390, 0x3C0, 1)
        struct.pack_into("<QQQ", data, 176 + 16, 0x5C40, 0, 0x390)
        _, loads = parse_load_segments(data, "padding")
        self.assertEqual(qpr2_relro_errors(data, loads), [])
        struct.pack_into("<Q", data, 120 + 40, 0)
        self.assertIn("zero", qpr2_relro_errors(data, loads)[0])
        struct.pack_into("<Q", data, 120 + 40, 0x380)
        struct.pack_into("<Q", data, 120 + 16, 0x5C50)
        self.assertIn("start ", qpr2_relro_errors(data, loads)[0])

    def test_qpr2_alignment_filter_and_packed_relocations(self):
        data = bytearray(64 + 3 * 56)
        struct.pack_into("<6s", data, 0, b"\x7fELF\x02\x01")
        struct.pack_into("<QQ", data, 32, 64, 0)
        struct.pack_into("<HHHH", data, 54, 56, 3, 0, 0)
        struct.pack_into("<IIQQQQQQ", data, 64, 1, 6, 0, 0, 0, 16, 16, 0)
        struct.pack_into("<IIQQQQQQ", data, 120, 1, 4, 0x4000, 0x4000, 0, 16, 16, 1)
        struct.pack_into("<IIQQQQQQ", data, 176, 1, 4, 0x8000, 0x8000, 0, 16, 16, 3)
        parse_load_segments(data, "alignment-filter")
        self.assertEqual(qpr2_min_alignment_errors(data), [])

        small = bytearray(64 + 56)
        struct.pack_into("<6s", small, 0, b"\x7fELF\x02\x01")
        struct.pack_into("<QQ", small, 32, 64, 0)
        struct.pack_into("<HHHH", small, 54, 56, 1, 0, 0)
        struct.pack_into("<IIQQQQQQ", small, 64, 1, 6, 0, 0, 0, 16, 16, 0x1000)
        self.assertIn("0x1000", qpr2_min_alignment_errors(small)[0])

        packed = bytearray(64 + 56 + 32)
        struct.pack_into("<6s", packed, 0, b"\x7fELF\x02\x01")
        struct.pack_into("<QQ", packed, 32, 64, 0)
        struct.pack_into("<HHHH", packed, 54, 56, 1, 0, 0)
        struct.pack_into("<IIQQQQQQ", packed, 64, 2, 4, 120, 0, 0, 32, 32, 8)
        for tag in (DT_RELRSZ, DT_RELR, DT_RELRENT, DT_ANDROID_REL, DT_ANDROID_RELSZ,
                    DT_ANDROID_RELA, DT_ANDROID_RELASZ, DT_ANDROID_RELR,
                    DT_ANDROID_RELRSZ, DT_ANDROID_RELRENT):
            with self.subTest(tag=hex(tag)):
                struct.pack_into("<QQ", packed, 120, tag, 0x1000)
                self.assertNotEqual(packed_relocation_errors(packed), [])
                struct.pack_into("<QQ", packed, 120, tag, 0)
                self.assertNotEqual(packed_relocation_errors(packed), [])
        struct.pack_into("<QQ", packed, 120, 0, 0)
        self.assertEqual(packed_relocation_errors(packed), [])

        malformed = bytearray(64 + 56 + 32)
        struct.pack_into("<6s", malformed, 0, b"\x7fELF\x02\x01")
        struct.pack_into("<QQ", malformed, 32, 64, 0)
        struct.pack_into("<HHHH", malformed, 54, 56, 1, 0, 0)
        struct.pack_into("<IIQQQQQQ", malformed, 64, 1, 4, 0, 0, 0, 16, 16, 8)
        self.assertIn("missing", packed_relocation_errors(malformed)[0])
        struct.pack_into("<IIQQQQQQ", malformed, 64, 2, 4, 120, 0, 0, 8, 8, 8)
        self.assertIn("size", packed_relocation_errors(malformed)[0])

    def test_audit_rejects_android_relr_tag(self):
        name = "liben_data_bundle.so"
        path = "lib/arm64-v8a/" + name
        with zipfile.ZipFile(ORIGINAL) as apk:
            data = transform(name, apk.read(path))
        phoff = struct.unpack_from("<Q", data, 32)[0]
        size, count = struct.unpack_from("<HH", data, 54)
        pos, = (i for i in range(phoff, phoff + size * count, size)
                if struct.unpack_from("<I", data, i)[0] == PT_DYNAMIC)
        offset = struct.unpack_from("<Q", data, pos + 8)[0]
        trial = bytearray(data)
        struct.pack_into("<QQ", trial, offset, DT_ANDROID_RELR, 0x40)
        with tempfile.TemporaryDirectory(dir=Path(__file__).resolve().parents[1]) as tmp:
            target = Path(tmp) / "relr.apk"
            with zipfile.ZipFile(target, "w", zipfile.ZIP_DEFLATED) as out:
                out.writestr(path, trial)
            output = io.StringIO()
            with contextlib.redirect_stdout(output):
                self.assertEqual(audit(target), 1)
            self.assertIn("DT_RELR_OK=False", output.getvalue())


if __name__ == "__main__":
    unittest.main()
