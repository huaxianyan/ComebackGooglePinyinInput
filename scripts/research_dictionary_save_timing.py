"""Add phase timestamps only to an isolated --debuggable --research decode."""

from argparse import ArgumentParser
from pathlib import Path
from xml.etree import ElementTree

PACKAGE = "com.google.android.inputmethod.pinyin.floatingtest"
ANDROID = "{http://schemas.android.com/apk/res/android}"
HMM = "com/google/android/apps/inputmethod/libs/hmm"
TASK = f"L{HMM}/SaveDictionaryTask;"


def instrument(decoded: Path) -> None:
    manifest = ElementTree.parse(decoded / "AndroidManifest.xml").getroot()
    app = manifest.find("application")
    if (manifest.get("package") != PACKAGE or app is None
            or app.get(ANDROID + "debuggable") != "true"
            or not any(item.get(ANDROID + "name") ==
                       "com.google.android.inputmethod.pinyin.NativeProbeActivity"
                       for item in app.findall("activity"))):
        raise ValueError("Requires the floatingtest debug research build")

    path = decoded / "smali" / HMM / "SaveDictionaryTask.smali"
    text = path.read_text(encoding="utf-8")
    if "SaveTiming" in text:
        raise ValueError("Already instrumented")
    helpers = []

    def mark(label: str) -> str:
        method = "traceSave" + label
        helpers.append(f"""
.method private static {method}()V
    .locals 4
    invoke-static {{}}, Landroid/os/SystemClock;->elapsedRealtimeNanos()J
    move-result-wide v0
    invoke-static {{v0, v1}}, Ljava/lang/Long;->toString(J)Ljava/lang/String;
    move-result-object v2
    const-string v3, "SaveTiming.{label}"
    invoke-static {{v3, v2}}, Landroid/util/Log;->i(Ljava/lang/String;Ljava/lang/String;)I
    return-void
.end method
""")
        return f"    invoke-static {{}}, {TASK}->{method}()V"

    def insert(anchor: str, label: str, before: bool = False) -> None:
        nonlocal text
        if text.count(anchor) != 1:
            raise ValueError(f"Unexpected anchor: {anchor}")
        marker = mark(label)
        lines = (marker, anchor) if before else (anchor, marker)
        text = text.replace(anchor, "\n".join(lines))

    insert("    monitor-enter v4", "Wait", True)
    insert("    :try_start_save", "Acquired")
    insert("    :goto_1\n    invoke-virtual {v1}, L" + HMM
           + "/DictionaryAccessor;->duplicateDictionary()Z\n\n    move-result v2", "Copied")
    insert("    const v0, 0x7a120", "User")
    insert("    const/16 v0, 0x2710", "Other")
    insert("    :goto_1", "Copy")
    compact = "    invoke-virtual {v1, v0}, L" + HMM + "/DictionaryAccessor;->compact(I)V"
    insert(compact, "Compact", True)
    insert(compact, "Compacted")
    persist = "    invoke-virtual {v1}, L" + HMM + "/DictionaryAccessor;->persist()Z"
    insert(persist, "Persist", True)
    insert(persist, "Persisted")
    refresh = next(line for line in text.splitlines() if "->refreshMutableDictionaryData(" in line)
    insert(refresh, "Refresh", True)
    insert(refresh, "Refreshed")
    insert("    :try_end_save", "Done", True)
    path.write_text(text + "".join(helpers), encoding="utf-8", newline="\n")


if __name__ == "__main__":
    parser = ArgumentParser(description=__doc__)
    parser.add_argument("decoded", type=Path)
    instrument(parser.parse_args().decoded)
