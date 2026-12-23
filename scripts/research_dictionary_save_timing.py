"""Add phase timestamps only to an isolated --debuggable --research decode."""

from argparse import ArgumentParser
from pathlib import Path
from xml.etree import ElementTree

DEFAULT_PACKAGE = "com.google.android.inputmethod.pinyin.floatingtest"
ANDROID = "{http://schemas.android.com/apk/res/android}"
COORDINATOR = (
    "smali/com/google/android/inputmethod/pinyin/dictsafety/"
    "DictionarySaveCoordinator.smali"
)
COORDINATOR_CLASS = (
    "Lcom/google/android/inputmethod/pinyin/dictsafety/DictionarySaveCoordinator;"
)


def instrument(decoded: Path, package: str) -> None:
    manifest = ElementTree.parse(decoded / "AndroidManifest.xml").getroot()
    app = manifest.find("application")
    probe = "com.google.android.inputmethod.pinyin.NativeProbeActivity"
    research_probe = app is not None and any(
        item.get(ANDROID + "name") == probe for item in app.findall("activity")
    )
    if (manifest.get("package") != package or app is None
            or app.get(ANDROID + "debuggable") != "true"
            or (package == DEFAULT_PACKAGE and not research_probe)):
        raise ValueError(f"Requires a debuggable research build for {package}")

    path = decoded / COORDINATOR
    if not path.is_file():
        raise ValueError(f"Missing coordinator: {path}")
    text = path.read_text(encoding="utf-8")
    if "SaveTiming" in text:
        raise ValueError("Already instrumented")

    lines = text.splitlines(keepends=True)
    helpers = []

    def marker(label: str) -> str:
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
        return f"    invoke-static {{}}, {COORDINATOR_CLASS}->{method}()V\n"

    def method_range(method: str) -> tuple[int, int]:
        for index, line in enumerate(lines):
            if line.startswith(".method ") and f" {method}(" in line:
                for end in range(index + 1, len(lines)):
                    if lines[end].startswith(".end method"):
                        return index, end
                break
        raise ValueError(f"Missing method: {method}")

    def find_line(method: str, needle: str) -> int:
        start, end = method_range(method)
        found = [i for i in range(start, end) if needle in lines[i]]
        if len(found) != 1:
            raise ValueError(f"Expected one {needle!r} in {method}, found {len(found)}")
        return found[0]

    def before(method: str, needle: str, label: str) -> None:
        index = find_line(method, needle)
        lines.insert(index, marker(label))

    def after(method: str, needle: str, label: str, occurrence: int = 0) -> None:
        start, end = method_range(method)
        found = [i for i in range(start, end) if needle in lines[i]]
        if occurrence >= len(found):
            raise ValueError(f"Missing occurrence of {needle!r} in {method}")
        index = found[occurrence]
        insert_at = index + 1
        while insert_at < len(lines) and not lines[insert_at].strip():
            insert_at += 1
        if insert_at < len(lines) and "move-result" in lines[insert_at]:
            insert_at += 1
        lines.insert(insert_at, marker(label))

    def pair(method: str, needle: str, before_label: str, after_label: str) -> None:
        before(method, needle, before_label)
        after(method, needle, after_label)

    before("saveDictionary", "const v1, 0x7a120", "User")
    before("saveDictionary", "const/16 v1, 0x2710", "Other")

    before("saveOnMainThread", "SaveDictionaryTask;->sSaveLock:", "MainWait")
    after("saveOnMainThread", "monitor-enter", "MainAcquired")
    pair("saveOnMainThread", "DictionaryAccessor;->duplicateDictionary()Z",
         "MainCopy", "MainCopied")
    pair("saveOnMainThread", "DictionaryAccessor;->compact(I)V",
         "MainCompact", "MainCompacted")
    pair("saveOnMainThread", "DictionaryAccessor;->persist()Z",
         "MainPersist", "MainPersisted")
    pair("saveOnMainThread", "refreshMutableDictionaryData(",
         "MainRefresh", "MainRefreshed")
    after("saveOnMainThread", "DictionarySaveCoordinator;->noteMutation()V",
          "MainNotified")

    before("saveInBackground", "DictionarySaveCoordinator;->COMPACTION_LOCK:",
           "BackgroundWait")
    after("saveInBackground", "monitor-enter", "BackgroundAcquired", 0)
    pair("saveInBackground", "DictionaryAccessor;->duplicateDictionary()Z",
         "BackgroundCopy", "BackgroundCopied")
    pair("saveInBackground", "DictionaryAccessor;->compact(I)V",
         "BackgroundCompact", "BackgroundCompacted")
    pair("saveInBackground", "DictionaryAccessor;->persist()Z",
         "BackgroundPersist", "BackgroundPersisted")
    pair("saveInBackground", "refreshMutableDictionaryData(",
         "BackgroundRefresh", "BackgroundRefreshed")
    after("saveInBackground", "DictionarySaveCoordinator;->noteMutation()V",
          "BackgroundNotified")

    path.write_text("".join(lines) + "".join(helpers), encoding="utf-8", newline="\n")


if __name__ == "__main__":
    parser = ArgumentParser(description=__doc__)
    parser.add_argument("decoded", type=Path)
    parser.add_argument("--package", default=DEFAULT_PACKAGE)
    args = parser.parse_args()
    instrument(args.decoded, args.package)
