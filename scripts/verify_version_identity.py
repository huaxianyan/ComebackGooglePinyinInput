#!/usr/bin/env python3
"""Validate version.properties for internal iterations and formal releases."""

import argparse
import json
import re
import sys
from pathlib import Path

REQUIRED = ("VERSION_NAME", "VERSION_CODE", "TARGET_SDK", "SIGNING_MODE")
FORMAL_RE = re.compile(r"^(?P<base>\d+\.\d+\.\d+)$")
INTERNAL_RE = re.compile(r"^(?P<base>\d+\.\d+\.\d+)\.(?P<iteration>[1-9]\d*)$")
TAG_RE = re.compile(r"^v\d+\.\d+\.\d+$")


def read_properties(path):
    values = {}
    for raw in Path(path).read_text(encoding="utf-8").splitlines():
        line = raw.strip()
        if not line or line.startswith("#"):
            continue
        if "=" not in line:
            raise ValueError("Invalid version.properties line: %s" % raw)
        key, value = line.split("=", 1)
        values[key.strip()] = value.strip()
    return values


def parse_version_name(name):
    formal = FORMAL_RE.fullmatch(name)
    if formal:
        return formal.group("base"), False
    internal = INTERNAL_RE.fullmatch(name)
    if internal:
        return internal.group("base"), True
    raise ValueError(
        "Invalid VERSION_NAME %r; expected X.Y.Z or X.Y.Z.N with N >= 1" % name)


def validate_identity(values, *, git_ref, baseline_tag, baseline_code,
                      application_id, formal_application_id,
                      debuggable, operation):
    for name in REQUIRED:
        if not values.get(name):
            raise ValueError("Missing %s in version.properties" % name)
    version_name = values["VERSION_NAME"]
    base_name, is_internal = parse_version_name(version_name)
    try:
        version_code = int(values["VERSION_CODE"])
    except (TypeError, ValueError):
        raise ValueError("Invalid VERSION_CODE") from None
    if version_code <= 0:
        raise ValueError("Invalid VERSION_CODE")
    if values["SIGNING_MODE"] != "migration":
        raise ValueError("This release requires the migration signing policy in version.properties")

    if not baseline_tag or not TAG_RE.fullmatch(baseline_tag):
        raise ValueError("Missing or invalid release baseline tag")
    if baseline_code is None or baseline_code <= 0:
        raise ValueError("Invalid release baseline version code")
    if version_code < baseline_code:
        raise ValueError("New versions must exceed %s (%d)" % (baseline_tag, baseline_code))
    if version_code == baseline_code and (is_internal or ("v" + version_name) != baseline_tag):
        raise ValueError("New versions must exceed %s (%d)" % (baseline_tag, baseline_code))
    if is_internal and ("v" + base_name) != baseline_tag:
        raise ValueError("Internal version base must match latest release %s" % baseline_tag)

    is_tag = git_ref.startswith("refs/tags/")
    tag_name = git_ref[len("refs/tags/"):] if is_tag else ""
    if is_tag:
        if is_internal:
            raise ValueError("Release tags must use X.Y.Z without an iteration suffix")
        expected = "v" + version_name
        if tag_name != expected:
            raise ValueError("Tag %s does not match version.properties (%s)" % (tag_name, expected))
        if application_id != formal_application_id:
            raise ValueError("Version tags may only build the formal application ID")
        if debuggable:
            raise ValueError("Version tags may not build a debuggable APK")
    if operation == "build_migration" and (application_id != formal_application_id or debuggable):
        raise ValueError("Migration acceptance requires the formal application ID and a non-debug build")
    return {
        "versionName": version_name,
        "versionCode": version_code,
        "baseVersionName": base_name,
        "isInternal": is_internal,
    }


def parse_bool(value):
    lowered = value.strip().lower()
    if lowered not in ("true", "false"):
        raise argparse.ArgumentTypeError("expected true or false")
    return lowered == "true"


def main():
    parser = argparse.ArgumentParser(description=__doc__)
    parser.add_argument("--properties", default="version.properties")
    parser.add_argument("--git-ref", required=True)
    parser.add_argument("--baseline-tag", required=True)
    parser.add_argument("--baseline-code", type=int, required=True)
    parser.add_argument("--application-id", required=True)
    parser.add_argument("--formal-application-id", required=True)
    parser.add_argument("--debuggable", type=parse_bool, default=False)
    parser.add_argument("--operation", default="build")
    args = parser.parse_args()
    try:
        values = read_properties(args.properties)
        result = validate_identity(
            values,
            git_ref=args.git_ref,
            baseline_tag=args.baseline_tag,
            baseline_code=args.baseline_code,
            application_id=args.application_id,
            formal_application_id=args.formal_application_id,
            debuggable=args.debuggable,
            operation=args.operation,
        )
    except (OSError, ValueError) as exc:
        print(str(exc), file=sys.stderr)
        return 1
    print(json.dumps(result, ensure_ascii=False))
    return 0


if __name__ == "__main__":
    raise SystemExit(main())
