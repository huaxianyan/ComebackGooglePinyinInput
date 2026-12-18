#!/usr/bin/env python3
"""Device test: the landscape card keeps one width whatever the visible layout is.

The card used to derive its landscape width from a ratio measured in portrait, so a password
field's number row changed the stored ratio and the width came out different. This test puts the
card on a plain field, a password field and the plain field again, and compares the geometry the
card reports itself on every change:

  - width identical across all three;
  - password layout taller than the plain one, i.e. the extra row is inside the card;
  - width narrower than the screen's short side, i.e. the follow-portrait switch is in effect.

Geometry comes from the card's own `region=` log line, so no screenshot parsing is involved. The
fixture reports its field centres so taps do not depend on the current page layout.

Requires an already built audit APK with an isolated package ID. Nothing of the formal package is
read or replaced; prefixes and the default IME are restored at the end.
"""

from __future__ import annotations

import argparse
import hashlib
import re
import subprocess
import sys
import time
from pathlib import Path
from zipfile import ZipFile

ROOT = Path(__file__).resolve().parents[1]
FIXTURE = "com.google.android.inputmethod.pinyin.floatingcardfixture"
ACTIVITY = FIXTURE + ".FloatingCardFixtureActivity"
FIXTURE_SOURCE = ROOT / "scripts/device-tests/floating-card/FloatingCardFixtureActivity.java"
PREFS = f"""<?xml version='1.0' encoding='utf-8' standalone='yes' ?>
<map>
    <boolean name="enabled" value="true" />
    <boolean name="follow_portrait_in_landscape" value="true" />
    <float name="scale" value="0.5" />
    <float name="x_fraction_portrait" value="0.5" />
    <float name="y_fraction_portrait" value="1.0" />
    <float name="x_fraction_landscape" value="0.5" />
    <float name="y_fraction_landscape" value="1.0" />
</map>
"""
REGION = re.compile(r"region=\[(-?\d+),(-?\d+)\]\[(-?\d+),(-?\d+)\]")
FIELD = re.compile(r"field=(\w+) rect=\[(-?\d+),(-?\d+)\]\[(-?\d+),(-?\d+)\]")


def run(command: list[str], timeout: int = 120) -> str:
    result = subprocess.run(command, capture_output=True, text=True, encoding="utf-8",
                            errors="replace", timeout=timeout)
    if result.returncode != 0:
        raise RuntimeError(f"{Path(command[0]).name} failed ({result.returncode}): "
                           f"{result.stdout}{result.stderr}")
    return result.stdout


def main() -> int:
    parser = argparse.ArgumentParser(description=__doc__)
    parser.add_argument("--sdk", type=Path, required=True)
    parser.add_argument("--jdk", type=Path, required=True)
    parser.add_argument("--audit-apk", type=Path, required=True)
    parser.add_argument("--serial", required=True)
    parser.add_argument("--work", type=Path, required=True)
    parser.add_argument("--keystore", type=Path, required=True)
    parser.add_argument("--key-alias", required=True)
    parser.add_argument("--password-env", required=True)
    args = parser.parse_args()

    sdk, jdk, work = args.sdk.resolve(), args.jdk.resolve(), args.work.resolve()
    tools, android = sdk / "build-tools/36.0.0", sdk / "platforms/android-37.0/android.jar"
    java = jdk / "bin/java.exe"
    work.mkdir(parents=True, exist_ok=True)

    def adb(*command: str, timeout: int = 60) -> str:
        return run([str(sdk / "platform-tools/adb.exe"), "-s", args.serial, *command], timeout)

    def adb_raw(*command: str, timeout: int = 60) -> bytes:
        result = subprocess.run([str(sdk / "platform-tools/adb.exe"), "-s", args.serial,
                                 *command], capture_output=True, timeout=timeout)
        return result.stdout

    badging = run([str(tools / "aapt.exe"), "dump", "badging", str(args.audit_apk.resolve())])
    package = re.search(r"package: name='([^']+)'", badging)
    if package is None or package.group(1) == "com.google.android.inputmethod.pinyin.compat":
        raise RuntimeError("this test requires an isolated audit package, not the formal one")
    audit = package.group(1)
    service = audit + "/com.google.android.inputmethod.pinyin.PinyinIME"
    metadata = [line for line in badging.splitlines()
                if line.startswith(("package:", "sdkVersion:", "targetSdkVersion:"))]
    metadata.append("sha256=" + hashlib.sha256(args.audit_apk.read_bytes()).hexdigest())
    (work / "audit-metadata.txt").write_text("\n".join(metadata), encoding="utf-8")
    print("\n".join(metadata))

    if adb("get-state").strip() != "device":
        raise RuntimeError("selected device is not ready")
    installed_now = adb("shell", "pm", "list", "packages", FIXTURE)
    if f"package:{FIXTURE}" in installed_now:
        raise RuntimeError(f"refusing to replace an existing test package: {FIXTURE}")
    old_ime = adb("shell", "settings", "get", "secure", "default_input_method").strip()
    old_rotation = adb("shell", "settings", "get", "system", "user_rotation").strip()
    old_auto_rotate = adb("shell", "settings", "get", "system", "accelerometer_rotation").strip()
    audit_was_present = f"package:{audit}" in adb("shell", "pm", "list", "packages", audit)
    if not old_ime or old_ime == "null":
        raise RuntimeError("cannot preserve the initial default IME")

    saved_prefs = read_prefs(adb_raw, work, audit)
    signed = build_fixture(work, tools, java, android, args)
    installed: list[str] = []
    try:
        for apk in (args.audit_apk.resolve(), signed):
            print(adb("install", "-r", str(apk), timeout=180).strip())
        installed.append(FIXTURE)
        write_prefs(adb, work, audit)
        # Stop the IME before selecting it: force-stopping the current method afterwards leaves the
        # service unbound and the keyboard never comes up for the fixture.
        adb("shell", "am", "force-stop", audit)
        adb("shell", "ime", "enable", service)
        adb("shell", "ime", "set", service)
        adb("shell", "settings", "put", "system", "accelerometer_rotation", "0")
        adb("shell", "settings", "put", "system", "user_rotation", "1")
        time.sleep(3)
        adb("logcat", "-c")

        short_side = screen_short_side(adb)
        text_first = focus_and_measure(adb, "text")
        password = focus_and_measure(adb, "password")
        text_second = focus_and_measure(adb, "text")
        return report(work, short_side, text_first, password, text_second)
    finally:
        cleanup(adb, installed, old_ime, old_rotation, old_auto_rotate, audit, audit_was_present,
                saved_prefs, work)


def build_fixture(work: Path, tools: Path, java: Path, android: Path, args) -> Path:
    manifest = work / "AndroidManifest.xml"
    manifest.write_text(f'''<manifest xmlns:android="http://schemas.android.com/apk/res/android" package="{FIXTURE}">
  <uses-sdk android:minSdkVersion="23" android:targetSdkVersion="36" />
  <application android:label="Floating Card Fixture">
    <activity android:name="{ACTIVITY}" android:exported="true"
              android:directBootAware="true"
              android:showWhenLocked="true"
              android:turnScreenOn="true"
              android:launchMode="singleTop"
              android:windowSoftInputMode="stateAlwaysVisible|adjustResize" />
  </application>
</manifest>''', encoding="utf-8")
    classes, dex = work / "classes", work / "dex"
    classes.mkdir(exist_ok=True)
    dex.mkdir(exist_ok=True)
    run([str(args.jdk.resolve() / "bin/javac.exe"), "-encoding", "UTF-8", "-source", "8",
         "-target", "8", "-classpath", str(android), "-d", str(classes),
         str(FIXTURE_SOURCE.resolve())])
    run([str(java), "-cp", str(tools / "lib/d8.jar"), "com.android.tools.r8.D8", "--min-api", "23",
         "--lib", str(android), "--output", str(dex), *map(str, classes.rglob("*.class"))])
    unsigned, aligned, signed = (work / "fixture-unsigned.apk", work / "fixture-aligned.apk",
                                 work / "fixture.apk")
    run([str(tools / "aapt.exe"), "package", "-f", "-M", str(manifest), "-I", str(android),
         "-F", str(unsigned)])
    with ZipFile(unsigned, "a") as archive:
        archive.write(dex / "classes.dex", "classes.dex")
    run([str(tools / "zipalign.exe"), "-f", "4", str(unsigned), str(aligned)])
    signer = [str(java), "-jar", str(tools / "lib/apksigner.jar")]
    run([*signer, "sign", "--ks", str(args.keystore.resolve()), "--ks-key-alias", args.key_alias,
         "--ks-pass", "env:" + args.password_env, "--key-pass", "env:" + args.password_env,
         "--out", str(signed), str(aligned)], timeout=240)
    run([*signer, "verify", str(signed)])
    return signed


def read_prefs(adb_raw, work: Path, audit: str) -> bytes | None:
    """把测试包里已有的偏好存到本机，结束时原样写回。"""
    content = adb_raw("exec-out", "run-as", audit, "cat",
                      "shared_prefs/floating_keyboard_preferences.xml")
    if not content:
        return None
    (work / "prefs-before.xml").write_bytes(content)
    return content


def restore_prefs(adb, work: Path, audit: str, saved: bytes | None) -> None:
    if saved is None:
        return
    local = work / "prefs-after.xml"
    local.write_bytes(saved)
    adb("push", str(local), "/data/local/tmp/card-prefs-back.xml")
    adb("shell", f"run-as {audit} cp /data/local/tmp/card-prefs-back.xml "
                 f"shared_prefs/floating_keyboard_preferences.xml")
    adb("shell", "rm", "/data/local/tmp/card-prefs-back.xml")


def write_prefs(adb, work: Path, audit: str) -> None:
    """卡片开关只能由界面写入，测试直接把偏好推给可调试的审计包。"""
    local = work / "floating_keyboard_preferences.xml"
    local.write_text(PREFS, encoding="utf-8")
    adb("push", str(local), "/data/local/tmp/card-prefs.xml")
    adb("shell", f"run-as {audit} mkdir -p shared_prefs")
    adb("shell", f"run-as {audit} cp /data/local/tmp/card-prefs.xml "
                 f"shared_prefs/floating_keyboard_preferences.xml")
    adb("shell", "rm", "/data/local/tmp/card-prefs.xml")


def screen_short_side(adb) -> int:
    """显示器短边，与卡片自己取竖屏屏宽的方式一致。"""
    size = re.search(r"Physical size: (\d+)x(\d+)", adb("shell", "wm", "size"))
    if size is None:
        raise RuntimeError("cannot read the display size")
    return min(int(size.group(1)), int(size.group(2)))


def focus_and_measure(adb, field: str) -> tuple[int, int]:
    """让固定应用聚焦指定输入框，等卡片自己报一次新的几何。"""
    # The card reports geometry only when it changes, and it settles while the field is being
    # focused, so the count has to be taken before the launch.
    regions = len(region_lines(adb))
    reports = len(field_lines(adb))
    adb("shell", "am", "start", "-n", f"{FIXTURE}/{ACTIVITY}", "--es", "field", field, timeout=60)
    confirm_field(adb, field, reports)
    return wait_for_region(adb, regions)


def confirm_field(adb, field: str, baseline: int, timeout: float = 20) -> None:
    """等固定应用报出一条新的「已聚焦」，避免在键盘还没起来时就开始计时。"""
    deadline = time.time() + timeout
    while time.time() < deadline:
        lines = field_lines(adb)
        for line in lines[baseline:]:
            if f"field={field} rect=" in line and "focused=true" in line:
                return
        time.sleep(1)
    raise RuntimeError(f"the fixture never focused the {field} field")


def field_lines(adb) -> list[str]:
    dump = adb("logcat", "-d", "-s", "FloatingCardFixture:I", timeout=60)
    return [line for line in dump.splitlines() if FIELD.search(line)]


def wait_for_region(adb, baseline: int, timeout: float = 25) -> tuple[int, int]:
    """返回基线之后新出现的最后一条 region 的宽与高。"""
    deadline = time.time() + timeout
    while time.time() < deadline:
        lines = region_lines(adb)
        if len(lines) > baseline:
            # The card reports a few times while the layout settles; take the last one.
            time.sleep(1.5)
            left, top, right, bottom = map(int, REGION.search(region_lines(adb)[-1]).groups())
            return right - left, bottom - top
        time.sleep(1)
    dump = adb("logcat", "-d", "-s", "FloatingKeyboard:I", timeout=60)
    recent = "\n".join(dump.splitlines()[-6:]) or "(no FloatingKeyboard lines)"
    visibility = ""
    for line in adb("shell", "dumpsys", "input_method").splitlines():
        if "mImeWindowVis=" in line:
            visibility = line.strip()
    raise RuntimeError("the card never reported new geometry; is the floating card enabled?"
                       f"\n{visibility}\n{recent}")


def region_lines(adb) -> list[str]:
    dump = adb("logcat", "-d", "-s", "FloatingKeyboard:I", timeout=60)
    return [line for line in dump.splitlines() if REGION.search(line)]


def report(work: Path, short_side: int, first, password, second) -> int:
    lines = [f"screen short side: {short_side}",
             f"plain field:      {first[0]}x{first[1]}",
             f"password field:   {password[0]}x{password[1]}",
             f"plain field again:{second[0]}x{second[1]}"]
    (work / "card-geometry.txt").write_text("\n".join(lines) + "\n", encoding="utf-8")
    print("\n".join(lines))

    problems = []
    widths = {first[0], second[0], password[0]}
    if len(widths) != 1 or max(widths) - min(widths) > 2:
        problems.append(f"宽度随布局变化：{sorted(widths)}；原始缺陷就是这个")
    if password[1] < first[1] + 30:
        problems.append(f"密码布局没有更高（{first[1]} -> {password[1]}）；数字行被裁在卡片外")
    if short_side and first[0] >= short_side:
        problems.append(f"卡片宽度 {first[0]} 不小于屏宽 {short_side}；跟随竖屏没有生效")
    if problems:
        print("FAIL:")
        for item in problems:
            print(f"- {item}")
        return 1
    print("OK: 三种布局宽度一致，密码布局更高，宽度窄于屏宽")
    return 0


def cleanup(adb, installed: list[str], old_ime: str, old_rotation: str,
            old_auto_rotate: str, audit: str, audit_was_present: bool,
            saved_prefs: bytes | None, work: Path) -> None:
    for package in installed:
        adb("uninstall", package, timeout=120)
    if not audit_was_present:
        adb("uninstall", audit, timeout=120)
    else:
        restore_prefs(adb, work, audit, saved_prefs)
        adb("shell", "am", "force-stop", audit)
    adb("shell", "ime", "set", old_ime)
    adb("shell", "settings", "put", "system", "user_rotation", old_rotation or "0")
    adb("shell", "settings", "put", "system", "accelerometer_rotation", old_auto_rotate or "1")
    adb("logcat", "-c")


if __name__ == "__main__":
    sys.exit(main())
