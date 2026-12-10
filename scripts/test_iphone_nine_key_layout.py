#!/usr/bin/env python3
"""Exercise the iPhone 9-key patch and verifier on a clean resource fixture."""
from __future__ import annotations

from pathlib import Path
import sys
import tempfile


ROOT = Path(__file__).resolve().parents[1]
sys.path.insert(0, str(ROOT / "scripts"))

from apply_patches import patch_iphone_nine_key_layout
from verify_iphone_nine_key_layout import verify


def write(path: Path, content: str) -> None:
    path.parent.mkdir(parents=True, exist_ok=True)
    path.write_text(content, encoding="utf-8", newline="\n")


def main() -> int:
    with tempfile.TemporaryDirectory(prefix="iphone-nine-key-") as temp_dir:
        decoded = Path(temp_dir)
        write(
            decoded / "res/layout/keyboard_9key_body_inner.xml",
            '<LinearLayout xmlns:android="http://schemas.android.com/apk/res/android" '
            'style="@style/BodyInner">\n'
            '  <include layout="@layout/keyboard_9key_input_area" />\n'
            '  <include layout="@layout/keyboard_prime_bottom" />\n'
            '</LinearLayout>\n',
        )
        write(decoded / "res/values/ids.xml", "<resources>\n</resources>\n")
        write(decoded / "res/values/public.xml", "<resources>\n</resources>\n")
        write(
            decoded / "res/xml/softkeys_function.xml",
            """<framework>
  <softkeys>
    <softkey id="@id/softkey_switch_to_next_language">
      <action type="PRESS" keycode="SWITCH_TO_NEXT_LANGUAGE" data="globe" />
      <icon location="@id/icon" value="@attr/IconGlobeEnabled" />
    </softkey>
    <softkey id="@id/softkey_switch_to_emoji">
      <action type="PRESS" keycode="SWITCH_KEYBOARD" data="@string/action_key_popup_emoji_data" />
    </softkey>
    <softkey id="@id/softkey_switch_to_emoticon">
      <action type="PRESS" keycode="SWITCH_KEYBOARD" data="@string/action_key_popup_emoticon_data" />
    </softkey>
  </softkeys>
</framework>
""",
        )
        write(
            decoded / "res/xml/keymapping_body_zh_cn_pinyin_9key_left_panel.xml",
            "<framework>\n</framework>\n",
        )
        write(
            decoded / "res/xml/keymapping_body_zh_cn_pinyin_9key_right_panel.xml",
            '<framework>\n'
            '  <key_mapping>\n'
            '    <mapping view_id="@id/key_pos_shift" key_id="@id/softkey_9key_zh_shift" />\n'
            '    <mapping view_id="@id/key_pos_move_cursor" key_id="@id/softkey_move_cursor" />\n'
            '    <mapping view_id="@id/key_pos_del" key_id="@id/softkey_del" />\n'
            '  </key_mapping>\n'
            '  <key_mapping state="SHIFT">\n'
            '    <mapping view_id="@id/key_pos_move_cursor" key_id="@id/softkey_space_key" />\n'
            '  </key_mapping>\n'
            '  <key_mapping state="COMPOSING">\n'
            '    <mapping view_id="@id/key_pos_move_cursor" key_id="@id/softkey_clear_all" />\n'
            '    <mapping view_id="@id/key_pos_del" key_id="@id/softkey_del_composing" />\n'
            '  </key_mapping>\n'
            '  <key_mapping state="SHIFT_LOCK">\n'
            '    <mapping view_id="@id/key_pos_shift" key_id="@id/softkey_9key_zh_shift_locked" />\n'
            '  </key_mapping>\n'
            '</framework>\n',
        )
        write(
            decoded / "res/xml/keymapping_9key_zh.xml",
            '<framework>\n'
            '  <include href="@xml/keymapping_9key" />\n'
            '  <key_mapping state="SHUANGPIN_MS_ZIGUANG" />\n'
            '</framework>\n',
        )
        digit_mappings = "\n".join(
            f'    <mapping view_id="@id/key_pos_9key_{digit}" key_id="@id/softkey_9key_{key}" />'
            for digit, key in zip(("1", "2", "3", "4", "5", "6", "7", "8", "9"),
                                  ("1", "abc", "def", "ghi", "jkl", "mno", "pqrs", "tuv", "wxyz"))
        )
        write(
            decoded / "res/xml/keymapping_9key.xml",
            f'<framework>\n  <key_mapping>\n{digit_mappings}\n  </key_mapping>\n</framework>\n',
        )
        write(
            decoded / "res/xml/keymapping_bottom_zh_cn_9key_symbol.xml",
            '<framework>\n'
            '  <key_mapping>\n'
            '    <mapping view_id="@id/key_pos_bottom_symbol_1" key_id="@id/softkey_bottom_comma_zh_popup_settings" />\n'
            '    <mapping view_id="@id/key_pos_bottom_symbol_2" key_id="@id/softkey_bottom_sentence_zh_popup_punctuation" />\n'
            '  </key_mapping>\n'
            '  <key_mapping state="SHIFT">\n'
            '    <mapping view_id="@id/key_pos_bottom_symbol_1" key_id="@id/softkey_bottom_comma_popup_settings" />\n'
            '    <mapping view_id="@id/key_pos_bottom_symbol_2" key_id="@id/softkey_bottom_sentence_popup_punctuation" />\n'
            '  </key_mapping>\n'
            '</framework>\n',
        )
        write(
            decoded / "res/xml/keymapping_zh_cn_pinyin_9key_space.xml",
            '<framework>\n'
            '  <key_mapping><mapping view_id="@id/key_pos_space" key_id="@id/softkey_9key_space_pinyin_zh" /></key_mapping>\n'
            '  <key_mapping state="SHIFT_LOCK"><mapping view_id="@id/key_pos_space" key_id="@id/softkey_9key_space_zh_shifted" /></key_mapping>\n'
            '  <key_mapping state="CANDIDATE_HIGHLIGHTED+SHIFT_LOCK"><mapping view_id="@id/key_pos_space" key_id="@id/softkey_9key_space_zh_shifted" /></key_mapping>\n'
            '</framework>\n',
        )
        write(
            decoded / "res/xml/softkeys_function_space_zh.xml",
            '<framework><softkeys><softkey id="@id/softkey_9key_space_pinyin_zh">'
            '<action type="PRESS" keycode="SPACE" data=" " />'
            '<action type="LONG_PRESS" keycode="KEYCODE_0" data="0" intention="COMMIT" />'
            '<label location="@id/label" value="@string/label_space_pinyin" />'
            '<label location="@id/label_sup" value="0" />'
            '</softkey></softkeys></framework>\n',
        )

        patch_iphone_nine_key_layout(decoded)
        verify(decoded)

    print("iPhone 9-key patch fixture passed")
    return 0


if __name__ == "__main__":
    raise SystemExit(main())
