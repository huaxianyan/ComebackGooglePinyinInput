#!/usr/bin/env python3
"""Version identity validation regression tests."""

import json
import subprocess
import sys
import tempfile
import unittest
from pathlib import Path

import verify_version_identity as verifier


FORMAL_APP = "com.google.android.inputmethod.pinyin.compat"
AUDIT_APP = "com.google.android.inputmethod.pinyin.floatingtest"


def properties(version_name="2.2.4.1", version_code="4520438"):
    return {
        "VERSION_NAME": version_name,
        "VERSION_CODE": version_code,
        "TARGET_SDK": "37",
        "SIGNING_MODE": "migration",
    }


def validate(values=None, **overrides):
    arguments = {
        "git_ref": "refs/heads/master",
        "baseline_tag": "v2.2.4",
        "baseline_code": 4520437,
        "application_id": FORMAL_APP,
        "formal_application_id": FORMAL_APP,
        "debuggable": False,
        "operation": "build",
    }
    arguments.update(overrides)
    return verifier.validate_identity(values or properties(), **arguments)


class VersionIdentityTests(unittest.TestCase):
    def test_accepts_formal_release_and_internal_iterations(self):
        formal = validate(
            properties("2.2.5", "4520438"),
            git_ref="refs/tags/v2.2.5",
        )
        self.assertEqual(formal["baseVersionName"], "2.2.5")
        self.assertFalse(formal["isInternal"])
        internal = validate()
        self.assertEqual(internal["baseVersionName"], "2.2.4")
        self.assertTrue(internal["isInternal"])
        self.assertEqual(internal["versionCode"], 4520438)

    def test_accepts_matching_formal_baseline_on_master(self):
        result = validate(properties("2.2.4", "4520437"))
        self.assertFalse(result["isInternal"])

    def test_rejects_invalid_version_names(self):
        for name in ("2.2.4.0", "2.2.4.01", "2.2.4-pre", "2.2.4.1.2", "v2.2.4"):
            with self.subTest(name=name):
                with self.assertRaises(ValueError):
                    validate(properties(name, "4520438"))

    def test_rejects_internal_base_or_code_violations(self):
        for values, kwargs in (
            (properties("2.2.3.1", "4520438"), {}),
            (properties("2.2.4.1", "4520437"), {}),
            (properties("2.2.4.1", "4520436"), {}),
        ):
            with self.subTest(values=values):
                with self.assertRaises(ValueError):
                    validate(values, **kwargs)

    def test_rejects_internal_tag_and_mismatched_tag(self):
        with self.assertRaises(ValueError):
            validate(properties("2.2.4.1", "4520438"), git_ref="refs/tags/v2.2.4.1")
        with self.assertRaises(ValueError):
            validate(properties("2.2.5", "4520438"), git_ref="refs/tags/v2.2.6")

    def test_rejects_nonformal_tag_identity_and_debug(self):
        with self.assertRaises(ValueError):
            validate(properties("2.2.5", "4520438"), git_ref="refs/tags/v2.2.5",
                     application_id=AUDIT_APP)
        with self.assertRaises(ValueError):
            validate(properties("2.2.5", "4520438"), git_ref="refs/tags/v2.2.5",
                     debuggable=True)
        with self.assertRaises(ValueError):
            validate(properties("2.2.5", "4520438"), operation="build_migration",
                     application_id=AUDIT_APP)
        with self.assertRaises(ValueError):
            validate(properties("2.2.5", "4520438"), operation="build_migration",
                     debuggable=True)

    def test_rejects_missing_or_invalid_properties(self):
        broken = properties()
        del broken["VERSION_CODE"]
        with self.assertRaises(ValueError):
            validate(broken)
        with self.assertRaises(ValueError):
            validate(properties("2.2.4.1", "not-a-number"))
        with self.assertRaises(ValueError):
            validate({**properties(), "SIGNING_MODE": "legacy"})

    def test_cli_reports_internal_identity(self):
        script = str(Path(verifier.__file__).resolve())
        with tempfile.TemporaryDirectory() as directory:
            path = Path(directory) / "version.properties"
            path.write_text(
                "VERSION_NAME=2.2.4.1\nVERSION_CODE=4520438\n"
                "TARGET_SDK=37\nSIGNING_MODE=migration\n",
                encoding="utf-8",
            )
            result = subprocess.run(
                [sys.executable, script, "--properties", str(path),
                 "--git-ref", "refs/heads/master",
                 "--baseline-tag", "v2.2.4", "--baseline-code", "4520437",
                 "--application-id", FORMAL_APP,
                 "--formal-application-id", FORMAL_APP,
                 "--debuggable", "false", "--operation", "build"],
                capture_output=True, text=True, encoding="utf-8",
            )
            self.assertEqual(result.returncode, 0, result.stderr)
            payload = json.loads(result.stdout)
            self.assertEqual(payload["baseVersionName"], "2.2.4")
            self.assertTrue(payload["isInternal"])


if __name__ == "__main__":
    unittest.main()
